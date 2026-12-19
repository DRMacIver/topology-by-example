---
name: First countability and separation in sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
clauses:
  - [~arg1.t2, result.t2]
  - [~arg1.first-countable, result.first-countable]
  - [~result.first-countable, arg1.first-countable]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.LiphamAmalgam.firstCountable_iff
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.LiphamAmalgam.t2Space X,
  (TopologyByExample.LiphamAmalgam.firstCountable_iff X).mp,
  (TopologyByExample.LiphamAmalgam.firstCountable_iff X).mpr,
  (TopologyByExample.LiphamAmalgam.completelyNormal_iff X).mp,
  (TopologyByExample.LiphamAmalgam.completelyNormal_iff X).mpr,
  (TopologyByExample.LiphamAmalgam.perfectlyNormal_iff X).mp,
  (TopologyByExample.LiphamAmalgam.perfectlyNormal_iff X).mpr⟩
---
## Statement

The [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md) preserves Hausdorffness
and preserves and reflects first countability,
[complete normality](../properties/completely-normal.md) and
[perfect normality](../properties/perfectly-normal.md).

## Proof

The copy of $X$ is closed in the bouquet, which gives each reflection by restriction.
For $X=\varnothing$ the bouquet consists of the discrete set $K$, so all the forward
implications hold as well.

*Hausdorffness.* Points projecting to different points of the model $Y$ are separated
by inverse images of disjoint open sets. Distinct points over $y\notin P$ are separated by
the open parts of their respective copies. Distinct points of $X$ have disjoint basic
neighbourhoods as soon as they have disjoint open neighbourhoods in $X$.

*First countability.* Take countable neighbourhood bases in $Y$ and in $X$. Restrict
the former to neighbourhoods missing all ports except possibly their centre. The
basic neighbourhoods in the definition formed from these choices give countable
neighbourhood bases in the bouquet.

*Complete normality.* In the [proof for the bouquet over the countable ordinals](../spaces/sharp-amalgam-bouquet-omega-one/completely-normal.md)
the only use of the order topology is to separate the two traces in the space indexing
the copies. For any completely normal $X$ these traces are again separated subsets of $X$,
so they have disjoint open neighbourhoods. The same construction of neighbourhoods at
the ports and in the copies applies.

*Perfect normality.* Apply the [proof for the bouquet over Pol's space](../spaces/sharp-amalgam-bouquet-pol-space/perfectly-normal.md).
Since [perfect normality implies complete normality](perfectly-normal-implies-completely-normal.md), the preceding argument gives normality. For each closed set its trace on $X$ is an
intersection of countably many open sets of $X$. These supply the open sets in $X$
used in that proof, and the other choices depend only on the metrizable model and
its closed discrete set of ports. $\blacksquare$
