/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Small

/-!
# Sequences and closed partitions in countable compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

-- The topology is parametrized by the choice of generating family.
set_option linter.concreteInstances false

variable [F : Family] {K : Set Point}

/-- In a countable compact set every sequence has a converging subsequence,
where the subsequence indices only need to tend to infinity. -/
theorem compact_limit (hk : IsCompact K) (s : ℕ → Point) (hs : ∀ n, s n ∈ K) :
    ∃ (z : Point) (φ : ℕ → ℕ), Tendsto φ atTop atTop ∧ Tendsto (s ∘ φ) atTop (𝓝 z) := by
  let u : ℕ → K := fun n ↦ ⟨s n, hs n⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Countable K := (compact_countable hk).to_subtype
  obtain ⟨φ, hφ, hlim⟩ := CountableCoherentCore.exists_subsequence_converging_at_cluster_points u
  obtain ⟨z, _, hz⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := u ∘ φ)
    (tendsto_principal.mpr (Eventually.of_forall fun _ ↦ trivial))
  exact ⟨z.val, φ, hφ, (continuous_subtypeVal.tendsto z).comp (hlim z hz)⟩

/-- A sequence in a compact set with none of its terms clustering must
approach its limiting height from above. -/
theorem thin_sequence (hk : IsCompact K) (s : ℕ → Point) (hs : ∀ n, s n ∈ K)
    (hn : ∀ n, ¬ MapClusterPt (s n) atTop s) :
    ∃ (u : ℕ → Point) (z : Point) (t : ℝ), (∀ n, u n ∈ K) ∧
      (∀ n, ¬ MapClusterPt (u n) atTop u) ∧ Tendsto u atTop (𝓝 z) ∧
      Tendsto u atTop cofinite ∧ Tendsto (height ∘ u) atTop (𝓝 t) ∧
      ∀ n, t < height (u n) := by
  obtain ⟨z, φ, hφ, hz⟩ := compact_limit hk s hs
  have hei : ∀ n, (height ∘ (s ∘ φ)) n ∈ Icc (0 : ℝ) 1 :=
    fun n ↦ ⟨(height_pos _).le, (height_lt_one _).le⟩
  obtain ⟨t, _, ψ, hψ, ht⟩ := isCompact_Icc.tendsto_subseq hei
  let v := (s ∘ φ) ∘ ψ
  have hvs (n : ℕ) : v n ∈ K := hs _
  have hv : Tendsto v atTop cofinite := by
    refine le_cofinite_iff_eventually_ne.mpr fun x ↦ ?_
    by_contra he
    have hfreq : ∃ᶠ n in atTop, v n = x := by
      exact he
    obtain ⟨j, rfl⟩ := hfreq.exists
    apply hn (φ (ψ j))
    apply MapClusterPt.of_comp (hφ.comp hψ.tendsto_atTop)
    exact mapClusterPt_iff_frequently.mpr fun U hu ↦ hfreq.mono fun i h ↦
      show v i ∈ U from h.symm ▸ mem_of_mem_nhds hu
  have habove : ∀ᶠ n in atTop, t < height (v n) := by
    by_contra he
    have hfreq : ∃ᶠ n in atTop, height (v n) ≤ t :=
      show ¬ ∀ᶠ n in atTop, ¬ height (v n) ≤ t from by simpa only [not_le] using he
    obtain ⟨e, h₁, h₂⟩ := exists_seq_forall_of_frequently hfreq
    let A : Gen := {
      carrier := range (v ∘ e)
      level := t
      down := false
      infinite := range_infinite (hv.comp h₁)
      countable := countable_range _
      limit := fun _ hm ↦ finite_exceptions (P := fun x ↦ height x ∈ _)
        ((ht.comp h₁).eventually hm)
      side := by
        rintro _ ⟨j, rfl⟩
        exact h₂ j }
    exact not_subset_compact hk (F.ok.up A rfl) (by rintro _ ⟨j, rfl⟩; exact hvs (e j))
  obtain ⟨e, he, he'⟩ := exists_seq_forall_of_frequently habove.frequently
  exact ⟨v ∘ e, z, t, fun n ↦ hvs (e n),
    fun n h ↦ hn (φ (ψ (e n))) (h.of_comp (hφ.comp (hψ.tendsto_atTop.comp he))),
    (hz.comp hψ.tendsto_atTop).comp he, hv.comp he, ht.comp he, he'⟩

