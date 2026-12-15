/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWSuspensionCells
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# Suspension of the real projective plane

Suspension moves integral torsion up one degree, while the two cones
form an open cover giving simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWManifolds CWComplexes CWSuspension

/-- The unreduced suspension of the real projective plane. -/
abbrev SuspendedPlane := CWSuspension RealProjectivePlane

theorem CWSuspension.not_free {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [PathConnectedSpace X] (hx : ¬TorsionFreeHomologySpace X) :
    ¬TorsionFreeHomologySpace (CWSuspension X) := by
  intro h
  apply hx
  refine ⟨fun n x k hk he ↦ ?_⟩
  cases n with
  | zero =>
    let e : SingularHomology ℤ X 0 ≃ₗ[ℤ] ℤ :=
      pathConnectedSingularHomologyZeroEquiv ℤ
    have hs := congrArg e he
    rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
    apply e.injective
    rw [map_zero]
    exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hk)
  | succ n =>
    let e := (shift (X := X) ℤ (Nat.succ_pos n)).symm
    apply e.injective
    rw [map_zero]
    exact h.out _ _ k hk (by rw [← map_nsmul, he, map_zero])

namespace SuspendedPlane

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

theorem nonempty : Nonempty SuspendedPlane := inferInstance

theorem compact : CompactSpace SuspendedPlane := inferInstance

theorem cwComplexSpace : CWComplexSpace SuspendedPlane := by
  obtain ⟨c⟩ := realProjectivePlane_cwComplexSpace.cw
  let := c
  exact CWSuspension.cw

theorem simply : SimplyConnectedSpace SuspendedPlane := CWSuspension.simplyConnected

attribute [local instance] simply

theorem connected : PreconnectedSpace SuspendedPlane := inferInstance

theorem trivialFirst : TrivialFirstHomologySpace SuspendedPlane :=
  simplyConnected_trivialFirstHomology

theorem torsion : ¬TorsionFreeHomologySpace SuspendedPlane :=
  CWSuspension.not_free realProjectivePlane_not_torsionFreeHomology

theorem rational : RationallyAcyclicSpace SuspendedPlane := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  match n with
  | 0 => omega
  | 1 =>
    let := lower_contractible (X := RealProjectivePlane)
    let := upper_contractible (X := RealProjectivePlane)
    let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
      (convex_Ioo (0 : ℝ) 1).contractibleSpace (nonempty_Ioo.mpr zero_lt_one)
    let := (middle (X := RealProjectivePlane)).symm.pathConnectedSpace
    exact mayerVietoris_trivial_H1_of_pathConnected_inter ℚ (open_away 1) (open_away 0) cover
  | n+2 =>
    have := realProjectivePlane_rationallyAcyclic.vanish (n + 1) (Nat.succ_pos n)
    exact (shift ℚ (Nat.succ_pos n)).toEquiv.subsingleton

end SuspendedPlane

namespace CWSuspension

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private def move (e : X ≃ₜ X) (f : I ≃ₜ I) (z : CWSuspension X) :=
  q (e (base z), f (ht z))

private theorem move_q (e : X ≃ₜ X) (f : I ≃ₜ I) (x : X) (t : I) :
    move e f (q (x,t)) = q (e x, f t) := by
  apply (eq_iff _ _ _ _).mpr
  refine ⟨rfl, ?_⟩
  by_cases h0 : t = 0
  · subst t
    exact (PolishSpaces.unitInterval_homeomorph_maps_zero f).imp_right Or.inl
  by_cases h1 : t = 1
  · subst t
    have h := PolishSpaces.unitInterval_homeomorph_maps_zero (unitInterval.symmHomeomorph.trans f)
    change f (unitInterval.symm 0) = 0 ∨ f (unitInterval.symm 0) = 1 at h
    rw [unitInterval.symm_zero] at h
    exact h.imp_right Or.inl
  exact Or.inr (Or.inr (congrArg e (base_q h0 h1)))

private theorem move_cont (e : X ≃ₜ X) (f : I ≃ₜ I) : Continuous (move e f) := by
  apply quotient.continuous_iff.mpr
  rw [show move e f ∘ q = fun p ↦ q (e p.1, f p.2) from funext fun p ↦ move_q e f p.1 p.2]
  fun_prop

