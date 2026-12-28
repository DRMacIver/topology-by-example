/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Chains

/-!
# Partitions for families of at most ℵ₁ open σ-compact sets

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

open Forcing.TreeSplit
open scoped Function

local notation "I" => OrdinalCombinatorics.OmegaOne

variable {X ι : Type*} [TopologicalSpace X] {Y : Set X}

/-- Countable collections of stages have an upper stage containing their
relative closure, so the whole chain has relatively closed union. -/
theorem closed_chain [FirstCountableTopology X] [LinearOrder ι] {U : ι → Set X}
    (hg : ∀ a, Y ∩ closure (before U a) ⊆ U a)
    (hb : ∀ u : ℕ → ι, ∃ a, ∀ n, u n < a) :
    Y ∩ closure (⋃ a, U a) ⊆ ⋃ a, U a := by
  rintro x ⟨hx, hc⟩
  obtain ⟨z, hz, hl⟩ := mem_closure_iff_seq_limit.mp hc
  choose u hu using fun n ↦ mem_iUnion.mp (hz n)
  obtain ⟨a, ha⟩ := hb u
  exact mem_iUnion.mpr ⟨a, hg a ⟨hx, mem_closure_iff_seq_limit.mpr
    ⟨z, fun n ↦ mem_before.mpr ⟨u n, ha n, hu n⟩, hl⟩⟩⟩

/-- A bad cut has a marked point at the current stage missing all earlier stages. -/
theorem mark_cuts [LinearOrder ι] {U : ι → Set X}
    (hg : ∀ a, Y ∩ closure (before U a) ⊆ U a) (hb : IsStationary (badCuts Y U)) :
    ∃ y : ι → X, ∀ a ∈ badCuts Y U, y a ∈ U a ∧ y a ∈ closure (before U a) ∧
      y a ∉ before U a := by
  have h (a) (ha : a ∈ badCuts Y U) :
      ∃ x ∈ U a, x ∈ closure (before U a) ∧ x ∉ before U a := by
    obtain ⟨x, hx, hn⟩ := not_subset.mp ha
    exact ⟨x, hg _ hx, hx.2, hn⟩
  obtain ⟨a, ha⟩ := hb.nonempty
  obtain ⟨x, -⟩ := h a ha
  have : Nonempty X := ⟨x⟩
  choose! y hy using h
  exact ⟨y, hy⟩

variable [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] [FirstCountableTopology X]

/-- A stationary set of bad cuts would give stationary disjoint neighbourhoods
meeting one earlier σ-compact stage, by pressing down. -/
theorem small_good_cuts (hc : FiniteIncidence) (hp : ClubSeparation)
    {U : I → Set X} (ho : ∀ a, IsOpen (U a)) (hs : ∀ a, IsSigmaCompact (U a))
    (hg : ∀ a, Y ∩ closure (before U a) ⊆ U a) : ¬ IsStationary (badCuts Y U) := by
  intro hb
  obtain ⟨y, hy⟩ := mark_cuts hg hb
  have hmiss (a) (ha : a ∈ badCuts Y U) (b) (hlt : b < a) : y a ∉ U b :=
    fun h ↦ (hy a ha).2.2 (mem_before.mpr ⟨b, hlt, h⟩)
  have hi : InjOn y (badCuts Y U) := by
    intro a ha b hb h
    rcases lt_trichotomy a b with hl | he | hl
    · exact (hmiss b hb a hl (h ▸ (hy a ha).1)).elim
    · exact he
    exact (hmiss a ha b hl (h.symm ▸ (hy b hb).1)).elim
  have ht (b : I) : {a | a ∈ badCuts Y U ∧ y a ∈ U b}.Countable := by
    have hcount : (Iic b).Countable := by
      rw [← Iio_union_right]
      exact (to_countable (Iio b)).union (countable_singleton _)
    exact hcount.mono fun a ha ↦ le_of_not_gt fun h ↦ hmiss a ha.1 b h ha.2
  obtain ⟨A, hab, hA, V, hv, hyv, hk⟩ := stationary_expansion hc hp hb ho hs ht
    (fun a ha ↦ mem_iUnion.mpr ⟨a, (hy a ha).1⟩) hi
  have he (a) (ha : a ∈ A) : ∃ b < a, (U b ∩ V a).Nonempty := by
    obtain ⟨x, hx, h⟩ := mem_closure_iff.mp (hy a (hab ha)).2.1 _ (hv a) (hyv a ha)
    obtain ⟨b, hba, hxb⟩ := mem_before.mp h
    exact ⟨b, hba, x, hxb, hx⟩
  choose! f hf hf' using he
  have hcof : cof I ≠ ℵ₀ := by rw [RudinDowker.cof_index 0]; simp
  obtain ⟨b, h⟩ := exists_isStationary_preimage_singleton hcof hA hf
  apply not_countable_of_isStationary h
  apply (hk _ (hs b) (.inl (subset_iUnion U b))).mono
  exact fun a ha ↦ ⟨ha.1, (show f a = b from ha.2) ▸ hf' a ha.1⟩

