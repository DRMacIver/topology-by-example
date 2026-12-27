---
property: countably-many-open-sets
value: true
status: lean
lean: TopologyByExample.WordSum.countablyManyOpenSets
---
Each block is an interval of integers. If an upper set meets a block
without containing it, any omitted point of that block bounds the
intersection below. Its least point is then the least point of the
whole upper set. There are only [countably many](countable.md)
possibilities for this point.

Otherwise the upper set is a union of whole blocks and is determined
by an upper set of the block indices. Those indices form the ordered
sum of three intervals of integers, one for $A$ followed by the copies
of $N$, one for the copies of $Z$, and one for $B$. Each interval has
only countably many upper sets, since every nonempty proper upper set
has a least point. Thus there are only countably many choices in this
case too. $\blacksquare$
