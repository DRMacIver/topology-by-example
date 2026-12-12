/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastPuncturedSmall
public import TopologyByExample.Wip.FiniteT0FastAcyclicProduct
public import TopologyByExample.Wip.FiniteT0FastHigmanSphere
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Acyclicity after replacing the torus by its axes

Forget the Higman factors. Over a principal open of either circle
the preimage retracts onto a product of that open and the Higman
space. Over an axis point the preimage has a minimum. Thus the
projection to the small cylinder induces a homology isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Punctured

open Set CategoryTheory McCord FastCap CWComplexes HigmanAspherical

private def project : C(Model, Small) where
  toFun
    | left x => left x.2
    | right y => right y.1
    | mid z => mid z
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    rintro (x | y | a) (u | v | b) t <;> first | exact t | exact t.2 | exact t.1

private def firstFibre (c : Circle) :
    ComparableRetraction (project ⁻¹' Ici (left c)) (H × Ici c) where
  r
    | ⟨left x, t⟩ => (x.1, ⟨x.2, t⟩)
    | ⟨right _, t⟩ => False.elim t
    | ⟨mid z, t⟩ => ((f z.val).1, ⟨z.val.2, t⟩)
  i x := ⟨left (x.1, x.2.val), x.2.property⟩
  mr := by
    rintro ⟨x | y | a, u⟩ ⟨z | w | b, v⟩ t <;>
      first | exact False.elim u | exact False.elim v | exact False.elim t |
        exact ⟨t.1, t.2⟩ | exact ⟨(f.monotone t).1, t.2⟩
  mi _ _ h := ⟨h.1, h.2⟩
  fix _ := rfl
  comparable := Or.inl (by
    rintro ⟨x | y | z, t⟩ <;> first | exact False.elim t | exact ⟨le_rfl, le_rfl⟩)

private def secondFibre (c : Circle) :
    ComparableRetraction (project ⁻¹' Ici (right c)) (Ici c × H) where
  r
    | ⟨left _, t⟩ => False.elim t
    | ⟨right x, t⟩ => (⟨x.1, t⟩, x.2)
    | ⟨mid z, t⟩ => (⟨z.val.1, t⟩, (g z.val).2)
  i x := ⟨right (x.1.val, x.2), x.1.property⟩
  mr := by
    rintro ⟨x | y | a, u⟩ ⟨z | w | b, v⟩ t <;>
      first | exact False.elim u | exact False.elim v | exact False.elim t |
        exact ⟨t.1, t.2⟩ | exact ⟨t.1, (g.monotone t).2⟩
  mi _ _ h := ⟨h.1, h.2⟩
  fix _ := rfl
  comparable := Or.inl (by
    rintro ⟨x | y | z, t⟩ <;> first | exact False.elim t | exact ⟨le_rfl, le_rfl⟩)

private theorem fibre (z : Small) : AcyclicSpace (project ⁻¹' Ici z) := by
  cases z with
  | left c =>
    have := contractibleSpace_Ici c
    exact (acyclicSpace_iff_of_homotopyEquiv (firstFibre c).equiv).mpr
      (prod_acyclic_iff_of_contractible_right.mpr hop_acyclic)
  | right c =>
    have := contractibleSpace_Ici c
    exact (acyclicSpace_iff_of_homotopyEquiv (secondFibre c).equiv).mpr
      (prod_acyclic_iff_of_contractible_left.mpr hop_acyclic)
  | mid a =>
    have he : project ⁻¹' Ici (mid a) = Ici (mid a) := by
      ext q
      cases q <;> rfl
    rw [he]
    have := contractibleSpace_Ici (mid a : Model)
    exact contractible_acyclic

theorem acyclic : AcyclicSpace Model := by
  have := Pi1Cert.Examples.circle4_pathConnectedSpace
  have := axes_connected
  have := small_contractible
  have h : QuasiIso (concreteSingularChainMap ℤ project) := by
    apply quasiIso_of_principalOpen
    intro x
    have := (fibre x).pathConnected
    have := contractibleSpace_Ici x
    exact quasiIso_of_vanishing ℤ (fibre x).vanish contractible_acyclic.vanish _
  refine ⟨connected _ _, fun n hn ↦ ?_⟩
  have he := (quasiIso_concreteSingularChainMap_iff ℤ project).mp h n
  have := contractible_acyclic (X := Small) |>.vanish n hn
  exact ((ConcreteCategory.isIso_iff_bijective _).mp he).1.subsingleton

assert_standard_axioms acyclic

end TopologyByExample.FinitePoset.DoubleCylinder.Punctured
