---
value: false
status: lean
lean: TopologyByExample.Alpha.Tree.negative
---
For each word $d$ let $S_d$ consist of its immediate successors, obtained
by appending one natural number greater than all entries of $d$. This
is an infinite set meeting each branch in at most one point, so
[it converges to the root](results/convergence.md).

List the sets $S_d$ in a sequence using [countability](countable.md).
If $A$ meets every $S_d$, start at the root and repeatedly choose an
immediate successor in $A$. The successive words lie on the branch
indexed by their union. Thus $A$ cannot converge to the root, even
when only one point of each $S_d$ is required. $\blacksquare$
