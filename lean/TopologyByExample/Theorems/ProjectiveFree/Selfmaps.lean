/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Rigidity
import TopologyByExample.Theorems.ProjectiveTree.ColourOrbits

/-!
# Open maps, injections and surjections

On a tree reflecting pairs each continuous self-map of any one
of these three kinds must be the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree

variable {Y : Type} {D : Data Y} [TopologicalSpace Y]

/-- Each nonempty open set has unbounded heights, so is uncountable. -/
theorem uncountable_open (D : Data Y) {U : Set D.Space} (ho : IsOpen U)
    (hn : U.Nonempty) : ¬ U.Countable := by
  intro hc
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable
    (hc.image (fun x : D.Space ↦ D.tree.height x))
  obtain ⟨x,hx⟩ := hn
  obtain ⟨z,hz,he,-⟩ := D.high_copy ho hx (Order.succ b)
  exact (Order.lt_succ b).not_ge (he.trans (hb (mem_image_of_mem _ hz)))

variable [SecondCountableTopology Y] (ht : ReflectsPairs D.tree) {f : D.Space → D.Space}

include ht

/-- The countable image bound specialized to a self-map. -/
theorem moved (hf : Continuous f) : (f '' {x | f x ≠ x}).Countable := by
  have hc := countable_moved_image (S := univ) (f := f ∘ Subtype.val) ht
    (hf.comp continuous_subtypeVal)
  refine hc.mono ?_
  rintro _ ⟨x,hx,rfl⟩
  exact ⟨⟨x,trivial⟩,hx,rfl⟩

/-- A continuous self-map which is injective, surjective or open is the identity. -/
theorem identity (hf : Continuous f) (h : Injective f ∨ Surjective f ∨ IsOpenMap f) :
    f = id := by
  let M := {x | f x ≠ x}
  have ho : IsOpen M := isOpen_ne_fun hf continuous_id
  have hc := moved ht hf
  funext x
  by_contra hn
  have hm : M.Nonempty := ⟨x,hn⟩
  rcases h with hi | hs | hu
  · exact uncountable_open D ho hm
      ((hc.preimage hi).mono (fun _ h ↦ mem_image_of_mem f h))
  · refine uncountable_open D ho hm (hc.mono fun y hy ↦ ?_)
    obtain ⟨z,rfl⟩ := hs y
    exact ⟨z,fun h ↦ hy (congrArg f h),rfl⟩
  exact uncountable_open D (hu M ho) (hm.image _) hc

/-- In particular the whole space is rigid. -/
theorem rigid : RigidSpace D.Space := by
  refine ⟨fun e ↦ Homeomorph.ext fun x ↦ ?_⟩
  exact congrFun (identity ht e.continuous (Or.inl e.injective)) x

end TopologyByExample.ProjectiveFree
