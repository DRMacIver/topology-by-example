/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularDescent.Descent
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A transfer from a finite family of maps

Suppose the deck transformations of a covering permute a finite
family of maps from the covering space to the same target. Their sum
on singular chains descends to a transfer. A suitable family detects
homology classes carried by a map in the opposite direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SingularDescent

open CategoryTheory

universe u

variable (R : Type) [CommRing R] {D X Y G : Type u}
  [TopologicalSpace D] [TopologicalSpace X] [TopologicalSpace Y]
  [Group G] [MulAction G D] {p : C(D, X)} (hp : IsQuotientCoveringMap p G)
  {ι : Type*} (w : ι → C(D, Y))
  (hw : ∀ g : G, ∃ σ : Equiv.Perm ι, ∀ i x, w i (g • x) = w (σ i) x)

include hp hw

/-- If deck transformations permute the maps, their sum descends to
a transfer on singular chains. -/
theorem transfer [Fintype ι] :
    ∃ t : concreteSingularChainComplex R X ⟶ concreteSingularChainComplex R Y,
      concreteSingularChainMap R p ≫ t = ∑ i, concreteSingularChainMap R (w i) := by
  have := hp.toContinuousConstSMul
  refine descend R hp _ fun g ↦ ?_
  obtain ⟨σ, hσ⟩ := hw g
  rw [Preadditive.comp_sum]
  refine Eq.trans ?_ (Equiv.sum_comp σ (fun i ↦ concreteSingularChainMap R (w i)))
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [concreteSingularChainMap_comp]
  exact congrArg (concreteSingularChainMap R) (ContinuousMap.ext (hσ i))

variable [Finite ι] {Z H : Type u} [TopologicalSpace Z] [Group H] [MulAction H Z]
  {r : C(Z, Y)} (hr : IsQuotientCoveringMap r H)
  (a : C(Z, D)) (j : C(Y, X)) (hj : j.comp r = p.comp a)
  (o : ι) (ho : (w o).comp a = r)
  (e : C(Y, Y)) (he : ∀ i, i ≠ o → e.comp ((w i).comp a) = (w i).comp a)

include hr hj ho he

private theorem corrected :
    ∃ t : concreteSingularChainComplex R X ⟶ concreteSingularChainComplex R Y,
      concreteSingularChainMap R j ≫ t = 𝟙 _ - concreteSingularChainMap R e := by
  let := Fintype.ofFinite ι
  obtain ⟨t, ht⟩ := transfer R hp w hw
  let c := 𝟙 _ - concreteSingularChainMap R e
  refine ⟨t ≫ c, ?_⟩
  have := epi R hr
  apply (cancel_epi (concreteSingularChainMap R r)).mp
  rw [concreteSingularChainMap_comp_assoc, hj, ← concreteSingularChainMap_comp,
    Category.assoc, ← Category.assoc (concreteSingularChainMap R p), ht, ← Category.assoc,
    Preadditive.comp_sum, Preadditive.sum_comp]
  simp only [concreteSingularChainMap_comp]
  rw [Finset.sum_eq_single_of_mem o (Finset.mem_univ _), ho]
  intro i _ hi
  unfold c
  rw [Preadditive.comp_sub, Category.comp_id,
    concreteSingularChainMap_comp, he i hi, sub_self]

/-- A family of maps detecting one chosen lift modulo a self-map
induces a left inverse on the kernel of that self-map in homology. -/
theorem split (n : ℕ) :
    ∃ t : SingularHomology R X n ⟶ SingularHomology R Y n,
      singularHomologyMap R j n ≫ t = 𝟙 _ - singularHomologyMap R e n := by
  obtain ⟨t, ht⟩ := corrected R hp w hw hr a j hj o ho e he
  let F := HomologicalComplex.homologyFunctor (ModuleCat.{u} R) (ComplexShape.down ℕ) n
  let A := singularHomologyIsoConcrete R X n
  let B := singularHomologyIsoConcrete R Y n
  refine ⟨A.hom ≫ F.map t ≫ B.inv, ?_⟩
  have h₁ : singularHomologyMap R j n ≫ A.hom =
      B.hom ≫ F.map (concreteSingularChainMap R j) :=
    singularHomologyIsoConcrete_naturality R j n
  have h₂ : singularHomologyMap R e n ≫ B.hom =
      B.hom ≫ F.map (concreteSingularChainMap R e) :=
    singularHomologyIsoConcrete_naturality R e n
  rw [← Category.assoc, h₁, Category.assoc, ← Category.assoc (F.map _), ← F.map_comp,
    ht, F.map_sub, F.map_id, ← Category.assoc, Preadditive.comp_sub, ← h₂]
  change (B.hom ≫ 𝟙 _ - singularHomologyMap R e n ≫ B.hom) ≫ B.inv = _
  rw [Category.comp_id, Preadditive.sub_comp, B.hom_inv_id, Category.assoc,
    B.hom_inv_id, Category.comp_id]

assert_standard_axioms transfer
assert_standard_axioms split

end TopologyByExample.SingularDescent
