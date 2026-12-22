---
name: Countable spread in Fréchet–Urysohn compacta and countable extent in small spaces
kind: general
status: lean
lean: TopologyByExample.smallNormalExtent_iff_compact_countableSpread
concerns:
  properties: [compact, t2, completely-normal, separable, frechet-urysohn, countable-spread, first-countable, locally-compact, normal, countable-extent]
---
## Statement

The following assertions are equivalent.

1. Every [separable](../properties/separable.md) [first countable](../properties/first-countable.md) [locally compact](../properties/locally-compact.md) [normal](../properties/normal.md) [Hausdorff](../properties/t2.md) space of size at most $\aleph_1$ has [countable extent](../properties/countable-extent.md).
2. Every separable [completely normal](../properties/completely-normal.md) [Fréchet–Urysohn](../properties/frechet-urysohn.md) [compact](../properties/compact.md) Hausdorff space has [countable spread](../properties/countable-spread.md).

## Proof

*From extent to spread.* The [characterisation by $Q$-sets](small-normal-extent.md) rules out uncountable $Q$-sets in Cantor space. Let $D$ be a discrete subspace of a separable completely normal Fréchet–Urysohn Hausdorff space $X$. It is closed in an open subspace $U$ of $X$. Indeed, take the union of open sets isolating its points in $D$. Within each such open set the intersection with $D$ is a closed singleton. The subspace $U$ is still separable, normal and Fréchet–Urysohn. The [coding of closed discrete sets by sequences](small-normal-extent.md) produces a $Q$-set of size $|D|$, so $D$ is countable.

*From spread to extent.* If the first assertion fails, the same characterisation gives an uncountable $Q$-set $Q$. Take the one-point compactification $K$ of the [branch space on $Q$](small-normal-extent.md). The uncountable set of tips remains discrete and the countable set of nodes remains dense. The compact Hausdorff space $K$ is completely normal. Indeed, two sets each missing the closure of the other can be separated in the open branch space if neither contains $\infty$. If one contains $\infty$, first choose an open neighbourhood of $\infty$ whose closure misses the other set. Separate the two traces in the branch space, then add the neighbourhood to the first open set and remove its closure from the second.

It remains to show that $K$ is Fréchet–Urysohn. This part works for **any** set of branches. Only $\infty$ needs attention, by first countability elsewhere. Every compact subset of the branch space lies in finitely many whole branches with their tips together with finitely many additional nodes, by the open cover consisting of these branches and the isolated singletons.

Suppose $\infty\in\overline A\setminus A$. If $A$ contains infinitely many tips, a sequence of distinct such tips converges to $\infty$. Otherwise the set $E$ of nodes in $A$ is still infinite after removing any finite family of branches from $Q$. Indeed, if only finitely many nodes remained, then $A$ would lie in a compact union of those branches with their tips, the remaining nodes and the finitely many tips of $A$. Extend each node $s$ by zeros to a real $\widehat s\in 2^\omega$. Some $r\in 2^\omega$ has the following property. In each neighbourhood of $r$ there are extensions of infinitely many nodes of $E$ even after removing any finite family of branches from $Q$. Otherwise a finite subcover of Cantor space by witnessing neighbourhoods contradicts the property of $E$.

Choose distinct $s_n\in E$ such that $\widehat{s_n}$ agrees with $r$ on the first $n$ coordinates, avoiding the branch $r$ itself if $r\in Q$. For each $q\in Q$ different from $r$, fix a coordinate $i$ where they differ. For $n>i$ the only possible prefixes of $q$ among the $s_n$ have length at most $i$. There are only finitely many. Thus $(s_n)$ eventually leaves every compact subset of the branch space and converges to $\infty$. Thus $K$ is Fréchet–Urysohn and its tips give an uncountable discrete subspace, contradicting the second assertion. $\blacksquare$
