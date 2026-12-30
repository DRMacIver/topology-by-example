---
name: Compact fan over Ostaszewski’s space
aliases: [Ostaszewski fan]
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.OstaszewskiFan.nontrivial
    lean_proof: TopologyByExample.OstaszewskiFan.nontrivial required_pos_diamond
lean:
  type: TopologyByExample.OstaszewskiFan.Space required_pos_diamond
  module: TopologyByExample.Spaces.OstaszewskiFanConsequences
forms:
  subject: the compact fan over Ostaszewski’s space
references:
- source: ostaszewski-1976-perfectly-normal
  locator: "pp. 505–516"
  note: "the base space, constructed from diamond"
- source: encyclopedia-general-topology
  locator: "pp. 166, 175"
  note: "for the base space and the role of diamond"
---
## Definition

Assume [diamond](../../axioms/diamond.md). Let $O$ be
[Ostaszewski’s space](../ostaszewski-space/index.md). Take the
[one-point compactification](../../operators/one-point-compactification.md)
of the product $O\times(0,1]$. Write $a$ for the added point, the
**apex**. The cylinder is open with its product topology, and the
complements of its compact subsets form a neighbourhood basis at $a$.

## Description

Each $x\in O$ gives a ray from $a$ to $(x,1)$. Truncating the rays
simultaneously gives a [contraction](contractible.md). The outer
endpoints together with $a$ form a closed copy of the
[one-point compactification of $O$](../ostaszewski-compactification/index.md).
This copy prevents the fan from being [sequential](sequential.md).

Thus even among [contractible](contractible.md), [completely normal](completely-normal.md)
compact Hausdorff spaces, [sequential compactness](sequentially-compact.md)
can coexist with failure of the
[Fréchet–Urysohn property](../../properties/frechet-urysohn.md).
The [Proper Forcing Axiom](../../theorems/pfa-completely-normal-semilocally-contractible-implies-strongly-kc.md)
rules out this combination.
