---
value: true
status: lean
lean: TopologyByExample.BranchTails.noInfiniteDiscrete
---
Any set $D$ meeting each row at most once is compact. First consider
$D\cap C_b$. An open neighbourhood of a point there can miss only
finitely many points of $D\cap C_b$, since its complement lies in
finitely many rows and finitely many other branch sets. Thus
$D\cap C_b$ is compact.

If $D$ is nonempty, take one member of an open cover meeting $D$.
The rest of $D$ lies in finitely many compact sets $D\cap C_b$ and
finitely many singletons from $D$, so finitely many more members
suffice.

Now every discrete subspace meets each row at most once, since an
open set containing the higher of two points in a row contains the
lower one too. The subspace is therefore compact and discrete,
hence finite. $\blacksquare$
