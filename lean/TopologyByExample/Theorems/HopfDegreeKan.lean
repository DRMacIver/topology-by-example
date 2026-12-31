/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
public import TopologyByExample.Theorems.SingularHomologyBase

/-!
# Detecting the homotopy class of one pointed simplex

When all lower homotopy groups vanish, two pointed simplices in the
first relevant degree have equal homotopy classes if their difference
bounds. We transport the homotopy-valued map on Kan chains to the
concrete singular complex and evaluate it on the two generators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open CategoryTheory Limits Simplicial SSet

namespace TopologyByExample.HurewiczKan

open PiComparison KanHomotopy

universe u

variable {X : TopCat.{u}} {n : ℕ}

private def kanIso (X : TopCat.{u}) :
    (TopCat.toSSet.obj X).chainComplex intModule.{u} ≅ concreteSingularChainComplex ℤ X :=
  singularChainComplexIsoConcrete ℤ X

private theorem inverse_single (s : TopCat.toSSet.obj X _⦋n⦌) :
    (kanIso X).inv.f n
      (Finsupp.single (X.toSSetObjEquiv _ s) 1) =
    (TopCat.toSSet.obj X).ιChainComplex (R := intModule.{u}) s (ULift.up 1) := by
  let e := kanIso X
  let g := (TopCat.toSSet.obj X).ιChainComplex (R := intModule.{u}) s
  have he : e.hom.f n (g (ULift.up 1)) = Finsupp.single (X.toSSetObjEquiv _ s) 1 :=
    singularChainComplexIsoConcrete_hom_f_ι_apply ℤ X n s 1
  have hid : e.hom.f n ≫ e.inv.f n = 𝟙 _ := congrArg (fun f ↦ f.f n) e.hom_inv_id
  change e.inv.f n _ = g (ULift.up 1)
  rw [← he, ← ConcreteCategory.comp_apply, hid]
  rfl

variable {x : (TopCat.toSSet.obj X) _⦋0⦌}
  {H : (l : ℕ) → TopCat.toSSet.obj X _⦋l⦌ → ℕ → TopCat.toSSet.obj X _⦋l + 1⦌}
  (hH : IsDeformation x (n + 2) H)

private def onChains :
    (concreteSingularChainComplex ℤ X).X (n + 2) ⟶ piModule n (TopCat.toSSet.obj X) x :=
  (kanIso X).inv.f (n + 2) ≫ endMap hH

private theorem onChains_boundary (b : ConcreteChain ℤ X (n + 3)) :
    onChains hH (concreteBoundary ℤ X (n + 2) b) = 0 := by
  have hz : (concreteSingularChainComplex ℤ X).d (n + 3) (n + 2) ≫ onChains hH = 0 := by
    rw [onChains, ← Category.assoc, ← HomologicalComplex.Hom.comm, Category.assoc,
      d_endMap, comp_zero]
  rw [concreteSingularChainComplex_d_succ] at hz
  exact congrArg (fun g ↦ g b) hz

private theorem onChains_simplex (p : (TopCat.toSSet.obj X).PtSimplex (n + 2) x) :
    onChains hH (Finsupp.single (realize p.map) 1) = Additive.ofMul (π.mk p) := by
  rw [onChains, ConcreteCategory.comp_apply, realize, inverse_single,
    ← ConcreteCategory.comp_apply, ι_endMap, summand_apply, one_smul, ← mk_eq_mk_endPt]

/-- In a path connected space with lower pointed simplices null, a boundary
between two pointed simplices gives a homotopy relative to their faces. -/
theorem relStruct_of_boundary [PathConnectedSpace X] (x₀ : X)
    (hnull : ∀ k, k + 1 < n + 2 →
      ∀ e : (TopCat.toSSet.obj X).PtSimplex (k + 1) (basePt x₀),
        Nonempty (e.RelStruct₀ .const))
    (p q : (TopCat.toSSet.obj X).PtSimplex (n + 2) (basePt x₀))
    (hb : Finsupp.single (realize p.map) 1 - Finsupp.single (realize q.map) 1 ∈
      LinearMap.range (concreteBoundary ℤ X (n + 2))) :
    Nonempty (p.RelStruct₀ q) := by
  obtain ⟨H, hH⟩ := exists_isDeformation (basePt x₀) (n + 2) (exists_edge x₀) hnull
  obtain ⟨b, hb⟩ := hb
  have he := onChains_boundary hH b
  rw [hb, map_sub, onChains_simplex, onChains_simplex, sub_eq_zero] at he
  exact π.mk_eq_mk_iff.mp (Additive.ofMul.injective he)

end TopologyByExample.HurewiczKan
