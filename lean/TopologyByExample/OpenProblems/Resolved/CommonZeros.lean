/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.ContinuousMap.Compact
import TopologyByExample.OpenProblems.Resolved.Decomposition
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic

/-!
# Pairs of functions without common zeros

If every pair of continuous real functions on a compact metrizable space can be approximated by
pairs without common zeros, then the covering dimension of the space is at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CommonZeros

variable {X : Type}

/-- The covers which are given by functions without common zeros of pairs. -/
theorem ncard_le_two {k : ℕ} {g : Fin k → X → ℝ} {δ : ℝ}
    (h : ∀ i j x, i ≠ j → δ ≤ |g i x| + |g j x|) (x : X) :
    {i : Fin k | g i x < δ / 2 ∧ ∀ j < i, -(δ / 2) < g j x}.ncard ≤ 1 + 1 := by
  by_contra! hc
  obtain ⟨a, b, c, ha, hb, hc, hab, hac, hbc⟩ := (two_lt_ncard_iff (toFinite _)).1 hc
  have key : ∀ {i j l : Fin k}, i ∈ {i : Fin k | g i x < δ / 2 ∧ ∀ j < i, -(δ / 2) < g j x} →
      j ∈ {i : Fin k | g i x < δ / 2 ∧ ∀ j < i, -(δ / 2) < g j x} →
      l ∈ {i : Fin k | g i x < δ / 2 ∧ ∀ j < i, -(δ / 2) < g j x} → i ≠ j → i < l → j < l →
        False := by
    intro i j l hi hj hl hij hil hjl
    have h1 : |g i x| < δ / 2 := abs_lt.2 ⟨hl.2 i hil, hi.1⟩
    have h2 : |g j x| < δ / 2 := abs_lt.2 ⟨hl.2 j hjl, hj.1⟩
    linarith [h i j x hij]
  rcases lt_trichotomy a b with h1 | h1 | h1
  · rcases lt_trichotomy b c with h2 | h2 | h2
    · exact key ha hb hc hab (h1.trans h2) h2
    · exact hbc h2
    · exact key ha hc hb hac h1 h2
  · exact hab h1
  · rcases lt_trichotomy a c with h2 | h2 | h2
    · exact key ha hb hc hab h2 (h1.trans h2)
    · exact hac h2
    · exact key hb hc ha hbc h1 h2

variable [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]

