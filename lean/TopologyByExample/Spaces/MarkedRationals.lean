/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Spaces.OpcRationals
import all TopologyByExample.Theorems.LeafBundle013
import TopologyByExample.Theorems.EngelkingIntegration
import Mathlib.Topology.DiscreteSubset

/-!
# Marked rational rows

Adjoin a point to a disjoint sum of copies of the rationals. Its neighbourhoods
can miss all the marks and an arbitrary compact subset of the sum. This refines
the one-point compactification while retaining dense neighbourhoods at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MarkedRationals

/-- The disjoint sum of the rational rows. -/
abbrev X := ℕ × ℚ

/-- The ordinary rows and the dispersion point. -/
inductive Space
  /-- A point of a rational row. -/
  | base (x : ℕ × ℚ)
  /-- The added point. -/
  | tip

open Space

instance : Countable Space := by
  let f : Space → Option X
    | tip => none
    | base a => some a
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

instance : Nontrivial Space := ⟨tip, base (0, 0), by simp⟩

/-- All ordinary points except the mark in each row. -/
def D : Set X := {x | x.2 ≠ 0}

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧
    (tip ∈ U → ∃ K : Set X, IsCompact K ∧ ∀ x ∈ D, x ∉ K → base x ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, isCompact_empty, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ h k := by
    refine ⟨h.1.inter k.1, fun ht ↦ ?_⟩
    obtain ⟨K, hk, ha⟩ := h.2 ht.1
    obtain ⟨L, hl, hb⟩ := k.2 ht.2
    exact ⟨_, hk.union hl, fun x hx hn ↦
      ⟨ha x hx (fun h ↦ hn (Or.inl h)), hb x hx (fun h ↦ hn (Or.inr h))⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro ⟨U, hu, hp⟩
    obtain ⟨K, hk, hs⟩ := (h U hu).2 hp
    exact ⟨K, hk, fun x hx hn ↦ mem_sUnion_of_mem (hs x hx hn) hu⟩

private theorem embedding : IsOpenEmbedding base := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ base.inj h) ?_
  intro U hu
  refine ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective base from fun _ _ h ↦ base.inj h)]
  rintro ⟨_, _, h⟩
  cases h

private theorem row_embedding (i : ℕ) :
    IsOpenEmbedding (fun x : ℚ ↦ base (i, x)) := by
  refine embedding.comp (f := Prod.mk i) ?_
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_const.prodMk continuous_id) (fun _ _ h ↦ (Prod.mk.inj h).2) ?_
  intro U hu
  have he : Prod.mk i '' U = {i} ×ˢ U := by ext ⟨j, x⟩; simp [eq_comm, and_comm]
  rw [he]
  exact (isOpen_discrete _).prod hu

private theorem base_range : range base = {tip}ᶜ := by
  ext z
  cases z <;> simp

private def forget : Space → OnePoint X
  | tip => OnePoint.infty
  | base x => OnePoint.some x

private theorem continuous_forget : Continuous forget := by
  refine continuous_def.mpr fun U ho ↦ ⟨ho.preimage OnePoint.continuous_coe, fun ht ↦ ?_⟩
  obtain ⟨_, hc⟩ := (OnePoint.isOpen_iff_of_mem (s := U) ht).mp ho
  exact ⟨_, hc, fun _ _ h ↦ not_not.mp h⟩

instance : KCSpace Space where
  isClosed_of_isCompact K hk := by
    have hi : Function.Injective forget := by
      rintro (a | _) (b | _) h <;> simp_all [forget]
    have hc := (OnePoint.kcSpace_of_t2_of_firstCountable (X := X)).isClosed_of_isCompact _
      (hk.image continuous_forget)
    simpa only [preimage_image_eq _ hi] using hc.preimage continuous_forget

instance : T1Space Space := by
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := Space)
  exact t1Space_of_uniqueSequentialLimitsSpace

private theorem open_tip {K : Set X} (hk : IsCompact K) :
    IsOpen (insert tip (base '' (D \ K))) := by
  constructor
  · have he : base ⁻¹' insert tip (base '' (D \ K)) = D \ K := by ext; simp
    rw [he]
    exact (isOpen_compl_singleton.preimage continuous_snd).sdiff hk.isClosed
  exact fun _ ↦ ⟨K, hk, fun x hx hn ↦ Or.inr ⟨x, ⟨hx, hn⟩, rfl⟩⟩

