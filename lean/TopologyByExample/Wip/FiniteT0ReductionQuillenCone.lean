/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# Retraction of a cone over a contractible compact base

A parametrization by the unit interval times a compact base, collapsing just
the top end, presents a cone. A contraction of its base gives a deformation
retraction of the cone onto the base, fixed on the base throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.McCord

variable {L S : Type*} [TopologicalSpace L] [TopologicalSpace S]

/-- Multiplication of two unit interval parameters, as a continuous map. -/
def intervalMul : C(I × I, I) :=
  ⟨fun t ↦ ⟨(t.1 : ℝ) * (t.2 : ℝ),
    ⟨mul_nonneg t.1.property.1 t.2.property.1,
      (mul_le_mul_of_nonneg_right t.1.property.2 t.2.property.1).trans
        (by simpa only [one_mul] using t.2.property.2)⟩⟩,
    (((continuous_subtypeVal : Continuous (fun x : I ↦ (x : ℝ))).comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _⟩

@[simp]
theorem intervalMul_zero_left (t : I) : intervalMul (0, t) = 0 := by
  apply Subtype.ext
  exact zero_mul _

@[simp]
theorem intervalMul_zero_right (t : I) : intervalMul (t, 0) = 0 := by
  apply Subtype.ext
  exact mul_zero _

@[simp]
theorem intervalMul_one_left (t : I) : intervalMul (1, t) = t := by
  apply Subtype.ext
  exact one_mul _

/-- The inclusion of a cone's base through its cone parametrization. -/
@[expose] def coneBase (P : C(I × L, S)) : C(L, S) :=
  P.comp (⟨fun z ↦ (0, z), continuous_const.prodMk continuous_id⟩ : C(L, I × L))

@[simp]
theorem coneBase_apply (P : C(I × L, S)) (z : L) : coneBase P z = P (0, z) := rfl

/-- A cone on a compact contractible base deformation retracts to its base. The
parametrization has singleton fibres off the top, and one fibre along the top. -/
theorem exists_coneDeformation [CompactSpace L] [T2Space S] [ContractibleSpace L]
    (P : C(I × L, S)) (hP : Function.Surjective P)
    (hker : ∀ a b : I × L, P a = P b ↔ a.1 = b.1 ∧ (a.1 = 1 ∨ a.2 = b.2)) :
    ∃ r : C(S, L), r.comp (coneBase P) = ContinuousMap.id L ∧
      ∃ D : (ContinuousMap.id S).Homotopy ((coneBase P).comp r),
        ∀ (t : I) (z : L), D (t, coneBase P z) = coneBase P z := by
  obtain ⟨c, ⟨K⟩⟩ := id_nullhomotopic L
  let hQ := IsQuotientMap.of_surjective_continuous hP P.continuous
  have hf : Function.FactorsThrough K.toContinuousMap P := by
    intro a b h
    change K a = K b
    obtain ⟨hs, ha | hz⟩ := (hker a b).mp h
    · have hb := hs.symm.trans ha
      rw [show a = (1, a.2) from Prod.ext ha rfl,
        show b = (1, b.2) from Prod.ext hb rfl, K.apply_one, K.apply_one]
      rfl
    · exact congrArg K (Prod.ext hs hz)
  let r := hQ.lift K.toContinuousMap hf
  have hr (t : I) (z : L) : r (P (t, z)) = K (t, z) :=
    DFunLike.congr_fun (hQ.lift_comp K.toContinuousMap hf) (t, z)
  have hr₀ : r.comp (coneBase P) = ContinuousMap.id L := by
    ext z
    exact (hr _ _).trans (K.apply_zero z)
  let q : C(I × (I × L), I × S) :=
    ⟨fun p ↦ (p.1, P p.2), continuous_fst.prodMk (P.continuous.comp continuous_snd)⟩
  have qs : Function.Surjective q := by
    rintro ⟨t, z⟩
    obtain ⟨a, rfl⟩ := hP z
    exact ⟨(t, a), rfl⟩
  let hq := IsQuotientMap.of_surjective_continuous qs q.continuous
  let A : C(I × (I × L), S) := ⟨fun p ↦ P (p.2.1, K (intervalMul (p.1, p.2.1), p.2.2)), by
    have hs : Continuous (fun p : I × (I × L) ↦ p.2.1) :=
      continuous_fst.comp continuous_snd
    exact P.continuous.comp (hs.prodMk (K.continuous.comp
      ((intervalMul.continuous.comp (continuous_fst.prodMk hs)).prodMk
        (continuous_snd.comp continuous_snd))))⟩
  let B : C(I × (I × L), S) := ⟨fun p ↦ P (intervalMul (σ p.1, p.2.1), K p.2), by
    have hs : Continuous (fun p : I × (I × L) ↦ p.2.1) :=
      continuous_fst.comp continuous_snd
    exact P.continuous.comp ((intervalMul.continuous.comp
      ((unitInterval.continuous_symm.comp continuous_fst).prodMk hs)).prodMk
        (K.continuous.comp continuous_snd))⟩
  have hfA : Function.FactorsThrough A q := by
    rintro ⟨t, a⟩ ⟨t', b⟩ he
    have ht : t = t' := congrArg Prod.fst he
    subst t'
    obtain ⟨hs, ha | hz⟩ := (hker a b).mp (congrArg Prod.snd he)
    · exact (hker _ _).mpr ⟨hs, Or.inl ha⟩
    · cases Prod.ext hs hz
      rfl
  have hfB : Function.FactorsThrough B q := by
    rintro ⟨t, a⟩ ⟨t', b⟩ he
    have ht : t = t' := congrArg Prod.fst he
    subst t'
    have h : P a = P b := congrArg Prod.snd he
    obtain ⟨hs, _⟩ := (hker a b).mp h
    change P (intervalMul (σ t, a.1), K a) = P (intervalMul (σ t, b.1), K b)
    exact congrArg P (Prod.ext (congrArg (fun s ↦ intervalMul (σ t, s)) hs) (hf h))
  let A' := hq.lift A hfA
  let B' := hq.lift B hfB
  have hA (t : I) (a : I × L) : A' (t, P a) = A (t, a) :=
    DFunLike.congr_fun (hq.lift_comp A hfA) (t, a)
  have hB (t : I) (a : I × L) : B' (t, P a) = B (t, a) :=
    DFunLike.congr_fun (hq.lift_comp B hfB) (t, a)
  let middle : C(S, S) := A'.comp ⟨fun z ↦ (1, z), continuous_const.prodMk continuous_id⟩
  let D₀ : (ContinuousMap.id S).Homotopy middle := {
    toContinuousMap := A'
    map_zero_left z := by
      obtain ⟨⟨s, x⟩, rfl⟩ := hP z
      change A' (0, P (s, x)) = P (s, x)
      rw [hA]
      change P (s, K (intervalMul (0, s), x)) = P (s, x)
      rw [intervalMul_zero_left, K.apply_zero]
      rfl
    map_one_left _ := rfl }
  let D₁ : middle.Homotopy ((coneBase P).comp r) := {
    toContinuousMap := B'
    map_zero_left z := by
      obtain ⟨⟨s, x⟩, rfl⟩ := hP z
      change B' (0, P (s, x)) = A' (1, P (s, x))
      rw [hB, hA]
      change P (intervalMul (σ 0, s), K (s, x)) = P (s, K (intervalMul (1, s), x))
      rw [unitInterval.symm_zero, intervalMul_one_left]
    map_one_left z := by
      obtain ⟨⟨s, x⟩, rfl⟩ := hP z
      change B' (1, P (s, x)) = ((coneBase P).comp r) (P (s, x))
      rw [hB]
      change P (intervalMul (σ 1, s), K (s, x)) = P (0, r (P (s, x)))
      rw [unitInterval.symm_one, intervalMul_zero_left, hr] }
  refine ⟨r, hr₀, D₀.trans D₁, fun t z ↦ ?_⟩
  have hA₀ (t : I) : A' (t, P (0, z)) = P (0, z) := by
    rw [hA]
    change P (0, K (intervalMul (t, 0), z)) = P (0, z)
    rw [intervalMul_zero_right, K.apply_zero]
    rfl
  have hB₀ (t : I) : B' (t, P (0, z)) = P (0, z) := by
    rw [hB]
    change P (intervalMul (σ t, 0), K (0, z)) = P (0, z)
    rw [intervalMul_zero_right, K.apply_zero]
    rfl
  change (D₀.trans D₁) (t, P (0, z)) = P (0, z)
  rw [ContinuousMap.Homotopy.trans_apply]
  split_ifs
  · exact hA₀ _
  · exact hB₀ _

assert_standard_axioms exists_coneDeformation

variable {X : Type*} [TopologicalSpace X]

open scoped Classical in
/-- A deformation retraction from one closed piece onto its intersection with
another closed piece extends by the identity on the other piece. -/
def homotopyEquivGlueClosedRetraction {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∪ B = univ)
    (r : C(A, ↑(A ∩ B)))
    (D : (ContinuousMap.id A).Homotopy
      ((⟨fun x ↦ ⟨x.val, x.property.1⟩, continuous_subtypeVal.subtype_mk _⟩ :
        C(↑(A ∩ B), A)).comp r))
    (hfix : ∀ (t : I) (a : A), a.val ∈ B → D (t, a) = a) :
    X ≃ₕ B := by
  let H (p : I × X) : X := if h : p.2 ∈ A then (D (p.1, ⟨p.2, h⟩)).val else p.2
  have hHA (p : I × X) (hp : p.2 ∈ A) :
      H p = (D (p.1, ⟨p.2, hp⟩)).val := by simp [H, hp]
  have hHB (p : I × X) (hp : p.2 ∈ B) : H p = p.2 := by
    by_cases ha : p.2 ∈ A
    · exact (hHA p ha).trans (congrArg Subtype.val (hfix _ _ hp))
    · simp [H, ha]
  let A' : Set (I × X) := Prod.snd ⁻¹' A
  let B' : Set (I × X) := Prod.snd ⁻¹' B
  have hA' : IsClosed A' := hA.preimage continuous_snd
  have hB' : IsClosed B' := hB.preimage continuous_snd
  have hcover : A' ∪ B' = univ := by
    change Prod.snd ⁻¹' A ∪ Prod.snd ⁻¹' B = univ
    rw [← preimage_union, hAB, preimage_univ]
  have hcont : Continuous H := by
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ (continuous_snd.continuousOn.congr hHB) hA' hB'
    apply continuousOn_iff_continuous_domRestrict.2
    let H₁ : C(A', X) :=
      ⟨fun p ↦ (D (p.val.1, ⟨p.val.2, p.property⟩)).val,
        continuous_subtypeVal.comp (D.continuous.comp
          ((continuous_fst.comp continuous_subtypeVal).prodMk
            ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)))⟩
    exact H₁.continuous.congr (fun p ↦ (hHA p.val p.property).symm)
  have h₀ (x : X) : H (0, x) = x := by
    by_cases hx : x ∈ A
    · exact (hHA _ hx).trans (congrArg Subtype.val (D.apply_zero ⟨x, hx⟩))
    · simp [H, hx]
  have h₁ (x : X) : H (1, x) ∈ B := by
    by_cases hx : x ∈ B
    · rwa [hHB _ hx]
    · have ha : x ∈ A := ((show x ∈ A ∪ B by simp [hAB]).resolve_right hx)
      rw [hHA _ ha, D.apply_one]
      exact (r ⟨x, ha⟩).property.2
  let R : C(X, B) :=
    ⟨fun x ↦ ⟨H (1, x), h₁ x⟩,
      (hcont.comp (continuous_const.prodMk continuous_id)).subtype_mk _⟩
  refine {
    toFun := R
    invFun := ⟨Subtype.val, continuous_subtypeVal⟩
    left_inv := Nonempty.intro (ContinuousMap.Homotopy.symm ⟨⟨H, hcont⟩, h₀, fun _ ↦ rfl⟩)
    right_inv := ?_ }
  have heq : R.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(B, X)) =
      ContinuousMap.id B := by
    ext x
    exact hHB _ x.property
  rw [heq]

assert_standard_axioms homotopyEquivGlueClosedRetraction

end TopologyByExample.McCord