/-- The action on the suspension of homeomorphisms of the base and the interval. -/
private def action (e : X ≃ₜ X) (f : I ≃ₜ I) : CWSuspension X ≃ₜ CWSuspension X where
  toFun := move e f
  invFun := move e.symm f.symm
  left_inv z := by obtain ⟨⟨x,t⟩,rfl⟩ := onto z; simp [move_q]
  right_inv z := by obtain ⟨⟨x,t⟩,rfl⟩ := onto z; simp [move_q]
  continuous_toFun := move_cont e f
  continuous_invFun := move_cont e.symm f.symm

theorem not_hfpp (h : ¬ HomeomorphismFixedPointProperty X) :
    ¬ HomeomorphismFixedPointProperty (CWSuspension X) := by
  intro hs
  apply h
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨z,hz⟩ := hs.out (action e unitInterval.symmHomeomorph)
  obtain ⟨⟨x,t⟩,rfl⟩ := onto z
  change move _ _ _ = _ at hz
  rw [move_q,eq_iff] at hz
  change unitInterval.symm t = t ∧ _ at hz
  refine ⟨x, ?_⟩
  rcases hz with ⟨ht, h | h | h⟩
  · have h0 := ht.symm.trans h
    simp [h0] at ht
  · have h0 := ht.symm.trans h
    simp [h0] at ht
  · exact h

theorem orbits [Nonempty X] [HomogeneousSpace X] : FinitelyManyOrbitsSpace (CWSuspension X) := by
  obtain ⟨s,hs,hs'⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    HomeoGroups.unitInterval_finitelyManyOrbits
  let a := Classical.arbitrary X
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨(fun t ↦ q (a,t)) '' s, hs.image _, fun z ↦ ?_⟩
  obtain ⟨⟨x,t⟩,rfl⟩ := onto z
  obtain ⟨b,hb,f,hf⟩ := hs' t
  obtain ⟨e,he⟩ := HomogeneousSpace.out a x
  refine ⟨q (a,b), ⟨b,hb,rfl⟩, action e f, ?_⟩
  change move e f _ = _
  rw [move_q, he, hf]

end CWSuspension
namespace CWSuspension

private theorem torsionCompl {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d)
    (hc : ContractibleSpace ({ca.center}ᶜ : Set Y)) (n : ℕ) (hn : 1 ≤ n)
    (x : SingularHomology ℤ Y (n + 1)) (r : ℕ) (hr : r ≠ 0) (hx : r • x = 0) : x = 0 := by
  let U : Set Y := {ca.center}ᶜ
  let V : Set Y := Aᶜ
  have hU : IsOpen U := isClosed_singleton.isOpen_compl
  have hV : IsOpen V := ca.isClosed_A.isOpen_compl
  have hUV : U ∪ V = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y = ca.center
    · subst hy; exact Or.inr ca.center_mem_compl
    · exact Or.inl hy
  have : ContractibleSpace (V : Set Y) := ca.openCell_contractible
  let e := mayerVietorisIsoOfContractibleCover ℤ hU hV hUV hn
  apply e.injective
  rw [map_zero]
  cases d with
  | zero =>
    have : IsEmpty (U ∩ V : Set Y) := by
      refine ⟨fun ⟨y,hy,hv⟩ ↦ hy ?_⟩
      exact ca.compl_eq_singleton_zero ▸ hv
    exact @Subsingleton.elim _ (isEmpty_singularHomology_subsingleton ℤ n) _ _
  | succ k =>
    let f : SingularHomology ℤ (U ∩ V : Set Y) n ≃ₗ[ℤ] SingularHomology ℤ (EuclSphere k) n :=
      (Homeomorph.singularHomologyEquiv ℤ ca.interHomeomorphPuncturedBall n).trans <|
        (homotopyEquivSingularHomologyEquiv ℤ (puncturedBallHomotopyEquivSphere k) n).trans
          (Homeomorph.singularHomologyEquiv ℤ (piSphereHomeomorphEuclSphere k) n)
    apply f.injective
    rw [map_zero]
    by_cases hk : k = 0
    · subst k
      have : Subsingleton (SingularHomology ℤ Bool n) :=
        totallyDisconnected_singularHomology_subsingleton ℤ hn
      have : Subsingleton (SingularHomology ℤ (EuclSphere 0) n) :=
        (Homeomorph.singularHomologyEquiv ℤ euclSphereZeroHomeomorphBool n).toEquiv.subsingleton
      exact Subsingleton.elim _ _
    by_cases he : n = k
    · subst k
      let g := singularHomologyEuclSphereTopEquiv ℤ n hn
      have hh := congrArg (fun y ↦ g (f (e y))) hx
      simp only [map_nsmul, map_zero, nsmul_eq_mul] at hh
      apply g.injective
      rw [map_zero]
      exact (mul_eq_zero.mp hh).resolve_left (by exact_mod_cast hr)
    have := singularHomology_euclSphere_subsingleton ℤ k (by omega) n (by omega) he
    exact Subsingleton.elim _ _

