---
name: "Doubled-point Baire Miller biconnected set"
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.DoubledBaireMillerSet.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.DoubledBaireMillerSet.nontrivial required_pos_ch
lean:
  type: TopologyByExample.DoubledBaireMillerSet
  module: TopologyByExample.Spaces.DoubledBaireMillerSet
forms:
  subject: the doubled-point Baire Miller biconnected set
---
## Definition

Under the [continuum hypothesis](../../axioms/ch.md), interleave an $\omega_1$-enumeration of pairs $(O, (W_n)_{n \in \mathbb{N}})$ — where $O$ is a nonempty open subset and each $W_n$ is a dense open subset of the planar bucket-handle continuum $K$ — into Miller's transfinite construction of a widely connected biconnected subset $M \subseteq K$. At each stage $\alpha < \omega_1$, in addition to selecting a point $p_\alpha$ in the $\alpha$-th closed connected separator and a local separating curve $J_\alpha$ avoiding earlier points, select a fresh point $q_\alpha \in O_\alpha \cap \bigcap_{n \in \mathbb{N}} W_{\alpha, n}$ outside the fixed countable dense seed $D$, all earlier curves $J_\beta$, and all earlier composants (possible by the Baire category theorem in $K$, since each local curve and each composant is meagre in $K$).

Fixing a non-seed point $p_0 \in M \setminus D$, the *doubled-point Baire Miller biconnected set* $Y$ is obtained from $M$ by adjoining a twin point $p_0'$ whose basic open neighbourhoods are $\{p_0'\} \cup (V \setminus \{p_0\})$ as $V$ ranges over open neighbourhoods of $p_0$ in $M$.

## Description

Under $\mathsf{CH}$, $Y$ is [T₁](t1.md), [not Hausdorff](t2.md), [second countable](second-countable.md), [paracompact](paracompact.md), [Baire](baire.md), [biconnected](biconnected.md), and has [no dispersion point](has-dispersion-point.md) while admitting a [countable dispersion set](has-countable-dispersion-set.md). Its continuous surjection onto $M$ shows that it is [not $\sigma$-compact](sigma-compact.md); wide connectedness of $M$ implies it is [not locally connected](locally-connected.md). Because the twin pair $\{p_0, p_0'\}$ cannot be separated by disjoint open sets whereas every other point can be separated from every distinct point, $Y$ is [not homogeneous](homogeneous.md), and hence [not countable dense homogeneous](countable-dense-homogeneous.md).
