/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinSafeguards
public import TopologyByExample.Spaces.VerticalBernsteinFusion

/-!
# Adjoining one motion

Simultaneously enforce all the group requirements and any further countable family of tasks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- Orbits of accepted points do not meet any forbidden point. -/
def Separate (G : Subgroup Motion) (P Q : Set V) : Prop :=
  ∀ g ∈ G, ∀ p ∈ P, g p ∉ Q

variable {G : Subgroup Motion} {P Q : Set V} {m : Mode} {A : Set (V × V)}
  {T : Table} {f : Motion}

theorem separate_enlarged (he : ∀ E ∈ protections G P Q, f ∈ E) :
    Separate (enlarged G f) P Q := by
  intro g hg x hx hy
  obtain ⟨a, w, _, rfl⟩ := reduced_form hg
  have ht : {u | word a w u x ≠ word a w f x} ∈ protections G P Q :=
    ⟨(a, w, ⟨x, hx⟩, ⟨_, hy⟩), rfl⟩
  exact he _ ht rfl

theorem adjoin [Countable G] (hG : Admissible G) (hP : P.Countable)
    (hQ : Q.Countable) (hs : Stable G Q) (hd : Disjoint P Q) (ha : A ⊆ P ×ˢ P)
    (hf : f ∈ m.permits) (ht : Fits f T) (hl : Legal A T)
    {S : Set (Set Motion)} (hc : S.Countable) (he : ∀ E ∈ S, Task m A E) :
    ∃ u ∈ m.permits, Fits u T ∧ (∀ E ∈ S, u ∈ E) ∧
      Admissible (enlarged G u) ∧ Separate (enlarged G u) P Q := by
  have : Countable P := hP.to_subtype
  have : Countable Q := hQ.to_subtype
  have cv : (variations G m).Countable := Set.countable_range _
  have cp : (protections G P Q).Countable := Set.countable_range _
  obtain ⟨u, hu, hfit, hu'⟩ := realize_tasks hf ht hl (hc.union (cv.union cp))
    (fun _ hh ↦ hh.elim (he _) fun hv ↦ hv.elim (variation_task hG)
      (protection_task hs hQ hd ha))
  refine ⟨u, hu, hfit, fun _ hh ↦ hu' _ (.inl hh), admissible_enlarged hG hu ?_,
    separate_enlarged fun _ hh ↦ hu' _ (.inr (.inr hh))⟩
  intro a w hr hn
  have hh : {u | Varies (word a w u)} ∈ variations G m :=
    ⟨⟨(a, w), hr, hn⟩, rfl⟩
  exact hu' _ (.inr (.inl hh))

end TopologyByExample.VerticalBernstein
