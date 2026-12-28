---
value: false
status: lean
lean: TopologyByExample.TestLayerColumns.not_countablyParacompact
---
Partition $I$ into nonempty sets $I_n$ for $n\in\mathbb N$. Take the
countable open cover by the sets
$$
U_n=Q\cup\bigcup_{i\in I_n} B_i.
$$
Since every $B_i$ is nonempty, a refinement needs a distinct nonempty
member for every $n$ to reach the lower points of $U_n$. In an open
refinement all these members meet the
[compact dense set](weakly-lindelof.md) $Q$. A locally finite family
can meet a compact set in only finitely many members. Indeed, cover
the compact set by finitely many neighbourhoods each meeting only
finitely many members. Thus no locally finite open refinement exists.
$\blacksquare$

In particular $X$ is
[not paracompact](../../theorems/paracompact-implies-countably-paracompact.md).
Since it is [extremally disconnected](extremally-disconnected.md),
[Baire](compact-open-basis.md) and
[countably metacompact](countably-metacompact.md), its components
[cannot all be open](../../theorems/extremally-disconnected-baire-open-components-countably-metacompact-implies-countably-paracompact.md).
