---
name: Countable closed sets miss all the added points
order: 2
status: lean
lean: TopologyByExample.EscapingBranches.countable_closed
---
## Statement

Every countable closed set in the extension is contained in $X$.

## Proof

Every neighbourhood of a child contains its parent. A closed set
containing a vertex therefore contains all its children, one for
each real number. A closed set containing $p$ contains every vertex,
since every basic neighbourhood of a vertex contains $p$. There is
at least one tree, given by the constant sequence of empty sets.
$\blacksquare$
