---
name: Reducing the full transversal dichotomy to exceptional fibres
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1]
status: lean
lean: TopologyByExample.Alpha.FullAt.iff_fibres_on
---
## Statement

Let $f:X\to Y$ [induce the topology](transversal-row-lift.md)
of $X$, and suppose the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $y=f(x)$. Let $E\subseteq Y$ and $d\in\mathbb N$ satisfy
$$
 |f^{-1}\{z\}|\le d\qquad(z\notin E).
$$

Then the full transversal dichotomy holds at $x$ if and only if the
[fibre multiplicity test](transversal-full-fibres.md) at $y$ holds
for rows contained in $E$.

## Proof

*From the dichotomy to the restricted test.* The multiplicity test
holds for all rows, hence for those contained in $E$.

*From the restricted test to the dichotomy.* We prove the fibre multiplicity
test on all of $Y$. Let $(T_i)$ be any rows in that test. Thus each $T_i$ is
countably infinite and converges to $y$, each point occurs in at most
as many rows as its fibre has elements, and every thinning admits a
set converging to $y$ that meets every thinned row.

For each $z\notin E$ give its occurrences distinct colours from a
palette of $d$ colours. Split each row into its $d$ colour classes
and its intersection with $E$. For each fixed colour the pieces
from different rows are disjoint.

Fix one of the $d+1$ parts, writing $R_i$ for its piece of $T_i$.
For every infinite set of indices $I$ we find an infinite $J\subseteq I$
and a set $A$ converging to $y$ with $R_i\setminus A$ finite
for all $i\in J$.

* If infinitely many $R_i$ for $i\in I$ are finite, take those
  indices for $J$ and put $A=\emptyset$.
* Otherwise retain the indices in $I$ with $R_i$ infinite, in
  increasing order. Any thinning of these pieces extends to a
  thinning of the $T_i$ by keeping all omitted rows unchanged.
  Thus a set converging to $y$ meets every piece of the thinning.
  For a colour, choose a point from each intersection to obtain
  a converging full transversal, and apply the dichotomy at $y$.
  For the pieces in $E$, apply the restricted test, since deleting
  occurrences preserves the multiplicity bound. Either argument
  gives $A$ and infinitely many successful indices $J$.

Starting with $I=\mathbb N$, repeat this step for the $d+1$ parts,
each time taking the preceding $J$ as the new $I$. The union of the
finitely many sets $A$ converges to $y$. On the final infinite set
of indices it misses only finitely many points of each part of the
row, hence only finitely many points of the row. This proves the
fibre multiplicity test on all of $Y$. $\blacksquare$

## Consequences

If $E$ is finite, there are no countably infinite rows in $E$.
Thus the dichotomy lifts when the fibres are uniformly bounded in
size outside finitely many exceptions. Taking $E=\emptyset$ gives
the case of a uniform finite bound.

More generally, suppose [$\alpha_1$](../properties/alpha-1.md)
holds at $y$ on $E$, meaning that the input rows are required to
lie in $E$. It gives a converging set containing all but finitely
many points of every such row. Thus the restricted test holds
regardless of fibre sizes over $E$.

If $y\in E$, the restricted test is equivalent to the full dichotomy
at $x$ in the subspace $f^{-1}(E)$. Indeed, restrict $f$ to this
subspace, keeping codomain $Y$. The restricted map induces the
subspace topology. Its fibres over $E$ are unchanged and all others
are empty, so its multiplicity test allows exactly these rows.

If $f$ is onto and $E$ is finite, $X$ satisfies the full dichotomy
if and only if $Y$ does. The implication from $Y$ to $X$ follows
pointwise. For the reverse implication, choose a section of $f$.
This embeds $Y$ in $X$ since the open sets in $X$ are precisely
the preimages of open sets in $Y$. Apply
[heredity](subspace-full-transversal.md).
