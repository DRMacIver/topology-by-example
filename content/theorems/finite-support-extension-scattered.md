---
name: Scatteredness of finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.FiniteSupportExtension.scattered_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
is scattered if and only if $X$ is scattered.

## Proof

Suppose $X$ is scattered and $S$ is a nonempty subset of $F(X)$.
If $S$ meets $X$, an isolated point of $S\cap X$ is isolated in $S$
because [the original space is open](finite-support-extension-open-embedding.md).
Otherwise choose $v_A\in S$ with $|A|$ least. The open set consisting
of $X$ and all $v_B$ with $B\subseteq A$ meets $S$ only in $v_A$.
Conversely, scatteredness passes to every subspace. $\blacksquare$
