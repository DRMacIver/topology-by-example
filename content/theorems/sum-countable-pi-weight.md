---
name: 'A disjoint sum has countable $\pi$-weight iff both summands do'
kind: transfer
operator: sum
rule: iff-all
property: countable-pi-weight
status: lean
lean: TopologyByExample.CountablePiWeight.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has
[countable $\pi$-weight](../properties/countable-pi-weight.md) if and
only if both $X$ and $Y$ do.

## Proof

*If both summands have countable $\pi$-weight.* Take a countable
$\pi$-base in each summand. Since the summands are open, the union
of the two families is a countable family of nonempty open sets in
the sum. Every nonempty open set in the sum meets some summand in
a nonempty open set, so it contains a member of that summand's
$\pi$-base.

*If the sum has countable $\pi$-weight.* From a countable $\pi$-base
of the sum, keep just the members contained in $X$. Every nonempty
open set in $X$ is open in the sum and therefore contains one of
the retained members. They form a countable $\pi$-base of $X$.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$.
$\blacksquare$
