---
name: 'An open extension is $\alpha_3$ if and only if the space is'
kind: transfer
operator: open-extension
rule: iff-all
property: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
has [property $\alpha_3$](../properties/alpha-3.md) if and only if $X$ does.

## Proof

*From $X$ to its extension.* Let $S_n$ be countably infinite sets converging
to a common point. At the new point the whole space is the only neighbourhood,
so $\bigcup_n S_n$ works. At a point of $X$, each $S_n\cap X$ still converges
to that point in $X$, since $X$ is [open in the extension](open-extension-open-subspace.md).
Each intersection omits at most one point of $S_n$. Apply $\alpha_3$ in $X$
to these countably infinite intersections. The resulting set converges in
the extension and has infinite intersection with $S_n$ for infinitely
many indices $n$.

*From the extension to $X$.* The property
[passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
