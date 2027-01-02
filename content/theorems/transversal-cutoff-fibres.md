---
name: 'Covering closed sets by coordinate fibres in a finite Cantor power'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [product]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.Rich.cover
---
## Statement

Let $Z=2^{\mathbb N}$ be the [Cantor set](../spaces/cantor-set/index.md).
Suppose $\chi:Z\to\Gamma$ satisfies the
[simultaneous colouring condition](transversal-cutoff-colouring.md).
Fix $\gamma\in\Gamma$, a finite set $I$ and a subset $J\subseteq I$.

Let $K$ be closed in $Z^I$. Suppose there is no $z\in K$ with
$\chi(z_i)=\gamma$ for every $i\in J$. Then some countable
$E\subseteq Z$ satisfies
$$
 \forall z\in K\quad \exists i\in J\quad z_i\in E.
$$

## Proof

Call a set in $Z^I$ *small* if it is covered by countably many
coordinate fibres $\{z:z_i=w\}$ with $i\in J$ and $w\in Z$.
Equivalently it satisfies the conclusion, taking $E$ to be the
set of paths used in the cover. Conversely, given $E$, take the
fibres indexed by $J\times E$, a countable set since $J$ is finite.
Subsets and countable unions of small sets are small. If $J$ is
empty, the hypothesis forces
$K=\varnothing$, so $E=\varnothing$ works.

Suppose $K$ is not small. We construct a map $F:Z\to K$ such that
each $t\mapsto F(t)_i$ for $i\in J$ is an embedding.

*Splitting a closed set.* For $x\in Z^I$ and $n\in\mathbb N$ put
$$
 B_n(x)=\{y\in Z^I:y_i\restriction n=x_i\restriction n
                         \text{ for all }i\in I\}.
$$
These boxes are clopen and form a countable base, since $I$ is
finite. Given a closed set $H\subseteq K$ that is not small, remove
from $H$ every small intersection of $H$ with a box. The union
removed is small. The remainder cannot be small.

Choose $x$ in the remainder. All points agreeing with $x$ at some
coordinate in $J$ lie in a finite union of coordinate fibres. Thus
we can choose $y$ in the remainder with $x_i\ne y_i$ for every
$i\in J$. For all sufficiently large $n$, the projections of
$B_n(x)$ and $B_n(y)$ are disjoint at each $i\in J$. Indeed, take
$n$ past a differing bit for each such $i$. Both $H\cap B_n(x)$
and $H\cap B_n(y)$ are closed and neither is small, by the choice
of $x$ and $y$.

*Following a branch.* Start with $K$ at the empty word. Give each
word of length $m$ two children by splitting its closed set as
above, taking $n\ge m+1$. Along the successive prefixes of $t\in Z$
the resulting nonempty closed sets are nested. Compactness of $Z^I$
gives a point in their intersection. The point is unique because
the first $m$ bits in every coordinate are fixed at depth $m$.
Call it $F(t)$.

Inputs agreeing below $m$ yield outputs agreeing below $m$ in every
coordinate, so $F$ is continuous. At the first bit where two inputs
differ, their branches enter children with disjoint projections in
each coordinate in $J$. Each corresponding coordinate map is
therefore a continuous injection from a compact space to a Hausdorff
space, hence an embedding.

Apply the colouring condition to these finitely many embeddings.
A common input $t$ gives $\chi(F(t)_i)=\gamma$ for every $i\in J$.
This contradicts the hypothesis on $K$. $\blacksquare$
