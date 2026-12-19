---
value: true
status: lean
lean: TopologyByExample.LiphamUltrafilter.UltrafilterCopies.biconnectedSpace
---
## Proof

The space is connected, since any two nonempty open sets meet.

*A set $S$ with $X \setminus S \in F$ is totally disconnected.* Let
$a = (i, x)$ and $b$ be distinct points of $S$, and let $G$ be the
[star](index.md) of $X \setminus S$, an open set in $F$. Choose $n \ge 1$ so
large that $b$ is not in
$$
K = \{(i, w) : w \equiv x \pmod n\} .
$$
Both $K$ and $X \setminus K$ are translation-open, because
$n\mathbb{Z} \in p$. Hence $K \cup G$ and $(X \setminus K) \cup G$ are open. They
cover $X$, the first contains $a$, the second contains $b$, and their
intersection is $G$, which misses $S$. So no connected subset of $S$ contains
both $a$ and $b$.

*Conclusion.* Let $X = A \cup B$ with $A$ and $B$ disjoint and connected. As $F$
is an ultrafilter, one of $A$ and $B$, say $A$, does not belong to $F$. Then
$X \setminus A \in F$, so $A$ is totally disconnected and, being connected, has
at most one point. $\blacksquare$
