---
name: The one-point compactification of a compactly generated KC space is KC
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.k2-space, ~arg1.kc-space, result.kc-space]
status: lean
lean: TopologyByExample.kcSpace_onePoint_of_compactlyGeneratedSpace
lean_proof: "fun h k ↦ @TopologyByExample.kcSpace_onePoint_of_compactlyGeneratedSpace X _ h k"
---
## Statement

If $X$ is [compactly generated](../properties/k2-space.md) and [KC](../properties/kc-space.md), its
[one-point compactification](../operators/one-point-compactification.md) $X^*$ is KC. In particular
this holds for every compactly generated Hausdorff space, such as a Hausdorff sequential space or
Hilbert space.

## Proof

Write $X^* = X \cup \{\infty\}$. The closed subsets of $X^*$ are of two kinds: the sets that contain
$\infty$ and meet $X$ in a closed subset of $X$, and the sets that miss $\infty$ and are compact and
closed in $X$. Let $K$ be a compact subset of $X^*$.

*Case $\infty \notin K$.* Then $K$ is a compact subset of $X$. It is closed in $X$ because $X$ is KC, so
it is closed in $X^*$.

*Case $\infty \in K$.* It suffices to show that $K \cap X$ is closed in $X$. Because $X$ is compactly
generated, it is enough to show that $K \cap X \cap C$ is closed in $C$ for every compact $C \subseteq X$.
We show that $K \cap C$ is closed in $X$. The set $C$ is closed in $X$, because $X$ is KC,
and it is compact, so $C$ is closed in $X^*$. Hence $K \cap C$ is a closed subset of the compact set $K$,
so it is compact. It lies in $X$, so it is a compact subset of $X$, and it is closed in $X$ because $X$
is KC. Thus $K \cap X$ meets every compact subset of $X$ in a closed set, so it is closed in $X$. $\blacksquare$
