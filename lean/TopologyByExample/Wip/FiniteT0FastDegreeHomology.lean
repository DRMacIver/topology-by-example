/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastDegreeSmall
public import TopologyByExample.Wip.FiniteT0FastHigmanSphere
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Collapsing the two Higman factors of the torus attachment

Over the original circle a principal preimage retracts onto a product
of the Higman model and a contractible interval. Over the cone point it
retracts onto the second Higman model. Every other principal preimage
has a least element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Degree

open Set CategoryTheory McCord FastCap CWComplexes HigmanAspherical HomologyCert.DegreeCone

private def forget : C(Model, Small) where
  toFun
    | left (left x) => left (left x.1)
    | left (right y) => left (right y)
    | left (mid z) => left (mid z)
    | right _ => right PUnit.unit
    | mid a => mid a
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    rintro ((x | y | a) | u | b) ((v | w | z) | q | r) h <;>
      first | exact h | exact h.1 | exact True.intro

private def fibreRetraction (c : C₈) :
    ComparableRetraction (forget ⁻¹' Ici (left (left c))) (Ici c × H) where
  r
    | ⟨left (left x), t⟩ => (⟨x.1, t⟩, x.2)
    | ⟨left (right _), t⟩ => False.elim t
    | ⟨left (mid z), t⟩ => (⟨z.1, t⟩, (f z).2)
    | ⟨right _, t⟩ => False.elim t
    | ⟨mid _, t⟩ => False.elim t
  i x := ⟨left (left (x.1.val, x.2)), x.1.property⟩
  mr := by
    rintro ⟨(x | y | a) | u | b, i⟩ ⟨(v | w | z) | q | r, j⟩ h <;>
      first | exact False.elim i | exact False.elim j | exact False.elim h |
        exact ⟨h.1, h.2⟩ | exact ⟨h.1, (f.monotone h).2⟩
  mi _ _ h := ⟨h.1, h.2⟩
  fix _ := rfl
  comparable := Or.inl (by
    rintro ⟨(x | y | a) | u | b, i⟩ <;> first | exact False.elim i | exact ⟨le_rfl, le_rfl⟩)

private theorem fibre (z : Small) : AcyclicSpace (forget ⁻¹' Ici z) := by
  rcases z with (x | y | a) | u | b
  · have := contractibleSpace_Ici x
    exact (acyclicSpace_iff_of_homotopyEquiv (fibreRetraction x).equiv).mpr
      (prod_acyclic_iff_of_contractible_left.mpr hop_acyclic)
  · have he : forget ⁻¹' Ici (left (right y)) = Ici (left (right y)) := by
      ext v
      rcases v with (v | v | v) | v | v <;> rfl
    rw [he]
    have := contractibleSpace_Ici (left (right y) : Model)
    exact contractible_acyclic
  · have he : forget ⁻¹' Ici (left (mid a)) = Ici (left (mid a)) := by
      ext v
      rcases v with (v | v | v) | v | v <;> rfl
    rw [he]
    have := contractibleSpace_Ici (left (mid a) : Model)
    exact contractible_acyclic
  · have he : forget ⁻¹' Ici (right u) = V attach FreeSeam.attachment := by
      ext v
      rcases v with (v | v | v) | v | v <;> rfl
    rw [he]
    exact (acyclicSpace_iff_of_homotopyEquiv (second _ _).equiv).mpr hop_acyclic
  · have he : forget ⁻¹' Ici (mid b) = Ici (mid b) := by
      ext v
      rcases v with (v | v | v) | v | v <;> rfl
    rw [he]
    have := contractibleSpace_Ici (mid b : Model)
    exact contractible_acyclic

private def compare (R : Type) [CommRing R]
    (vanish : ∀ (X : Type) [TopologicalSpace X], AcyclicSpace X →
      ∀ n, 1 ≤ n → Subsingleton (SingularHomology R X n)) (n : ℕ) :
    SingularHomology R Model n ≃ₗ[R] SingularHomology R code.Space n := by
  have h : QuasiIso (concreteSingularChainMap R forget) := by
    apply quasiIso_of_principalOpen
    intro x
    have := (fibre x).pathConnected
    have := contractibleSpace_Ici x
    exact quasiIso_of_vanishing R (vanish _ (fibre x)) (vanish _ contractible_acyclic) _
  have := (quasiIso_concreteSingularChainMap_iff R forget).mp h n
  exact (asIso (singularHomologyMap R forget n)).toLinearEquiv.trans
    (homotopyEquivSingularHomologyEquiv R (homeomorphOfOrderIso order).toHomotopyEquiv n)

theorem homology : RationallyAcyclicSpace Model ∧ TrivialFirstHomologySpace Model ∧
    ¬ TorsionFreeHomologySpace Model := by
  let e := compare ℤ (fun _ _ h ↦ h.vanish)
  have hq := agrees.rationallyAcyclic.mpr rfl
  have h1 := (agrees.trivialFirstHomology.mpr rfl).out
  refine ⟨⟨model_connected, fun n hn ↦ ?_⟩, ⟨(e 1).injective.subsingleton⟩, fun h ↦ ?_⟩
  · have := hq.vanish n hn
    let q := compare ℚ (fun _ _ h ↦ (acyclic_rationallyAcyclic (h := h)).vanish)
    exact (q n).injective.subsingleton
  · apply Bool.false_ne_true
    apply agrees.torsionFreeHomology.mp
    refine ⟨fun n y k hk hky ↦ ?_⟩
    have h0 : k • (e n).symm y = 0 := by rw [← map_nsmul, hky, map_zero]
    exact (e n).symm.injective (by rw [map_zero]; exact h.out n _ k hk h0)

assert_standard_axioms homology

end TopologyByExample.FinitePoset.DoubleCylinder.Degree
