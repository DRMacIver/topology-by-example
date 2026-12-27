---
name: 'A local test for closure'
order: 3
status: lean
lean: TopologyByExample.ThinDeletion.closure_iff
---
## Statement

Let $x\notin A$. Then $x$ is in the closure of $A$ in $X_\kappa$ if
and only if for every open neighbourhood $V$ of $x$ in $X$ the
set $V\cap A$ is either somewhere dense or larger than $\lambda$.

## Proof

*The test implies closure.* If $x\in V\setminus N$ and this basic
neighbourhood misses $A$, then $V\cap A\subseteq N$. This makes
$V\cap A$ nowhere dense and of size at most $\lambda$.

*Closure implies the test.* If the test fails at $V$, the basic
neighbourhood $V\setminus(V\cap A)$ of $x$ misses $A$. $\blacksquare$
