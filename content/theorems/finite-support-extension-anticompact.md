---
name: Anticompactness of finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.FiniteSupportExtension.anticompact_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
is anticompact if and only if $X$ is anticompact.

## Proof

Suppose $X$ is anticompact and $K\subseteq F(X)$ is compact. The
[union of its supports](finite-support-extension-local.md) is compact
in $X$, hence finite. This union contains $K\cap X$ and has only
finitely many subsets indexing vertices in $K$, so $K$ is finite.
Conversely, every compact subset of $X$ remains compact in $F(X)$.
$\blacksquare$
