/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic

/-!
# Closed sets which separate a cube

A closed subset of the `m`-dimensional cube which separates it, or which contains a box, is not of
dimension at most `m - 2`, or `m - 1`, respectively. Both facts follow from the theorem that
partitions between the pairs of opposite faces have a common point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CubeSeparators

open ClosedUnions GeneralPosition

variable {m : ℕ}

/-- Closed partitions between the opposite faces of a cube have a common point. -/
theorem exists_common_point {P Q : Fin m → Set (Fin m → unitInterval)}
    (hP : ∀ i, IsClosed (P i)) (hQ : ∀ i, IsClosed (Q i)) (hPQ : ∀ i, P i ∪ Q i = univ)
    (hP1 : ∀ i, ∀ x ∈ P i, x i ≠ 1) (hQ0 : ∀ i, ∀ x ∈ Q i, x i ≠ 0) :
    ∃ x, ∀ i, x ∈ P i ∩ Q i := by
  let g : Fin m → (Fin m → unitInterval) → ℝ :=
    fun i x ↦ Metric.infDist x (Q i) - Metric.infDist x (P i)
  have hg : ∀ i, Continuous (g i) := fun i ↦
    (Metric.continuous_infDist_pt (Q i)).sub (Metric.continuous_infDist_pt (P i))
  let f : (Fin m → unitInterval) → (Fin m → unitInterval) :=
    fun x i ↦ projIcc (0 : ℝ) 1 zero_le_one ((x i : ℝ) + g i x)
  have hf : Continuous f := continuous_pi fun i ↦ continuous_projIcc.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).add (hg i))
  obtain ⟨x, hx⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval m).out f hf
  have hfx : ∀ i, max 0 (min 1 ((x i : ℝ) + g i x)) = (x i : ℝ) := fun i ↦ by
    have := congrArg (fun z : Fin m → unitInterval ↦ (z i : ℝ)) hx
    simpa only [f, coe_projIcc] using this
  have hneP : ∀ i, (P i).Nonempty := fun i ↦ ⟨fun _ ↦ 0, by
    by_contra h
    have h1 : (fun _ ↦ 0 : Fin m → unitInterval) ∈ P i ∪ Q i := hPQ i ▸ mem_univ _
    exact hQ0 i _ (h1.resolve_left h) rfl⟩
  have hneQ : ∀ i, (Q i).Nonempty := fun i ↦ ⟨fun _ ↦ 1, by
    by_contra h
    have h1 : (fun _ ↦ 1 : Fin m → unitInterval) ∈ P i ∪ Q i := hPQ i ▸ mem_univ _
    exact hP1 i _ (h1.resolve_right h) rfl⟩
  refine ⟨x, fun i ↦ ?_⟩
  have h0 := (x i).property.1
  have h1 := (x i).property.2
  have hc : x ∈ P i ∪ Q i := hPQ i ▸ mem_univ _
  by_cases hxQ : x ∈ Q i
  · refine ⟨?_, hxQ⟩
    by_contra hxP
    have h2 : 0 < Metric.infDist x (P i) := ((hP i).notMem_iff_infDist_pos (hneP i)).1 hxP
    have h3 : Metric.infDist x (Q i) = 0 := Metric.infDist_zero_of_mem hxQ
    have h4 : g i x < 0 := by simp only [g, h3]; linarith
    have h5 : 0 < (x i : ℝ) := lt_of_le_of_ne h0 fun h ↦ hQ0 i x hxQ (Subtype.ext h.symm)
    have h6 := hfx i
    rw [min_eq_right (by linarith)] at h6
    rcases max_choice 0 ((x i : ℝ) + g i x) with h | h <;> rw [h] at h6 <;> linarith
  · have hxP := hc.resolve_right hxQ
    have h2 : 0 < Metric.infDist x (Q i) := ((hQ i).notMem_iff_infDist_pos (hneQ i)).1 hxQ
    have h3 : Metric.infDist x (P i) = 0 := Metric.infDist_zero_of_mem hxP
    have h4 : 0 < g i x := by simp only [g, h3]; linarith
    have h5 : (x i : ℝ) < 1 := lt_of_le_of_ne h1 fun h ↦ hP1 i x hxP (Subtype.ext h)
    have h6 := hfx i
    rw [max_eq_right (le_min zero_le_one (by linarith))] at h6
    rcases min_choice 1 ((x i : ℝ) + g i x) with h | h <;> rw [h] at h6 <;> linarith

