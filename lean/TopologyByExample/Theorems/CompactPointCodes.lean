/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointEscape
public import TopologyByExample.Theorems.CompactPointMemory
public import Mathlib.Logic.Equiv.List

/-!
# Countably many representative positions suffice at block boundaries

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

namespace Strategy

variable {X : Type} [TopologicalSpace X] (s : Strategy X) {f : ℕ → X}

theorem representatives (hf : Escapes f) :
    ∃ g : ℕ → List X, ∀ h, s.Ready f h → ∃ i, s.Same f h (g i) := by
  classical
  let C := ℕ × List ℕ × Finset ℕ
  let R (c : C) (h : List X) := h.length = c.1 ∧ s.recent h = c.2.1.map f ∧
    f ⁻¹' s.spent h = c.2.2
  have rep (c : C) : ∃ g, ∀ h, R c h → s.Same f h g := by
    by_cases he : ∃ g, R c g
    · obtain ⟨g, hg, hm, hb⟩ := he
      exact ⟨g, fun _ h ↦ ⟨h.1.trans hg.symm, h.2.1.trans hm.symm, h.2.2.trans hb.symm⟩⟩
    exact ⟨[], fun h hr ↦ (he ⟨h, hr⟩).elim⟩
  choose g hg using rep
  obtain ⟨e, he⟩ := exists_surjective_nat C
  refine ⟨fun i ↦ g (e i), ?_⟩
  rintro h ⟨u, hu⟩
  have hb := hf.finite (s.spent_compact h)
  obtain ⟨i, hi⟩ := he (h.length, u, hb.toFinset)
  exact ⟨i, hg _ _ (by rw [hi]; exact ⟨rfl, hu, hb.coe_toFinset.symm⟩)⟩

end Strategy

end TopologyByExample.CompactPoint
