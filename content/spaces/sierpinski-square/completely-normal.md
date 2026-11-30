---
value: false
status: lean
lean: TopologyByExample.SierpinskiSquare.not_completelyNormalSpace
---
Let $A = \{(1, 0)\}$ and $B = \{(0, 1)\}$. A point lies in the closure of $\{p\}$ exactly when every
open set containing it contains $p$. The open sets are
[the upper sets for the coordinatewise order](results/diamond-poset.md), so the closure of
$\{p\}$ is the set of points below $p$. Hence
$\overline{A} = \{(1, 0), (0, 0)\}$ and $\overline{B} = \{(0, 1), (0, 0)\}$, so
$\overline{A} \cap B = \emptyset$ and $A \cap \overline{B} = \emptyset$: the sets $A$ and $B$ are
[separated](../../properties/completely-normal.md).

Every open set containing $(1, 0)$ is an upper set, so it contains $(1, 1)$, and the same holds
for $(0, 1)$. So any open sets $U \supseteq A$ and $V \supseteq B$ both contain $(1, 1)$ and are
not disjoint. Hence the space is not completely normal. $\blacksquare$
