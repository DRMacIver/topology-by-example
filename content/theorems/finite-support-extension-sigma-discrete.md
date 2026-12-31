---
name: σ-discreteness of finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: sigma-discrete
status: lean
lean: TopologyByExample.FiniteSupportExtension.sigmaDiscrete_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ is [σ-discrete](../properties/sigma-discrete.md) if and only if
$X$ is σ-discrete.

## Proof

*From $X$ to the extension.* Keep a countable cover of $X$ by discrete
subspaces. For each $n\in\mathbb N$ add the set
$$
D_n=\{v_A:|A|=n\}.
$$
At $v_A\in D_n$ the open set $X\cup\{v_B:B\subseteq A\}$ meets $D_n$
only at $v_A$, since no proper subset of $A$ has size $n$. Thus each
$D_n$ is discrete and the enlarged cover is still countable.

*From the extension to $X$.* The
[inclusion of $X$](finite-support-extension-open-embedding.md) is a
[continuous injection](continuous-injection-sigma-discrete.md), so
σ-discreteness passes to $X$. $\blacksquare$
