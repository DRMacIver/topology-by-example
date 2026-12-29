/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Limit point compactness and closed points

Given a countable open cover, first cover a countably compact exceptional set with
finitely many members. If every point specializes to a closed point or a point in
the exceptional set, it remains to cover only the closed points. In particular this
works whenever the complement of the exceptional set is totally disconnected.

The closed point argument was written with OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. This generalization was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If every point specialises to a closed point or a point of a fixed countably compact
set, limit point compactness implies countable compactness. -/
public theorem countablyCompact_of_limitPointCompact_exceptions
    {E : Set X} (he : IsCountablyCompact E)
    (hc : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ E)
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U ho hu => ?_⟩
  obtain ⟨t, ht⟩ := he.elim_finite_subcover ho ((subset_univ E).trans hu)
  by_contra h
  have hex (n : ℕ) : ∃ y : X, IsClosed ({y} : Set X) ∧ ∀ i < n, y ∉ U i := by
    have hn : ¬univ ⊆ ⋃ i ∈ t ∪ Finset.range n, U i := fun hsub => h ⟨_, hsub⟩
    obtain ⟨x, _, hx⟩ := not_subset.mp hn
    obtain ⟨y, hy, hye⟩ := hc x
    have hmiss (i) (hi : i ∈ t ∪ Finset.range n) (hyi : y ∈ U i) : False :=
      hx (mem_iUnion₂.mpr ⟨i, hi, (specializes_iff_mem_closure.mpr hy).mem_open (ho i) hyi⟩)
    refine ⟨y, hye.resolve_right ?_, fun i hi => hmiss i (Finset.mem_union_right _ ?_)⟩
    · intro hyE
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (ht hyE)
      exact hmiss i (Finset.mem_union_left _ hi) hyi
    · exact Finset.mem_range.mpr hi
  choose y hy hmiss using hex
  have hinf : (range y).Infinite := by
    intro hfin
    obtain ⟨s, hs⟩ := hfin.isCompact.elim_finite_subcover U ho ((subset_univ _).trans hu)
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs (mem_range_self (s.sup id + 1)))
    exact hmiss _ i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)) hyi
  obtain ⟨x, hx⟩ := hl _ hinf
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hu (mem_univ x))
  let B := ⋃ n ∈ Finset.range (k + 1), ({y n} : Set X) \ {x}
  have hb : IsClosed B := by
    refine isClosed_biUnion_finset fun n _ => ?_
    by_cases heq : y n = x
    · simp [heq]
    · rw [sdiff_eq_left.mpr (disjoint_singleton.mpr heq)]
      exact hy n
  have hxb : x ∉ B := by simp [B]
  obtain ⟨_, ⟨⟨hyU, hyB⟩, n, rfl⟩, hne⟩ := accPt_iff_nhds.mp hx _
    (((ho k).sdiff hb).mem_nhds ⟨hk, hxb⟩)
  have hnk : n ≤ k := le_of_not_gt fun hkn => hmiss n k hkn hyU
  exact hyB (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hnk), rfl, hne⟩)

/-- A limit point compact space with a countably compact dispersion set is countably compact. -/
public theorem countablyCompact_of_limitPointCompact_dispersion {D : Set X}
    (hD : IsCountablyCompact D) (hd : IsTotallyDisconnected Dᶜ)
    (hacc : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X := by
  refine countablyCompact_of_limitPointCompact_exceptions hD (fun x ↦ ?_) hacc
  by_cases h : ∃ y ∈ closure ({x} : Set X), y ∈ D
  · obtain ⟨y, hy, hyD⟩ := h
    exact ⟨y, hy, Or.inr hyD⟩
  have hs : closure ({x} : Set X) ⊆ Dᶜ := fun y hy hyD ↦ h ⟨y, hy, hyD⟩
  have hsub := hd _ hs isPreconnected_singleton.closure
  have hx := subset_closure (mem_singleton x)
  exact ⟨x, hx, Or.inl (isClosed_of_closure_subset fun _ hy ↦ hsub hy hx)⟩

end TopologyByExample
