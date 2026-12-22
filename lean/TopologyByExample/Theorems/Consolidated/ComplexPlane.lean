/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.Consolidated.AsphericalCW
public import TopologyByExample.Theorems.Consolidated.HSpaceObstruction
import all TopologyByExample.Theorems.Consolidated.HSpaceObstruction
public import TopologyByExample.Theorems.Consolidated.LefschetzPart02

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.ComplexPlane`

Consolidated from 12 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ComplexPlane/AttachHom.lean
section _Consolidated_001

/-!
# Attaching a four-cell to a two-sphere

Cover the space by the complement of the centre of the cell and the open cell.
The first set retracts onto the original sphere, and the intersection has the homotopy
type of a three-sphere. The Mayer–Vietoris sequence computes homology over any
commutative coefficient ring and identifies the inclusion on second homology.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Function TopologicalSpace TopologyByExample.CWComplexes

namespace TopologyByExample.ComplexPlane

variable {Y : Type} [TopologicalSpace Y]

section

variable (R : Type) [CommRing R]

private theorem mv_surjective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) [PathConnectedSpace (U ∩ V : Set Y)] (n : ℕ)
    (hn : n ≠ 0 → Subsingleton (SingularHomology R (U ∩ V : Set Y) n)) :
    Surjective (mayerVietorisOut R U V (n + 1)) := by
  intro z
  apply (mayerVietoris_exact_right R hu hv hc n z).mp
  by_cases h : n = 0
  · subst n
    have hz := (mayerVietoris_exact_left R hu hv hc 0
      (mayerVietorisBoundary R hu hv hc 0 z)).mpr ⟨z, rfl⟩
    have hf := congrArg Prod.fst hz
    rw [mayerVietorisIn_apply, Prod.fst_zero] at hf
    have ha := congrArg (singularHomologyZeroAug R U) hf
    simp only [singularHomologyZeroAug_naturality, map_zero] at ha
    apply (pathConnectedSingularHomologyZeroEquiv R).injective
    rw [pathConnectedSingularHomologyZeroEquiv_apply, map_zero, ha]
  · have := hn h
    exact Subsingleton.elim _ _

private theorem mv_boundary_bijective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology R U n)] [Subsingleton (SingularHomology R V n)]
    [Subsingleton (SingularHomology R U (n + 1))] [Subsingleton (SingularHomology R V (n + 1))] :
    Bijective (mayerVietorisBoundary R hu hv hc n) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨x, hx⟩ := (mayerVietoris_exact_right R hu hv hc n z).mp hz
    rw [Subsingleton.elim x 0, map_zero] at hx
    exact hx.symm
  · exact fun z ↦ (mayerVietoris_exact_left R hu hv hc n z).mp (Subsingleton.elim _ _)

private theorem mv_inclusion_bijective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology R V n)] [Subsingleton (SingularHomology R (U ∩ V : Set Y) n)]
    (hs : Surjective (mayerVietorisOut R U V n)) :
    Bijective (singularHomologyMap R (mvInclUToX U) n) := by
  constructor
  · have hi : Injective (mayerVietorisOut R U V n) := by
      rw [injective_iff_map_eq_zero]
      intro z hz
      obtain ⟨x, hx⟩ := (mayerVietoris_exact_mid R hu hv hc n z).mp hz
      rw [Subsingleton.elim x 0, map_zero] at hx
      exact hx.symm
    intro x y hxy
    have h : mayerVietorisOut R U V n (x, 0) = mayerVietorisOut R U V n (y, 0) := by
      rw [mayerVietorisOut_apply, mayerVietorisOut_apply, hxy]
    exact congrArg Prod.fst (hi h)
  · intro z
    obtain ⟨⟨x, y⟩, hxy⟩ := hs z
    rw [mayerVietorisOut_apply, Subsingleton.elim y 0, map_zero, add_zero] at hxy
    exact ⟨x, hxy⟩

/-- A four-cell attached to a two-sphere preserves second homology by inclusion
and adds a single generator in degree four. -/
theorem attach_coefficients [T2Space Y] {A : Set Y} (a : CellAttach Y A 4)
    (e : A ≃ₜ EuclSphere 2) :
    Bijective (singularHomologyMap R (mvInclUToX A) 2) ∧
      Nonempty (SingularHomology R Y 2 ≃ₗ[R] R) ∧
      Nonempty (SingularHomology R Y 4 ≃ₗ[R] R) ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology R Y n) := by
  let U : Set Y := {a.center}ᶜ
  let V : Set Y := Aᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have hv : IsOpen V := a.isClosed_A.isOpen_compl
  have hc : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x = a.center
    · exact Or.inr (h.symm ▸ a.center_mem_compl)
    · exact Or.inl h
  let eu := a.puncturedHomotopyEquiv.trans e.toHomotopyEquiv
  let ei : ContinuousMap.HomotopyEquiv (U ∩ V : Set Y) (EuclSphere 3) :=
    a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere 3).trans (piSphereHomeomorphEuclSphere 3).toHomotopyEquiv)
  have := euclSphere_pathConnected 2
  have := pathConnectedSpace_of_homotopyEquiv ei
  have : ContractibleSpace V := a.openCell_contractible
  have hzU (n : ℕ) (h0 : n ≠ 0) (h2 : n ≠ 2) : Subsingleton (SingularHomology R U n) := by
    have := singularHomology_euclSphere_subsingleton R 2 (by decide) n h0 h2
    exact (homotopyEquivSingularHomologyEquiv R eu n).toEquiv.subsingleton
  have hzV (n : ℕ) : Subsingleton (SingularHomology R V (n + 1)) :=
    contractible_singularHomology_subsingleton R (Nat.succ_pos n)
  have hzI (n : ℕ) (h0 : n ≠ 0) (h3 : n ≠ 3) :
      Subsingleton (SingularHomology R (U ∩ V : Set Y) n) := by
    have := singularHomology_euclSphere_subsingleton R 3 (by decide) n h0 h3
    exact (homotopyEquivSingularHomologyEquiv R ei n).toEquiv.subsingleton
  have hs (n : ℕ) (h3 : n ≠ 3) : Surjective (mayerVietorisOut R U V (n + 1)) :=
    mv_surjective R hu hv hc n fun h0 ↦ hzI n h0 h3
  have hb : Bijective (singularHomologyMap R (mvInclUToX A) 2) := by
    have := hzI 2 (by decide) (by decide)
    have := hzV 1
    have h := mv_inclusion_bijective R hu hv hc 2 (hs 1 (by decide))
    have he : mvInclUToX A = (mvInclUToX U).comp a.puncturedHomotopyEquiv.invFun := by
      ext x
      rfl
    rw [he, singularHomologyMap_comp]
    exact h.comp (homotopyEquivSingularHomologyEquiv R a.puncturedHomotopyEquiv 2).symm.bijective
  refine ⟨hb, ?_, ?_, ?_⟩
  · let f := LinearEquiv.ofBijective (singularHomologyMap R (mvInclUToX A) 2).hom hb
    exact ⟨(f.symm.trans (Homeomorph.singularHomologyEquiv R e 2)).trans
      (singularHomologyEuclSphereTopEquiv R 2 (by decide))⟩
  · have := hzU 3 (by decide) (by decide)
    have := hzU 4 (by decide) (by decide)
    have := hzV 2
    have := hzV 3
    let f := LinearEquiv.ofBijective _ (mv_boundary_bijective R hu hv hc 3)
    exact ⟨(f.trans (homotopyEquivSingularHomologyEquiv R ei 3)).trans
      (singularHomologyEuclSphereTopEquiv R 3 (by decide))⟩
  · rintro (_ | n) h0 h2 h4
    · exact (h0 rfl).elim
    have := hzU (n + 1) h0 h2
    have := hzV n
    exact (hs n (by omega)).subsingleton

end

/-- Rational ranks of a two-sphere with a four-cell attached. -/
theorem attach_homology [T2Space Y] {A : Set Y} (a : CellAttach Y A 4) (e : A ≃ₜ EuclSphere 2) :
    Bijective (singularHomologyMap ℚ (mvInclUToX A) 2) ∧
      Module.finrank ℚ (SingularHomology ℚ Y 2) = 1 ∧
      Module.finrank ℚ (SingularHomology ℚ Y 4) = 1 ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology ℚ Y n) := by
  obtain ⟨hb, ⟨f⟩, ⟨g⟩, hz⟩ := attach_coefficients ℚ a e
  exact ⟨hb, f.finrank_eq.trans (Module.finrank_self ℚ),
    g.finrank_eq.trans (Module.finrank_self ℚ), hz⟩

/-- The integral homology of a two-sphere with a four-cell attached is torsion-free. -/
theorem attach_integral [T2Space Y] {A : Set Y} (a : CellAttach Y A 4) (e : A ≃ₜ EuclSphere 2) :
    TorsionFreeHomologySpace Y := by
  obtain ⟨_, h₂, h₄, hz⟩ := attach_coefficients ℤ a e
  refine ⟨fun n x k hk hx ↦ ?_⟩
  by_cases h0 : n = 0
  · subst n
    exact singularHomology_zero_torsionFree x k hk hx
  by_cases hn : n = 2 ∨ n = 4
  · have hf : Nonempty (SingularHomology ℤ Y n ≃ₗ[ℤ] ℤ) := by
      rcases hn with rfl | rfl
      · exact h₂
      · exact h₄
    obtain ⟨f⟩ := hf
    have he : k • f x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [nsmul_eq_mul] at he
    apply f.injective
    rw [map_zero]
    exact (mul_eq_zero.mp he).resolve_left (Nat.cast_ne_zero.mpr hk)
  · have := hz n h0 (fun h ↦ hn (.inl h)) (fun h ↦ hn (.inr h))
    exact Subsingleton.elim _ _

end TopologyByExample.ComplexPlane

end
end _Consolidated_001

-- Source: ComplexPlane/Basic.lean
section _Consolidated_002

/-!
# The coordinate line in the complex projective plane

Use homogeneous coordinates in which the first coordinate vanishes on the line at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

open Projectivization

/-- The complex projective line. -/
abbrev Line := ℙ ℂ (Fin 2 → ℂ)

/-- The complex projective plane. -/
abbrev Plane := ℙ ℂ (Fin 3 → ℂ)

/-- Insert a leading zero in homogeneous coordinates. -/
def insertZero : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 3 → ℂ) where
  toFun v := ![0, v 0, v 1]
  map_add' v w := by ext i; fin_cases i <;> simp
  map_smul' a v := by ext i; fin_cases i <;> simp

theorem insertZero_injective : Function.Injective insertZero := by
  intro v w h
  have h₁ := congrFun h 1
  have h₂ := congrFun h 2
  funext i
  fin_cases i
  · exact h₁
  · exact h₂

/-- Inclusion of the projective line. -/
def incl : C(Line, Plane) :=
  ⟨Projectivization.map insertZero insertZero_injective,
    continuous_map insertZero_injective insertZero.continuous_of_finiteDimensional⟩

theorem incl_injective : Function.Injective incl :=
  map_injective insertZero insertZero_injective

/-- The line at infinity. -/
def A : Set Plane := range incl

theorem mk_mem_A_iff (v : Fin 3 → ℂ) (hv : v ≠ 0) :
    mk ℂ v hv ∈ A ↔ v 0 = 0 := by
  constructor
  · rintro ⟨p, hp⟩
    rw [← mk_rep p] at hp
    dsimp only [incl, ContinuousMap.coe_mk] at hp
    rw [map_mk, eq_comm, mk_eq_mk_iff'] at hp
    obtain ⟨a, rfl⟩ := hp
    exact mul_zero a
  · intro h
    let w : Fin 2 → ℂ := ![v 1, v 2]
    have e : insertZero w = v := by
      funext i
      fin_cases i
      · exact h.symm
      · rfl
      · rfl
    have hw : w ≠ 0 := fun he ↦ hv (by rw [← e, he, map_zero])
    refine ⟨mk ℂ w hw, ?_⟩
    dsimp only [incl, ContinuousMap.coe_mk]
    rw [map_mk, mk_eq_mk_iff']
    exact ⟨1, by rw [one_smul, e]⟩

theorem mem_A_iff (p : Plane) : p ∈ A ↔ p.rep 0 = 0 := by
  simpa only [mk_rep] using mk_mem_A_iff p.rep p.rep_ne_zero

end TopologyByExample.ComplexPlane

end
end _Consolidated_002

-- Source: ComplexPlane/CellCW.lean
section _Consolidated_003

/-!
# Extending a finite CW structure across one cell

A characteristic disk with embedded interior extends any finite CW structure
on the complement whose cells have strictly smaller dimension. In particular
this gives a three-cell structure when a four-cell is attached to a two-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology Metric Function

namespace TopologyByExample.ComplexPlane

open CWComplexes
variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  {S : Set Y} {d n : ℕ}

private def intoAmbient [Nonempty Z] {f : Z → Y} (h : IsEmbedding f)
    (p : PartialEquiv (Fin n → ℝ) Z) : PartialEquiv (Fin n → ℝ) Y where
  toFun := f ∘ p
  invFun := p.symm ∘ invFun f
  source := p.source
  target := f '' p.target
  map_source' x hx := mem_image_of_mem f (p.map_source hx)
  map_target' := by
    rintro _ ⟨z, hz, rfl⟩
    rw [comp_apply, leftInverse_invFun h.injective]
    exact p.map_target hz
  left_inv' x hx := by
    rw [comp_apply, comp_apply, leftInverse_invFun h.injective]
    exact p.left_inv hx
  right_inv' := by
    rintro _ ⟨z, hz, rfl⟩
    rw [comp_apply, comp_apply, leftInverse_invFun h.injective, p.right_inv hz]

private theorem intoAmbient_symm [Nonempty Z] {f : Z → Y} (h : IsEmbedding f)
    {p : PartialEquiv (Fin n → ℝ) Z} (hp : ContinuousOn p.symm p.target) :
    ContinuousOn (intoAmbient h p).symm (intoAmbient h p).target := by
  have hc : ContinuousOn (invFun f) (range f) :=
    h.isInducing.continuousOn_iff.mpr (continuousOn_id.congr fun _ hx ↦ invFun_eq hx)
  apply hp.comp (hc.mono (image_subset_range f p.target))
  rintro _ ⟨z, hz, rfl⟩
  rwa [leftInverse_invFun h.injective]

private def diskMap (a : CellAttach Y S d) (v : Fin d → ℝ) : Y := by
  classical
  exact if h : v ∈ closedBall 0 1 then a.φ ⟨v, h⟩ else a.φ ⟨0, mem_closedBall_self zero_le_one⟩

private theorem diskMap_eq (a : CellAttach Y S d) {v : Fin d → ℝ}
    (h : v ∈ closedBall 0 1) : diskMap a v = a.φ ⟨v, h⟩ := by
  simp only [diskMap, h, ↓reduceDIte]

private theorem diskMap_open (a : CellAttach Y S d) (v : ball (0 : Fin d → ℝ) 1) :
    diskMap a v.val = (a.eBall v).val :=
  (diskMap_eq a (ball_subset_closedBall v.prop)).trans (a.eBall_eq v).symm

private def topMap (a : CellAttach Y S d) : PartialEquiv (Fin d → ℝ) Y := by
  classical
  exact {
    toFun := diskMap a
    invFun := fun y ↦ if h : y ∈ Sᶜ then (a.eBall.symm ⟨y, h⟩).val else 0
    source := ball 0 1
    target := Sᶜ
    map_source' := fun v hv ↦ by
      rw [diskMap_open a ⟨v, hv⟩]
      exact (a.eBall _).property
    map_target' := fun y hy ↦ by
      rw [dite_eq_left hy]
      exact (a.eBall.symm _).property
    left_inv' := fun v hv ↦ by
      have h := diskMap_open a ⟨v, hv⟩
      simp only [h, dite_eq_left (a.eBall _).property, Subtype.coe_eta, Homeomorph.symm_apply_apply]
    right_inv' := fun y hy ↦ by
      rw [dite_eq_left hy, diskMap_open, Homeomorph.apply_symm_apply]
  }

private theorem topMap_cont (a : CellAttach Y S d) :
    ContinuousOn (topMap a) (closedBall 0 1) := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  have he : (closedBall 0 1).domRestrict (topMap a) = a.φ := funext fun v ↦ diskMap_eq a v.prop
  rw [he]
  exact a.φ.continuous

private theorem topMap_inv_cont (a : CellAttach Y S d) :
    ContinuousOn (topMap a).symm (topMap a).target := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  classical
  have he : (Sᶜ : Set Y).domRestrict (topMap a).symm = Subtype.val ∘ a.eBall.symm := by
    funext y
    change (if h : y.val ∈ Sᶜ then (a.eBall.symm ⟨y.val, h⟩).val else 0) = _
    rw [dite_eq_left y.prop]
    rfl
  exact he.symm ▸ (continuous_subtypeVal.comp a.eBall.symm.continuous)

/-- Attach a higher-dimensional disk to a finite CW structure through a closed embedding
whose image is the complement of the open cell. -/
theorem extend_cw {Y Z : Type} [TopologicalSpace Y] [T2Space Y] [TopologicalSpace Z]
    [Nonempty Z] [CWComplex (univ : Set Z)] {S : Set Y} {d : ℕ} (a : CellAttach Y S d)
    {f : Z → Y} (hf : IsEmbedding f) (hs : range f = S)
    (hfin : ∀ n, Finite (RelCWComplex.cell (univ : Set Z) n))
    (hbound : ∀ n, RelCWComplex.cell (univ : Set Z) n → n < d) : CWComplexSpace Y := by
  classical
  let C := (univ : Set Z)
  let I (n : ℕ) := RelCWComplex.cell C n ⊕ PLift (n = d)
  let M (n : ℕ) : I n → PartialEquiv (Fin n → ℝ) Y
    | .inl i => intoAmbient hf (RelCWComplex.map n i)
    | .inr j => j.down.symm ▸ topMap a
  have hcov (y : Y) (hy : y ∈ S) :
      ∃ n < d, ∃ i : I n, y ∈ M n i '' closedBall 0 1 := by
    rw [← hs] at hy
    obtain ⟨z, rfl⟩ := hy
    have hz : z ∈ ⋃ n, ⋃ j, RelCWComplex.closedCell (C := C) n j := by
      rw [CWComplex.union]
      exact mem_univ _
    obtain ⟨n, i, x, hx, rfl⟩ := mem_iUnion₂.mp hz
    exact ⟨n, hbound n i, .inl i, x, hx, rfl⟩
  have hd (n : ℕ) (i : RelCWComplex.cell C n) :
      Disjoint (M n (.inl i) '' ball 0 1) (topMap a '' ball 0 1) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, _, rfl⟩ ⟨y, hy, he⟩
    have ht := (topMap a).map_source hy
    rw [he] at ht
    apply ht
    rw [← hs]
    exact ⟨_, rfl⟩
  refine ⟨inferInstance, ⟨CWComplex.mkFinite univ I M ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_⟩⟩
  · filter_upwards [Filter.eventually_gt_atTop d] with n hn
    constructor
    rintro (i | ⟨⟨he⟩⟩)
    · exact (not_lt.mpr hn.le) (hbound n i)
    · exact hn.ne he.symm
  · intro n
    have : Finite (RelCWComplex.cell C n) := hfin n
    exact inferInstanceAs (Finite (RelCWComplex.cell C n ⊕ PLift (n = d)))
  · rintro n (i | ⟨⟨he⟩⟩)
    · exact RelCWComplex.source_eq n i
    · subst n
      rfl
  · rintro n (i | ⟨⟨he⟩⟩)
    · exact hf.continuous.comp_continuousOn (RelCWComplex.continuousOn n i)
    · subst n
      exact topMap_cont a
  · rintro n (i | ⟨⟨he⟩⟩)
    · exact intoAmbient_symm hf (RelCWComplex.continuousOn_symm n i)
    · subst n
      exact topMap_inv_cont a
  · rintro ⟨n, i | ⟨⟨he⟩⟩⟩ _ ⟨m, j | ⟨⟨he'⟩⟩⟩ _ hne
    · have hne' : (⟨n, i⟩ : Σ n, RelCWComplex.cell C n) ≠ ⟨m, j⟩ := by
        intro he
        cases he
        exact hne rfl
      change Disjoint ((f ∘ RelCWComplex.map n i) '' ball 0 1)
        ((f ∘ RelCWComplex.map m j) '' ball 0 1)
      rw [image_comp, image_comp]
      exact disjoint_image_of_injective hf.injective
        (CWComplex.pairwiseDisjoint (C := C) (D := ∅) (mem_univ _) (mem_univ _) hne')
    · subst m
      exact hd n i
    · subst n
      exact (hd m j).symm
    · subst n m
      exact (hne rfl).elim
  · rintro n (i | ⟨⟨he⟩⟩) v hv
    · obtain ⟨J, hJ⟩ := CWComplex.mapsTo n i
      obtain ⟨m, hm, hw⟩ := mem_iUnion₂.mp (hJ hv)
      obtain ⟨j, _, x, hx, heq⟩ := mem_iUnion₂.mp hw
      exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨.inl j, x, hx, congrArg f heq⟩⟩
    · subst n
      have ht : topMap a v ∈ S := by
        change diskMap a v ∈ S
        rw [diskMap_eq a (sphere_subset_closedBall hv)]
        exact a.sphere_subset _ hv
      obtain ⟨m, hm, j, hj⟩ := hcov _ ht
      exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨j, hj⟩⟩
  · apply eq_univ_of_forall
    intro y
    by_cases hy : y ∈ S
    · obtain ⟨n, _, i, hi⟩ := hcov _ hy
      exact mem_iUnion₂.mpr ⟨n, i, hi⟩
    · have ht : y ∈ (topMap a).target := hy
      exact mem_iUnion₂.mpr ⟨d, .inr ⟨rfl⟩, (topMap a).symm y,
        ball_subset_closedBall ((topMap a).map_target ht), (topMap a).right_inv ht⟩

/-- The two-sphere with one four-cell attached admits a finite CW structure. -/
theorem sphere_attach_cw {Y : Type} [TopologicalSpace Y] [T2Space Y] {S : Set Y}
    (e : S ≃ₜ EuclSphere 2) (a : CellAttach Y S 4) : CWComplexSpace Y := by
  let : CWComplex (univ : Set (EuclSphere 2)) := CWManifolds.euclSphereCWComplex 2 (by decide)
  let f : EuclSphere 2 → Y := Subtype.val ∘ e.symm
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.symm.isEmbedding
  have hs : range f = S := by
    rw [show f = Subtype.val ∘ e.symm from rfl, range_comp, e.symm.surjective.range_eq,
      image_univ, Subtype.range_val]
  have : Nonempty (EuclSphere 2) := ⟨CWManifolds.euclSphereSouthPole 2⟩
  apply extend_cw a hf hs
  · intro n
    exact inferInstanceAs (Finite (PLift (n = 0 ∨ n = 2)))
  · intro n i
    have hi : n = 0 ∨ n = 2 := (show PLift (n = 0 ∨ n = 2) from i).down
    omega

end TopologyByExample.ComplexPlane

end
end _Consolidated_003

-- Source: ComplexPlane/Cell.lean
section _Consolidated_004

/-!
# Attaching the open affine chart of the complex projective plane

A vector in a real four-ball gives homogeneous coordinates by adjoining a
nonnegative leading coordinate. This coordinate vanishes exactly on the
boundary, so the open ball gives the complement of the coordinate line.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology Metric Function Projectivization
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

private def tailPair (v : Fin 3 → ℂ) : Fin 2 → ℂ := fun i ↦ v i.succ / v 0

private theorem tailPair_mk {v : Fin 3 → ℂ} (hv : v ≠ 0) :
    tailPair (mk ℂ v hv).rep = tailPair v := by
  obtain ⟨a, ha⟩ := exists_smul_eq_mk_rep ℂ v hv
  rw [← ha]
  funext i
  simp only [tailPair, Units.smul_def, Pi.smul_apply, smul_eq_mul]
  exact mul_div_mul_left _ _ a.ne_zero

private theorem tailPair_continuous :
    Continuous (fun p : (Aᶜ : Set Plane) ↦ tailPair p.val.rep) := by
  let π := mk' ℂ (V := Fin 3 → ℂ)
  have hq : IsOpenQuotientMap π := isOpenQuotientMap_mk'
  rw [(hq.restrictPreimage Aᶜ).isQuotientMap.continuous_iff]
  have hn (v : π ⁻¹' Aᶜ) : v.val.val 0 ≠ 0 :=
    fun h ↦ v.prop ((mk_mem_A_iff _ v.val.prop).mpr h)
  change Continuous (fun v : π ⁻¹' Aᶜ ↦ tailPair (mk ℂ v.val.val v.val.prop).rep)
  simp only [tailPair_mk]
  refine continuous_pi fun i ↦ ?_
  have h : Continuous (fun v : π ⁻¹' Aᶜ ↦ v.val.val) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  exact ((continuous_apply _).comp h).div ((continuous_apply _).comp h) hn

private def affVec (z : Fin 2 → ℂ) : Fin 3 → ℂ := ![1, z 0, z 1]

private theorem affVec_ne (z : Fin 2 → ℂ) : affVec z ≠ 0 :=
  fun h ↦ one_ne_zero (congrFun h 0)

/-- The complement of the line at infinity is the affine plane. -/
private def affineChart : (Fin 2 → ℂ) ≃ₜ (Aᶜ : Set Plane) where
  toFun z := ⟨mk ℂ (affVec z) (affVec_ne z),
    fun h ↦ one_ne_zero ((mk_mem_A_iff _ _).mp h)⟩
  invFun p := tailPair p.val.rep
  left_inv z := by
    dsimp only
    rw [tailPair_mk]
    ext i
    fin_cases i <;> simp [tailPair, affVec]
  right_inv p := by
    have h0 : p.val.rep 0 ≠ 0 := fun h ↦ p.prop ((mem_A_iff _).mpr h)
    apply Subtype.ext
    dsimp only
    conv_rhs => rw [← mk_rep p.val]
    rw [mk_eq_mk_iff']
    refine ⟨(p.val.rep 0)⁻¹, ?_⟩
    funext i
    fin_cases i
    · exact inv_mul_cancel₀ h0
    · exact (div_eq_inv_mul (p.val.rep 1) (p.val.rep 0)).symm
    · exact (div_eq_inv_mul (p.val.rep 2) (p.val.rep 0)).symm
  continuous_toFun := by
    refine (continuous_mk ?_ affVec_ne).subtype_mk _
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_const
    · exact continuous_apply 0
    · exact continuous_apply 1
  continuous_invFun := tailPair_continuous

private abbrev E := Fin 4 → ℝ

private def affineLinear : E ≃L[ℝ] (Fin 2 → ℂ) :=
  .ofFinrankEq (by simp [E, Module.finrank_pi_fintype, Complex.finrank_real_complex])

private def height (x : E) : ℝ := Real.sqrt (1 - ‖x‖ ^ 2)

private def homogeneous (x : E) : Fin 3 → ℂ :=
  ![height x, affineLinear x 0, affineLinear x 1]

private theorem homogeneous_ne (x : E) : homogeneous x ≠ 0 := by
  intro h
  have hz : affineLinear x = 0 := by
    funext i
    fin_cases i
    · exact congrFun h 1
    · exact congrFun h 2
  have hx : x = 0 := affineLinear.injective (by rw [hz, map_zero])
  subst x
  simpa only [homogeneous, height, norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      zero_pow, sub_zero, Real.sqrt_one, Complex.ofReal_one, Fin.isValue, map_zero, Pi.zero_apply,
      Matrix.cons_val_zero, one_ne_zero] using congrFun h 0

private def characteristic (x : E) : Plane := mk ℂ (homogeneous x) (homogeneous_ne x)

private theorem characteristic_continuous : Continuous characteristic := by
  apply continuous_mk
  apply continuous_pi
  intro i
  fin_cases i
  · exact Complex.continuous_ofReal.comp
      ((continuous_const.sub (continuous_norm.pow 2)).sqrt)
  · exact (continuous_apply 0).comp affineLinear.continuous
  · exact (continuous_apply 1).comp affineLinear.continuous

private theorem characteristic_boundary (x : E) (hx : x ∈ sphere (0 : E) 1) :
    characteristic x ∈ A := by
  have hn : ‖x‖ = 1 := by simpa only [mem_sphere_iff_norm, sub_zero] using hx
  rw [characteristic, mk_mem_A_iff]
  simp only [homogeneous, height, hn, one_pow, sub_self, Real.sqrt_zero, Complex.ofReal_zero,
      Fin.isValue, Matrix.cons_val_zero]

private def interiorChart : ball (0 : E) 1 ≃ₜ (Aᶜ : Set Plane) :=
  Homeomorph.unitBall.symm.trans (affineLinear.toHomeomorph.trans affineChart)

private theorem interiorChart_eq (x : ball (0 : E) 1) :
    (interiorChart x).val = characteristic x.val := by
  have hx : ‖x.val‖ < 1 := mem_ball_zero_iff.mp x.property
  have hh : height x.val ≠ 0 :=
    Real.sqrt_ne_zero'.mpr (by nlinarith [norm_nonneg x.val])
  change mk ℂ (affVec (affineLinear ((height x.val)⁻¹ • x.val))) (affVec_ne _) =
    mk ℂ (homogeneous x.val) (homogeneous_ne _)
  rw [mk_eq_mk_iff']
  refine ⟨(height x.val : ℂ)⁻¹, ?_⟩
  funext i
  fin_cases i <;> simp [affVec, homogeneous, hh, Complex.real_smul]

/-- Attach a single four-cell along the projective line. -/
theorem plane_attach (ht : T2Space Plane) (e : A ≃ₜ EuclSphere 2) :
    Nonempty (CWComplexes.CellAttach Plane A 4) := by
  have : CompactSpace A := e.symm.compactSpace
  exact ⟨{
    isClosed_A := isCompact_iff_compactSpace.mpr this |>.isClosed
    φ := ⟨fun x ↦ characteristic x.val, characteristic_continuous.comp continuous_subtypeVal⟩
    eBall := interiorChart
    eBall_eq := interiorChart_eq
    sphere_subset := fun x hx ↦ characteristic_boundary _ hx
  }⟩

end TopologyByExample.ComplexPlane

end
end _Consolidated_004

-- Source: ComplexPlane/Polynomial.lean
section _Consolidated_005

/-!
# Multiplication of two projective linear forms

The three coefficients of the product define a point of the projective plane.
Multiplication by the second coordinate in either variable gives the inclusion
of the line at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Topology Projectivization

namespace TopologyByExample.ComplexPlane

private def coeffs (v w : Fin 2 → ℂ) : Fin 3 → ℂ :=
  ![v 0 * w 0, v 0 * w 1 + v 1 * w 0, v 1 * w 1]

private theorem coeffs_ne {v w : Fin 2 → ℂ} (hv : v ≠ 0) (hw : w ≠ 0) :
    coeffs v w ≠ 0 := by
  have ne {x : Fin 2 → ℂ} (h : x ≠ 0) : x 0 ≠ 0 ∨ x 1 ≠ 0 := by
    by_contra! hz
    apply h
    funext i
    fin_cases i
    · exact hz.1
    · exact hz.2
  intro he
  have h₀ : v 0 * w 0 = 0 := congrFun he 0
  have h₁ : v 0 * w 1 + v 1 * w 0 = 0 := congrFun he 1
  have h₂ : v 1 * w 1 = 0 := congrFun he 2
  rcases mul_eq_zero.mp h₀ with h | h
  · have hn := (ne hv).resolve_left (not_not.mpr h)
    rw [h, zero_mul, zero_add] at h₁
    apply hw
    funext i
    fin_cases i
    · exact (mul_eq_zero.mp h₁).resolve_left hn
    · exact (mul_eq_zero.mp h₂).resolve_left hn
  · have hn := (ne hw).resolve_left (not_not.mpr h)
    rw [h, mul_zero, add_zero] at h₁
    apply hv
    funext i
    fin_cases i
    · exact (mul_eq_zero.mp h₁).resolve_right hn
    · exact (mul_eq_zero.mp h₂).resolve_right hn

private def multiply (p : Line × Line) : Plane :=
  mk ℂ (coeffs p.1.rep p.2.rep) (coeffs_ne p.1.rep_ne_zero p.2.rep_ne_zero)

private theorem multiply_mk (v w : Fin 2 → ℂ) (hv : v ≠ 0) (hw : w ≠ 0) :
    multiply (mk ℂ v hv, mk ℂ w hw) = mk ℂ (coeffs v w) (coeffs_ne hv hw) := by
  obtain ⟨a, ha⟩ := exists_smul_eq_mk_rep ℂ v hv
  obtain ⟨b, hb⟩ := exists_smul_eq_mk_rep ℂ w hw
  apply (mk_eq_mk_iff' ℂ _ _ _ _).mpr
  refine ⟨a.val * b.val, ?_⟩
  dsimp only
  rw [← ha, ← hb, Units.smul_def, Units.smul_def]
  funext i
  fin_cases i <;> simp [coeffs] <;> ring

private theorem continuous_multiply : Continuous multiply := by
  have hq := isOpenQuotientMap_mk' (K := ℂ) (V := Fin 2 → ℂ)
  rw [(hq.prodMap hq).isQuotientMap.continuous_iff]
  let V := {v : Fin 2 → ℂ // v ≠ 0}
  have hc : Continuous (fun s : V × V ↦ coeffs s.1.val s.2.val) := by
    have hp (i j : Fin 2) : Continuous (fun s : V × V ↦ s.1.val i * s.2.val j) :=
      ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)).mul
        ((continuous_apply j).comp (continuous_subtypeVal.comp continuous_snd))
    apply continuous_pi
    intro i
    fin_cases i
    · exact hp 0 0
    · exact (hp 0 1).add (hp 1 0)
    · exact hp 1 1
  convert continuous_mk (K := ℂ) hc (fun s ↦ coeffs_ne s.1.property s.2.property) using 1
  funext s
  exact multiply_mk _ _ s.1.property s.2.property

/-- Both coordinate axes map by the inclusion of the projective line. -/
theorem polynomial : ∃ (μ : C(Line × Line, Plane)) (o : Line),
    (∀ x, μ (o, x) = incl x) ∧ ∀ x, μ (x, o) = incl x := by
  have ho : (![0, 1] : Fin 2 → ℂ) ≠ 0 := by simp only [Nat.succ_eq_add_one, Nat.reduceAdd, ne_eq,
      Matrix.cons_eq_zero_iff, one_ne_zero, Matrix.zero_empty, and_true, and_false,
      not_false_eq_true]
  refine ⟨⟨multiply, continuous_multiply⟩, mk ℂ _ ho, ?_, ?_⟩
  · intro x
    induction x using Projectivization.ind with
    | h v hv =>
      dsimp only [incl, ContinuousMap.coe_mk]
      rw [multiply_mk, map_mk, mk_eq_mk_iff']
      refine ⟨1, ?_⟩
      simp only [insertZero, Fin.isValue, LinearMap.coe_mk, AddHom.coe_mk, one_smul, coeffs,
          Matrix.cons_val_zero, zero_mul, Matrix.cons_val_one, Matrix.cons_val_fin_one, one_mul,
          zero_add]
  · intro x
    induction x using Projectivization.ind with
    | h v hv =>
      dsimp only [incl, ContinuousMap.coe_mk]
      rw [multiply_mk, map_mk, mk_eq_mk_iff']
      refine ⟨1, ?_⟩
      simp only [insertZero, Fin.isValue, LinearMap.coe_mk, AddHom.coe_mk, one_smul, coeffs,
          Matrix.cons_val_zero, mul_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, mul_one,
          add_zero]

end TopologyByExample.ComplexPlane

end
end _Consolidated_005

-- Source: ComplexPlane/Topology.lean
section _Consolidated_006

/-!
# Topology of the complex projective plane and its line

The projective quotient is Hausdorff because proportionality is a closed relation,
and compact because each line meets the unit sphere. Invertible linear maps act
transitively on the plane. An affine chart identifies the projective line with
the one-point compactification of the complex numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Topology Set Metric
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

private theorem proj_t2 (n : ℕ) : T2Space (ℙ ℂ (Fin n → ℂ)) := by
  let P := {v : Fin n → ℂ // v ≠ 0}
  have hq := Projectivization.isOpenQuotientMap_mk' (K := ℂ) (V := Fin n → ℂ)
  have h := (hq.prodMap hq).isQuotientMap
  rw [t2_iff_isClosed_diagonal, ← isOpen_compl_iff, ← h.isOpen_preimage,
    preimage_compl, isOpen_compl_iff]
  have he : (Prod.map (Projectivization.mk' ℂ) (Projectivization.mk' ℂ)) ⁻¹'
      diagonal (ℙ ℂ (Fin n → ℂ)) =
      ⋂ i, ⋂ j, {s : P × P | s.1.val i * s.2.val j = s.1.val j * s.2.val i} := by
    dsimp only [P]
    ext s
    simp only [mem_preimage, mem_diagonal_iff, Prod.map_fst, Prod.map_snd, mem_iInter,
      mem_ofPred_eq, Projectivization.mk'_eq_mk, Projectivization.mk_eq_mk_iff']
    constructor
    · rintro ⟨a, ha⟩ i j
      rw [← ha]
      simp only [Pi.smul_apply, smul_eq_mul]
      ring
    · intro hs
      obtain ⟨j, hj⟩ := Function.ne_iff.mp s.2.property
      change s.2.val j ≠ 0 at hj
      refine ⟨s.1.val j / s.2.val j, ?_⟩
      funext i
      rw [Pi.smul_apply, smul_eq_mul, div_mul_eq_mul_div, div_eq_iff hj]
      exact (hs i j).symm
  rw [he]
  dsimp only [P]
  have hc (i j : Fin n) : Continuous (fun s : P × P ↦ s.1.val i * s.2.val j) :=
    ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)).mul
      ((continuous_apply j).comp (continuous_subtypeVal.comp continuous_snd))
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_eq (hc i j) (hc j i)

private theorem proj_compact (n : ℕ) : CompactSpace (ℙ ℂ (Fin n → ℂ)) := by
  let S := sphere (0 : Fin n → ℂ) 1
  have hne (v : S) : v.val ≠ 0 := ne_zero_of_mem_unit_sphere v
  let f (v : S) := Projectivization.mk ℂ v.val (hne v)
  have hf : Continuous f := Projectivization.continuous_mk continuous_subtypeVal hne
  have hs : Function.Surjective f := by
    intro p
    induction p using Projectivization.ind with
    | h v hv =>
      have hn : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
      refine ⟨⟨(‖v‖ : ℂ)⁻¹ • v, ?_⟩, ?_⟩
      · rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, Complex.norm_real, norm_norm,
          inv_mul_cancel₀ hn]
      · exact (Projectivization.mk_eq_mk_iff' ℂ _ v _ hv).mpr ⟨(‖v‖ : ℂ)⁻¹, rfl⟩
  exact hs.compactSpace hf

/-- The complex projective line is compact. -/
theorem line_compact : CompactSpace Line := proj_compact 2

/-- The complex projective plane is Hausdorff. -/
theorem plane_t2 : T2Space Plane := proj_t2 3

/-- The complex projective plane is compact. -/
theorem plane_compact : CompactSpace Plane := proj_compact 3

/-- The punctured vector space is path connected, hence so is the projective plane. -/
theorem plane_path : PathConnectedSpace Plane := by
  have h : 1 < Module.rank ℝ (Fin 3 → ℂ) := by
    rw [← Module.finrank_eq_rank, Module.finrank_pi_fintype]
    norm_num [Complex.finrank_real_complex]
  have : PathConnectedSpace {v : Fin 3 → ℂ // v ≠ 0} :=
    isPathConnected_iff_pathConnectedSpace.mp
      (isPathConnected_compl_singleton_of_one_lt_rank h 0)
  exact Projectivization.isQuotientMap_mk'.surjective.pathConnectedSpace
    Projectivization.continuous_mk'

/-- Projective linear transformations act transitively. -/
theorem plane_homogeneous : HomogeneousSpace Plane := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases h : x = y
  · exact ⟨Homeomorph.refl _, h⟩
  obtain ⟨g, hg, _⟩ := MulAction.is_two_pretransitive_iff.mp
    (Projectivization.linearEquiv_is_two_pretransitive ℂ (Fin 3 → ℂ)) h (Ne.symm h)
  have hcont (f : (Fin 3 → ℂ) ≃ₗ[ℂ] (Fin 3 → ℂ)) :
      Continuous (fun x : Plane ↦ f • x) :=
    Projectivization.continuous_map (f := f.toLinearMap) f.injective
      f.toLinearMap.continuous_of_finiteDimensional
  exact ⟨⟨MulAction.toPerm g, hcont g, hcont g⁻¹⟩, hg⟩

/-- The complex projective plane has two distinct points. -/
theorem plane_nontrivial : Nontrivial Plane := by
  refine ⟨⟨Projectivization.mk ℂ (Pi.single 0 1) (by simp),
    Projectivization.mk ℂ (Pi.single 1 1) (by simp), ?_⟩⟩
  rw [Ne, Projectivization.mk_eq_mk_iff]
  rintro ⟨a, ha⟩
  have h := congrFun ha 0
  simp at h

/-- The complex projective plane is nonempty. -/
theorem plane_nonempty : Nonempty Plane := plane_path.nonempty

/-- The complex projective plane is connected. -/
theorem plane_connected : PreconnectedSpace Plane := by
  have := plane_path
  infer_instance

private def affine (z : ℂ) : Line := OnePoint.equivProjectivization ℂ z

private theorem continuous_affine : Continuous affine := by
  have hc : Continuous (fun z : ℂ ↦ (![z, 1] : Fin 2 → ℂ)) := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_id
    · exact continuous_const
  unfold affine
  simp only [OnePoint.equivProjectivization_apply_coe]
  exact Projectivization.continuous_mk hc _

private theorem isOpenMap_affine : IsOpenMap affine := by
  intro U hU
  let q := Projectivization.mk' ℂ (V := Fin 2 → ℂ)
  let a (x : {v : Fin 2 → ℂ // v ≠ 0}) (i : Fin 2) := x.val i
  have hc (i : Fin 2) : Continuous (fun x ↦ a x i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have he : q ⁻¹' (affine '' U) = {x | a x 1 ≠ 0 ∧ (a x 1)⁻¹ * a x 0 ∈ U} := by
    ext x
    simp only [q, affine, a, mem_preimage, mem_image, ← Equiv.eq_symm_apply,
      Projectivization.mk'_eq_mk, OnePoint.equivProjectivization_symm_apply_mk, mem_ofPred_eq]
    split <;> simp_all
  rw [← Projectivization.isQuotientMap_mk'.isOpen_preimage, he, isOpen_iff_mem_nhds]
  rintro x ⟨h₁, h₂⟩
  have hne : ∀ᶠ y in 𝓝 x, a y 1 ≠ 0 := (hc 1).continuousAt.eventually_ne h₁
  have hmem : ∀ᶠ y in 𝓝 x, (a y 1)⁻¹ * a y 0 ∈ U :=
    (((hc 1).continuousAt.inv₀ h₁).mul (hc 0).continuousAt).eventually (hU.mem_nhds h₂)
  exact hne.and hmem

/-- The projective line is the one-point compactification of the affine chart. -/
theorem line_sphere : Nonempty (Line ≃ₜ EuclSphere 2) := by
  let e := OnePoint.equivProjectivization ℂ
  have : T2Space Line := proj_t2 2
  have := line_compact
  have hf : IsEmbedding affine :=
    (IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_affine
      (e.injective.comp OnePoint.coe_injective) isOpenMap_affine).isEmbedding
  have hr : range affine = {e OnePoint.infty}ᶜ := by
    change range (e ∘ OnePoint.some) = _
    have hs : range (OnePoint.some : ℂ → OnePoint ℂ) = {OnePoint.infty}ᶜ := by
      ext p
      cases p <;> simp
    rw [range_comp, hs, e.image_compl, image_singleton]
  exact ⟨(OnePoint.equivOfIsEmbeddingOfRangeEq _ _ hf hr).symm.trans
    (onePointEquivSphereOfFinrankEq (by simp [Complex.finrank_real_complex]))⟩

end TopologyByExample.ComplexPlane

end
end _Consolidated_006

-- Source: ComplexPlane/Axes.lean
section _Consolidated_007


/-!
# The axes of a product in second homology

For a path-connected space with vanishing first rational homology, a product of two
cycles of augmentation zero has zero second homology class. Thus pushing the product
to another space only requires the restrictions of the map to the two axes.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

namespace TopologyByExample.ComplexPlane

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem low_boundary [PathConnectedSpace X] (hv : Subsingleton (SingularHomology ℚ X 1))
    (x : Total ℚ X) (hx : bd x = 0) (ha : aug x = 0) (n : ℕ) (hn : n ≤ 1) :
    ∃ b, part n x = bd b := by
  have h : hc n (part n x) = 0 := by
    change hc n (inc n (proj n x)) = 0
    rw [hc_inc_proj]
    interval_cases n
    · exact (aug_hc_zero x).mp ha
    · exact Subsingleton.elim _ _
  obtain ⟨b, hb⟩ := rep_hc n (part n x) (bd_part_of_bd_eq_zero x hx n)
    (part_part_same n x)
  exact ⟨b, by simpa only [h, map_zero, sub_zero] using hb⟩

private theorem reduced_product [PathConnectedSpace X]
    (hv : Subsingleton (SingularHomology ℚ X 1)) (F : Cross ℚ X)
    (x y : Total ℚ X) (hx : bd x = 0) (hy : bd y = 0) (ha : aug x = 0) (hb : aug y = 0) :
    hc 2 (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y) = 0 := by
  let g := ContinuousMap.id X
  have pair (m n : ℕ) : hc 2 (F.app g g (part m x) (part n y)) = 0 := by
    by_cases hd : m + n = 2
    · by_cases hm : m ≤ 1
      · obtain ⟨u, hu⟩ := low_boundary hv x hx ha m hm
        have h := F.boundary g g u (part n y)
        rw [diff_apply, bd_part_of_bd_eq_zero y hy n, map_zero, add_zero] at h
        rw [hu, ← h, hc_bd]
      · obtain ⟨u, hu⟩ := low_boundary hv y hy hb n (by omega)
        have hpar : bd (parity (part m x)) = 0 := by
          simpa only [bd_part_of_bd_eq_zero x hx m, map_zero,
              neg_eq_zero] using (parity_bd (part m x)).symm
        have h : bd (F.app g g (parity (part m x)) u) = F.app g g (part m x) (bd u) := by
          simp only [F.boundary, diff_apply, hpar, map_zero, LinearMap.zero_apply, parity_parity,
              zero_add]
        rw [hu, ← h, hc_bd]
    · let z := F.app g g (part m x) (part n y)
      have he : part (m + n) z = z :=
        F.degree g g m n _ _ (part_part_same m x) (part_part_same n y)
      have hz : part 2 z = 0 := by rw [← he, part_part_ne hd]
      exact (hc_inc_proj 2 z).symm.trans (by change hc 2 (part 2 z) = 0; rw [hz, map_zero])
  obtain ⟨S, hS⟩ := sum_parts x
  obtain ⟨T, hT⟩ := sum_parts y
  rw [← hS S Finset.Subset.rfl, ← hT T Finset.Subset.rfl]
  simp only [map_sum, LinearMap.coe_sum, Finset.sum_apply, pair, Finset.sum_const_zero, g]

/-- If a map out of a product agrees with the same map on each axis, its effect on
second homology of product cycles is determined by that map and the two augmentations. -/
theorem axes [PathConnectedSpace X] (hv : Subsingleton (SingularHomology ℚ X 1))
    (F : Cross ℚ X) (μ : C(X × X, Y)) (i : C(X, Y)) (o : X)
    (hl : ∀ x, μ (o, x) = i x) (hr : ∀ x, μ (x, o) = i x)
    (x y : Total ℚ X) (hx : bd x = 0) (hy : bd y = 0) :
    hc 2 (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
      aug y • hc 2 (push i x) + aug x • hc 2 (push i y) := by
  let g := ContinuousMap.id X
  let c := ContinuousMap.const X o
  let a := (hc 2).comp (push (K := ℚ) μ)
  have left (u : Total ℚ X) (hu : bd u = 0) :
      a (F.app g g (pt o) u) = hc 2 (push i u) := by
    let w := F.app g g (pt o) u
    have hw : bd w = 0 := by simp [w, F.boundary, diff_apply, hu]
    have hnat : w = push (Target.both.map c g) (F.app c g (pt o) u) := by
      simpa [w, g, c, pt] using F.nat g g c g (pt o) u
    have hpush : push μ w = push i (push ContinuousMap.snd w) := by
      simp only [hnat, push_push]
      congr 2
      exact ContinuousMap.ext (fun p ↦ hl p.2)
    change hc 2 (push μ w) = _
    rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero]), hc_push _ i _ hu,
      show hc 2 (push ContinuousMap.snd w) = hc 2 u by
        simpa only [aug_pt, one_smul, w, g] using hc_projectedRight F 2 (pt o) u (bd_pt _) hu]
  have right (u : Total ℚ X) (hu : bd u = 0) :
      a (F.app g g u (pt o)) = hc 2 (push i u) := by
    let w := F.app g g u (pt o)
    have hw : bd w = 0 := by simp [w, F.boundary, diff_apply, hu]
    have hnat : w = push (Target.both.map g c) (F.app g c u (pt o)) := by
      simpa [w, g, c, pt] using F.nat g g g c u (pt o)
    have hpush : push μ w = push i (push ContinuousMap.fst w) := by
      simp only [hnat, push_push]
      congr 2
      exact ContinuousMap.ext (fun p ↦ hr p.1)
    change hc 2 (push μ w) = _
    rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero]), hc_push _ i _ hu,
      show hc 2 (push ContinuousMap.fst w) = hc 2 u by
        simpa only [aug_pt, one_smul, w, g] using hc_projectedLeft F 2 u (pt o) hu (bd_pt _)]
  let X' := x - aug x • pt o
  let Y' := y - aug y • pt o
  have hx' : bd X' = 0 := by simp only [map_sub, hx, map_smul, bd_pt, smul_zero, sub_self, X']
  have hy' : bd Y' = 0 := by simp only [map_sub, hy, map_smul, bd_pt, smul_zero, sub_self, Y']
  have h : a (F.app g g X' Y') = 0 := by
    rw [LinearMap.comp_apply, hc_push _ _ _ (by simp [F.boundary, diff_apply, hx', hy'])]
    have hz := reduced_product hv F X' Y' hx' hy' (by simp [X']) (by simp [Y'])
    rw [show hc 2 (F.app g g X' Y') = 0 from hz, map_zero]
  have hp : hc 2 (push i (pt o : Total ℚ X)) = 0 := by
    rw [← hc_inc_proj]
    simp only [pt, push_gen, ContinuousMap.comp_const, proj_gen_of_ne (by decide : 0 ≠ 2), map_zero]
  simp only [X', Y', map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
    left _ hy, left _ (bd_pt _), right _ hx, hp, smul_zero, sub_zero] at h
  rw [sub_sub, sub_eq_zero] at h
  exact h.trans (add_comm _ _)

end TopologyByExample.ComplexPlane

end
end _Consolidated_007

-- Source: ComplexPlane/Square.lean
section _Consolidated_008

/-!
# Evaluating a cup square on a product

Let a map from X × X to Y restrict to the same map on both axes.
Suppose a cocycle on Y pairs with products as the sum of its restrictions
to the axes, weighted by augmentation. Its square then pairs with a
product of two copies of a positive-degree cycle as twice the square
of the pairing on a single axis.

We compute the square by applying the cocycle to its own cap operator.
The comparison of natural operations takes place over X even though
the cap operator is defined over Y.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ComplexPlane

open OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {a : Total ℚ Y →ₗ[ℚ] ℚ} (D : Cap a 1) (F : Cross ℚ X)
  (μ : C(X × X, Y)) (i : C(X, Y))

private def defectMap {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    (f : C(U, X)) (g : C(V, X)) :
    Total ℚ U →ₗ[ℚ] Total ℚ V →ₗ[ℚ] Total ℚ (U × V) :=
  (F.app f g).compr₂ (D.app (μ.comp (f.prodMap g))) -
    ((F.app f g).comp (D.app (i.comp f)) + (F.app f g).compl₂ (D.app (i.comp g)))

private theorem defectMap_apply {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    (f : C(U, X)) (g : C(V, X)) (x : Total ℚ U) (y : Total ℚ V) :
    defectMap D F μ i f g x y =
      D.app (μ.comp (f.prodMap g)) (F.app f g x y) -
        (F.app f g (D.app (i.comp f) x) y + F.app f g x (D.app (i.comp g) y)) := rfl

private def defectOp : Op ℚ X .both where
  app := defectMap D F μ i
  nat f g p q x y := by
    rw [defectMap_apply, defectMap_apply, F.nat, D.nat, D.nat, D.nat,
      F.nat, F.nat, map_sub, map_add]
    rfl

private theorem chainRule_defect : ChainRule (defectOp D F μ i) 1 := by
  intro U V _ _ f g x y
  change bd (defectMap D F μ i f g x y) = 1 • diff (defectMap D F μ i f g) x y
  simp only [diff_apply, defectMap_apply, map_sub, map_add, D.boundary, F.boundary,
    D.sign, one_smul]
  abel

/-- The square of an even cocycle evaluated on a product of cycles. -/
theorem square_pairing (ha : ∀ w, a (bd w) = 0)
    (hp : ∀ x y, bd x = 0 → bd y = 0 →
      a (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
        aug y * a (push i x) + aug x * a (push i y))
    (x : Total ℚ X) (hx : bd x = 0) (h0 : aug x = 0) :
    a (D.app (ContinuousMap.id Y)
      (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x x))) =
        2 * (a (push i x)) ^ 2 := by
  let j := ContinuousMap.id X
  have he : μ.comp (j.prodMap j) = μ := rfl
  have h (u v : Total ℚ X) (hu : bd u = 0) (hv : bd v = 0) :
      aug ((defectOp D F μ i).app j j u v) = 0 := by
    change aug (defectMap D F μ i j j u v) = 0
    rw [defectMap_apply, he, show i.comp j = i from rfl, map_sub, map_add,
      D.augmentation, F.augmentation, F.augmentation, D.augmentation,
      D.augmentation, hp u v hu hv]
    ring
  obtain ⟨z, hz⟩ := null_op (defectOp D F μ i) 1 (one_mul 1)
    (chainRule_defect D F μ i) h x x hx hx
  change defectMap D F μ i j j x x = bd z at hz
  rw [defectMap_apply, he, show i.comp j = i from rfl] at hz
  have hd : bd (D.app i x) = 0 := by rw [D.boundary, hx, map_zero, smul_zero]
  have hw := congrArg (fun c ↦ a (push μ c)) hz
  rw [map_sub, map_add, map_sub, map_add, ← bd_push, ha, hp _ _ hd hx, hp _ _ hx hd,
    D.augmentation, h0, sub_eq_zero] at hw
  rw [D.nat, ContinuousMap.id_comp, hw]
  ring

end TopologyByExample.ComplexPlane

end
end _Consolidated_008

-- Source: ComplexPlane/Action.lean
section _Consolidated_009

/-!
# Self-maps and cycles in a one-dimensional homology group

An endomorphism of a one-dimensional vector space acts by multiplication by
its trace. For a homogeneous cycle, the same scaling law holds after pairing
the pushed-forward cycle with any cocycle.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ComplexPlane

open OpenProblems.Solutions.HSpaceObstruction

variable {X : Type} [TopologicalSpace X]

/-- Trace of the map induced in degree n on rational singular homology. -/
def tr (f : C(X, X)) (n : ℕ) : ℚ :=
  LinearMap.trace ℚ (SingularHomology ℚ X n) (singularHomologyMap ℚ f n).hom

private theorem trace_action {V : Type} [AddCommGroup V] [Module ℚ V]
    (hd : Module.finrank ℚ V = 1) (g : V →ₗ[ℚ] V) (x : V) :
    g x = LinearMap.trace ℚ V g • x := by
  have := Module.finite_of_finrank_pos (show 0 < Module.finrank ℚ V by omega)
  obtain ⟨v, _, h⟩ := finrank_eq_one_iff'.mp hd
  obtain ⟨a, ha⟩ := h (g v)
  have he : g = a • LinearMap.id := by
    ext y
    obtain ⟨b, rfl⟩ := h y
    rw [map_smul, ← ha, smul_comm]
    rfl
  rw [he, map_smul, LinearMap.trace_id, hd]
  simp only [LinearMap.smul_apply, LinearMap.id_coe, id_eq, Nat.cast_one, smul_eq_mul, mul_one]

/-- Pairing a cocycle with the image of a cycle in a degree of rank one. -/
theorem eval_push {n : ℕ} (hd : Module.finrank ℚ (SingularHomology ℚ X n) = 1)
    (f : C(X, X)) (b : Total ℚ X →ₗ[ℚ] ℚ) (hb : ∀ c, b (bd c) = 0)
    (z : Total ℚ X) (hz : bd z = 0) (hn : part n z = z) :
    b (push f z) = tr f n * b z := by
  let c := push f z - tr f n • z
  have hcyc : bd c = 0 := by simp only [map_sub, bd_push, hz, map_zero, map_smul, smul_zero,
      sub_self, c]
  have hpart : part n c = c := by simp only [map_sub, part_push, hn, map_smul, c]
  have hzero : hc n c = 0 := by
    rw [show c = push f z - tr f n • z from rfl, map_sub, hc_push n f z hz, map_smul, sub_eq_zero]
    exact trace_action hd (singularHomologyMap ℚ f n).hom _
  obtain ⟨w, hw⟩ := rep_hc n c hcyc hpart
  rw [hzero, map_zero, sub_zero] at hw
  have he := congrArg b hw
  simpa only [c, hb, map_sub, map_smul, smul_eq_mul, sub_eq_zero] using he

/-- An even-degree homology functional is unchanged by the chain parity involution. -/
theorem parity_two (x : Total ℚ X) : hc 2 (parity x) = hc 2 x := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | single m p =>
    by_cases h : m = 2
    · subst m
      simp only [parity_gen, even_two, Even.neg_pow, one_pow, one_smul]
    · have hw : hc 2 (gen p : Total ℚ X) = 0 := by
        rw [← hc_inc_proj 2, proj_gen_of_ne h, map_zero, map_zero]
      simp only [parity_gen, map_smul, hw, smul_zero]

end TopologyByExample.ComplexPlane

end
end _Consolidated_009

-- Source: ComplexPlane/Degree.lean
section _Consolidated_010

/-!
# A trace identity from the square of a degree-two class

Suppose the second and fourth rational homology groups of Y have rank one.
Let i : X → Y be surjective on second homology, and assume the two copies
of i extend from the axes to a map μ : X × X → Y. If X is path connected
with vanishing first rational homology, every self-map of Y acts in degree
four by the square of its scalar in degree two.

Choose a cycle on X pairing to one with a degree-two class pulled back from Y.
The square of that class evaluates to two on the image of the product cycle.
Postcomposing μ by the self-map computes the evaluation a second way.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ComplexPlane

open OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [PathConnectedSpace X]

/-- An extension over the product detects the square of a degree-two generator. -/
theorem trace_square (h₁ : Subsingleton (SingularHomology ℚ X 1))
    (h₂ : Module.finrank ℚ (SingularHomology ℚ Y 2) = 1)
    (h₄ : Module.finrank ℚ (SingularHomology ℚ Y 4) = 1)
    (i : C(X, Y)) (hi : Function.Surjective (singularHomologyMap ℚ i 2))
    (μ : C(X × X, Y)) (o : X) (hl : ∀ x, μ (o, x) = i x) (hr : ∀ x, μ (x, o) = i x)
    (f : C(Y, Y)) : tr f 4 = (tr f 2) ^ 2 := by
  obtain ⟨e⟩ := Module.nonempty_linearEquiv_of_finrank_eq_one h₂
  obtain ⟨v, hv⟩ := hi (e 1)
  let a : Total ℚ Y →ₗ[ℚ] ℚ := e.symm.toLinearMap.comp (hc 2)
  have ha (w) : a (bd w) = 0 := by simp only [LinearMap.coe_comp, LinearEquiv.coe_toLinearMap,
      Function.comp_apply, hc_bd, map_zero, a]
  have heven (w) : a (parity w) = (-1 : ℚ) ^ 2 * a w := by simp only [LinearMap.coe_comp,
      LinearEquiv.coe_toLinearMap, Function.comp_apply, parity_two, even_two, Even.neg_pow,
      one_pow, one_mul, a]
  have hcap := exists_cap a ha 2 heven (i o)
  rw [neg_one_sq] at hcap
  obtain ⟨D⟩ := hcap
  let b := a.comp (D.app (ContinuousMap.id Y))
  have hb (w) : b (bd w) = 0 := by
    rw [LinearMap.comp_apply, ← one_smul ℚ (D.app _ _), ← D.boundary, ha]
  let z := rep 2 v
  have hz : bd z = 0 := bd_rep _ _
  have hz₂ : part 2 z = z := inc_proj_rep 2 v
  have hz₀ : aug z = 0 := by rw [← hz₂, aug_part_succ]
  have hpair : a (push i z) = 1 := by
    simp only [a, LinearMap.comp_apply, hc_push _ _ _ hz, LinearEquiv.coe_toLinearMap]
    rw [show hc 2 z = v from hc_rep 2 v, hv, e.symm_apply_apply]
  obtain ⟨F⟩ := exists_cross ℚ X
  let j := ContinuousMap.id X
  let w := F.app j j z z
  have hw : bd w = 0 := by simp only [F.boundary, diff_apply, hz, map_zero, LinearMap.zero_apply,
      add_zero, w]
  have hw₄ : part 4 w = w := F.degree j j 2 2 z z hz₂ hz₂
  have sq (g : C(X × X, Y)) (u : C(X, Y)) (gl : ∀ x, g (o, x) = u x)
      (gr : ∀ x, g (x, o) = u x) : b (push g w) = 2 * (a (push u z)) ^ 2 := by
    refine square_pairing D F g u ha ?_ z hz hz₀
    intro x y hx hy
    simp only [a, LinearMap.comp_apply, axes h₁ F g u o gl gr x y hx hy, map_add, map_smul,
      smul_eq_mul]
  have hw₂ := sq μ i hl hr
  rw [hpair, one_pow, mul_one] at hw₂
  have hf := sq (f.comp μ) (f.comp i) (fun x ↦ congrArg f (hl x)) (fun x ↦ congrArg f (hr x))
  rw [← push_push, ← push_push,
    eval_push h₄ f b hb _ (by simp only [bd_push, hw, map_zero]) (by rw [part_push, hw₄]),
    eval_push h₂ f a ha _ (by simp [hz]) (by rw [part_push, hz₂]), hw₂, hpair] at hf
  linarith

end TopologyByExample.ComplexPlane

end
end _Consolidated_010

-- Source: ComplexPlane/Fixed.lean
section _Consolidated_011

/-!
# Fixed points on the complex projective plane

The projective line is the two-sphere at infinity in the cell decomposition.
Multiplication of two linear forms extends its inclusion on both coordinate axes.
The resulting trace identity gives the Lefschetz number 1 + d + d², which is
positive for every rational value of d.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

open CWComplexes

/-- The projective line maps homeomorphically onto the line at infinity. -/
def lineEquiv : Line ≃ₜ A := by
  have := plane_t2
  have := line_compact
  exact (incl.continuous.isClosedEmbedding incl_injective).isEmbedding.toHomeomorph

/-- The complex projective plane is a CW complex. -/
theorem plane_cw : CWComplexSpace Plane := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  exact sphere_attach_cw g a

/-- Its two positive-dimensional homology generators lie in degrees two and four.
The generator in degree two comes from the coordinate inclusion. -/
theorem plane_homology :
    Function.Bijective (singularHomologyMap ℚ incl 2) ∧
      Module.finrank ℚ (SingularHomology ℚ Plane 2) = 1 ∧
      Module.finrank ℚ (SingularHomology ℚ Plane 4) = 1 ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology ℚ Plane n) := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  obtain ⟨hi, h⟩ := attach_homology a g
  refine ⟨?_, h⟩
  have he : incl = (mvInclUToX A).comp lineEquiv.toContinuousMap := by
    ext x
    rfl
  rw [he, singularHomologyMap_comp]
  exact hi.comp (homotopyEquivSingularHomologyEquiv ℚ lineEquiv.toHomotopyEquiv 2).bijective

/-- The projective line represents a nonzero rational homology class. -/
theorem plane_not_acyclic : ¬ RationallyAcyclicSpace Plane := by
  intro h
  have := h.vanish 2 (by decide)
  have he := plane_homology.2.1
  rw [Module.finrank_zero_of_subsingleton] at he
  contradiction

private theorem trace_zero_degree {X : Type} [TopologicalSpace X] [PathConnectedSpace X]
    (f : C(X, X)) : tr f 0 = 1 := by
  let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
  have : Module.Finite ℚ (SingularHomology ℚ X 0) := Module.Finite.equiv e.symm
  have h₀ : (singularHomologyMap ℚ f 0).hom = LinearMap.id :=
    LinearMap.ext fun x ↦ e.injective (singularHomologyZeroAug_naturality ℚ f x)
  rw [tr, h₀, LinearMap.trace_id, e.finrank_eq, Module.finrank_self, Nat.cast_one]

private theorem trace_vanish {X : Type} [TopologicalSpace X] (f : C(X, X)) (n : ℕ)
    (h : Subsingleton (SingularHomology ℚ X n)) : tr f n = 0 := by
  have hz : (singularHomologyMap ℚ f n).hom = 0 := LinearMap.ext fun _ ↦ Subsingleton.elim _ _
  rw [tr, hz, map_zero]

/-- The Lefschetz number of a self-map of the complex projective plane. -/
theorem plane_number (f : C(Plane, Plane)) :
    Lefschetz.number f = 1 + tr f 2 + (tr f 2) ^ 2 := by
  have := plane_path
  obtain ⟨e⟩ := line_sphere
  have := euclSphere_pathConnected 1
  have := pathConnectedSpace_of_homotopyEquiv e.toHomotopyEquiv
  have := singularHomology_euclSphere_subsingleton ℚ 2 (by decide) 1 (by decide) (by decide)
  have h₁ : Subsingleton (SingularHomology ℚ Line 1) :=
    (homotopyEquivSingularHomologyEquiv ℚ e.toHomotopyEquiv 1).toEquiv.subsingleton
  obtain ⟨hi, h₂, h₄, hv⟩ := plane_homology
  obtain ⟨μ, o, hl, hr⟩ := polynomial
  have hs := trace_square h₁ h₂ h₄ incl hi.2 μ o hl hr f
  rw [Lefschetz.number_eq_sum f 4 (fun n hn ↦ hv n (by omega) (by omega) (by omega))]
  change (∑ n ∈ Finset.range (4 + 1), (-1 : ℚ) ^ n * tr f n) = _
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_one, trace_zero_degree,
    trace_vanish f 1 (hv 1 (by decide) (by decide) (by decide)),
    trace_vanish f 3 (hv 3 (by decide) (by decide) (by decide)), hs]
  ring

/-- Every continuous self-map of the complex projective plane has a fixed point. -/
theorem plane_fixedPoint : FixedPointProperty Plane := by
  have := plane_compact
  have := plane_cw
  refine ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ ?_⟩
  rw [plane_number]
  exact ne_of_gt (by nlinarith [sq_nonneg (2 * tr (X := Plane) ⟨f, hf⟩ 2 + 1)])

end TopologyByExample.ComplexPlane

end
end _Consolidated_011

-- Source: ComplexPlane/Properties.lean
section _Consolidated_012

/-!
# Further properties of the complex projective plane

The same open cover used in the homology calculation proves simple connectivity.
The identity has Lefschetz number three. Together with the Euler characteristic
obstruction this rules out an H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

open CWComplexes

/-- Attaching a four-cell to a two-sphere leaves the space simply connected. -/
theorem simplyConnected_attach {Y : Type} [TopologicalSpace Y] [T2Space Y] {S : Set Y}
    (a : CellAttach Y S 4) (e : S ≃ₜ EuclSphere 2) : SimplyConnectedSpace Y := by
  let U : Set Y := {a.center}ᶜ
  let V : Set Y := Sᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have hv : IsOpen V := a.isClosed_A.isOpen_compl
  have hc : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x = a.center
    · exact Or.inr (h.symm ▸ a.center_mem_compl)
    · exact Or.inl h
  let eu := a.puncturedHomotopyEquiv.trans e.toHomotopyEquiv
  let ei : ContinuousMap.HomotopyEquiv (U ∩ V : Set Y) (EuclSphere 3) :=
    a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere 3).trans (piSphereHomeomorphEuclSphere 3).toHomotopyEquiv)
  have := euclSphere_pathConnected 2
  have := pathConnectedSpace_of_homotopyEquiv ei
  have : SimplyConnectedSpace U :=
    eu.simplyConnectedSpace_iff.mpr CWManifolds.sphere_simplyConnected
  have : ContractibleSpace V := a.openCell_contractible
  have : SimplyConnectedSpace V := contractible_simplyConnected
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover hu hv hc

/-- The projective plane is simply connected. -/
theorem plane_simplyConnected : SimplyConnectedSpace Plane := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  exact simplyConnected_attach a g

/-- The integral homology of the projective plane is torsion-free in every degree. -/
theorem plane_torsionFreeHomology : TorsionFreeHomologySpace Plane := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  exact attach_integral a g

private theorem tr_id {Y : Type} [TopologicalSpace Y] (n : ℕ)
    [Module.Finite ℚ (SingularHomology ℚ Y n)] :
    tr (ContinuousMap.id Y) n = (Module.finrank ℚ (SingularHomology ℚ Y n) : ℚ) := by
  rw [tr, singularHomologyMap_id]
  exact LinearMap.trace_id _ _

/-- If the Euler characteristic vanishes, the identity has Lefschetz number zero. -/
theorem number_id_of_euler_zero {Y : Type} [TopologicalSpace Y]
    (h : EulerCharacteristicZeroSpace Y) : Lefschetz.number (ContinuousMap.id Y) = 0 := by
  obtain ⟨N, hN, hf, hs⟩ := h.out
  change ∑ᶠ n : ℕ, (-1 : ℚ) ^ n * tr (ContinuousMap.id Y) n = 0
  rw [finsum_eq_sum_of_support_subset _ (s := Finset.range N) ?_]
  · simp_rw [tr_id]
    exact_mod_cast hs
  · intro n hn
    apply Finset.mem_range.mpr
    by_contra! hle
    have := hN n hle
    exact hn (by simp [tr_id, Module.finrank_zero_of_subsingleton])

/-- The Euler characteristic, computed as the Lefschetz number of the identity, is three. -/
theorem plane_number_id : Lefschetz.number (ContinuousMap.id Plane) = 3 := by
  have h := plane_homology.2.1
  have := Module.finite_of_finrank_pos (show 0 < Module.finrank ℚ
    (SingularHomology ℚ Plane 2) by omega)
  rw [plane_number, tr_id, h]
  norm_num

theorem plane_not_euler_zero : ¬ EulerCharacteristicZeroSpace Plane := by
  intro h
  have he := number_id_of_euler_zero h
  rw [plane_number_id] at he
  norm_num at he

theorem plane_not_integrally_acyclic : ¬ AcyclicSpace Plane :=
  fun _ ↦ plane_not_acyclic acyclic_rationallyAcyclic

theorem plane_not_contractible : ¬ ContractibleSpace Plane :=
  fun _ ↦ plane_not_acyclic contractible_rationallyAcyclic

theorem plane_not_hSpace : ¬ AdmitsHSpaceStructure Plane := by
  have := plane_cw
  have := plane_compact
  have := plane_path
  intro h
  exact plane_not_euler_zero
    (OpenProblems.Solutions.HSpaceObstruction.euler_zero_of_nonacyclic plane_not_integrally_acyclic)

theorem plane_not_aspherical : ¬ AsphericalSpace Plane := by
  have := plane_cw
  have := plane_compact
  have := plane_simplyConnected
  exact fun _ ↦ plane_not_contractible AsphericalCW.contractible

theorem plane_not_dimAtMostOne : ¬ DimAtMostOneSpace Plane := by
  have := plane_cw
  have := plane_compact
  have := plane_path
  exact fun _ ↦ plane_not_aspherical cw_compact_connected_dimAtMostOne_aspherical

end TopologyByExample.ComplexPlane

end
end _Consolidated_012
