/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanTightClosures
public import TopologyByExample.Theorems.LocalCountability
import TopologyByExample.Theorems.LocalVolterra

/-!
# Networks and compact sets under countable fan tightness

Intersecting the network members at a point from the first n layers
of a σ-locally finite network gives a decreasing family refining its
neighbourhoods. With closed sequences and countable fan tightness,
the closures eventually avoid any countably compact set missing the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X]

/-- The intersection of the members of the first `n + 1` layers containing `x`. -/
private def cells (B : ℕ → Set (Set X)) (n : ℕ) (x : X) : Set X :=
  ⋂₀ {U ∈ ⋃ i ≤ n, B i | x ∈ U}

-- Near a point the relevant subfamilies come from a single finite set.
private theorem finite_cells (B : ℕ → Set (Set X))
    (hf : ∀ i, LocallyFinite (fun a : B i ↦ (a : Set X))) (n : ℕ) :
    LocallyFinite (fun a : range (cells B n) ↦ (a : Set X)) := by
  intro x
  choose W hw hfin using fun i ↦ hf i x
  let V := ⋂ i ≤ n, W i
  have hv : V ∈ 𝓝 x := (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hw i
  have h : {U ∈ ⋃ i ≤ n, B i | (U ∩ V).Nonempty}.Finite := by
    refine ((finite_Iic n).biUnion fun i _ ↦
      (hfin i).image (fun a : B i ↦ (a : Set X))).subset ?_
    rintro U ⟨hu, y, hy, hy'⟩
    obtain ⟨i, hi, hui⟩ := mem_iUnion₂.mp hu
    exact mem_iUnion₂.mpr ⟨i, hi, ⟨U, hui⟩, ⟨y, hy, mem_iInter₂.mp hy' i hi⟩, rfl⟩
  refine ⟨V, hv, ((h.powerset.image sInter).preimage
    Subtype.val_injective.injOn).subset ?_⟩
  rintro ⟨_, z, rfl⟩ ⟨y, hy, hyv⟩
  refine mem_image_of_mem sInter (show {U ∈ ⋃ i ≤ n, B i | z ∈ U} ⊆ _ from ?_)
  exact fun U hu ↦ ⟨hu.1, y, mem_sInter.mp hy U hu, hyv⟩

/-- A test for Gδ sets using decreasing families refining the neighbourhoods. -/
theorem gdelta_network [SigmaLocallyFiniteNetwork X] {S : Set X}
    (h : ∀ x ∉ S, ∀ D : ℕ → Set X, Antitone D →
      (∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, D n ⊆ U) → ∃ n, Disjoint (closure (D n)) S) :
    IsGδ S := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let R (n : ℕ) := {a : range (cells B n) // Disjoint (closure (a : Set X)) S}
  let C (n) := ⋃ a : R n, closure (a.val : Set X)
  have hc (n) : IsClosed (C n) :=
    ((finite_cells B hf n).closure.comp_injective Subtype.val_injective).isClosed_iUnion
      fun _ ↦ isClosed_closure
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (C n)ᶜ, fun n ↦ (hc n).isOpen_compl, ?_⟩
  refine Subset.antisymm (fun x hx ↦ mem_iInter.mpr fun n hm ↦ ?_) ?_
  · obtain ⟨a, ha⟩ := mem_iUnion.mp hm
    exact disjoint_left.mp a.property ha hx
  intro x hx
  by_contra hn
  let D (n) := cells B n x
  have hd : Antitone D := by
    intro i j hij
    apply sInter_subset_sInter
    intro U hu
    obtain ⟨k, hk, hu'⟩ := mem_iUnion₂.mp hu.1
    exact ⟨mem_iUnion₂.mpr ⟨k, hk.trans hij, hu'⟩, hu.2⟩
  have ht (U) (hu : U ∈ 𝓝 x) : ∀ᶠ n in atTop, D n ⊆ U := by
    obtain ⟨V, hv, hxv, hs⟩ := hb x _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
    obtain ⟨i, hi⟩ := mem_iUnion.mp hv
    filter_upwards [eventually_ge_atTop i] with n hn'
    have hs' : D n ⊆ V := sInter_subset_of_mem ⟨mem_iUnion₂.mpr ⟨i, hn', hi⟩, hxv⟩
    exact hs'.trans (hs.trans interior_subset)
  obtain ⟨n, hne⟩ := h x hn D hd ht
  exact mem_iInter.mp hx n (mem_iUnion.mpr ⟨⟨⟨_, mem_range_self x⟩, hne⟩,
    subset_closure (mem_sInter.mpr fun _ hm ↦ hm.2)⟩)

variable [hf : FanTightness .fin X]

/-- The closures eventually miss every countably compact set omitting the limit. -/
theorem ClosedSequences.avoid (h : ClosedSequences X) {S : Set X} (hs : IsCountablyCompact S)
    {x : X} (hx : x ∉ S) {D : ℕ → Set X} (hd : Antitone D)
    (ht : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, D n ⊆ U) :
    ∃ n, Disjoint (closure (D n)) S := by
  by_contra! hn
  choose s hm hs' using fun n ↦ not_disjoint_iff.mp (hn n)
  obtain ⟨y, hy, hc⟩ := hs.seq_clusterPt s (.of_forall hs')
  have he : y = x := h.mem_closures ht fun n ↦ isClosed_closure.mem_of_mapClusterPt hc
    ((eventually_ge_atTop n).mono fun i hi ↦ closure_mono (hd hi) (hm i))
  exact hx (he ▸ hy)

/-- Under a σ-locally finite network every countably compact set is Gδ. -/
theorem ClosedSequences.gdelta [SigmaLocallyFiniteNetwork X] (h : ClosedSequences X)
    {S : Set X} (hs : IsCountablyCompact S) : IsGδ S :=
  gdelta_network fun _ hx _ hd ht ↦ h.avoid hs hx hd ht

theorem ClosedSequences.point [SigmaLocallyFiniteNetwork X] (h : ClosedSequences X) (x : X) :
    IsGδ ({x} : Set X) := h.gdelta isCompact_singleton.isCountablyCompact

/-- A countable network in a neighbourhood suffices at each point. -/
theorem ClosedSequences.local_point [hl : LocallyCountableNetwork X]
    (h : ClosedSequences X) (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨S, hx, hs⟩ := hl.out x
  have : CountableNetwork (interior S) :=
    CountableNetwork.of_isInducing (IsEmbedding.inclusion interior_subset).isInducing
  have : SigmaLocallyFiniteNetwork (interior S) := SigmaLocallyFiniteNetwork.of_countable
  have : FanTightness .fin (interior S) := of_isEmbedding IsEmbedding.subtypeVal hf
  let y : interior S := ⟨x, mem_interior_iff_mem_nhds.mpr hx⟩
  have hy := (h.embedding IsEmbedding.subtypeVal).point y
  have him := VolterraSpace.image_isGδ isOpen_interior.isOpenEmbedding_subtypeVal hy
  rw [image_singleton] at him
  exact him

end TopologyByExample.FanTightness
