/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Pure

/-!
# Cyclic generators of a bounded abelian group

Take a maximal family of independent cyclic subgroups whose sum is pure.
If they do not generate the whole group, a maximal order element of the
quotient provides another summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open Submodule

variable {G : Type} [AddCommGroup G] {S : Set G}

/-- The nonzero elements of the family generate a direct sum of cyclic groups. -/
structure Direct (S : Set G) : Prop where
  /-- Omit trivial summands. -/
  nz : (0 : G) ∉ S
  /-- Each cyclic summand meets the sum of the others trivially. -/
  independent : ∀ x ∈ S, ∀ a : ℤ, a • x ∈ span ℤ (S \ {x}) → a • x = 0

theorem Direct.adjoin (h : Direct S) {y : G} (hy : y ∉ span ℤ S)
    (he : ∀ a : ℤ, a • y ∈ span ℤ S → a • y = 0) : Direct (insert y S) := by
  refine ⟨fun hz ↦ ?_, fun x hx a ha ↦ ?_⟩
  · rcases Set.mem_insert_iff.mp hz with rfl | hz
    · exact hy (zero_mem _)
    exact h.nz hz
  rcases Set.mem_insert_iff.mp hx with rfl | hx
  · apply he
    refine span_mono ?_ ha
    intro t ht
    exact (Set.mem_insert_iff.mp ht.1).resolve_left (fun h ↦ ht.2 (mem_singleton_iff.mpr h))
  have hh : a • x ∈ span ℤ (insert y (S \ {x})) := by
    refine span_mono ?_ ha
    intro t ht
    exact (Set.mem_insert_iff.mp ht.1).elim (fun h ↦ Set.mem_insert_iff.mpr (.inl h))
      fun hm ↦ Set.mem_insert_iff.mpr (.inr ⟨hm, ht.2⟩)
  obtain ⟨b, z, hz, hq⟩ := mem_span_insert.mp hh
  have hb : b • y = 0 := he b (by
    rw [eq_sub_of_add_eq hq.symm]
    exact (span ℤ S).sub_mem ((span ℤ S).smul_mem a (subset_span hx))
      (span_mono sdiff_subset hz))
  rw [hb, zero_add] at hq
  exact h.independent x hx a (hq.symm ▸ hz)

theorem mem_span_chain {I : Type} [Nonempty I] {T : I → Set G} (h : Directed (· ⊆ ·) T)
    {x : G} (hx : x ∈ span ℤ (⋃ i, T i)) : ∃ i, x ∈ span ℤ (T i) := by
  rw [span_iUnion] at hx
  refine (mem_iSup_of_directed _ ?_).mp hx
  intro i j
  obtain ⟨k, hi, hj⟩ := h i j
  exact ⟨k, span_mono hi, span_mono hj⟩

theorem chain_direct {I : Type} [Nonempty I] {T : I → Set G}
    (h : Directed (· ⊆ ·) T) (hd : ∀ i, Direct (T i)) :
    Direct (⋃ i, T i) := by
  refine ⟨fun hz ↦ ?_, fun x hx a ha ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact (hd i).nz hi
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    have hm : Directed (· ⊆ ·) (fun j ↦ T j \ {x}) := by
      intro j k
      obtain ⟨l, hj, hk⟩ := h j k
      exact ⟨l, sdiff_subset_sdiff hj subset_rfl, sdiff_subset_sdiff hk subset_rfl⟩
    rw [iUnion_sdiff] at ha
    obtain ⟨j, hj⟩ := mem_span_chain hm ha
    obtain ⟨k, hik, hjk⟩ := h i j
    exact (hd k).independent x (hik hi) a (span_mono (sdiff_subset_sdiff hjk subset_rfl) hj)

theorem chain_upper {I : Type} [Nonempty I] {T : I → Set G}
    (h : Directed (· ⊆ ·) T) (hd : ∀ i, Direct (T i)) (hp : ∀ i, Pure (span ℤ (T i))) :
    Direct (⋃ i, T i) ∧ Pure (span ℤ (⋃ i, T i)) := by
  refine ⟨chain_direct h hd, fun n x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_span_chain h hx
  obtain ⟨y, hy, he⟩ := hp i n x hi
  exact ⟨y, span_mono (subset_iUnion T i) hy, he⟩

theorem cyclic_of_bounded {m : ℕ} (hm : 0 < m) (hk : ∀ x : G, m • x = 0) :
    ∃ S : Set G, Direct S ∧ span ℤ S = ⊤ := by
  let A := {S : Set G | Direct S ∧ Pure (span ℤ S)}
  have h0 : ∅ ∈ A := by
    refine ⟨⟨by simp, by simp⟩, fun n x hx ↦ ⟨0, zero_mem _, ?_⟩⟩
    simpa using hx
  obtain ⟨S, -, hS⟩ := zorn_subset_nonempty A (by
    intro C hC hc hn
    have : Nonempty C := hn.to_subtype
    exact ⟨⋃ c : C, c.val, chain_upper hc.directedOn.directed_val
      (fun c ↦ (hC c.property).1) (fun c ↦ (hC c.property).2),
      fun c hc ↦ subset_iUnion (fun c : C ↦ c.val) ⟨c, hc⟩⟩) ∅ h0
  refine ⟨S, hS.prop.1, ?_⟩
  by_contra hne
  obtain ⟨z, hz, hi, hp⟩ := hS.prop.2.step hne hm hk
  have hmem : insert z S ∈ A := by
    refine ⟨hS.prop.1.adjoin hz hi, ?_⟩
    rw [span_insert, sup_comm]
    exact hp
  exact hz (subset_span (hS.le_of_ge hmem (subset_insert _ _) (mem_insert _ _)))

end TopologyByExample.OpenProblems.Resolved.WideGroups
