/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualNormal
import all TopologyByExample.Theorems.LabelCover

/-!
# Finite tests for homeomorphisms of eventually alternating labels

Two marked points detect the presence of a specified label in a normalised
representative through the specialisation order. For a finite label group
this gives finitely many points whose stabiliser preserves every label on
a given finite set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EventualLabels

variable {G : Type} [Group G]

private theorem exists_rep (u : ℕ → Option G)
    (hu : ∀ᶠ k in atTop, u k = (LabelCover.first G).val k) :
    ∃ x : Space G, ∀ k, (rep x).val.val k = u k := by
  have h : ∃ y : LabelCover.Total G, ∀ᶠ k in atTop, u k = y.val k := ⟨_, hu⟩
  let y : Total G := ⟨⟨u, LabelCover.infinite_of_tail h (· = none) LabelCover.Total.blanks,
    LabelCover.infinite_of_tail h (· ≠ none) LabelCover.Total.labels⟩, 1, by simpa using hu⟩
  exact ⟨project y, fun k ↦ by rw [rep_of_tail y hu]⟩

private theorem marker (n : ℕ) (o : Option G) (N : ℕ) :
    ∃ p : Space G, ∀ k, (rep p).val.val k =
      if k = n then o else if N ≤ k then (LabelCover.first G).val k else none := by
  apply exists_rep (fun k ↦ if k = n then o else if N ≤ k then (LabelCover.first G).val k else none)
  filter_upwards [eventually_gt_atTop n, eventually_ge_atTop N] with k hk hN
  simp [hk.ne', hN]

/-- Two points recognise a given label at one position by common specialisations. -/
theorem label_test (n : ℕ) (a : G) :
    ∃ p q : Space G, ∀ w, (rep w).val.val n = some a ↔
      ∃ z, w ⤳ z ∧ p ⤳ z ∧ ¬ q ⤳ z := by
  obtain ⟨p, hp⟩ := marker n (some a) 0
  obtain ⟨q, hq⟩ := marker (G := G) n none 0
  refine ⟨p, q, fun w ↦ ⟨fun hw ↦ ?_, ?_⟩⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (rep_tail w)
    obtain ⟨z, hz⟩ := marker n (some a) N
    refine ⟨z, specializes_iff.mpr ?_, specializes_iff.mpr ?_, fun h ↦ ?_⟩
    · intro k b hb
      rw [hz] at hb
      split at hb
      · subst k
        exact hw.trans hb
      split at hb
      · exact (hN _ ‹_›).trans hb
      · cases hb
    · intro k b hb
      rw [hz] at hb
      rw [hp]
      split at hb
      · subst k
        simpa using hb
      split at hb
      · simpa [‹k ≠ n›] using hb
      · cases hb
    · have he := specializes_iff.mp h n a (by simp [hz])
      simp [hq] at he
  · rintro ⟨z, hw, hpz, hqz⟩
    by_contra hn
    apply hqz
    refine specializes_iff.mpr fun k b hb ↦ ?_
    have hp' := specializes_iff.mp hpz k b hb
    by_cases hk : k = n
    · subst k
      have he : some a = some b := by simpa [hp] using hp'
      exact (hn ((specializes_iff.mp hw n b hb).trans he.symm)).elim
    · simpa [hp, hq, hk] using hp'

variable [Finite G]

private theorem coordinate_test (n : ℕ) :
    ∃ F : Set (Space G), F.Finite ∧ ∀ e : Space G ≃ₜ Space G, (∀ z ∈ F, e z = z) →
      ∀ (w : Space G) (a : G), (rep w).val.val n = some a →
        (rep (e w)).val.val n = some a := by
  choose p q ht using label_test (G := G) n
  refine ⟨range p ∪ range q, (finite_range p).union (finite_range q), ?_⟩
  intro e he w a ha
  obtain ⟨z, hw, hp, hq⟩ := (ht a w).mp ha
  refine (ht a _).mpr ⟨e z, hw.map e.continuous, ?_, fun h ↦ hq ?_⟩
  · have h := hp.map e.continuous
    rwa [he (p a) (Or.inl (mem_range_self a))] at h
  · rw [← he (q a) (Or.inr (mem_range_self a))] at h
    simpa only [e.symm_apply_apply] using h.map e.symm.continuous

/-- Every neighbourhood contains a smaller open neighbourhood preserved inside
the first by all homeomorphisms fixing a certain finite set pointwise. -/
theorem finite_tests (x : Space G) (U : Set (Space G)) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Set (Space G), F.Finite ∧ ∃ V : Set (Space G), IsOpen V ∧ x ∈ V ∧
      ∀ e : Space G ≃ₜ Space G, (∀ z ∈ F, e z = z) → MapsTo e V U := by
  have hn : project ⁻¹' U ∈ 𝓝 (rep x) :=
    (ho.preimage quotient_covering.continuous).mem_nhds (by simpa only [mem_preimage, project_rep])
  have hi : IsInducing (Subtype.val : Total G → LabelCover.Total G) := ⟨rfl⟩
  rw [hi.nhds_eq_comap] at hn
  obtain ⟨W, hW, hsub⟩ := Filter.mem_comap.mp hn
  have ht : (inferInstance : TopologicalSpace (LabelCover.Total G)) =
      generateFrom {V | ∃ n a, V = LabelCover.slice n a} := rfl
  have hb := isTopologicalBasis_of_subbasis ht
  obtain ⟨V, hV, hxV, hVW⟩ := hb.mem_nhds_iff.mp hW
  have hop : IsOpen (Subtype.val ⁻¹' V : Set (Total G)) :=
    (hb.isOpen hV).preimage continuous_subtypeVal
  obtain ⟨S, ⟨hfin, hs⟩, rfl⟩ := hV
  have := hfin.to_subtype
  choose n a hna using fun s : S ↦ hs s.property
  choose F hF htest using fun s ↦ coordinate_test (G := G) (n s)
  refine ⟨⋃ s, F s, finite_iUnion hF, _, quotient_covering.isCoveringMap.isOpenMap _ hop,
    ⟨rep x, hxV, project_rep x⟩, ?_⟩
  rintro e he _ ⟨y, hy, rfl⟩
  obtain ⟨g, hg⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp (project_rep (project y)).symm
  have hy' : rep (project y) = g⁻¹ • y := (inv_smul_eq_iff.mpr hg.symm).symm
  rw [← project_rep (e (project y)), ← quotient_covering.map_smul g]
  apply hsub
  apply hVW
  intro A hA
  let s : S := ⟨A, hA⟩
  have heq : A = LabelCover.slice (n s) (a s) := hna s
  have hl : y.val.val (n s) = some (a s) := hy _ (heq ▸ hA)
  have hylabel : (rep (project y)).val.val (n s) = some (g⁻¹ * a s) := by
    rw [hy', smul_val, LabelCover.smul_val, hl]
    rfl
  have him := htest s e (fun z hz ↦ he z (mem_iUnion.mpr ⟨s, hz⟩)) _ _ hylabel
  rw [heq]
  change (g • rep (e (project y))).val.val (n s) = some (a s)
  simp [smul_val, LabelCover.smul_val, him]

end TopologyByExample.EventualLabels
