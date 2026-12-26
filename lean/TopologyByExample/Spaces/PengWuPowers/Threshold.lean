/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Hereditary
public import TopologyByExample.Spaces.PengWuPowers.Normal
public import TopologyByExample.Spaces.PengWuPowers.Metacompact
public import TopologyByExample.Spaces.PengWuPowers.Size
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# Lindelöf groups with a prescribed finite power threshold

For each positive n construct an additive subgroup of the product of ω₁ copies of ℝ.
Every positive power up to n is an L-space. Every higher finite power fails normality,
metacompactness and Lindelöfness. This construction proves the existence theorem of Peng
and Wu using a variant with a countable family of coefficient functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open Cardinal

variable {n k : ℕ}

private theorem retract_power (X : Type) [TopologicalSpace X] [Zero X] (h : k ≤ n) :
    ∃ (f : (Fin n → X) → Fin k → X) (g : (Fin k → X) → Fin n → X),
      Function.LeftInverse f g ∧ Continuous f ∧ Continuous g := by
  let f (x : Fin n → X) (i : Fin k) := x (Fin.castLE h i)
  let g (y : Fin k → X) (j : Fin n) := if hj : j.val < k then y ⟨j.val, hj⟩ else 0
  refine ⟨f, g, ?_, continuous_pi fun _ ↦ continuous_apply _, ?_⟩
  · intro y
    funext i
    simp [f, g]
  · refine continuous_pi fun j ↦ ?_
    by_cases hj : j.val < k
    · simp only [g, hj, ↓reduceDIte]
      exact continuous_apply _
    · simp only [g, hj, ↓reduceDIte]
      exact continuous_const

/-- The subgroup selected for exponent n. -/
def subgroup (n : ℕ) : AddSubgroup (OmegaOne → ℝ) := (blocks n).group

/-- The group as a space with its subspace topology. -/
abbrev Space (n : ℕ) := ↥(subgroup n)

theorem cardinality (n : ℕ) : #(Space n) = aleph 1 := (blocks n).cardinality

theorem cardinality_power (n : ℕ) (hk : 0 < k) : #(Fin k → Space n) = aleph 1 :=
  (blocks n).cardinality_power hk

theorem group (n : ℕ) : AdmitsTopologicalGroupStructure (Space n) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem hereditary (hn : 0 < n) : HereditarilyLindelofSpace (Space n) :=
  (blocks n).hereditary_of_power hn (blocks n).hereditary

theorem not_separable (n : ℕ) : ¬SeparableSpace (Space n) := (blocks n).not_separable

theorem not_separable_power (n : ℕ) (hk : 0 < k) : ¬SeparableSpace (Fin k → Space n) :=
  (blocks n).not_separable_power hk

theorem hereditary_power (h : k ≤ n) : HereditarilyLindelofSpace (Fin k → Space n) := by
  have : HereditarilyLindelofSpace (Fin n → Space n) := (blocks n).hereditary
  obtain ⟨f, _, he, hf, _⟩ := retract_power (Space n) h
  refine ⟨fun U _ ↦ ?_⟩
  rw [← image_preimage_eq U he.surjective]
  exact (HereditarilyLindelofSpace.isLindelof _).image hf

theorem perfectlyNormal_power (h : k ≤ n) : PerfectlyNormalSpace (Fin k → Space n) := by
  have := hereditary_power h
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

theorem not_lindelof_power (h : n < k) : ¬LindelofSpace (Fin k → Space n) := by
  intro hl
  obtain ⟨_, _, he, hf, _⟩ := retract_power (Space n) (Nat.succ_le_of_lt h)
  exact (blocks n).not_lindelof (.of_continuous_surjective hf he.surjective)

theorem not_normal_power (h : n < k) : ¬NormalSpace (Fin k → Space n) := by
  intro hn
  obtain ⟨_, _, he, hf, hg⟩ := retract_power (Space n) (Nat.succ_le_of_lt h)
  exact (blocks n).not_normal (he.isClosedEmbedding hf hg).normalSpace

theorem not_metacompact_power (hn : 0 < n) (h : n < k) :
    ¬MetacompactSpace (Fin k → Space n) := by
  intro hm
  obtain ⟨_, _, he, hf, hg⟩ := retract_power (Space n) (Nat.succ_le_of_lt h)
  exact (blocks n).not_metacompact_of_hereditary (hereditary hn)
    (he.isClosedEmbedding hf hg).metacompactSpace

theorem not_omega (n : ℕ) : ¬CoverGames.CountableSubcover .omega (Space n) :=
  fun h ↦ not_lindelof_power (Nat.lt_succ_self n) (h.lindelof_pi _)

/-- The finite-power threshold theorem for additive subgroups of the real product. -/
theorem exists_group (n : ℕ) (hn : 0 < n) :
    ∃ G : AddSubgroup (OmegaOne → ℝ),
      RegularSpace (Fin n → G) ∧ T2Space (Fin n → G) ∧
      HereditarilyLindelofSpace (Fin n → G) ∧ ¬SeparableSpace (Fin n → G) ∧
      ¬NormalSpace (Fin (n + 1) → G) ∧ ¬MetacompactSpace (Fin (n + 1) → G) :=
  ⟨subgroup n, inferInstance, inferInstance, hereditary_power le_rfl,
    not_separable_power n hn, not_normal_power (Nat.lt_succ_self n),
    not_metacompact_power hn (Nat.lt_succ_self n)⟩

end TopologyByExample.PengWuPowers
