/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# The unreduced suspension

For a nonempty base, collapse the two ends of a cylinder to distinct poles. Their open
complements are contractible, and their intersection deformation retracts onto the equator.
The open-cover theorems give simple connectivity for a path-connected base and the
suspension isomorphism in positive degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology Filter Function
open scoped unitInterval

namespace TopologyByExample

universe u

/-- Two points of the cylinder represent the same suspension point when they are equal
or lie on the same end. -/
@[expose] def suspensionSetoid (X : Type u) : Setoid (X × Icc (-1 : ℝ) 1) where
  r a b := a.2 = b.2 ∧ (a.1 = b.1 ∨ (a.2 : ℝ) = -1 ∨ (a.2 : ℝ) = 1)
  iseqv := by
    refine ⟨fun _ ↦ ⟨rfl, Or.inl rfl⟩, ?_, ?_⟩
    · rintro a b ⟨h, h'⟩
      exact ⟨h.symm, h'.imp Eq.symm (by rw [h]; exact id)⟩
    · rintro a b c ⟨hab, hx⟩ ⟨hbc, hy⟩
      refine ⟨hab.trans hbc, ?_⟩
      rcases hx with h | h
      · rw [hab, h]
        exact hy
      · exact Or.inr h

/-- The suspension, formed by collapsing each end of the cylinder over `X` separately. -/
@[expose] def Suspension (X : Type u) := Quotient (suspensionSetoid X)

namespace Suspension

variable {X : Type u}

local notation "J" => Icc (-1 : ℝ) 1

/-- Projection from the cylinder. -/
@[expose] def mk (p : X × J) : Suspension X := Quotient.mk (suspensionSetoid X) p

theorem mk_eq_iff {p q : X × J} :
    mk p = mk q ↔ p.2 = q.2 ∧ (p.1 = q.1 ∨ (p.2 : ℝ) = -1 ∨ (p.2 : ℝ) = 1) :=
  Quotient.eq

/-- Signed height, equal to `±1` at the poles. -/
@[expose] def height (z : Suspension X) : J :=
  Quotient.lift (s := suspensionSetoid X) Prod.snd (fun _ _ h ↦ h.1) z

@[simp] theorem height_mk (p : X × J) : height (mk p) = p.2 := rfl

/-- The base coordinate, chosen arbitrarily at the poles. -/
@[expose] def base (z : Suspension X) : X := (Quotient.out (s := suspensionSetoid X) z).1

@[simp] theorem mk_base_height (z : Suspension X) : mk (base z, height z) = z := by
  let p := Quotient.out (s := suspensionSetoid X) z
  have hp : mk p = z := Quotient.out_eq _
  have ht : height z = p.2 := (congrArg height hp).symm
  rw [ht]
  exact hp

theorem base_mk (p : X × J) (hl : (p.2 : ℝ) ≠ -1) (hr : (p.2 : ℝ) ≠ 1) :
    base (mk p) = p.1 := by
  exact ((mk_eq_iff.mp (mk_base_height (mk p))).2).resolve_right (not_or.mpr ⟨hl, hr⟩)

variable [TopologicalSpace X]

instance : TopologicalSpace (Suspension X) :=
  inferInstanceAs (TopologicalSpace (Quotient (suspensionSetoid X)))

instance [CompactSpace X] : CompactSpace (Suspension X) :=
  inferInstanceAs (CompactSpace (Quotient (suspensionSetoid X)))

theorem quotient_mk : IsQuotientMap (mk (X := X)) :=
  isQuotientMap_quotient_mk' (s := suspensionSetoid X)

@[fun_prop] theorem continuous_mk : Continuous (mk (X := X)) := quotient_mk.continuous

@[fun_prop] theorem continuous_height : Continuous (height (X := X)) :=
  quotient_mk.continuous_iff.mpr continuous_snd

/-- The complement of the level at height `-a`, a pole when `a = ±1`. -/
@[expose] def cap (a : ℝ) : Set (Suspension X) := {z | (height z : ℝ) ≠ -a}

theorem isOpen_cap (a : ℝ) : IsOpen (cap (X := X) a) :=
  isOpen_ne_fun (continuous_subtypeVal.comp continuous_height) continuous_const

omit [TopologicalSpace X] in
theorem cap_cover : cap (X := X) 1 ∪ cap (-1) = univ := by
  ext z
  simp only [mem_union, cap, mem_ofPred_eq, neg_neg, mem_univ, iff_true]
  by_cases h : (height z : ℝ) = -1
  · exact Or.inr (by rw [h]; norm_num)
  · exact Or.inl h

omit [TopologicalSpace X] in
theorem mem_inter {z : Suspension X} :
    z ∈ cap 1 ∩ cap (-1) ↔ (height z : ℝ) ≠ -1 ∧ (height z : ℝ) ≠ 1 := by
  simp only [mem_inter_iff, cap, mem_ofPred_eq, neg_neg]

