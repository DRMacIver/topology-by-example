---
value: true
status: lean
lean: TopologyByExample.CountableClosureInterval.strategically_menger
---
For each $x$ take a member $W_x$ of the first cover containing $x$.
Choose an open neighbourhood $U_x$ of $x$ in $J$ and a countable
closed subset $C_x$ of $J$ with $U_x\setminus C_x\subseteq W_x$.
By compactness of $J$, finitely many $U_x$ cover $J$.

On the first turn the second player selects the corresponding $W_x$.
The points missed lie in the union of the finitely many corresponding
$C_x$, so there are at most countably many. List them and on each
subsequent turn select a member of the current cover containing the
next point on the list. Once the list is exhausted, select the empty
family. This strategy covers $X$. $\blacksquare$

In particular $X$ is
[$\omega$-Menger](../../theorems/strategically-menger-implies-omega-menger.md).
