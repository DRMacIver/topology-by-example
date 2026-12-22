---
name: Perfect normality in Lindelöf spaces with the countable chain condition
origin: here
literature_search: 'We checked results on first-countable hereditarily normal spaces with the countable chain condition, S-spaces and hereditary Lindelöfness, without finding a ZFC answer for arbitrary character.'
status: open
axioms: [diamond]
properties: [t2, lindelof, countable-chain-condition, completely-normal, perfectly-normal]
combinations: [[t2, lindelof, countable-chain-condition, completely-normal, ~perfectly-normal]]
---
## Statement

Can one construct in ZFC a [Hausdorff](../properties/t2.md),
[Lindelöf](../properties/lindelof.md), [completely normal](../properties/completely-normal.md)
space with the [countable chain condition](../properties/countable-chain-condition.md)
that is not [perfectly normal](../properties/perfectly-normal.md)?

## Discussion

Equivalently, can such a space fail to be hereditarily Lindelöf?
Indeed, [perfect normality suffices](../theorems/lindelof-perfectly-normal-implies-hereditarily-lindelof.md)
in a Lindelöf space, and [the converse](../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md)
holds for regular spaces.

Under [diamond](../axioms/diamond.md), take the
[one-point compactification of Ostaszewski’s space](../spaces/ostaszewski-compactification/index.md).
It is compact Hausdorff, completely normal and hereditarily separable.
It [fails to be sequential](../spaces/ostaszewski-compactification/sequential.md),
so it cannot be first countable. A
[perfectly normal compact space would be first countable](../theorems/countably-compact-perfectly-normal-implies-first-countable.md).

Requiring the example to be nonseparable gives an equivalent existence
question. Take the disjoint sum with
[Moore’s L-space](../spaces/moore-zfc-l-space/index.md). A finite sum
preserves all four hypotheses, and perfect normality of the sum would
imply perfect normality of the original clopen summand.

The following dichotomy narrows the search for an example.
An example either contains an uncountable discrete subspace or
contains a regular hereditarily separable space that is not Lindelöf
(an S-space). Indeed, choose a subspace with an open cover having
no countable subcover. At each countable ordinal choose a point
outside the previously chosen cover members and then a member covering
it. Each chosen member contains only countably many of the chosen
points, so the resulting subspace is not Lindelöf. Each point has a
neighbourhood missing all later points.

If a subset of these points is nonseparable, choose successively in
it points outside the closure of their predecessors, always increasing
the original indices. This is possible since every initial segment
is countable. The resulting uncountable set is discrete, by intersecting
the neighbourhoods missing later points with the complements of the
closures of earlier ones. Otherwise the chosen subspace is an S-space.
