---
name: 'Baire powers and countable upper bounds'
order: 20
status: lean
lean: TopologyByExample.RayPowers.baire_iff
---
## Statement

The power $X$ is [Baire](../../../properties/baire.md)
if and only if every countable subset of $A$ is bounded above.

## Proof

*Upper bounds suffice.* Given dense open sets $U_n$ and a nonempty
open set $V$, pick $x_n\in U_n\cap V$. Choose a common upper bound
of these points coordinate by coordinate. By [specialisation](specialisation.md)
that point lies in $V$ and in every $U_n$.

*The Baire property gives upper bounds.* For $i\in I$ and countable
$S\subseteq A$, the open sets $\{x\mid x_i\ge a\}$ for $a\in S$
are dense by [hyperconnectedness](../values/hyperconnected.md).
Their intersection is nonempty, yielding an upper bound in coordinate $i$. $\blacksquare$
