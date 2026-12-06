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
          #list(
            [Wrote an Istio WASM plugin in Rust for service authentication. External providers now connect with OIDC instead of legacy x-api-key headers, and each service can allowlist the SPIFFE IDs allowed to call it.],
            [Led the move from Azure DevOps to GitHub: about 1,000 repositories across 50 teams.],
            [Migrated Azure Cache for Redis to Azure Managed Redis.],
            [Built an OpenBao proof of concept to replace secrets and config in Octopus Deploy. Services get their secrets through the External Secrets Operator.],
          )
        ],
      )

      #section-element(
        title: "Senior Platform Engineer @ Expedia Group",
        info: [London, UK | _Oct 2022 --- Mar 2026_],
        [
          Global travel platform. Shared Kubernetes platform of about 500 clusters on AWS running about 3,000 services, with the platform team split across three locations. Contract, converted to permanent.
          #list(
            [Built Overwhelm with the platform team: a Go operator that lets a team describe its service in one manifest (deployment via Helm and Argo CD, ConfigMaps, secrets) instead of config spread across many files. It became the paved road for 250+ product teams.],
            [Designed its rollback. Argo CD only reverted the container image, so a bad ConfigMap or secret could still leave a service broken. The operator snapshots every resource it owns and reverts all of them if the service fails to reconcile within a set time. I matched the FluxCD behaviour teams already knew, which made the move to Argo CD easier for them to trust.],
          )
        ],
      )

      #section-element(
        title: "Senior Platform Engineer @ GoHenry",
        info: [London, UK | _Mar 2021 --- Oct 2022_],
        [
          Kids' banking app. Kubernetes on Google Cloud, 800 microservices. I shared ownership of the cloud infrastructure with the platform team's lead engineer.
          #list(
            [Led the migration from NGINX ingress to the Istio service mesh with zero downtime, and merged 8 clusters (a US and a UK cluster per project) into 4 along the way.],
          )
        ],
      )

      #section-element(
        title: "Site Reliability Engineer @ 10x Banking",
        info: [London, UK | _Sep 2019 --- Mar 2021_],
        [
          Bank-as-a-service platform for tier 1 banks. Ran client Kubernetes environments with Helm, Terraform, Concourse CI and Prometheus/Grafana.
        ],
      )

      #section-element(
        title: "Software Delivery Engineer @ Widex",
        info: [Lynge, DK | _Oct 2018 --- Apr 2019_],
        [
          Hearing aid manufacturer. In the Software & Infrastructure Services team, whose users were the company's app developers.
          #list(
            [Maintained the iOS, Android and Windows desktop build pipelines, and automated provisioning of the build server farm.],
            [Wrote a Go exporter that put Jenkins build data into Prometheus.],
          )
        ],
      )

      #section-element(
        title: "Cloud Platform Engineer @ KMD",
        info: [Ballerup, DK | _Dec 2015 --- Sep 2018_],
        [
          One of two engineers on the "PaaS Engine", an internal cloud provider that gave internal projects compute instances from our bare-metal datacentre, built in Python and SaltStack. The project was bought by IBM Cloud.
        ],
      )
    ]
  ],
)
