/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsControl
public import TopologyByExample.Spaces.FiniteLevelsCone

/-!
# Common values on one-point extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Controlled

variable {D : Type} [Uncountable D] {k n r : ℕ} {f : Finset D → ℝ}

open Classical in
theorem common (hr : 0 < r) (h : k + 2 ≤ n) (hf : Controlled (k + 1) n r f)
    (s : Finset D) (hs : s.card = k) :
    ∃ c : ℝ, {i | f (insert i s) ≠ c}.Countable := by
  have := Point.uncountable_outside s
  let E := Point.cone s (k := k + 1) (by omega) (Nat.lt_succ_self _)
  have ht : Continuous (fun x : Point D (k + 1) (k + 2) ↦ f x.val) :=
    hf.continuous le_rfl h (by omega)
  obtain ⟨c, hc⟩ := E.family.constant _ ht
  refine ⟨c, (s.countable_toSet.union (hc.image Subtype.val)).mono ?_⟩
  intro i hi
  by_cases hmem : i ∈ s
  · exact .inl hmem
  exact .inr ⟨⟨i, hmem⟩, hi, rfl⟩

end Controlled

end TopologyByExample.FiniteLevels
