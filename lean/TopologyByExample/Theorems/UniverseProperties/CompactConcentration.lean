/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SparseTwin036
import TopologyByExample.Theorems.MillerProductHeight

/-!
# Menger spaces obtained by concentration

Adjoin a set of points to a Menger space or to a union of fewer than `𝔡` compact sets.
If every open neighbourhood of the original space misses fewer than `𝔡` of the points,
the resulting Lindelöf space is Menger.
For a sequence of countable covers, each compact set gives a function bounding the indices
needed to cover it. Choose a function escaping all these bounds, then increase it to take care
of the remaining points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace

namespace TopologyByExample.CoverGames

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

open scoped Classical in
/-- The first hit in an enumerated open cover has open sublevels. -/
private theorem openSublevels_first_hit {V : ℕ → Set X} (ho : ∀ k, IsOpen (V k))
    (hc : ∀ x, ∃ k, x ∈ V k) :
    SelectionPrinciples.Miller.OpenSublevels (fun x ↦ Nat.find (hc x)) := by
  intro m
  have he : {x | Nat.find (hc x) ≤ m} = ⋃ k ≤ m, V k := by
    ext x
    exact ⟨fun h ↦ mem_iUnion₂.mpr ⟨_, h, Nat.find_spec (hc x)⟩, fun h ↦ by
      obtain ⟨k, hk, hv⟩ := mem_iUnion₂.mp h
      exact (Nat.find_min' (hc x) hv).trans hk⟩
  rw [he]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ ho k

/-- A uniform bound on the index needed to hit a compact set with a sequence of open sets. -/
theorem bound_open_hits {K : Set X} (hK : IsCompact K) (U : ℕ → Set X)
    (ho : ∀ k, IsOpen (U k)) (hc : ∀ x ∈ K, ∃ k, x ∈ U k) :
    ∃ m, ∀ x ∈ K, ∃ k ≤ m, x ∈ U k := by
  let V (m : ℕ) : Set X := {x | ∃ k ≤ m, x ∈ U k}
  have hV (m : ℕ) : IsOpen (V m) := by
    rw [show V m = ⋃ k ≤ m, U k from by ext; simp [V]]
    exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ ho k
  have hmon : Monotone V := fun _ _ h _ ⟨k, hk, hx⟩ ↦ ⟨k, hk.trans h, hx⟩
  obtain ⟨m, hm⟩ := hK.elim_directed_cover V hV (fun x hx ↦ by
    obtain ⟨k, hk⟩ := hc x hx
    exact mem_iUnion.mpr ⟨k, k, le_rfl, hk⟩) hmon.directed_le
  exact ⟨m, fun _ hx ↦ hm hx⟩

/-- Fewer than `𝔡` functions admit a single function exceeding each at some coordinate. -/
theorem exists_exceeding {ι : Type} (hι : #ι < dominatingNumber) (f : ι → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ i, ∃ n, f i n < g n := by
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (mk_range_le.trans_lt hι : #(range f) < dominatingNumber)
  refine ⟨g, fun i ↦ by_contra fun h ↦ hg _ (mem_range_self i) ?_⟩
  exact Eventually.of_forall fun n ↦ not_lt.mp fun hlt ↦ h ⟨n, hlt⟩

private theorem concentrated {A R : Set X}
    (hA : ∀ V : ℕ → ℕ → Set X, (∀ n k, IsOpen (V n k)) →
      (∀ x ∈ A, ∀ n, ∃ k, x ∈ V n k) → ∃ g : ℕ → ℕ, ∀ x ∈ A, ∃ n, ∃ k ≤ g n, x ∈ V n k)
    (hc : ∀ U : Set X, IsOpen U → A ⊆ U → #↥(R \ U) < dominatingNumber)
    [LindelofSpace ↥(A ∪ R)] : Wins .point .fin .sequence ↥(A ∪ R) := by
  classical
  let Y := A ∪ R
  apply SelectionPrinciples.Miller.menger_of_increasing
  intro U hU hmon hcut
  choose V hV heq using fun n k ↦ isOpen_induced_iff.mp (hU n k)
  have hcov (x : X) (hx : x ∈ Y) (n : ℕ) : ∃ k, x ∈ V n k := by
    obtain ⟨k, hk⟩ := hcut n ⟨x, hx⟩
    rw [← heq] at hk
    exact ⟨k, hk⟩
  obtain ⟨g, hg⟩ := hA V hV fun x hx ↦ hcov x (Or.inl hx)
  let W := ⋃ n, ⋃ k ≤ g n, V n k
  have ho : IsOpen W := isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hV n k
  have hW : A ⊆ W := by
    intro x hx
    obtain ⟨n, k, hk, hv⟩ := hg x hx
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨k, hk, hv⟩⟩
  choose d hd using fun x : ↥(R \ W) ↦ hcov x (Or.inr x.property.1)
  obtain ⟨b, hb⟩ := exists_exceeding (hc W ho hW) d
  refine ⟨fun n ↦ max (g n) (b n), fun x ↦ ?_⟩
  have : ∃ n k, k ≤ max (g n) (b n) ∧ x.val ∈ V n k := by
    by_cases hx : x.val ∈ W
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      obtain ⟨k, hk, hv⟩ := mem_iUnion₂.mp hn
      exact ⟨n, k, hk.trans (le_max_left ..), hv⟩
    let y : ↥(R \ W) := ⟨x.val, x.property.resolve_left (fun h ↦ hx (hW h)), hx⟩
    obtain ⟨n, hn⟩ := hb y
    exact ⟨n, d y n, hn.le.trans (le_max_right ..), hd y n⟩
  obtain ⟨n, k, hk, h⟩ := this
  refine ⟨n, hmon n hk ?_⟩
  rw [← heq]
  exact h

/-- A Lindelöf space concentrated modulo `< 𝔡` on a union of fewer than `𝔡` compact sets
is Menger. -/
theorem menger_of_compact_concentration {ι : Type} (hι : #ι < dominatingNumber)
    {K : ι → Set X} (hK : ∀ i, IsCompact (K i)) {R : Set X}
    (hc : ∀ U : Set X, IsOpen U → (⋃ i, K i) ⊆ U → #↥(R \ U) < dominatingNumber)
    [LindelofSpace ↥((⋃ i, K i) ∪ R)] : Wins .point .fin .sequence ↥((⋃ i, K i) ∪ R) := by
  refine concentrated ?_ hc
  intro V hV hcov
  choose f hf using fun i n ↦ bound_open_hits (hK i) (V n) (hV n) fun x hx ↦
    hcov x (mem_iUnion.mpr ⟨i, hx⟩) n
  obtain ⟨g, hg⟩ := exists_exceeding hι f
  refine ⟨g, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := hg i
  obtain ⟨k, hk, hv⟩ := hf i n x hi
  exact ⟨n, k, hk.trans hn.le, hv⟩

/-- A Lindelöf union of fewer than `𝔡` compact sets is Menger. -/
theorem menger_of_small_compact_union {ι : Type} (hι : #ι < dominatingNumber)
    {K : ι → Set X} (hK : ∀ i, IsCompact (K i)) [LindelofSpace ↥(⋃ i, K i)] :
    Wins .point .fin .sequence ↥(⋃ i, K i) := by
  have : LindelofSpace ↥((⋃ i, K i) ∪ ∅) := by
    rw [Set.union_empty]
    infer_instance
  have h := menger_of_compact_concentration hι hK (R := ∅)
    (fun U _ _ ↦ by simpa using aleph0_pos.trans aleph0_lt_dominatingNumber)
  rw [Set.union_empty] at h
  exact h

/-- A Lindelöf space concentrated modulo `< 𝔡` on a Menger subspace is Menger. -/
theorem menger_of_concentration {A R : Set X} (hA : Wins .point .fin .sequence A)
    (hc : ∀ U : Set X, IsOpen U → A ⊆ U → #↥(R \ U) < dominatingNumber)
    [LindelofSpace ↥(A ∪ R)] : Wins .point .fin .sequence ↥(A ∪ R) := by
  classical
  refine concentrated ?_ hc
  intro V hV hcov
  let f (x : A) (n : ℕ) := Nat.find (hcov x x.property n)
  have ho (n) : SelectionPrinciples.Miller.OpenSublevels (fun x ↦ f x n) :=
    openSublevels_first_hit (V := fun k ↦ Subtype.val ⁻¹' V n k)
      (fun k ↦ (hV n k).preimage continuous_subtypeVal) (fun x ↦ hcov x x.property n)
  obtain ⟨g, hg⟩ := SelectionPrinciples.Miller.exists_larger_often hA f ho
  refine ⟨g, fun x hx ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hg ⟨x, hx⟩ 0
  exact ⟨n, f ⟨x, hx⟩ n, hn.le, Nat.find_spec (hcov x hx n)⟩

end TopologyByExample.CoverGames
