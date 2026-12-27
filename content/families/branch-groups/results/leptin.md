---
name: 'A retraction onto the first level'
order: 11
status: lean
lean: TopologyByExample.ThinBranch.leptin
---
## Statement

The [Leptin group](../../leptin-powers/index.md) $H_I$ on $I$
is a retract of $G$.

## Proof

Read off the letters whose length-one nodes belong to the support.
This gives a finite set by the [support bounds](supports.md).
Conversely send a finite set of letters to the support consisting
of the corresponding length-one nodes. This too gives a point of
the required group. Both maps are continuous since each countable
test pulls back to a countable test or the empty set. Reading off
the letters after the second map is the identity on $H_I$. $\blacksquare$
