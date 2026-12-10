/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks

/-!
# Large and non-torsion homeomorphism groups of a few spaces

Shared lemmas for TBE-OP-5644, 5646, 5651, 5652, 5656, 5657, 5735, 5736, 5763 and 5765. We build
explicit families of autohomeomorphisms:

* of a space with an attached closed interval (`CWStick X x₀` and the tadpole), by reparametrizing
  the interval while fixing everything else;
* of the K-topology, from homeomorphisms of `ℝ` that are the identity on `(-∞, a]` for some
  `a ≥ 1`, hence fix the set `K` pointwise;
* of the long ray, by applying one order automorphism `t ↦ t ^ s` of `[0, 1)` in every segment;
* of the metric fan, by permuting the points of the first spine.

From these we read off that the homeomorphism groups are uncountable, infinite, non-abelian or
contain an element of infinite order. All arguments are short and standard; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

open Set Function Topology TopologyByExample
open scoped unitInterval

/-! ### General criteria -/

/-- An injective family of autohomeomorphisms indexed by an uncountable type shows that the
homeomorphism group is not countable. -/
theorem not_countableHomeomorphismGroup_of_injective {X ι : Type*} [TopologicalSpace X]
    [Uncountable ι] (F : ι → X ≃ₜ X) (hF : Injective F) : ¬CountableHomeomorphismGroup X :=
  fun h ↦ not_countable (α := ι) (haveI := h.out; hF.countable)

/-- An injective family of autohomeomorphisms indexed by an infinite type shows that the
homeomorphism group is not finite. -/
theorem not_finiteHomeomorphismGroup_of_injective {X ι : Type*} [TopologicalSpace X]
    [Infinite ι] (F : ι → X ≃ₜ X) (hF : Injective F) : ¬FiniteHomeomorphismGroup X :=
  fun h ↦ haveI := h.out; haveI := Finite.of_injective F hF; not_finite ι

/-- A homeomorphism group that is not countable is not finite. -/
theorem not_finiteHomeomorphismGroup_of_not_countable {X : Type*} [TopologicalSpace X]
    (h : ¬CountableHomeomorphismGroup X) : ¬FiniteHomeomorphismGroup X :=
  fun hf ↦ h ⟨haveI := hf.out; inferInstance⟩

/-- A homeomorphism with a point that no positive iterate returns to shows that the
homeomorphism group is not torsion. -/
theorem not_torsionHomeomorphismGroup_of {X : Type*} [TopologicalSpace X] (f : X ≃ₜ X) (x : X)
    (hx : ∀ n : ℕ, 0 < n → (f : X → X)^[n] x ≠ x) : ¬TorsionHomeomorphismGroup X := by
  intro h
  obtain ⟨n, hn, hid⟩ := h.out f
  exact hx n hn (by rw [hid]; rfl)

/-- The open interval `(0, 1)` is uncountable. -/
instance uncountable_Ioo_zero_one : Uncountable (Ioo (0 : ℝ) 1) := by
  rw [← not_countable_iff, Set.countable_coe_iff, Cardinal.Real.Ioo_countable_iff]
  norm_num

/-! ### A reparametrization of `[0, 1]` of infinite order -/

/-- The point `1 / 2` of the unit interval. -/
def halfI : I := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The piecewise-linear autohomeomorphism of `[0, 1]` fixing `0` and `1` and sending `1 / 2` to
`1 / 4`. -/
def quarterHomeo : I ≃ₜ I := intervalMidHomeo ⟨1 / 4, by norm_num, by norm_num⟩

theorem quarterHomeo_zero : quarterHomeo 0 = 0 := intervalMidHomeo_zero _

theorem quarterHomeo_apply_of_le {t : I} (ht : t.val ≤ 1 / 2) :
    (quarterHomeo t).val = t.val / 2 := by
  change (if t.val ≤ 1 / 2 then (2 * (1 / 4 : ℝ)) * t.val else _) = _
  rw [ite_eq_left ht]; ring

