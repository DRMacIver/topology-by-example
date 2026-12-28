/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MayerVietorisNaturality
public import Mathlib.Topology.Covering.Quotient
import all TopologyByExample.Theorems.CWHopf

/-!
# Descending a singular chain map through a covering

For a quotient covering, projection is surjective on singular chains
and two lifts of a simplex are translates. Any chain map invariant
under translations descends, with arbitrary commutative coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SingularDescent

open CategoryTheory CWComplexes.CoverTransfer

universe u

variable (R : Type) [CommRing R] {D X Y G : Type u}
  [TopologicalSpace D] [TopologicalSpace X] [TopologicalSpace Y]
  [Group G] [MulAction G D] {p : C(D, X)} (hp : IsQuotientCoveringMap p G)

include hp

private theorem surjective (n : ℕ) :
    Function.Surjective (concreteMapChain R p n) := by
  intro z
  refine ⟨z.mapDomain (Function.surjInv (onto hp n)), ?_⟩
  change Finsupp.mapDomain (π hp n) _ = _
  rw [← Finsupp.mapDomain_comp, Function.comp_surjInv, Finsupp.mapDomain_id]

/-- The projection of a quotient covering induces an epimorphism of
singular chain complexes. -/
theorem epi : Epi (concreteSingularChainMap R p) :=
  HomologicalComplex.epi_of_epi_f _ fun n ↦
    (ModuleCat.epi_iff_surjective _).mpr (surjective R hp n)

omit hp in
/-- The action of an element on the covering space. -/
def translate [ContinuousConstSMul G D] (g : G) : C(D, D) :=
  ⟨(g • ·), continuous_const_smul g⟩

variable [ContinuousConstSMul G D]
  (k : concreteSingularChainComplex R D ⟶ concreteSingularChainComplex R Y)
  (h : ∀ g : G, concreteSingularChainMap R (translate g) ≫ k = k)

include h

private theorem factor (n : ℕ) :
    ∃ f : (concreteSingularChainComplex R X).X n ⟶ (concreteSingularChainComplex R Y).X n,
      (concreteSingularChainMap R p).f n ≫ f = k.f n := by
  let l := Finsupp.lmapDomain R R (Function.surjInv (onto hp n))
  refine ⟨ModuleCat.ofHom l ≫ k.f n, ?_⟩
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  refine Finsupp.induction_linear x (by simp) (fun a b ha hb ↦ by
    simp only [map_add, ha, hb]) fun s r ↦ ?_
  obtain ⟨g, hg⟩ := (orbit hp n _ s).mp (Function.surjInv_eq (onto hp n) (π hp n s))
  have hs : l (concreteMapChain R p n (Finsupp.single s r)) =
      concreteMapChain R (translate g) n (Finsupp.single s r) := by
    simp only [l, concreteMapChain_single, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
    exact congrArg (fun σ ↦ Finsupp.single σ r) hg.symm
  change k.f n (l (concreteMapChain R p n (Finsupp.single s r))) = k.f n _
  rw [hs]
  exact congrArg (fun m ↦ m.f n (Finsupp.single s r)) (h g)

/-- A singular chain map invariant under translations descends to the
quotient. -/
theorem descend :
    ∃ t : concreteSingularChainComplex R X ⟶ concreteSingularChainComplex R Y,
      concreteSingularChainMap R p ≫ t = k := by
  choose f hf using factor R hp k h
  have hcomm (i j : ℕ) :
      f i ≫ (concreteSingularChainComplex R Y).d i j =
        (concreteSingularChainComplex R X).d i j ≫ f j := by
    let a := concreteSingularChainMap R p
    have : Epi (a.f i) := (ModuleCat.epi_iff_surjective _).mpr (surjective R hp i)
    apply (cancel_epi (a.f i)).mp
    rw [← Category.assoc, a.comm_assoc]
    rw [show a.f i ≫ f i = _ from hf i, show a.f j ≫ f j = _ from hf j, k.comm]
  exact ⟨{ f := f, comm' := fun i j _ ↦ hcomm i j },
    HomologicalComplex.hom_ext _ _ hf⟩

end TopologyByExample.SingularDescent
