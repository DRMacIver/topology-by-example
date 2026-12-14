/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildWedge

/-!
# Marked vertices on the ends of a cylinder

Prisms over the cells of a finite CW-complex, together with copies of the cells
at both ends, give a cell structure containing the two copies of each vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Metric Filter
open scoped unitInterval

namespace TopologyByExample.Wild.Prism

variable {X : Type} [TopologicalSpace X] (a : CWComplex (univ : Set X))

private def endPt (b : Bool) : I := if b then 1 else 0

private def param (x : ℝ) : I := projIcc 0 1 zero_le_one ((x + 1) / 2)

private lemma param_val (x : I) : param (2 * x.val - 1) = x := by
  rw [param, show (2 * x.val - 1 + 1) / 2 = x.val by ring,
    projIcc_of_mem zero_le_one x.property]

private def tail {n : ℕ} (v : Fin (n + 1) → ℝ) (i : Fin n) := v i.succ

private lemma split_lt {n : ℕ} (v : Fin (n + 1) → ℝ) :
    v ∈ ball 0 1 ↔ |v 0| < 1 ∧ tail v ∈ ball 0 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs, tail]
  exact Fin.forall_fin_succ

private lemma split_le {n : ℕ} (v : Fin (n + 1) → ℝ) :
    v ∈ closedBall 0 1 ↔ |v 0| ≤ 1 ∧ tail v ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one,
    Real.norm_eq_abs, tail]
  exact Fin.forall_fin_succ

private lemma interior {n : ℕ} {v : Fin (n + 1) → ℝ} (hv : v ∈ ball 0 1) :
    0 < param (v 0) ∧ param (v 0) < 1 ∧ 2 * (param (v 0)).val - 1 = v 0 := by
  obtain ⟨hl, hr⟩ := abs_lt.mp ((split_lt v).mp hv).1
  have hm : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [param, projIcc_of_mem zero_le_one hm]
  exact ⟨show 0 < (v 0 + 1) / 2 by linarith, show (v 0 + 1) / 2 < 1 by linarith,
    by dsimp; ring⟩

private def ends (n : ℕ) (b : Bool) (i : a.cell n) :
    PartialEquiv (Fin n → ℝ) (X × I) where
  toFun v := (a.map n i v, endPt b)
  invFun z := (a.map n i).symm z.1
  source := ball 0 1
  target := (a.map n i).target ×ˢ {endPt b}
  map_source' _ hv := ⟨(a.map n i).map_source (by rwa [a.source_eq]), rfl⟩
  map_target' _ hz := by rw [← a.source_eq n i]; exact (a.map n i).map_target hz.1
  left_inv' _ hv := (a.map n i).left_inv (by rwa [a.source_eq])
  right_inv' z hz := Prod.ext ((a.map n i).right_inv hz.1) (Eq.symm hz.2)

private def slab (n : ℕ) (i : a.cell n) : PartialEquiv (Fin (n + 1) → ℝ) (X × I) where
  toFun v := (a.map n i (tail v), param (v 0))
  invFun z := Fin.cons (2 * z.2.val - 1) ((a.map n i).symm z.1)
  source := ball 0 1
  target := (a.map n i).target ×ˢ Ioo 0 1
  map_source' v hv := by
    obtain ⟨hl, hr, _⟩ := interior hv
    refine ⟨(a.map n i).map_source ?_, hl, hr⟩
    rw [a.source_eq]
    exact ((split_lt v).mp hv).2
  map_target' z hz := by
    rw [split_lt]
    constructor
    · have h₀ : 0 < z.2.val := hz.2.1
      have h₁ : z.2.val < 1 := hz.2.2
      rw [Fin.cons_zero]
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
    · have h := (a.map n i).map_target hz.1
      rw [a.source_eq] at h
      exact h
  left_inv' v hv := by
    have h : tail v ∈ (a.map n i).source := by rw [a.source_eq]; exact ((split_lt v).mp hv).2
    rw [(a.map n i).left_inv h, (interior hv).2.2]
    ext j
    cases j using Fin.cases with
    | zero => simp
    | succ j => simp [tail]
  right_inv' z hz := by
    simp only [Fin.cons_zero, param_val]
    exact Prod.ext ((a.map n i).right_inv hz.1) rfl

private abbrev cells (n : ℕ) := (Bool × a.cell n) ⊕ (match n with
  | 0 => Empty
  | m + 1 => a.cell m)

