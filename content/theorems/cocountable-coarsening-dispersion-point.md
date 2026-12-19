---
name: A connected cocountable coarsening of a totally disconnected space has a dispersion point
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.t1, ~arg1.totally-disconnected, ~result.connected, result.has-dispersion-point]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableAt.dispersionPoint
lean_proof: "fun ht hd h ↦ by let := ht; let := hd; exact (TopologyByExample.CocountableAt.dispersionPoint (p := Classical.choice)) h"
---
## Statement

Let $X$ be a nonempty [totally disconnected](../properties/totally-disconnected.md)
[$T_1$](../properties/t1.md) space. If its
[cocountable coarsening](../operators/cocountable-coarsening.md)
is [connected](../properties/connected.md), it has a
[dispersion point](../properties/has-dispersion-point.md).

## Proof

Take the chosen point $p$ of the nonempty space $X$. The complement of
$p$ has its original topology. Indeed, every relatively open subset
of the complement is open in $X$ since $\{p\}$ is closed there, and
is open in the coarsening since it misses $p$. Thus the complement
is totally disconnected. $\blacksquare$
