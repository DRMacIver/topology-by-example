/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.LipschitzRank
public import TopologyByExample.Theorems.BanachCK.PsiCopies

/-!
# Lipschitz homeomorphisms for function spaces on compactified Ψ-spaces

The isolated natural points and the added points give a decomposition
into discrete layers. One-point compactification adds at most one layer.
Two almost disjoint families of the same size therefore give bi-Lipschitz
equivalent function spaces. Every nonempty finite power of any such
space has the same Lipschitz type.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped Cardinal ZeroAtInfty

namespace TopologyByExample

open Banach BanachCK

/-- One-point compactification preserves finite Cantor–Bendixson rank. -/
theorem finiteCantorBendixsonRankSpace_onePoint {X : Type*} [TopologicalSpace X]
    [FiniteCantorBendixsonRankSpace X] : FiniteCantorBendixsonRankSpace (OnePoint X) := by
  let U := range ((↑) : X → OnePoint X)
  have : FiniteCantorBendixsonRankSpace U :=
    (TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff
      OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph).mp inferInstance
  have : FiniteCantorBendixsonRankSpace (↥(Uᶜ)) := by
    rw [show Uᶜ = {OnePoint.infty} from OnePoint.compl_range_coe]
    exact finiteCantorBendixsonRankSpace_of_discreteTopology
  exact finiteCantorBendixsonRankSpace_of_isOpen (U := U) OnePoint.isOpen_range_coe

namespace PsiSpace

/-- Every Ψ-space is a union of two discrete layers. -/
theorem finiteRank (A : Set (Set ℕ)) : FiniteCantorBendixsonRankSpace (PsiSpace A) := by
  let U := (addedPoints (𝒜 := A))ᶜ
  have : DiscreteTopology U := discreteTopology_subtype_iff'.mpr fun x hx ↦ by
    refine ⟨{x}, ?_, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    cases x with
    | nat n => exact isOpen_singleton_nat n
    | point a => exact (hx (mem_range_self a)).elim
  have : FiniteCantorBendixsonRankSpace U := finiteCantorBendixsonRankSpace_of_discreteTopology
  have : FiniteCantorBendixsonRankSpace (↥(Uᶜ)) := by
    unfold U
    rw [compl_compl]
    exact finiteCantorBendixsonRankSpace_of_discreteTopology
  exact finiteCantorBendixsonRankSpace_of_isOpen (U := U) isClosed_addedPoints.isOpen_compl

/-- A compactified Ψ-space has finite Cantor–Bendixson rank. -/
theorem finiteRank_onePoint (A : Set (Set ℕ)) :
    FiniteCantorBendixsonRankSpace (OnePoint (PsiSpace A)) := by
  have := finiteRank A
  exact finiteCantorBendixsonRankSpace_onePoint

/-- The natural points embed in the compactification. -/
theorem infinite_onePoint (A : Set (Set ℕ)) : Infinite (OnePoint (PsiSpace A)) :=
  Infinite.of_injective _
    (OnePoint.coe_injective.comp (show Function.Injective (nat : ℕ → PsiSpace A) from
      fun _ _ h ↦ nat.inj h))

variable {A B : Set (Set ℕ)} (ha : CardinalCharacteristics.IsAlmostDisjointFamily A)
  (hb : CardinalCharacteristics.IsAlmostDisjointFamily B)

/-- Equal-size families give equal-size compactifications. -/
theorem mk_onePoint_eq (h : #A = #B) :
    #(OnePoint (PsiSpace A)) = #(OnePoint (PsiSpace B)) := by
  change #(Option (PsiSpace A)) = #(Option (PsiSpace B))
  rw [Cardinal.mk_option, Cardinal.mk_option, mk_psiSpace, mk_psiSpace, h]

include ha hb in
/-- Equal-size almost disjoint families give bi-Lipschitz equivalent spaces of functions. -/
theorem biLipschitzEquivalent_onePoint (h : #A = #B) :
    BiLipschitzEquivalent C(OnePoint (PsiSpace A), ℝ) C(OnePoint (PsiSpace B), ℝ) := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have : T2Space (PsiSpace B) := t2Space hb.2
  have := finiteRank_onePoint A
  have := finiteRank_onePoint B
  exact biLipschitzEquivalent_of_finiteRank (Cardinal.eq.mp (mk_onePoint_eq h)).some

include ha in
/-- The function space is bi-Lipschitz equivalent to all of its nonempty finite powers. -/
theorem biLipschitzEquivalent_onePoint_power (I : Type*) [Fintype I] [Nonempty I] :
    BiLipschitzEquivalent (I → C(OnePoint (PsiSpace A), ℝ)) C(OnePoint (PsiSpace A), ℝ) := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have := finiteRank_onePoint A
  have := infinite_onePoint A
  exact biLipschitzEquivalent_power_of_finiteRank _ _

end PsiSpace

end TopologyByExample
