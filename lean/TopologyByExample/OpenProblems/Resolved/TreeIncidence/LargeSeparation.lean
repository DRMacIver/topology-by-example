/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Diamond

/-!
# Stationary separation at countable cofinality in ω₂

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "J" => RudinDowker.Index 1

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X] [CompletelyNormalSpace X]

/-- Guess both the bipartition and the local base indices. At a correct guess
the current point can be separated from every earlier neighbourhood. -/
theorem large_separation (h : (2 : Cardinal.{0}) ^ ℵ₁ = ℵ_ 2) {B : Set J} {y : J → X}
    (hb : IsStationary B) (hc : ∀ a ∈ B, CountableCut a) (hy : IsolatedMarks B y) :
    ∃ A ⊆ B, IsStationary A ∧ ∃ O : J → Set X,
      (∀ a, IsOpen (O a)) ∧ (∀ a, y a ∈ O a) ∧ A.PairwiseDisjoint O := by
  classical
  obtain ⟨d, hd⟩ := diamond_large (L := Bool × ℕ) h hb hc
  obtain ⟨U, ho, hu, hm, hsep⟩ := hy.tables
  let E : Set J := {a | ¬ ∃ n, ∀ b ∈ B, b < a → (d a b).1 = false →
    Disjoint (U a n) (U b (d a b).2)}
  obtain ⟨f, hf⟩ := hsep E
  let z (a : J) := (decide (a ∈ E), f a)
  let A := {a | a ∈ B ∧ ∀ b < a, d a b = z b}
  have he (a) (ha : a ∈ A) : a ∉ E := by
    intro hab
    refine hab ⟨f a, fun b hb hba hbe ↦ ?_⟩
    rw [ha.2 b hba] at hbe ⊢
    have hbn : b ∉ E := of_decide_eq_false hbe
    exact hf a ha.1 b hb (fun h ↦ hbn (h.mp hab))
  have hg (a) (ha : a ∈ A) : ∃ n, ∀ b ∈ B, b < a →
      Disjoint (U a n) (U b (f b)) := by
    obtain ⟨m, hm'⟩ := not_not.mp (he a ha)
    refine ⟨max m (f a), fun b hb hba ↦ ?_⟩
    by_cases hbe : b ∈ E
    · exact (hf a ha.1 b hb (fun h ↦ he a ha (h.mpr hbe))).mono
        (hm a (le_max_right ..)) (Subset.refl _)
    have hh := hm' b hb hba
    rw [ha.2 b hba] at hh
    exact (hh (decide_eq_false hbe)).mono (hm a (le_max_left ..)) (Subset.refl _)
  choose! g hg using hg
  let O (a : J) := U a (max (g a) (f a))
  have hdis (a) (ha : a ∈ A) (b) (hb : b ∈ A) (hlt : b < a) : Disjoint (O a) (O b) :=
    (hg a ha b hb.1 hlt).mono (hm a (le_max_left ..)) (hm b (le_max_right ..))
  refine ⟨A, fun _ ha ↦ ha.1, hd z, O, fun a ↦ ho a _, fun a ↦ hu a _, ?_⟩
  intro a ha b hb hne
  exact (lt_or_gt_of_ne hne).elim (fun h ↦ (hdis b hb a ha h).symm) (hdis a ha b hb)

end TopologyByExample.CompactHausdorff
