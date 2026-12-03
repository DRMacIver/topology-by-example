---
name: Existence and empty interior of the collapsed set
status: lean
lean: TopologyByExample.CollapsedErdosInfinity.collapsedSet_spec
---
## Statement

There is a countably infinite closed discrete subset $A$ of $X$ containing $p$.

## Proof

The space $X$ is [second countable](../../complete-erdos-dispersion-space/second-countable.md), hence Lindelöf, and is not compact because it is [not σ-compact](../../complete-erdos-dispersion-space/sigma-compact.md). Since every countably compact Lindelöf space is compact, $X$ is not countably compact. Because $X$ is [completely metrizable](../../complete-erdos-dispersion-space/completely-metrizable.md) and therefore T₁, the accumulation-point characterisation of countable compactness yields an infinite subset $D \subseteq X$ with no accumulation point in $X$; such a set is closed and discrete.

Choose a countably infinite subset $E \subseteq D$, and set $A = E \cup \{p\}$. Every subset of a closed discrete set is closed and discrete, so $E$ and $E \setminus \{p\}$ are closed and discrete in $X$. Because $\{p\}$ is also closed, $A$ is closed and countably infinite. Moreover, $A$ is discrete: each $x \in E \setminus \{p\}$ has an open neighbourhood $U_x$ in $X$ with $U_x \cap E = \{x\}$, so $(U_x \setminus \{p\}) \cap A = \{x\}$, while $X \setminus (E \setminus \{p\})$ is an open neighbourhood of $p$ meeting $A$ only at $p$. $\blacksquare$
