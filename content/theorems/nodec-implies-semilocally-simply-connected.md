---
name: Every nodec space is semilocally simply connected
kind: implication
hypotheses: [nodec]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.NodecSpace.semiSimple
---
## Statement

Every [nodec](../properties/nodec.md) space is
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Let $x\in X$. If $\{x\}$ is not closed, it cannot be nowhere dense.
Thus $\overline{\{x\}}$ contains an open neighbourhood of $x$.
Every loop there based at $x$ contracts by sending its image to
$x$ at every positive time, as in the
[generic point contraction](has-generic-point-implies-contractible.md).

Now suppose $\{x\}$ is closed. Let $O$ be the union of all
hyperconnected open subsets of $X$. The set $\partial O\setminus\{x\}$
is nowhere dense and hence closed. Let $U$ be its complement.

The image $K$ of any loop in $U$ based at $x$ is compact.
Only [finitely many points](nodec-compact-hyperconnected.md)
of $K$ lie outside $O$, and each is closed in $X$.
If $y\ne x$ is one of these points, then $y\notin\overline O$.
Removing $\overline O$ and the other finitely many points of
$K\setminus O$ therefore isolates $y$ in $K$. This contradicts
connectedness of $K$.

Thus $K\setminus\{x\}\subseteq O$, and the
[loop contraction](nodec-hyperconnected-loops.md) applies. $\blacksquare$
