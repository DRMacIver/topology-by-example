---
value: true
status: lean
lean: TopologyByExample.InfiniteCage.preconnectedSpace
---
We show that if $F$ and $G$ are closed subsets of $\mathbb{R}^3$ with $X \subseteq F \cup G$ and
$X \cap F \cap G = \emptyset$, then $X$ lies in one of them; this says that $X$ is connected.

*Claim: if a closed set $F$ contains infinitely many of the segments $A_k$, it contains every
$B_n$.* Let $(0, y, 0) \in B_n$, so $y > 0$. For every $k \ge y/3$ in the infinite set $J$ of indices
with $A_k \subseteq F$, the point $(1/k, y, 0)$ lies on $A_k \subseteq F$; these points converge to
$(0, y, 0)$ as $k \to \infty$ in $J$, and $F$ is closed, so $(0, y, 0) \in F$.

Now let $F$ and $G$ be closed sets with $X \subseteq F \cup G$ and $X \cap F \cap G = \emptyset$.
Each $D_n$ is connected (see [the result on the pieces](results/pieces.md)), so it lies in $F$ or in
$G$. One of the two, say $F$, contains infinitely many of the $D_n$, hence infinitely many of the
segments $A_k$, and by the claim every $B_n$. If some $D_n$ lay in $G$, the point $(0, 2n, 0)$ of
$B_n$ would lie in $X \cap F \cap G$. So every $D_n$ lies in $F$, and $X \subseteq F$. $\blacksquare$
