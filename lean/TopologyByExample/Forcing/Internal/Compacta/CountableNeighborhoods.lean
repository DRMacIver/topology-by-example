/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.CountableFip
public import TopologyByExample.Forcing.Internal.Compacta.Shrink

/-!
# Countably many closed neighbourhoods of an adherent point

If a point adheres to an ω-closed subset of a compact space, then the closures
of any countably many neighbourhoods of the point meet that subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {A : S.Part} {τ B x I : ZFSet.{u}}

theorem Adherent.of_mem (hx : x ∈ B) : Adherent τ B x :=
  fun _ _ h ↦ ⟨x, hx, h⟩

/-- Non-adherence holds on a neighbourhood of the point. -/
theorem not_adherent_open (h : ¬ Adherent τ B x) :
    ∃ U ∈ τ, x ∈ U ∧ ∀ y ∈ U, ¬ Adherent τ B y := by
  unfold Adherent at h
  push Not at h
  obtain ⟨U, hu, hx, he⟩ := h
  refine ⟨U, hu, hx, fun y hy ha ↦ ?_⟩
  obtain ⟨z, hz, hzu⟩ := ha U hu hy
  exact he z hz hzu

/-- A point of the subset satisfies all the closed neighbourhood conditions. -/
theorem Space.Part.OmegaClosed.meet_closures (ha : A.OmegaClosed)
    (hc : Compact M S.carrier S.opens) (hx : x ∈ A.closure.val)
    (hI : I ∈ M) (hi : IsCountableIn M I)
    {V : ZFSet.{u} → ZFSet.{u}} (hv : ∀ i ∈ I, V i ∈ S.opens ∧ x ∈ V i)
    (hd : Definable2 M fun i y ↦ Adherent S.opens (V i) y) :
    ∃ y ∈ A.val, ∀ i ∈ I, Adherent S.opens (V i) y := by
  obtain ⟨hx, had⟩ := A.mem_closure_val.mp hx
  refine ha.countable_fip hc hI hi hd (fun _ _ _ _ h ↦ not_adherent_open h) ?_
  intro F hf
  obtain ⟨U, hu, hxu, he⟩ := S.topology.finite_refine hx (finite_of_mem_finSubsetsIn hI hf)
    (P := fun i z ↦ z ∈ V i) fun i hi ↦ by
      obtain ⟨hv, hxv⟩ := hv i (subset_of_mem_finSubsetsIn hI hf hi)
      exact ⟨_, hv, hxv, fun _ h ↦ h⟩
  obtain ⟨y, hy, hyu⟩ := had U hu hxu
  exact ⟨y, hy, fun _ h ↦ Adherent.of_mem (he _ hyu _ h)⟩

end TopologyByExample.Forcing.Internal
