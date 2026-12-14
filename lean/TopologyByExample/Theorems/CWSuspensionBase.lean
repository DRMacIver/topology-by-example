/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Theorems.CWComplexOperators

/-!
# The unreduced suspension of a compact Hausdorff space

A concrete model in a product of lines identifies the two end slices
separately. Its open middle is a product, and deleting either pole leaves
a contractible subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Multiply the evaluation embedding by a function vanishing at both poles. -/
def suspensionMap (p : X × I) : I × (C(X, ℝ) → ℝ) :=
  (p.2, fun f ↦ (p.2 : ℝ) * (1 - (p.2 : ℝ)) * f p.1)

/-- Collapse the top and bottom of the cylinder separately. -/
abbrev CWSuspension (X : Type*) [TopologicalSpace X] := ↥(range (suspensionMap (X := X)))

namespace CWSuspension

/-- Parametrisation of the suspension by the cylinder. -/
def q (p : X × I) : CWSuspension X := ⟨suspensionMap p, p, rfl⟩

/-- Height in the unit interval. -/
def ht (z : CWSuspension X) := z.val.1

@[simp] theorem ht_q (p : X × I) : ht (q p) = p.2 := rfl

@[fun_prop] theorem continuous_q : Continuous (q (X := X)) := by
  unfold q suspensionMap
  fun_prop

@[fun_prop] theorem continuous_ht : Continuous (ht (X := X)) :=
  continuous_fst.comp continuous_subtypeVal

theorem onto : Function.Surjective (q (X := X)) := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

instance [CompactSpace X] : CompactSpace (CWSuspension X) :=
  Function.Surjective.compactSpace continuous_q onto

instance [Nonempty X] : Nonempty (CWSuspension X) := ⟨q (Classical.arbitrary X, 0)⟩

theorem bottom (x y : X) : q (x, 0) = q (y, 0) := by
  apply Subtype.ext
  simp [q, suspensionMap]

theorem top (x y : X) : q (x, 1) = q (y, 1) := by
  apply Subtype.ext
  simp [q, suspensionMap]

variable [CompactSpace X] [T2Space X]

theorem eq_iff (x y : X) (t u : I) : q (x, t) = q (y, u) ↔
    t = u ∧ (t = 0 ∨ t = 1 ∨ x = y) := by
  constructor
  · intro he
    have ht' : t = u := congrArg ht he
    subst u
    refine ⟨rfl, or_iff_not_imp_left.mpr fun h0 ↦ or_iff_not_imp_left.mpr fun h1 ↦ ?_⟩
    by_contra hn
    obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (X := X) (x := x)) (isClosed_singleton (x := y))
      (by simpa using hn)
    have hx : f x = 0 := hf rfl
    have hy : f y = 1 := hg rfl
    have a : (t : ℝ) ≠ 0 := fun h ↦ h0 (Subtype.ext h)
    have b : (1 : ℝ) - t ≠ 0 := sub_ne_zero.mpr fun h ↦ h1 (Subtype.ext h.symm)
    have hh := congrArg (fun z : CWSuspension X ↦ z.val.2 f) he
    simp [q, suspensionMap, hx, hy, a, b] at hh
  rintro ⟨rfl, rfl | rfl | rfl⟩
  · exact bottom _ _
  · exact top _ _
  · rfl

omit [T2Space X] in
theorem quotient : IsQuotientMap (q (X := X)) :=
  IsQuotientMap.of_surjective_continuous onto continuous_q


/-- A representative on the cylinder. -/
def base (z : CWSuspension X) : X := (onto z).choose.1

omit [CompactSpace X] [T2Space X] in
theorem base_spec (z : CWSuspension X) : q (base z, ht z) = z := by
  have h := (onto z).choose_spec
  rw [show ht z = (onto z).choose.2 from (congrArg ht h).symm]
  exact h

