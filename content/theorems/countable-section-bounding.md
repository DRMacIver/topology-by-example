---
name: 'Bounding Borel maps on sets with an uncountable section'
kind: general
concerns:
  spaces: [baire-space, cantor-set]
status: lean
lean: TopologyByExample.IdealForcing.Representation.countable_section_bounding
---
## Statement

Put $X=\mathbb N^{\mathbb N}$, $Y=2^{\mathbb N}$ and $Z=X\times Y$.
For $S\subseteq X$ let $J_S$ consist of all subsets of Borel sets
$B\subseteq Z$ for which the section $B_x=\{y:(x,y)\in B\}$
is countable at every $x\in S$. A Borel set is *positive* for $J_S$
exactly when some section over $S$ is uncountable.

For every positive Borel set $B$ and Borel map $f\colon Z\to\mathbb N^{\mathbb N}$
there are a positive Borel $C\subseteq B$ and a $g\in\mathbb N^{\mathbb N}$
such that $f(z)(n)\le g(n)$ for every $z\in C$ and $n\in\mathbb N$.

## Proof

Take $x\in S$ with $B_x$ uncountable. The graph
$$
\{(y,t): y\in B_x,\ t=f(x,y)\}\subseteq Y\times\mathbb N^{\mathbb N}
$$
is Borel, since equality can be tested one coordinate at a time,
and is uncountable. It contains a
[copy of Cantor space](uncountable-borel-contains-cantor.md).
The first projection on that copy is injective. Its image $H$ is
therefore uncountable and compact, so $C=\{x\}\times H$ is positive
and Borel. The second projection of the copy equals $f[C]$ and is
compact. Its projection in each coordinate is finite, and the maxima
in these coordinates define $g$. $\blacksquare$
