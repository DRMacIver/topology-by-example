/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphRestrictions
public import TopologyByExample.Spaces.JonesGraphAnalytic

/-!
# Two Jones graph constructions without cardinal hypotheses

At every stage assign a specified first coordinate, hit a closed
set with uncountable projection and exclude a closed relation if
the current extension rule permits it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal BernsteinRecursion CDHBernstein

/-- The closed relations forbidden in the chosen mode are all excluded. -/
def Guarded (m : Mode) (S : Set Plane) : Prop :=
  ∀ R : Set (Plane × Plane), IsClosed R → Eligible m R → Sealed S R

namespace PartialGraph

variable {m : Mode} (p : PartialGraph m) {κ : Cardinal.{0}}

private theorem assign (hk : ℵ₀ ≤ κ) (hp : #p.graph ≤ κ) (x : ℝ) :
    ∃ q : PartialGraph m, p ≤ q ∧ #q.graph ≤ κ ∧ x ∈ Prod.fst '' q.graph := by
  by_cases hx : x ∈ Prod.fst '' p.graph
  · exact ⟨p, le_rfl, hp, hx⟩
  obtain ⟨q, hq, hqk, hqa, -⟩ := p.extend hk hp (a := (x, 0)) hx
  exact ⟨q, hq, hqk, _, hqa, rfl⟩

private theorem hit (hk : ℵ₀ ≤ κ) (hp : #p.graph ≤ κ) (hc : κ < 𝔠) (C : Closed Plane) :
    ∃ q : PartialGraph m, p ≤ q ∧ #q.graph ≤ κ ∧
      (¬(Prod.fst '' C.val).Countable → (q.graph ∩ C.val).Nonempty) := by
  by_cases hu : (Prod.fst '' C.val).Countable
  · exact ⟨p, le_rfl, hp, fun h ↦ (h hu).elim⟩
  have hm : #(Prod.fst '' p.graph) < 𝔠 := mk_image_le.trans_lt (hp.trans_lt hc)
  obtain ⟨_, ⟨a, ha, rfl⟩, hn⟩ := exists_outside (projection_card C.property hu) hm
  obtain ⟨q, hq, hqk, hqa, -⟩ := p.extend hk hp (a := a) hn
  exact ⟨q, hq, hqk, fun _ ↦ ⟨a, hqa, ha⟩⟩

private def request (x : ℝ) (C : Closed Plane) (R : Closed (Plane × Plane)) (q : PartialGraph m) :
    Prop :=
  x ∈ Prod.fst '' q.graph ∧ (¬(Prod.fst '' C.val).Countable → (q.graph ∩ C.val).Nonempty) ∧
    (Eligible m R.val → Sealed q.graph R.val)

private theorem request_mono (x : ℝ) (C : Closed Plane) (R : Closed (Plane × Plane)) :
    Monotone (request (m := m) x C R) := by
  intro p q h
  rintro ⟨hx, hc, hr⟩
  exact ⟨image_mono h hx, fun hu ↦ (hc hu).mono (inter_subset_inter h Subset.rfl),
    fun he ↦ (hr he).mono h⟩

private theorem step (hk : ℵ₀ ≤ κ) (hp : #p.graph ≤ κ) (hc : κ < 𝔠)
    (x : ℝ) (C : Closed Plane) (R : Closed (Plane × Plane)) :
    ∃ q : PartialGraph m, p ≤ q ∧ #q.graph ≤ κ ∧ request x C R q := by
  obtain ⟨q, hq, hqk, hx⟩ := p.assign hk hp x
  obtain ⟨s, hs, hsk, ht⟩ := q.hit hk hqk hc C
  have hm : x ∈ Prod.fst '' s.graph := image_mono hs hx
  by_cases h : Eligible m R.val
  · obtain ⟨u, hu, huk, he⟩ := s.exclude hk hsk hc h
    exact ⟨u, (hq.trans hs).trans hu, huk, image_mono hu hm,
      fun hi ↦ (ht hi).mono (inter_subset_inter hu Subset.rfl), fun _ ↦ he⟩
  exact ⟨s, hq.trans hs, hsk, hm, ht, fun he ↦ (h he).elim⟩

/-- Simultaneous completion of all three requirements. -/
theorem construct (mode : Mode) :
    ∃ A : Example, (mode = .linear → Linear A.graph) ∧ Guarded mode A.graph := by
  obtain ⟨x, hx⟩ := listing mk_real.le
  obtain ⟨C, hc⟩ := list_closed (V := Plane)
  obtain ⟨R, hr⟩ := list_closed (V := Plane × Plane)
  have hs : #(start mode).graph ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr (countable_singleton _)
  obtain ⟨q, hq⟩ := realize (upper mode) _ hs
    (fun i ↦ request (x i) (C i) (R i)) (fun _ ↦ request_mono _ _ _)
    (fun _ p _ hk ht hp ↦ p.step hk hp ht _ _ _)
  have total (u : ℝ) : ∃ a ∈ q.graph, a.1 = u := by
    obtain ⟨i, rfl⟩ := hx u
    exact (hq i).1
  have hits : Hits q.graph := by
    intro F hf
    obtain ⟨i, hi⟩ := hc ⟨F, hf⟩
    rw [← show (C i).val = F from congrArg Subtype.val hi]
    exact (hq i).2.1
  refine ⟨⟨_, q.single, total, hits⟩, q.linear, ?_⟩
  intro F hf
  obtain ⟨i, hi⟩ := hr ⟨F, hf⟩
  rw [← show (R i).val = F from congrArg Subtype.val hi]
  exact (hq i).2.2

end PartialGraph

end TopologyByExample.JonesGraph
