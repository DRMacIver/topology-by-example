/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Order.SuccPred.Basic
public import Mathlib.Data.Rat.Cast.Order

/-!
# Continuous real functions on a compact well-ordered space

Let `K` be a complete, well-founded linear order with a successor function, carrying the order
topology (for instance `[0, ω₁]`). For a continuous `f : K → ℝ` we prove:

* `TopologyByExample.CpOrdinal.finite_jumps`: for each `η > 0` only finitely many `i` have
  `η < |f (succ i) - f i|`;
* `TopologyByExample.CpOrdinal.exists_step_approx`: `f` is uniformly approximated within any
  `δ > 0` by a step function `stepFn F q`, whose cuts `F` form a finite set of points where
  `f` jumps (`f (succ i) ≠ f i`) and whose values `q` are rational.

Both rest on a compactness argument: the pairs `(s, t)` with `η ≤ |f s - f t|` form a compact
subset of `K × K`, and each is separated by an initial segment `Iic j` (which is clopen), so
finitely many such segments separate all of them. A pair `s < t` with `f s ≠ f t` is separated
by a point `j` with `s ≤ j < t` at which `f` jumps: the first point after `s` where `f` changes
value is a successor `succ j`, because at a limit point continuity forbids a change.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CpOrdinal

open Set

variable {K : Type*} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K]

/-- Initial segments `Iic i` are open in a successor order with the order topology. -/
theorem isOpen_Iic' (i : K) : IsOpen (Iic i) := by
  by_cases h : IsMax i
  · have : Iic i = univ := eq_univ_of_forall fun x => h.eq_top ▸ le_top
    rw [this]; exact isOpen_univ
  · rw [← Order.Iio_succ_of_not_isMax h]; exact isOpen_Iio