variable {u : ℕ → Point} {z : Point} {A : Gen}

/-- Eventually, each term in the hull agrees with the limit on every closed
partition induced from a partition of the generator. -/
theorem eventual_agreement (ha : A ∈ F.member) (hz : Tendsto u atTop (𝓝 z)) :
    ∀ᶠ n in atTop, u n ∈ hull A.carrier →
      ∀ B ⊆ A.carrier, z ∈ hull B → u n ∈ hull B := by
  classical
  by_contra hn
  rw [eventually_atTop] at hn
  push Not at hn
  let S := {C : Set Point // C ⊆ A.carrier ∧ z ∉ hull C}
  have step (n : ℕ) (C : S) : ∃ (i : ℕ) (B : Set Point), n ≤ i ∧ B ⊆ A.carrier ∧
      Disjoint B C.val ∧ z ∉ hull B ∧ u i ∈ hull B := by
    have he := hz.eventually ((closed_hull_subset ha C.property.1).isOpen_compl.mem_nhds
      C.property.2)
    obtain ⟨N, hN⟩ := eventually_atTop.mp he
    obtain ⟨i, hi, hu, D, hd, hz', hu'⟩ := hn (max n N)
    refine ⟨i, A.carrier \ (C.val ∪ D), (le_max_left _ _).trans hi,
      sdiff_subset, disjoint_left.mpr fun _ h h' ↦ h.2 (Or.inl h'), ?_, ?_⟩
    · exact disjoint_left.mp (disjoint_hull_of_disjoint (F.ok.self A ha) hd sdiff_subset
        (disjoint_left.mpr fun _ h h' ↦ h'.2 (Or.inr h))) hz'
    have hs : A.carrier ⊆ (A.carrier \ (C.val ∪ D)) ∪ (C.val ∪ D) :=
      fun _ h ↦ or_iff_not_imp_right.mpr fun hh ↦ ⟨h, hh⟩
    have hx := hull_mono hs hu
    rw [hull_union, hull_union] at hx
    exact hx.resolve_right (not_or.mpr ⟨hN i ((le_max_right _ _).trans hi), hu'⟩)
  choose i B hi hb hd hmiss hmem using step
  let state : ℕ → S := Nat.rec
    ⟨∅, empty_subset _, by rw [hull_of_finite finite_empty]; exact notMem_empty _⟩
    (fun n C ↦ ⟨C.val ∪ B n C, union_subset C.property.1 (hb n C), by
      rw [hull_union]
      exact not_or.mpr ⟨C.property.2, hmiss n C⟩⟩)
  have mono : Monotone (fun n ↦ (state n).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let P := fun n ↦ B n (state n)
  have hdis {m n : ℕ} (hmn : m < n) : Disjoint (P n) (P m) :=
    (hd n (state n)).mono_right
      ((show P m ⊆ (state (m + 1)).val from subset_union_right).trans (mono hmn))
  let L := ⋃ n, P (2 * n)
  let R := ⋃ n, P (2 * n + 1)
  have hl : L ⊆ A.carrier := iUnion_subset fun _ ↦ hb _ _
  have hr : R ⊆ A.carrier := iUnion_subset fun _ ↦ hb _ _
  have hsep : Disjoint L R := by
    refine disjoint_iUnion_left.mpr fun n ↦ disjoint_iUnion_right.mpr fun m ↦ ?_
    rcases lt_or_gt_of_ne (show 2 * n ≠ 2 * m + 1 by omega) with h | h
    · exact (hdis h).symm
    · exact hdis h
  apply disjoint_left.mp (disjoint_hull_of_disjoint (F.ok.self A ha) hl hr hsep)
  · refine (closed_hull_subset ha hl).mem_of_frequently_of_tendsto
      (frequently_atTop.mpr fun n ↦ ?_) hz
    exact ⟨_, (show n ≤ 2 * n by omega).trans (hi _ (state (2 * n))),
      hull_mono (subset_iUnion _ n) (hmem _ _)⟩
  · refine (closed_hull_subset ha hr).mem_of_frequently_of_tendsto
      (frequently_atTop.mpr fun n ↦ ?_) hz
    exact ⟨_, (show n ≤ 2 * n + 1 by omega).trans (hi _ (state (2 * n + 1))),
      hull_mono (subset_iUnion _ n) (hmem _ _)⟩

end TopologyByExample.LiftHull
