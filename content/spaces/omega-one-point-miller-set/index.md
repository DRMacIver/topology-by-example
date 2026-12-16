---
name: "ω₁-multiplied-point Baire Miller biconnected set"
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.OmegaOnePointMillerSet.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.OmegaOnePointMillerSet.nontrivial required_pos_ch
lean:
  type: TopologyByExample.OmegaOnePointMillerSet
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle08
forms:
  subject: the $\omega_1$-multiplied-point Baire Miller biconnected set
---
## Definition

Under the [continuum hypothesis](../../axioms/ch.md), take the Baire-Miller planar biconnected set $M$ and a non-seed point $p_0 \in M \setminus D$. Replace $p_0$ by an $\omega_1$-indexed family of twins to form $Y = (M \setminus \{p_0\}) \sqcup \omega_1$, where $M \setminus \{p_0\}$ carries its subspace topology as an open set and basic open neighbourhoods of a twin $\alpha < \omega_1$ are $\{\alpha\} \cup (V \setminus \{p_0\})$ as $V$ ranges over open neighbourhoods of $p_0$ in $M$.

## Description

Under $\mathsf{CH}$, $Y$ is [T₁](t1.md), [not Hausdorff](t2.md), [first countable](first-countable.md), [separable](separable.md), [Baire](baire.md), [biconnected](biconnected.md), and has [no dispersion point](has-dispersion-point.md) while admitting a [countable dispersion set](has-countable-dispersion-set.md). Because the $\omega_1$ twins form an uncountable closed discrete subspace whose neighbourhoods all overlap on punctured neighbourhoods of $p_0$, $Y$ is [not Lindelöf](lindelof.md) and [not paracompact](paracompact.md). Finally, $Y$ is [not locally connected](locally-connected.md), [not homogeneous](homogeneous.md), and [not countable dense homogeneous](countable-dense-homogeneous.md).
