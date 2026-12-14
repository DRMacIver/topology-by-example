/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTorusEquiv
public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.CWGraphRank
public import TopologyByExample.Spaces.CWCompactLandmarks
import Mathlib.LinearAlgebra.FreeModule.PID

/-!
# Abelian aspherical compact CW complexes

The fundamental group is free abelian of finite rank. Comparing the universal
cover with the coordinatewise exponential covering identifies the homotopy type
with that of a finite product of circles, including the point in rank zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Function TopologyByExample.CWManifolds

namespace TopologyByExample.CWComplexes

universe u

private lemma pi_cover {E X G : Type*} [TopologicalSpace E] [TopologicalSpace X]
    [Group G] [MulAction G E] {p : E → X} (hp : IsQuotientCoveringMap p G) (n : ℕ) :
    IsQuotientCoveringMap (fun y : Fin n → E ↦ p ∘ y) (Fin n → G) := by
  have := hp.toContinuousConstSMul
  have hc : Continuous (fun y : Fin n → E ↦ p ∘ y) :=
    continuous_pi fun i ↦ hp.continuous.comp (continuous_apply i)
  have ho : IsOpenMap (fun y : Fin n → E ↦ p ∘ y) :=
    IsOpenMap.piMap (f := fun _ : Fin n ↦ p)
      (fun _ ↦ hp.isCoveringMap.isOpenMap) (Eventually.of_forall fun _ ↦ hp.surjective)
  have hs : Surjective (fun y : Fin n → E ↦ p ∘ y) := by
    intro y
    choose z hz using fun i ↦ hp.surjective (y i)
    exact ⟨z, funext hz⟩
  refine { toIsQuotientMap := ho.isQuotientMap hc hs
           continuous_const_smul := ?_
           apply_eq_iff_mem_orbit := ?_
           disjoint := ?_ }
  · intro g
    exact continuous_pi fun i ↦ (continuous_const_smul (g i)).comp (continuous_apply i)
  · intro a b
    constructor
    · intro h
      choose g hg using fun i ↦ hp.apply_eq_iff_mem_orbit.mp (congrFun h i)
      exact ⟨g, funext hg⟩
    · rintro ⟨g, rfl⟩
      exact funext fun i ↦ hp.map_smul (g i)
  · intro e
    choose U hu hd using fun i ↦ hp.disjoint (e i)
    refine ⟨univ.pi U, ?_, ?_⟩
    · rw [nhds_pi]
      exact Filter.pi_mem_pi (finite_univ) fun i _ ↦ hu i
    · rintro g ⟨_, ⟨d, h, rfl⟩, h'⟩
      exact funext fun i ↦ hd i (g i) ⟨_, ⟨d i, h i (mem_univ _), rfl⟩, h' i (mem_univ _)⟩

private abbrev Period := Multiplicative (AddSubgroup.zmultiples (2 * Real.pi))

