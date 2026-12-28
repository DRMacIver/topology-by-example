/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarRecursion

/-!
# Enumerating countable arrays of closed subsets of Cantor space

Second countability bounds the number of arrays by the continuum,
so all of their requirements can be met simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open Cardinal CardinalCharacteristics

private abbrev Codes := ℕ × ℕ × countableBasis Bits

private def code (V : Screens) : Set Codes :=
  {q | q.2.2.val ⊆ (V.val q.1 q.2.1)ᶜ}

private theorem code_mono {V W : Screens} (h : code V ⊆ code W) (i j : ℕ) :
    (V.val i j)ᶜ ⊆ (W.val i j)ᶜ := by
  intro x hx
  obtain ⟨B, hb, hxb, hv⟩ := (isBasis_countableBasis Bits).exists_subset_of_mem_open hx
    ((V.property i).1 j).isOpen_compl
  have hw : B ⊆ (W.val i j)ᶜ := h (show (i, j, ⟨B, hb⟩) ∈ code V from hv)
  exact hw hxb

/-- Countable arrays of closed sets are coded by subsets of a countable set. -/
theorem screens_le : #Screens ≤ 𝔠 := by
  have hi : Injective code := by
    intro V W he
    exact Subtype.ext (funext fun i ↦ funext fun j ↦
      compl_injective (Subset.antisymm (code_mono he.le i j) (code_mono he.ge i j)))
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (show #Codes ≤ ℵ₀ from mk_le_aleph0)

/-- There is a free ultrafilter simultaneously resolving every array. -/
theorem exists_resolving (hd : dominatingNumber = 𝔠) :
    ∃ p : Ultrafilter ℕ, p.toFilter ≤ cofinite ∧ ∀ V : Screens, Resolves V (members p) := by
  have : Nonempty Screens := ⟨⟨fun _ _ ↦ ∅, fun _ ↦ ⟨fun _ ↦ isClosed_empty,
    fun _ _ _ ↦ Subset.rfl⟩⟩⟩
  obtain ⟨V, hV⟩ := enumerate screens_le
  obtain ⟨p, hp, h⟩ := resolve_all hd V
  refine ⟨p, hp, fun W ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hV W
  exact h i

end TopologyByExample.Canjar
