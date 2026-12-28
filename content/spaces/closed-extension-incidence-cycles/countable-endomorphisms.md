---
value: true
status: lean
lean: TopologyByExample.IncidenceCycles.closedExtension_countableEndomorphisms
---
For any continuous $f:X^+\to X^+$, the set $F=\{x\in X:f(x)\in X\}$
is closed in $X$, since the original space is
[closed in the extension](../../theorems/closed-extension-closed-subspace.md).

If $F=X$, then $f|_X$ is a continuous self-map of $X$. There are
[only countably many](../incidence-cycles/countable-endomorphisms.md)
such maps. Otherwise $F$ is finite by the [definition of $X$](../incidence-cycles/index.md),
and $f|_X$ takes the value $p$ outside $F$. There are countably many
choices of the finite set $F$ and its images under $f$.
In both cases only the value $f(p)$ remains to be chosen from the
countable space $X^+$. $\blacksquare$
