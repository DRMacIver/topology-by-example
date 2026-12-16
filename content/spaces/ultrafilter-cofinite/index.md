---
name: Cofinite space with isolated points along an ultrafilter
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterCofinite
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
forms:
  subject: the cofinite space with isolated points along an ultrafilter
---
## Definition

Let $C$ and $D$ be disjoint copies of $\mathbb N$. Fix a free
ultrafilter $\mathcal U$ on $D$. A subset $V$ of $C\cup D$ is open
if it is contained in $D$, or if $C\setminus V$ is finite and
$V\cap D\in\mathcal U$. These conditions are preserved by finite
intersections and arbitrary unions because the cofinite filter on $C$
and $\mathcal U$ are closed under finite intersections and supersets.

## Description

The isolated points $D$ are dense, making the space [Baire](baire.md).
The closed copy $C$ has the cofinite topology and witnesses
[failure of well-filteredness](well-filtered.md). A subset is compact
exactly when it meets $D$ in finitely many points. This gives
[coherence](coherent.md) but rules out
[compact neighbourhoods](weakly-locally-compact.md) at points of $C$.