theorem base_q {x : X} {t : I} (h0 : t ≠ 0) (h1 : t ≠ 1) : base (q (x,t)) = x :=
  (((eq_iff _ _ t t).mp (base_spec (q (x,t)))).2.resolve_left h0).resolve_left h1

/-- The complement of a horizontal slice. -/
def away (a : I) : Set (CWSuspension X) := {z | ht z ≠ a}

omit [CompactSpace X] [T2Space X] in
theorem open_away (a : I) : IsOpen (away (X := X) a) :=
  isOpen_ne_fun continuous_ht continuous_const

private theorem shrink [Nonempty X] (a b : I) (hne : b ≠ a) (hb : b = 0 ∨ b = 1)
    (hab : ∀ t : I, t ≠ a → t ≠ b → t ≠ 0 ∧ t ≠ 1)
    (f : I × I → I) (hf : Continuous f) (ha : ∀ s t, t ≠ a → f (s,t) ≠ a)
    (hfix : ∀ s, f (s,b) = b) (h0 : ∀ t, f (0,t) = t) (h1 : ∀ t, f (1,t) = b) :
    ContractibleSpace (away (X := X) a) := by
  let x := Classical.arbitrary X
  have hp : ∀ y z : X, q (y,b) = q (z,b) := fun y z ↦
    (eq_iff _ _ _ _).mpr ⟨rfl, hb.imp_right Or.inl⟩
  let U := away (X := X) a
  let F : I × U → U := fun p ↦
    ⟨q (base p.2.val, f (p.1, ht p.2.val)), ha _ _ p.2.property⟩
  have hc : Continuous F := by
    apply (quotient.restrictPreimage_isOpen (open_away a)).continuous_lift_prod_right
    apply Continuous.subtype_mk
    have he : (fun p : I × (q ⁻¹' U) ↦
        q (base (q p.2.val), f (p.1, ht (q p.2.val)))) =
        fun p ↦ q (p.2.val.1, f (p.1, p.2.val.2)) := by
      funext p
      obtain ⟨s, ⟨⟨y,t⟩, ht'⟩⟩ := p
      change q (base (q (y,t)), f (s,t)) = q (y,f (s,t))
      by_cases h : t = b
      · rw [h, hfix]; exact hp _ _
      · obtain ⟨hu,hv⟩ := hab t ht' h
        rw [base_q hu hv]
    change Continuous (fun p : I × (q ⁻¹' U) ↦ q (base (q p.2.val), f (p.1, ht (q p.2.val))))
    rw [he]
    fun_prop
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨q (x,b), hne⟩, ⟨{
    toFun := F
    continuous_toFun := hc
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro z
    exact Subtype.ext (by change q (base z.val, f (0, ht z.val)) = z.val; rw [h0, base_spec])
  · intro z
    apply Subtype.ext
    simp only [F, h1]
    exact hp _ _


open unitInterval

private theorem mul_ne_one (s t : I) (h : t ≠ 1) : s * t ≠ 1 := by
  intro he
  exact h (le_antisymm t.prop.2 (he ▸ unitInterval.mul_le_right (x := s) (y := t)))

theorem lower_contractible [Nonempty X] : ContractibleSpace (away (X := X) 1) :=
  shrink 1 0 zero_ne_one (.inl rfl) (fun _ u v ↦ ⟨v,u⟩)
    (fun p ↦ σ p.1 * p.2) (by fun_prop)
    (fun _ _ h ↦ mul_ne_one _ _ h) (by simp) (by simp) (by simp)

theorem upper_contractible [Nonempty X] : ContractibleSpace (away (X := X) 0) :=
  shrink 0 1 one_ne_zero (.inr rfl) (fun _ u v ↦ ⟨u,v⟩)
    (fun p ↦ σ (σ p.1 * σ p.2)) (by fun_prop)
    (fun _ _ h he ↦ mul_ne_one _ _ (mt symm_eq_one.mp h) (symm_eq_zero.mp he))
    (by simp) (by simp) (by simp)

omit [CompactSpace X] [T2Space X] in
theorem cover : away (X := X) 1 ∪ away 0 = univ := by
  apply eq_univ_of_forall
  intro z
  change ht z ≠ 1 ∨ ht z ≠ 0
  by_cases h : ht z = 1 <;> simp [h]

theorem continuous_base : Continuous (fun z : (away (X := X) 1 ∩ away 0 :
    Set (CWSuspension X)) ↦ base z.val) := by
  let U : Set (CWSuspension X) := away 1 ∩ away 0
  apply (quotient.restrictPreimage_isOpen ((open_away 1).inter (open_away 0))).continuous_iff.mpr
  have he : (fun p : (q ⁻¹' U) ↦ base (q p.val)) = fun p ↦ p.val.1 := by
    funext p
    exact base_q p.property.2 p.property.1
  change Continuous (fun p : (q ⁻¹' U) ↦ base (q p.val))
  rw [he]
  fun_prop


/-- The overlap of the two cones is the cylinder with its ends removed. -/
def middle : (away (X := X) 1 ∩ away 0 : Set (CWSuspension X)) ≃ₜ X × Ioo (0 : ℝ) 1 where
  toFun z := (base z.val, ⟨ht z.val,
    lt_of_le_of_ne (ht z.val).prop.1 (fun h ↦ z.property.2 (Subtype.ext h.symm)),
    lt_of_le_of_ne (ht z.val).prop.2 (fun h ↦ z.property.1 (Subtype.ext h))⟩)
  invFun p := ⟨q (p.1, ⟨p.2.val, p.2.property.1.le, p.2.property.2.le⟩),
    fun h ↦ p.2.property.2.ne (congrArg Subtype.val h),
    fun h ↦ p.2.property.1.ne' (congrArg Subtype.val h)⟩
  left_inv z := Subtype.ext (base_spec z.val)
  right_inv p := Prod.ext (base_q
    (fun h ↦ p.2.property.1.ne' (congrArg Subtype.val h))
    (fun h ↦ p.2.property.2.ne (congrArg Subtype.val h))) rfl
  continuous_toFun := continuous_base.prodMk (by fun_prop)
  continuous_invFun := by fun_prop

universe u
variable {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- The intersection of the cones retracts onto the equator. -/
def middleEquiv : ContinuousMap.HomotopyEquiv
    (away (X := Y) 1 ∩ away 0 : Set (CWSuspension Y)) Y := by
  letI : ContractibleSpace (ULift.{u} (Ioo (0 : ℝ) 1)) :=
    Homeomorph.ulift.contractibleSpace_iff.mpr
      ((convex_Ioo (0 : ℝ) 1).contractibleSpace (nonempty_Ioo.mpr zero_lt_one))
  exact (middle.trans ((Homeomorph.refl Y).prodCongr Homeomorph.ulift.symm)).toHomotopyEquiv.trans
    CWComplexes.prodHomotopyEquivOfContractibleRight


theorem simplyConnected [PathConnectedSpace X] : SimplyConnectedSpace (CWSuspension X) := by
  let := lower_contractible (X := X)
  let := upper_contractible (X := X)
  let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
    (convex_Ioo (0 : ℝ) 1).contractibleSpace (nonempty_Ioo.mpr zero_lt_one)
  let := (middle (X := X)).symm.surjective.pathConnectedSpace middle.symm.continuous
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_away 1) (open_away 0) cover

/-- Suspension shifts positive-dimensional homology up by one. -/
def shift (R : Type) [CommRing R] [Nonempty X] {n : ℕ} (hn : 1 ≤ n) :
    SingularHomology R (CWSuspension X) (n+1) ≃ₗ[R] SingularHomology R X n := by
  letI := lower_contractible (X := X)
  letI := upper_contractible (X := X)
  exact (mayerVietorisIsoOfContractibleCover R (open_away 1) (open_away 0) cover hn).trans
    (homotopyEquivSingularHomologyEquiv R middleEquiv n)

end CWSuspension
end TopologyByExample
