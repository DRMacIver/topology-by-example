---
name: Infinitely many assigned spikes have a common point
status: lean
lean: TopologyByExample.BingExampleH.infinite_spikes
---
## Statement

For every choice of finite sets $F_p\subseteq Q$ and heights $n_p$, some
point belongs to infinitely many $N(p,F_p,n_p)$.

## Proof

Among the uncountably many real labels, an infinite set has fixed height
$n_p=n$ and fixed size $|F_p|=k$. The theorem on
[bounded finite binary specifications](../../../theorems/infinite-compatible-binary-specifications.md)
gives a single binary assignment satisfying infinitely many of those
finite membership specifications. Add $2(n+2)$ at every coordinate.
The resulting function is high enough everywhere and has the prescribed
parities, so it lies in infinitely many of the assigned spikes.
$\blacksquare$
