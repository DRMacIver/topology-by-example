/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedFreshResidual
public import TopologyByExample.Theorems.MillerCHRecursion
public import Mathlib.Topology.Sequences

/-!
# Dense independent seeds and compact coloring witnesses

A countable dense set can be selected in distinct composants, avoiding any
countable collection of occupied composants. Two nonempty colors of a dense
subset of a connected metric subspace have a common limit point, witnessed
by a compact countable set consisting of two convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5Carrier

variable {X : Type*} [TopologicalSpace X]

/-- A set meets each composant in at most one point. -/
def ComposantIndependent (D : Set X) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, y ∈ composant x → x = y

/-- Independence is inherited by subsets. -/
theorem ComposantIndependent.mono {D E : Set X} (hD : ComposantIndependent D)
    (hED : E ⊆ D) : ComposantIndependent E :=
  fun x hx y hy ↦ hD x (hED hx) y (hED hy)

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]
  [PreconnectedSpace X] [Nonempty X]

/-- There is a countable dense transversal avoiding any countable set of composants. -/
theorem exists_countable_dense_independent (hX : IndecomposableSpace X)
    {E : Set X} (hE : E.Countable) :
    ∃ D : Set X, D.Countable ∧ Dense D ∧ ComposantIndependent D ∧
      ∀ x ∈ D, ∀ y ∈ E, x ∉ composant y := by
  classical
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨U, hU, _, _⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (mem_univ x) isOpen_univ
  have : Nonempty (countableBasis X) := ⟨⟨U, hU⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat (countableBasis X)
  have step (n : ℕ) (old : ∀ m, m < n → X) :
      ∃ p ∈ (b n).val, (∀ y ∈ E, p ∉ composant y) ∧
        ∀ m (hm : m < n), p ∉ composant (old m hm) := by
    obtain ⟨p, hp, hf⟩ := hX.exists_new_composant
      (hE.union (countable_range (fun m : Iio n ↦ old m.val m.property)))
      (isOpen_of_mem_countableBasis (b n).property)
      (nonempty_of_mem_countableBasis (b n).property)
    exact ⟨p, hp, fun y hy ↦ hf y (Or.inl hy),
      fun m hm ↦ hf _ (Or.inr ⟨⟨m, hm⟩, rfl⟩)⟩
  let f : ℕ → X := Nat.lt_wfRel.wf.fix fun n old ↦ (step n old).choose
  have hf (n : ℕ) : f n ∈ (b n).val ∧ (∀ y ∈ E, f n ∉ composant y) ∧
      ∀ m < n, f n ∉ composant (f m) := by
    have he : f n = (step n (fun m _ ↦ f m)).choose := WellFounded.fix_eq _ _ n
    rw [he]
    exact (step n (fun m _ ↦ f m)).choose_spec
  refine ⟨range f, countable_range f, ?_, ?_, ?_⟩
  · apply (isBasis_countableBasis X).dense_iff.mpr
    intro V hV _
    obtain ⟨n, hn⟩ := hb ⟨V, hV⟩
    exact ⟨f n, by simpa only [hn] using (hf n).1, mem_range_self n⟩
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hmn
    rcases lt_trichotomy m n with hlt | rfl | hlt
    · exact False.elim ((hf n).2.2 m hlt hmn)
    · rfl
    · exact False.elim ((hf m).2.2 n hlt (mem_composant_symm hmn))
  · rintro _ ⟨n, rfl⟩
    exact (hf n).2.1

end Conj5Carrier

namespace Conj5Carrier

variable {X : Type*} [TopologicalSpace X] [FrechetUrysohnSpace X]

