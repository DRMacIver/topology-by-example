/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsEdges
public import TopologyByExample.Spaces.FiniteLevelsFiniteDim

/-!
# Separating the bottom level into uncountable classes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

open Cardinal

/-- An uncountable set can be split into any given positive finite
number of uncountable pieces. -/
theorem colour (D : Type) [Uncountable D] (m : ℕ) (hm : 0 < m) :
    ∃ q : D → Fin m, ∀ i, ¬(q ⁻¹' {i}).Countable := by
  have : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
  have he : #(Fin m × D) = #D := by
    rw [mk_prod, lift_id, lift_id, mul_eq_right (aleph0_le_mk D)
      (mk_le_aleph0.trans (aleph0_le_mk D)) (mk_ne_zero_iff.mpr inferInstance)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun i ↦ (e.symm i).1, fun i hc ↦ ?_⟩
  have hi : Injective (fun d : D ↦ e (i, d)) := e.injective.comp
    (fun _ _ h ↦ congrArg Prod.snd h)
  exact not_countable_univ ((hc.preimage hi).mono fun d _ ↦ by simp)

namespace Edges

variable {D X : Type} [TopologicalSpace X] {m d : ℕ} (E : Edges D X)

include E in
/-- Give each colour of vertex its own member of the cover. -/
theorem thin (q : D → Fin m) (hd : CoveringDimLe X d) (hm : 0 < m) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ j, E.v j ∈ V (q j)) ∧
      ∀ x, {i | x ∈ V i}.ncard ≤ d + 1 := by
  let U (i : Fin m) := (E.v '' {j | q j ≠ i})ᶜ
  have hv (i j) : E.v j ∈ U i ↔ q j = i := by simp [U, E.inj.mem_set_image]
  have hc : ⋃ i, U i = Set.univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ range E.v
    · obtain ⟨j, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨_, (hv _ j).mpr rfl⟩
    exact mem_iUnion.mpr ⟨⟨0, hm⟩, fun ⟨j, _, hj⟩ ↦ hx ⟨j, hj⟩⟩
  obtain ⟨V, ho, hs, he, ht⟩ := hd m U (fun _ ↦ (E.closed _).isOpen_compl) hc
  refine ⟨V, ho, fun j ↦ ?_, ht⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show E.v j ∈ ⋃ i, V i by rw [he]; trivial)
  rw [(hv i j).mp (hs i hi)]
  exact hi

end Edges

end TopologyByExample.FiniteLevels
