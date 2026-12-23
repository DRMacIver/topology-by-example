---
name: Closed subspaces of K-analytic spaces
kind: general
concerns:
  properties: [k-analytic]
status: lean
lean: TopologyByExample.CompactlyAnalytic.of_isClosedEmbedding
---
## Statement

Every closed subspace of a [K-analytic](../properties/k-analytic.md) space is K-analytic.

## Proof

Let $(K_f)$ be a family of compact sets for $X$ as in the definition and let $C\subseteq X$ be closed. The sets $K_f\cap C$ are
compact and cover $C$. If $K_f\cap C\subseteq U\cap C$ with $U$ open in $X$, then $K_f\subseteq U\cup(X\setminus C)$. So
$K_g\subseteq U\cup(X\setminus C)$, that is, $K_g\cap C\subseteq U$, for all $g$ near $f$. $\blacksquare$
