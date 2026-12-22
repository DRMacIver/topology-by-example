---
name: 'Glued blow-up of the Cantor tree biconnected set over the Cantor cube of weight $\aleph_1$'
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamGlued.CantorCubePlanar.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamGlued.CantorCubePlanar.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamGlued.CantorCubePlanar.nontrivial}
lean:
  type: TopologyByExample.LiphamGlued.CantorCubePlanar
  module: TopologyByExample.Spaces.LiphamGluedWitnesses
forms:
  subject: 'the glued blow-up of the Cantor tree biconnected set over the Cantor cube of weight $\aleph_1$'
---
## Definition

Let $M$ be the [Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md), let $D$ be its
countable dense core, and fix a point $p \in M \setminus D$. Let $F = \{0, 1\}^{\omega_1}$ be the
[Cantor cube of weight $\aleph_1$](../cantor-cube-omega-one/index.md), a compact Hausdorff space.

The space $X$ is obtained from $M$ by putting a copy of $F$ in place of $p$: its points are those of
the disjoint union $(M \setminus \{p\}) \sqcup F$. A set $U \subseteq X$ is open if
$U \cap (M \setminus \{p\})$ is open in $M$, $U \cap F$ is open in $F$, and, whenever $U$ meets $F$,
there is a neighbourhood $V$ of $p$ in $M$ with $V \setminus \{p\} \subseteq U$. These sets form a
topology. So a point $f \in F$ has as basic neighbourhoods the sets $W \cup (V \setminus \{p\})$, with
$W$ an open neighbourhood of $f$ in $F$ and $V$ a neighbourhood of $p$ in $M$.

The set $F$ is a closed subspace of $X$ with its own topology, and $M \setminus \{p\}$ is a dense open
subspace with its topology from $M$. Collapsing $F$ to $p$ gives a continuous surjection
$\pi \colon X \to M$. For each $f \in F$ the map $\sigma_f \colon M \to X$ that sends $p$ to $f$ and
fixes every other point is continuous.

## Description

The space is [T₁](t1.md) but [not Hausdorff](t2.md): no two points of $F$ have
disjoint neighbourhoods. It is [biconnected](biconnected.md), with
[no dispersion point](has-dispersion-point.md) but a
[countable dispersion set](has-countable-dispersion-set.md). It is [separable](separable.md) and
[Lindelöf](lindelof.md), and neither [σ-compact](sigma-compact.md),
[locally connected](locally-connected.md), [homogeneous](homogeneous.md) nor
[countable dense homogeneous](countable-dense-homogeneous.md). It is [paracompact](paracompact.md) but [not first countable](first-countable.md).
