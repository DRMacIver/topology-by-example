---
value: false
status: lean
lean: TopologyByExample.Kannan.not_countablePiCharacter
---
Consider a proposed countable local $\pi$-base at the root of the open
tree $T_1$. Give the members contained in $T_1$ distinct natural numbers.
In the member numbered $n$, choose a node $x$, then a child $xa$ and a
grandchild $xad$ in the same member, with the row of $a$ greater than $n$.
This is possible by the tree condition on open sets and the ultrafilter
condition on rows.

Delete the chosen grandchildren from $T_1$. Each node loses only finitely
many children, since the row of its last letter bounds the numbers responsible
for these deletions. Thus the remainder is open. It contains the root but
contains no member of the proposed family. $\blacksquare$
