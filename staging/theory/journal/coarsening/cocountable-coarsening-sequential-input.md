---
name: Convergence in a cocountable coarsening of a sequential space
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.CocountableAt.tendsto_iff_of_sequential
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
For any mark $p\in X$ and sequence $u_n$ in $X$, convergence to $x$
is equivalent in $X$ and its
[cocountable coarsening](../operators/cocountable-coarsening.md) at $p$.

## Proof

*Convergence in the coarsening.* The coarser topology retains all old limits.

*Convergence in the original space.* Every countable closed
set remains closed, since its complement is open with countable
complement. The reverse identity is therefore
[sequentially continuous](countable-closed-test-sequential-continuity.md)
as well. $\blacksquare$