/-- The set of pairs separated by the cut at `j` is open. -/
theorem isOpen_sep (j : K) : IsOpen {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)} := by
  have : {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)} =
      (Iic j ×ˢ (Iic j)ᶜ) ∪ ((Iic j)ᶜ ×ˢ Iic j) := by
    ext ⟨a, b⟩
    simp only [mem_union, mem_prod, mem_Iic, mem_compl_iff]
    by_cases ha : a ≤ j <;> by_cases hb : b ≤ j <;> simp [ha, hb]
  rw [this]
  exact ((isOpen_Iic' j).prod isClosed_Iic.isOpen_compl).union
    (isClosed_Iic.isOpen_compl.prod (isOpen_Iic' j))

/-- Compact separation: if every pair with `η ≤ |f s - f t|` is separated by a cut in `J`, then
finitely many cuts in `J` suffice. -/
theorem exists_finite_sep (f : K → ℝ) (hf : Continuous f) (η : ℝ) (J : Set K)
    (hJ : ∀ s t, η ≤ |f s - f t| → ∃ j ∈ J, (s ≤ j) ≠ (t ≤ j)) :
    ∃ F : Finset K, (↑F : Set K) ⊆ J ∧
      ∀ s t, η ≤ |f s - f t| → ∃ j ∈ F, (s ≤ j) ≠ (t ≤ j) := by
  have hC : IsClosed {p : K × K | η ≤ |f p.1 - f p.2|} :=
    isClosed_le continuous_const
      ((hf.comp continuous_fst).sub (hf.comp continuous_snd)).abs
  obtain ⟨b, hbJ, hbfin, hcov⟩ := hC.isCompact.elim_finite_subcover_image
    (b := J) (c := fun j => {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)})
    (fun j _ => isOpen_sep j) (fun p hp => by
      obtain ⟨j, hj, hs⟩ := hJ p.1 p.2 hp
      exact mem_biUnion hj hs)
  refine ⟨hbfin.toFinset, by simpa using hbJ, fun s t hst => ?_⟩
  obtain ⟨j, hj, hs⟩ := mem_iUnion₂.1 (hcov (show (s, t) ∈ _ from hst))
  exact ⟨j, by simpa using hj, hs⟩

/-- Only finitely many jumps of a continuous function exceed a given positive size. -/
theorem finite_jumps (f : K → ℝ) (hf : Continuous f) (η : ℝ) (hη : 0 < η) :
    {i : K | η < |f (Order.succ i) - f i|}.Finite := by
  obtain ⟨F, -, hF⟩ := exists_finite_sep f hf η univ (fun s t hst => by
    have hne : s ≠ t := by
      rintro rfl; simp at hst; linarith
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨s, mem_univ _, by simp [not_le.2 h]⟩
    · exact ⟨t, mem_univ _, by simp [not_le.2 h]⟩)
  refine F.finite_toSet.subset fun i hi => ?_
  have hi : η < |f (Order.succ i) - f i| := hi
  have hmax : ¬IsMax i := fun h => by rw [h.succ_eq] at hi; simp at hi; linarith
  obtain ⟨j, hjF, hsep⟩ := hF (Order.succ i) i hi.le
  by_cases h1 : Order.succ i ≤ j
  · have : i ≤ j := (Order.le_succ i).trans h1
    simp [h1, this] at hsep
  · have h2 : i ≤ j := by by_contra h2; simp [h1, h2] at hsep
    have : j ≤ i := Order.le_of_lt_succ (not_le.1 h1)
    exact (le_antisymm this h2) ▸ hjF

variable [WellFoundedLT K]

/-- First change: if `s < t` and `f s ≠ f t`, then `f` jumps at some `j` with `s ≤ j < t`. -/
theorem exists_jump_between (f : K → ℝ) (hf : Continuous f) {s t : K} (hst : s < t)
    (hne : f s ≠ f t) : ∃ j, s ≤ j ∧ j < t ∧ f (Order.succ j) ≠ f j := by
  set A : Set K := {x | s < x ∧ x ≤ t ∧ f x ≠ f s} with hA
  have hAne : A.Nonempty := ⟨t, hst, le_rfl, Ne.symm hne⟩
  set β := sInf A
  have hβ : β ∈ A := csInf_mem hAne
  have hmin : ∀ x ∈ A, β ≤ x := fun x hx => sInf_le hx
  obtain ⟨hsβ, hβt, hfβ⟩ := hβ
  -- below `β` (and above `s`) the function is constant
  have hconst : ∀ x, s < x → x < β → f x = f s := fun x h1 h2 => by
    by_contra h
    exact absurd (hmin x ⟨h1, h2.le.trans hβt, h⟩) (not_le.2 h2)
  by_cases hcov : ∃ j, j ⋖ β
  · obtain ⟨j, hj⟩ := hcov
    have hsucc : Order.succ j = β := hj.succ_eq
    have hsj : s ≤ j := Order.le_of_lt_succ (hsucc ▸ hsβ)
    have hfj : f j = f s := by
      rcases hsj.eq_or_lt with h | h
      · rw [h]
      · exact hconst j h hj.lt
    exact ⟨j, hsj, hj.lt.trans_le hβt, by rw [hsucc, hfj]; exact hfβ⟩
  · push Not at hcov
    have hbetween : ∀ b, b < β → ∃ y, b < y ∧ y < β := fun b hb => by
      by_contra h
      push Not at h
      exact hcov b ⟨hb, fun y h1 h2 => absurd (h y h1) (not_le.2 h2)⟩
    have hlub : IsLUB (Ioo s β) β := by
      refine ⟨fun x hx => hx.2.le, fun b hb => ?_⟩
      by_contra hbβ
      push Not at hbβ
      obtain ⟨y, hy1, hy2⟩ := hbetween (max b s) (max_lt hbβ hsβ)
      exact absurd (hb ⟨(le_max_right b s).trans_lt hy1, hy2⟩)
        (not_le.2 ((le_max_left b s).trans_lt hy1))
    obtain ⟨y, hy1, hy2⟩ := hbetween s hsβ
    have hcl : β ∈ closure (Ioo s β) := hlub.mem_closure ⟨y, hy1, hy2⟩
    have : f β ∈ closure ({f s} : Set ℝ) :=
      map_mem_closure hf hcl fun x hx => hconst x hx.1 hx.2
    rw [closure_singleton] at this
    exact absurd this hfβ

/-- step function: the `n`-th entry of `q`, `n` = number of cuts of `F` strictly below `x`. -/
noncomputable def stepFn (F : Finset K) (q : List ℚ) (x : K) : ℝ :=
  ((q.getD ((F.filter (· < x)).card) 0 : ℚ) : ℝ)

/-- Uniform approximation of a continuous function by a rational step function whose cuts are
jumps of the function. -/
theorem exists_step_approx (f : K → ℝ) (hf : Continuous f) (δ : ℝ) (hδ : 0 < δ) :
    ∃ (F : Finset K) (q : List ℚ), (∀ i ∈ F, f (Order.succ i) ≠ f i) ∧
      ∀ x, |f x - stepFn F q x| < δ := by
  obtain ⟨F, hFJ, hF⟩ := exists_finite_sep f hf (δ / 2) {j | f (Order.succ j) ≠ f j}
    (fun s t hst => by
      have hne : f s ≠ f t := by
        intro h; rw [h, sub_self, abs_zero] at hst; linarith
      rcases lt_trichotomy s t with h | rfl | h
      · obtain ⟨j, h1, h2, h3⟩ := exists_jump_between f hf h hne
        exact ⟨j, h3, by simp [h1, not_le.2 h2]⟩
      · exact absurd rfl hne
      · obtain ⟨j, h1, h2, h3⟩ := exists_jump_between f hf h (Ne.symm hne)
        exact ⟨j, h3, by simp [h1, not_le.2 h2]⟩)
  set cnt : K → ℕ := fun x => (F.filter (· < x)).card with hcnt
  -- points below the same number of cuts are not separated by any cut
  have hle : ∀ x y, x ≤ y → cnt x = cnt y → ∀ j ∈ F, x ≤ j → j < y → False := by
    intro x y hxy hc j hj hxj hjy
    have hsub : F.filter (· < x) ⊆ F.filter (· < y) := fun i hi => by
      simp only [Finset.mem_filter] at hi ⊢
      exact ⟨hi.1, hi.2.trans_le hxy⟩
    have heq := Finset.eq_of_subset_of_card_le hsub (le_of_eq hc.symm)
    have : j ∈ F.filter (· < y) := Finset.mem_filter.2 ⟨hj, hjy⟩
    rw [← heq, Finset.mem_filter] at this
    exact absurd this.2 (not_lt.2 hxj)
  have hkey : ∀ x y, cnt x = cnt y → |f x - f y| < δ / 2 := by
    intro x y hc
    by_contra h
    obtain ⟨j, hj, hsep⟩ := hF x y (not_lt.1 h)
    rcases le_total x y with hxy | hyx
    · by_cases hy : y ≤ j
      · simp [hy, hxy.trans hy] at hsep
      · have hx : x ≤ j := by by_contra hx; simp [hx, hy] at hsep
        exact hle x y hxy hc j hj hx (not_le.1 hy)
    · by_cases hx : x ≤ j
      · simp [hx, hyx.trans hx] at hsep
      · have hy : y ≤ j := by by_contra hy; simp [hx, hy] at hsep
        exact hle y x hyx hc.symm j hj hy (not_le.1 hx)
  have hval : ∀ c : ℕ, ∃ r : ℚ, ∀ x, cnt x = c → |f x - r| < δ := by
    intro c
    by_cases h : ∃ y, cnt y = c
    · obtain ⟨y, hy⟩ := h
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show f y - δ / 2 < f y + δ / 2 by linarith)
      refine ⟨r, fun x hx => ?_⟩
      have h1 := hkey x y (hx.trans hy.symm)
      have h2 : |f y - r| < δ / 2 := abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
      calc |f x - r| = |(f x - f y) + (f y - r)| := by ring_nf
        _ ≤ |f x - f y| + |f y - r| := abs_add_le _ _
        _ < δ := by linarith
    · push Not at h
      exact ⟨0, fun x hx => absurd hx (h x)⟩
  choose r hr using hval
  refine ⟨F, (List.range (F.card + 1)).map r, fun i hi => hFJ hi, fun x => ?_⟩
  have hlt : (F.filter (· < x)).card < F.card + 1 :=
    Nat.lt_succ_of_le (Finset.card_filter_le _ _)
  have : stepFn F ((List.range (F.card + 1)).map r) x = (r (cnt x) : ℝ) := by
    simp [stepFn, hcnt, List.getD_eq_getElem?_getD, List.getElem?_range hlt]
  rw [this]
  exact hr _ x rfl

end TopologyByExample.CpOrdinal