private theorem free {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [SimplyConnectedSpace X] [h : CWComplexSpace X] [HomogeneousSpace X]
    (p : X) (hp : ContractibleSpace ({p}ᶜ : Set X)) : TorsionFreeHomologySpace X := by
  classical
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  have hfin : Finite (Σ n, hCW.cell n) :=
    (Topology.CWComplex.finite_iff_finite_cells).mp cw_compact_finiteCells
  have : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, hCW.cell n)), cwOpenCell c.1 c.2) = Set.univ := by
    have hEq : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = Set.univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (Set.univ : Set X))
    ext x
    simp only [Finset.mem_univ, Set.iUnion_true, Set.mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [hEq]; trivial
    simp only [Set.mem_iUnion] at hx ⊢
    obtain ⟨n, i, hxi⟩ := hx
    exact ⟨⟨n, i⟩, hxi⟩
  let S : Finset (Σ n, hCW.cell n) := Finset.univ
  have hne : S.Nonempty := by
    have hp' : p ∈ ⋃ c ∈ S, cwOpenCell c.1 c.2 := by unfold S; rw [hall]; trivial
    obtain ⟨c,hc,_⟩ := mem_iUnion₂.mp hp'
    exact ⟨c,hc⟩
  obtain ⟨c,_,_,_,⟨ca⟩⟩ := cw_peel_max_cell S hne (by unfold S; rw [hall]; exact isClosed_univ)
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  obtain ⟨f,hf⟩ := HomogeneousSpace.out (e ca.center) p
  let g := e.trans f
  let j : ({ca.center}ᶜ : Set ↥(⋃ c ∈ S, cwOpenCell c.1 c.2)) ≃ₜ ({p}ᶜ : Set X) :=
    g.subtype (fun y ↦ by
      change y ≠ ca.center ↔ g y ≠ p
      rw [← show g ca.center = p from hf, g.injective.ne_iff])
  have hc := j.contractibleSpace_iff.mpr hp
  refine ⟨fun n x r hr hx ↦ ?_⟩
  match n with
  | 0 =>
    let k : SingularHomology ℤ X 0 ≃ₗ[ℤ] ℤ := pathConnectedSingularHomologyZeroEquiv ℤ
    have hs := congrArg k hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
    apply k.injective
    rw [map_zero]
    exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hr)
  | 1 => exact (simplyConnected_trivialFirstHomology (X := X)).out.elim x 0
  | n+2 =>
    let k := (Homeomorph.singularHomologyEquiv ℤ e (n + 2)).symm
    apply k.injective
    rw [map_zero]
    exact torsionCompl ca hc (n + 1) (Nat.succ_pos n) _ r hr (by rw [← map_nsmul,hx,map_zero])

end CWSuspension

theorem CWSuspension.not_homogeneous {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [PathConnectedSpace X] [CWComplexSpace (CWSuspension X)] (hx : ¬TorsionFreeHomologySpace X) :
    ¬HomogeneousSpace (CWSuspension X) := by
  have := CWSuspension.simplyConnected (X := X)
  intro h
  let p : CWSuspension X := q (Classical.arbitrary X, 0)
  have he : ({p}ᶜ : Set (CWSuspension X)) = away 0 := by
    ext z
    obtain ⟨⟨x,t⟩,rfl⟩ := onto z
    change q (x,t) ≠ q (_,0) ↔ t ≠ 0
    by_cases ht : t = 0 <;> simp [eq_iff, ht]
  exact CWSuspension.not_free hx (CWSuspension.free p (by rw [he]; exact upper_contractible))

namespace SuspendedPlane

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous simply cwComplexSpace

theorem orbits : FinitelyManyOrbitsSpace SuspendedPlane := CWSuspension.orbits

theorem nonhomogeneous : ¬HomogeneousSpace SuspendedPlane := by
  have := realProjectivePlane_rationallyAcyclic.pathConnected
  exact CWSuspension.not_homogeneous realProjectivePlane_not_torsionFreeHomology

end SuspendedPlane
end TopologyByExample
