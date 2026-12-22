/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianGenericRoot

/-!
# Fixed points above a lower summand with a focal point

Collapse the two arms to the focal point. A fixed point of the
induced map on the lower part gives either a fixed point or an
invariant arm for the original map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GenericRoot

open ArtinianEnds End

universe u

variable {X Z U V : Type u} [TopologicalSpace X] [TopologicalSpace Z]
  [TopologicalSpace U] [TopologicalSpace V]

private theorem fixed_on_arm [h : FixedPointProperty U]
    (i : U → X) (hi : IsClosedEmbedding i) {f : X → X} (hf : Continuous f)
    {p : X} (hp : ∀ u, p ⤳ i u) (he : f p ∈ range i) : ∃ x, f x = x := by
  have hmaps (u : U) : ∃ v : U, i v = f (i u) :=
    ((hp u).map hf).mem_closed hi.isClosed_range he
  choose g hg using hmaps
  have hc : Continuous g := hi.isEmbedding.continuous_iff.mpr (by
    rw [show i ∘ g = f ∘ i from funext hg]
    exact hf.comp hi.continuous)
  obtain ⟨u, hu⟩ := h.out g hc
  exact ⟨i u, (hg u).symm.trans (congrArg i hu)⟩

/-- Fixed-point properties pass to this ordinal sum if the lower part
has a focal point and both arms have the fixed-point property. -/
theorem fixed [h : FixedPointProperty Z] [hc : HasFocalPoint Z]
    [FixedPointProperty U] [FixedPointProperty V] : FixedPointProperty (End Z (U ⊕ V)) := by
  obtain ⟨z, hz⟩ := hc.out
  let r : End Z (U ⊕ V) → Z
    | low a => a
    | high _ => z
  have hr : Continuous r := continuous_def.mpr fun S hs ↦
    ⟨hs, hs.preimage (continuous_const (y := z)), fun _ he a ↦ (hz a).mem_open hs he⟩
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨a, ha⟩ := h.out (r ∘ f ∘ low) (hr.comp (hf.comp low_open.continuous))
  change r (f (low a)) = a at ha
  cases he : f (low a) with
  | low b =>
    rw [he] at ha
    exact ⟨low a, he.trans (congrArg low ha)⟩
  | high t =>
    cases t with
    | inl x =>
      exact fixed_on_arm (high ∘ Sum.inl : U → End Z (U ⊕ V)) (high_closed.comp .inl) hf
        (p := low a) (fun _ ↦ across _ _) ⟨x, he.symm⟩
    | inr y =>
      exact fixed_on_arm (high ∘ Sum.inr : V → End Z (U ⊕ V)) (high_closed.comp .inr) hf
        (p := low a) (fun _ ↦ across _ _) ⟨y, he.symm⟩

end TopologyByExample.GenericRoot