/-- A patch which splits into at most ℵ₁ σ-compact patches. -/
@[expose] def Partitioned (Y Z : Set X) : Prop :=
  Patch Y Z ∧ ∃ D : I → Set X, (∀ a, Patch Y (D a)) ∧ (∀ a, IsSigmaCompact (D a)) ∧
    Pairwise (Disjoint on D) ∧ ⋃ a, D a = Z

/-- Enlarge ℵ₁ Lindelöf sets to a single partitioned patch. -/
theorem enlarge_small (hc : FiniteIncidence) (hp : ClubSeparation)
    (hy : IsOpen Y) {K : I → Set X}
    (hs : ∀ a, IsLindelof (K a)) (hky : ∀ a, K a ⊆ Y) :
    ∃ Z, Partitioned Y Z ∧ (⋃ a, K a) ⊆ Z := by
  let P (D : Set X) := IsOpen D ∧ IsSigmaCompact D ∧ D ⊆ Y
  let R (a : I) (E D : Set X) := Y ∩ closure E ⊆ D ∧ K a ⊆ D
  have step (a : I) (v : Iio a → Set X) (hv : ∀ b, P (v b)) :
      ∃ D, P D ∧ R a (⋃ b, v b) D := by
    obtain ⟨V, hvo, hvs, hcov, hvy⟩ := sigma_enlarge_closure hc hp hy
      (isOpen_iUnion (fun b ↦ (hv b).1)) (isSigmaCompact_iUnion _ (fun b ↦ (hv b).2.1))
      (iUnion_subset fun b ↦ (hv b).2.2)
    obtain ⟨D, hd, hdσ, hm, hdy⟩ := sigma_enlarge hy
      (hvs.isLindelof.union (hs a)) (union_subset hvy (hky a))
    exact ⟨D, ⟨hd, hdσ, hdy⟩, hcov.trans (subset_union_left.trans hm),
      subset_union_right.trans hm⟩
  obtain ⟨U, hu⟩ := choose_stages P R step
  have huo a := (hu a).1.1
  have hus a := (hu a).1.2.1
  have huy a := (hu a).1.2.2
  have hg a := (hu a).2.1
  have hsub (a : I) : before U a ⊆ U a := by
    intro x hx
    obtain ⟨b, -, hb⟩ := mem_before.mp hx
    exact hg a ⟨huy b hb, subset_closure hx⟩
  obtain ⟨D, hd, hdu, hdis, heq⟩ :=
    cut_partition huo huy hsub (small_good_cuts hc hp huo hus hg)
  refine ⟨⋃ a, U a, ⟨⟨isOpen_iUnion huo, iUnion_subset huy, closed_chain hg ?_⟩,
    D, hd, ?_, hdis, heq⟩, iUnion_mono fun a ↦ (hu a).2.2⟩
  · intro u
    obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range u)
    exact ⟨a, fun n ↦ ha (mem_range_self n)⟩
  · intro a
    obtain ⟨b, hb⟩ := hdu a
    exact (hd a).sigma (hus b) (huy b) hb

end TopologyByExample.CompactHausdorff
