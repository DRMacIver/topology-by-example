---
value: false
status: lean
lean: TopologyByExample.BinaryLeafTree.not_countablyTightSpace
---
Fix a leaf $x$. A box about $x$ prescribes only finitely many bits.
Before the exceptional set is removed, the remaining bits vary freely,
giving uncountably many leaves in the box. Removing countably many
still leaves some leaf other than $x$ in the box.

Thus $x$ is in the closure of the set of all other leaves.
Every countable set $F$ of leaves is closed, since its complement is
$B(y,-1,2,F)$ for any $y\notin F$. So no countable subset of the
other leaves has $x$ in its closure. $\blacksquare$
