/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinGraph
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Two rigid Bernstein colors in ZFC

A nonidentity symmetry would move continuum many points. At its
closed graph relation, one crossing pair suffices to rule it out,
regardless of which side it acts on.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal BernsteinRecursion

variable {V : Type} [TopologicalSpace V] [PolishSpace V] [PerfectSpace V] {X : Set V}

/-- A nonidentity symmetry supplies fresh pairs in the graph of its action. -/
theorem ample_graph (hX : Bernstein X) {h : X ≃ₜ X} (hne : h ≠ Homeomorph.refl X) :
    Ample (pins (relation h)) := by
  intro A hA
  let U : Set X := {x | x ≠ h x}
  have ho : IsOpen U := isOpen_ne_fun continuous_id h.continuous
  have hn : U.Nonempty := by
    by_contra he
    exact hne (Homeomorph.ext fun x ↦ (not_not.mp fun hn ↦ he ⟨x, hn⟩).symm)
  let B : Set X := Subtype.val ⁻¹' A ∪ (Subtype.val ∘ h) ⁻¹' A
  have hb : #B < 𝔠 := (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
    ((mk_preimage_of_injective _ _ Subtype.val_injective).trans_lt hA)
    ((mk_preimage_of_injective _ _ (Subtype.val_injective.comp h.injective)).trans_lt hA))
  obtain ⟨x, hx, hm⟩ := exists_outside (hX.open_card ho hn) hb
  exact ⟨(x.val, (h x).val), graph_pin h x, fun he ↦ hx (Subtype.ext he),
    fun hy ↦ hm (.inl hy), fun hy ↦ hm (.inr hy)⟩

/-- Every nonempty perfect Polish space has a partition into two rigid
Bernstein subspaces, with no hypothesis on the continuum. -/
theorem rigid_partition [Nonempty V] :
    ∃ X : Set V, Bernstein X ∧ RigidSpace X ∧ RigidSpace (Xᶜ : Set V) := by
  obtain ⟨X, hX, hs⟩ := splitting (V := V)
  refine ⟨X, hX, ⟨fun h ↦ ?_⟩, ⟨fun h ↦ ?_⟩⟩
  · by_contra hn
    obtain ⟨p, hp, hx, hy⟩ := hs _ isClosed_closure (ample_graph hX hn)
    exact hy ((vertical h ⟨p.1, hx⟩ _ hp.1).symm ▸ (h ⟨p.1, hx⟩).property)
  · by_contra hn
    obtain ⟨p, hp, hx, hy⟩ := hs _ isClosed_closure (ample_graph hX.compl hn)
    exact (h.symm ⟨p.2, hy⟩).property ((horizontal h _ ⟨p.2, hy⟩ hp.1) ▸ hx)

end TopologyByExample.CDHBernstein
