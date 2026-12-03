---
name: Closed subsets are G-delta
status: lean
lean: TopologyByExample.SorgenfreyLine.isGδ_of_isClosed_prod
references:
  - {source: heath-michael-1971, locator: "Lemma 2.3, pp. 186–187"}
---
## Statement

Every closed subset of the Sorgenfrey plane $\mathbb{S} \times \mathbb{S}$ is a $G_\delta$ set (a countable intersection of open sets).

## Proof

The Sorgenfrey plane $\mathbb{S} \times \mathbb{S}$ is homeomorphic to the two-fold power $\mathbb{S}^{\{0, 1\}}$, whose closed subsets are $G_\delta$ by the [finite-power theorem](../../../theorems/finite-sorgenfrey-powers-closed-gdelta.md). Homeomorphisms preserve closed sets and $G_\delta$ sets. $\blacksquare$
