---
name: First countable T₀ nodec spaces are σ-discrete
kind: implication
hypotheses: [nodec, first-countable, t0]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.NodecSpace.sigmaDiscrete
---
## Statement

Every [first countable](../properties/first-countable.md)
[$T_0$](../properties/t0.md) [nodec](../properties/nodec.md)
space is [σ-discrete](../properties/sigma-discrete.md).

## Proof

First countability implies the $k_1$ property. Indeed, if a set
is not closed, take a sequence in it converging to a point outside it.
On the compact subspace consisting of the sequence and that point
its trace is not closed. Take a
[disjoint family of hyperconnected open sets](nodec-k1-hyperconnected-open-family.md)
covering all but a discrete subspace.

In each member $P$ choose a point $x$ with $\{x\}$ not closed
if possible, and any point otherwise. For each $y\in P$ with
$x\in\overline{\{y\}}$ we have $x=y$. This is clear if the points
of $P$ are all closed. In the other case $\{x\}$ cannot be nowhere
dense, so $\operatorname{int}\overline{\{x\}}$ is a neighbourhood
of $x$. It must also contain $y$, and $T_0$ now gives $x=y$.

Let $(B_n)$ be a countable open neighbourhood base at $x$. The
sets $P\setminus B_n$ cover $P\setminus\{x\}$. Each is contained
in the boundary of $B_n$, since $P\cap B_n$ is dense in $P$.
This boundary is nowhere dense, hence
[discrete](nodec-iff-nowhere-dense-discrete.md).

For each $n$ take the union of these discrete sets over all $P$.
This union is discrete since the $P$ are disjoint and open.
The chosen points form another discrete set for the same reason.
Together with the discrete remainder this gives the required cover.
$\blacksquare$
