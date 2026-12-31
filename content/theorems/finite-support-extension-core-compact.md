---
name: Core compactness of a finite support extension
kind: transfer
operator: finite-support-extension
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.FiniteSupportExtension.coreCompact_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ is [core-compact](../properties/core-compact.md) if and only
if $X$ is.

## Proof

Suppose $X$ is core-compact. Let $U$ be open in $F(X)$. For each
$x\in U\cap X$ take an open set $V_x$ in $X$ with
$x\in V_x\ll U\cap X$. Since [$X$ is open](finite-support-extension-open-embedding.md)
in $F(X)$, each $V_x$ is open there too. Moreover $V_x\ll U$, since
any open cover of $U$ restricts to one of $U\cap X$.

For $v_A\in U$ we have $A\subseteq U\cap X$. The set
$$
\{v_B:B\subseteq A\}\cup\bigcup_{x\in A}V_x
$$
is an open neighbourhood of $v_A$ contained in $U$. From any open
cover of $U$ take one member containing $v_A$. This covers all the
displayed vertices. Finitely many further members cover each $V_x$,
and $A$ is finite. Thus this neighbourhood is way below $U$.

Conversely, suppose $F(X)$ is core-compact. If $U$ is open in $X$,
it is also open in $F(X)$. For $x\in U$ take an open neighbourhood
$V\ll U$ there. This still works in $X$ since $V\subseteq U$ and
every open cover of $U$ in $X$ is one in $F(X)$. $\blacksquare$
