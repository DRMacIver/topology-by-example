---
value: false
status: lean
lean: TopologyByExample.CountableComplementExtension.not_countablyMetacompactSpace
---
Enumerate the rational numbers without repetition and let $F_n$ be their tails.
These sets are closed, since every countable set is closed, and decrease to the
empty set. Each tail is dense in the Euclidean real line.

Every open set containing $F_n$ is dense in the countable complement extension.
Indeed, write such a set as $U\setminus C$, where $U$ is Euclidean open and $C$
is countable. Then $U$ is Euclidean dense. For any nonempty open set
$V\setminus D$, the Euclidean open set $U\cap V$ is nonempty and remains
nonempty after removing the countable set $C\cup D$.

If the space were countably metacompact, the
[decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md)
would give open supersets $G_n\supseteq F_n$ with empty intersection.
But the space is [Baire](baire.md), so the intersection of these dense open
sets is dense and nonempty, a contradiction. $\blacksquare$