private def cell : (n : ℕ) → cells a n → PartialEquiv (Fin n → ℝ) (X × I)
  | n, .inl (b, i) => ends a n b i
  | 0, .inr e => nomatch e
  | n + 1, .inr i => slab a n i

private theorem cont (n : ℕ) (i : cells a n) :
    ContinuousOn (cell a n i) (closedBall 0 1) := by
  match n, i with
  | n, .inl (b, j) => exact (a.continuousOn n j).prodMk continuousOn_const
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    have ht : Continuous (tail (n := n)) := continuous_pi fun k ↦ continuous_apply _
    have hp : Continuous (fun v : Fin (n + 1) → ℝ ↦ param (v 0)) := by unfold param; fun_prop
    exact ((a.continuousOn n j).comp ht.continuousOn
      fun v hv ↦ ((split_le v).mp hv).2).prodMk hp.continuousOn

private theorem cont_inv (n : ℕ) (i : cells a n) :
    ContinuousOn (cell a n i).symm (cell a n i).target := by
  match n, i with
  | n, .inl (b, j) =>
    exact (a.continuousOn_symm n j).comp continuous_fst.continuousOn fun _ hz ↦ hz.1
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    refine continuousOn_pi.mpr fun k ↦ ?_
    cases k using Fin.cases with
    | zero =>
      change ContinuousOn (fun z : X × I ↦ 2 * z.2.val - 1) _
      fun_prop
    | succ k =>
      change ContinuousOn (fun z : X × I ↦ (a.map n j).symm z.1 k) _
      exact (continuous_apply k).comp_continuousOn
        ((a.continuousOn_symm n j).comp continuous_fst.continuousOn fun _ hz ↦ hz.1)

private theorem mixed (n m : ℕ) (b : Bool) (i : a.cell n) (j : a.cell m) :
    Disjoint (ends a n b i '' ball 0 1) (slab a m j '' ball 0 1) := by
  apply Set.disjoint_left.mpr
  rintro _ ⟨v, _, rfl⟩ ⟨w, hw, he⟩
  have h : param (w 0) = endPt b := congrArg Prod.snd he
  cases b
  · exact (interior hw).1.ne' h
  · exact (interior hw).2.1.ne h

