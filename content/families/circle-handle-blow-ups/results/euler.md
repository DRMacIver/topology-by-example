---
name: Euler characteristic after adding the circle handle
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.characteristic
order: 4
---
## Statement

The Euler characteristic of $T$ is $n-1$.

## Proof

[Path connectedness](../values/connected.md) gives a single
generator in degree zero. The [positive rational homology](homology.md)
contributes $n$ generators in even degrees and two in odd degrees.
Thus $\chi(T)=1+n-2=n-1$. $\blacksquare$
