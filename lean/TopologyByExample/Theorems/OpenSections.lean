/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Open sections over connected sets

A nonempty open retract of a Hausdorff connected space is the
whole space. In particular, a local inverse with open image is
global if it is a section and its left inverse takes values in
the same parameter set everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
  {U V : Set X} {D : Set Y}

/-- An open nonempty retract of a preconnected set is the entire set. -/
theorem eq_of_isOpen_retract (hu : IsPreconnected U) (ho : IsOpen V)
    (hne : V.Nonempty) (hsub : V ⊆ U) {r : X → X} (hr : ContinuousOn r U)
    (hm : MapsTo r U V) (he : EqOn r id V) : V = U := by
  obtain ⟨v, hv⟩ := hne
  refine Subset.antisymm hsub
    (hu.subset_of_closure_inter_subset ho ⟨v, hsub hv, hv⟩ fun x hx ↦ ?_)
  have hi : V ⊆ closure V ∩ U := subset_inter subset_closure hsub
  have hfix : r x = x := he.of_subset_closure (hr.mono inter_subset_right)
    continuousOn_id hi inter_subset_left hx
  exact hfix ▸ hm hx.2

/-- A continuous section with open image in a preconnected space
is a two-sided inverse. -/
theorem image_eq_of_open_section (hu : IsPreconnected U) (hne : D.Nonempty)
    {f : X → Y} {g : Y → X} (hf : ContinuousOn f U) (hg : ContinuousOn g D)
    (hm : MapsTo f U D) (hn : MapsTo g D U) (hi : LeftInvOn f g D)
    (ho : IsOpen (g '' D)) : g '' D = U ∧ LeftInvOn g f U := by
  have he : EqOn (g ∘ f) id (g '' D) := by
    rintro _ ⟨y, hy, rfl⟩
    exact congrArg g (hi hy)
  have heq := eq_of_isOpen_retract hu ho (hne.image g) hn.image_subset
    (hg.comp hf hm) (fun x hx ↦ mem_image_of_mem _ (hm hx)) he
  exact ⟨heq, fun _ hx ↦ he (heq.ge hx)⟩

end TopologyByExample
