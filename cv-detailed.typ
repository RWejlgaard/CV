#import "@preview/lavandula:0.1.1": *

#show: lavandula-theme

#set text(lang: "en")
#set document(
  title: "Rasmus Wejlgaard (CV)",
  author: "Rasmus Wejlgaard",
  date: none,
)

#cv(
  sidebar-position: "left",
  sidebar: [
    #section(title: "Education")[
      #section-element(
        title: "TEC",
        info: [_2013 --- 2018_],
        [
          Bachelor in Computer Science

          Copenhagen, DK
        ],
      )
    ]
    #section(title: "Links")[
      #list(
        [GitHub: #highlight[#link("https://github.com/rwejlgaard")[github.com/rwejlgaard]]],
        [Personal Website: #highlight[#link("https://pez.sh")[pez.sh]]],
        [Side projects: #highlight[#link("https://pez.solutions")[pez.solutions]]],
      )
    ]
    #section(title: "Programming")[
      #list(
        [Go],
        [Rust],
        [Python],
        [TypeScript],
        [Java],
        [Bash],
      )
    ]
    #section(title: "Core stack")[
      #list(
        [Kubernetes, Helm],
        [Argo CD, FluxCD],
        [Istio],
        [Terraform],
        [AWS, Google Cloud, Azure],
        [GitHub, CI/CD],
      )
    ]
    #section(title: "Projects")[
      #section-element(
        title: "Updawg",
        info: [_Rust_],
        [
          #set text(hyphenate: false)
          A Linux patch-management service I'm building on my own: an agent that enrols hosts and reports installed packages and available updates, a server, and a web portal.
          #list(
            [Open-source agent (Apache 2.0): #linebreak() #box[#highlight[#link("https://github.com/Pez-Solutions/updawg-agent")[Pez-Solutions/updawg-agent]]]],
            [Protocol crate on crates.io: \ `updawg-protocol`],
          )
        ],
      )
    ]
    #section(title: "Non-Working Skills")[
      #list(
        [Great at dad jokes],
        [I once killed a fly with a rubber band],
      )
    ]
  ],
  main-content: [
    #section(title: "Profile")[
      Senior platform engineer. I build the paved roads and tooling that product teams use to get from code to production: Kubernetes operators in Go, Istio extensions in Rust, and the GitOps and CI/CD around them. AWS, Google Cloud and Azure.
    ]

    #section(title: "Experience")[
      #section-element(
        title: "Senior Cloud Platform Engineer @ Capital on Tap",
        info: [London, UK | _Mar 2026 --- Present_],
        [
          Business credit card company, run as a neobank through an app. Azure, Kubernetes and Istio.
          #list(
            [*Service authentication.* I led the company's Service Authentication initiative and proposed its core: an Istio WASM plugin I wrote in Rust, running centrally in the service mesh. Services allowlist the SPIFFE IDs allowed to call them, so service-to-service traffic is explicitly permitted rather than open. External parties get an OIDC path into our clusters, replacing legacy x-api-key headers.],
            [*Azure DevOps to GitHub.* Delivered the CTO's move to GitHub for about 1,000 repositories across 50 teams. GitHub Actions became the standard for pipelines and workflows, which matches the skills most engineers already have and makes it easier to integrate AI tools and services.],
            [*Redis migration.* Azure Cache for Redis reached end of life, so I moved our services to Azure Managed Redis without developers having to do anything. A small bridge service sat between the old and new instances and replicated in both directions during the move, while services were repointed in the background.],
            [*OpenBao.* As the company moves from Octopus Deploy to GitHub Actions and Backstage, I proposed OpenBao, the open-source fork of HashiCorp Vault, for secrets and built the proof of concept. Services get their secrets through the External Secrets Operator, with finer access control than Octopus allowed.],
          )
        ],
      )

      #section-element(
        title: "Senior Platform Engineer @ Expedia Group",
        info: [London, UK | _Oct 2022 --- Mar 2026_],
        [
          Global travel platform. Shared Kubernetes platform of about 500 clusters on AWS running about 3,000 services, with the platform team split across three locations. Contract, converted to permanent.
          #list(
            [*Overwhelm.* The platform's in-house Go operator and the paved road for 250+ product teams. A team describes its service in one manifest it can read and understand (deployment via Helm and Argo CD, ConfigMaps, secrets) instead of configuration spread across many files. Before it, deployments were a minefield of bad configuration.],
            [*Rollback design.* My main contribution to Overwhelm. Argo CD's native rollback only reverted the container image, so a bad ConfigMap or secret change could still leave a service broken. I designed the operator to snapshot every resource it owns and, if the service fails to reconcile within a set time, revert all of them to the last good snapshot. I matched the FluxCD behaviour teams already knew, which made the move from Flux to Argo CD easier for them to trust.],
            [*Maintenance.* Fixed bugs and maintained Overwhelm and the platform's other in-house services, and kept their documentation up to date. It was regarded as some of the best in the company.],
          )
        ],
      )

      #section-element(
        title: "Senior Platform Engineer @ GoHenry",
        info: [London, UK | _Mar 2021 --- Oct 2022_],
        [
          Kids' banking app. Kubernetes on Google Cloud, 800 microservices. I shared ownership of the cloud infrastructure with the platform team's lead engineer.
          #list(
            [*Istio migration.* Led the move from NGINX ingress to the Istio service mesh for all 800 services with zero downtime. We ran the old and new clusters side by side with every service in both, then shifted traffic across gradually over a day.],
            [*Cluster consolidation.* UK and US each had their own cluster per project, 8 in total. To cut cost, we merged them during the same migration so UK and US run from one cluster per project: 8 clusters down to 4, also with zero downtime.],
          )
        ],
      )

      #colbreak()
      #section-element(
        title: "Site Reliability Engineer @ 10x Banking",
        info: [London, UK | _Sep 2019 --- Mar 2021_],
        [
          Bank-as-a-service platform for tier 1 banks.
          #list(
            [Assigned mainly to JP Morgan, on the 10x platform that went on to become Chase UK.],
            [Owned the golden-signal metrics for the client environments and carried on-call, using Prometheus, Grafana, Alertmanager and PagerDuty.],
            [Worked across Kubernetes, Helm, Terraform and Concourse CI.],
          )
        ],
      )

      #section-element(
        title: "Software Delivery Engineer @ Widex",
        info: [Lynge, DK | _Oct 2018 --- Apr 2019_],
        [
          Hearing aid manufacturer. In the Software & Infrastructure Services team, whose users were the company's app developers.
          #list(
            [Maintained the iOS, Android and Windows desktop build pipelines.],
            [*Build farm automation.* The Mac Mini build machines were set up by hand, ad hoc. I automated them with Ansible so every machine was configured correctly, idempotently and kept up to date. Onboarding a newly bought machine took a single script, with no manual work after that.],
            [Wrote a Go exporter that put Jenkins build data into Prometheus.],
          )
        ],
      )

      #section-element(
        title: "Cloud Platform Engineer @ KMD",
        info: [Ballerup, DK | _Dec 2015 --- Sep 2018_],
        [
          Danish IT services company.
          #list(
            [One of two engineers who built and ran the "PaaS Engine", an internal cloud provider used by at least 500 internal projects. This was before Kubernetes.],
            [The engine, written in Python, scheduled services onto VMs from our bare-metal datacentre and set up their services and configuration. SaltStack managed the infrastructure underneath.],
            [The project was bought by IBM Cloud.],
          )
        ],
      )
    ]
  ],
)
