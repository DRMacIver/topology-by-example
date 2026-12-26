---
name: Covers and domains
properties:
- countably-metacompact
- metacompact
- paracompact
- subparacompact
- submetacompact
- meta-lindelof
- compact-open-basis
- core-compact
- c-space
- b-space
- sober
- well-filtered
- coherent
- scott
- extremally-disconnected
- baire
- weakly-lindelof
- quasi-sober
- alexandrov
- strongly-paracompact
order: 20
sparse:
  witnesses: certificates/covers-and-domains/witnesses.json
---
The specialisation order can force stronger refinements of
open covers. A [countable scattered space](../spaces/ultrafilter-fence-fan/index.md)
can be paracompact without being strongly paracompact. In a
[Scott space](../properties/scott.md), paracompactness gives
[compact neighbourhoods](../theorems/scott-paracompact-implies-weakly-locally-compact.md)
and even [star-finite refinements](../theorems/scott-locally-relatively-compact-implies-strongly-paracompact.md).
In a [$C$-space](../properties/c-space.md) the mere existence of
[refinements of finite order at some stage at each point](../theorems/c-space-submetacompact-implies-metacompact.md)
gives a single point-finite open refinement.

There is still considerable freedom. For example, take the
[crossed extension of the clique incidence space](../spaces/crossed-clique-incidence/index.md).
Every open cover has a point-countable open refinement. One can also
choose a sequence of open refinements of which at least one has finite
order at any given point. Yet some covers have no point-finite open
refinement. The [version using words](../spaces/crossed-word-incidence/index.md)
keeps the sequence of refinements while losing even the point-countable
refinement property.

Exactly $3{,}336$ combinations occur. Each of the twenty properties
holds on a finite [disjoint sum](../operators/sum.md) if and only if
it holds on every summand. Thus one can preserve all the required
positive properties while choosing a separate summand for
each property that should fail.
