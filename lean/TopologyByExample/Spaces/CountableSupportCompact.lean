/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableSupportStars
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.SubmaximalFiltered
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Compact subsets of the countable support stars

Compact subsets meet finitely many support points and contain only finitely many
isolated points beyond those supports. The apex is isolated on each compact subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableSupportStars

open Space

private theorem labels_finite {K : Set Space} (hk : IsCompact K) :
    (tip ⁻¹' K).Finite := by
  have h : (K ∩ range tip).Finite := by
    refine submaximal.finite_nonisolated hk inter_subset_left ?_
    rintro _ ⟨-, i, rfl⟩ ho
    have := (ho.1 i (mem_singleton _)).1
    simp at this
  have hi : Function.Injective tip := fun _ _ he ↦ Space.tip.inj he
  exact (h.preimage hi.injOn).subset fun i hi ↦ ⟨hi, mem_range_self i⟩

private def support (K : Set Space) : Set ℝ :=
  insert 0 (⋃ i ∈ tip ⁻¹' K, i.val)

private theorem support_countable {K : Set Space} (hk : IsCompact K) :
    (support K).Countable :=
  ((labels_finite hk).countable.biUnion fun i _ ↦ i.property).insert _

private def avoid (K : Set Space) (J : Set ℝ) : Set Space :=
  {x | match x with
  | dot t => t ∉ J
  | tip i => tip i ∈ K
  | apex => True}

private theorem open_avoid {K : Set Space} {J : Set ℝ} (hj : J.Countable)
    (hs : ∀ t ∈ J, t ∉ support K) : IsOpen (avoid K J) := by
  refine ⟨fun i hi ↦ ⟨fun hz ↦ hs 0 hz (mem_insert _ _), fun t ht h ↦ ?_⟩, fun _ ↦ ?_⟩
  · exact hs t h (Or.inr (mem_iUnion₂.mpr ⟨i, hi, ht⟩))
  · exact hj.mono fun t ht ↦ of_not_not ht

private theorem outside_finite {K : Set Space} (hk : IsCompact K) :
    (dot ⁻¹' K \ support K).Finite := by
  by_contra h
  obtain ⟨J, hj, hc, hi⟩ := Infinite.exists_subset_countable_infinite h
  have ho := open_avoid (K := K) hc fun t ht ↦ (hj ht).2
  have he : K ∩ (avoid K J)ᶜ = dot '' J := by
    refine subset_antisymm ?_ ?_
    · rintro (t | i | _) ⟨hx, hn⟩
      · exact ⟨t, of_not_not hn, rfl⟩
      · exact (hn hx).elim
      · exact (hn trivial).elim
    · rintro _ ⟨t, ht, rfl⟩
      exact ⟨(hj ht).1, fun hn ↦ hn ht⟩
  have hd : IsDiscrete (dot '' J) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨_, open_dot t, inter_eq_self_of_subset_left
      (singleton_subset_iff.mpr ⟨t, ht, rfl⟩)⟩
  have hf : IsCompact (dot '' J) := he ▸ hk.inter_right ho.isClosed_compl
  exact (hi.image (show Function.Injective dot from fun _ _ e ↦ Space.dot.inj e).injOn)
    (hf.finite hd)

private theorem trace_countable {K : Set Space} (hk : IsCompact K) :
    (dot ⁻¹' K).Countable :=
  ((support_countable hk).union (outside_finite hk).countable).mono fun _ ht ↦
    or_iff_not_imp_left.mpr fun hn ↦ ⟨ht, hn⟩

/-- Each compact set contains only countably many points. -/
theorem compactSetsCountable : CompactSetsCountable Space := by
  intro K hk
  refine ((((trace_countable hk).image dot).union
    ((labels_finite hk).countable.image tip)).insert apex).mono ?_
  rintro (t | i | _) hx
  · exact Or.inr (Or.inl ⟨t, hx, rfl⟩)
  · exact Or.inr (Or.inr ⟨i, hx, rfl⟩)
  · exact mem_insert _ _

/-- The apex is relatively isolated on every compact set but is not isolated. -/
theorem not_k1 : ¬ CompactlyCoherentSpace Space := by
  intro h
  have ho : IsOpen ({apex} : Set Space) := by
    apply CompactlyCoherentSpace.isOpen_iff.mpr
    intro K hk
    let V : Set Space := insert apex (dot '' (dot ⁻¹' K)ᶜ)
    have hv : IsOpen V := by
      refine ⟨?_, fun _ ↦ ?_⟩
      · intro i hi
        simp [V] at hi
      · apply (trace_countable hk).mono
        intro t ht
        exact of_not_not fun hn ↦ ht (Or.inr ⟨t, hn, rfl⟩)
    refine isOpen_induced_iff.mpr ⟨V, hv, ?_⟩
    ext x
    change x.val ∈ V ↔ x.val = apex
    rcases x with ⟨x, hx⟩
    cases x <;> simp [V, hx]
  exact not_countable_univ (α := ℝ) ((ho.2 (mem_singleton _)).mono fun t _ ↦ by simp)

/-- No compact set containing the apex has a countable neighbourhood base. -/
theorem not_pointwiseCountableType : ¬ PointwiseCountableType Space := by
  intro h
  obtain ⟨K, hq, hk, hb⟩ := h apex
  obtain ⟨U, ho, hu⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  have hc : (⋃ n, {t | dot t ∉ U n}).Countable :=
    countable_iUnion fun n ↦ (ho n).1.2 ((ho n).2 hq)
  have hm := ((support_countable hk).union (trace_countable hk)).union hc
  obtain ⟨t, ht⟩ : ∃ t, t ∉ (support K ∪ (dot ⁻¹' K) ∪ ⋃ n, {t | dot t ∉ U n}) := by
    by_contra! h
    exact not_countable_univ (α := ℝ) (hm.mono fun t _ ↦ h t)
  have ht' : t ∉ support K := fun hs ↦ ht (Or.inl (Or.inl hs))
  have hv := open_avoid (K := K) (countable_singleton t) (by simpa using ht')
  have hs : K ⊆ avoid K {t} := by
    rintro (r | i | _) hx
    · exact fun he ↦ ht (Or.inl (Or.inr ((mem_singleton_iff.mp he) ▸ hx)))
    · exact hx
    · trivial
  obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp (hv.mem_nhdsSet.mpr hs)
  have hmem : dot t ∈ U n := of_not_not fun he ↦ ht (Or.inr (mem_iUnion.mpr ⟨n, he⟩))
  exact hn hmem (mem_singleton _)

end TopologyByExample.CountableSupportStars