/-- Two nonempty colors dense together in a connected subspace have a compact countable witness. -/
theorem exists_compact_color_witness {H D₀ D₁ : Set X} (hH : IsPreconnected H)
    (h₀ : D₀ ⊆ H) (h₁ : D₁ ⊆ H) (h₀n : D₀.Nonempty) (h₁n : D₁.Nonempty)
    (hd : H ⊆ closure (D₀ ∪ D₁)) :
    ∃ (r : X) (a b : ℕ → X), r ∈ H ∧ (∀ n, a n ∈ D₀) ∧
      (∀ n, b n ∈ D₁) ∧ Tendsto a atTop (𝓝 r) ∧ Tendsto b atTop (𝓝 r) ∧
      IsCompact (insert r (range a ∪ range b)) ∧
      (insert r (range a ∪ range b)).Countable ∧
      insert r (range a ∪ range b) ⊆ H := by
  obtain ⟨x, hx⟩ := h₀n
  obtain ⟨y, hy⟩ := h₁n
  rw [closure_union] at hd
  obtain ⟨r, hrH, hr₀, hr₁⟩ := isPreconnected_closed_iff.mp hH
    (closure D₀) (closure D₁) isClosed_closure isClosed_closure hd
    ⟨x, h₀ hx, subset_closure hx⟩ ⟨y, h₁ hy, subset_closure hy⟩
  obtain ⟨a, ha, har⟩ := mem_closure_iff_seq_limit.mp hr₀
  obtain ⟨b, hb, hbr⟩ := mem_closure_iff_seq_limit.mp hr₁
  refine ⟨r, a, b, hrH, ha, hb, har, hbr, ?_,
    ((countable_range a).union (countable_range b)).insert r, ?_⟩
  · simpa only [insert_union, union_insert, insert_idem] using
      har.isCompact_insert_range.union hbr.isCompact_insert_range
  · rintro z (rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact hrH
    · exact h₀ (ha n)
    · exact h₁ (hb n)

end Conj5Carrier

namespace Conj5Carrier

open MillerPlane MillerCH

/-- Any two-colouring of a dense set has at least one colour locally dense in a strip rectangle. -/
theorem exists_locallyDense_of_dense_partition {D : Set carrier} (hD : Dense D)
    (D₁ : Set carrier) (hD₁ : D₁ ⊆ D) :
    IsLocallyDenseInStrip D₁ ∨ IsLocallyDenseInStrip (D \ D₁) := by
  have hunion : closure D₁ ∪ closure (D \ D₁) = Set.univ := by
    rw [← closure_union, union_sdiff_cancel hD₁, hD.closure_eq]
  let W : Set carrier := {p : carrier | p.val.2 ∈ Ioo (-1 : ℝ) 1}
  have hWopen : IsOpen W :=
    isOpen_Ioo.preimage (continuous_snd.comp continuous_subtypeVal)
  by_cases hW : W ⊆ closure D₁
  · left
    refine ⟨⟨0, zero_mem_cantorSet⟩, -1, 1, -1, 1, by norm_num, by norm_num, by norm_num,
      by norm_num, by norm_num, fun p hp ↦ hW hp.2⟩
  · right
    obtain ⟨q, hqW, hqnot⟩ := not_subset.mp hW
    have hVopen : IsOpen (W \ closure D₁) := hWopen.sdiff isClosed_closure
    obtain ⟨O, hOopen, hOeq⟩ := isOpen_induced_iff.mp hVopen
    have hqO : q.val ∈ O := by
      have : q ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ ⟨hqW, hqnot⟩
      exact this
    obtain ⟨ε₀, hε₀, hε₀O⟩ := Metric.isOpen_iff.mp hOopen q.val hqO
    set ε : ℝ := min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) / 2
    have hq1 : -1 < q.val.2 := hqW.1
    have hq2 : q.val.2 < 1 := hqW.2
    have hε_pos : 0 < ε := by
      have : 0 < min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) :=
        lt_min hε₀ (lt_min (by linarith) (by linarith))
      dsimp [ε]
      linarith
    have hε_lt : ε < ε₀ := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ ε₀ := min_le_left _ _
      dsimp [ε]
      linarith
    have hε_lo : -1 ≤ q.val.2 - ε := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ q.val.2 - (-1) :=
        (min_le_right _ _).trans (min_le_left _ _)
      dsimp [ε]
      linarith
    have hε_hi : q.val.2 + ε ≤ 1 := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ 1 - q.val.2 :=
        (min_le_right _ _).trans (min_le_right _ _)
      dsimp [ε]
      linarith
    let x : cantorSet := ⟨q.val.1, fst_mem_cantorSet q.property ⟨hq1.le, hq2.le⟩⟩
    refine ⟨x, q.val.1 - ε, q.val.1 + ε, q.val.2 - ε, q.val.2 + ε,
      by dsimp [x]; linarith, by dsimp [x]; linarith, hε_lo, by linarith, hε_hi, ?_⟩
    intro p hp
    have hpball : p.val ∈ Metric.ball q.val ε₀ := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      constructor
      · rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hp.1.1, hp.1.2]
      · rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hp.2.1, hp.2.2]
    have hpV : p ∈ W \ closure D₁ := hOeq ▸ hε₀O hpball
    have hmem : p ∈ closure D₁ ∪ closure (D \ D₁) := hunion ▸ mem_univ p
    exact hmem.resolve_left hpV.2

end Conj5Carrier

end TopologyByExample
