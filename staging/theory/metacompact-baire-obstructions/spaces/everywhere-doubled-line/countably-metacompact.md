---
value: false
status: lean
lean: TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
---
Enumerate the rational numbers without repetition and let $F_n$ be the
corresponding tails in the upper line. The upper line is closed and discrete,
so every $F_n$ is closed. These sets decrease to the empty set.

Every open set containing $F_n$ has dense trace on the lower line. Indeed,
near each upper point $(q,1)\in F_n$ it contains a punctured interval of the
lower line, so $q$ lies in the closure of its lower trace. The coordinates
of $F_n$ are dense in $\mathbb R$.

Countable metacompactness would give open supersets $G_n\supseteq F_n$ with
empty intersection, by the
[decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md).
Their lower traces would be dense open subsets of a copy of $\mathbb R$.
The Baire theorem gives a point in all these traces, contradicting the empty
intersection. $\blacksquare$
