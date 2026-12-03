---
value: true
status: lean
lean: TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
---
## Proof

We show that the space is both [$\sigma$-compact](../../properties/sigma-compact.md) and [weakly locally compact](../../properties/weakly-locally-compact.md).

The closed ray $[0, \infty)$ is $\sigma$-compact as the countable union $\bigcup_{n=1}^{\infty} [0, n]$ of compact intervals, and weakly locally compact because every $x \in [0, \infty)$ lies in the compact neighbourhood $[0, x + 1]$ (which contains the open neighbourhood $[0, x + 1)$ of $x$ in $[0, \infty)$). The unit interval $I$ is compact, hence both $\sigma$-compact and weakly locally compact.

Applying [preservation of $\sigma$-compactness under disjoint sums](../../theorems/sum-sigma-compact.md) and [preservation of weak local compactness under disjoint sums](../../theorems/sum-weakly-locally-compact.md) twice shows that $[0, \infty) \sqcup I \sqcup [0, \infty)$ is $\sigma$-locally compact. $\blacksquare$
