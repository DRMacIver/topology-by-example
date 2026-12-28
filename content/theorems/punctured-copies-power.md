---
name: A subspace detected by a countable power of punctured copies
kind: general
concerns: {properties: [powerfully-lindelof, t2, lindelof]}
status: lean
lean: TopologyByExample.PuncturedCopies.complement
---
## Statement

Given a sequence $(d_n)$ in a [Hausdorff](../properties/t2.md) space
$X$, let $Z$ be the topological sum of the spaces $X\setminus\{d_n\}$.
If $Z$ is [powerfully Lindelöf](../properties/powerfully-lindelof.md),
then $X\setminus\{d_n:n\in\mathbb N\}$ is [Lindelöf](../properties/lindelof.md).

## Proof

Regard $Z$ as a subspace of $\mathbb N\times X$ with $\mathbb N$
discrete. In $Z^{\mathbb N}$ take the sequences whose $n$th term
belongs to the $n$th summand and whose $X$-coordinates are all equal.
Each condition is closed, the last by Hausdorffness of $X$.
The resulting subspace is Lindelöf as a closed subspace of a
Lindelöf space. Projecting to the common $X$-coordinate gives
precisely the points never deleted. $\blacksquare$
