---
property: hereditarily-lindelof
value: true
status: lean
lean: TopologyByExample.DiamondRows.Construction.power
lean_proof: 'TopologyByExample.DiamondRows.Construction.power C J'
---
Suppose a subspace has an open cover with no countable subcover.
For each $\alpha<\omega_1$ choose $z_\alpha$ outside the earlier
cover members, then a member containing $z_\alpha$. Take a basic
neighbourhood $U_\alpha$ of $z_\alpha$ whose intersection with the
subspace lies in that member. It is enough to require agreement
with $z_\alpha$ on a finite set of columns in finitely many factors.

Thin to an uncountable family with fixed factor positions. By the
$\Delta$-system lemma, thin again so that the column sets have
a common pairwise intersection $R$. Fix the bits on $R$ and the
size $m$ of each remaining part $s_\alpha$, listing its columns
in increasing order. If $m=0$, any later tuple belongs to every
earlier neighbourhood, which is impossible.

Now thin the finite sets of row values in the chosen positions
to a second $\Delta$-system. Fix the positions and values of the
rows in its common part. Also fix, for each position, the word of
length $m$ taken by its row on its own $s_\alpha$. These choices
require only finitely many further cases.

Apply the [simultaneous pattern theorem](../results/patterns.md)
to the tuples $s_\alpha$. Choose $\beta$ beyond the indices of
its countable subfamily, with all rows of $z_\beta$ outside the
common part avoiding the exceptional set. This is possible because
the remaining row sets are pairwise disjoint. For each such row
prescribe its word on $s_\beta$. Repeated rows prescribe the same
word. An earlier $s_\alpha$ realises all these words. On the common
rows agreement is automatic, and the bits on $R$ are fixed. Thus
$z_\beta\in U_\alpha$, a contradiction. $\blacksquare$
