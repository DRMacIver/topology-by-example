---
value: false
status: lean
lean: TopologyByExample.CollapsedBernstein.not_stronglyFrechetUrysohn
---
## Proof

Let $B$ be [Bernstein's connected set](../bernstein-connected-set/index.md)
and $C$ its quotient by the closed discrete set. As a
[second-countable](../bernstein-connected-set/second-countable.md)
space, $B$ is first countable. If $C$ were strongly Fréchet–Urysohn,
then [so would $C\times B$](../../theorems/product-strongly-frechet-urysohn-first-countable.md).
In particular the product would be
[Fréchet–Urysohn](../../theorems/strongly-frechet-urysohn-implies-frechet-urysohn.md)
and hence [sequential](../../theorems/frechet-urysohn-implies-sequential.md).
But [$C\times B$ is not sequential](../collapsed-bernstein-times-bernstein/sequential.md).
$\blacksquare$

Since $C$ is [Fréchet–Urysohn](frechet-urysohn.md), it follows that $C$
also [fails countable strong fan tightness](../../theorems/frechet-urysohn-strong-fan-implies-strongly-frechet-urysohn.md).
