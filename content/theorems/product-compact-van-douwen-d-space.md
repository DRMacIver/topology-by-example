---
name: "A D-space times a compact T₁ space"
kind: transfer
operator: product
clauses:
  - [~arg1.van-douwen-d-space, ~arg2.compact, ~arg2.t1, result.van-douwen-d-space]
status: lean
lean: TopologyByExample.VanDouwenDSpace.prod_compact
lean_proof: "fun h k t ↦ by let := k; let := t; exact TopologyByExample.VanDouwenDSpace.prod_compact h"
references:
  - source: gruenhage-2011-d-spaces
    locator: '§6, first paragraph, and §7 following Theorem 7.1'
    note: 'The compact-factor theorem of Borges and Wehrly.'
---
## Statement

If $X$ is a [D-space](../properties/van-douwen-d-space.md) and $Y$
is [compact](../properties/compact.md) and [$T_1$](../properties/t1.md),
then $X\times Y$ is a D-space.

## Proof

Projection onto $X$ is closed. Indeed, if $\{x\}\times Y$ misses a
closed set, cover the fibre by finitely many basic open rectangles
missing that set. The intersection of their first factors is a
neighbourhood of $x$ whose product with $Y$ also misses the set.
Each fibre is homeomorphic to $Y$, so the
[closed-map theorem](perfect-preimage-van-douwen-d-space.md) applies. $\blacksquare$
