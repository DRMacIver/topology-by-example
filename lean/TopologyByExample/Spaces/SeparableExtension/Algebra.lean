/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableExtension.Base
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Spaces.RigidBouquetPlane

/-!
# Algebraic topology of the strongly connected extension

The finer space has the same singular simplicial set and the same fundamental
groups. Every simplex, path and homotopy of paths lifts to the finer space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace CategoryTheory Convexity

namespace TopologyByExample.SeparableExtension

variable {X : Type} [TopologicalSpace X] (o : X)

private def changeTopology : C(Point o true, Point o false) :=
  ⟨forget o, continuous_forget o⟩

private theorem singular : IsIso (TopCat.toSSet.map (TopCat.ofHom (changeTopology o))) := by
  refine @NatIso.isIso_of_isIso_app _ _ _ _ _ _ _ ?_
  intro n
  apply (isIso_iff_bijective _).mpr
  let U := TopCat.toSSetObjEquiv (TopCat.of (Point o true)) n
  let V := TopCat.toSSetObjEquiv (TopCat.of (Point o false)) n
  constructor
  · intro p q he
    apply U.injective
    ext x
    apply (forget o).injective
    exact congrArg (fun f ↦ V f x) he
  · intro p
    let q := V p
    let W := StdSimplex ℝ (Fin (n.unop.len + 1))
    have : SecondCountableTopology W :=
      (StdSimplex.isEmbedding_toFun_comp_weights ℝ _).secondCountableTopology
    let f : C(W, Point o true) := ⟨(forget o).symm ∘ q, lift_continuous q.continuous⟩
    refine ⟨U.symm f, V.injective ?_⟩
    ext x
    change forget o (U (U.symm f) x) = q x
    rw [U.apply_symm_apply]
    exact (forget o).apply_symm_apply _

private def homology (n : ℕ) :
    SingularHomology ℤ (Point o true) n ≃ₗ[ℤ] SingularHomology ℤ (Point o false) n := by
  let F := (SSet.chainComplexFunctor (ModuleCat.{0} ℤ)).obj (ModuleCat.of ℤ (ULift.{0} ℤ))
  let H := HomologicalComplex.homologyFunctor (ModuleCat.{0} ℤ) (ComplexShape.down ℕ) n
  have := singular o
  exact (H.mapIso (F.mapIso (asIso (TopCat.toSSet.map (TopCat.ofHom
    (changeTopology o)))))).toLinearEquiv

/-- Finite generation of total homology passes to the extension. -/
theorem fgHomology (h : FinitelyGeneratedHomologySpace X) :
    FinitelyGeneratedHomologySpace (Point o false) := by
  have h' := (CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv (equiv o)).mp h
  obtain ⟨N, hn⟩ := h'.bounded
  refine ⟨⟨N, fun n hN ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hn n hN
    exact (homology o n).symm.toEquiv.subsingleton
  · have := h'.fg n
    exact Module.Finite.equiv (homology o n)

private theorem lift_path {x : Point o true} (p q : Path x x)
    (h : (p.map (continuous_forget o)).Homotopic (q.map (continuous_forget o))) :
    p.Homotopic q := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toFun := (forget o).symm ∘ H
    continuous_toFun := lift_continuous H.continuous
    map_zero_left := fun t ↦ by
      change (forget o).symm (H (0, t)) = p t
      exact (congrArg (forget o).symm (H.map_zero_left t)).trans ((forget o).symm_apply_apply _)
    map_one_left := fun t ↦ by
      change (forget o).symm (H (1, t)) = q t
      exact (congrArg (forget o).symm (H.map_one_left t)).trans ((forget o).symm_apply_apply _)
    prop' := fun t u hu ↦ by
      change (forget o).symm (H (t, u)) = p u
      rw [ContinuousMap.HomotopyRel.eq_fst H t hu]
      exact (forget o).symm_apply_apply _
  }⟩

private theorem bijective (x : Point o true) :
    Function.Bijective (FundamentalGroup.map (changeTopology o) x) := by
  constructor
  · rintro ⟨u⟩ ⟨v⟩
    refine Quotient.inductionOn₂ u v fun p q h ↦ ?_
    apply congrArg End.of
    apply Quotient.sound
    apply lift_path o
    exact Quotient.exact (congrArg End.asHom h)
  · rintro ⟨u⟩
    refine Quotient.inductionOn u fun p ↦ ?_
    let q : Path x x := {
      toFun := (forget o).symm ∘ p
      continuous_toFun := lift_continuous p.continuous
      source' := by rw [Function.comp_apply, p.source]; exact (forget o).symm_apply_apply _
      target' := by rw [Function.comp_apply, p.target]; exact (forget o).symm_apply_apply _ }
    refine ⟨End.of ⟦q⟧, ?_⟩
    apply congrArg End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl p).cast (by ext t; exact ((forget o).apply_symm_apply (p t)).symm)
      rfl⟩

/-- Finite generation of every fundamental group descends to the original space. -/
theorem fgFundamental (h : FinitelyGeneratedFundamentalGroupSpace (Point o false)) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  constructor
  intro x
  have := h.out (changeTopology o (includeOld o x))
  let φ := MulEquiv.ofBijective _ (bijective o (includeOld o x))
  have : Group.FG (FundamentalGroup (Point o true) (includeOld o x)) :=
    Group.fg_of_surjective (f := φ.symm.toMonoidHom) φ.symm.surjective
  exact Group.fg_of_surjective (fundamental_leftInverse (includeOld o) (collapse o)
    (fun _ ↦ rfl) x).surjective

/-- The inclusion is injective on fundamental groups, so torsion in the
original space survives the extension. -/
theorem torsionFree (h : TorsionFreeFundamentalGroupSpace (Point o false)) :
    TorsionFreeFundamentalGroupSpace X := by
  constructor
  intro x g n hn hg
  let i := FundamentalGroup.mapOfEq (includeOld o) (rfl : includeOld o x = includeOld o x)
  let j := FundamentalGroup.map (changeTopology o) (includeOld o x)
  apply (fundamental_leftInverse (includeOld o) (collapse o) (fun _ ↦ rfl) x).injective
  apply (bijective o (includeOld o x)).injective
  change j (i g) = j (i 1)
  rw [map_one, map_one]
  exact h.out _ _ n hn (by rw [← map_pow, ← map_pow, hg, map_one, map_one])

/-- Acyclicity passes to the strongly connected extension. -/
theorem acyclic (h : AcyclicSpace X) : AcyclicSpace (Point o false) := by
  have h' := (CWComplexes.acyclicSpace_iff_of_homotopyEquiv (equiv o)).mp h
  have := h'.pathConnected
  refine ⟨(forget o).surjective.pathConnectedSpace (continuous_forget o), fun n hn ↦ ?_⟩
  have := h'.vanish n hn
  exact (homology o n).symm.toEquiv.subsingleton

end TopologyByExample.SeparableExtension
