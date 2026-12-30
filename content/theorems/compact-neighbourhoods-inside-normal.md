---
name: Compact neighbourhoods inside a normal neighbourhood
kind: general
concerns: {properties: [regular, feebly-compact, normal, t1, countably-compact, compact, locally-compact]}
status: lean
lean: TopologyByExample.LabelledCylinders.compact_inside_normal
---
## Statement

Let $X$ be [regular](../properties/regular.md) and
[feebly compact](../properties/feebly-compact.md). Suppose every
closed [countably compact](../properties/countably-compact.md)
subspace is compact. If $x$ has a neighbourhood which is
[normal](../properties/normal.md) and [$T_1$](../properties/t1.md)
as a subspace, then every neighbourhood of $x$ contains a compact
neighbourhood of $x$.

## Proof

Let $U$ be the normal $T_1$ neighbourhood and $W$ any neighbourhood
of $x$. By regularity choose an open $V$ containing $x$ with
$\overline V\subseteq U\cap W$. This closure is a closed subspace of
$U$, hence normal and $T_1$. It is also
[feebly compact](feebly-compact-regular-closed.md), so
[pseudocompact](feebly-compact-implies-pseudocompact.md).
Normality now gives [limit point compactness](normal-pseudocompact-implies-limit-point-compact.md),
and $T_1$ gives [countable compactness](t1-limit-point-compact-implies-countably-compact.md).
By the hypothesis on closed subspaces, $\overline V$ is compact.
$\blacksquare$