theorem quarterHomeo_iterate_half (n : ℕ) :
    ((quarterHomeo : I → I)^[n] halfI).val = 1 / 2 / 2 ^ n := by
  induction n with
  | zero => simp [halfI]
  | succ n ih =>
    rw [iterate_succ_apply', quarterHomeo_apply_of_le, ih, pow_succ, div_div]
    rw [ih]
    exact div_le_self (by norm_num) (one_le_pow₀ (by norm_num))

theorem quarterHomeo_iterate_half_ne {n : ℕ} (hn : 0 < n) :
    (quarterHomeo : I → I)^[n] halfI ≠ halfI := by
  intro h
  have h' := congrArg Subtype.val h
  rw [quarterHomeo_iterate_half] at h'
  change 1 / 2 / (2 : ℝ) ^ n = 1 / 2 at h'
  have h2 : (2 : ℝ) ^ n = 1 := by
    field_simp at h'
    linarith
  have : (1 : ℝ) < 2 ^ n := one_lt_pow₀ (by norm_num) hn.ne'
  linarith

/-! ### Spaces with an attached stick -/

section Stick

variable {X : Type*} [TopologicalSpace X] {x₀ : X}

theorem cwStickSlideRight_inr (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) :
    cwStickSlideRight (X := X) (x₀ := x₀) φ h0 (WedgeAt.inr t) = WedgeAt.inr (φ t) := by
  change WedgeAt.paste WedgeAt.inl (WedgeAt.inr ∘ φ) (WedgeAt.inr t) = _
  rw [WedgeAt.paste_inr _ _ (by simp [h0])]
  rfl

theorem cwStickSlideRight_iterate_inr (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) (n : ℕ) :
    (cwStickSlideRight (X := X) (x₀ := x₀) φ h0 : CWStick X x₀ → CWStick X x₀)^[n]
      (WedgeAt.inr t) = WedgeAt.inr ((φ : I → I)^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, cwStickSlideRight_inr, iterate_succ_apply']

/-- Attaching a stick never gives a countable homeomorphism group. -/
theorem cwStick_not_countableHomeomorphismGroup :
    ¬CountableHomeomorphismGroup (CWStick X x₀) := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun r : Ioo (0 : ℝ) 1 ↦ cwStickSlideRight (intervalMidHomeo r) (intervalMidHomeo_zero r))
    fun r s hrs ↦ ?_
  have h := congrArg (fun k : CWStick X x₀ ≃ₜ CWStick X x₀ ↦ k (WedgeAt.inr halfI)) hrs
  simp only [cwStickSlideRight_inr] at h
  have h' := WedgeAt.inr_injective h
  rw [halfI, intervalMidHomeo_half, intervalMidHomeo_half] at h'
  have hv := congrArg Subtype.val h'
  exact Subtype.ext hv

/-- Attaching a stick never gives a torsion homeomorphism group. -/
theorem cwStick_not_torsionHomeomorphismGroup :
    ¬TorsionHomeomorphismGroup (CWStick X x₀) := by
  refine not_torsionHomeomorphismGroup_of (cwStickSlideRight quarterHomeo quarterHomeo_zero)
    (WedgeAt.inr halfI) fun n hn h ↦ quarterHomeo_iterate_half_ne hn ?_
  rw [cwStickSlideRight_iterate_inr] at h
  exact WedgeAt.inr_injective h

end Stick

/-! ### The tadpole -/

namespace TadpoleSlide

open Tadpole

/-- Reparametrize the stem of the tadpole by `φ`, fixing the loop. -/
def toFun (φ : I ≃ₜ I) : Tadpole → Tadpole
  | .branch => .branch
  | .loopPt r => .loopPt r
  | .stemPt r => stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)

theorem toFun_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) : toFun φ (stem t) = stem (φ t) := by
  by_cases ht : 0 < t.val
  · rw [stem_of_pos ht]; rfl
  · have : t = 0 := Subtype.ext (le_antisymm (not_lt.1 ht) t.property.1)
    subst this
    rw [stem_zero, h0, stem_zero]; rfl

theorem toFun_loop (φ : I ≃ₜ I) (t : I) : toFun φ (loop t) = loop t := by
  unfold loop; split_ifs <;> rfl

theorem continuous_toFun (φ : I ≃ₜ I) (h0 : φ 0 = 0) : Continuous (toFun φ) := by
  rw [continuous_iff]
  refine ⟨?_, ?_⟩
  · have : toFun φ ∘ loop = loop := funext (toFun_loop φ)
    rw [this]; exact continuous_loop
  · have : toFun φ ∘ stem = stem ∘ φ := funext (toFun_stem φ h0)
    rw [this]; exact continuous_stem.comp φ.continuous

