---
name: Pol's space
aliases: []
cross_ids:
  pi-base: S000174
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Pol.nontrivial, lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.Pol.nontrivial"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.Pol.nontrivial}
lean:
  type: TopologyByExample.Pol.Space
  module: TopologyByExample.Spaces.PolSpace
references:
  - {source: pi-base, locator: S000174}
forms:
  subject: Pol's space
---
## Definition

Give the set $\omega_1$ of countable ordinals the discrete topology.
**Pol's space** has underlying set $\omega_1^{\mathbb N}$. Start with the
product topology and declare each of the sets
$$
B_\xi = \{x : x(n) < \xi \text{ for every } n \in \mathbb N\},
\qquad \xi < \omega_1,
$$
open. Take the coarsest topology satisfying these requirements.
