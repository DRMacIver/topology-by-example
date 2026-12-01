---
value: false
status: lean
lean: TopologyByExample.PointedIrrationalExtension.not_countablyMetacompactSpace
---
Enumerate the rational numbers without repetition and let $F_n$ be their tails.
Each $F_n$ is closed in the pointed irrational extension: every point outside
$F_n$ has a neighbourhood consisting of itself and irrational points. The
sets decrease to the empty set, but each is dense in the Euclidean real line.

If the space were countably metacompact, the
[decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md)
would give open supersets $G_n\supseteq F_n$ with empty intersection.
Every $G_n$ is dense, since [the closure of an open set agrees with its Euclidean
closure](results/closures-of-open-sets.md). The space is [Baire](baire.md), so the intersection of these dense open sets
is dense and nonempty, a contradiction. $\blacksquare$
