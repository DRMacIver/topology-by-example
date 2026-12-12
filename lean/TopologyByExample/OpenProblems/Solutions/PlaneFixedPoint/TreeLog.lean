/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCover
public import TopologyByExample.Theorems.MillerGlobalSeparator
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Continuous logarithms on tree-like compact spaces

Use small local logarithms on a finite open cover whose nerve is a tree. On every overlap
the discrepancy is constant even when the overlap is disconnected. To adjust all branches
simultaneously, solve for a potential on the vertices with prescribed edge differences.
The edge count gives surjectivity by dimension, once the value at one vertex is fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PlaneFixedPoint

open scoped Real
open TreeLike

variable {X : Type*} {m : ℕ}

/-- Propagate a vertex label along the chains of a connected cover. -/
private theorem constant_of_meeting (U : Fin m → Set X)
    (walk : ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
      p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
      ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty)
    (v : Fin m → ℂ)
    (h : ∀ i j, (U i ∩ U j).Nonempty → v i = v j) (a b : Fin m) : v a = v b := by
  obtain ⟨l, p, rfl, rfl, hp⟩ := walk a b
  suffices ∀ i : Fin (l + 1), v (p 0) = v (p i) from this (Fin.last l)
  intro i
  induction i using Fin.induction with
  | zero => rfl
  | succ i ih => exact ih.trans (h _ _ (hp i))

/-- Prescribed edge differences on a finite tree can be integrated from any root. -/
private theorem potential (U : Fin m → Set X)
    (walk : ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
      p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
      ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty)
    (size : {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1)
    (o : Fin m) (d : Fin m → Fin m → ℂ) :
    ∃ v : Fin m → ℂ, v o = 0 ∧
      ∀ i j, i < j → (U i ∩ U j).Nonempty → v j - v i = d i j := by
  classical
  let E := {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}
  let L : (Fin m → ℂ) →ₗ[ℂ] ℂ × (E → ℂ) :=
    { toFun := fun v ↦ (v o, fun e ↦ v e.val.2 - v e.val.1)
      map_add' := by
        intro f g
        ext e
        all_goals simp [add_sub_add_comm]
      map_smul' := by
        intro c f
        ext e
        all_goals simp [mul_sub] }
  have hd : Module.finrank ℂ (Fin m → ℂ) = Module.finrank ℂ (ℂ × (E → ℂ)) := by
    rw [Module.finrank_prod, Module.finrank_self, Module.finrank_pi, Module.finrank_pi,
      Fintype.card_fin, ← Nat.card_eq_fintype_card]
    change m = 1 + E.ncard
    rw [show E.ncard = m - 1 from size]
    have := o.isLt
    omega
  have hi : Function.Injective L := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    have hroot : x o = 0 := congrArg Prod.fst hx
    have he (i j : Fin m) (hij : i < j) (h : (U i ∩ U j).Nonempty) : x i = x j :=
      (sub_eq_zero.mp (show x j - x i = 0 from
        congrFun (congrArg Prod.snd hx) (⟨(i, j), hij, h⟩ : E))).symm
    have h (i j : Fin m) (ha : (U i ∩ U j).Nonempty) : x i = x j := by
      rcases lt_trichotomy i j with h | rfl | h
      · exact he i j h ha
      · rfl
      · exact (he j i h (inter_comm _ _ ▸ ha)).symm
    exact funext fun i ↦ (constant_of_meeting U walk x h i o).trans hroot
  have hs := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).mp hi
  obtain ⟨v, hv⟩ := hs (0, fun e ↦ d e.val.1 e.val.2)
  exact ⟨v, congrArg Prod.fst hv, fun i j hij h ↦
    congrFun (congrArg Prod.snd hv) (⟨(i, j), hij, h⟩ : E)⟩

variable [TopologicalSpace X]

/-- A logarithm taking values in a vertical strip of width less than π near a given point. -/
private theorem local_log (f : C(X, ℂ)) (hf : ∀ x, f x ≠ 0) (x : X) :
    ∃ (U : Set X) (g : X → ℂ), IsOpen U ∧ x ∈ U ∧ ContinuousOn g U ∧
      (∀ y ∈ U, Complex.exp (g y) = f y) ∧
      ∀ y ∈ U, ∀ z ∈ U, Complex.log (f y / f z) = g y - g z := by
  let r : X → ℂ := fun y ↦ f y / f x
  have hr : Continuous r := f.continuous.div_const _
  have hx : r x = 1 := div_self (hf x)
  let W := r ⁻¹' Complex.slitPlane
  have ho : IsOpen W := Complex.isOpen_slitPlane.preimage hr
  let b := fun y ↦ Complex.log (r y)
  have hb : ContinuousOn b W := hr.continuousOn.clog fun _ hy ↦ hy
  let U := W ∩ b ⁻¹' Metric.ball 0 (π / 2)
  have hu : IsOpen U := (continuousOn_open_iff ho).mp hb _ Metric.isOpen_ball
  let g := fun y ↦ b y + Complex.log (f x)
  have he (y : X) : Complex.exp (g y) = f y := by
    dsimp [g, b, r]
    rw [Complex.exp_add, Complex.exp_log (div_ne_zero (hf y) (hf x)), Complex.exp_log (hf x),
      div_mul_cancel₀ _ (hf x)]
  refine ⟨U, g, hu, ⟨show r x ∈ Complex.slitPlane by rw [hx]; exact Complex.one_mem_slitPlane,
    ?_⟩, (hb.mono inter_subset_left).add continuousOn_const, fun y _ ↦ he y, ?_⟩
  · change b x ∈ Metric.ball 0 (π / 2)
    simp [b, hx, Real.pi_pos]
  · intro y hy z hz
    have bound (a : X) (ha : a ∈ U) : |(b a).im| < π / 2 := by
      apply lt_of_le_of_lt (Complex.abs_im_le_norm _)
      simpa using (show b a ∈ Metric.ball 0 (π / 2) from ha.2)
    have hy' := abs_lt.mp (bound y hy)
    have hz' := abs_lt.mp (bound z hz)
    rw [← he y, ← he z, ← Complex.exp_sub]
    apply Complex.log_exp
    · simp only [g, Complex.sub_im, Complex.add_im]
      linarith
    · simp only [g, Complex.sub_im, Complex.add_im]
      linarith