instance : FrechetUrysohnSpace Space := by
  constructor
  intro A x hx
  cases x with
  | base a =>
    have ha := embedding.isOpenMap.preimage_closure_subset_closure_preimage
      (show a ∈ base ⁻¹' closure A from hx)
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ha
    exact ⟨fun n ↦ base (u n), hu, (embedding.continuous.tendsto _).comp ht⟩
  | tip =>
    by_cases h : tip ∈ A
    · exact ⟨fun _ ↦ tip, fun _ ↦ h, tendsto_const_nhds⟩
    let S := D ∩ (base ⁻¹' A)
    have hn : ¬IsCompact (closure S) := by
      intro hk
      obtain ⟨_, ht | ⟨x, ⟨hd, he⟩, rfl⟩, hm⟩ :=
        mem_closure_iff.mp hx _ (open_tip hk) (Or.inl rfl)
      · exact h (ht ▸ hm)
      exact he (subset_closure (show x ∈ S from ⟨hd, hm⟩))
    obtain ⟨u, hu, he⟩ := OpcRationals.escape hn
    refine ⟨fun n ↦ base (u n), fun n ↦ (hu n).2, tendsto_nhds.mpr fun U ho ht ↦ ?_⟩
    obtain ⟨K, hk, hs⟩ := ho.2 ht
    exact (he K hk).mono fun n h ↦ hs _ (hu n).1 h

private theorem dense_tip {U : Set Space} (hu : IsOpen U) (ht : tip ∈ U) : Dense U := by
  obtain ⟨K, hk, hs⟩ := hu.2 ht
  rintro (⟨i, q⟩ | _)
  · refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    by_contra hn
    have ho := hv.preimage (row_embedding i).continuous
    have hsub : (fun x : ℚ ↦ base (i, x)) ⁻¹' V ⊆ insert 0 (Prod.snd '' K) := by
      intro z hz
      by_cases h : z = 0
      · exact Or.inl h
      refine Or.inr ⟨(i, z), ?_, rfl⟩
      exact Classical.byContradiction fun he ↦ hn ⟨_, hz, hs (i, z) h he⟩
    have hq := interior_maximal hsub ho (show q ∈ _ from hx)
    rw [Rat.interior_compact_eq_empty ((hk.image continuous_snd).insert 0)] at hq
    exact hq
  exact subset_closure ht

instance : PreconnectedSpace Space := by
  constructor
  intro U V hU hV hcov hneU hneV
  rcases hcov (mem_univ tip) with ha | ha
  · obtain ⟨x, hx, hy⟩ := dense_iff_inter_open.mp (dense_tip hU ha)
      V hV (hneV.mono inter_subset_right)
    exact ⟨x, trivial, hy, hx⟩
  obtain ⟨x, hx, hy⟩ := dense_iff_inter_open.mp (dense_tip hV ha)
    U hU (hneU.mono inter_subset_right)
  exact ⟨x, trivial, hx, hy⟩

instance : HasDispersionPoint Space where
  exists_point := ⟨tip, base_range ▸
    embedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance⟩

private def mark (i : ℕ) := base (i, 0)

private def core := (range mark)ᶜ

private theorem open_core : IsOpen core := by
  have he : insert tip (base '' (D \ ∅)) = core := by
    ext z
    cases z with
    | tip => simp [core, mark]
    | base a =>
      rcases a with ⟨i, q⟩
      simp [D, core, mark, eq_comm]
  exact he ▸ open_tip isCompact_empty

private theorem tip_mem : tip ∈ core := by simp [core, mark]

/-- The marks form an infinite closed discrete set. -/
theorem not_compact : ¬ CompactSpace Space := by
  intro _
  have hc : IsClosed (range mark) := isOpen_compl_iff.mp open_core
  refine infinite_range_of_injective (f := mark)
    (fun i j he ↦ (Prod.mk.inj (base.inj he)).1) (hc.isCompact.finite ?_)
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨_, (row_embedding i).isOpen_range, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨0, rfl⟩, mem_range_self _⟩)⟩
  rintro _ ⟨⟨q, h⟩, j, rfl⟩
  have he : i = j := (Prod.mk.inj (base.inj h)).1
  rw [he]; rfl

/-- Compact sets are closed, so none can contain a dense neighbourhood of the tip. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro _
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds tip
  obtain ⟨U, hu, ho, ht⟩ := mem_nhds_iff.mp hm
  have he : K = univ := eq_univ_of_forall fun x ↦
    closure_minimal hu (KCSpace.isClosed_of_isCompact _ hk) (dense_tip ho ht x)
  exact not_compact ⟨he ▸ hk⟩

/-- Every neighbourhood of the tip is dense. -/
theorem not_semiregular : ¬ SemiregularSpace Space := by
  intro h
  obtain ⟨U, hu, ht, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp h).exists_subset_of_mem_open
    tip_mem open_core
  have hr : IsRegularOpen U := hu
  have he := isRegularOpen_iff.mp hr
  rw [(dense_tip hr.isOpen ht).closure_eq, interior_univ] at he
  exact hs (he ▸ mem_univ (mark 0)) (mem_range_self _)

/-- The tip is inseparable by disjoint neighbourhoods from any mark. -/
theorem not_t2 : ¬ T2Space Space := by
  intro _
  obtain ⟨U, V, hu, hv, ht, hm, hd⟩ := t2_separation (show tip ≠ mark 0 from by simp [mark])
  obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp (dense_tip hu ht) V hv ⟨_, hm⟩
  exact disjoint_left.mp hd hz' hz

/-- First countability together with uniqueness of sequential limits would be Hausdorff. -/
theorem not_firstCountable : ¬ FirstCountableTopology Space := by
  intro _
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := Space)
  exact not_t2 t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