/-- A closed set of dimension less than `k` can be removed from the intersection of `k`
partitions. -/
theorem exists_partitions (l r : Fin m → unitInterval) (s : Finset (Fin m))
    (hlr : ∀ i ∈ s, l i < r i) : ∀ {Z : Set (Fin m → unitInterval)}, IsClosed Z → Cut s.card Z →
    ∃ P Q : Fin m → Set (Fin m → unitInterval), (∀ i ∈ s, IsClosed (P i) ∧ IsClosed (Q i) ∧
      P i ∪ Q i = univ ∧ (∀ x ∈ P i, x i < r i) ∧ ∀ x ∈ Q i, l i < x i) ∧
      ∀ x ∈ Z, ∃ i ∈ s, x ∉ P i ∩ Q i := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    intro Z _ h
    have h' : Z = ∅ := by simpa [Cut] using h
    exact ⟨fun _ ↦ ∅, fun _ ↦ ∅, by simp, by simp [h']⟩
  | insert i s hi ih =>
    intro Z hZ h
    rw [Finset.card_insert_of_notMem hi] at h
    have hd : Disjoint {x : Fin m → unitInterval | x i ≤ l i} {x | r i ≤ x i} :=
      disjoint_left.2 fun x hx hx' ↦
        (hlr i (Finset.mem_insert_self _ _)).not_ge (le_trans hx' hx)
    obtain ⟨P, Q, hP, hQ, hPQ, hPC, hQA, hk⟩ := exists_partition (ι := Unit) (Z := fun _ ↦ Z)
      (fun _ ↦ hZ) (n := fun _ ↦ s.card) (fun _ ↦ h)
      (isClosed_le (continuous_apply i) continuous_const)
      (isClosed_le continuous_const (continuous_apply i)) hd
    obtain ⟨P', Q', h1, h2⟩ := ih (fun j hj ↦ hlr j (Finset.mem_insert_of_mem hj))
      (hZ.inter (hP.inter hQ)) (hk ())
    refine ⟨Function.update P' i P, Function.update Q' i Q, fun j hj ↦ ?_, fun x hx ↦ ?_⟩
    · by_cases hji : j = i
      · subst hji
        simp only [Function.update_self]
        exact ⟨hP, hQ, hPQ, fun x hx ↦ not_le.1 fun h ↦ disjoint_left.1 hPC hx h,
          fun x hx ↦ not_le.1 fun h ↦ disjoint_left.1 hQA hx h⟩
      · simp only [Function.update_of_ne hji]
        exact h1 j ((Finset.mem_insert.1 hj).resolve_left hji)
    · by_cases hxi : x ∈ P ∩ Q
      · obtain ⟨j, hj, hxj⟩ := h2 x ⟨hx, hxi⟩
        have hji : j ≠ i := fun h ↦ hi (h ▸ hj)
        exact ⟨j, Finset.mem_insert_of_mem hj, by simpa only [Function.update_of_ne hji] using hxj⟩
      · exact ⟨i, Finset.mem_insert_self _ _, by simpa only [Function.update_self] using hxi⟩

/-- A closed set which contains a box has full dimension. -/
theorem not_cut_of_box {l r : Fin m → unitInterval} (hlr : ∀ i, l i < r i)
    {Z : Set (Fin m → unitInterval)} (hZ : IsClosed Z)
    (h : ∀ x, (∀ i, l i < x i ∧ x i < r i) → x ∈ Z) :
    ¬ Cut m Z := by
  intro hc
  obtain ⟨P, Q, h1, h2⟩ := exists_partitions l r Finset.univ (fun i _ ↦ hlr i) hZ
    (by simpa using hc)
  obtain ⟨x, hx⟩ := exists_common_point (P := P) (Q := Q) (fun i ↦ (h1 i (Finset.mem_univ _)).1)
    (fun i ↦ (h1 i (Finset.mem_univ _)).2.1) (fun i ↦ (h1 i (Finset.mem_univ _)).2.2.1)
    (fun i x hx h ↦ (h ▸ (h1 i (Finset.mem_univ _)).2.2.2.1 x hx).not_ge unitInterval.le_one')
    fun i x hx h ↦ (h ▸ (h1 i (Finset.mem_univ _)).2.2.2.2 x hx).not_ge unitInterval.nonneg'
  obtain ⟨i, -, hi⟩ := h2 x (h x fun i ↦ ⟨(h1 i (Finset.mem_univ _)).2.2.2.2 x (hx i).2,
    (h1 i (Finset.mem_univ _)).2.2.2.1 x (hx i).1⟩)
  exact hi (hx i)

/-- A nonempty open set contains a box. -/
theorem exists_box {O : Set (Fin m → unitInterval)} (hO : IsOpen O) {p : Fin m → unitInterval}
    (hp : p ∈ O) : ∃ l r : Fin m → unitInterval, (∀ i, l i < r i) ∧ (∀ i, l i ≤ p i ∧ p i ≤ r i) ∧
      ∀ x, (∀ i, l i ≤ x i ∧ x i ≤ r i) → x ∈ O := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO p hp
  have h01 := fun i ↦ (p i).property
  refine ⟨fun i ↦ projIcc 0 1 zero_le_one ((p i : ℝ) - ε / 2),
    fun i ↦ projIcc 0 1 zero_le_one ((p i : ℝ) + ε / 2), fun i ↦ ?_, fun i ↦ ⟨?_, ?_⟩,
    fun x hx ↦ hball ?_⟩
  · rw [← Subtype.coe_lt_coe, coe_projIcc, coe_projIcc]
    have h2 := (h01 i).1
    have h3 := (h01 i).2
    rw [max_lt_iff, lt_max_iff, lt_max_iff, lt_min_iff, lt_min_iff]
    exact ⟨Or.inr ⟨by norm_num, by linarith⟩, Or.inr
      ⟨(min_le_right _ _).trans_lt (by linarith), (min_le_right _ _).trans_lt (by linarith)⟩⟩
  · rw [← Subtype.coe_le_coe, coe_projIcc]
    exact max_le (h01 i).1 ((min_le_right _ _).trans (by linarith))
  · rw [← Subtype.coe_le_coe, coe_projIcc]
    exact le_max_of_le_right (le_min (h01 i).2 (by linarith))
  · rw [Metric.mem_ball, dist_pi_lt_iff hε]
    intro i
    obtain ⟨h1, h2⟩ := hx i
    rw [← Subtype.coe_le_coe, coe_projIcc] at h1 h2
    have h3 : (p i : ℝ) - ε / 2 ≤ x i := by
      refine le_trans ?_ h1
      exact le_max_of_le_right (le_min (by linarith [(h01 i).2]) le_rfl)
    have h4 : (x i : ℝ) ≤ p i + ε / 2 := h2.trans
      (max_le (by linarith [(h01 i).1]) (min_le_right _ _))
    rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith

/-- The common part of two closed sets which cover the cube is not small, if there is a line
parallel to an axis which leaves both of them. -/
theorem not_cut_inter {E₁ E₂ : Set (Fin (m + 1) → unitInterval)} (h₁ : IsClosed E₁)
    (h₂ : IsClosed E₂) (h : E₁ ∪ E₂ = univ) {p : Fin (m + 1) → unitInterval} {a : Fin (m + 1)}
    {t : unitInterval} (hp : p ∉ E₂) (hq : Function.update p a t ∉ E₁) : ¬ Cut m (E₁ ∩ E₂) := by
  classical
  wlog hpt : p a < t generalizing E₁ E₂ p t with H
  · rcases (not_lt.1 hpt).lt_or_eq with h' | h'
    · rw [inter_comm]
      refine H h₂ h₁ (union_comm _ _ ▸ h) (p := Function.update p a t) (t := p a) hq ?_ ?_
      · rwa [Function.update_idem, Function.update_eq_self]
      · rwa [Function.update_self]
    · rw [h', Function.update_eq_self] at hq
      have : p ∈ E₁ ∪ E₂ := h ▸ mem_univ _
      exact (this.elim hq hp).elim
  intro hc
  obtain ⟨l, r, hlr, hlpr, hbox⟩ := exists_box (O := E₂ᶜ ∩ (fun x ↦ Function.update x a t) ⁻¹' E₁ᶜ)
    (h₂.isOpen_compl.inter (h₁.isOpen_compl.preimage (by fun_prop))) (p := p) ⟨hp, hq⟩
  let l' := Function.update l a (p a)
  let r' := Function.update r a t
  have hlr' : ∀ i, l' i < r' i := fun i ↦ by
    by_cases hi : i = a
    · subst hi
      simpa [l', r'] using hpt
    · simpa [l', r', hi] using hlr i
  have hne : ∀ i ∈ Finset.univ.erase a, i ≠ a := fun i hi ↦ Finset.ne_of_mem_erase hi
  obtain ⟨P, Q, hPQ, hZ⟩ := exists_partitions l' r' (Finset.univ.erase a) (fun i _ ↦ hlr' i)
    (h₁.inter h₂) (by simpa using hc)
  let ρ : (Fin (m + 1) → unitInterval) → Fin (m + 1) → unitInterval :=
    fun x i ↦ max (l' i) (min (x i) (r' i))
  have hρ : Continuous ρ := by fun_prop
  have hρ1 : ∀ x i, l' i ≤ ρ x i ∧ ρ x i ≤ r' i := fun x i ↦
    ⟨le_max_left _ _, max_le (hlr' i).le (min_le_right _ _)⟩
  have hl : ∀ x, ρ x a = p a → ρ x ∉ E₂ := fun x hx ↦ (hbox (ρ x) fun i ↦ by
    by_cases hi : i = a
    · subst hi
      rw [hx]
      exact hlpr i
    · simpa [l', r', hi] using hρ1 x i).1
  have hr : ∀ x, ρ x a = t → ρ x ∉ E₁ := fun x hx ↦ by
    have := (hbox (Function.update (ρ x) a (p a)) fun i ↦ by
      by_cases hi : i = a
      · subst hi
        rw [Function.update_self]
        exact hlpr i
      · simpa [l', r', hi] using hρ1 x i).2
    rwa [mem_preimage, Function.update_idem, ← hx, Function.update_eq_self] at this
  have hρ0 : ∀ x, x a ≤ p a → ρ x a = p a := fun x hx ↦ by
    simp only [ρ, l', r', Function.update_self]
    exact max_eq_left ((min_le_left _ _).trans hx)
  have hρt : ∀ x, t ≤ x a → ρ x a = t := fun x hx ↦ by
    simp only [ρ, l', r', Function.update_self]
    rw [min_eq_right hx, max_eq_right hpt.le]
  obtain ⟨x, hx⟩ : ∃ x, ∀ i, x ∈ Function.update P a (ρ ⁻¹' E₁) i ∩
      Function.update Q a (ρ ⁻¹' E₂) i := by
    refine exists_common_point (fun i ↦ ?_) (fun i ↦ ?_) (fun i ↦ ?_) (fun i ↦ ?_) fun i ↦ ?_
    all_goals have hP' := fun hi ↦ hPQ i (Finset.mem_erase.2 ⟨hi, Finset.mem_univ _⟩)
    · by_cases hi : i = a
      · subst hi
        simp only [Function.update_self]
        exact h₁.preimage hρ
      · simp only [Function.update_of_ne hi]
        exact (hP' hi).1
    · by_cases hi : i = a
      · subst hi
        simp only [Function.update_self]
        exact h₂.preimage hρ
      · simp only [Function.update_of_ne hi]
        exact (hP' hi).2.1
    · by_cases hi : i = a
      · subst hi
        simp only [Function.update_self]
        exact preimage_union.symm.trans (by rw [h, preimage_univ])
      · simp only [Function.update_of_ne hi]
        exact (hP' hi).2.2.1
    · by_cases hi : i = a
      · subst hi
        simp only [Function.update_self]
        exact fun x hx h ↦ hr x (hρt x (h ▸ unitInterval.le_one')) hx
      · simp only [Function.update_of_ne hi]
        exact fun x hx h ↦ (h ▸ (hP' hi).2.2.2.1 x hx).not_ge unitInterval.le_one'
    · by_cases hi : i = a
      · subst hi
        simp only [Function.update_self]
        exact fun x hx h ↦ hl x (hρ0 x (h ▸ unitInterval.nonneg')) hx
      · simp only [Function.update_of_ne hi]
        exact fun x hx h ↦ (h ▸ (hP' hi).2.2.2.2 x hx).not_ge unitInterval.nonneg'
  have hxa := hx a
  simp only [Function.update_self] at hxa
  have hxi : ∀ i ∈ Finset.univ.erase a, x ∈ P i ∩ Q i := fun i hi ↦ by
    simpa only [Function.update_of_ne (hne i hi)] using hx i
  have hρx : ρ x = x := by
    funext i
    by_cases hi : i = a
    · subst hi
      have h3 : p i < x i := not_le.1 fun h ↦ hl x (hρ0 x h) hxa.2
      have h4 : x i < t := not_le.1 fun h ↦ hr x (hρt x h) hxa.1
      simp only [ρ, l', r', Function.update_self]
      rw [min_eq_left h4.le, max_eq_right h3.le]
    · have hi' : i ∈ Finset.univ.erase a := Finset.mem_erase.2 ⟨hi, Finset.mem_univ _⟩
      obtain ⟨-, -, -, h3, h4⟩ := hPQ i hi'
      simp only [ρ]
      rw [min_eq_left (h3 x (hxi i hi').1).le, max_eq_right (h4 x (hxi i hi').2).le]
  obtain ⟨i, hi, hni⟩ := hZ x ⟨hρx ▸ hxa.1, hρx ▸ hxa.2⟩
  exact hni (hxi i hi)

/-- If the closures of two disjoint nonempty open sets cover the cube, then their common part has
codimension at most one. -/
theorem not_cut_closure_inter {G₁ G₂ : Set (Fin (m + 1) → unitInterval)} (h₁ : IsOpen G₁)
    (h₂ : IsOpen G₂) (hd : Disjoint G₁ G₂) (hn₁ : G₁.Nonempty) (hn₂ : G₂.Nonempty)
    (h : closure G₁ ∪ closure G₂ = univ) : ¬ Cut m (closure G₁ ∩ closure G₂) := by
  classical
  obtain ⟨p, hp, a, t, hq⟩ : ∃ p ∈ G₁, ∃ a t, Function.update p a t ∉ closure G₁ := by
    by_contra! hcon
    have hup : ∀ p ∈ closure G₁, ∀ a t, Function.update p a t ∈ closure G₁ := fun p hp a t ↦
      closure_minimal (s := G₁) (t := (fun x ↦ Function.update x a t) ⁻¹' closure G₁)
        (fun x hx ↦ hcon x hx a t) (isClosed_closure.preimage (by fun_prop)) hp
    obtain ⟨x, hx⟩ := hn₁
    obtain ⟨y, hy⟩ := hn₂
    have hs : ∀ s : Finset (Fin (m + 1)), s.piecewise y x ∈ closure G₁ := fun s ↦ by
      induction s using Finset.induction_on with
      | empty => simpa using subset_closure hx
      | insert i s _ ih =>
        rw [Finset.piecewise_insert]
        exact hup _ ih _ _
    have hy' := hs Finset.univ
    rw [Finset.piecewise_univ] at hy'
    exact disjoint_left.1 (hd.closure_left h₂) hy' hy
  exact not_cut_inter isClosed_closure isClosed_closure h
    (fun h ↦ disjoint_left.1 (hd.closure_right h₁) hp h) hq

end TopologyByExample.OpenProblems.Resolved.CubeSeparators
