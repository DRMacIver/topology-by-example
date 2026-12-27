/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DendroidTrees.Components
public import TopologyByExample.Theorems.DendroidTrees.Dimension
public import TopologyByExample.Theorems.DendroidTrees.Separation
import TopologyByExample.Theorems.TinyBundle020
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Closed covers of order at most two

Apply the family construction to the components of the members of a closed
cover. A path can be covered by finitely many such components since its
parameter interval is compact and locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
It was integrated into the library by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.DendroidTrees

variable {X ι : Type} [MetricSpace X] {F : ι → Set X}

private theorem piece_order (h : OrderTwo F) (x : X) (v w u : Vertices F)
    (hv : x ∈ piece F v) (hw : x ∈ piece F w) (hu : x ∈ piece F u)
    (hn : v ≠ w) (hn' : v ≠ u) : w = u := by
  obtain ⟨⟨i, a, ha⟩, hv', ea⟩ := hv
  obtain ⟨⟨j, b, hb⟩, hw', eb⟩ := hw
  obtain ⟨⟨k, c, hc⟩, hu', ec⟩ := hu
  change a = x at ea
  change b = x at eb
  change c = x at ec
  subst a b c
  change ConnectedComponents.mk _ = v at hv'
  change ConnectedComponents.mk _ = w at hw'
  change ConnectedComponents.mk _ = u at hu'
  have hij : i ≠ j := by rintro rfl; exact hn (hv'.symm.trans hw')
  have hik : i ≠ k := by rintro rfl; exact hn' (hv'.symm.trans hu')
  obtain rfl := h x i j k ha hb hc hij hik
  exact hw'.symm.trans hu'

private theorem finite_path_cover (hcov : ∀ x, ∃ i, x ∈ interior (F i))
    (p : I → X) (hp : Continuous p) :
    ∃ A : Set (Vertices F), A.Finite ∧ range p ⊆ ⋃ v ∈ A, piece F v := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have h (t : I) : ∃ (U : Set I) (v : Vertices F),
      IsOpen U ∧ t ∈ U ∧ ∀ s ∈ U, p s ∈ piece F v := by
    obtain ⟨i, hi⟩ := hcov (p t)
    obtain ⟨U, ⟨hu, ht, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis t).mem_iff.mp
      ((isOpen_interior.preimage hp).mem_nhds hi)
    let q : U → Pieces F := fun u ↦ ⟨i, p u, interior_subset (hs u.property)⟩
    have hq : Continuous q :=
      continuous_sigmaMk.comp ((hp.comp continuous_subtypeVal).subtype_mk _)
    let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
    let a : U := ⟨t, ht⟩
    refine ⟨U, ConnectedComponents.mk (q a), hu, ht, ?_⟩
    intro s hsu
    let b : U := ⟨s, hsu⟩
    refine ⟨q b, ?_, rfl⟩
    apply ConnectedComponents.coe_eq_coe'.mpr
    exact (isConnected_range hq).subset_connectedComponent (mem_range_self a) (mem_range_self b)
  choose U v hu ht hs using h
  obtain ⟨s, hsub⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun t _ ↦ mem_iUnion.mpr ⟨t, ht t⟩)
  refine ⟨v '' s, s.finite_toSet.image _, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨u, hu', htu⟩ := mem_iUnion₂.mp (hsub (mem_univ t))
  exact mem_iUnion₂.mpr ⟨v u, ⟨u, hu', rfl⟩, hs u t htu⟩

variable [CompactSpace X] [Finite ι]

/-- The contact graph of the components of a closed cover with no triple
intersections, whose interiors cover the dendroid, has the required geometry. -/
theorem tree_of_orderTwo (hX : Dendroids.Dendroid X) (hF : ∀ i, IsClosed (F i))
    (hcov : ∀ x, ∃ i, x ∈ interior (F i)) (h : OrderTwo F) :
    HasTreeStructure (touch F) := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  let : SecondCountableTopology (Vertices F) :=
    secondCountable_of_compact_surjection ConnectedComponents.continuous_coe
      ConnectedComponents.surjective_coe
  have hclosed : IsClosed {p : Vertices F × X | p.2 ∈ piece F p.1} := by
    let q : Pieces F → Vertices F × X := fun a ↦ (ConnectedComponents.mk a, point F a)
    have hq : Continuous q := ConnectedComponents.continuous_coe.prodMk (continuous_point F)
    have he : {p : Vertices F × X | p.2 ∈ piece F p.1} = range q := by
      ext ⟨v, x⟩
      constructor
      · rintro ⟨a, ha, hx⟩
        exact ⟨a, Prod.ext ha hx⟩
      · rintro ⟨a, e⟩
        exact ⟨a, congrArg Prod.fst e, congrArg Prod.snd e⟩
    rw [he]
    exact (isCompact_range hq).isClosed
  let d : Family X (Vertices F) :=
    ⟨piece F, hclosed, connected_piece F, piece_order h, finite_path_cover hcov⟩
  obtain ⟨x, _, _⟩ := hX.1.1.1.exists_pair_ne
  obtain ⟨i, hi⟩ := hcov x
  let o : Vertices F := ConnectedComponents.mk (α := Pieces F) ⟨i, x, interior_subset hi⟩
  exact ⟨d.graph o, rfl, ⟨(d.paths hX o).geometry (d.cuts hX o) (d.no_ray hX o)⟩⟩

end TopologyByExample.DendroidTrees

end

/-!
# Knaster's small-retraction problem for dendroids

Start from a fine finite closed cover of order two with covering interiors.
The components form a compact tree graph. A finite graph retraction respecting
the member of the cover regroups these components into sets with compatible
connected cores. A finite hull inside the dendroid and a constrained extension
onto the hull give a retraction with small fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section


namespace TopologyByExample.DendroidTrees

/-- Every metric dendroid admits an ε-retraction onto a finite subtree
for every positive ε. -/
theorem small_retraction {X : Type} [MetricSpace X] (hX : Dendroids.Dendroid X)
    (ε : ℝ) (hε : 0 < ε) : Dendroids.SmallRetraction X ε := by
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨ι, hι, F, hF, hc, hm, ho⟩ := fine_orderTwo hX (show 0 < ε / 4 by positivity)
  have hcov (x : X) : ∃ i, x ∈ F i := by
    obtain ⟨i, hi⟩ := hc x
    exact ⟨i, interior_subset hi⟩
  obtain ⟨κ, hκ, P, D, h⟩ :=
    cores_of_components F hF hcov hm (tree_of_orderTwo hX hF hc ho)
  have hr := h.smallRetraction hX
  rwa [show 4 * (ε / 4) = ε by ring] at hr

end TopologyByExample.DendroidTrees

end
