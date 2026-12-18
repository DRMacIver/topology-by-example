---
name: 'Countable completely normal locally connected spaces are $C$-spaces'
kind: implication
hypotheses: [countable, completely-normal, locally-connected]
conclusion: c-space
status: lean
lean: TopologyByExample.cSpace_of_countable_completelyNormal_locallyConnected
---
## Statement

Every [countable](../properties/countable.md) [completely normal](../properties/completely-normal.md)
[locally connected](../properties/locally-connected.md) space is a
[$C$-space](../properties/c-space.md).

## Proof

Write $y \le x$ when $y \in \overline{\{x\}}$. Call $y$ a strict
predecessor of $x$ if $y \le x$ and $x \not\le y$. Any two predecessors
of $x$ are comparable, since complete normality separates incomparable
points by disjoint open sets and every neighbourhood of a predecessor
contains $x$.

Every connected subspace is normal by complete normality and
[strongly connected by countability](connected-countable-implies-strongly-connected.md).
It is therefore [ultraconnected](normal-strongly-connected-implies-ultraconnected.md).
In particular, any two of its points have a common predecessor in it.

Let $U$ be an open neighbourhood of $x$. If $U$ contains a strict
predecessor $y$ of $x$, choose a connected open neighbourhood $V$ of $x$
disjoint from $\overline{\{y\}}$. For each $z\in V$ take a common
predecessor $w\in V$ of $x$ and $z$. Since $w$ is comparable with $y$
and does not lie below it, $y\le w\le z$. Hence
$V\subseteq \uparrow y\subseteq U$.

Otherwise choose a connected open neighbourhood $V$ of $x$ inside $U$.
Each $z\in V$ again has a common predecessor $w\in V$ with $x$.
Now $w\le x$ forces $x\le w$ by the absence of strict predecessors,
so $V\subseteq \uparrow x\subseteq U$. $\blacksquare$
