---
name: Lindelöf spaces with $G_\delta$ points lie below every measurable cardinal
kind: implication
hypotheses: [lindelof, gdelta-points]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.of_lindelof_gdelta
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) has
[cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Let $\mathcal U$ be a countably complete ultrafilter on the space.
Some point $x$ has every neighbourhood in $\mathcal U$. Otherwise
each point would have an open neighbourhood outside $\mathcal U$.
Countably many such neighbourhoods would cover the space, putting the
empty intersection of their complements in $\mathcal U$.

Write $\{x\}$ as the intersection of countably many open neighbourhoods
of $x$. Countable completeness puts $\{x\}$ in $\mathcal U$, so the
ultrafilter is principal. $\blacksquare$