theorem toFun_toFun (φ ψ : I ≃ₜ I) (h0 : φ 0 = 0) (hψ : ∀ t, ψ (φ t) = t) (x : Tadpole) :
    toFun ψ (toFun φ x) = x := by
  cases x with
  | branch => rfl
  | loopPt r => rfl
  | stemPt r =>
    change toFun ψ (stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)) = _
    have hψ0 : ψ 0 = 0 := by simpa [h0] using hψ 0
    rw [toFun_stem ψ hψ0, hψ, stem_of_pos r.property.1]

/-- The autohomeomorphism of the tadpole reparametrizing the stem by a `0`-fixing `φ`. -/
def homeo (φ : I ≃ₜ I) (h0 : φ 0 = 0) : Tadpole ≃ₜ Tadpole where
  toFun := toFun φ
  invFun := toFun φ.symm
  left_inv := toFun_toFun φ φ.symm h0 φ.symm_apply_apply
  right_inv := toFun_toFun φ.symm φ (by rw [Homeomorph.symm_apply_eq, h0]) φ.apply_symm_apply
  continuous_toFun := continuous_toFun φ h0
  continuous_invFun := continuous_toFun φ.symm (by rw [Homeomorph.symm_apply_eq, h0])

theorem homeo_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) : homeo φ h0 (stem t) = stem (φ t) :=
  toFun_stem φ h0 t

theorem homeo_iterate_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) (n : ℕ) :
    (homeo φ h0 : Tadpole → Tadpole)^[n] (stem t) = stem ((φ : I → I)^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, homeo_stem, iterate_succ_apply']

theorem stem_injOn {s t : I} (hs : 0 < s.val) (ht : 0 < t.val) (h : stem s = stem t) : s = t := by
  rw [stem_of_pos hs, stem_of_pos ht] at h
  injection h with h
  have hv := congrArg Subtype.val h
  exact Subtype.ext hv

end TadpoleSlide

/-- The tadpole does not have a countable homeomorphism group. -/
theorem tadpole_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup Tadpole := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun r : Ioo (0 : ℝ) 1 ↦ TadpoleSlide.homeo (intervalMidHomeo r) (intervalMidHomeo_zero r))
    fun r s hrs ↦ ?_
  have h := congrArg (fun k : Tadpole ≃ₜ Tadpole ↦ k (Tadpole.stem halfI)) hrs
  simp only [TadpoleSlide.homeo_stem] at h
  rw [halfI, intervalMidHomeo_half, intervalMidHomeo_half] at h
  have h' := TadpoleSlide.stem_injOn r.property.1 s.property.1 h
  have hv := congrArg Subtype.val h'
  exact Subtype.ext hv

/-- The tadpole does not have a torsion homeomorphism group. -/
theorem tadpole_not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Tadpole := by
  refine not_torsionHomeomorphismGroup_of (TadpoleSlide.homeo quarterHomeo quarterHomeo_zero)
    (Tadpole.stem halfI) fun n hn h ↦ quarterHomeo_iterate_half_ne hn ?_
  rw [TadpoleSlide.homeo_iterate_stem] at h
  refine TadpoleSlide.stem_injOn ?_ (by norm_num [halfI]) h
  rw [quarterHomeo_iterate_half]
  positivity

/-! ### The K-topology -/

namespace KHinge


/-- The map of `ℝ` that is the identity on `(-∞, a]` and multiplies distances by `c` on
`[a, ∞)`. -/
def hinge (a c x : ℝ) : ℝ := min x a + c * max (x - a) 0

theorem hinge_of_le {a c x : ℝ} (hx : x ≤ a) : hinge a c x = x := by
  simp [hinge, hx, sub_nonpos.2 hx]

theorem hinge_of_ge {a c x : ℝ} (hx : a ≤ x) : hinge a c x = a + c * (x - a) := by
  simp [hinge, hx, sub_nonneg.2 hx]

