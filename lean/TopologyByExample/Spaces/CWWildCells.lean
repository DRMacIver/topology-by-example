/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildCylinder

/-!
# A finite cell structure on a mapping cylinder

For an interval self-map fixing the endpoints, take four corners, four
boundary edges and one open square. The bottom edge of the characteristic
square is mapped to the base through the prescribed self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Metric Filter
open scoped unitInterval

namespace TopologyByExample.Wild

private def bit (b : Bool) : I := if b then 1 else 0

private def param (x : ℝ) : I := projIcc 0 1 zero_le_one ((x+1)/2)

private lemma param_val (x : I) : param (2 * x.val - 1) = x := by
  rw [param, show (2 * x.val - 1 + 1)/2 = x.val by ring,
    projIcc_of_mem zero_le_one x.property]

private lemma interior_param {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ ball 0 1) (i : Fin n) :
    0 < (param (v i)).val ∧ (param (v i)).val < 1 ∧ 2 * (param (v i)).val - 1 = v i := by
  rw [mem_ball, dist_zero_right] at hv
  obtain ⟨hl, hr⟩ := abs_lt.mp (show |v i| < 1 from (norm_le_pi_norm v i).trans_lt hv)
  have hm : (v i + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [param, projIcc_of_mem zero_le_one hm]
  dsimp
  exact ⟨by linarith, by linarith, by ring⟩

private theorem boundary_param {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ sphere 0 1) :
    ∃ i, param (v i) = 0 ∨ param (v i) = 1 := by
  rw [mem_sphere_zero_iff_norm] at hv
  by_contra! h
  have hw : ‖v‖ < 1 := by
    rw [pi_norm_lt_iff zero_lt_one]
    intro i
    have hi : |v i| ≤ 1 := (norm_le_pi_norm v i).trans hv.le
    rw [Real.norm_eq_abs, lt_iff_le_and_ne]
    refine ⟨hi, fun he ↦ ?_⟩
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp he with he | he
    · exact (h i).2 (by rw [he]; norm_num [param, projIcc, Subtype.ext_iff])
    · exact (h i).1 (by rw [he]; norm_num [param, projIcc, Subtype.ext_iff])
  exact hv.not_lt hw

variable {f : C(I, I)}

private def vertex (f : C(I, I)) (p : Bool × Bool) : Cylinder f :=
  if p.2 then sheet f (bit p.1) 1 else base f (bit p.1)

private def edge (f : C(I, I)) (e : Bool × Bool) (t : I) : Cylinder f :=
  if e.1 then (if e.2 then sheet f t 1 else base f t) else sheet f (bit e.2) t

private def label (p : Cylinder f) : ℝ :=
  if ht p = 0 then (proj p).val else ratio p

private lemma label_sheet (t h : I) (hh : h ≠ 0) : label (sheet f t h) = t.val := by
  rw [label, ite_eq_right (show ht (sheet f t h) ≠ 0 from hh), ratio_sheet hh]

private def back (e : Bool × Bool) (p : Cylinder f) : ℝ :=
  if e.1 then (if e.2 then ratio p else (proj p).val) else (ht p).val

private lemma back_edge (e : Bool × Bool) (t : I) : back e (edge f e t) = t.val := by
  rcases e with ⟨b, c⟩
  cases b
  · rfl
  cases c
  · rfl
  exact ratio_sheet one_ne_zero t

private def chart (n : ℕ) (F : (Fin n → ℝ) → Cylinder f) (G : Cylinder f → Fin n → ℝ)
    (h : ∀ v ∈ ball 0 1, G (F v) = v) : PartialEquiv (Fin n → ℝ) (Cylinder f) where
  toFun := F
  invFun := G
  source := ball 0 1
  target := F '' ball 0 1
  map_source' _ hv := mem_image_of_mem F hv
  map_target' := by rintro _ ⟨v, hv, rfl⟩; rwa [h v hv]
  left_inv' := h
  right_inv' := by rintro _ ⟨v, hv, rfl⟩; rw [h v hv]

private abbrev cells : ℕ → Type
  | 0 => Bool × Bool
  | 1 => Bool × Bool
  | 2 => Unit
  | _ + 3 => Empty

private def cell (f : C(I, I)) :
    (n : ℕ) → cells n → PartialEquiv (Fin n → ℝ) (Cylinder f)
  | 0, i => chart 0 (fun _ ↦ vertex f i) (fun _ ↦ 0) (fun _ _ ↦ Subsingleton.elim _ _)
  | 1, e => chart 1 (fun v ↦ edge f e (param (v 0))) (fun p _ ↦ 2 * back e p - 1) (by
      intro v hv
      ext i
      rw [Fin.eq_zero i, back_edge]
      exact (interior_param hv 0).2.2)
  | 2, _ => chart 2 (fun v ↦ sheet f (param (v 0)) (param (v 1)))
      (fun p ↦ ![2 * ratio p - 1, 2 * (ht p).val - 1]) (by
        intro v hv
        ext i
        have h : param (v 1) ≠ 0 :=
          (show (0 : I) < param (v 1) from (interior_param hv 1).1).ne'
        fin_cases i
        · change 2 * ratio (sheet f _ _) - 1 = v 0
          rw [ratio_sheet h]
          exact (interior_param hv 0).2.2
        · exact (interior_param hv 1).2.2)
  | _ + 3, e => nomatch e

private lemma cont (n : ℕ) (i : cells n) :
    Continuous (cell f n i) := by
  match n, i with
  | 0, _ => exact continuous_const
  | 1, (b, c) =>
    have hp : Continuous (fun v : Fin 1 → ℝ ↦ param (v 0)) := by unfold param; fun_prop
    cases b
    · exact continuous_sheet.comp (continuous_const.prodMk hp)
    cases c
    · exact continuous_base.comp hp
    exact continuous_sheet.comp (hp.prodMk continuous_const)
  | 2, _ =>
    apply continuous_sheet.comp (f := fun v : Fin 2 → ℝ ↦ (param (v 0), param (v 1)))
    unfold param; fun_prop
  | _ + 3, e => nomatch e

private lemma cont_symm (n : ℕ) (i : cells n) :
    ContinuousOn (cell f n i).symm (cell f n i).target := by
  match n, i with
  | 0, _ => exact continuousOn_const
  | 1, (b, c) =>
    refine continuousOn_pi.mpr fun _ ↦ ?_
    cases b
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_ht)).sub
        continuous_const |>.continuousOn
    cases c
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_proj)).sub
        continuous_const |>.continuousOn
    refine (continuousOn_const.mul (continuousOn_ratio.mono ?_)).sub continuousOn_const
    rintro _ ⟨_, _, rfl⟩
    exact one_ne_zero
  | 2, _ =>
    refine continuousOn_pi.mpr fun j ↦ ?_
    fin_cases j
    · refine (continuousOn_const.mul (continuousOn_ratio.mono ?_)).sub continuousOn_const
      rintro _ ⟨v, hv, rfl⟩
      exact (show (0 : I) < param (v 1) from (interior_param hv 1).1).ne'
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_ht)).sub
        continuous_const |>.continuousOn
  | _ + 3, e => nomatch e

