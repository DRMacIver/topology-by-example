---
name: Euler characteristic of complex projective space
status: lean
lean: TopologyByExample.BlowUp.CP.euler
order: 2
---
## Statement

Over every field the Euler characteristic of $\mathbb{CP}^n$ is $n+1$.

## Proof

[Path connectedness](../values/connected.md) gives one generator in
degree zero. The other $n$ [generators](homology.md) also occur in even
degrees, so each contributes $+1$. $\blacksquare$
