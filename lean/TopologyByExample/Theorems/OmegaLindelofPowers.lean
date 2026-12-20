/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.TinyBundle007

/-!
# Countable ω-subcovers and finite powers

Thinning an indexed family that covers finite subsets allows the whole space as
a member. This form also applies to families defined by pointwise approximation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A countable choice of indices still covers every finite set in a single member. -/
theorem CountableSubcover.thin_omega (h : CountableSubcover .omega X)
    {ι : Type*} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ s : Set X, s.Finite → ∃ i, s ⊆ U i) :
    ∃ I : Set ι, I.Countable ∧ ∀ s : Set X, s.Finite → ∃ i ∈ I, s ⊆ U i := by
  by_cases hu : univ ∈ range U
  · obtain ⟨i, hi⟩ := hu
    exact ⟨{i}, countable_singleton _, fun s _ ↦ ⟨i, rfl, by rw [hi]; exact subset_univ s⟩⟩
  obtain ⟨i, -⟩ := hc ∅ finite_empty
  obtain ⟨V, hv, hV, hcov⟩ := h.out (range U) ⟨⟨_, mem_range_self i⟩,
    forall_mem_range.mpr ho, fun _ ↦ hu, fun s hs ↦ by
      obtain ⟨j, hj⟩ := hc s hs
      exact ⟨_, mem_range_self j, hj⟩⟩
  choose f hf using fun v : V ↦ hv v.property
  have : Countable V := hV.to_subtype
  refine ⟨range f, countable_range _, fun s hs ↦ ?_⟩
  obtain ⟨v, hv, hsv⟩ := hcov s hs
  refine ⟨_, mem_range_self (f := f) ⟨v, hv⟩, ?_⟩
  rw [hf]
  exact hsv

/-- Every finite power of an ω-Lindelöf space is Lindelöf. -/
theorem CountableSubcover.lindelof_pi (h : CountableSubcover .omega X)
    (ι : Type*) [Finite ι] : LindelofSpace (ι → X) := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {α} U ho hc ↦ ?_⟩
  let W (F : Finset α) := ⋃ i ∈ F, U i
  let A := {s : Set X | IsOpen s ∧ ∃ F : Finset α, univ.pi (fun _ : ι ↦ s) ⊆ W F}
  have ha (s : Set X) (hs : s.Finite) : ∃ t : A, s ⊆ t.val := by
    obtain ⟨F, hf⟩ := (isCompact_univ_pi (fun _ : ι ↦ hs.isCompact)).elim_finite_subcover
      U ho (fun _ _ ↦ hc (mem_univ _))
    have hw : IsOpen (W F) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
    obtain ⟨t, ht, hst, htF⟩ := SelectionPrinciples.exists_open_uniform_power hs.toFinset
      hw (by simpa only [Finite.coe_toFinset] using hf)
    exact ⟨⟨t, ht, F, htF⟩, by simpa only [Finite.coe_toFinset] using hst⟩
  obtain ⟨B, hb, hcov⟩ := h.thin_omega (fun t : A ↦ t.val) (fun t ↦ t.property.1) ha
  choose F hF using fun t : A ↦ t.property.2
  refine ⟨⋃ t ∈ B, (F t : Set α), hb.biUnion fun t _ ↦ (F t).countable_toSet, ?_⟩
  intro x _
  obtain ⟨t, ht, hx⟩ := hcov (range x) (finite_range _)
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hF t (a := x) fun j _ ↦ hx (mem_range_self j))
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨t, ht, hi⟩, hxi⟩

/-- A space is ω-Lindelöf if and only if all its finite powers are Lindelöf. -/
theorem countableSubcover_omega_iff_lindelof_fin :
    CountableSubcover .omega X ↔ ∀ n : ℕ, LindelofSpace (Fin n → X) := by
  classical
  refine ⟨fun h n ↦ h.lindelof_pi _, fun h ↦ ⟨fun U hu ↦ ?_⟩⟩
  let V (n : ℕ) (u : U) := univ.pi (fun _ : Fin n ↦ u.val)
  have thin (n : ℕ) : ∃ s : Set U, s.Countable ∧
      (univ : Set (Fin n → X)) ⊆ ⋃ u ∈ s, V n u := by
    have := h n
    refine isLindelof_iff_countable_subcover.mp isLindelof_univ (V n)
      (fun u ↦ isOpen_set_pi finite_univ fun _ _ ↦ hu.2.1 _ u.property) ?_
    intro x _
    obtain ⟨u, hm, hs⟩ := hu.2.2.2 (range x) (finite_range _)
    exact mem_iUnion.mpr ⟨⟨u, hm⟩, fun i _ ↦ hs (mem_range_self i)⟩
  choose s hs hcov using thin
  refine ⟨Subtype.val '' (⋃ n, s n), image_subset_iff.mpr fun u _ ↦ u.property,
    (countable_iUnion hs).image _, ?_⟩
  intro a ha
  let F := (show a.Finite from ha).toFinset
  let x : Fin F.card → X := fun i ↦ F.equivFin.symm i
  obtain ⟨u, hu, hx⟩ := mem_iUnion₂.mp (hcov F.card (mem_univ x))
  refine ⟨u.val, mem_image_of_mem _ (mem_iUnion.mpr ⟨F.card, hu⟩), ?_⟩
  intro y hy
  have hyF : y ∈ F := (show a.Finite from ha).mem_toFinset.mpr hy
  simpa only [x, Equiv.symm_apply_apply] using hx (F.equivFin ⟨y, hyF⟩) trivial

end TopologyByExample.CoverGames
