/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import TopologyByExample.Slices.FiniteT0.Aspherical.Boundary

/-!
# From cubical homotopy groups to boundary homotopies

The unit cube with its boundary collapsed is the one-point compactification of
its interior. The interior is a product of copies of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped OnePoint unitInterval

namespace TopologyByExample

universe u v

namespace CubeBoundary

private def collapseFn {A : Type u} (V : Set A) (a : A) : OnePoint V := by
  classical
  exact if h : a ∈ V then (↑(⟨a, h⟩ : V) : OnePoint V) else ∞

private theorem collapseFn_mem {A : Type u} {V : Set A} {a : A} (h : a ∈ V) :
    collapseFn V a = (↑(⟨a, h⟩ : V) : OnePoint V) := by
  simp [collapseFn, h]

private theorem collapseFn_notMem {A : Type u} {V : Set A} {a : A} (h : a ∉ V) :
    collapseFn V a = ∞ := by simp [collapseFn, h]

/-- Collapse the complement of an open subset to the point at infinity. -/
def collapse {A : Type u} [TopologicalSpace A] [T2Space A]
    (V : Set A) (hV : IsOpen V) : C(A, OnePoint V) where
  toFun := collapseFn V
  continuous_toFun := by
    classical
    apply continuous_def.mpr
    intro S hS
    let T : Set V := ((↑) : V → OnePoint V) ⁻¹' S
    have hT : IsOpen T := (OnePoint.isOpen_def.mp hS).2
    by_cases hinf : ∞ ∈ S
    · have hcomp : IsCompact Tᶜ := (OnePoint.isOpen_def.mp hS).1 hinf
      have hpre : collapseFn V ⁻¹' S = (Subtype.val '' Tᶜ)ᶜ := by
        ext a
        by_cases ha : a ∈ V
        · rw [mem_preimage, collapseFn_mem ha, mem_compl_iff]
          constructor
          · rintro hs ⟨z, hz, hz'⟩
            exact hz (by subst a; exact hs)
          · intro hn
            by_contra h
            exact hn ⟨⟨a, ha⟩, h, rfl⟩
        · rw [mem_preimage, collapseFn_notMem ha]
          exact iff_of_true hinf (fun ⟨z, _, hz⟩ ↦ ha (hz ▸ z.property))
      rw [hpre]
      exact (hcomp.image continuous_subtypeVal).isClosed.isOpen_compl
    · have hpre : collapseFn V ⁻¹' S = Subtype.val '' T := by
        ext a
        by_cases ha : a ∈ V
        · rw [mem_preimage, collapseFn_mem ha]
          constructor
          · exact fun hs ↦ ⟨⟨a, ha⟩, hs, rfl⟩
          · rintro ⟨z, hz, rfl⟩
            exact hz
        · rw [mem_preimage, collapseFn_notMem ha]
          exact iff_of_false hinf (fun ⟨z, _, hz⟩ ↦ ha (hz ▸ z.property))
      rw [hpre]
      exact hV.isOpenEmbedding_subtypeVal.isOpenMap _ hT

/-- The open interior of the unit cube, given as the complement of its cubical boundary. -/
abbrev interiorCube (N : Type*) : Set (I^N) := (Cube.boundary N)ᶜ

private theorem mem_interiorCube {N : Type*} (t : I^N) :
    t ∈ interiorCube N ↔ ∀ i, 0 < (t i : ℝ) ∧ (t i : ℝ) < 1 := by
  change (¬ ∃ i, t i = 0 ∨ t i = 1) ↔ _
  push Not
  refine forall_congr' fun i ↦ and_congr ?_ ?_
  · rw [ne_eq, Subtype.ext_iff]
    change (t i : ℝ) ≠ 0 ↔ 0 < (t i : ℝ)
    exact ⟨fun h ↦ lt_of_le_of_ne (t i).property.1 h.symm, fun h ↦ h.ne'⟩
  · rw [ne_eq, Subtype.ext_iff]
    change (t i : ℝ) ≠ 1 ↔ (t i : ℝ) < 1
    exact ⟨fun h ↦ lt_of_le_of_ne (t i).property.2 h, fun h ↦ h.ne⟩

