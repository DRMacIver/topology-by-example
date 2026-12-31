---
name: The second player has a winning strategy in the Rothberger game on a fan of fences with Fortissimo endpoints
kind: general
concerns: {properties: [strategically-rothberger]}
status: lean
lean: TopologyByExample.FortissimoFence.strategy
---
## Statement

The [fan of fences](fortissimo-fence.md) is [strategically Rothberger](../properties/strategically-rothberger.md) for every set of labels.

## Proof

For any fixed level $t\in D\cup\{\infty\}$ the map $i\mapsto(i,t)$
is continuous from the [Fortissimo space](../spaces/fortissimo-uncountable/index.md)
on $I$. Indeed, if the inverse image contains $p$, its complement is
countable. This also holds for countable $I$.

Assign infinitely many innings to each of the countably many levels.
On the first inning for a level choose a set containing its distinguished
point. Enumerate the remaining uncovered points of that level, which are
at most countable. Use its remaining innings to cover these points in turn. $\blacksquare$