theorem hinge_hinge {a c : ℝ} (hc : 0 < c) (x : ℝ) : hinge a c⁻¹ (hinge a c x) = x := by
  rcases le_total x a with hx | hx
  · rw [hinge_of_le hx, hinge_of_le hx]
  · rw [hinge_of_ge hx, hinge_of_ge (le_add_of_nonneg_right (mul_nonneg hc.le (sub_nonneg.2 hx)))]
    field_simp
    ring

theorem continuous_hinge (a c : ℝ) : Continuous (hinge a c) :=
  (continuous_id.min continuous_const).add
    (continuous_const.mul ((continuous_id.sub continuous_const).max continuous_const))

theorem le_one_of_mem_kSet {x : ℝ} (hx : x ∈ KTopology.kSet) : x ≤ 1 := by
  obtain ⟨n, rfl⟩ := hx
  exact inv_le_one_of_one_le₀ (by linarith [n.cast_nonneg (α := ℝ)])

/-- A map of `KTopology` given by a map of `ℝ` fixing `K` pointwise, after a homeomorphism of `ℝ`
whose inverse fixes `K` pointwise, is continuous. -/
theorem continuous_conj (h : ℝ ≃ₜ ℝ) (hK : ∀ x ∈ KTopology.kSet, h.symm x = x) :
    Continuous (fun y : KTopology ↦ KTopology.toReal.symm (h (KTopology.toReal y))) := by
  rw [continuous_def]
  intro s hs
  obtain ⟨U, hU, B, hB, rfl⟩ := KTopology.isOpen_iff.1 hs
  refine KTopology.isOpen_iff.2 ⟨h ⁻¹' U, hU.preimage h.continuous, h ⁻¹' B, fun x hx ↦ ?_, rfl⟩
  have hx' : h x ∈ KTopology.kSet := hB hx
  have := hK _ hx'
  rw [h.symm_apply_apply] at this
  rw [this]; exact hx'

/-- The autohomeomorphism of `KTopology` given by `hinge a c`, for `1 ≤ a` and `0 < c`. -/
def homeo (a c : ℝ) (ha : 1 ≤ a) (hc : 0 < c) : KTopology ≃ₜ KTopology where
  toFun y := KTopology.toReal.symm (hinge a c (KTopology.toReal y))
  invFun y := KTopology.toReal.symm (hinge a c⁻¹ (KTopology.toReal y))
  left_inv y := hinge_hinge hc (KTopology.toReal y)
  right_inv y := by
    have := hinge_hinge (inv_pos.2 hc) (a := a) (KTopology.toReal y)
    rw [inv_inv] at this
    exact this
  continuous_toFun := by
    let h : ℝ ≃ₜ ℝ :=
      { toFun := hinge a c, invFun := hinge a c⁻¹, left_inv := hinge_hinge hc
        right_inv := fun x ↦ by simpa using hinge_hinge (inv_pos.2 hc) x
        continuous_toFun := continuous_hinge a c, continuous_invFun := continuous_hinge a c⁻¹ }
    exact continuous_conj h fun x hx ↦ hinge_of_le ((le_one_of_mem_kSet hx).trans ha)
  continuous_invFun := by
    let h : ℝ ≃ₜ ℝ :=
      { toFun := hinge a c⁻¹, invFun := hinge a c
        left_inv := fun x ↦ by simpa using hinge_hinge (inv_pos.2 hc) x
        right_inv := hinge_hinge hc
        continuous_toFun := continuous_hinge a c⁻¹, continuous_invFun := continuous_hinge a c }
    exact continuous_conj h fun x hx ↦ hinge_of_le ((le_one_of_mem_kSet hx).trans ha)

theorem toReal_homeo (a c : ℝ) (ha : 1 ≤ a) (hc : 0 < c) (y : KTopology) :
    KTopology.toReal (homeo a c ha hc y) = hinge a c (KTopology.toReal y) := rfl

end KHinge

/-- The K-topology does not have a countable homeomorphism group. -/
theorem kTopology_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup KTopology := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun c : ℝ ↦ KHinge.homeo 2 (Real.exp c) (by norm_num) (Real.exp_pos c))
    fun c d hcd ↦ Real.exp_injective ?_
  have h : KHinge.hinge 2 (Real.exp c) 3 = KHinge.hinge 2 (Real.exp d) 3 :=
    congrArg (fun k : KTopology ≃ₜ KTopology ↦ KTopology.toReal (k (KTopology.toReal.symm 3))) hcd
  rw [KHinge.hinge_of_ge (by norm_num), KHinge.hinge_of_ge (by norm_num)] at h
  linarith

