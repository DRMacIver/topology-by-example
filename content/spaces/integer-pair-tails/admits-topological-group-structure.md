---
value: false
status: lean
lean: TopologyByExample.PairTails.not_admitsTopologicalGroupStructure
---
Let $K$ be the set of all $x\in X$ with $x_n'=0$ for all $n$.

*The set $K$ is nonempty, countable and closed in $X$, and has no isolated points.* It contains the zero sequence and is
closed. Its points do not belong to $P$, so they belong to $Q$ and have only finitely many nonzero terms. So $K$ is
countable. Given $x\in K$ and $k$, adding $(0,1)$ to the term $x_k$ gives another point of $K$ that agrees with $x$ in the
first $k$ places.

*The set $P$ is a dense $G_\delta$ in $X$.* It is the intersection over all $k$ of the open sets of those $x\in X$ that have
$x_n'\ne0$ for some $n\ge k$. Given $x\in X$ and $k$, replacing all terms from the $k$-th on by $(1,0)$ gives a point of $P$ that
agrees with $x$ in the first $k$ places.

*The space $X$ is a Baire space.* The set $P$ is also a $G_\delta$ in the completely metrizable space $S$, so it is completely
metrizable and hence a Baire space. A space with a dense Baire subspace is a Baire space.

*Claim: no nonempty countable closed subset $L$ of $X$ without isolated points is contained in $P$.* If $L\subseteq P$, then $L$ is
closed in $P$, so it is completely metrizable. By Baire's theorem a nonempty countable completely metrizable
space has an isolated point, a contradiction.

Suppose now that $X$ is a topological group for some multiplication. For $d\in K$ the right translation $g\mapsto gd$ is a
homeomorphism, so $\{g\in X:gd\in P\}$ is a dense $G_\delta$ in $X$. As $K$ is countable and $X$ is a Baire space, there is $g\in X$
with $gd\in P$ for all $d\in K$. So $gK\subseteq P$. The left translation by $g$ is a homeomorphism, so $gK$ is a nonempty
countable closed set without isolated points. This contradicts the claim. $\blacksquare$
