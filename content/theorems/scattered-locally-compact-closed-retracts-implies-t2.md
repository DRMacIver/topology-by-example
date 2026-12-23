---
name: Scattered locally compact spaces with closed retracts are Hausdorff
kind: implication
hypotheses: [scattered, locally-compact, closed-retracts]
conclusion: t2
status: lean
lean: TopologyByExample.ScatteredRetracts.t2Space
---
## Statement

Every [scattered](../properties/scattered.md) [locally compact](../properties/locally-compact.md) space
whose [retracts are closed](../properties/closed-retracts.md) is [Hausdorff](../properties/t2.md).

## Proof

Let $X$ be such a space. It is [T₁](closed-retracts-implies-t1.md). Call two distinct points *mates* if they have no
disjoint neighbourhoods, and suppose that some point has a mate. The proof constructs a retract that is not closed.

*The points $b$ and $a$.* As $X$ is scattered, the set of points with a mate has an isolated point $b$. So $b$ has an
open neighbourhood $U$ in which no other point has a mate. The set of mates of $b$ has an isolated point $a$. Since $X$
is locally compact and T₁, there is a compact neighbourhood $K$ of $a$ that contains neither $b$ nor any mate of $b$
other than $a$.

*A compact open neighbourhood of $b$.* If $W$ is an open set containing $a$, then the compact set $K\setminus W$
contains no mate of $b$, so it and $b$ have disjoint neighbourhoods. In particular this holds for
$K\setminus\operatorname{int}K$. The subspace $U$ is locally compact, Hausdorff and scattered, hence
[totally disconnected](scattered-t1-implies-totally-disconnected.md), and so it has a base of compact open sets.
Thus $b$ has a compact open neighbourhood $V\subseteq U$ disjoint from $K\setminus\operatorname{int}K$. Then
$$E=V\cap K=V\cap\operatorname{int}K$$
is open.

*The set $E\setminus W$ is closed for every open $W\ni a$.* Take an open neighbourhood $V'$ of $b$ that misses
$K\setminus W$. The set $V\setminus V'$ is compact, contains $E\setminus W$, and none of its points has a mate. A
point of $V\setminus V'$ outside the compact set $K\setminus W$ therefore has a neighbourhood missing $K\setminus W$.
So $E\setminus W=(V\setminus V')\cap(K\setminus W)$ is closed in $V\setminus V'$, hence compact. As its points have
no mates, every point outside it has a neighbourhood missing it, and it is closed in $X$.

*The retraction.* Let $r:X\to X$ fix the points of $E$ and send every other point to $a$. If $W$ is open and
$a\notin W$, then $r^{-1}(W)=E\cap W$ is open. If $a\in W$, then $r^{-1}(W)=X\setminus(E\setminus W)$ is open. So
$r$ is continuous and $E\cup\{a\}$ is a retract. Each neighbourhood $G$ of $b$ meets $E$, since the neighbourhood
$G\cap V$ of $b$ meets the neighbourhood $K$ of its mate $a$. Hence $b$ lies in the closure of $E\cup\{a\}$, but not
in this set. This contradicts the hypothesis that retracts are closed. $\blacksquare$