/-- The K-topology does not have an abelian homeomorphism group. -/
theorem kTopology_not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup KTopology := by
  intro hab
  have h : KHinge.hinge 2 2 (KHinge.hinge 1 2 2) = KHinge.hinge 1 2 (KHinge.hinge 2 2 2) :=
    congrArg (fun k : KTopology ≃ₜ KTopology ↦ KTopology.toReal (k (KTopology.toReal.symm 2)))
      (hab.out (KHinge.homeo 1 2 le_rfl two_pos) (KHinge.homeo 2 2 (by norm_num) two_pos))
  norm_num [KHinge.hinge] at h

/-! ### The long ray -/

namespace LongRaySlide

/-- The order automorphism `t ↦ t ^ s` of `[0, 1)`, for `s > 0`. -/
def icoPow (s : ℝ) (hs : 0 < s) : Ico (0 : ℝ) 1 ≃o Ico (0 : ℝ) 1 where
  toFun t := ⟨t.val ^ s, Real.rpow_nonneg t.property.1 s,
    Real.rpow_lt_one t.property.1 t.property.2 hs⟩
  invFun t := ⟨t.val ^ s⁻¹, Real.rpow_nonneg t.property.1 _,
    Real.rpow_lt_one t.property.1 t.property.2 (inv_pos.2 hs)⟩
  left_inv t := Subtype.ext (Real.rpow_rpow_inv t.property.1 hs.ne')
  right_inv t := Subtype.ext (Real.rpow_inv_rpow t.property.1 hs.ne')
  map_rel_iff' {t u} := Real.rpow_le_rpow_iff t.property.1 u.property.1 hs

/-- Apply an order automorphism of `[0, 1)` in every segment of the long ray. -/
def lexMap (e : Ico (0 : ℝ) 1 ≃o Ico (0 : ℝ) 1) : LongRay ≃o LongRay where
  toFun x := toLex ((ofLex x).1, e (ofLex x).2)
  invFun x := toLex ((ofLex x).1, e.symm (ofLex x).2)
  left_inv x := by simp
  right_inv x := by simp
  map_rel_iff' {x y} := by simp [Prod.Lex.le_iff]

end LongRaySlide

/-- The long ray does not have a countable homeomorphism group. -/
theorem longRay_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup LongRay := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun c : ℝ ↦
      (LongRaySlide.lexMap (LongRaySlide.icoPow (Real.exp c) (Real.exp_pos c))).toHomeomorph)
    fun c d hcd ↦ Real.exp_injective ?_
  let x : LongRay := toLex ((ofLex (⊥ : LongRay)).1, icoHalf)
  have h := congrArg (fun k : LongRay ≃ₜ LongRay ↦ ((ofLex (k x)).2 : ℝ)) hcd
  change (1 / 2 : ℝ) ^ Real.exp c = (1 / 2 : ℝ) ^ Real.exp d at h
  exact (Real.rpow_right_inj (by norm_num) (by norm_num)).1 h

/-! ### The metric fan -/

namespace FanPerm

open MetricFan

open scoped Classical in
/-- Permute the points of the first spine of the metric fan by `p`, fixing everything else. -/
def toFun (p : Equiv.Perm ℕ) (x : MetricFan) : MetricFan :=
  if h : ∃ n, x = pt 0 n then pt 0 (p h.choose) else x

theorem toFun_pt_zero (p : Equiv.Perm ℕ) (n : ℕ) : toFun p (pt 0 n) = pt 0 (p n) := by
  have h : ∃ k, pt 0 n = pt 0 k := ⟨n, rfl⟩
  have hk := (pt_inj.1 h.choose_spec).2
  rw [toFun, dite_eq_left_of_eq_true (eq_true h)]
  exact congrArg (fun k ↦ pt 0 (p k)) hk.symm

theorem toFun_of_ne (p : Equiv.Perm ℕ) {x : MetricFan} (hx : ∀ n, x ≠ pt 0 n) :
    toFun p x = x :=
  by rw [toFun, dite_eq_right_of_eq_false (eq_false (not_exists.2 hx))]

theorem toFun_vertex (p : Equiv.Perm ℕ) : toFun p vertex = vertex :=
  toFun_of_ne p fun n h ↦ pt_ne_vertex 0 n h.symm

theorem toFun_pt_of_ne (p : Equiv.Perm ℕ) {m : ℕ} (hm : m ≠ 0) (n : ℕ) :
    toFun p (pt m n) = pt m n :=
  toFun_of_ne p fun _ h ↦ hm (pt_inj.1 h).1

theorem toFun_toFun (p : Equiv.Perm ℕ) (x : MetricFan) : toFun p.symm (toFun p x) = x := by
  rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
  · rw [toFun_vertex, toFun_vertex]
  · rcases eq_or_ne m 0 with rfl | hm
    · rw [toFun_pt_zero, toFun_pt_zero, Equiv.symm_apply_apply]
    · rw [toFun_pt_of_ne p hm, toFun_pt_of_ne _ hm]

theorem continuous_toFun (p : Equiv.Perm ℕ) : Continuous (toFun p) := by
  rw [continuous_def]
  intro s hs
  rw [isOpen_iff] at hs ⊢
  intro hv
  rw [mem_preimage, toFun_vertex] at hv
  obtain ⟨N, hN⟩ := hs hv
  refine ⟨N + 1, fun m n hm ↦ ?_⟩
  rw [mem_preimage, toFun_pt_of_ne p (by omega)]
  exact hN m n (by omega)

/-- The autohomeomorphism of the metric fan permuting the first spine by `p`. -/
def homeo (p : Equiv.Perm ℕ) : MetricFan ≃ₜ MetricFan where
  toFun := toFun p
  invFun := toFun p.symm
  left_inv := toFun_toFun p
  right_inv x := by simpa using toFun_toFun p.symm x
  continuous_toFun := continuous_toFun p
  continuous_invFun := continuous_toFun p.symm

theorem homeo_iterate_pt_zero (p : Equiv.Perm ℕ) (n k : ℕ) :
    (homeo p : MetricFan → MetricFan)^[n] (pt 0 k) = pt 0 ((p : ℕ → ℕ)^[n] k) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply', ih, iterate_succ_apply']
    exact toFun_pt_zero p _

