/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwoSidedGap
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.CompactnessVariants

/-!
# Nonnormality and compactness in two-sided gap spaces

The gap prevents separation even after bounded parts of the two ordinal sides
are discarded. The blocks are compact. Countable compactness amounts to the
layers meeting each infinite subset of the isolated natural numbers infinitely
often outside the initial layers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwoSidedGap
namespace Data

variable (G : Data)

/-- The trace on the natural numbers of an open neighbourhood of a tail
almost contains the increments of all later layers over the starting layer. -/
theorem finite_missing {s : Bool} {U : Set G.Space} (hU : IsOpen U)
    {i : OmegaOne} (ht : ∀ a, i < a → G.edge s a ∈ U) (a : OmegaOne) :
    ((G.layer s a \ G.layer s i) \ (G.pt ⁻¹' U)).Finite := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    by_cases hai : a ≤ i
    · exact (G.mono s hai).subset sdiff_subset
    have hia := lt_of_not_ge hai
    obtain ⟨b, hb, F, hF⟩ := hU s a (bot_le.trans_lt hia) (ht _ hia)
    apply ((ih b hb).union F.finite_toSet).subset
    rintro n ⟨⟨hn, hi⟩, hu⟩
    by_cases h : n ∈ G.layer s b
    · exact .inl ⟨⟨h, hi⟩, hu⟩
    exact .inr (Classical.byContradiction fun hf ↦
      hu (hF (G.pt_mem_block.mpr ⟨hn, h, hf⟩)))

/-- No two disjoint open sets contain a tail of each ordinal side. -/
theorem not_disjoint_tails {U V : Set G.Space} (hU : IsOpen U) (hV : IsOpen V)
    {i j : OmegaOne} (hu : ∀ a, i < a → G.edge false a ∈ U)
    (hv : ∀ a, j < a → G.edge true a ∈ V) : ¬Disjoint U V := by
  intro hd
  let L := (G.layer false i ∪ (G.pt ⁻¹' U)) \ G.layer true j
  apply G.gap L
  intro a
  constructor
  · apply ((G.finite_missing hU hu a).union (G.cross Bool.false_ne_true a j)).subset
    rintro n ⟨ha, hn⟩
    by_cases h : n ∈ G.layer true j
    · exact .inr ⟨ha, h⟩
    exact .inl ⟨⟨ha, fun hi ↦ hn ⟨.inl hi, h⟩⟩, fun h' ↦ hn ⟨.inr h', h⟩⟩
  apply ((G.finite_missing hV hv a).union (G.cross Bool.false_ne_true i a)).subset
  rintro n ⟨⟨hi | hn, hj⟩, ha⟩
  · exact .inr ⟨hi, ha⟩
  · exact .inl ⟨⟨ha, hj⟩, disjoint_left.mp hd hn⟩

/-- The two ordinal sides are disjoint closed sets without disjoint open neighbourhoods. -/
theorem not_normalSpace : ¬NormalSpace G.Space := by
  intro h
  have hd : Disjoint (range (G.edge false)) (range (G.edge true)) := by
    rw [disjoint_left]
    rintro _ ⟨a, rfl⟩ ⟨b, he⟩
    exact Bool.false_ne_true (Space.index.inj he.symm).1
  obtain ⟨U, V, hU, hV, hu, hv, hd'⟩ := normal_separation
    (G.isClosedEmbedding_edge false).isClosed_range
    (G.isClosedEmbedding_edge true).isClosed_range hd
  exact G.not_disjoint_tails hU hV (i := ⊥) (j := ⊥)
    (fun a _ ↦ hu ⟨a, rfl⟩) (fun a _ ↦ hv ⟨a, rfl⟩) hd'

/-- The block including all positive ordinal points on one side up to a given height. -/
abbrev patch (s : Bool) (a : OmegaOne) : Set G.Space := G.block s a ⊥ ∅

/-- The compact patches are the building blocks of the locally compact topology. -/
theorem isCompact_patch (s : Bool) (a : OmegaOne) : IsCompact (G.patch s a) := by
  classical
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rcases (bot_le : ⊥ ≤ a).eq_or_lt with rfl | ha
    · have he : G.patch s ⊥ = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro (n | ⟨t, i⟩) h
        · exact (G.pt_mem_block.mp h).2.1 (G.pt_mem_block.mp h).1
        exact (G.edge_mem_block.mp h).2.1.not_ge (G.edge_mem_block.mp h).2.2
      rw [he]
      exact isCompact_empty
    apply isCompact_iff_finite_subcover.mpr
    intro ι U ho hcover
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (G.edge_mem_block.mpr ⟨rfl, ha, le_rfl⟩))
    obtain ⟨b, hb, F, hF⟩ := ho i s a ha hi
    have hk : IsCompact (G.patch s a \ U i) := by
      apply ((ih b hb).union (F.finite_toSet.image G.pt).isCompact).of_isClosed_subset
        ((G.isClosed_block s a ⊥ ∅).sdiff (ho i))
      rintro (n | ⟨t, j⟩) ⟨hx, hu⟩
      · obtain ⟨hn, h0, h⟩ := G.pt_mem_block.mp hx
        by_cases hnb : n ∈ G.layer s b
        · exact .inl (G.pt_mem_block.mpr ⟨hnb, h0, h⟩)
        exact .inr ⟨n, Classical.byContradiction fun hf ↦
          hu (hF (G.pt_mem_block.mpr ⟨hn, hnb, hf⟩)), rfl⟩
      obtain ⟨ht, hj, hja⟩ := G.edge_mem_block.mp hx
      exact .inl (G.edge_mem_block.mpr ⟨ht, hj, le_of_not_gt fun h ↦
        hu (hF (G.edge_mem_block.mpr ⟨ht, h, hja⟩))⟩)
    obtain ⟨T, hT⟩ := hk.elim_finite_subcover U ho (sdiff_subset.trans hcover)
    refine ⟨insert i T, ?_⟩
    intro x hx
    by_cases h : x ∈ U i
    · exact mem_biUnion (Finset.mem_insert_self _ _) h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hT ⟨hx, h⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj

instance : WeaklyLocallyCompactSpace G.Space where
  exists_compact_mem_nhds x := by
    cases x with
    | point n => exact ⟨_, isCompact_singleton, (G.isOpen_pt n).mem_nhds rfl⟩
    | index s a =>
      rcases (bot_le : ⊥ ≤ a).eq_or_lt with rfl | ha
      · exact ⟨_, isCompact_singleton, (G.isOpen_bottom s).mem_nhds rfl⟩
      exact ⟨_, G.isCompact_patch s a, (G.isOpen_block s a ⊥ ∅).mem_nhds
        (G.edge_mem_block.mpr ⟨rfl, ha, le_rfl⟩)⟩

/-- The two closed ordinal sides form a countably compact set. -/
theorem isCountablyCompact_sides :
    IsCountablyCompact (range (G.edge false) ∪ range (G.edge true)) := by
  have h (s : Bool) : IsCountablyCompact (range (G.edge s)) := by
    rw [← image_univ]
    exact (isCountablyCompact_univ_iff.mpr inferInstance).image
      (G.isClosedEmbedding_edge s).continuous
  exact (h false).union (h true)

instance : CountablyParacompactSpace G.Space := by
  apply countablyParacompactSpace_of_isCountablyCompact G.isCountablyCompact_sides
  rintro (n | ⟨s, a⟩) h
  · exact G.isOpen_pt n
  cases s
  · exact (h (.inl ⟨a, rfl⟩)).elim
  exact (h (.inr ⟨a, rfl⟩)).elim


/-- If the layers capture every infinite set, the space is countably compact. -/
theorem countablyCompactSpace_of_captures (hcap : G.Captures) :
    CountablyCompactSpace G.Space := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_infinite_subset_has_accPt]
  intro S _ hS
  let E := range (G.edge false) ∪ range (G.edge true)
  by_cases hs : (S ∩ E).Infinite
  · obtain ⟨x, _, hx⟩ := G.isCountablyCompact_sides.exists_accPt_of_infinite
      inter_subset_right hs
    exact ⟨x, mem_univ _, hx.mono (principal_mono.mpr inter_subset_left)⟩
  have hD : (G.pt ⁻¹' S).Infinite := by
    intro h
    apply hS
    apply ((not_infinite.mp hs).union (h.image G.pt)).subset
    rintro (n | ⟨s, a⟩) hx
    · exact .inr ⟨n, hx, rfl⟩
    cases s
    · exact .inl ⟨hx, .inl ⟨a, rfl⟩⟩
    exact .inl ⟨hx, .inr ⟨a, rfl⟩⟩
  obtain ⟨s, a, ha⟩ := hcap _ hD
  have h := ha.image (show Function.Injective G.pt from fun _ _ he ↦ Space.point.inj he).injOn
  obtain ⟨x, _, hx⟩ := (G.isCompact_patch s a).isCountablyCompact.exists_accPt_of_infinite
    (by
      rintro _ ⟨n, hn, rfl⟩
      exact G.pt_mem_block.mpr ⟨hn.2.1, hn.2.2, Finset.notMem_empty _⟩) h
  refine ⟨x, mem_univ _, hx.mono (principal_mono.mpr ?_)⟩
  rintro _ ⟨n, hn, rfl⟩
  exact hn.1

/-- An infinite subset missed by all the increments yields a closed set of
isolated points disjoint from both sides. -/
theorem infinite_clopen_of_not_captures (h : ¬G.Captures) :
    ∃ E : Set G.Space, E.Infinite ∧ IsClopen E ∧ (∀ x ∈ E, IsOpen {x}) ∧
      ∀ s a, G.edge s a ∉ E := by
  unfold Captures at h
  push Not at h
  obtain ⟨D, hD, hd⟩ := h
  have ho (x) (hx : x ∈ G.pt '' D) : IsOpen {x} := by
    obtain ⟨n, _, rfl⟩ := hx
    exact G.isOpen_pt n
  refine ⟨_, hD.image (show Function.Injective G.pt from fun _ _ he ↦ Space.point.inj he).injOn,
    ⟨?_, isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset ((ho x hx).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)⟩, ho, ?_⟩
  · apply isOpen_compl_iff.mp
    intro s a ha _
    refine ⟨⊥, ha, (hd s a).toFinset, ?_⟩
    rintro _ hi ⟨n, hn, rfl⟩
    obtain ⟨h₁, h₂, hf⟩ := G.pt_mem_block.mp hi
    exact hf ((hd s a).mem_toFinset.mpr ⟨hn, h₁, h₂⟩)
  rintro s a ⟨_, _, he⟩
  cases he

/-- If capture fails, an infinite closed set of isolated points prevents
pseudocompactness. -/
theorem captures_of_pseudocompactSpace (h : PseudocompactSpace G.Space) : G.Captures := by
  by_contra hc
  obtain ⟨_, hi, ho, hx, _⟩ := G.infinite_clopen_of_not_captures hc
  exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton hi ho.isClosed hx h

/-- A two-sided gap space is countably compact exactly when its layers capture
every infinite subset of the natural numbers. -/
theorem countablyCompactSpace_iff : CountablyCompactSpace G.Space ↔ G.Captures :=
  ⟨fun _ ↦ G.captures_of_pseudocompactSpace inferInstance, G.countablyCompactSpace_of_captures⟩

/-- Pseudocompactness and countable compactness coincide for two-sided gaps. -/
theorem pseudocompactSpace_iff : PseudocompactSpace G.Space ↔ CountablyCompactSpace G.Space :=
  ⟨fun h ↦ G.countablyCompactSpace_of_captures (G.captures_of_pseudocompactSpace h),
    fun _ ↦ inferInstance⟩

/-- An infinite bottom layer on the left precludes capture. -/
theorem not_captures_of_bottom_infinite (h : (G.layer false ⊥).Infinite) : ¬G.Captures := by
  intro hc
  obtain ⟨s, a, ha⟩ := hc _ h
  cases s
  · apply ha
    exact finite_empty.subset (fun _ hn ↦ (hn.2.2 hn.1).elim)
  exact ha ((G.cross Bool.false_ne_true ⊥ a).subset (fun _ hn ↦ ⟨hn.1, hn.2.1⟩))

end Data
end TopologyByExample.TwoSidedGap
