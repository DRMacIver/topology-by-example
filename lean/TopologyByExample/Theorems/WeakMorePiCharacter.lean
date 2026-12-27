/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSize
public import TopologyByExample.Theorems.PiBases

/-!
# The local π-character of weak products

Finite cylinders in a countable family can only test countably many
coordinates. At any other coordinate there is a neighbourhood
excluding at least one point of every cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem not_countable_pi_character
    [Uncountable I] [∀ i, Nontrivial (X i)] [∀ i, T1Space (X i)] :
    ¬CountablePiCharacter (Space b) := by
  intro h
  let x : Space b := ⟨b, finite_empty.subset fun _ hi ↦ (hi rfl).elim⟩
  obtain ⟨B, hb, hc⟩ := h.out x
  have := hc.to_subtype
  choose p hp using fun U : B ↦ (hb.1 _ U.property).2
  choose S hs V _ hm he using fun U : B ↦
    cylinder ((hb.1 _ U.property).1.mem_nhds (hp U))
  obtain ⟨i, hi⟩ := outside (countable_iUnion fun U ↦ (hs U).countable)
  choose v hv using fun j ↦ exists_ne (x.val j)
  obtain ⟨U, hu, hs'⟩ := hb.2 _
    (isClosed_singleton.isOpen_compl.preimage (continuous_coord (b := b) i))
    (show x.val i ≠ v i from (hv i).symm)
  let T : B := ⟨U, hu⟩
  let y := replaceAt (p T) {i} (finite_singleton i) v
  have hy : y ∈ U := by
    refine he T y fun j hj ↦ ?_
    have hn : j ∉ ({i} : Set I) := fun e ↦ hi (mem_iUnion.mpr ⟨T, (show j = i from e) ▸ hj⟩)
    rw [show y.val j = (p T).val j from replaceAt_out (p T) _ v hn]
    exact hm T j
  exact hs' hy (replaceAt_in (p T) (finite_singleton i) v (mem_singleton i))

end TopologyByExample.WeakProduct
