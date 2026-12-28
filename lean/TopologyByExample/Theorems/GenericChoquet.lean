/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteGeneric
public import TopologyByExample.Theorems.PointGames

/-!
# Open parts with generic points and the strong Choquet game

At each point assign a neighbourhood so that in every nonempty set
one assignment cuts out a part with a common generalization. Apply
this condition to the set of points marked during the game.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace StronglyChoquetSpace

private def Good (U : Set X) : Prop :=
  ∃ V : X → Set X, (∀ x ∈ U, V x ∈ 𝓝 x ∧ V x ⊆ U) ∧
    ∀ S ⊆ U, S.Nonempty → ∃ x ∈ S, ∃ p : X, ∀ y ∈ S ∩ V x, p ⤳ y

private theorem Good.isOpen {U : Set X} (h : Good U) : IsOpen U := by
  obtain ⟨V, hv, _⟩ := h
  exact isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset (hv x hx).1 (hv x hx).2

/-- Use the assignment on the earliest good open set containing each point. -/
private theorem good_union : Good (⋃₀ {U : Set X | Good U}) := by
  classical
  let G := ⋃₀ {U : Set X | Good U}
  choose! V hv hs using fun (U : Set X) (h : Good U) ↦ h
  have first (x : X) (hx : x ∈ G) : ∃ U : Set X, Good U ∧ x ∈ U ∧
      ∀ W : Set X, Good W → x ∈ W → ¬ WellOrderingRel W U := by
    obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp hx
    obtain ⟨U, ⟨hu, hxu⟩, hm⟩ := WellOrderingRel.isWellOrder.wf.has_min
      {U : Set X | Good U ∧ x ∈ U} ⟨W, hw, hxw⟩
    exact ⟨U, hu, hxu, fun W hw hx ↦ hm W ⟨hw, hx⟩⟩
  choose! f hf hm hfirst using first
  refine ⟨fun x ↦ V (f x) x, fun x hx ↦ ?_, fun S hS hn ↦ ?_⟩
  · obtain ⟨h, hs⟩ := hv _ (hf x hx) x (hm x hx)
    exact ⟨h, hs.trans (subset_sUnion_of_mem (hf x hx))⟩
  obtain ⟨z, hz⟩ := hn
  obtain ⟨U, ⟨hu, hi⟩, hmin⟩ := WellOrderingRel.isWellOrder.wf.has_min
    {U : Set X | Good U ∧ (S ∩ U).Nonempty}
    ⟨f z, hf z (hS hz), z, hz, hm z (hS hz)⟩
  obtain ⟨x, ⟨hx, hx'⟩, p, hp⟩ := hs U hu _ inter_subset_right hi
  have he : f x = U := by
    rcases trichotomous_of WellOrderingRel (f x) U with h | h | h
    · exact (hmin _ ⟨hf x (hS hx), x, hx, hm x (hS hx)⟩ h).elim
    · exact h
    · exact (hfirst x (hS hx) U hu hx' h).elim
  refine ⟨x, hx, p, ?_⟩
  simp only [he]
  exact fun y hy ↦ hp y ⟨⟨hy.1, (hv U hu x hx').2 hy.2⟩, hy.2⟩

/-- One more open part of the complement extends a neighbourhood assignment. -/
private theorem Good.extend {G W : Set X} (h : Good G) (hw : IsOpen W) {p : X}
    (hs : Gᶜ ∩ W ⊆ closure {p}) : Good (G ∪ W) := by
  classical
  obtain ⟨V, hv, hV⟩ := h
  refine ⟨fun x ↦ if x ∈ G then V x else W, fun x hx ↦ ?_, fun S hS hn ↦ ?_⟩
  · dsimp only
    split
    · next h => exact ⟨(hv x h).1, (hv x h).2.trans subset_union_left⟩
    next h => exact ⟨hw.mem_nhds (hx.resolve_left h), subset_union_right⟩
  by_cases h : (S ∩ G).Nonempty
  · obtain ⟨x, ⟨hx, hG⟩, q, hq⟩ := hV _ inter_subset_right h
    refine ⟨x, hx, q, ?_⟩
    simp only [ite_eq_left hG]
    exact fun y hy ↦ hq y ⟨⟨hy.1, (hv x hG).2 hy.2⟩, hy.2⟩
  obtain ⟨x, hx⟩ := hn
  refine ⟨x, hx, p, fun y hy ↦ specializes_iff_mem_closure.mpr (hs ?_)⟩
  have hn : y ∉ G := fun h' ↦ h ⟨y, hy.1, h'⟩
  exact ⟨hn, (hS hy.1).resolve_left hn⟩

/-- It suffices that each nonempty closed subspace has a nonempty open part
with a generic point. -/
theorem of_open_generic
    (h : ∀ F : Set X, IsClosed F → F.Nonempty →
      ∃ x ∈ F, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ F ∩ U ⊆ closure {x}) :
    StronglyChoquetSpace X := by
  let G := ⋃₀ {U : Set X | Good U}
  have hg : Good G := good_union
  have he : G = univ := by
    by_contra hn
    obtain ⟨p, hp, U, hu, hpu, hs⟩ := h Gᶜ hg.isOpen.isClosed_compl
      ((ne_univ_iff_exists_notMem G).mp hn)
    exact hp (mem_sUnion.mpr ⟨G ∪ U, hg.extend hu hs, .inr hpu⟩)
  rw [he] at hg
  obtain ⟨V, hv, hV⟩ := hg
  refine tactic (fun _ x _ W ↦ W ⊆ V x)
    (fun _ x U hu ↦ ⟨_, inter_mem hu (hv x trivial).1, inter_subset_left, inter_subset_right⟩)
    (fun x U hu ha hr ↦ ?_)
  obtain ⟨_, ⟨n, rfl⟩, p, hp⟩ := hV _ (subset_univ (range x)) (range_nonempty _)
  obtain ⟨W, _, _, hw, he⟩ := hr n
  refine ⟨p, fun m ↦ ?_⟩
  let k := max (n + 1) m
  have hx : x k ∈ V (x n) := hw (he (ha (le_max_left _ _) (mem_of_mem_nhds (hu k))))
  exact ha (le_max_right _ _) (mem_of_mem_nhds
    (specializes_iff_nhds.mp (hp _ ⟨mem_range_self k, hx⟩) (hu k)))

end StronglyChoquetSpace

/-- Completely Baire σ-discrete spaces are strongly Choquet. -/
theorem CompletelyBaire.stronglyChoquet_of_sigmaDiscrete [SigmaDiscreteSpace X]
    (h : CompletelyBaire X) : StronglyChoquetSpace X :=
  StronglyChoquetSpace.of_open_generic h.open_generic

end TopologyByExample
