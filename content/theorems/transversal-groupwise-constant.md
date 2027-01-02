---
name: 'The full transversal dichotomy at a constant point of a power'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.fullAt_power_iff_of_groupwise
---
## Statement

Fix $x\in X$ and an index set $I$ with at least two elements.
Write $\bar x$ for the constant point of $X^I$ with value $x$.
Suppose that if $|I|<\mathfrak b$ and
[cofinite capture on every row](transversal-all-rows.md) fails at
$x$, then $|I|<\mathfrak g$. Here $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md)
and $\mathfrak g$ the [groupwise density number](transversal-groupwise-ideals.md).

Then the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $\bar x$ if and only if both conditions hold.

* The [unrestricted full dichotomy](transversal-overlap.md) holds at $x$.
* If $x$ has a neighbourhood different from $X$, then $|I|<\mathfrak b$.

## Proof

*From $x$ to $\bar x$.* The number of coordinates with a proper
neighbourhood is $|I|$ if $x$ has one and zero otherwise. In the
latter case every set converges to $x$, so the whole space witnesses
cofinite capture on every row. Thus, if cofinite capture on every
row fails at $x$, the second condition gives $|I|<\mathfrak b$
and the hypothesis gives $|I|<\mathfrak g$. In either case the
[unrestricted criterion at a product point](transversal-groupwise-point.md)
gives the unrestricted dichotomy at $\bar x$, hence the disjoint
test there.

*From $\bar x$ to $x$.* The [local obstruction](transversal-groupwise-obstruction.md)
gives the second condition. To prove the first, take any array of
countably infinite rows converging to $x$. Enumerate its first
row without repetitions to get distinct points $b_n\to x$.
Split off one coordinate of the power. The constant tuples with
values $b_n$ in the remaining power are distinct because at
least one coordinate remains. They converge to the complementary
constant point. Using them as [labels](transversal-product-labels.md)
gives the unrestricted dichotomy at $x$. If no such array exists
there is nothing to test. $\blacksquare$

## Allowing overlaps in the power

With the same cardinal hypothesis the two conditions characterise
the unrestricted full dichotomy at $\bar x$ for every nonempty
$I$. Sufficiency was proved above without using a second coordinate.
For necessity vary one coordinate while fixing the rest at $x$.
The [pointwise passage to induced topologies](transversal-groupwise-point.md)
gives the unrestricted dichotomy at $x$. The same local obstruction
gives the bound. $\blacksquare$
