from cryptography import x509
from cryptography.x509.oid import NameOID
from cryptography.hazmat.primitives import serialization, hashes
from cryptography.hazmat.primitives.asymmetric import rsa
import datetime
import subprocess

DOMAIN = "nice-assignment.local"

# Generate private key
key = rsa.generate_private_key(public_exponent=65537, key_size=2048)

with open("tls.key", "wb") as f:
    f.write(
        key.private_bytes(
            encoding=serialization.Encoding.PEM,
            format=serialization.PrivateFormat.PKCS8,
            encryption_algorithm=serialization.NoEncryption(),
        )
    )

# Create certificate
subject = issuer = x509.Name([
    x509.NameAttribute(NameOID.COMMON_NAME, DOMAIN),
])

cert = (
    x509.CertificateBuilder()
    .subject_name(subject)
    .issuer_name(issuer)
    .public_key(key.public_key())
    .serial_number(x509.random_serial_number())
    .not_valid_before(datetime.datetime.utcnow())
    .not_valid_after(datetime.datetime.utcnow() + datetime.timedelta(days=365))
    .add_extension(
        x509.SubjectAlternativeName([x509.DNSName(DOMAIN)]),
        critical=False,
    )
    .sign(key, hashes.SHA256())
)

with open("tls.crt", "wb") as f:
    f.write(cert.public_bytes(serialization.Encoding.PEM))

print("[+] TLS files generated!")

# Create Kubernetes TLS secret
subprocess.run(["kubectl", "delete", "secret", "nice-assignment-tls", "--ignore-not-found=true"])

subprocess.run([
    "kubectl", "create", "secret", "tls", "nice-assignment-tls",
    "--cert=tls.crt", "--key=tls.key"
])

print("[+] Kubernetes TLS secret created!")