/-- Small local logarithms on a finite open cover. -/
private theorem log_cover [CompactSpace X] (f : C(X, ℂ)) (hf : ∀ x, f x ≠ 0) :
    ∃ (n : ℕ) (W : Fin n → Set X) (g : Fin n → X → ℂ),
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i) = univ ∧
      ∀ i, ContinuousOn (g i) (W i) ∧ (∀ x ∈ W i, Complex.exp (g i x) = f x) ∧
        ∀ x ∈ W i, ∀ y ∈ W i, Complex.log (f x / f y) = g i x - g i y := by
  choose W g ho hx h using local_log f hf
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let e := (Fintype.equivFin s).symm
  refine ⟨_, fun i ↦ W (e i), fun i ↦ g (e i), fun i ↦ ho _, ?_, fun i ↦ h _⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
  exact mem_iUnion.mpr ⟨i, by rw [hi]; exact hxy⟩

/-- On a compact space admitting tree refinements, each nowhere-zero continuous complex
function admits a continuous logarithm. -/
theorem exists_log [CompactSpace X] (ht : HasTreeRefinements X) (f : C(X, ℂ))
    (hf : ∀ x, f x ≠ 0) : ∃ g : C(X, ℂ), ∀ x, Complex.exp (g x) = f x := by
  classical
  obtain ⟨n, W, c, ho, hcov, hw⟩ := log_cover f hf
  obtain ⟨m, U, hm, hU, hu, _, walk, size⟩ := ht n W ho hcov
  choose k hk using fun i ↦ (hU i).2.2
  let g := fun i ↦ c (k i)
  have hc (i) : ContinuousOn (g i) (U i) := (hw _).1.mono (hk i)
  have he (i x) (hx : x ∈ U i) : Complex.exp (g i x) = f x := (hw _).2.1 _ (hk i hx)
  have diff (i j) : ∃ d : ℂ, ∀ x ∈ U i ∩ U j, g i x - g j x = d := by
    by_cases h : (U i ∩ U j).Nonempty
    · obtain ⟨y, hi, hj⟩ := h
      refine ⟨g i y - g j y, fun x hx ↦ ?_⟩
      have ha : Complex.log (f x / f y) = g i x - g i y :=
        (hw _).2.2 _ (hk i hx.1) _ (hk i hi)
      have hb : Complex.log (f x / f y) = g j x - g j y :=
        (hw _).2.2 _ (hk j hx.2) _ (hk j hj)
      linear_combination hb - ha
    · exact ⟨0, fun x hx ↦ (h ⟨x, hx⟩).elim⟩
  choose d hd using diff
  let o : Fin m := ⟨0, hm⟩
  obtain ⟨v, hv, hdiff⟩ := potential U walk size o d
  let b := fun i x ↦ g i x + v i
  have agree (i j x) (hi : x ∈ U i) (hj : x ∈ U j) : b i x = b j x := by
    have aux (r s) (hrs : r < s) (hr : x ∈ U r) (hs : x ∈ U s) : b r x = b s x := by
      dsimp [b]
      linear_combination hd r s x ⟨hr, hs⟩ - hdiff r s hrs ⟨x, hr, hs⟩
    rcases lt_trichotomy i j with h | rfl | h
    · exact aux i j h hi hj
    · rfl
    · exact (aux j i h hj hi).symm
  have ev (i j) (h : (U i ∩ U j).Nonempty) : Complex.exp (v i) = Complex.exp (v j) := by
    obtain ⟨x, hi, hj⟩ := h
    have h' := congrArg Complex.exp (agree i j x hi hj)
    simp only [b, Complex.exp_add, he i x hi, he j x hj] at h'
    exact mul_left_cancel₀ (hf x) h'
  have hmem (x : X) : ∃ i, x ∈ U i := mem_iUnion.mp (hu.symm ▸ mem_univ x)
  choose p hp using hmem
  let F := fun x ↦ b (p x) x
  have cont : Continuous F := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    have hr : ContinuousOn F (U (p x)) := ((hc (p x)).add continuousOn_const).congr
      (fun y hy ↦ agree (p y) (p x) y (hp y) hy)
    exact hr.continuousAt ((hU _).1.mem_nhds (hp x))
  refine ⟨⟨F, cont⟩, fun x ↦ ?_⟩
  change Complex.exp (g (p x) x + v (p x)) = f x
  rw [Complex.exp_add, he _ _ (hp x), constant_of_meeting U walk _ ev (p x) o, hv,
    Complex.exp_zero, mul_one]

end TopologyByExample.PlaneFixedPoint
