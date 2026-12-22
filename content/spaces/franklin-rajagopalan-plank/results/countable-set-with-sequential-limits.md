---
name: Every point is the limit of a sequence in a fixed countable set
status: lean
lean: TopologyByExample.FranklinRajagopalan.exists_countable_seqClosure_plank
---
## Statement

The space $X\times X^*$ has a countable subset that contains, for each point of the space, a sequence
converging to this point.

## Proof

Take $\mathbb N\times(\mathbb N\cup\{\infty\})$. Let $(x,y)\in X\times X^*$. Every point of $X$ is the limit of a
sequence of natural numbers: this is trivial for a natural number, and for an index it is
[proved here](../../franklin-rajagopalan-space/results/indices-limits-of-naturals.md). So there is a sequence $(m_k)$ in
$\mathbb N$ that converges to $x$. If $y=\infty$, then $(m_k,\infty)\to(x,y)$. Otherwise there is a sequence
$(n_k)$ in $\mathbb N$ that converges to $y$, and $(m_k,n_k)\to(x,y)$. $\blacksquare$
