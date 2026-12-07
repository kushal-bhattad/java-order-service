# order-service (DEMO REPO — FOR PIPELINE SHOWCASE ONLY)

This repository exists only to drive the AutoPatch remediation-pipeline prototype demo.
It is not a real service, was never scanned by a real vendor, and should never be deployed.

## About the demo finding used against this repo

The sample ServiceNow ticket shipped with this demo (`sample-ticket-java4shell.json`)
labels its finding `CVE-2026-114938` / "Java4Shell": a heap buffer overflow claimed
against the HotSpot JVM's hardware-accelerated Base64 decoder on x86-64/AVX-512 VBMI
hosts.

**Important:** this CVE ID was supplied by the person running this demo and could not
be verified against NVD or a vendor advisory at the time this repo was built. Treat it
as an illustrative/placeholder finding for showing off the pipeline's UI and automation,
not as a confirmed, real-world vulnerability. Swap in a real CVE ID and advisory before
using this for anything other than a demo recording.

## What the "patch" does in this demo

Consistent with the kind of mitigation a vendor advisory would typically recommend for
a JIT-intrinsic-level bug like this (disable the accelerated code path until a patched
JDK build ships), the automated fix proposed here:

1. Bumps the base image tag in `Dockerfile` (demo-only version bump), and
2. Adds a conservative JVM flag to `entrypoint.sh` disabling the Base64 HotSpot intrinsic
   (`-XX:-UseBASE64Intrinsics`) as a temporary mitigation.

No exploit code, proof-of-concept, or vulnerable-by-design logic for this specific CVE
is included anywhere in this repo — only the mitigation side (version/flag changes),
which is all the pipeline needs to demonstrate "detect → patch → PR → verify".

## Branches

- `main` — baseline (pre-mitigation)
- `fix/CVE-2026-114938-jvm-mitigation` — patched, created by the remediation prototype

## Automated pull-request verification

Pull requests to `main` run `.github/workflows/autopatch.yml`, which:

- builds and tests with Java 21/Maven;
- verifies the demo Dockerfile and JVM mitigation values;
- scans the repository with Trivy and uploads SARIF results;
- builds the container image.

The Java4Shell identifier `CVE-2026-114938` is a demo-only, unverified ticket label. Its patch is deliberately illustrative and must not be interpreted as a confirmed vendor advisory or real CVE mitigation.
