---
name: Smyth powerdomain of Baire space
aliases: ['upper Vietoris hyperspace of $\mathbb N^{\mathbb N}$']
construction:
  operator: smyth-powerdomain
  args: [baire-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SmythPowerdomain.nonempty_of_nonempty}
lean:
  type: TopologyByExample.SmythPowerdomain (ℕ → ℕ)
  module: TopologyByExample.Theorems.DomainQuasiSmyth
forms:
  subject: the Smyth powerdomain of Baire space
---
## Definition

The [Smyth powerdomain](../../operators/smyth-powerdomain.md) of
[Baire space](../baire-space/index.md) consists of the nonempty compact
sets $K\subseteq\mathbb N^{\mathbb N}$. A basic open set
$\square U$ consists of all such $K$ contained in a given open set $U$.

## Description

This is a [quasi-Polish](../../theorems/smyth-powerdomain-quasi-polish.md),
[coherent](../../theorems/smyth-powerdomain-coherent.md)
[Scott space](../../theorems/smyth-powerdomain-scott.md). It is
[sober](../../theorems/smyth-powerdomain-sober.md). Its specialisation order is
reverse inclusion, with the supremum of a directed family given by intersection.

It fails even [weak local compactness](../../theorems/smyth-powerdomain-weakly-locally-compact.md).
Indeed, the union of any compact neighbourhood of a singleton would be a compact
neighbourhood of the corresponding sequence in Baire space. Every neighbourhood
of a sequence contains a cylinder leaving some coordinate unrestricted, while
the projection of a compact set onto each discrete coordinate is finite.
