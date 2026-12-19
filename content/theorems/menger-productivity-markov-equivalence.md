---
name: Menger productivity implies Menger invariance under Markov equivalence among Lindelöf spaces
kind: general
status: lean
lean: TopologyByExample.CoverGames.MengerProductive.menger_of_markov
concerns:
  properties: [menger, completely-regular, lindelof, metrizable, separable]
  operators: [free-topological-group, product]
references:
  - source: spm-bulletin-11
    locator: 'Discussion following Corollary 3.4 and Problem 3.5, p. 4'
    note: 'The consistency of Menger invariance and the question of consistent failure.'
---
## Statement

Assume the product of any two separable metrizable
[Menger](../properties/menger.md) spaces is Menger.
Let $G$ be a group equipped with a topology and suppose
$i\colon X\to G$ and $j\colon Y\to G$ both have the
[Markov extension property for Hausdorff groups](menger-productivity-markov-range.md).
If $i$ is continuous, $X$ is Menger and $Y$ is
[completely regular](../properties/completely-regular.md) and
[Lindelöf](../properties/lindelof.md), then $Y$ is Menger.

## Proof

If $Y$ is empty, the empty selections suffice. Otherwise let
$(\mathcal U_n)_{n\in\mathbb N}$ be a sequence of open covers of $Y$.

*Encoding a cover.* Fix $n$. For each $y\in Y$ choose a member of
$\mathcal U_n$ containing $y$. Complete regularity gives a continuous
$t\colon Y\to[0,1]$ which vanishes at $y$ and is one outside the
chosen member. The sets $\{t<1/2\}$ cover $Y$. By Lindelöfness take a
countable subcover, listing its functions as $t_{nk}$ and the
corresponding cover members as $U_{nk}$ for $k\in\mathbb N$, with
repetitions if necessary.

For all $n,m\in\mathbb N$ set
$$
 a(y)_{nm}=\prod_{k<m}\max\{0,2t_{nk}(y)-1\}.
$$
Every coordinate is continuous. For each $y$ and $n$ some factor
vanishes, so $a(y)_{nm}=0$ for all sufficiently large $m$. On the
other hand, $a(y)_{nm}=1$ outside $\bigcup_{k<m}U_{nk}$.

*Selecting in a group.* Let $H$ be the additive subgroup of
$\mathbb R^{\mathbb N\times\mathbb N}$ consisting of matrices in which
each row is eventually zero. This condition is preserved by addition
and negation. The subspace topology makes $H$ a metrizable topological
group by [metrizability of countable powers](countable-power-metrizable.md).
The continuous map $a\colon Y\to H$ extends along $j$ to a continuous
homomorphism $\varphi\colon G\to H$. By the
[metrizable image theorem](menger-productivity-markov-range.md)
applied to $i$, the subgroup $\varphi(G)$ is Menger.

For each $n$ the open sets
$$
 W_{nm}=\{z\in\varphi(G):z_{nm}<1\},\qquad m\in\mathbb N,
$$
cover $\varphi(G)$ since row $n$ of every matrix is eventually zero.
Choose finite $F_n\subseteq\mathbb N$ so that the $W_{nm}$ with
$m\in F_n$ together cover $\varphi(G)$. From $\mathcal U_n$ take the
finitely many $U_{nk}$ with $k<m$ for some $m\in F_n$. For each
$y\in Y$ some selected $W_{nm}$ contains $\varphi(j(y))=a(y)$.
Then $a(y)_{nm}<1$, so one of the selected $U_{nk}$ contains $y$.
$\blacksquare$

Two Tychonoff spaces are *$M$-equivalent* if their
[Markov free topological groups](markov-free-topological-group.md)
are isomorphic as topological groups. The isomorphism identifies
their generator maps with embeddings into a common group having
the required extension property. For Lindelöf Tychonoff spaces the
theorem therefore applies in both directions. In particular, the
[assumptions yielding Menger productivity](menger-productivity-finite-products.md)
ensure that $M$-equivalent Lindelöf Tychonoff spaces agree on the
Menger property.
