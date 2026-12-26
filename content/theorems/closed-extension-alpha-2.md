---
name: 'Property $\alpha_2$ in a closed extension'
kind: transfer
operator: closed-extension
rule: iff-all
property: alpha-2
status: lean
lean: TopologyByExample.Alpha.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$
has [property $\alpha_2$](../properties/alpha-2.md) if and only if $X$ does.

## Proof

*From $X$ to $X^+$.* Suppose countably infinite sets $S_n$ converge to
$x$ in $X^+$. The new point $p$ is isolated, so $x\in X$. Each trace
$S_n\cap X$ is countably infinite and converges to $x$ in $X$, since
every open neighbourhood of $x$ in $X$ becomes open in $X^+$ on adding $p$.

By $\alpha_2$ in $X$, some countably infinite set in the union of the
traces converges to $x$ and meets every trace in infinitely many points.
It still converges to $x$ in $X^+$ and meets each $S_n$ in infinitely
many points.

*From $X^+$ to $X$.* Property $\alpha_2$
[passes to subspaces](alpha-properties-hereditary.md). $\blacksquare$
