---
value: true
status: lean
lean: TopologyByExample.BranchTip.private_coherent
---
Let $K,L$ be compact saturated subsets of the extension. If either
consists entirely of isolated leaves, it is finite and so is the
intersection. Otherwise both contain the original tip $p$, since
every neighbourhood of an original point contains $p$.

Given an open cover of $K\cap L$, finitely many members cover its
trace on the tree, which is [compact](../branch-tip/noetherian.md).
Let $W$ be the trace of their union. It contains $p$, and the chosen
members also cover all leaves over $W$. Outside $W$ the tree is
covered by finitely many branches.

For each such branch $L_a$, put $D=L_a\setminus W$. The set consisting
of $D$ and all its leaves is closed, since $D$ is closed in the tree.
The sets $K$ and $L$ cannot both contain original points in $D$.
Indeed, any two such words are comparable, so saturation would put
the longer one in both sets, contrary to the choice of $W$.

Thus one of $K,L$ meets this closed set only in isolated leaves. That
intersection is compact and hence finite. Only finitely many points
of $K\cap L$ remain uncovered over each of the finitely many branches,
so finitely many further members complete the cover. $\blacksquare$
