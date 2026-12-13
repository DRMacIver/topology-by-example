---
name: "Asymmetric Baire Miller biconnected set"
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.AsymmetricBaireMillerSet.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.AsymmetricBaireMillerSet.nontrivial required_pos_ch
lean:
  type: TopologyByExample.AsymmetricBaireMillerSet
  module: TopologyByExample.Spaces.AsymmetricBaireMillerSet
forms:
  subject: the asymmetric Baire Miller biconnected set
---
## Definition

Under the [continuum hypothesis](../../axioms/ch.md), fix two distinct points $p_0, p_1$ in the countable dense seed $D$ of the planar bucket-handle continuum $K$, and interleave into the Baire-Miller transfinite recursion an $\omega_1$-enumeration of all maps $g \colon D \to K$. At each stage $\alpha < \omega_1$, in addition to selecting a separator point, a Baire-target point, and a local separating curve avoiding earlier points, diagonalise against any self-homeomorphism extending $g_\alpha$ with $p_0 \mapsto p_1$: add either a point where $g_\alpha$ has no limit along $D$, a point whose limit is permanently excluded from the set, a pair of distinct points sharing the same limit, or a sequence converging to $p_0$ fixed by the limit map.

The resulting planar subspace $M \subseteq K$ is the *asymmetric Baire Miller biconnected set*.

## Description

Under $\mathsf{CH}$, $M$ is a [metrizable](metrizable.md), [second countable](second-countable.md), [Baire](baire.md), [biconnected](biconnected.md) subspace of the plane that is [not completely metrizable](completely-metrizable.md), has [no dispersion point](has-dispersion-point.md), and admits a [countable dispersion set](has-countable-dispersion-set.md). Because the diagonalisation eliminates every self-homeomorphism carrying $p_0$ to $p_1$, $M$ is [not homogeneous](homogeneous.md), and therefore not countable dense homogeneous.
