---
name: 'Closed extensions preserve $\alpha_4$'
kind: transfer
operator: closed-extension
rule: all-implies
property: alpha-4
status: lean
lean: TopologyByExample.Alpha.closedExtension_iff
lean_proof: 'TopologyByExample.Alpha.closedExtension_iff.mpr h1'
---
## Statement

If $X$ has [property $\alpha_4$](../properties/alpha-4.md), then so
does its [closed extension](../operators/closed-extension.md).

## Proof

Suppose countably infinite sets $S_n$ converge to $x$ in $X^+$.
The added point $p$ is isolated, so $x\in X$. Removing $p$ from
each $S_n$ leaves countably infinite sets converging to $x$ in $X$,
since adjoining $p$ to an open neighbourhood of $x$ in $X$ gives
an open neighbourhood in $X^+$.

Apply $\alpha_4$ in $X$ to the remaining sets. The resulting set
still converges to $x$ in $X^+$ and meets $S_n$ for infinitely
many $n$. $\blacksquare$
