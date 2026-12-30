---
name: 'A closed discrete subset of full cardinality from separated closures'
kind: general
concerns:
  properties: [meta-lindelof, countable-extent, t1]
status: lean
lean: TopologyByExample.ExtremalExtent.thin
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space whose open subspaces
are [meta-Lindelöf](../properties/meta-lindelof.md). Suppose
$D\subseteq X$ is uncountable and for every $A\subseteq D$
the closures of $A$ and $D\setminus A$ in $X$ are disjoint.

Then $D$ contains a discrete set of size $|D|$ that is closed in $X$.

## Proof

Let $\kappa=|D|$ and index $D$ without repetition as
$\{x_{ij}:i,j<\kappa\}$. For each function $f:\kappa\to\kappa$ let
$$
G_f=\{x_{i,f(i)}:i<\kappa\},\qquad
U_f=X\setminus\overline{D\setminus G_f}.
$$
Then $\overline{G_f}\subseteq U_f$ and $U_f\cap D=G_f$.

Take a point-countable open refinement $\mathcal V$ of the cover
$(U_f)_f$ of its union. Each $V\in\mathcal V$ contains at most
one entry of each row. We construct $g:\kappa\to\kappa$ so that
each $V$ contains at most one point of $G_g$ altogether.

At stage $i$ exclude every $V$ containing any point chosen at an
earlier stage. There are at most $|i|\cdot\aleph_0<\kappa$ excluded
members, each forbidding at most one entry of row $i$. Choose
$g(i)$ so that $x_{i,g(i)}$ misses them all. This works for singular
$\kappa$ as well.

Now $\overline{G_g}\subseteq U_g$, so each point of the closure
has an open neighbourhood in $\mathcal V$ meeting $G_g$ in at most
one point. By T₁ this makes $G_g$ closed and discrete. $\blacksquare$
