---
value: true
status: lean
lean: TopologyByExample.IteratedBing.ccc
---
Suppose an uncountable family of pairwise disjoint nonempty open
sets is given. For each member choose a point in it and a finite
set of coordinates witnessing openness there. There are countably
many possible pairs consisting of the level and the size of the
coordinate set. Hence for infinitely many members these choices
give the same level $n$ and the same size $m$.

Each choice prescribes zeros and ones on $m$ coordinates of $Q_n$.
Two of these prescriptions agree on their common domain. To see
this, use induction on $m$, the case $m=0$ being immediate. If a
coordinate occurs infinitely often, restrict to infinitely many
prescriptions giving it the same value, omit it and use induction.
If every coordinate occurs only finitely often, fix any one
prescription. Only finitely many others have domains meeting its
finite domain, so one has disjoint domain.

Take the finite set of all coordinates given value one by either of
the two compatible prescriptions. This point of $X_{n+1}$ belongs to
both of the corresponding open sets, a contradiction. $\blacksquare$
