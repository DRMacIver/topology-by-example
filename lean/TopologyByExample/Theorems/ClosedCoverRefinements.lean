/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
import Mathlib.Data.Nat.Pairing

/-!
# Open refinements on countable closed unions

Refinements on a closed subspace lift to the original space without
increasing the number of members through any point of the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem lift_refinements (P : ∀ Y : Type u, Set (Set Y) → Prop)
    (hp : ∀ (Y : Type u) (s : Set (Set Y)) (f : Set Y → Set X), P Y s → P X (f '' s))
    {S : Set X} (hc : IsClosed S)
    (h : CoverRefinable S fun V ↦ ∀ x, ∃ n, P S {v ∈ V n | x ∈ v})
    {U : Set (Set X)} (ho : ∀ A ∈ U, IsOpen A) (hu : ⋃₀ U = univ) :
    ∃ W : ℕ → Set (Set X), (∀ n, OpenRefinement U (W n)) ∧
      ∀ x ∈ S, ∃ n, P X {w ∈ W n | x ∈ w} := by
  let r (A : Set X) := (Subtype.val : S → X) ⁻¹' A
  have he : ⋃₀ (r '' U) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨A, ha, hx⟩ := Refinements.member hu x.val
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ ha, hx⟩
  obtain ⟨V, hv, ht⟩ := h.refineCover (r '' U)
    (forall_mem_image.mpr fun A ha ↦ (ho A ha).preimage continuous_subtypeVal) he
  have grow (n : ℕ) (B : Set S) (hb : B ∈ V n) :
      ∃ D, IsOpen D ∧ r D = B ∧ ∃ A ∈ U, D ⊆ A := by
    obtain ⟨E, he, hr⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp ((hv n).isOpen B hb)
    obtain ⟨_, ⟨A, ha, rfl⟩, hs⟩ := (hv n).refines B hb
    refine ⟨E ∩ A, he.inter (ho A ha), ?_, A, ha, inter_subset_right⟩
    change r E = B at hr
    exact (congrArg (· ∩ r A) hr).trans (inter_eq_left.mpr hs)
  choose! D hd hr ha using grow
  let W (n : ℕ) := D n '' V n ∪ (fun A ↦ A \ S) '' U
  refine ⟨W, fun n ↦ ⟨?_, eq_univ_of_forall fun x ↦ ?_, ?_⟩, ?_⟩
  · rintro _ (⟨B, hb, rfl⟩ | ⟨A, hA, rfl⟩)
    · exact hd n B hb
    exact (ho _ hA).sdiff hc
  · by_cases hx : x ∈ S
    · obtain ⟨B, hb, hm⟩ := Refinements.member (hv n).cover ⟨x, hx⟩
      exact mem_sUnion.mpr ⟨_, .inl (mem_image_of_mem _ hb), (hr n B hb).symm.subset hm⟩
    obtain ⟨A, hA, hm⟩ := Refinements.member hu x
    exact mem_sUnion.mpr ⟨_, .inr (mem_image_of_mem _ hA), hm, hx⟩
  · rintro _ (⟨B, hb, rfl⟩ | ⟨A, hA, rfl⟩)
    · exact ha _ _ hb
    exact ⟨_, hA, sdiff_subset⟩
  intro x hx
  obtain ⟨n, hn⟩ := ht ⟨x, hx⟩
  refine ⟨n, ?_⟩
  have hEq : {w ∈ W n | x ∈ w} = D n '' {v ∈ V n | (⟨x, hx⟩ : S) ∈ v} := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨(⟨B, hb, rfl⟩ | ⟨A, -, rfl⟩), hm⟩
      · exact ⟨B, ⟨hb, (hr n B hb).subset hm⟩, rfl⟩
      exact (hm.2 hx).elim
    rintro _ ⟨B, ⟨hb, hm⟩, rfl⟩
    exact ⟨.inl (mem_image_of_mem _ hb), (hr n B hb).symm.subset hm⟩
  exact hEq.symm ▸ hp _ _ _ hn

private theorem on_closed_cover (P : ∀ Y : Type u, Set (Set Y) → Prop)
    (hp : ∀ (Y : Type u) (s : Set (Set Y)) (f : Set Y → Set X), P Y s → P X (f '' s))
    (S : ℕ → Set X) (hc : ∀ i, IsClosed (S i)) (he : ⋃ i, S i = univ)
    (h : ∀ i, CoverRefinable (S i) fun V ↦ ∀ x, ∃ n, P (S i) {v ∈ V n | x ∈ v}) :
    CoverRefinable X fun V ↦ ∀ x, ∃ n, P X {v ∈ V n | x ∈ v} := by
  refine ⟨fun U ho hu ↦ ?_⟩
  choose W hw hs using fun i ↦ lift_refinements P hp (hc i) (h i) ho hu
  refine ⟨fun n ↦ W (Nat.unpair n).1 (Nat.unpair n).2, fun n ↦ hw _ _, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  obtain ⟨n, hn⟩ := hs i x hi
  exact ⟨Nat.pair i n, by simpa only [Nat.unpair_pair] using hn⟩

/-- Submetacompactness is preserved by countable closed unions. -/
theorem SubmetacompactSpace.of_closed_cover (S : ℕ → Set X) (hc : ∀ i, IsClosed (S i))
    (he : ⋃ i, S i = univ) (h : ∀ i, SubmetacompactSpace (S i)) : SubmetacompactSpace X :=
  on_closed_cover (fun _ s ↦ s.Finite) (fun _ _ f hs ↦ hs.image f) S hc he h

/-- Subparacompactness is preserved by countable closed unions. -/
theorem SubparacompactSpace.of_closed_cover (S : ℕ → Set X) (hc : ∀ i, IsClosed (S i))
    (he : ⋃ i, S i = univ) (h : ∀ i, SubparacompactSpace (S i)) : SubparacompactSpace X :=
  on_closed_cover (fun _ s ↦ s.Subsingleton) (fun _ _ f hs ↦ hs.image f) S hc he h

end TopologyByExample
