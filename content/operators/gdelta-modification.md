---
name: '$G_\delta$ modification'
arity: 1
lean: TopologyByExample.GDeltaModification {arg1}
notation: '{arg1}_\delta'
phrase: 'the $G_\delta$ modification of {arg1}'
---
## Definition

The **$G_\delta$ modification** $X_\delta$ of a space $X$ has the
same underlying set as $X$, with a basis consisting of all countable
intersections of open subsets of $X$. These sets cover $X$ and are
closed under finite intersections.

## Notes

This is the [coarsest topology](../theorems/gdelta-modification-lift.md) finer than the given one that makes the
space a [P-space](../theorems/gdelta-modification-p-space.md).
[Continuous maps](../theorems/gdelta-modification-maps.md) remain
continuous when both spaces are modified. The
[specialization order](../theorems/gdelta-modification-specialization.md)
stays the same. A space with
[$G_\delta$ points](../theorems/gdelta-modification-discrete.md)
becomes discrete.

A [Lindelöf modification](../properties/lindelof-gdelta-modification.md)
imposes strong covering conditions on the original space.
