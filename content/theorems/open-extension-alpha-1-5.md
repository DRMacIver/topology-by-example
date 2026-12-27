---
name: 'Property $\alpha_{1.5}$ in an open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: alpha-1-5
status: lean
lean: TopologyByExample.Alpha.openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
has [property $\alpha_{1.5}$](../properties/alpha-1-5.md) if and only
if $X$ does.

## Proof

*From $X$ to its extension.* Let $S_n$ be pairwise disjoint countably
infinite sets converging to a common point $x$ in the extension.
If $x$ is the new point, the countably infinite union $\bigcup_n S_n$
converges to $x$ because the only neighbourhood of $x$ is the whole space.

If $x\in X$, take $T_n=S_n\cap X$. These sets remain pairwise
disjoint and countably infinite, and converge to $x$ in $X$ since
$X$ is [open in its extension](open-extension-open-subspace.md).
By $\alpha_{1.5}$ in $X$ there is a countably infinite set
$A\subseteq\bigcup_n T_n$ converging to $x$ with $T_n\setminus A$
finite for infinitely many $n$. The set $A$ still converges to $x$
in the extension. For the same indices $S_n\setminus A$ is finite,
since $S_n\setminus T_n$ contains at most the new point.

*From the extension to $X$.* Property $\alpha_{1.5}$
[passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
