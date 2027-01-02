/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Static
public import TopologyByExample.Theorems.AlphaTiming.Fubini
public import TopologyByExample.Theorems.AlphaChoice.Grid
import all TopologyByExample.Theorems.AlphaChoice.Grid
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The last time coordinate counts intersections

A Fubini factor of Fin converts nonempty intersections to infinite
intersections. We first work with arbitrary timing rules for the
infinite intersections and then specialize to the positive sets
of an ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

open Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {I : Set (Set ℕ)} {s : ℕ → Set X}

/-- On every array, one convergent set meets each row of a subfamily
infinitely, and the indices of the subfamily satisfy P. -/
def InfiniteHits (x : X) (P : Set ℕ → Prop) : Prop :=
  ∀ s : ℕ → Set X, Rows x s → ∃ H ∈ rowIdeal .infinite x s, P H

private theorem repeat_rows (hs : Rows x s) :
    ∃ t, Rows x t ∧ ∀ H ∈ rowIdeal .hit x t, labels index H ∈ rowIdeal .infinite x s := by
  obtain ⟨t, ht, hd, he⟩ := (hs.reindex index).split
  refine ⟨t, ht, ?_⟩
  rintro H ⟨A, ha, hm⟩
  refine ⟨A, ha, fun i hi ↦ ?_⟩
  let J := {n ∈ H | index n = i}
  have ex (n : J) : (t n ∩ A).Nonempty := hm _ n.property.1
  choose u hu using ex
  have hu' : Injective u := by
    intro n m h
    exact Subtype.ext (by_contra fun hn ↦ disjoint_left.mp (hd hn) (hu n).1
      (h.symm ▸ (hu m).1))
  have : Infinite J := Set.infinite_coe_iff.mpr hi
  apply (infinite_range_of_injective hu').mono
  rintro _ ⟨n, rfl⟩
  exact ⟨n.property.2 ▸ (show u n ∈ s (index n) from he n (hu n).1), (hu n).2⟩

private theorem select_rows (h : Selects .four x) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) :
    ∃ t, Rows x t ∧ ∀ H ∈ rowIdeal .infinite x t,
      ∃ B ∈ rowIdeal .hit x s, H ⊆ labels index B := by
  choose b hb u hu hc hm using fun i ↦ infinite_choice h (hs.reindex (Nat.pair i))
    (fun _ _ h ↦ hd ((Choice.pair_injective i).ne h))
  let t i := range (u i)
  refine ⟨t, fun i ↦ ⟨countable_range _, infinite_range_of_injective (hu i), hc i⟩, ?_⟩
  rintro H ⟨A, ha, hi⟩
  refine ⟨{i | (s i ∩ A).Nonempty}, ⟨A, ha, fun _ h ↦ h⟩, fun i h ↦ mem_labels_index.mpr ?_⟩
  have hj : {j | u i j ∈ A}.Infinite := by
    intro hf
    apply hi i h
    apply (hf.image (u i)).subset
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, hj, rfl⟩
  apply (hj.image (hb i).injOn).mono
  rintro _ ⟨j, hj, rfl⟩
  exact ⟨u i j, hm i j, hj⟩

private theorem restrict_labels {H B : Set ℕ} (h : H ⊆ labels index B) :
    labels index (B ∩ index ⁻¹' H) = H := by
  ext i
  constructor
  · intro hi
    obtain ⟨x, hx, he⟩ :=
      (show {x ∈ B ∩ index ⁻¹' H | index x = i}.Infinite from hi).nonempty
    exact he ▸ (show index x ∈ H from hx.2)
  intro hi
  apply (show {x ∈ B | index x = i}.Infinite from h hi).mono
  exact fun x hx ↦ ⟨⟨hx.1, show index x ∈ H from hx.2.symm ▸ hi⟩, hx.2⟩

/-- For any rule allowing full play but excluding the empty set, apply
the rule to the set of infinite sections. The resulting property is
α₄ together with the infinite-intersection version of the original rule.
No monotonicity of the rule is needed. -/
theorem static_sections {P : Set ℕ → Prop} (h₀ : ¬ P ∅) (h₁ : P univ) :
    Static x (fun H ↦ P (labels index H)) ↔ Selects .four x ∧ InfiniteHits x P := by
  have hp : P (labels index univ) := by
    have he : labels index univ = univ :=
      eq_univ_of_forall fun _ ↦ mem_labels_index.mpr (infinite_univ.mono fun _ _ ↦ mem_univ _)
    exact he.symm ▸ h₁
  constructor
  · intro h
    refine ⟨static_infinite.mp ?_, fun s hs ↦ ?_⟩
    · intro a
      obtain ⟨H, hh, ht⟩ := h a
      refine ⟨H, fun hf ↦ h₀ ?_, ht⟩
      have he : labels index H = ∅ :=
        eq_empty_of_forall_notMem fun _ hi ↦ hi (hf.subset fun _ e ↦ e.1)
      exact he ▸ hh
    obtain ⟨t, ht, hw⟩ := repeat_rows hs
    obtain ⟨H, hh, hn⟩ := hits h ht
    exact ⟨_, hw H hh, hn⟩
  rintro ⟨h4, h⟩
  refine (Choice.static_iff (P := fun H ↦ P (labels index H)) hp).mpr fun s hs hd ↦ ?_
  obtain ⟨t, ht, hw⟩ := select_rows h4 hs hd
  obtain ⟨H, hm, hn⟩ := h t ht
  obtain ⟨B, hb, he⟩ := hw H hm
  exact ⟨_, rowIdeal.lower inter_subset_left hb, (restrict_labels he).symm ▸ hn⟩

/-- Adding one final Fubini coordinate makes its infinitude count
the number of distinct points in each successful row. -/
theorem static_fubini (hi : Law I) :
    Static x (· ∉ fubini I) ↔ InfiniteHits x (· ∉ I) := by
  rw [show Static x (· ∉ fubini I) ↔ _ from
    static_sections (x := x) (P := (· ∉ I)) (fun h ↦ h (hi.finite finite_empty)) hi.proper]
  refine ⟨And.right, fun h ↦ ?_⟩
  have h4 : Selects .four x := by
    apply static_infinite.mp
    refine (Choice.static_iff infinite_univ).mpr fun s hs _ ↦ ?_
    obtain ⟨H, hm, hn⟩ := h s hs
    exact ⟨H, rowIdeal.infinite_subset hm, fun hf ↦ hn (hi.finite hf)⟩
  exact ⟨h4, h⟩

/-- Infinite hits too are governed by the Katětov order. -/
theorem infiniteHits_iff (hi : Law I) :
    InfiniteHits x (· ∉ I) ↔ ∀ s, Rows x s → ¬ Below (rowIdeal .infinite x s) I :=
  row_iff hi .infinite

end TopologyByExample.Alpha.Timing
