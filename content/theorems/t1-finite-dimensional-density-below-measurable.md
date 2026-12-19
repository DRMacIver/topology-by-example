---
name: A bound below every measurable cardinal for finite-dimensional T₁ spaces
kind: implication
hypotheses: [t1, finite-dimensional, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.of_t1_finiteDimensional_density
lean_proof: "@TopologyByExample.BelowMeasurable.of_t1_finiteDimensional_density X t h1 h2 h3"
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[T₁](../properties/t1.md) space of
[density at most the continuum](../properties/density-at-most-c.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Fix a dense set $D$ of size at most $\mathfrak c$. Associate to each
point $x$ the family of subsets of $D$ containing the trace on $D$ of
some open neighbourhood of $x$. If finitely many points have the same
family, any choice of open neighbourhoods of those points has nonempty
intersection. Indeed, each of the traces contains the trace of a
neighbourhood of the first point. The intersection of those finitely
many neighbourhoods meets $D$.

Let $n$ bound the covering dimension. If distinct points
$x_0,\ldots,x_{n+1}$ all had the same family, take the open cover
whose $i$th member omits precisely the other $n+1$ points. Shrink it
to an open cover of multiplicity at most $n+1$. The $i$th member still
contains $x_i$, so all $n+2$ members intersect, a contradiction.

Thus the map to $\mathcal P(\mathcal P(D))$ has finite fibres. The
target lies below every measurable cardinal by
[closure under power sets](cardinality-at-most-2-to-c-implies-below-measurable.md).
The [countable fibre argument](below-measurable-countable-fibres.md)
finishes the proof. $\blacksquare$
