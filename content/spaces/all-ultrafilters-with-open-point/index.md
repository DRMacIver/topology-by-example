---
name: All free ultrafilters with a shared open point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AllUltrafiltersWithOpenPoint.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.AllUltrafiltersWithOpenPoint.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AllUltrafiltersWithOpenPoint.nontrivial}
lean:
  type: TopologyByExample.AllUltrafiltersWithOpenPoint.Space
  module: TopologyByExample.Spaces.AllUltrafiltersWithOpenPoint
forms:
  subject: the space of all free ultrafilters with a shared open point
---
## Definition

To $\mathbb N$ adjoin one point $r$ and a point $p_{\mathcal U}$
for every free [ultrafilter](../../glossary/filter-and-ultrafilter.md)
$\mathcal U$ on $\mathbb N$. The naturals and $r$ are isolated.
An open set containing $p_{\mathcal U}$ must contain $r$ and a
member of $\mathcal U$. These conditions suffice for openness.

## Description

All the ultrafilters use the same copy of $\mathbb N$. Together
they force the [clopen sets](countably-many-clopen-sets.md) to be
just the finite sets of naturals and their complements.

The shared point forces every continuous real function to take a
common value there and at all the $p_{\mathcal U}$. This gives
[strong zero-dimensionality](strongly-zero-dimensional.md).
The ultrafilters separate disjoint cozero sets in the sense of
the [$F$-space property](f-space.md), but the cozero set
$\mathbb N$ has [a closure that is not open](basically-disconnected.md).
