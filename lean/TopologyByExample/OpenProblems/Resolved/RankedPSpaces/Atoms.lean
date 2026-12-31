/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RankedPSpaces.Topology

/-!
# Singleton points near each node

For a test not containing a node, the range of the node meets the test
in at most a countable set or the test is a lower node. The survival lemma
therefore supplies a singleton point in any basic neighbourhood, even after
excluding countably many singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RankedPSpaces

variable {F : Node → Set Node} {k : ℕ} (hF : ∀ p, Splits p (F p))

include hF

theorem exceptions {p : Node} (hp : p ∈ side F k) (t : Test F) :
    ∃ E : Set I, E.Countable ∧ ∃ S : Set Node, S.Countable ∧ (∀ q ∈ S, Below q p) ∧
      ∀ i, p i ∉ E → (∀ q ∈ S, p i ∉ range q) → p i ∈ t.val → range p ⊆ t.val := by
  by_cases hs : range p ⊆ t.val
  · exact ⟨∅, countable_empty, ∅, countable_empty, by simp, fun _ _ _ _ ↦ hs⟩
  by_cases hc : (range p ∩ t.val).Countable
  · exact ⟨_, hc, ∅, countable_empty, by simp,
      fun i hi _ hi' ↦ (hi ⟨mem_range_self i, hi'⟩).elim⟩
  obtain ⟨n, hp, -⟩ := hp
  rcases t.property with ⟨i, hi⟩ | ⟨m, q, hq, he⟩
  · exact (hc ((hi.symm ▸ countable_singleton i : t.val.Countable).mono
      inter_subset_right)).elim
  rw [he] at hs hc ⊢
  have hb := ((compare_nodes hF hp hq).resolve_left hs).resolve_left hc
  exact ⟨∅, countable_empty, {q}, countable_singleton _, by simpa using hb,
    fun _ _ h h' ↦ (h q rfl h').elim⟩

theorem near_node {p : Node} (hp : p ∈ side F k) (x : Point F k) (hx : x.area = range p)
    {U : Set (Point F k)} (hu : IsOpen U) (hxu : x ∈ U)
    {D : Set I} (hd : D.Countable) : ∃ i, p i ∉ D ∧ atom F k (p i) ∈ U := by
  classical
  obtain ⟨T, ht, ht'⟩ := basis hu hxu
  choose E he S hs hl ha using exceptions hF hp
  have hc : (⋃ t ∈ T, S t).Countable := ht.biUnion fun t _ ↦ hs t
  have hb : ∀ q ∈ ⋃ t ∈ T, S t, Below q p := by
    intro q hq
    obtain ⟨t, -, hq⟩ := mem_iUnion₂.mp hq
    exact hl _ _ hq
  have hE : (D ∪ ⋃ t ∈ T, E t).Countable := hd.union (ht.biUnion fun t _ ↦ he t)
  obtain ⟨i, hi, hi'⟩ := survives p _ hc hb _ hE
  refine ⟨i, fun h ↦ hi (Or.inl h), ht' ?_⟩
  intro t hT
  rw [hx]
  exact singleton_subset_iff.trans ⟨ha t i (fun h ↦ hi (.inr (mem_iUnion₂.mpr ⟨t, hT, h⟩)))
    (fun q hq ↦ hi' q (mem_iUnion₂.mpr ⟨t, hT, hq⟩)), fun h ↦ h (mem_range_self _)⟩

theorem has_atom {U : Set (Point F k)} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ i, atom F k i ∈ U := by
  obtain ⟨x, hx⟩ := hne
  rcases x.good with ⟨i, hi⟩ | ⟨p, hp, he⟩
  · exact ⟨i, (Point.ext (show x.area = (atom F k i).area from hi)) ▸ hx⟩
  obtain ⟨i, -, hi⟩ := near_node hF hp x he hu hx countable_empty
  exact ⟨_, hi⟩

end TopologyByExample.OpenProblems.Resolved.RankedPSpaces