/-- The permutation of `ℕ` corresponding to `n ↦ n + 1` on `ℤ`. -/
def shift : Equiv.Perm ℕ :=
  (Equiv.intEquivNat.symm.trans (Equiv.addRight (1 : ℤ))).trans Equiv.intEquivNat

theorem shift_apply (k : ℕ) :
    Equiv.intEquivNat.symm (shift k) = Equiv.intEquivNat.symm k + 1 := by
  simp [shift]

theorem shift_iterate (n k : ℕ) :
    Equiv.intEquivNat.symm ((shift : ℕ → ℕ)^[n] k) = Equiv.intEquivNat.symm k + n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply', shift_apply, ih]
    push_cast; ring

end FanPerm

/-- The metric fan does not have a finite homeomorphism group. -/
theorem metricFan_not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MetricFan := by
  refine not_finiteHomeomorphismGroup_of_injective
    (fun n : ℕ ↦ FanPerm.homeo (Equiv.swap 0 (n + 1))) fun n k hnk ↦ ?_
  have h := congrArg (fun f : MetricFan ≃ₜ MetricFan ↦ f (MetricFan.pt 0 0)) hnk
  change FanPerm.toFun (Equiv.swap 0 (n + 1)) (MetricFan.pt 0 0) =
    FanPerm.toFun (Equiv.swap 0 (k + 1)) (MetricFan.pt 0 0) at h
  rw [FanPerm.toFun_pt_zero, FanPerm.toFun_pt_zero, MetricFan.pt_inj] at h
  simpa using h.2

/-- The metric fan does not have a torsion homeomorphism group. -/
theorem metricFan_not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup MetricFan := by
  refine not_torsionHomeomorphismGroup_of (FanPerm.homeo FanPerm.shift) (MetricFan.pt 0 0)
    fun n hn h ↦ ?_
  rw [FanPerm.homeo_iterate_pt_zero, MetricFan.pt_inj] at h
  have := FanPerm.shift_iterate n 0
  rw [h.2] at this
  omega

end TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms
