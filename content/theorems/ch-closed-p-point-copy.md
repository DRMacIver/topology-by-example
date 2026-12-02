---
name: A closed remainder copy making a prescribed point a P-point
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.StoneCechRemainder.exists_closed_pPoint_copy
references:
  - {source: van-mill-1986-puncture, locator: 'Lemma and proof, pp. 81–82'}
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

Assume the continuum hypothesis. For every $p\in\mathbb N^*$ there is a
closed subspace $K\subseteq\mathbb N^*$ containing $p$ such that
$K\cong\mathbb N^*$ and $p$ is a [P-point](ch-p-point-homogeneity.md) of $K$.
The P-point property here concerns neighbourhoods in the subspace $K$.

## Proof

If $p$ is already a P-point, take $K=\mathbb N^*$. Otherwise there is a
countable union $U$ of clopen sets with $p\in\overline U\setminus U$.
Indeed, a countable family of neighbourhoods whose intersection is not a
neighbourhood can be refined to clopen neighbourhoods; their complements
have the required union.

Under CH, enumerate all clopen neighbourhoods of $p$ as
$(C_\alpha)_{\alpha<\omega_1}$. Recursively choose nonempty clopen sets
$E_\alpha$ that are pairwise disjoint, avoid $\overline U$, and satisfy
$$E_\alpha\subseteq\bigcap_{\beta\le\alpha}C_\beta.$$
At stage $\alpha$, the earlier pieces form a countable clopen union
disjoint from $U$. The F-space property makes their closures disjoint,
so $p$ lies outside the closure of the earlier pieces. The intersection
of the prescribed neighbourhoods, $\mathbb N^*\setminus U$, and the
complement of that earlier closure is a nonempty G-delta. It has nonempty
interior, from which a new nonempty clopen piece can be chosen. Since this
piece is open and misses $U$, it also misses $\overline U$.

Put $Y=\overline{\bigcup_\alpha E_\alpha}$. Then
$$Y\cap\overline U=\{p\}.$$
Every neighbourhood of $p$ contains a later piece, giving $p\in Y$.
For $y\ne p$, choose $C_\mu$ excluding $y$. All pieces with index at least
$\mu$ lie in $C_\mu$, so any such $y\in Y$ belongs to the closure of the
countable initial union. That closure is disjoint from $\overline U$.
The point $p$ is a P-point of $Y$: a sigma-compact subset of $Y$ avoiding
$p$ misses $\overline U$, and can be enlarged to a countable clopen union
still missing $\overline U$. The F-space separation property keeps its
closure away from $p$.

Choose $x_\alpha\in E_\alpha$, set $D=\{x_\alpha:\alpha<\omega_1\}$,
and define
$$K=\overline D\setminus D.$$
Each $E_\alpha$ meets $\overline D$ in just $x_\alpha$. Consequently
$K=\overline D\setminus\bigcup_\alpha E_\alpha$ is closed. The tail
condition gives $p\in\overline D$, while $p\notin D$, so $p\in K$.
Since $K\subseteq Y$, the point $p$ remains a P-point in $K$.

A countably infinite subfamily of the $x_\alpha$ has closure homeomorphic
to $\beta\mathbb N$. To see this, separate the clopen unions belonging to
any subset of its indices and to its complement. The resulting ambient
clopen realizes that subset on the chosen points. Extending the family
from ordinary ultrafilters therefore gives an injective continuous map
onto its closure. Its remainder is a copy of $\mathbb N^*$.

For $y\in K\setminus\{p\}$, a clopen neighbourhood missing a suitable
$C_\mu$ identifies a neighbourhood of $y$ with an open part of such a
countable initial remainder. Every nonempty G-delta meeting this
neighbourhood has infinite interior. At $p$, a G-delta containing $p$ is
a neighbourhood because $p$ is a P-point. Every neighbourhood of $p$ in $K$
contains the remainder of a countably infinite tail subfamily, hence
contains infinitely many points.

Thus $K$ is compact Hausdorff and zero-dimensional, has weight at most
$\mathfrak c$, inherits countable clopen separation, and every nonempty
G-delta in $K$ has infinite interior. The clopen back-and-forth construction
of the [Parovičenko characterization](parovicenko-characterization.md)
gives $K\cong\mathbb N^*$.
$\blacksquare$
