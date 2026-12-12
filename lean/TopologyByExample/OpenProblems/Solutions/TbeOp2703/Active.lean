/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Traces
public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.OptionalProduct

/-!
# Active and inactive components in the Wijsman trace spaces

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire Metric QagtPartQ2

variable (i : ℕ)

/-- The Wijsman topology on the hyperspace of a component, used locally in this file. -/
local instance instWijsmanActive : TopologicalSpace (VietorisHyperspace (Component i)) :=
  wijsmanTopology (Component i)

/-- A nonempty closed set also defines a component trace. -/
@[expose] def forget (F : VietorisHyperspace (Component i)) : State i := ⟨F.val, F.property.1⟩

private theorem value_forget (F : VietorisHyperspace (Component i)) :
    value (forget i F) = wijsmanMap (Component i) F := by
  ext x
  simp only [value, forget, F.property.2, ↓reduceIte]
  exact ((isGLB_infDist F.property.2).csInf_eq (F.property.2.image _)).symm

private theorem coord (x : Component i) : Continuous (fun s : State i ↦ value s x) :=
  (continuous_apply x).comp (show Continuous (value (i := i)) from continuous_induced_dom)

private theorem forget_open : IsOpenEmbedding (forget i) := by
  have eq : value ∘ forget i = wijsmanMap (Component i) := funext (value_forget i)
  have he : IsInducing (forget i) := IsInducing.of_comp_iff (show IsInducing value from ⟨rfl⟩)
    |>.mp (show IsInducing (value ∘ forget i) from eq ▸ ⟨rfl⟩)
  refine ⟨⟨he, fun _ _ h ↦ Subtype.ext (congrArg State.carrier h)⟩, ?_⟩
  let q := auxPt (X := Block i) none
  have hr : range (forget i) = {s | value s q < 3} := by
    ext s
    by_cases h : s.carrier.Nonempty
    · obtain ⟨a, ha⟩ := h
      have hh : s ∈ range (forget i) := ⟨⟨s.carrier, s.closed, a, ha⟩, rfl⟩
      have h' : value s q < 3 := by
        have hne : s.carrier.Nonempty := ⟨a, ha⟩
        rw [show value s q = infDist q s.carrier by simp [value, hne]]
        exact (infDist_le_dist_of_mem ha).trans_lt ((dist_component_le q a).trans_lt (by norm_num))
      exact iff_of_true hh h'
    · constructor
      · rintro ⟨F, rfl⟩
        exact (h F.property.2).elim
      · change (value s q < 3) → _
        norm_num [value, h]
  rw [hr]
  exact isOpen_lt (coord i q) continuous_const

/-- Inclusion of a Vietoris block in the component trace space via the auxiliary metric. -/
@[expose] def active : VietorisHyperspace (Block i) → State i := forget i ∘ hyperIncl

/-- A block inclusion is continuous. -/
theorem active_cont : Continuous (active i) := (forget_open i).continuous.comp continuous_hyperIncl

/-- The traces consisting solely of a nonempty closed subset of the block form a clopen set. -/
theorem active_clopen : IsClopen (range (active i)) := by
  have ho : IsOpen (range (active i)) := by
    rw [active, range_comp]
    exact (forget_open i).isOpenMap _ isOpen_range_hyperIncl
  refine ⟨?_, ho⟩
  let q := auxPt (X := Block i) none
  have he : range (active i) = {s | value s q = 2} := by
    ext s
    constructor
    · rintro ⟨F, rfl⟩
      change value (forget i (hyperIncl F)) q = 2
      rw [value_forget, wijsmanMap_hyperIncl]
      simp only [q, dist_q_auxIncl, F.property.2.image_const, csInf_singleton]
    · intro h
      change value s q = 2 at h
      by_cases hn : s.carrier.Nonempty
      · let F : VietorisHyperspace (Component i) := ⟨s.carrier, s.closed, hn⟩
        have hx : F ∈ range (hyperIncl (X := Block i)) := by
          rw [range_hyperIncl]
          change 1 < wijsmanMap _ F q
          rw [← value_forget]
          change 1 < value s q
          linarith
        obtain ⟨E, heq⟩ := hx
        exact ⟨E, congrArg (forget i) heq⟩
      · simp [value, hn] at h
  rw [he]
  exact isClosed_eq (coord i q) continuous_const

/-- Each nonempty Vietoris open test contains the nonempty pullback of an open trace test. -/
theorem active_inside {U : Set (VietorisHyperspace (Block i))} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ W : Set (State i), IsOpen W ∧ ((active i) ⁻¹' W).Nonempty ∧ (active i) ⁻¹' W ⊆ U := by
  obtain ⟨V, hv, hne, hs⟩ := exists_wijsman_open_inside ho hn
  refine ⟨forget i '' V, (forget_open i).isOpenMap _ hv, ?_, ?_⟩
  · simpa only [active, preimage_comp, (forget_open i).injective.preimage_image] using hne
  · simpa only [active, preimage_comp, (forget_open i).injective.preimage_image] using hs

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

