/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Order
public import TopologyByExample.Theorems.AlphaTiming.Sections
import Mathlib.Tactic.Choose

/-!
# Ideals stable under thinning to transversals

After thinning each infinite row, one fixed map controls the ideal
membership of every transversal. This uniformity allows a request about
the original rows to be enforced even after arbitrary finite deletions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- Each array of infinite sets can be thinned and given a labelling g
such that on subfamilies with small set of labels every transversal
has small image. -/
def StableSelectors (I : Set (Set ℕ)) : Prop :=
  ∀ s : ℕ → Set ℕ, (∀ n, (s n).Infinite) →
    ∃ (g : ℕ → ℕ) (t : ℕ → Set ℕ), (∀ n, t n ⊆ s n) ∧ (∀ n, (t n).Infinite) ∧
      ∀ (a : ℕ → ℕ) (H : Set ℕ), (∀ n ∈ H, a n ∈ t n) → g '' H ∈ I → a '' H ∈ I

variable {I : Set (Set ℕ)}

/-- The finite sets are stable under any choice. -/
theorem stable_fin : StableSelectors fin := by
  intro s hs
  refine ⟨id, s, fun _ ↦ Subset.rfl, hs, fun a H _ he ↦ ?_⟩
  rw [image_id] at he
  exact Set.Finite.image a he

/-- A single small set meeting every infinite row infinitely often
suffices, with no dependence on the labelling. -/
theorem stable_of_diagonal (hi : Law I)
    (h : ∀ s : ℕ → Set ℕ, (∀ n, (s n).Infinite) → ∃ A ∈ I, ∀ n, (s n ∩ A).Infinite) :
    StableSelectors I := by
  intro s hs
  obtain ⟨A, ha, ht⟩ := h s hs
  exact ⟨id, fun n ↦ s n ∩ A, fun _ ↦ inter_subset_left, ht, fun _ _ he _ ↦
    hi.lower (image_subset_iff.mpr fun i hm ↦ (he i hm).2) ha⟩

/-- Stability also works for rows carrying labels, with repetitions.
Use a single label in each row where it occurs infinitely often. -/
theorem StableSelectors.labels {X : Type*} (h : StableSelectors I) (hi : Law I)
    (p : X → ℕ) (s : ℕ → Set X) (hs : ∀ n, (s n).Infinite) :
    ∃ (g : ℕ → ℕ) (t : ℕ → Set X), (∀ n, t n ⊆ s n) ∧ (∀ n, (t n).Infinite) ∧
      ∀ (a : ℕ → X) (H : Set ℕ), (∀ n ∈ H, a n ∈ t n) → g '' H ∈ I → (p ∘ a) '' H ∈ I := by
  classical
  let R (n) := (Timing.labels p (s n)).Nonempty
  choose! k hk using fun n (hr : R n) ↦ hr
  let b n := if R n then univ else p '' s n
  have hb (n) : (b n).Infinite := by
    by_cases hn : R n
    · rw [show b n = univ from ite_eq_left hn]
      exact infinite_univ
    rw [show b n = p '' s n from ite_eq_right hn]
    intro hf
    have hfin (i) : {z ∈ s n | p z = i}.Finite :=
      not_infinite.mp fun he ↦ hn ⟨i, he⟩
    exact hs n ((hf.biUnion fun i _ ↦ hfin i).subset
      fun z hz ↦ mem_iUnion₂.mpr ⟨p z, mem_image_of_mem p hz, hz, rfl⟩)
  obtain ⟨r, u, hu, hf, he⟩ := h b hb
  let g n := if R n then k n else r n
  let t n := {z ∈ s n | if R n then p z = k n else p z ∈ u n}
  refine ⟨g, t, fun _ _ hz ↦ hz.1, fun n ↦ ?_, fun a H ha hh ↦ ?_⟩
  · by_cases hn : R n
    · simpa only [t, ite_eq_left hn] using (show {z ∈ s n | p z = k n}.Infinite from hk n hn)
    refine fun hfin ↦ hf n ((hfin.image p).subset ?_)
    intro j hj
    have hm := hu n hj
    rw [show b n = p '' s n from ite_eq_right hn] at hm
    obtain ⟨z, hz, rfl⟩ := hm
    exact ⟨z, ⟨hz, by rwa [ite_eq_right hn]⟩, rfl⟩
  let E := {i ∈ H | ¬ R i}
  have he' : (p ∘ a) '' E ∈ I := by
    refine he _ _ (fun i hm ↦ ?_) (hi.lower ?_ hh)
    · simpa only [ite_eq_right hm.2, comp_apply] using (ha i hm.1).2
    rintro _ ⟨i, hm, rfl⟩
    exact ⟨i, hm.1, ite_eq_right hm.2⟩
  refine hi.lower ?_ (hi.union hh he')
  rintro _ ⟨i, hm, rfl⟩
  by_cases hn : R i
  · left
    refine ⟨i, hm, ?_⟩
    simpa only [g, ite_eq_left hn, comp_apply] using (show p (a i) = k i from
      by simpa only [ite_eq_left hn] using (ha i hm).2).symm
  exact .inr ⟨i, ⟨hm, hn⟩, rfl⟩

end TopologyByExample.Alpha.Timing
