/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.LeafBundle030

/-!
# Cardinally dense subsets under CH

In positive-dimensional Euclidean space every nonempty open set has size ℵ₁
under CH, even after deletion of a single point. The full space and the punctured
space cannot be interchanged by an ambient homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EuclideanDensityPremises

open Opit1SetTheoretic

private theorem noBA (h : (𝔠 : Cardinal.{0}) = ℵ₁) (X : Type) [TopologicalSpace X]
    [T1Space X] [SecondCountableTopology X] [PerfectSpace X] [BaireSpace X] (x : X) :
    ¬ ∀ A B : Set X,
      (∀ U : Set X, IsOpen U → U.Nonempty → #((A ∩ U : Set X)) = ℵ₁) →
      (∀ U : Set X, IsOpen U → U.Nonempty → #((B ∩ U : Set X)) = ℵ₁) →
      ∃ g : X ≃ₜ X, g '' A = B := by
  intro hp
  have card (A : Set X) (ha : Aᶜ.Countable) (U : Set X) (ho : IsOpen U) (hu : U.Nonempty) :
      #((A ∩ U : Set X)) = ℵ₁ := by
    refine le_antisymm (cardinal_mk_le_continuum_of_secondCountable_t0.trans h.le) ?_
    rw [Cardinal.aleph_one_le_iff]
    apply lt_of_not_ge
    intro hc
    have hct := Set.countable_coe_iff.mp (Cardinal.mk_le_aleph0_iff.mp hc)
    apply not_isMeagre_of_isOpen ho hu
    apply RearrangementNumber.isMeagre_of_countable
    exact (ha.union hct).mono fun y hy => by
      by_cases he : y ∈ A
      · exact Or.inr ⟨he, hy⟩
      · exact Or.inl he
  obtain ⟨g, hg⟩ := hp univ {x}ᶜ (card _ (by simp)) (card _ (by simp))
  have hx : x ∈ g '' univ := ⟨g.symm x, mem_univ _, g.apply_symm_apply x⟩
  rw [hg] at hx
  exact hx rfl

/-- TBE-OP-2120 has false real-line premise under CH. -/
theorem real (h : (𝔠 : Cardinal.{0}) = ℵ₁) : WatsonBaRealImpliesBaEuclidean :=
  fun hp => (noBA h ℝ 0 hp).elim

/-- TBE-OP-4255 has false ambient homeomorphism premise under CH. -/
theorem euclidean (h : (𝔠 : Cardinal.{0}) = ℵ₁) : WatsonBaImpliesBaPlusEuclidean := by
  intro n ι hn hlo hhi hp
  have : NeZero n := ⟨by omega⟩
  rw [le_antisymm (hhi.trans h.le) hlo] at hp
  exact (noBA h (Fin n → ℝ) 0 hp).elim

end TopologyByExample.OpenProblems.Resolved.EuclideanDensityPremises