private def periodEquiv (n : ℕ) : Multiplicative (Fin n → ℤ) ≃* (Fin n → Period) := by
  let e : Multiplicative (Fin n → ℤ) ≃* (Fin n → Multiplicative ℤ) :=
    { toFun := fun a i ↦ Multiplicative.ofAdd (a.toAdd i)
      invFun := fun a ↦ Multiplicative.ofAdd fun i ↦ (a i).toAdd
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      map_mul' := fun _ _ ↦ rfl }
  exact e.trans (MulEquiv.piCongrRight fun _ ↦
    (AddSubgroup.zmultiplesEquivInt (show 2 * Real.pi ≠ 0 by positivity)).symm.toMultiplicative)

private lemma free_abelian {M : Type*} [AddCommGroup M] [m : Module ℤ M]
    [Module.Finite ℤ M] (h : ∀ a : M, ∀ n : ℕ, n ≠ 0 → n • a = 0 → a = 0) :
    ∃ n : ℕ, Nonempty (M ≃+ (Fin n → ℤ)) := by
  have : Module.IsTorsionFree ℤ M := by
    rw [Module.isTorsionFree_iff_smul_eq_zero]
    intro r a hra
    have hm : m = AddCommGroup.toIntModule M := Subsingleton.elim _ _
    subst m
    by_cases hr : r = 0
    · exact Or.inl hr
    right
    apply h a r.natAbs (by omega)
    rw [← natCast_zsmul, Int.natCast_natAbs]
    rcases le_total 0 r with hr | hr
    · rw [abs_of_nonneg hr, hra]
    · rw [abs_of_nonpos hr, neg_smul, hra, neg_zero]
  have : Module.Free ℤ M := Module.free_of_finite_type_torsion_free'
  exact ⟨_, ⟨(Module.finBasis ℤ M).equivFun.toAddEquiv⟩⟩

variable {X : Type u} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [PreconnectedSpace X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X]

private lemma deck_equiv (x : X) :
    ∃ n : ℕ, Nonempty ((FundamentalGroup X x)ᵐᵒᵖ ≃* (Fin n → Period)) := by
  have : Nonempty X := ⟨x⟩
  have := cw_connected_nonempty_pathConnected (X := X)
  have := (cw_compact_finitelyGeneratedHomology (X := X)).fg 1
  let e := abelianFundamentalGroupMulEquivH1 x
  have h (a : SingularHomology ℤ X 1) (n : ℕ) (hn : n ≠ 0) (ha : n • a = 0) : a = 0 := by
    have hh : (Multiplicative.ofAdd a) ^ n = 1 := ha
    have h1 := (cw_compact_connected_aspherical_torsionFree (X := X)).out x
      (e.symm (Multiplicative.ofAdd a)) n hn (by rw [← map_pow, hh, map_one])
    exact Multiplicative.ofAdd.injective (e.symm.injective (h1.trans (map_one e.symm).symm))
  obtain ⟨n, ⟨b⟩⟩ := free_abelian h
  let f := (MulEquiv.op e).trans MulOpposite.opMulEquiv.symm
  exact ⟨n, ⟨(f.trans b.toMultiplicative).trans (periodEquiv n)⟩⟩

/-- A nonempty compact connected aspherical CW complex with abelian fundamental
group has the homotopy type of a finite-dimensional torus. -/
theorem cw_abelian_aspherical_torus [Nonempty X] :
    ∃ n : ℕ, Nonempty (ContinuousMap.HomotopyEquiv X (Fin n → Circle)) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have := cw_t2 (X := X)
  have := cw_locallyPathConnected (X := X)
  have := cw_connected_nonempty_pathConnected (X := X)
  have := contractible_pathCover x
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  obtain ⟨n, ⟨f⟩⟩ := deck_equiv x
  have hq := pi_cover Circle.isAddQuotientCoveringMap_exp.toMultiplicative n
  exact ⟨n, homotopyEquiv_of_regularCovers hp hq f⟩

private def torusSucc (n : ℕ) : (Fin (n + 1) → Circle) ≃ₜ Circle × (Fin n → Circle) where
  toEquiv := (Fin.consEquiv fun _ : Fin (n + 1) ↦ Circle).symm
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
  continuous_invFun := by
    apply continuous_pi
    intro i
    cases i using Fin.cases with
    | zero => exact continuous_fst
    | succ i => exact (continuous_apply i).comp continuous_snd

/-- The homology of a finite product of circles is torsion-free. -/
theorem torus_torsionFreeHomology (n : ℕ) : TorsionFreeHomologySpace (Fin n → Circle) := by
  induction n with
  | zero => exact subsingleton_torsionFreeHomology
  | succ n ih =>
    exact (Homeomorph.torsionFreeHomologySpace_iff (torusSucc n)).mpr
      (circleProd_torsionFreeHomology _)

/-- The Euler characteristic of a positive-dimensional torus is zero. -/
theorem torus_eulerZero (n : ℕ) : EulerCharacteristicZeroSpace (Fin (n + 1) → Circle) := by
  induction n with
  | zero =>
    exact (Homeomorph.eulerCharacteristicZeroSpace_iff
      (Homeomorph.piUnique (fun _ : Fin 1 ↦ Circle))).mpr circle_eulerCharacteristicZero
  | succ n ih =>
    exact (Homeomorph.eulerCharacteristicZeroSpace_iff (torusSucc (n + 1))).mpr
      (circleProd_eulerCharacteristicZero_of_eulerCharacteristicZero _)

/-- Every compact connected aspherical CW complex with abelian fundamental group
has torsion-free integral homology. -/
theorem cw_abelian_aspherical_torsionFreeHomology : TorsionFreeHomologySpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact subsingleton_torsionFreeHomology
  obtain ⟨n, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  let e : ULift.{u} (Fin n → Circle) ≃ₜ (Fin n → Circle) := Homeomorph.ulift
  exact (torsionFreeHomologySpace_iff_of_homotopyEquiv
    (f.trans e.symm.toHomotopyEquiv)).mpr
    ((Homeomorph.torsionFreeHomologySpace_iff e).mpr (torus_torsionFreeHomology n))

/-- If noncontractible, a compact connected aspherical CW complex with abelian
fundamental group has Euler characteristic zero. -/
theorem cw_abelian_aspherical_eulerZero (hn : ¬ContractibleSpace X) :
    EulerCharacteristicZeroSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact subsingleton_not_contractible_eulerCharacteristicZero hn
  obtain ⟨n, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  match n with
  | 0 =>
    have : ContractibleSpace (Fin 0 → Circle) := nonempty_subsingleton_contractible
    exact (hn (contractibleSpace_of_homotopyEquiv f)).elim
  | n + 1 =>
    let e : ULift.{u} (Fin (n + 1) → Circle) ≃ₜ (Fin (n + 1) → Circle) := Homeomorph.ulift
    exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
      (f.trans e.symm.toHomotopyEquiv)).mpr
      ((Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr (torus_eulerZero n))

/-- A compact connected aspherical CW complex with abelian fundamental group and
at least two points admits an H-space structure. -/
theorem cw_abelian_aspherical_hSpace (h : ¬Subsingleton X) : AdmitsHSpaceStructure X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
  obtain ⟨_, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  exact cw_compact_hSpace_of_group_homotopyEquiv f

end TopologyByExample.CWComplexes