theorem coveringDimLe_one (h : ∀ (f₁ f₂ : C(X, ℝ)) (ε : ℝ), 0 < ε → ∃ g₁ g₂ : C(X, ℝ),
      (∀ x, |g₁ x - f₁ x| ≤ ε) ∧ (∀ x, |g₂ x - f₂ x| ≤ ε) ∧ ∀ x, ¬(g₁ x = 0 ∧ g₂ x = 0)) :
    OpenProblems.CoveringDimLe 1 X := by
  classical
  let := metrizableSpaceMetric X
  intro k U hU hUc
  obtain ⟨F, hFu, hF, hFU⟩ := exists_iUnion_eq_closed_subset hU (fun _ ↦ toFinite _) hUc
  choose u hu0 hu1 _ using fun i ↦ exists_continuous_zero_one_of_isClosed (hF i)
    (hU i).isClosed_compl (disjoint_left.2 fun x hx hx' ↦ hx' (hFU i hx))
  let f : ℕ → C(X, ℝ) := fun i ↦ if h : i < k then u ⟨i, h⟩ + u ⟨i, h⟩ - 1 else 0
  have hf (i : Fin k) (x : X) : f i x = 2 * u i x - 1 := by
    simp [f, i.isLt, two_mul]
  let P := {p : ℕ × ℕ // p.1 ≠ p.2}
  let O (p : P) : Set (ℕ → C(X, ℝ)) := {g | ∀ x, ∃ i : Fin 2, g (![p.val.1, p.val.2] i) x ≠ 0}
  have hO (p : P) : IsOpen (O p) := Decomposition.isOpen_avoid (n := 1) ![p.val.1, p.val.2] 0
  have hOd (p : P) : Dense (O p) := fun f ↦ by
    refine Decomposition.mem_closure_of_approx fun m ↦ ?_
    obtain ⟨g₁, g₂, h1, h2, h3⟩ := h (f p.val.1) (f p.val.2) (1 / ((m : ℝ) + 1))
      Nat.one_div_pos_of_nat
    refine ⟨Function.update (Function.update f p.val.1 g₁) p.val.2 g₂, fun x ↦ ?_,
      fun j _ x ↦ ?_⟩
    · by_contra! hc
      have h4 := hc 0
      have h5 := hc 1
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Function.update_self,
        Function.update_of_ne p.property] at h4 h5
      exact h3 x ⟨h4, h5⟩
    · by_cases hj : j = p.val.2
      · subst hj
        rw [Function.update_self]
        exact h2 x
      · rw [Function.update_of_ne hj]
        by_cases hj' : j = p.val.1
        · subst hj'
          rw [Function.update_self]
          exact h1 x
        · rw [Function.update_of_ne hj', sub_self, abs_zero]
          exact Nat.one_div_pos_of_nat.le
  have hN : {g : ℕ → C(X, ℝ) | ∀ i : Fin k, dist (g i) (f i) < 1 / 2} ∈ 𝓝 f := by
    refine IsOpen.mem_nhds ?_ fun i ↦ by rw [dist_self]; norm_num
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦ isOpen_lt (by fun_prop) continuous_const
  obtain ⟨g, hg, hgO⟩ := mem_closure_iff_nhds.1 (dense_iInter_of_isOpen hO hOd f) _ hN
  have hgf (i : Fin k) (x : X) : |g i x - f i x| < 1 / 2 :=
    (ContinuousMap.dist_apply_le_dist x).trans_lt (hg i)
  let K : Set (Fin k × Fin k × X) := {p | p.1 ≠ p.2.1}
  have hK : IsCompact K := by
    have h1 : IsClosed {p : Fin k × Fin k | p.1 ≠ p.2} := isClosed_discrete _
    exact (h1.preimage (continuous_fst.prodMk continuous_snd.fst)).isCompact
  have hc : Continuous fun p : Fin k × Fin k × X ↦ |g p.1 p.2.2| + |g p.2.1 p.2.2| := by
    refine continuous_prod_of_discrete_left.2 fun i ↦ continuous_prod_of_discrete_left.2 fun j ↦ ?_
    change Continuous fun x ↦ |g i x| + |g j x|
    fun_prop
  obtain ⟨δ, hδ, hδK⟩ := hK.exists_forall_le' hc.continuousOn (a := 0) fun ⟨i, j, x⟩ hij ↦ by
    have h1 := mem_iInter.1 hgO ⟨(i, j), fun h ↦ hij (Fin.ext h)⟩ x
    obtain ⟨l, hl⟩ := h1
    fin_cases l
    · exact add_pos_of_pos_of_nonneg (abs_pos.2 hl) (abs_nonneg _)
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.2 hl)
  have hδ' : 0 < min δ 1 := lt_min hδ one_pos
  have hm : min δ 1 ≤ 1 := min_le_right _ _
  refine ⟨k, fun i ↦ {x | g i x < min δ 1 / 2 ∧ ∀ j < i, -(min δ 1 / 2) < g j x}, fun i ↦
    ⟨?_, i, fun x hx ↦ ?_⟩, eq_univ_of_forall fun x ↦ ?_,
      ncard_le_two fun i j x hij ↦ (min_le_left _ _).trans (hδK (i, j, x) hij)⟩
  · have h1 : IsOpen (⋂ j ∈ Set.Iio i, {x | -(min δ 1 / 2) < g j x}) :=
      (toFinite _).isOpen_biInter fun j _ ↦ isOpen_lt continuous_const (g j).continuous
    convert (isOpen_lt (g i).continuous (continuous_const (y := min δ 1 / 2))).inter h1 using 1
    ext x
    simp
  · by_contra hxU
    have h1 := hf i x
    have h2 : u i x = 1 := hu1 i hxU
    have h3 := abs_lt.1 (hgf i x)
    have h4 : g i x < min δ 1 / 2 := hx.1
    linarith [h3.1]
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hFu.ge (mem_univ x))
    have hex : ∃ i : Fin k, g i x < 0 := by
      refine ⟨i, ?_⟩
      have h1 := hf i x
      have h2 : u i x = 0 := hu0 i hi
      linarith [(abs_lt.1 (hgf i x)).2]
    obtain ⟨m, hm1, hm2⟩ := WellFounded.has_min (wellFounded_lt (α := Fin k)) {i | g i x < 0} hex
    refine mem_iUnion.2 ⟨m, ?_, fun j hj ↦ ?_⟩
    · have : g m x < 0 := hm1
      linarith
    · have : 0 ≤ g j x := not_lt.1 fun h ↦ hm2 j h hj
      linarith

end TopologyByExample.OpenProblems.Resolved.CommonZeros
