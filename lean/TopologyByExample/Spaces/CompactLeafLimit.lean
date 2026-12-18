/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.LeafLimit
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Spaces.OpcRationals
import all TopologyByExample.Theorems.LeafBundle013
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# A limit over the leaves of the duplicate of the rationals

Neighbourhoods of the tip contain the leaves outside a compact set of
indices. The resulting space refines the one-point compactification of
the duplicate and is still pseudocompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactLeafLimit

open AlexandroffDuplicate

/-- The duplicate before adjoining the tip. -/
abbrev X := AlexandroffDuplicate ℚ

/-- The duplicate and its additional limit. -/
inductive Space
  /-- A point in the duplicate. -/
  | old (a : X)
  /-- The point at infinity. -/
  | tip

open Space

/-- The isolated point over a rational number. -/
def leaf (x : ℚ) := old (outer x)

private def base (x : ℚ) := old (inner x)

instance : Countable Space := by
  let f : Space → Option (ℚ × Bool)
    | tip => none
    | old a => some a
  apply Function.Injective.countable (f := f)
  rintro (x | _) (y | _) h
  · exact congrArg old (Option.some.inj h)
  · cases h
  · cases h
  · rfl

instance : Nontrivial Space := ⟨tip, leaf 0, by simp [leaf]⟩

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧
    (tip ∈ U → ∃ K : Set ℚ, IsCompact K ∧ ∀ x ∉ K, leaf x ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, isCompact_empty, fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ h k := by
    refine ⟨h.1.inter k.1, fun ht ↦ ?_⟩
    obtain ⟨K, hk, ha⟩ := h.2 ht.1
    obtain ⟨L, hl, hb⟩ := k.2 ht.2
    exact ⟨_, hk.union hl, fun x hn ↦
      ⟨ha x (fun h ↦ hn (Or.inl h)), hb x (fun h ↦ hn (Or.inr h))⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro ⟨U, hu, hp⟩
    obtain ⟨K, hk, hs⟩ := (h U hu).2 hp
    exact ⟨K, hk, fun x hn ↦ mem_sUnion_of_mem (hs x hn) hu⟩

private theorem embedding : IsOpenEmbedding old := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ old.inj h) ?_
  intro U hu
  refine ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective old from fun _ _ h ↦ old.inj h)]
  rintro ⟨_, _, h⟩
  cases h

private theorem open_leaf (x : ℚ) : IsOpen {leaf x} := by
  simpa [leaf] using embedding.isOpenMap _ (isOpen_singleton_outer x)

instance : HasIsolatedPoint Space := ⟨leaf 0, open_leaf 0⟩

private theorem open_tip {K : Set ℚ} (hk : IsCompact K) :
    IsOpen (insert tip (leaf '' Kᶜ)) := by
  refine ⟨isOpen_iff_forall_mem_open.mpr ?_, fun _ ↦ ⟨_, hk, fun x hx ↦ .inr ⟨x, hx, rfl⟩⟩⟩
  rintro a (h | ⟨x, hx, he⟩)
  · cases h
  refine ⟨_, singleton_subset_iff.mpr (show outer x ∈ old ⁻¹' insert tip (leaf '' Kᶜ)
      from .inr ⟨x, hx, rfl⟩), isOpen_singleton_outer x, ?_⟩
  exact (old.inj he).symm

private def forget : Space → OnePoint X
  | tip => OnePoint.infty
  | old x => OnePoint.some x

private theorem continuous_forget : Continuous forget := by
  refine continuous_def.mpr fun U ho ↦ ⟨ho.preimage OnePoint.continuous_coe, fun ht ↦ ?_⟩
  obtain ⟨_, hc⟩ := (OnePoint.isOpen_iff_of_mem (s := U) ht).mp ho
  exact ⟨_, hc.image continuous_fst, fun x h ↦
    not_not.mp fun he ↦ h ⟨outer x, he, rfl⟩⟩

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

