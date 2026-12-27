/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Tactic.TypeStar

/-!
# Unique choices in a proper family

A closed condition cutting out a single point per fibre of a
proper map gives a continuous selection, even after base change.
In particular the fibres may have no common compact bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : X → Y} {g : Z → Y} {R : Z → X → Prop}

/-- Existence of a solution to a closed condition over a proper
map is closed in a continuous family of parameters. -/
theorem isClosed_exists_of_proper (hf : IsProperMap f) (hg : Continuous g)
    (hr : IsClosed {p : Z × X | R p.1 p.2}) :
    IsClosed {z : Z | ∃ x, f x = g z ∧ R z x} := by
  let D := {p : Z × X | R p.1 p.2}
  have he : {z : Z | ∃ x, f x = g z ∧ R z x} =
      (fun z ↦ (z, g z)) ⁻¹' (Prod.map id f '' D) := by
    ext z
    constructor
    · rintro ⟨x, hx, h⟩
      exact ⟨(z, x), h, Prod.ext rfl hx⟩
    · rintro ⟨⟨w, x⟩, h, he⟩
      have he₁ : w = z := congrArg Prod.fst he
      subst w
      exact ⟨x, congrArg Prod.snd he, h⟩
  rw [he]
  exact ((isProperMap_id.prodMap hf).isClosedMap D hr).preimage (continuous_id.prodMk hg)

/-- A unique solution depends continuously on the parameter. -/
theorem exists_continuous_choice_of_proper (hf : IsProperMap f) (hg : Continuous g)
    (hr : IsClosed {p : Z × X | R p.1 p.2}) (hu : ∀ z, ∃! x, f x = g z ∧ R z x) :
    ∃ s : C(Z, X), ∀ z, f (s z) = g z ∧ R z (s z) := by
  choose s hs using fun z ↦ (hu z).exists
  have hc : Continuous s := by
    rw [continuous_iff_isClosed]
    intro D hd
    have he : s ⁻¹' D = {z | ∃ x, f x = g z ∧ (R z x ∧ x ∈ D)} := by
      ext z
      constructor
      · exact fun h ↦ ⟨s z, (hs z).1, (hs z).2, h⟩
      · rintro ⟨x, hx, h, hm⟩
        have he : s z = x := (hu z).unique (hs z) ⟨hx, h⟩
        exact (show s z ∈ D by rwa [he])
    rw [he]
    exact isClosed_exists_of_proper hf hg (hr.inter (hd.preimage continuous_snd))
  exact ⟨⟨s, hc⟩, hs⟩

end TopologyByExample
