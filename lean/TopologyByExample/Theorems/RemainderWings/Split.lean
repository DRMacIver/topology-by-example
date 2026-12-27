/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RemainderWings.Remainder

/-!
# The closures in a splitting of the remainder

Replacing an open wing by the complement of the closure of the other wing preserves
its closure. This deals with splittings in which the two open sets need not themselves
cover the complement of the point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RemainderWings

open Set
open Topology TopologicalSpace Filter ClopenPatterns Cardinal

variable {X : Type*} [TopologicalSpace X] {U V : Set X}

theorem split_closure (ho : IsOpen U) (hd : Disjoint U V)
    (hu : closure U ∪ closure V = Set.univ) :
    closure (closure V)ᶜ = closure U := by
  apply le_antisymm
  · apply closure_minimal _ isClosed_closure
    intro x hx
    have h : x ∈ closure U ∪ closure V := hu ▸ mem_univ x
    exact h.resolve_right hx
  · apply closure_mono
    intro x hx h
    obtain ⟨_, hy, hz⟩ := mem_closure_iff.mp h _ ho hx
    exact disjoint_left.mp hd hy hz

theorem split_side (hch : continuum.{0} = aleph 1) (e : X ≃ₜ StoneCechRemainder)
    {p : X} (ho : IsOpen U) (hd : Disjoint U V)
    (hi : closure U ∩ closure V = {p}) (hu : closure U ∪ closure V = Set.univ) :
    Nonempty (closure U ≃ₜ X) := by
  let W := (closure V)ᶜ
  have hW : IsOpen W := isClosed_closure.isOpen_compl
  have hcl : closure W = closure U := split_closure ho hd hu
  have hne : W.Nonempty := by
    have hp : p ∈ closure U ∩ closure V := by rw [hi]; exact mem_singleton _
    exact ne_empty_iff_nonempty.mp fun h => by
      have hp' := hcl.symm ▸ hp.1
      rw [h, closure_empty] at hp'
      exact hp'
  have hf : (frontier (e '' W)).Finite := by
    rw [← e.image_frontier]
    apply Set.Finite.image
    rw [frontier, hW.interior_eq, hcl, show W = (closure V)ᶜ from rfl, Set.sdiff_compl, hi]
    exact finite_singleton p
  have he : Nonempty (closure (e '' W) ≃ₜ StoneCechRemainder) := by
    by_contra he
    obtain ⟨g, hg⟩ := large_frontier hch (e.isOpenMap W hW) (hne.image e) he
    have := hf.to_subtype
    have := Finite.of_injective (g ∘ pure) (hg.injective.comp Ultrafilter.pure_injective)
    exact _root_.not_finite ℕ
  have h : e '' closure U = closure (e '' W) := by rw [← hcl, e.image_closure]
  obtain ⟨f⟩ := he
  exact ⟨(e.isEmbedding.homeomorphImage (closure U)).trans
    ((Homeomorph.setCongr h).trans (f.trans e.symm))⟩

theorem split (hch : continuum.{0} = aleph 1) (e : X ≃ₜ StoneCechRemainder)
    {p : X} (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V)
    (hi : closure U ∩ closure V = {p}) (hs : closure U ∪ closure V = Set.univ) :
    Nonempty (closure U ≃ₜ X) ∧ Nonempty (closure V ≃ₜ X) :=
  ⟨split_side hch e hu hd hi hs,
    split_side hch e hv hd.symm (inter_comm _ _ |>.trans hi) (union_comm _ _ |>.trans hs)⟩

end TopologyByExample.RemainderWings
