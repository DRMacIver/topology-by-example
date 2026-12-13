---
value: false
status: lean
lean: TopologyByExample.RadialInterval.not_sigmaLocallyFiniteKNetwork
---
In the [wedge description](results/wedge.md), let the support of a set be the collection of lines on which it contains a nonzero point. Suppose $\mathcal{N}$ is a σ-locally finite $k$-network. Only countably many members have the origin in their closure, since every neighbourhood of the origin meets each such member and only finitely many can occur in each locally finite family. Denote this countable collection by $\mathcal{A}$.

For each member of $\mathcal{A}$ of infinite support, choose a nonzero point in it, using a new line at each step. The chosen points form a closed set $F$ missing the origin, since each line meets $F$ in at most one point. Choose a line outside the union of the finite supports of members of $\mathcal{A}$. This is possible since there are uncountably many lines.

A nondegenerate compact segment of this line starting at the origin lies in the open set $X \setminus F$ if it is short enough. Cover it by finitely many network members contained in this open set. Among those meeting the punctured segment, some member has the origin in its closure, since closure commutes with finite unions. It belongs to $\mathcal{A}$ and its support contains the chosen line, so its support is infinite. It must meet $F$, a contradiction. $\blacksquare$
