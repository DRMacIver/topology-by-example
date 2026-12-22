---
name: Coherence of products of locally compact well-filtered spaces
kind: transfer
operator: product
clauses:
  - [~arg1.locally-compact, ~arg1.well-filtered, ~arg1.coherent, ~arg2.locally-compact, ~arg2.well-filtered, ~arg2.coherent, result.coherent]
status: lean
lean: TopologyByExample.coherentSpace_prod_of_locallyCompact_wellFiltered
lean_proof: >-
  fun a b c d e f ↦
  @TopologyByExample.coherentSpace_prod_of_locallyCompact_wellFiltered X Y _ _ a b c d e f
---
## Statement

The [product](../operators/product.md) of two
[locally compact](../properties/locally-compact.md),
[well-filtered](../properties/well-filtered.md),
[coherent](../properties/coherent.md) spaces is coherent.

## Proof

Write $x\leq z$ in the [specialisation preorder](../glossary/specialisation-preorder.md)
when every open neighbourhood of $x$ contains $z$.
In either factor, let $x$ and $y$ be limits of an
[ultrafilter](../glossary/filter-and-ultrafilter.md) $\mathcal U$.
Its set of limits $F=\bigcap_{A\in\mathcal U}\overline A$ is closed.

Consider the family of all compact saturated sets belonging to $\mathcal U$.
It contains arbitrarily small neighbourhoods of $x$ and of $y$. Indeed,
inside any open neighbourhood choose a compact neighbourhood and take its
saturation. This stays inside the original open set and is compact, since
any open cover of a set covers its saturation. By coherence the family
is closed under finite nonempty intersections. Every member meets $F$
by compactness, so by well-filteredness their intersection meets $F$.
Any point $z$ of this intersection in $F$ is a limit with $x,y\leq z$.

For an ultrafilter on the product with two limits, apply this argument
to the two projected ultrafilters. The pair of resulting points is a limit
above both original limits. Now let $K$ and $L$ be compact saturated subsets
of the product. Every ultrafilter containing $K\cap L$ has a limit in
$K$ and a limit in $L$. A common upper limit lies in $K\cap L$ by
saturation, proving compactness. $\blacksquare$
