---
name: Euler characteristic of the blown-up connected sum
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.characteristic
order: 3
---
## Statement

The Euler characteristic of $T$ is $n-1$.

## Proof

The [rational homology](homology.md) has $n+1$ generators
in even degrees, including the generator in degree zero by
[path connectedness](../values/connected.md). There are two
in odd degrees. The difference is $n-1$. $\blacksquare$
