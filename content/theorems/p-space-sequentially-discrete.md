---
name: T1 P-spaces are sequentially discrete
kind: implication
status: lean
lean: TopologyByExample.PSpace.sequentiallyDiscreteSpace
references:
- source: misra-1972
  locator: Proposition 4.1 and its proof
hypotheses:
- p-space
- t1
conclusion: sequentially-discrete
---
## Statement

Every [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Let $(u_n)_{n \in \mathbb{N}}$ be a sequence in a T₁ P-space $X$ converging to $x \in X$. The countable set $A = \{u_n : n \in \mathbb{N}\} \setminus \{x\}$ is [closed](p-space-countable-closed.md) in $X$. Its complement $X \setminus A$ is therefore an open neighbourhood of $x$, so $u_n \notin A$ for all sufficiently large $n$. By definition of $A$, every such term satisfies $u_n = x$, so $(u_n)$ is eventually constant. $\blacksquare$
