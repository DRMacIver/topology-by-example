---
name: Existence and empty interior of the collapsed set
status: lean
lean: TopologyByExample.CollapsedErdosInfinity.collapsedSet_spec
---
## Statement

There is a countably infinite closed discrete subset $A$ of $X$ containing $p$.

## Proof

The space $X$ is Lindelöf and not compact, since it is
[not σ-compact](../../complete-erdos-dispersion-space/sigma-compact.md).
A countably compact Lindelöf space is compact, so $X$ is not countably compact.
The accumulation-point characterization of countable compactness in T₁ spaces
gives an infinite subset $D$ with no accumulation point in $X$.
Such a subset is closed and discrete. Choose a countably infinite subset
$E\subseteq D$. Every subset of a closed discrete set is closed and discrete.
The set $A=E\cup\{p\}$ remains closed and discrete and is countably infinite.
$\blacksquare$
