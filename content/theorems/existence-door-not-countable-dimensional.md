---
name: 'Existence of a door space that is not countable-dimensional'
kind: general
concerns: {properties: [door, countable-dimensional, below-measurable]}
status: lean
lean: TopologyByExample.DoorSpace.exists_not_countableDimensional_iff
---
## Statement

A [door space](../properties/door.md) that is not
[countable-dimensional](../properties/countable-dimensional.md)
exists if and only if a measurable cardinal exists.

## Proof

The [cardinal bound for door spaces](door-below-measurable-implies-countable-dimensional.md)
shows that the existence of such a space implies the existence of a
measurable cardinal.

Conversely, on a set of measurable cardinality take a
[free countably complete ultrafilter](measurable-cardinal-ultrafilter.md)
$\mathcal F$. Declare the open sets to be $\varnothing$ and all members
of $\mathcal F$. Upward closure and closure under finite intersections
give a topology. For each subset the ultrafilter contains either that set
or its complement, so the space is a door space.

It is $T_1$ since the complement of every singleton belongs to the filter.
It is hyperconnected since nonempty open sets meet, and Baire since
every countable intersection of nonempty open sets is again a nonempty
open set and thus dense. If the space were countable-dimensional it
would [have at most one point](baire-hyperconnected-countable-dimensional-t1-implies-subsingleton.md),
a contradiction. $\blacksquare$
