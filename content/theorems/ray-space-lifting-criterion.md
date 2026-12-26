---
name: A sequence criterion for relative lifting through the ray projection
kind: general
concerns: {operators: [ray-resolution], properties: [metrizable, sequential]}
status: lean
lean: TopologyByExample.RaySpace.lifts_iff
---
## Statement

For a space $X$ the [ray projection](../operators/ray-resolution.md)
$\pi:R(X)\to X$ has the
[relative lifting property for metrizable spaces](ray-space-lifting.md)
if and only if every sequence converging to $p\in X$ eventually
has terms equal to $p$ or strictly above $p$ in specialisation.

## Proof

*The sequence condition gives lifting.* Give the same label set the
topology of upper sets for the partial order obtained by adjoining
equality to strict specialisation. This is an
[Alexandrov $T_0$ topology](ray-space-quotient.md). It gives the
same ray space, since the strict comparisons are unchanged.

Any continuous map $g$ from a metrizable space into the original
space remains continuous into the upper set topology. Indeed, for
each sequence converging to $z$ the image sequence is eventually
in the principal upper set of $g(z)$ and hence in every upper set
containing $g(z)$. This suffices by first countability of the
domain. Apply [relative lifting](ray-space-lifting.md) in the
upper set topology.

*Lifting gives the sequence condition.* Given $p_n\to p$, map
$\{0\}\cup\{1/(n+1):n\geq0\}$ to $X$ by sending $0$ to $p$
and $1/(n+1)$ to $p_n$. This is continuous. Prescribe $(p,1)$
as the lift at $0$. A continuous lift has its sequence of values
eventually in a basic neighbourhood of $(p,1)$, whose labels are
all equal to or strictly above $p$. $\blacksquare$
