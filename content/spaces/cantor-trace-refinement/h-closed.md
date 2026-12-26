---
value: true
status: lean
lean: TopologyByExample.CantorTraceRefinement.hClosed
---
The ordinary Cantor topology is Hausdorff and coarser than that of $X$, so $X$ is Hausdorff.

For each $x\in X$ choose a cover member $W_x$ of an arbitrary open cover with
$x\in W_x$, and an ordinary open neighbourhood $U_x$ of $x$ with $U_x\cap D\subseteq W_x$.
Each $y\in U_x$ belongs to the closure of $W_x$ in $X$.
Indeed, for an ordinary open neighbourhood $V$ of $y$, the nonempty ordinary open set
$V\cap U_x$ meets $D$. Thus the basic neighbourhood $\{y\}\cup(V\cap D)$ meets $W_x$.

By compactness of $C$, finitely many $U_x$ cover $C$.
The closures in $X$ of the corresponding $W_x$ cover $X$. $\blacksquare$
