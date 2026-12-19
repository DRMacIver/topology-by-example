---
name: Disjoint dense sets in uncountable Lindelöf homogeneous spaces under GCH
kind: general
concerns: {properties: [countable, lindelof, homogeneous]}
axioms: [gch]
status: lean
lean: TopologyByExample.disjoint_dense_of_lindelof_homogeneous_gch
---
## Statement

Under the [generalized continuum hypothesis](../axioms/gch.md), every
uncountable [Lindelöf](../properties/lindelof.md)
[homogeneous](../properties/homogeneous.md) space has two disjoint dense subsets.

## Proof

Let $X$ be such a space, of cardinality $\kappa$. We colour some points of
$X$ red or blue so that both colour classes are dense. The construction
depends on whether $X$ is a countable union of sets of size less than $\kappa$.

*A countable cover by smaller sets.* Suppose $X=\bigcup_{n\in\mathbb N}T_n$
with $|T_n|<\kappa$ for every $n$. For each $n$ in turn, first for red
and then for blue, we colour fewer than $\kappa$ further points so that
their closure contains $T_n$.

Let $B$ be the set of points already coloured and put
$\mu=\max(\aleph_0,|B|)$. Since only finitely many steps precede this one,
$\mu<\kappa$. Some $T_k$ has cardinality greater than $\mu$, since otherwise
their union would have cardinality at most $\mu$. There is a point $a$ whose
every neighbourhood meets $T_k$ in more than $\mu$ points. Otherwise the
open sets meeting $T_k$ in at most $\mu$ points would cover $X$ and a
countable subcover would give $|T_k|\le\mu$.

For each $y\in T_n$ choose a homeomorphism $h_y$ of $X$ onto itself taking
$a$ to $y$. Give the current colour to the points of
$$
\left(\bigcup_{y\in T_n} h_y(T_k)\right)\setminus B.
$$
This set has cardinality at most $|T_n|\cdot|T_k|<\kappa$. Each
neighbourhood of $y\in T_n$ meets $h_y(T_k)$ in more than $\mu$ points,
so at least one of them is outside $B$. Thus each final colour class has
every $T_n$ in its closure.

*No countable cover by smaller sets.* Well-order $X$ in the initial order
type of cardinality $\kappa$. Every countable subset is bounded, since
otherwise the initial segments ending at its members would form a countable
cover by smaller sets. Each such segment has at most $\kappa$ subsets by
the generalized continuum hypothesis. There are therefore at most $\kappa$
countable subsets of $X$.

For $x,y\in X$, choose a homeomorphism $e_{x,y}$ of $X$ onto itself taking
$x$ to $y$. For every $y$, countable $F\subseteq X$ and colour, we require
a $z\in X$ such that all $e_{x,y}(z)$ for $x\in F$ have that colour.
Process the requirements in order type $\kappa$. At each stage fewer than
$\kappa$ points have been coloured, since each of the earlier stages used
only countably many points and $\kappa$ is uncountable. The inverse images
of the coloured set under the countably many $e_{x,y}$ for $x\in F$ have
union of size less than $\kappa$. Choose $z$ outside that union and give
all the indicated images the required colour.

Let $A$ be either colour class and fix $y\in X$. Every countable subfamily
of the closed sets $e_{x,y}^{-1}(\overline A)$ for $x\in X$ has nonempty
intersection. By Lindelöfness they have a common point $x_0$. In particular
$y=e_{x_0,y}(x_0)\in\overline A$, proving density. $\blacksquare$
