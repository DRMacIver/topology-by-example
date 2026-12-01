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

Every T₁ P-space is sequentially discrete.

## Proof

Let $u_n$ converge to $x$. The countable set $A=\{u_n:n\in\mathbb N\}\setminus\{x\}$ is [closed](p-space-countable-closed.md). Its complement is a neighbourhood of $x$, so eventually $u_n\notin A$. Each such term equals $x$. $\blacksquare$