private theorem isOpen_interiorCube (N : Type*) [Finite N] : IsOpen (interiorCube N) := by
  have he : interiorCube N = ⋂ i, {x | 0 < (x i : ℝ) ∧ (x i : ℝ) < 1} := by
    ext t
    simpa only [mem_iInter, mem_ofPred_eq] using mem_interiorCube t
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦ isOpen_Ioo.preimage
    (continuous_subtypeVal.comp (continuous_apply i))

/-- The interior of a cube is the product of the open unit intervals. -/
def interiorCubeHomeomorph (N : Type*) : interiorCube N ≃ₜ (N → Ioo (0 : ℝ) 1) where
  toFun t i := ⟨t.val i, (mem_interiorCube t.val).mp t.property i⟩
  invFun t := ⟨fun i ↦ ⟨t i, (t i).property.1.le, (t i).property.2.le⟩,
    (mem_interiorCube _).mpr (fun i ↦ (t i).property)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun i ↦
    (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)).subtype_mk _
  continuous_invFun :=
    (continuous_pi fun i ↦ (continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _)
      |>.subtype_mk _

/-- The open unit interval is homeomorphic to the real line. -/
def openIntervalHomeomorphReal : Ioo (0 : ℝ) 1 ≃ₜ ℝ := by
  have hp (x : Ioi (0 : ℝ)) : 0 < 1 + (x : ℝ) :=
    add_pos_of_pos_of_nonneg one_pos (show 0 < (x : ℝ) from x.property).le
  let e : Ioo (0 : ℝ) 1 ≃ₜ Ioi (0 : ℝ) :=
    { toFun := fun x ↦ ⟨(x : ℝ) / (1 - x), div_pos x.property.1 (sub_pos.mpr x.property.2)⟩
      invFun := fun x ↦ ⟨(x : ℝ) / (1 + x), div_pos x.property (hp x),
        (div_lt_one (hp x)).mpr (by linarith)⟩
      left_inv := fun x ↦ Subtype.ext (by
        have h : (x : ℝ) ≠ 1 := ne_of_lt x.property.2
        change ((x : ℝ) / (1 - x)) / (1 + (x : ℝ) / (1 - x)) = x
        field_simp
        ring)
      right_inv := fun x ↦ Subtype.ext (by
        have h := hp x
        change ((x : ℝ) / (1 + x)) / (1 - (x : ℝ) / (1 + x)) = x
        field_simp
        ring)
      continuous_toFun := (continuous_subtypeVal.div (continuous_const.sub continuous_subtypeVal)
        (fun x ↦ sub_ne_zero.mpr (ne_of_gt x.property.2))).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.div (continuous_const.add continuous_subtypeVal)
        (fun x ↦ (hp x).ne')).subtype_mk _ }
  exact e.trans Real.expOrderIso.symm.toHomeomorph

private def coordinates (N : Type*) : interiorCube N ≃ₜ (N → ℝ) :=
  (interiorCubeHomeomorph N).trans (Homeomorph.piCongrRight fun _ ↦
    openIntervalHomeomorphReal)

/-- Collapsing the closed faces identifies the cube's interior with the ordinary
points of the one-point compactification of a real vector space. -/
def cubicalSphere (N : Type*) [Finite N] : C(I^N, OnePoint (N → ℝ)) :=
  (coordinates N).onePointCongr.toContinuousMap.comp (collapse _ (isOpen_interiorCube N))

/-- Boundary points map to the point at infinity. -/
theorem cubicalSphere_boundary (N : Type*) [Finite N] {t : I^N}
    (h : t ∈ Cube.boundary N) : cubicalSphere N t = ∞ := by
  change (coordinates N).onePointCongr (collapseFn (interiorCube N) t) = _
  rw [collapseFn_notMem (by simpa [interiorCube] using h)]
  rfl

/-- Nontrivial fibres of the cube quotient are contained in the boundary. -/
theorem eq_or_boundary_of_cubicalSphere_eq (N : Type*) [Finite N] {t s : I^N}
    (h : cubicalSphere N t = cubicalSphere N s) :
    t = s ∨ t ∈ Cube.boundary N ∧ s ∈ Cube.boundary N := by
  change (coordinates N).onePointCongr (collapseFn (interiorCube N) t) =
    (coordinates N).onePointCongr (collapseFn (interiorCube N) s) at h
  have he := (coordinates N).onePointCongr.injective h
  by_cases ht : t ∈ interiorCube N <;> by_cases hs : s ∈ interiorCube N
  · rw [collapseFn_mem ht, collapseFn_mem hs] at he
    exact Or.inl (congrArg Subtype.val (OnePoint.coe_injective he))
  · rw [collapseFn_mem ht, collapseFn_notMem hs] at he
    exact (OnePoint.coe_ne_infty _ he).elim
  · rw [collapseFn_notMem ht, collapseFn_mem hs] at he
    exact (OnePoint.coe_ne_infty _ he.symm).elim
  · exact Or.inr (by simpa [interiorCube] using And.intro ht hs)

/-- A positive-dimensional cube surjects onto the compactification. -/
theorem cubicalSphere_surjective (N : Type*) [Finite N] [Nonempty N] :
    Function.Surjective (cubicalSphere N) := by
  classical
  intro y
  let z := (coordinates N).onePointCongr.symm y
  suffices ∃ t, collapseFn (interiorCube N) t = z by
    obtain ⟨t, ht⟩ := this
    refine ⟨t, ?_⟩
    change (coordinates N).onePointCongr (collapseFn (interiorCube N) t) = y
    rw [ht, Homeomorph.apply_symm_apply]
  cases z with
  | infty =>
      refine ⟨fun _ ↦ 0, ?_⟩
      exact collapseFn_notMem (fun h ↦ h ⟨Classical.arbitrary N, Or.inl rfl⟩)
  | coe a => exact ⟨a.val, collapseFn_mem a.property⟩

/-- Vanishing of the corresponding cubical homotopy group makes every map
out of this one-point compactification null-homotopic. -/
theorem nullhomotopic_of_subsingleton {X : Type u} [TopologicalSpace X]
    {n : ℕ} (f : C(OnePoint (Fin (n + 1) → ℝ), X))
    (h : Subsingleton (HomotopyGroup.Pi (n + 1) X (f ∞))) :
    f.Homotopic (ContinuousMap.const _ (f ∞)) := by
  let N := Fin (n + 1)
  let q := cubicalSphere N
  let l : GenLoop N X (f ∞) := ⟨f.comp q, fun t ht ↦ by
    change f (q t) = f ∞
    rw [cubicalSphere_boundary N ht]⟩
  have hh : (Quotient.mk' l : HomotopyGroup N X (f ∞)) = Quotient.mk' GenLoop.const :=
    h.elim _ _
  obtain ⟨H⟩ := Quotient.exact' hh
  let Q : C(I × (I^N), I × OnePoint (N → ℝ)) :=
    ContinuousMap.fst.prodMk (q.comp ContinuousMap.snd)
  have hs : Function.Surjective Q := by
    rintro ⟨t, s⟩
    obtain ⟨x, hx⟩ := cubicalSphere_surjective N s
    exact ⟨(t, x), Prod.ext rfl hx⟩
  let hQ := IsQuotientMap.of_surjective_continuous hs Q.continuous
  have hfactor : Function.FactorsThrough H.toContinuousMap Q := by
    rintro ⟨t, x⟩ ⟨s, y⟩ he
    have hts : t = s := congrArg Prod.fst he
    subst s
    obtain rfl | ⟨hx, hy⟩ := eq_or_boundary_of_cubicalSphere_eq N (congrArg Prod.snd he)
    · rfl
    · exact (H.eq_fst _ hx).trans ((l.property _ hx).trans
        ((l.property _ hy).symm.trans (H.eq_fst _ hy).symm))
  let F := hQ.lift H.toContinuousMap hfactor
  have hF (t : I) (x : I^N) : F (t, q x) = H (t, x) :=
    DFunLike.congr_fun (hQ.lift_comp H.toContinuousMap hfactor) (t, x)
  refine ⟨⟨F, ?_, ?_⟩⟩
  · intro y
    obtain ⟨x, rfl⟩ := cubicalSphere_surjective N y
    exact (hF 0 x).trans (H.apply_zero x)
  · intro y
    obtain ⟨x, rfl⟩ := cubicalSphere_surjective N y
    exact (hF 1 x).trans (H.apply_one x)

end CubeBoundary

end TopologyByExample
