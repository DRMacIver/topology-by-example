/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CoherentTraces

/-!
# Hausdorff subspaces of the coherent trace space

Fix a subspace A. For each trace on a countable initial segment and each
value bound, ask if a point of A has all its low entries in the trace up to
a prescribed ordinal. Enlarge the segment to include a failure for each
question that ever fails.

After countably many enlargements two points of A with the same trace on
the resulting segment cannot have disjoint relative neighbourhoods. Hence
every Hausdorff subspace is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.CoherentTraces

open OmegaOne

private theorem extend (A : Set Point) (a : OmegaOne) :
    ∃ c, a ≤ c ∧ ∀ (n : ℕ) (x : Point), x ∈ A → low n x ∩ below c ⊆ below a →
      ∀ b, ∃ z ∈ A, low n z ∩ below b ⊆ trace a x := by
  have := (countable_trace a).to_subtype
  let fails (q : ℕ × range (trace a)) (b : OmegaOne) :=
    ¬∃ z ∈ A, low q.1 z ∩ below b ⊆ q.2.val
  choose! f hf using fun q (h : ∃ b, fails q b) ↦ h
  obtain ⟨c, hc⟩ := bddAbove_of_countable ((countable_range f).insert a)
  refine ⟨c, hc (mem_insert _ _), fun n x hx h b ↦ ?_⟩
  by_contra hn
  let q : ℕ × range (trace a) := (n, ⟨trace a x, mem_range_self x⟩)
  have hfc : f q ≤ c := hc (mem_insert_of_mem _ (mem_range_self q))
  exact hf q ⟨b, hn⟩ ⟨x, hx, fun _ ht ↦ ⟨ht.1.1, h ⟨ht.1, lt_of_lt_of_le ht.2 hfc⟩⟩⟩

private theorem common_trace (A : Set Point) :
    ∃ d, ∀ (n : ℕ) (x : Point), x ∈ A →
      ∀ b, ∃ z ∈ A, low n z ∩ below b ⊆ trace d x := by
  choose step hs he using extend A
  obtain ⟨d, hd⟩ := stable_bound step hs
  refine ⟨d, fun n x hx b ↦ ?_⟩
  obtain ⟨a, ha, hk⟩ := hd _ (finite_low n x)
  obtain ⟨z, hz, h⟩ := he a n x hx hk b
  exact ⟨z, hz, fun _ ht ↦ ⟨(h ht).1, lt_of_lt_of_le (h ht).2 ((hs a).trans ha)⟩⟩

/-- In a Hausdorff subspace a single countable initial segment separates the
points, so there are only countably many of them. -/
public theorem countable_of_t2 (A : Set Point) [T2Space A] : A.Countable := by
  obtain ⟨d, hd⟩ := common_trace A
  have := (countable_trace d).to_subtype
  let f : A → range (trace d) := fun x ↦ ⟨_, mem_range_self x.val⟩
  refine countable_coe_iff.mp (Function.Injective.countable (f := f) ?_)
  intro x y hxy
  have he : trace d x.val = trace d y.val := congrArg Subtype.val hxy
  by_contra h
  obtain ⟨U, V, hu, hv, hx, hy, hdis⟩ := t2_separation h
  obtain ⟨U, hu', rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V, hv', rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨b, m, hU⟩ := hu' x.val hx
  obtain ⟨c, n, hV⟩ := hv' y.val hy
  obtain ⟨z, hz, hzx⟩ := hd (max m n) x.val x.prop (max b c)
  have hzy := hzx
  rw [he] at hzy
  refine disjoint_left.mp hdis (show (⟨z, hz⟩ : A) ∈ Subtype.val ⁻¹' U from ?_) ?_
  · exact hU (basic_anti (le_max_left _ c) (le_max_left _ n) fun _ ht ↦ (hzx ht).1)
  · exact hV (basic_anti (le_max_right b _) (le_max_right m _) fun _ ht ↦ (hzy ht).1)

end TopologyByExample.CoherentTraces