private def owner (x h : ℝ) : Σ n, cells n :=
  if h = 0 then
    if x = 0 then ⟨0, (false, false)⟩ else if x = 1 then ⟨0, (true, false)⟩
    else ⟨1, (true, false)⟩
  else if h = 1 then
    if x = 0 then ⟨0, (false, true)⟩ else if x = 1 then ⟨0, (true, true)⟩
    else ⟨1, (true, true)⟩
  else if x = 0 then ⟨1, (false, false)⟩ else if x = 1 then ⟨1, (false, true)⟩
  else ⟨2, ()⟩

private lemma label_base (t : I) : label (base f t) = t.val := by
  simp [label, ht, proj, base]

private def code (p : Cylinder f) := owner (label p) (ht p).val

private lemma code_base (t : I) : code (base f t) = owner t.val 0 := by
  rw [code, label_base]; rfl

private lemma code_sheet (t h : I) (hh : h ≠ 0) : code (sheet f t h) = owner t.val h.val := by
  rw [code, label_sheet t h hh]; rfl

private lemma code_cell (n : ℕ) (i : cells n) {v : Fin n → ℝ} (hv : v ∈ ball 0 1) :
    code (cell f n i v) = ⟨n, i⟩ := by
  match n, i with
  | 0, (b, c) =>
    change code (vertex f (b,c)) = _
    cases b <;> cases c <;> simp [vertex, bit, code_base, code_sheet _ _ one_ne_zero, owner]
  | 1, (b, c) =>
    change code (edge f (b,c) (param (v 0))) = _
    obtain ⟨h, k, _⟩ := interior_param hv 0
    have h' : param (v 0) ≠ 0 := (show (0 : I) < param (v 0) from h).ne'
    cases b <;> cases c <;>
      simp [edge, bit, code_base, code_sheet _ _ one_ne_zero, code_sheet _ _ h', owner, h.ne', k.ne]
  | 2, () =>
    change code (sheet f (param (v 0)) (param (v 1))) = _
    obtain ⟨h, k, _⟩ := interior_param hv 0
    obtain ⟨a, b, _⟩ := interior_param hv 1
    rw [code_sheet _ _ (show (0 : I) < param (v 1) from a).ne']
    simp [owner, h.ne', k.ne, a.ne', b.ne]
  | _ + 3, i => nomatch i

private lemma in_edge (e : Bool × Bool) (t : I) :
    edge f e t ∈ cell f 1 e '' closedBall 0 1 := by
  refine ⟨fun _ ↦ 2 * t.val - 1, ?_, ?_⟩
  · rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro _
    exact abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
  · change edge f e (param (2 * t.val - 1)) = _
    rw [param_val]

private lemma in_square (t h : I) :
    sheet f t h ∈ cell f 2 () '' closedBall 0 1 := by
  refine ⟨![2 * t.val - 1, 2 * h.val - 1], ?_, ?_⟩
  · rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    fin_cases i
    · exact abs_le.mpr ⟨by change -1 ≤ 2 * t.val - 1; linarith [t.property.1],
        by change 2 * t.val - 1 ≤ 1; linarith [t.property.2]⟩
    · exact abs_le.mpr ⟨by change -1 ≤ 2 * h.val - 1; linarith [h.property.1],
        by change 2 * h.val - 1 ≤ 1; linarith [h.property.2]⟩
  · change sheet f (param (2 * t.val - 1)) (param (2 * h.val - 1)) = _
    rw [param_val, param_val]

private lemma edge_end (h₀ : f 0 = 0) (h₁ : f 1 = 1) (e : Bool × Bool) (b : Bool) :
    ∃ i, edge f e (bit b) = vertex f i := by
  rcases e with ⟨x, y⟩
  cases x
  · refine ⟨(y, b), ?_⟩
    cases b <;> cases y <;> simp [edge, vertex, bit, h₀, h₁]
  exact ⟨(b, y), rfl⟩

private lemma frontier (h₀ : f 0 = 0) (h₁ : f 1 = 1) (n : ℕ) (i : cells n) :
    MapsTo (cell f n i) (sphere 0 1)
      (⋃ (m < n) (j : cells m), cell f m j '' closedBall 0 1) := by
  intro v hv
  obtain ⟨j, hj⟩ := boundary_param hv
  simp only [mem_iUnion, exists_prop]
  match n, i with
  | 0, _ => exact Fin.elim0 j
  | 1, e =>
    rw [Fin.eq_zero j] at hj
    obtain ⟨b, hb⟩ : ∃ b, param (v 0) = bit b := hj.elim
      (fun h ↦ ⟨false, h⟩) (fun h ↦ ⟨true, h⟩)
    obtain ⟨k, hk⟩ := edge_end h₀ h₁ e b
    refine ⟨0, by decide, k, 0, by simp, ?_⟩
    change vertex f k = edge f e (param (v 0))
    rw [hb, hk]
  | 2, () =>
    refine ⟨1, by decide, ?_⟩
    change ∃ e, sheet f (param (v 0)) (param (v 1)) ∈ cell f 1 e '' closedBall 0 1
    fin_cases j
    · change param (v 0) = 0 ∨ param (v 0) = 1 at hj
      rcases hj with h | h <;> rw [h]
      · exact ⟨(false, false), in_edge _ _⟩
      · exact ⟨(false, true), in_edge _ _⟩
    · change param (v 1) = 0 ∨ param (v 1) = 1 at hj
      rcases hj with h | h <;> rw [h]
      · rw [sheet_zero]
        exact ⟨(true, false), in_edge _ _⟩
      · exact ⟨(true, true), in_edge _ _⟩
  | _ + 3, i => nomatch i

/-- The left endpoint of the base can be taken as a vertex. -/
theorem cwVertex (h₀ : f 0 = 0) (h₁ : f 1 = 1) :
    ∃ c : CWComplex (univ : Set (Cylinder f)), ∃ i, c.map 0 i 0 = base f 0 := by
  refine ⟨CWComplex.mkFinite univ cells (cell f) ?_ ?_ ?_
    (fun n i ↦ (cont n i).continuousOn) cont_symm ?_ (frontier h₀ h₁) ?_, (false, false), rfl⟩
  · filter_upwards [eventually_ge_atTop 3] with n hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n-3, by omega⟩
    exact inferInstanceAs (IsEmpty Empty)
  · intro n
    match n with
    | 0 | 1 => exact inferInstanceAs (_root_.Finite (Bool × Bool))
    | 2 => exact inferInstanceAs (_root_.Finite Unit)
    | _ + 3 => exact inferInstanceAs (_root_.Finite Empty)
  · intro n i
    match n, i with
    | 0, _ | 1, _ | 2, _ => rfl
    | _ + 3, e => nomatch e
  · rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, hwv⟩
    exact hne ((code_cell (f := f) n i hv).symm.trans
      ((congrArg code hwv.symm).trans (code_cell m j hw)))
  · refine eq_univ_of_forall fun p ↦ ?_
    simp only [mem_iUnion]
    by_cases h : ht p = 0
    · rw [eq_base h]
      exact ⟨1, (true, false), in_edge _ _⟩
    obtain ⟨t, hp⟩ := sheet_rep h
    rw [hp]
    exact ⟨2, (), in_square _ _⟩

/-- The mapping cylinder of an endpoint-preserving interval map is a finite CW-complex. -/
theorem cw (h₀ : f 0 = 0) (h₁ : f 1 = 1) : CWComplexSpace (Cylinder f) :=
  ⟨inferInstance, ⟨(cwVertex h₀ h₁).choose⟩⟩

end TopologyByExample.Wild
