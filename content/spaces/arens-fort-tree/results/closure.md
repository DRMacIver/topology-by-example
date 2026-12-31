---
name: Closure at a tip
status: lean
lean: TopologyByExample.BranchRows.tip_mem_closure_iff
order: 1
---
## Statement

Let $x$ be a tip outside $A$. Then $x\in\overline A$ if and only if
$A\cap R_{x|n}$ is infinite for infinitely many $n$.

## Proof

Suppose $A$ meets only finitely many of these rows in an infinite set.
Skip those rows by taking $N$ large. For each $n\ge N$ choose the cutoff
$f(n)$ beyond every point of $A$ in the row $R_{x|n}$. The resulting
neighbourhood of $x$ misses $A$.

Conversely, suppose infinitely many rows along $x$ meet $A$ in an
infinite set. Every neighbourhood of $x$ contains a tail of at least
one such row, so it meets $A$. $\blacksquare$
