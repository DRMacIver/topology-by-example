---
name: Lifting a finite zero-dimensional cover to the Stone–Čech compactification
kind: general
concerns:
  properties: [normal, zero-dimensional, lindelof, countable-dimensional]
status: lean
lean: TopologyByExample.StoneCechPieces.countableDimensional
---
## Statement

Suppose a [normal](../properties/normal.md) space $X$ is the union of
finitely many [Lindelöf](../properties/lindelof.md)
[zero-dimensional](../properties/zero-dimensional.md) subspaces.
Then its [Stone–Čech compactification](../glossary/stone-cech-compactification.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Write $j:X\to\beta X$ for the canonical map and
$H(S)=\overline{j(S)}$ for $S\subseteq X$. For each piece $A$ of the
cover let $B_A$ consist of those $p\in\beta X$ for which
$$
p\in H(F)\cap H(G)\quad\Longrightarrow\quad A\cap F\cap G\ne\varnothing
$$
whenever $F,G$ are closed in $X$.

*The lifted sets cover.* If $p$ were in none of them, choose for
each $A$ a pair $F_A,G_A$ witnessing this. The intersection of all
these closed sets misses every piece, so is empty. The
[finite intersection theorem](stone-cech-finite-closed-intersection.md)
contradicts the fact that $p$ belongs to all their image closures.

*Clopen partitions lift.* First $B_A\subseteq H(A)$. Otherwise a
point $p\in B_A\setminus H(A)$ would have a closed neighbourhood $K$
disjoint from $H(A)$. With $F=j^{-1}(K)$, density gives $p\in H(F)$.
Taking $G=F$ contradicts $F\cap A=\varnothing$.

Suppose $P,Q$ form a clopen partition of $A$. Then $H(P)$ and $H(Q)$
cover $B_A$. They cannot meet there, since $P,Q$ are traces of closed
sets $F,G$ of $X$ with $A\cap F\cap G=\varnothing$. Their traces on
$B_A$ are therefore clopen.

*The lifts have clopen bases.* Take $p\in B_A$ and an open
neighbourhood $U$ of $p$ in $\beta X$. Take open neighbourhoods
$V,W$ of $p$ with $\overline V\subseteq W$ and $\overline W\subseteq U$.
In $A$ the traces of $j^{-1}(\overline V)$ and $j^{-1}(\beta X\setminus W)$
are disjoint closed sets. They lie in complementary clopen sets $P,Q$,
respectively. Indeed, take a
[disjoint open refinement](zero-dimensional-lindelof-implies-ultraparacompact.md)
of the cover by their complements and group the members according
to the complement chosen for each.

Now $H(Q)$ misses $V$, so $p\in H(P)$, and $H(P)\subseteq\overline W$.
Thus $H(P)\cap B_A$ is a clopen neighbourhood of $p$ in $B_A$
contained in $U$. This gives a finite cover of $\beta X$ by
zero-dimensional subspaces. $\blacksquare$
