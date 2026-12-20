/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Corner
public import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Fundamental groups and singular homology of the modified cubes

Continuity from a simplex or an interval is unchanged by the coarsening. Thus
the singular simplicial sets agree and paths lift to the contractible cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory AlgebraicTopology

namespace TopologyByExample.PilotCorner

variable (r : Rule)

local instance : ContractibleSpace Cube := by
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨0, ⟨⟨⟨fun p i ↦ unitInterval.symm p.1 * p.2 i, ?_⟩, ?_, ?_⟩⟩⟩
  · fun_prop
  · intro u
    ext i
    simp
  · intro u
    ext i
    simp

/-- Each modification is a continuous image of the path-connected ordinary cube. -/
theorem pathConnectedSpace : PathConnectedSpace (Space r) :=
  (WithTopology.toTopology_surjective (topology r)).pathConnectedSpace continuous_up

/-- Lift any two paths and transport a homotopy back to the modification. -/
theorem simplyConnectedSpace : SimplyConnectedSpace (Space r) := by
  refine simply_connected_iff_paths_homotopic'.mpr ⟨pathConnectedSpace r, ?_⟩
  intro x y p q
  let lift (γ : Path x y) : Path (down x) (down y) :=
    ⟨⟨down ∘ γ, continuous_of_sequential γ.continuous⟩,
      congrArg down γ.source, congrArg down γ.target⟩
  exact (SimplyConnectedSpace.paths_homotopic (lift p) (lift q)).map
    (⟨up r, continuous_up⟩ : C(Cube, Space r))

/-- The torsion-free fundamental group condition holds, even at exceptional corners. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace (Space r) := by
  have := simplyConnectedSpace r
  exact CWComplexes.simplyConnected_torsionFreeFundamentalGroup

/-- The coarsening induces an isomorphism on singular simplicial sets. -/
def singularSetIso :
    TopCat.toSSet.obj (TopCat.of Cube) ≅ TopCat.toSSet.obj (TopCat.of (Space r)) := by
  let f : TopCat.of Cube ⟶ TopCat.of (Space r) := TopCat.ofHom ⟨up r, continuous_up⟩
  have h : IsIso (TopCat.toSSet.map f) := by
    suffices ∀ n, IsIso ((TopCat.toSSet.map f).app n) from NatIso.isIso_of_isIso_app _
    intro n
    rw [isIso_iff_bijective]
    let d := TopCat.toSSetObjEquiv (TopCat.of Cube) n
    let e := TopCat.toSSetObjEquiv (TopCat.of (Space r)) n
    constructor
    · intro a b hab
      apply d.injective
      ext x : 1
      exact congrArg (fun s ↦ down (e s x)) hab
    · intro s
      let g := e s
      have := (Convexity.StdSimplex.isEmbedding_toFun_comp_weights ℝ
        (Fin (n.unop.len + 1))).firstCountableTopology
      let p : C(_, Cube) := ⟨down ∘ g, continuous_of_sequential g.continuous⟩
      refine ⟨d.symm p, e.injective ?_⟩
      ext x : 1
      change up r (d (d.symm p) x) = g x
      rw [Equiv.apply_symm_apply]
      rfl
  exact asIso (TopCat.toSSet.map f)

/-- Homology is unchanged in every degree with arbitrary commutative coefficients. -/
def singularHomologyIso (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R Cube n ≅ SingularHomology R (Space r) n :=
  (HomologicalComplex.homologyFunctor _ _ n).mapIso
    (((SSet.chainComplexFunctor.{0} (ModuleCat.{0} R)).obj
      (ModuleCat.of R (ULift.{0} R))).mapIso (singularSetIso r))

/-- All positive integral homology groups vanish. -/
theorem acyclicSpace : AcyclicSpace (Space r) := by
  refine ⟨pathConnectedSpace r, fun n hn ↦ ?_⟩
  have := (CWComplexes.contractible_acyclic (X := Cube)).vanish n hn
  exact (singularHomologyIso r ℤ n).toLinearEquiv.toEquiv.symm.subsingleton

/-- The first homology vanishes. -/
theorem trivialFirstHomologySpace : TrivialFirstHomologySpace (Space r) := by
  have := acyclicSpace r
  exact CWComplexes.acyclic_trivialFirstHomology

/-- Homology is finitely generated and bounded. -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace (Space r) := by
  have := acyclicSpace r
  exact CWComplexes.acyclic_finitelyGeneratedHomology

end TopologyByExample.PilotCorner