private theorem unique_cell {n m : ℕ} {i : a.cell n} {j : a.cell m}
    {v : Fin n → ℝ} {w : Fin m → ℝ} (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1)
    (he : a.map n i v = a.map m j w) : (⟨n, i⟩ : Σ k, a.cell k) = ⟨m, j⟩ := by
  by_contra h
  exact Set.disjoint_left.mp (a.pairwiseDisjoint' (mem_univ _) (mem_univ _) h)
    ⟨v, hv, he⟩ ⟨w, hw, rfl⟩

private theorem disj :
    (univ : Set (Σ n, cells a n)).PairwiseDisjoint
      (fun c ↦ cell a c.1 c.2 '' ball 0 1) := by
  rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
  match n, i, m, j with
  | n, .inl (b, i), m, .inl (c, j) =>
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    have h : endPt c = endPt b := congrArg Prod.snd he
    have heq : c = b := by cases b <;> cases c <;> simp_all [endPt]
    subst c
    have hc := unique_cell a (i := j) (j := i) hw hv (congrArg Prod.fst he)
    cases hc
    exact hne rfl
  | n, .inl (b, i), m + 1, .inr j => exact mixed a n m b i j
  | n + 1, .inr i, m, .inl (b, j) => exact (mixed a m n b j i).symm
  | n + 1, .inr i, m + 1, .inr j =>
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    have hc := unique_cell a (i := j) (j := i) ((split_lt w).mp hw).2
      ((split_lt v).mp hv).2 (congrArg Prod.fst he)
    cases hc
    exact hne rfl
  | 0, .inr e, _, _ => nomatch e
  | _, _, 0, .inr e => nomatch e

private lemma closed_slab (n : ℕ) (i : a.cell n) {v : Fin n → ℝ}
    (hv : v ∈ closedBall 0 1) (t : I) :
    (a.map n i v, t) ∈ slab a n i '' closedBall 0 1 := by
  refine ⟨Fin.cons (2 * t.val - 1) v, ?_, ?_⟩
  · rw [split_le, Fin.cons_zero]
    exact ⟨abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩, hv⟩
  · change (_, param _) = _
    rw [Fin.cons_zero, param_val]
    rfl

private lemma front (n : ℕ) (i : cells a n) :
    MapsTo (cell a n i) (sphere 0 1)
      (⋃ (m < n) (j : cells a m), cell a m j '' closedBall 0 1) := by
  intro v hv
  simp only [mem_iUnion, exists_prop]
  match n, i with
  | n, .inl (b, j) =>
    obtain ⟨_, hk⟩ := a.mapsTo' n j
    have h := hk hv
    simp only [mem_iUnion, exists_prop] at h
    obtain ⟨m, hm, k, _, w, hw, he⟩ := h
    exact ⟨m, hm, .inl (b, k), w, hw, Prod.ext he rfl⟩
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    obtain ⟨h₀, ht⟩ := (split_le v).mp (sphere_subset_closedBall hv)
    rcases h₀.eq_or_lt with h | h
    · obtain ⟨b, hb⟩ : ∃ b, param (v 0) = endPt b := by
        rcases (abs_eq zero_le_one).mp h with h | h
        · exact ⟨true, by rw [h]; norm_num [endPt, param, projIcc, Subtype.ext_iff]⟩
        · exact ⟨false, by rw [h]; norm_num [endPt, param, projIcc, Subtype.ext_iff]⟩
      exact ⟨n, by omega, .inl (b, j), tail v, ht, Prod.ext rfl hb.symm⟩
    · have hs : tail v ∈ sphere 0 1 := by
        rw [mem_sphere]
        refine le_antisymm ht (le_of_not_gt fun hlt ↦ ?_)
        exact (mem_sphere.mp hv).not_lt (mem_ball.mp ((split_lt v).mpr ⟨h, hlt⟩))
      obtain ⟨_, hk⟩ := a.mapsTo' n j
      have hk' := hk hs
      simp only [mem_iUnion, exists_prop] at hk'
      obtain ⟨m, hm, k, _, w, hw, he⟩ := hk'
      refine ⟨m + 1, by omega, .inr k, ?_⟩
      change (a.map n j (tail v), param (v 0)) ∈ slab a m k '' closedBall 0 1
      rw [← he]
      exact closed_slab a m k hw _

/-- One can mark any given vertices on the two ends of a prism. -/
theorem markedPair [T2Space X] [CompactSpace X] (u v : a.cell 0) :
    ∃ b : CWComplex (univ : Set (X × I)), ∃ i j, b.map 0 i 0 = (a.map 0 u 0, 0) ∧
      b.map 0 j 0 = (a.map 0 v 0, 1) := by
  let := a
  have fa : CWComplex.Finite (univ : Set X) := CWComplexes.cw_compact_finiteCells
  refine ⟨CWComplex.mkFinite univ (cells a) (cell a) ?_ ?_ ?_ (cont a) (cont_inv a)
    (disj a) (front a) ?_, .inl (false, u), .inl (true, v), rfl, rfl⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.1 fa.eventually_isEmpty_cell
    filter_upwards [eventually_ge_atTop (N + 1)] with n hn
    cases n with
    | zero => omega
    | succ n =>
      exact ⟨fun z ↦ z.elim (fun j ↦ (hN _ (by omega)).false j.2)
        (fun j ↦ (hN _ (by omega)).false j)⟩
  · intro n
    have : _root_.Finite (a.cell n) := fa.finite_cell n
    cases n with
    | zero => infer_instance
    | succ n =>
      have : _root_.Finite (a.cell n) := fa.finite_cell n
      infer_instance
  · intro n i
    match n, i with
    | n, .inl (_, _) => rfl
    | 0, .inr e => nomatch e
    | _ + 1, .inr _ => rfl
  · refine eq_univ_of_forall fun ⟨x, t⟩ ↦ ?_
    have h := mem_univ x
    rw [← a.union'] at h
    simp only [mem_iUnion] at h ⊢
    obtain ⟨n, i, v, hv, rfl⟩ := h
    exact ⟨n + 1, .inr i, closed_slab a n i hv t⟩

/-- The two ends of the prism contain copies of every vertex. -/
theorem marked [T2Space X] [CompactSpace X] (u : a.cell 0) :
    ∃ b : CWComplex (univ : Set (X × I)), ∃ i j, b.map 0 i 0 = (a.map 0 u 0, 0) ∧
      b.map 0 j 0 = (a.map 0 u 0, 1) :=
  markedPair a u u

end TopologyByExample.Wild.Prism
