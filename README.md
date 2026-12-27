[![Pipeline](https://github.com/kworathur/facet/actions/workflows/pipeline.yaml/badge.svg)](https://github.com/kworathur/quaid-backend/actions/workflows/pipeline.yaml)

<p align="center">
  <img src="docs/facet_logo.png" width="400" alt="Facet logo" />
</p>
<hr />

> **Note(2026-12-23)**: **quaid-backend** is now **facet**. The address liveness checks has been carried over into facet as one of the rules that can be part of a challenge.

Facet lets you build **custom, shareable** ID verification challenges. Docs can be found at {link TBD}.

## Motivation

This project was motivated by the increase in financial aid fraud in U.S. community colleges and universities ([link](https://www.ed.gov/about/news/press-release/us-department-of-education-fights-fraud-student-aid-protect-american-taxpayer)). Once in a school's system of record, a "student" can apply for financial aid/loans and receive real money without ever intending to attend classes. This abuse happens in part because legacy systems do not offer a straightforward path to integrate more advanced ID verification schemes (like those that monitor behavioral patterns over a period of time) to catch fraud. With the proliferation of agent-based attacks, having a network of defenders that share robust ID verification challenges is a first step towards more robust defenses against ID spoofing and fraud.

## Architecture

<p align="center">
  <img src="docs/facet_architecture.png" alt="Facet's system design" />
</p>

Facet is a microservices application built with the following goals in mind:

- **Cloud agnostic**: the previous iteration of this app (quaid-backend) was built with AWS SAM for faster development cycles, which forced me to use AWS' IaC tool (Cloudformation). This iteration avoids being locked into a specific cloud provider by using cloud-agnostic tooling like Docker, Terraform, and RabbitMQ. This makes the app easier to self-host and provides a level of insulation against unanticipated changes in managed services.
- **Secure**: all challenge data is encrypted before being uploaded to an object store. Challenges can only be decrypted with an owner's secret key. At the data layer, permissions are stored in a relational database to ensure consistency. Users are given the ability to export challenges as Python scripts/SQL queries they can run in their environment, so that they do not need to give facet access to their user's confidential data.
- **Scalable**: the infrastructure should scale to serve thousands of concurrent requests to perform checks or decrypt challenges, and can also be scaled in to zero during periods of inactivity.