instance : FrechetUrysohnSpace Space := by
  constructor
  intro A x hx
  cases x with
  | old a =>
    have ha := embedding.isOpenMap.preimage_closure_subset_closure_preimage
      (show a ∈ old ⁻¹' closure A from hx)
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ha
    exact ⟨fun n ↦ old (u n), hu, (embedding.continuous.tendsto _).comp ht⟩
  | tip =>
    by_cases h : tip ∈ A
    · exact ⟨fun _ ↦ tip, fun _ ↦ h, tendsto_const_nhds⟩
    have hn : ¬IsCompact (closure (leaf ⁻¹' A)) := by
      intro hk
      obtain ⟨_, ht | ⟨x, he, rfl⟩, hm⟩ :=
        mem_closure_iff.mp hx _ (open_tip hk) (Or.inl rfl)
      · exact h (ht ▸ hm)
      exact he (subset_closure hm)
    obtain ⟨u, hu, he⟩ := OpcRationals.escape hn
    refine ⟨fun n ↦ leaf (u n), hu, tendsto_nhds.mpr fun U ho ht ↦ ?_⟩
    obtain ⟨K, hk, hs⟩ := ho.2 ht
    exact (he K hk).mono fun n h ↦ hs _ h

private theorem compact_lift {K : Set ℚ} (hk : IsCompact K) : IsCompact (fst ⁻¹' K) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_
  by_cases h : ∃ p, {p} ∈ f
  · obtain ⟨p, hp⟩ := h
    have hmem := le_principal_iff.mp hf
    obtain ⟨q, hq, he⟩ := ((show ∀ᶠ x in f.toFilter, x ∈ fst ⁻¹' K from hmem).and
      (show ∀ᶠ x in f.toFilter, x ∈ ({p} : Set X) from hp)).exists
    exact ⟨p, mem_singleton_iff.mp he ▸ hq, (le_pure_iff.mpr hp).trans (pure_le_nhds p)⟩
  push Not at h
  obtain ⟨y, hy, ht⟩ := hk.ultrafilter_le_nhds (f.map fst)
    (by rw [le_principal_iff] at hf ⊢; exact hf)
  refine ⟨inner y, hy, (le_inf ?_ ?_).trans (le_nhds_inner y)⟩
  · exact map_le_iff_le_comap.mp ht
  exact le_principal_iff.mpr (Ultrafilter.compl_mem_iff_notMem.mpr (h _))

private theorem close_base {K : Set ℚ} (hk : IsCompact K) (x : ℚ) :
    base x ∈ closure (leaf '' Kᶜ) := by
  refine mem_closure_iff.mpr fun V hv hx ↦ ?_
  obtain ⟨W, hw, hs⟩ := mem_nhds_inner_iff.mp (hv.1.mem_nhds
    (show inner x ∈ old ⁻¹' V from hx))
  by_contra hn
  have hsub : W ⊆ insert x K := by
    intro y hy
    by_cases he : y = x
    · exact .inl he
    exact .inr (not_not.mp fun hm ↦ hn
      ⟨_, hs (outer y) hy (fun h ↦ he (outer_inj.mp h)), y, hm, rfl⟩)
  have hh := mem_interior_iff_mem_nhds.mpr (mem_of_superset hw hsub)
  rw [Rat.interior_compact_eq_empty (hk.insert x)] at hh
  exact hh

instance : PseudocompactSpace Space := by
  constructor
  intro f
  let I := Ioo (f tip - 1) (f tip + 1)
  have ht : f tip ∈ I := by constructor <;> linarith
  obtain ⟨K, hk, hu⟩ := (isOpen_Ioo.preimage f.continuous).2
    (show tip ∈ f ⁻¹' I from ht)
  have hi : IsCompact (Icc (f tip - 1) (f tip + 1)) := isCompact_Icc
  have hc := hi.union ((compact_lift hk).image (f.continuous.comp embedding.continuous))
  have hsub : range f ⊆ Icc (f tip - 1) (f tip + 1) ∪
      (f ∘ old) '' (fst ⁻¹' K) := by
    rintro _ ⟨(_ | _), rfl⟩
    · rename_i x
      induction x using AlexandroffDuplicate.induction with
      | inner x =>
        have hs : leaf '' Kᶜ ⊆ f ⁻¹' Icc (f tip - 1) (f tip + 1) := by
          rintro _ ⟨y, hy, rfl⟩
          exact Ioo_subset_Icc_self (hu y hy)
        exact .inl (closure_minimal hs (hi.isClosed.preimage f.continuous) (close_base hk x))
      | outer x =>
        by_cases hx : x ∈ K
        · exact .inr ⟨outer x, hx, rfl⟩
        exact .inl (Ioo_subset_Icc_self (hu x hx))
    exact .inl (Ioo_subset_Icc_self ht)
  exact ⟨hc.bddAbove.mono hsub, hc.bddBelow.mono hsub⟩

private theorem emb : IsEmbedding base :=
  embedding.isEmbedding.comp innerEmbedding

/-- The embedded rationals have no isolated point. -/
theorem not_scattered : ¬ ScatteredSpace Space := by
  intro _
  have hs : ScatteredSpace ℚ := ScatteredSpace.of_injective emb.injective emb.continuous
  obtain ⟨x, _, W, hw, h⟩ := scatteredSpace_iff_exists_isolated.mp hs univ univ_nonempty
  have hi := mem_interior_iff_mem_nhds.mpr
    (mem_of_superset hw (show W ⊆ {x} from fun _ h' ↦ h ⟨h', trivial⟩))
  rw [Rat.interior_compact_eq_empty isCompact_singleton] at hi
  exact hi

instance : TotallyDisconnectedSpace Space := by
  refine ⟨fun S _ hs ↦ ?_⟩
  by_cases hl : ∃ x, leaf x ∈ S
  · obtain ⟨x, hx⟩ := hl
    exact subsingleton_of_subset_singleton
      (hs.subset_isClopen ⟨isClosed_singleton, open_leaf x⟩ ⟨_, hx, rfl⟩)
  by_cases ht : tip ∈ S
  · refine subsingleton_of_subset_singleton (a := tip) fun a ha ↦ ?_
    by_contra h
    obtain ⟨b, hb, hu, hv⟩ := hs _ {tip}ᶜ (open_tip isCompact_empty)
      isOpen_compl_singleton (by rintro (_ | _) _ <;> simp)
      ⟨tip, ht, .inl rfl⟩ ⟨a, ha, h⟩
    rcases hu with rfl | ⟨x, _, rfl⟩
    · exact hv rfl
    exact hl ⟨x, hb⟩
  refine (emb.isTotallyDisconnected_range.mpr inferInstance) S ?_ hs
  rintro (x | _) hx
  · induction x using AlexandroffDuplicate.induction with
    | inner x => exact ⟨x, rfl⟩
    | outer x => exact (hl ⟨x, hx⟩).elim
  exact (ht hx).elim

private theorem adheres {V : Set Space} (hv : IsOpen V) (ht : tip ∈ V) (x : ℚ) :
    base x ∈ closure V := by
  obtain ⟨K, hk, he⟩ := hv.2 ht
  exact closure_mono (image_subset_iff.mpr fun y hy ↦ he y hy) (close_base hk x)

/-- The tip has no disjoint neighbourhoods from any inner point. -/
theorem not_t2 : ¬ T2Space Space := by
  intro _
  obtain ⟨U, V, hu, hv, ht, hx, hd⟩ := t2_separation
    (show tip ≠ base 0 by simp [base])
  obtain ⟨_, hy, hz⟩ := mem_closure_iff.mp (adheres hu ht 0) _ hv hx
  exact disjoint_left.mp hd hz hy

/-- First countability and uniqueness of sequential limits would give separation. -/
theorem not_firstCountable : ¬ FirstCountableTopology Space := by
  intro _
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := Space)
  exact not_t2 t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

/-- No regular open neighbourhood of the tip misses all the inner points. -/
theorem not_semiregular : ¬ SemiregularSpace Space := by
  intro h
  obtain ⟨U, hu, ht, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show tip ∈ insert tip (leaf '' (∅ : Set ℚ)ᶜ) from .inl rfl) (open_tip isCompact_empty)
  have ho : IsOpen U := IsRegularOpen.isOpen hu
  obtain ⟨K, hk, he⟩ := ho.2 ht
  have hn : K ≠ univ := by
    intro h
    rw [h] at hk
    have hh := Rat.interior_compact_eq_empty hk
    simp at hh
  obtain ⟨x, hx⟩ := Set.nonempty_compl.mpr hn
  have hv := embedding.isOpenMap _ (isOpen_fst_preimage hk.isClosed.isOpen_compl)
  have hc : old '' (fst ⁻¹' Kᶜ) ⊆ closure U := by
    rintro _ ⟨a, ha, rfl⟩
    induction a using AlexandroffDuplicate.induction with
    | inner y => exact adheres ho ht y
    | outer y => exact subset_closure (he y ha)
  have hm := interior_maximal hc hv (show base x ∈ old '' (fst ⁻¹' Kᶜ) from ⟨inner x, hx, rfl⟩)
  rw [show interior (closure U) = U from hu] at hm
  have hh := hs hm
  simp [leaf, base] at hh

private def core := insert tip (leaf '' (∅ : Set ℚ)ᶜ)

private theorem closed_emb : IsClosedEmbedding base := by
  have he : (range base)ᶜ = core := by
    ext x
    cases x with
    | tip => simp [core, base]
    | old a =>
      induction a using AlexandroffDuplicate.induction with
      | inner y => simp [core, leaf, base]
      | outer y => simp [core, leaf, base]
  exact ⟨emb, isOpen_compl_iff.mp (he.symm ▸ open_tip isCompact_empty)⟩

/-- A compact neighbourhood of the tip would contain the closed copy of the rationals. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro _
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds tip
  obtain ⟨U, hu, ho, ht⟩ := mem_nhds_iff.mp hm
  have he : base ⁻¹' K = univ := eq_univ_of_forall fun x ↦
    closure_minimal hu (KCSpace.isClosed_of_isCompact _ hk) (adheres ho ht x)
  have hh := Rat.interior_compact_eq_empty (closed_emb.isCompact_preimage hk)
  simp [he] at hh

/-- Any locally finite open family can meet the inner copy in only finitely many members. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace Space := by
  intro h
  let U (n : ℕ) := core ∪ old '' (fst ⁻¹' Iio (n : ℚ))
  have ho (n : ℕ) : IsOpen (U n) :=
    (open_tip isCompact_empty).union (embedding.isOpenMap _ (isOpen_fst_preimage isOpen_Iio))
  have hc : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    rintro (x | _)
    · obtain ⟨n, hn⟩ := exists_nat_gt (fst x)
      exact mem_sUnion.mpr ⟨_, mem_range_self n, .inr ⟨x, hn, rfl⟩⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self 0, .inl (.inl rfl)⟩
  obtain ⟨V, hv, he, hl, hs⟩ := h.locallyFinite_refinement _ (countable_range U)
    (forall_mem_range.mpr ho) hc
  obtain ⟨W, hw, hf⟩ := hl tip
  obtain ⟨O, hO, hop, ht⟩ := mem_nhds_iff.mp hw
  choose k hk using fun v : V ↦ show ∃ n, v.val ⊆ U n from by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hs _ v.property
    exact ⟨n, hn⟩
  obtain ⟨N, hn⟩ := (hf.image k).bddAbove
  obtain ⟨v, hm, hx⟩ := mem_sUnion.mp (he.symm ▸ mem_univ (base N) : base N ∈ ⋃₀ V)
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (adheres hop ht N) _ (hv v hm) hx
  have hle : k ⟨v, hm⟩ ≤ N := hn ⟨⟨v, hm⟩, ⟨z, hz, hO hz'⟩, rfl⟩
  rcases hk ⟨v, hm⟩ hx with hh | ⟨x, ha, hx⟩
  · simp [core, base, leaf] at hh
  obtain rfl : x = inner (N : ℚ) := old.inj hx
  exact (not_lt_of_ge (Nat.cast_le.mpr hle : (k ⟨v, hm⟩ : ℚ) ≤ N)) ha

end TopologyByExample.CompactLeafLimit
