/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Category
public import TopologyByExample.Theorems.BooleanTrace.Rothberger

/-!
# A projection criterion for hereditary Rothberger selection

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

open BooleanTrace CoverGames

private def collect {I : ℕ → Type} (a : ∀ j k, I (Nat.pair j k)) (n : ℕ) : I n :=
  cast (congrArg I (Nat.pair_unpair n)) (a n.unpair.1 n.unpair.2)

private theorem collect_pair {I : ℕ → Type} (a : ∀ j k, I (Nat.pair j k)) (j k : ℕ) :
    collect a (Nat.pair j k) = a j k := by
  unfold collect
  exact eq_of_heq ((cast_heq _ _).trans (by rw [Nat.unpair_pair]))

/-- Suppose a map to a second countable space has the following
property. Each open U contains all but countably many points above
the closure of its image. Then one can select from arbitrary sequences
of open families so as to cover every common point. -/
theorem single_of_gap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology Y] {p : X → Y}
    (hc : ∀ U : Set X, IsOpen U → (p ⁻¹' closure (p '' U) \ U).Countable) :
    Single X := by
  classical
  intro I hi U ho
  let T := {x | ∀ k, ∃ i, x ∈ U k i}
  by_cases hn : (p '' T).Nonempty
  · have : Nonempty (p '' T) := hn.to_subtype
    obtain ⟨d, hd⟩ := exists_dense_seq (p '' T)
    choose x hx he using fun n ↦ (d n).property
    choose f hf using fun n ↦ hx n (Nat.pair 0 n)
    let W := ⋃ n, U (Nat.pair 0 n) (f n)
    have hw : T ⊆ p ⁻¹' closure (p '' W) := by
      have hs : range d ⊆ Subtype.val ⁻¹' closure (p '' W) := by
        rintro _ ⟨n, rfl⟩
        exact subset_closure ⟨x n, mem_iUnion.mpr ⟨n, hf n⟩, he n⟩
      exact fun t ht ↦ closure_minimal hs (isClosed_closure.preimage continuous_subtypeVal)
        (hd ⟨p t, t, ht, rfl⟩)
    have hE : (T \ W).Countable :=
      (hc W (isOpen_iUnion fun _ ↦ ho _ _)).mono (sdiff_subset_sdiff_left hw)
    have : Countable (T \ W : Set X) := hE.to_subtype
    obtain ⟨e, hs⟩ := exists_surjective_nat (Option (T \ W : Set X))
    have choose_one (j k : ℕ) : ∃ i, ∀ t, e j = some t →
        t.val ∈ U (Nat.pair (j + 1) k) i := by
      cases h : e j with
      | none => exact ⟨Classical.arbitrary _, fun _ h ↦ by cases h⟩
      | some t =>
        obtain ⟨i, hi⟩ := t.property.1 (Nat.pair (j + 1) k)
        exact ⟨i, fun _ he ↦ by cases he; exact hi⟩
    choose g hg using choose_one
    let a : ∀ j k, I (Nat.pair j k) := fun j ↦ Nat.casesOn j f g
    refine ⟨collect a, fun t ht ↦ ?_⟩
    by_cases ht' : t ∈ W
    · obtain ⟨n, hn'⟩ := mem_iUnion.mp ht'
      exact ⟨Nat.pair 0 n, by rw [collect_pair]; exact hn'⟩
    obtain ⟨j, hj⟩ := hs (some ⟨t, ht, ht'⟩)
    exact ⟨Nat.pair (j + 1) 0, by rw [collect_pair]; exact hg j 0 _ hj⟩
  exact ⟨fun _ ↦ Classical.arbitrary _, fun x hx ↦ (hn ⟨_, x, hx, rfl⟩).elim⟩

/-- In the situation of `single_of_gap` every subspace of the domain is Rothberger. -/
theorem hereditary_of_gap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology Y] {p : X → Y}
    (hc : ∀ U : Set X, IsOpen U → (p ⁻¹' closure (p '' U) \ U).Countable) (A : Set X) :
    Wins .point .one .sequence A := Single.subspace (single_of_gap hc) A

variable {S : Set ℝ}

theorem single (h : IsLuzinSet S) : Single (Twin S) :=
  single_of_gap (p := real) fun _ hu ↦ closure_gap h hu

/-- No finite-power genericity is needed for the hereditary assertion. -/
theorem hereditary (h : IsLuzinSet S) (A : Set (Twin S)) :
    Wins .point .one .sequence A := Single.subspace (single h) A

end TopologyByExample.SplitLuzin
