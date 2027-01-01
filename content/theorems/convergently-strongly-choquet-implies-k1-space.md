---
name: Every convergently strongly Choquet space is compactly coherent
kind: implication
hypotheses: [convergently-strongly-choquet]
conclusion: k1-space
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.compactlyCoherent
---
## Statement

Every [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) space is [compactly coherent](../properties/k1-space.md).

## Proof

Suppose $A$ meets every compact subspace in a relatively closed set
and $x\in\overline A$. Repeatedly mark $x$ against a convergent winning
strategy. The open moves form a decreasing neighbourhood base $(B_n)$
at some point $z$, and each contains $x$. The set $K=\bigcap_n B_n$
is compact since any open set containing $z$ contains $K$.

For any open neighbourhood $W$ of $x$, play again, marking $x$ and
keeping move $n$ inside $W\cap B_n$. The moves form a decreasing
neighbourhood base at some $y\in W\cap K$. Choosing a point of $A$
in each move gives a sequence converging to $y$. Its range together
with $y$ is compact, so $y\in A$. Thus $x$ belongs to the closure
of $A\cap K$ in $K$, and hence to $A$. $\blacksquare$
