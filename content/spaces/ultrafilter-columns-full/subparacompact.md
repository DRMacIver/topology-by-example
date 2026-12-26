---
value: true
status: lean
lean: TopologyByExample.UltrafilterColumns.subparacompact
lean_proof: TopologyByExample.UltrafilterColumns.subparacompact false
---
The argument applies also to the
[sparse columns](../ultrafilter-columns-sparse/index.md).
Two distinct labels $a,b$ differ at some bit $k$, so
$C_a\cap C_b\subseteq\bigcup_{n\le k}R_n$.
An ultrafilter containing a finite union contains at least one of its
members. Thus each point of $X$ outside all the $\widehat R_n$
belongs to exactly one $\widehat C_a$.

Fix an open cover. At stage $n$ retain $\widehat R_n$ and remove it
from every other row and every column. The resulting sets are compact
and open. Partition each into finitely many clopen pieces subordinate
to the given cover. Indeed, take a finite cover by members of the
[compact open basis](compact-open-basis.md) inside the set and subordinate
to the cover, then subtract earlier members from each in turn.

At this stage each point of $\widehat R_n$ belongs to exactly one piece.
Every point outside the rows belongs to exactly one at every stage.
$\blacksquare$

Thus $X$ is
[submetacompact](../../theorems/subparacompact-implies-submetacompact.md)
and [countably metacompact](../../theorems/submetacompact-implies-countably-metacompact.md).
