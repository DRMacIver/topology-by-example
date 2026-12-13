---
name: Hausdorff cyclic-torsion non-compact-open space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point
  module: TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace
forms:
  subject: the Hausdorff cyclic-torsion non-compact-open space
---
## Definition

A space consisting of an apex together with a countable sequence of connected components $C_j$ ($j \in \mathbb{N}$). Each component $C_j$ has three hub points $\mathrm{hub}(j, c)$ ($c \in \mathbb{Z}/3\mathbb{Z}$) together with, for each $c \in \mathbb{Z}/3\mathbb{Z}$ and $m \in \mathbb{N}$, a copy of the compact connected rigid dendrite subtree $R_{\mathrm{pair}(j, m)}$ rooted at $\mathrm{hub}(j, c)$ whose upper stem region accumulates at $\mathrm{hub}(j, c + 1)$ as $m \to \infty$. A basic open neighbourhood of the apex contains the canonical star neighbourhoods of $\mathrm{hub}(j, 0)$ for all $j \ge n$ and of $\mathrm{hub}(j, 1)$ for all $j$ whose first pairing coordinate is at least $n$.

## Description

The space is [Hausdorff](t2.md). The hub points are topologically characterized as the points with no compact neighbourhood, and rigidity of the attached subtrees forces every homeomorphism to fix the apex and act on each $C_j$ as a cyclic shift $c \mapsto c + r_j \pmod 3$. Continuity at the apex further forces $r_j = 0$ for all but finitely many $j$, so the homeomorphism group is isomorphic to $\bigoplus_{j \in \mathbb{N}} \mathbb{Z}/3\mathbb{Z}$: it is [torsion](torsion-homeomorphism-group.md) (of exponent $3$), [abelian](abelian-homeomorphism-group.md), and [countable](countable-homeomorphism-group.md). Nevertheless, composition fails to be continuous in the [compact-open topology](compact-open-homeo-group.md).
