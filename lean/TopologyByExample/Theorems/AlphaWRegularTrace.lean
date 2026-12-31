/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Countably witnessed neighbourhood properties in W-spaces

Suppose each neighbourhood of a point contains some countable set with
a given property. We collect witnesses at all positions in a countably
branching part of a winning strategy. On their union we have a
countable base, and each member still contains a witness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WSpace

variable {X : Type*}

/-- Close a countable set of replies under the countably many
possibilities offered at each finite history. -/
private theorem replies (E : (n : ℕ) → (Fin n → X) → Set X)
    (he : ∀ n t, (E n t).Countable) :
    ∃ D : Set X, D.Countable ∧ ∀ n (t : Fin n → D), E n (Subtype.val ∘ t) ⊆ D := by
  let step (A : Set X) := A ∪ ⋃ n, ⋃ t : Fin n → A, E n (Subtype.val ∘ t)
  let L : ℕ → Set X := Nat.rec ∅ (fun _ ↦ step)
  have hc (m : ℕ) : (L m).Countable := by
    induction m with
    | zero => exact countable_empty
    | succ m ih =>
      have := ih.to_subtype
      exact ih.union (countable_iUnion fun n ↦ countable_iUnion fun _ ↦ he n _)
  have hm : Monotone L := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ m, L m, countable_iUnion hc, fun n t ↦ ?_⟩
  choose k hk using fun i ↦ mem_iUnion.mp (t i).property
  obtain ⟨m, hb⟩ := (finite_range k).bddAbove
  let u (i : Fin n) : L m := ⟨(t i).val, hm (hb (mem_range_self i)) (hk i)⟩
  exact fun y hy ↦ mem_iUnion.mpr ⟨m + 1, Or.inr (mem_iUnion₂.mpr ⟨n, u, hy⟩)⟩

variable [TopologicalSpace X] [hW : WSpace X]

/-- A single countable set supports witnesses inside every neighbourhood. -/
theorem countable_witnesses {P : Set X → Prop} (x : X)
    (h : ∀ U ∈ 𝓝 x, ∃ A ⊆ U, A.Countable ∧ P A) :
    ∃ D : Set X, D.Countable ∧ ∀ V ∈ 𝓝[D] x, ∃ A ⊆ V, P A := by
  obtain ⟨U, hu, hw⟩ := hW.out x
  choose E he hc hp using fun n t ↦ h _ (hu n t)
  obtain ⟨D, hd, hD⟩ := replies E hc
  refine ⟨D, hd, fun V hv ↦ ?_⟩
  by_contra! hn
  have step (n : ℕ) (t : Fin n → D) :
      {y : D | y.val ∈ U n (Subtype.val ∘ t) ∧ y.val ∉ V}.Nonempty := by
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ E n (Subtype.val ∘ t) ⊆ V from
      fun hh ↦ hn _ hh (hp n _))
    exact ⟨⟨y, hD n t hy⟩, he _ _ hy, hy'⟩
  obtain ⟨s, hs⟩ := play _ step
  have ht := hw (Subtype.val ∘ s) fun n ↦ (hs n).1
  obtain ⟨W, hw', hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
  obtain ⟨n, hn⟩ := (ht.eventually (eventually_mem_set.mpr hw')).exists
  exact (hs n).2 (hsub ⟨hn, (s n).property⟩)

/-- A monotone property witnessed on a countable set in each
neighbourhood holds on decreasing countable sets converging to the point. -/
theorem decreasing_witnesses {P : Set X → Prop} (x : X) (hm : Monotone P)
    (h : ∀ U ∈ 𝓝 x, ∃ A ⊆ U, A.Countable ∧ P A) :
    ∃ B : ℕ → Set X, Antitone B ∧ (∀ n, (B n).Countable ∧ P (B n)) ∧
      ∀ U ∈ 𝓝 x, ∃ n, B n ⊆ U := by
  obtain ⟨D, hd, hD⟩ := countable_witnesses x h
  have := countably_generated x D hd
  obtain ⟨V, hv⟩ := (𝓝[D] x).exists_antitone_basis
  refine ⟨fun n ↦ V n ∩ D, fun _ _ h ↦ inter_subset_inter_left _ (hv.antitone h),
    fun n ↦ ⟨hd.mono inter_subset_right, ?_⟩, fun U hu ↦ ?_⟩
  · obtain ⟨A, ha, hp⟩ := hD _ (inter_mem (hv.mem n) self_mem_nhdsWithin)
    exact hm ha hp
  obtain ⟨n, hn⟩ := hv.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hu)
  exact ⟨n, inter_subset_left.trans hn⟩

/-- Failure to separate a point from a closed set yields a decreasing
sequence of sets converging to the point with closures meeting the set. -/
theorem shrinking_obstruction {x : X} {F : Set X}
    (h : ¬ SeparatedNhds {x} F) :
    ∃ B : ℕ → Set X, Antitone B ∧ (∀ n, (closure (B n) ∩ F).Nonempty) ∧
      ∀ U ∈ 𝓝 x, ∃ n, B n ⊆ U := by
  let P (A : Set X) := (closure A ∩ F).Nonempty
  have hm : Monotone P := fun _ _ h ↦ fun he ↦
    he.mono (inter_subset_inter_left _ (closure_mono h))
  have hh (U : Set X) (hu : U ∈ 𝓝 x) : ∃ A ⊆ U, A.Countable ∧ P A := by
    obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
    have hn : ¬ F ⊆ (closure V)ᶜ := fun hs ↦ h
      ⟨V, _, hv, isClosed_closure.isOpen_compl, singleton_subset_iff.mpr hx, hs,
        disjoint_compl_right.mono_left subset_closure⟩
    obtain ⟨y, hy, hy'⟩ := not_subset.mp hn
    have := frechet (X := X)
    obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp (show y ∈ closure V from not_not.mp hy')
    exact ⟨range s, (range_subset_iff.mpr hs).trans hvu, countable_range _,
      y, mem_closure_of_tendsto ht (Eventually.of_forall fun i ↦ mem_range_self i), hy⟩
  obtain ⟨B, hb, he, hh⟩ := decreasing_witnesses x hm hh
  exact ⟨B, hb, fun n ↦ (he n).2, hh⟩

end TopologyByExample.WSpace
