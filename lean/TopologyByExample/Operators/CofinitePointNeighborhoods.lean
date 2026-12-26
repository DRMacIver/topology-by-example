/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# The neighbourhood game at a cofinite point

After each move exclude that reply whenever some neighbourhood of the
target excludes it. This works even without a separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- The neighbourhood player wins in the extension exactly when they win on the base. -/
theorem wSpace_iff : WSpace (CofinitePoint X) ↔ WSpace X := by
  refine ⟨fun _ ↦ WSpace.of_inducing openEmbedding.isInducing, fun h ↦ ?_⟩
  constructor
  rintro (_ | x)
  · have exclude (y : CofinitePoint X) :
        ∃ V ∈ 𝓝 (point : CofinitePoint X), ∀ U ∈ 𝓝 point, y ∈ V → y ∈ U := by
      by_cases hy : ∀ U ∈ 𝓝 point, y ∈ U
      · exact ⟨univ, univ_mem, fun U hu _ ↦ hy U hu⟩
      push Not at hy
      obtain ⟨V, hv, hn⟩ := hy
      exact ⟨V, hv, fun _ _ h ↦ (hn h).elim⟩
    choose V hv he using exclude
    refine ⟨fun n t ↦ ⋂ i, V (t i), fun n t ↦ iInter_mem.mpr fun i ↦ hv _, ?_⟩
    intro s hs U hu
    rw [← Nat.cofinite_eq_atTop]
    apply mem_cofinite.mpr
    refine (mem_cofinite.mp (cofinite_le hu)).of_injOn (f := s) (fun _ hi ↦ hi) ?_
    have ne (i j : ℕ) (hi : s i ∉ U) (hij : i < j) (heq : s i = s j) : False := by
      have hj : s j ∈ V (s i) := mem_iInter.mp (hs j) ⟨i, hij⟩
      exact hi (he _ U hu (heq.symm ▸ hj))
    exact fun i hi j hj hij ↦ le_antisymm (le_of_not_gt fun h ↦ ne j i hj h hij.symm)
      (le_of_not_gt fun h ↦ ne i j hi h hij)
  obtain ⟨U, hu, hw⟩ := h.out x
  let r : CofinitePoint X → X
    | point => x
    | base y => y
  refine ⟨fun n t ↦ base '' U n (r ∘ t), fun n t ↦ openEmbedding.image_mem_nhds.mpr (hu _ _), ?_⟩
  intro s hs
  have hs' (n : ℕ) : (r ∘ s) n ∈ U n (past (r ∘ s) n) ∧ base (r (s n)) = s n := by
    obtain ⟨z, hz, he⟩ := hs n
    change r (s n) ∈ U n (r ∘ past s n) ∧ _
    rw [← he]
    exact ⟨hz, rfl⟩
  exact ((openEmbedding.continuous.tendsto x).comp
    (hw (r ∘ s) (fun n ↦ (hs' n).1))).congr fun n ↦ (hs' n).2

end TopologyByExample.CofinitePoint