theorem continuousOn_base :
    ContinuousOn (base (X := X)) (cap 1 ∩ cap (-1)) := by
  apply (quotient_mk.continuousOn_isOpen_iff ((isOpen_cap 1).inter (isOpen_cap (-1)))).mpr
  apply continuous_fst.continuousOn.congr
  intro p hp
  exact base_mk p (mem_inter.mp hp).1 (mem_inter.mp hp).2

instance [T2Space X] : T2Space (Suspension X) := by
  refine t2Space_iff_disjoint_nhds.mpr fun z w hzw ↦ ?_
  by_cases h : height z = height w
  · have hn : base z ≠ base w ∧ (height z : ℝ) ≠ -1 ∧ (height z : ℝ) ≠ 1 := by
      have h' : ¬(base z = base w ∨ (height z : ℝ) = -1 ∨ (height z : ℝ) = 1) := by
        intro he
        exact hzw (by simpa only [mk_base_height] using
          (mk_eq_iff (p := (base z, height z)) (q := (base w, height w))).mpr ⟨h, he⟩)
      exact (not_or.mp h').imp_right not_or.mp
    have ho := (isOpen_cap (X := X) 1).inter (isOpen_cap (-1))
    have hz := continuousOn_base.continuousAt (ho.mem_nhds (mem_inter.mpr hn.2))
    have hw := continuousOn_base.continuousAt (ho.mem_nhds
      (mem_inter.mpr (show (height w : ℝ) ≠ -1 ∧ (height w : ℝ) ≠ 1 by rw [← h]; exact hn.2)))
    exact Tendsto.disjoint hz (disjoint_nhds_nhds.mpr hn.1) hw
  · exact Tendsto.disjoint continuous_height.continuousAt (disjoint_nhds_nhds.mpr h)
      continuous_height.continuousAt

private def blend (t : I) (u v : J) : J :=
  ⟨(1 - (t : ℝ)) * u + t * v,
    (convex_Icc (𝕜 := ℝ) (-1 : ℝ) 1) u.property v.property (sub_nonneg.mpr t.property.2)
      t.property.1 (sub_add_cancel _ _)⟩

@[fun_prop]
private theorem continuous_blend {Y : Type*} [TopologicalSpace Y]
    {t : Y → I} {u v : Y → J} (ht : Continuous t) (hu : Continuous u) (hv : Continuous v) :
    Continuous (fun y ↦ blend (t y) (u y) (v y)) := by
  unfold blend
  fun_prop

private theorem blend_zero (u v : J) : blend 0 u v = u := by
  apply Subtype.ext
  simp [blend]

private theorem blend_one (u v : J) : blend 1 u v = v := by
  apply Subtype.ext
  simp [blend]

private theorem blend_self (t : I) (u : J) : blend t u u = u := by
  apply Subtype.ext
  change (1 - (t : ℝ)) * u + t * u = _
  ring

private theorem blend_ne {a : ℝ} (ha : a = -1 ∨ a = 1) (t : I) {u v : J}
    (hu : (u : ℝ) ≠ a) (hv : (v : ℝ) ≠ a) : (blend t u v : ℝ) ≠ a := by
  have h := t.property
  change (1 - (t : ℝ)) * u + t * v ≠ a
  rcases ha with rfl | rfl
  · have hv' := lt_of_le_of_ne v.property.1 (Ne.symm hv)
    by_cases ht : (t : ℝ) = 0
    · simpa [ht] using hu
    · have hp := mul_pos (lt_of_le_of_ne h.1 (Ne.symm ht)) (sub_pos.mpr hv')
      exact ne_of_gt (by nlinarith [mul_nonneg (sub_nonneg.mpr h.2) (sub_nonneg.mpr u.property.1)])
  · have hv' := lt_of_le_of_ne v.property.2 hv
    by_cases ht : (t : ℝ) = 0
    · simpa [ht] using hu
    · have hp := mul_pos (lt_of_le_of_ne h.1 (Ne.symm ht)) (sub_pos.mpr hv')
      exact ne_of_lt (by nlinarith [mul_nonneg (sub_nonneg.mpr h.2) (sub_nonneg.mpr u.property.2)])

omit [TopologicalSpace X] in
private theorem contraction_eq (a : J) (ha : (a : ℝ) = -1 ∨ (a : ℝ) = 1) (t : I)
    (p : X × J) (hp : (p.2 : ℝ) ≠ -(a : ℝ)) :
    mk (base (mk p), blend t p.2 a) = mk (p.1, blend t p.2 a) := by
  refine mk_eq_iff.mpr ⟨rfl, ?_⟩
  by_cases h : p.2 = a
  · rw [h, blend_self]
    exact Or.inr ha
  · left
    have h' : (p.2 : ℝ) ≠ (a : ℝ) := fun e ↦ h (Subtype.ext e)
    rcases ha with ha | ha
    · rw [ha, neg_neg] at hp
      rw [ha] at h'
      exact base_mk p h' hp
    · rw [ha] at hp h'
      exact base_mk p hp h'

/-- The complement of each pole contracts onto the other pole. -/
theorem contractible_cap [Nonempty X] (a : J) (ha : (a : ℝ) = -1 ∨ (a : ℝ) = 1) :
    ContractibleSpace (cap (X := X) a) := by
  have hne : (a : ℝ) ≠ -(a : ℝ) := by rcases ha with h | h <;> rw [h] <;> norm_num
  have hneg : -(a : ℝ) = -1 ∨ -(a : ℝ) = 1 := by
    rcases ha with h | h <;> rw [h] <;> norm_num
  let x : X := Classical.arbitrary _
  let H : I × cap (X := X) a → cap (X := X) a :=
    fun p ↦ ⟨mk (base p.2.val, blend p.1 (height p.2.val) a),
      blend_ne hneg p.1 p.2.property hne⟩
  have hc : Continuous H := by
    apply (quotient_mk.restrictPreimage_isOpen (isOpen_cap a)).continuous_lift_prod_right
    apply Continuous.subtype_mk
    let f := fun p : I × (mk (X := X) ⁻¹' cap (a : ℝ)) ↦
      mk (p.2.val.1, blend p.1 p.2.val.2 a)
    have hf : Continuous f := by unfold f; fun_prop
    refine hf.congr (fun p ↦ ?_)
    exact (contraction_eq a ha p.1 p.2.val p.2.property).symm
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨mk (x, a), hne⟩, ⟨⟨⟨H, hc⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩⟩
  · apply Subtype.ext
    change mk (base z.val, blend 0 (height z.val) a) = z.val
    rw [blend_zero, mk_base_height]
  · apply Subtype.ext
    change mk (base z.val, blend 1 (height z.val) a) = mk (x, a)
    rw [blend_one]
    exact mk_eq_iff.mpr ⟨rfl, Or.inr ha⟩

private def middle : J := ⟨0, by norm_num⟩

/-- Projection from the open cylinder and inclusion of the equator form a homotopy equivalence. -/
def interEquiv : ContinuousMap.HomotopyEquiv (cap (X := X) 1 ∩ cap (-1) : Set _) X where
  toFun := ⟨fun z ↦ base z.val, continuousOn_base.comp_continuous continuous_subtypeVal
    (fun z ↦ z.property)⟩
  invFun := ⟨fun x ↦ ⟨mk (x, middle), mem_inter.mpr (by norm_num [middle])⟩,
    by fun_prop⟩
  left_inv := by
    let H : I × (cap (X := X) 1 ∩ cap (-1) : Set _) → (cap (X := X) 1 ∩ cap (-1) : Set _) :=
      fun p ↦ ⟨mk (base p.2.val, blend p.1 middle (height p.2.val)), mem_inter.mpr
        ⟨blend_ne (Or.inl rfl) p.1 (by norm_num [middle]) (mem_inter.mp p.2.property).1,
          blend_ne (Or.inr rfl) p.1 (by norm_num [middle]) (mem_inter.mp p.2.property).2⟩⟩
    have hb : Continuous fun p : I × (cap (X := X) 1 ∩ cap (-1) : Set _) ↦ base p.2.val :=
      continuousOn_base.comp_continuous (by fun_prop) (fun p ↦ p.2.property)
    refine ⟨⟨⟨H, by unfold H; fun_prop⟩, fun z ↦ ?_, fun z ↦ ?_⟩⟩
    · apply Subtype.ext
      change mk (base z.val, blend 0 middle (height z.val)) = mk (base z.val, middle)
      rw [blend_zero]
    · apply Subtype.ext
      change mk (base z.val, blend 1 middle (height z.val)) = z.val
      rw [blend_one, mk_base_height]
  right_inv := by
    convert ContinuousMap.Homotopic.refl (ContinuousMap.id X) using 1
    ext x
    exact base_mk (x, middle) (by norm_num [middle]) (by norm_num [middle])

private theorem cap_pos [Nonempty X] : ContractibleSpace (cap (X := X) 1) :=
  contractible_cap ⟨1, by norm_num⟩ (Or.inr rfl)

private theorem cap_neg [Nonempty X] : ContractibleSpace (cap (X := X) (-1)) :=
  contractible_cap ⟨-1, by norm_num⟩ (Or.inl rfl)

/-- The suspension of a path-connected space is simply connected. -/
theorem simplyConnected [PathConnectedSpace X] : SimplyConnectedSpace (Suspension X) := by
  have := cap_pos (X := X)
  have := cap_neg (X := X)
  have := pathConnectedSpace_of_homotopyEquiv (interEquiv (X := X))
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (isOpen_cap 1) (isOpen_cap (-1)) cap_cover

/-- The suspension shifts singular homology up one degree in all positive degrees. -/
def homologyEquiv (R : Type) [CommRing R] [Nonempty X] {n : ℕ} (hn : 1 ≤ n) :
    SingularHomology R (Suspension X) (n + 1) ≃ₗ[R] SingularHomology R X n := by
  have := cap_pos (X := X)
  have := cap_neg (X := X)
  exact (mayerVietorisIsoOfContractibleCover R (isOpen_cap 1) (isOpen_cap (-1))
    cap_cover hn).trans (homotopyEquivSingularHomologyEquiv R interEquiv n)

end Suspension

end TopologyByExample
