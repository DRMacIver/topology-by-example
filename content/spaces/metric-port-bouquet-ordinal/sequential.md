---
value: true
status: lean
lean: TopologyByExample.CHBouquet.Ordinal.sequentialSpace
lean_proof: TopologyByExample.CHBouquet.Ordinal.sequentialSpace required_pos_ch
---
## Proof

Let $A$ be a subset of the bouquet that contains the limits of all convergent sequences of its points. The maps of $Z$ and of the copies $M_d$ into the bouquet are continuous, so the inverse images of $A$ in $Z$ and in every $M_d$ have the same property. The space $D=\omega_1$ is [first countable](../omega-one/first-countable.md), so $Z=D\sqcup(P\setminus\{p\})$ is first countable too, and $M$ is metrizable. [First countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md) and [Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md). Hence $Z$ and all the copies $M_d$ are sequential, and these inverse images are closed. By the definition of the topology, $A$ is closed. $\blacksquare$
