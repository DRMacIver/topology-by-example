---
name: Countable box product of the reals
cross_ids:
  pi-base: S000107
  steen-seebach: [109]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.BoxRealPower.Space
  module: TopologyByExample.Spaces.BoxRealProperties
references:
  - {source: pi-base, locator: S000107}
forms:
  subject: the countable box product of the reals
---
## Definition

The space consists of all real sequences. A basis consists of the sets
$\prod_{n\in\mathbb N}U_n$, where each $U_n$ is open in $\mathbb R$.
Every coordinate may be restricted independently.