/-- No singleton is open, so countability and the T₁ property imply meagreness. -/
theorem not_secondCategory : ¬ ¬ IsMeagre (univ : Set Space) := by
  intro h
  obtain ⟨x, hx⟩ := (hasIsolatedPoint_of_countable_of_not_isMeagre_univ h).exists_isOpen_singleton
  exact singleton_ne_univ x (IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x))

private def row (i : ℕ) : Set Space := range (fun x : ℚ ↦ base (i, x))

private theorem mark_mem (i : ℕ) : mark i ∈ row i := ⟨0, rfl⟩

private theorem row_unique {x : Space} {i j : ℕ} (hi : x ∈ row i) (hj : x ∈ row j) :
    i = j := by
  obtain ⟨a, rfl⟩ := hi
  obtain ⟨b, h⟩ := hj
  exact (Prod.mk.inj (base.inj h)).1.symm

private theorem finite_cover_core {U : Set (Set Space)} (ho : ∀ V ∈ U, IsOpen V)
    (hu : ⋃₀ U = univ) : ∃ F ⊆ U, F.Finite ∧ core ⊆ ⋃₀ F := by
  obtain ⟨W, hw, ht⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ tip : tip ∈ ⋃₀ U)
  obtain ⟨K, hk, hs⟩ := (ho W hw).2 ht
  obtain ⟨F, hF, hf, hcov⟩ := (hk.image embedding.continuous).elim_finite_subcover_image
    (c := id) ho (by simpa only [id, ← sUnion_eq_biUnion, hu] using (subset_univ (base '' K)))
  refine ⟨insert W F, insert_subset hw hF, hf.insert W, ?_⟩
  rintro (⟨i, q⟩ | _) hx
  · by_cases h : (i, q) ∈ K
    · obtain ⟨V, hv, hm⟩ := mem_iUnion₂.mp (hcov ⟨_, h, rfl⟩)
      exact mem_sUnion.mpr ⟨_, Or.inr hv, hm⟩
    have hd : (i, q) ∈ D := by
      change q ≠ 0
      rintro rfl
      exact hx (mem_range_self i)
    exact mem_sUnion.mpr ⟨_, Or.inl rfl, hs _ hd h⟩
  exact mem_sUnion.mpr ⟨_, Or.inl rfl, ht⟩

instance : MetacompactSpace Space := by
  constructor
  intro U ho hu
  obtain ⟨F, hF, hf, hs⟩ := finite_cover_core ho hu
  choose A ha hm using fun i ↦ mem_sUnion.mp (hu.symm ▸ mem_univ (mark i) : mark i ∈ ⋃₀ U)
  let B := fun i ↦ A i ∩ row i
  refine ⟨F ∪ range B, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
  · rintro _ (h | ⟨i, rfl⟩)
    · exact ho _ (hF h)
    exact (ho _ (ha i)).inter (row_embedding i).isOpen_range
  · by_cases h : x ∈ core
    · exact sUnion_mono subset_union_left (hs h)
    obtain ⟨i, rfl⟩ := not_not.mp h
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self i), hm i, mark_mem i⟩
  · intro x
    have hx : {i | x ∈ row i}.Subsingleton := fun _ hi _ hj ↦ row_unique hi hj
    refine ((hf.union (hx.finite.image B)).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, h | ⟨i, rfl⟩⟩ hh
    · exact Or.inl h
    exact Or.inr ⟨i, hh.2, rfl⟩
  rintro V (h | ⟨i, rfl⟩)
  · exact ⟨V, hF h, Subset.rfl⟩
  exact ⟨_, ha i, inter_subset_left⟩

/-- Members covering different marks must all meet every neighbourhood of the tip. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace Space := by
  intro h
  let U := insert core (range row)
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact open_core
    exact (row_embedding i).isOpen_range
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (⟨i, x⟩ | _)
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self i), x, rfl⟩
    exact mem_sUnion.mpr ⟨_, Or.inl rfl, tip_mem⟩
  obtain ⟨V, hv, he, hl, hs⟩ := h.locallyFinite_refinement U
    ((countable_range _).insert _) ho hc
  obtain ⟨W, hw, hf⟩ := hl tip
  obtain ⟨O, hO, hop, ht⟩ := mem_nhds_iff.mp hw
  have aux (v : V) : ∃ n, ∀ i, mark i ∈ v.val → i = n := by
    obtain ⟨_, rfl | ⟨n, rfl⟩, hk⟩ := hs _ v.property
    · exact ⟨0, fun i hi ↦ (hk hi (mem_range_self _)).elim⟩
    exact ⟨n, fun i hi ↦ row_unique (mark_mem i) (hk hi)⟩
  choose n hn using aux
  apply infinite_univ (α := ℕ)
  refine (hf.image n).subset fun i _ ↦ ?_
  obtain ⟨v, hm, hi⟩ := mem_sUnion.mp (he.symm ▸ mem_univ (mark i) : mark i ∈ ⋃₀ V)
  obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp (dense_tip hop ht) v (hv v hm) ⟨_, hi⟩
  exact ⟨⟨v, hm⟩, ⟨z, hz, hO hz'⟩, (hn ⟨v, hm⟩ i hi).symm⟩

end TopologyByExample.MarkedRationals
