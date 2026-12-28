---
name: Countable $\pi$-weight for compact spaces with a small diagonal
kind: implication
hypotheses: [compact, t2, small-diagonal, countable-chain-condition]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.SmallDiagonal.countablePiWeight
references:
- source: dow-hart-2012
  locator: Theorem 2.2
  note: The theorem there treats subspaces. The argument below also handles continuous images.
---
## Statement

A [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space with a [small diagonal](../properties/small-diagonal.md) that
satisfies the [countable chain condition](../properties/countable-chain-condition.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Let $X$ be compact Hausdorff with a small diagonal. We prove the conclusion
for any Hausdorff continuous image $f:X\to Y$ for which $Y$ satisfies
the countable chain condition. Taking $f$ to be the identity gives the
statement.

Suppose $Y$ has no countable $\pi$-base. Build an increasing chain
$(\mathcal B_\alpha)_{\alpha<\omega_1}$ of countable families of open
sets in $Y$, each containing $Y$ and closed under finite intersections.
At stage $\alpha$ choose a nonempty open $U_\alpha$ whose closure
contains no nonempty member of $\mathcal B_\alpha$. Indeed, some
nonempty open set contains no such member, and by regularity we can
shrink it. Add $U_\alpha$ and $Y\setminus\overline{U_\alpha}$ at the
next stage. For each nonempty $B\in\mathcal B_\alpha$ also add a nonempty
open set with closure inside $B$. Close under finite intersections and
take unions at limits.

Write $\mathcal B=\bigcup_\alpha\mathcal B_\alpha$. Choose a minimal
closed $F\subseteq X$ meeting $f^{-1}(\overline B)$ for every nonempty
$B\in\mathcal B$. Such a set exists by compactness and Zorn's lemma.
The shrinking condition implies that the trace $B^*=F\cap f^{-1}(B)$
is nonempty for each such $B$. These traces form a $\pi$-base on $F$.
Indeed, for open $V\subseteq X$ meeting $F$, minimality implies that
$F\setminus V$ misses one of the sets $f^{-1}(\overline B)$.

Say an open $V\subseteq X$ is refined at $\alpha$ if the traces of
members of $\mathcal B_\alpha$ contained in $V$ have dense union in
$F\cap V$. Every open $V$ is eventually refined. To see this, take a
maximal disjoint family of nonempty $B\in\mathcal B$ with $B^*\subseteq V$.
It is countable, so it occurs in some $\mathcal B_\alpha$. Every
nonempty relatively open part of $F\cap V$ contains a nonempty trace
$C^*$. By maximality, $C$ meets a selected $B$. Since
$B\cap C\in\mathcal B$, their traces meet as well. At any fixed stage,
refinement passes to finite intersections, by intersecting the relatively
open dense unions and using closure of the family under intersections.

Choose $x_\alpha\in U_\alpha^*$. There is a point
$y_\alpha\in F\setminus U_\alpha^*$ in the closure of every open
neighbourhood of $x_\alpha$ refined at $\alpha$. Indeed, any finite
intersection of such neighbourhoods contains some nonempty $B^*$ with
$B\in\mathcal B_\alpha$. The set $B\setminus\overline{U_\alpha}$ belongs
to $\mathcal B$ and is nonempty, so its trace gives a point outside
$U_\alpha^*$. Now apply compactness.

Every rectangle $V\times(X\setminus\overline V)$ with $V$ open receives
only countably many of the pairs $(x_\alpha,y_\alpha)$, since eventually
$V$ is refined. These rectangles cover the deleted square. In particular,
no pair recurs uncountably often. A small diagonal would give an
uncountable set of pairs whose closure misses the diagonal. This compact
closure lies in a finite union of the rectangles, a contradiction.
$\blacksquare$
