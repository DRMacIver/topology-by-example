/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RothbergerCompression
import all TopologyByExample.Theorems.RothbergerCompression
import all TopologyByExample.Theorems.CoverGames

/-!
# Adaptive selections of covers of finite or compact sets

Give the target sets the upper Vietoris topology. The selection principle
for the given type of cover makes this a Rothberger space, so the adaptive
selection theorem applies. Thus the same compression argument converts a
finite-selection strategy to one making a single selection for each cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

private structure TargetPoint (k : Kind) (X : Type*) [TopologicalSpace X] where
  carrier : Set X
  target : k.target carrier

variable {X : Type*} [TopologicalSpace X] {k : Kind}

private def box (k : Kind) (U : Set X) : Set (TargetPoint k X) :=
  {K | K.carrier ⊆ U}

private instance : TopologicalSpace (TargetPoint k X) where
  IsOpen V := ∀ K ∈ V, ∃ U : Set X, IsOpen U ∧ K.carrier ⊆ U ∧ box k U ⊆ V
  isOpen_univ _ _ := ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro V W hv hw K ⟨hk, hl⟩
    obtain ⟨U, hu, hku, hb⟩ := hv K hk
    obtain ⟨U', hu', hku', hb'⟩ := hw K hl
    refine ⟨U ∩ U', hu.inter hu', subset_inter hku hku', fun L hl ↦ ?_⟩
    exact ⟨hb (Subset.trans hl inter_subset_left), hb' (Subset.trans hl inter_subset_right)⟩
  isOpen_sUnion := by
    rintro S h K ⟨V, hv, hk⟩
    obtain ⟨U, hu, hku, hb⟩ := h V hv K hk
    exact ⟨U, hu, hku, hb.trans (subset_sUnion_of_mem hv)⟩

private theorem select_targets (hw : Wins k .one .sequence X)
    (hne : Nonempty (TargetPoint k X)) (V : ℕ → Set (Set (TargetPoint k X)))
    (hl : ∀ n, Legal .point (V n)) :
    ∃ f : ℕ → Set (TargetPoint k X), (∀ n, f n ∈ V n) ∧ ∀ K, ∃ n, K ∈ f n := by
  classical
  by_cases hall : ∃ n, univ ∈ V n
  · obtain ⟨m, hm⟩ := hall
    choose g hg using fun n ↦ (hl n).1
    refine ⟨fun n ↦ if n = m then univ else g n, fun n ↦ ?_, fun K ↦ ⟨m, by simp⟩⟩
    by_cases h : n = m
    · simpa [h] using hm
    · simpa [h] using hg n
  let A (n : ℕ) := {U : Set X | IsOpen U ∧ ∃ v ∈ V n, box k U ⊆ v}
  have hc (n : ℕ) : Covers k (A n) := by
    intro K hk
    let y : TargetPoint k X := ⟨K, hk⟩
    obtain ⟨v, hv, hy⟩ := (hl n).2.2.2 {y} ⟨y, rfl⟩
    obtain ⟨U, hu, hs, hb⟩ := (hl n).2.1 v hv y (hy (mem_singleton _))
    exact ⟨U, ⟨hu, v, hv, hb⟩, hs⟩
  have ha (n : ℕ) : Legal k (A n) := by
    obtain ⟨U, hu, -⟩ := hc n hne.some.carrier hne.some.target
    refine ⟨⟨U, hu⟩, fun _ h ↦ h.1, fun _ h ↦ ?_, hc n⟩
    obtain ⟨v, hv, hb⟩ := h.2
    have he : v = univ := eq_univ_of_forall fun _ ↦ hb (subset_univ _)
    exact hall ⟨n, he ▸ hv⟩
  obtain ⟨R, -, hR⟩ := hw.out
  obtain ⟨hr, hcov⟩ := hR A ha
  choose u hu using fun n ↦ (hr n).2
  choose v hv hb using fun n ↦ ((hr n).1 (show u n ∈ R A n by rw [hu]; exact rfl)).2
  refine ⟨v, hv, fun K ↦ ?_⟩
  obtain ⟨U, hm, hs⟩ := hcov _ K.target
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  rw [hu, mem_singleton_iff] at hn
  exact ⟨n, hb n (hn ▸ hs : K.carrier ⊆ u n)⟩

private theorem rothberger_targets (hw : Wins k .one .sequence X)
    (hne : Nonempty (TargetPoint k X)) : Wins .point .one .sequence (TargetPoint k X) := by
  classical
  choose! f hf hc using select_targets hw hne
  refine ⟨fun V n ↦ {f V n}, ?_, fun V hv ↦ ⟨fun n ↦
    ⟨singleton_subset_iff.mpr (hf V hv n), _, rfl⟩, ?_⟩⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  rintro _ ⟨K, rfl⟩
  obtain ⟨n, hn⟩ := hc V hv K
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_singleton _⟩, singleton_subset_iff.mpr hn⟩

/-- Given the single selection principle, a rule offering a countable cover
at each state and advancing on each choice admits a play covering all targets. -/
theorem target_adaptive (hw : Wins k .one .sequence X) {S : Type*}
    (A : S → ℕ → Set X) (hl : ∀ s, Legal k (range (A s))) (s₀ : S) (T : S → ℕ → S) :
    ∃ (s : ℕ → S) (j : ℕ → ℕ), s 0 = s₀ ∧ (∀ n, s (n + 1) = T (s n) (j n)) ∧
      Covers k (range fun n ↦ A (s n) (j n)) := by
  by_cases hne : Nonempty (TargetPoint k X)
  · have ho (s : S) (j : ℕ) : IsOpen (box k (A s j)) :=
      fun _ h ↦ ⟨_, (hl s).2.1 _ (mem_range_self j), h, subset_rfl⟩
    have hc (s : S) (K : TargetPoint k X) : ∃ j, K ∈ box k (A s j) := by
      obtain ⟨_, ⟨j, rfl⟩, h⟩ := (hl s).2.2.2 _ K.target
      exact ⟨j, h⟩
    obtain ⟨s, j, hs, ht, hv⟩ := adaptive_selection (rothberger_targets hw hne) hne
      (fun s j ↦ box k (A s j)) ho hc (by simp) s₀ T
    refine ⟨s, j, hs, ht, fun K hk ↦ ?_⟩
    obtain ⟨n, hn⟩ := hv ⟨K, hk⟩
    exact ⟨_, mem_range_self n, hn⟩
  exact ⟨Nat.rec s₀ fun _ s ↦ T s 0, fun _ ↦ 0, rfl, fun _ ↦ rfl,
    fun K hk ↦ (hne ⟨⟨K, hk⟩⟩).elim⟩

/-- For covers of any of the three kinds, single selection from sequences
and a finite-selection strategy together imply a single-selection strategy. -/
theorem strategic_one_of_target_selection {k : Kind} (hr : Wins k .one .sequence X)
    (hm : Wins k .fin .history X) : Wins k .one .history X :=
  strategic_one_of_adaptive hm (fun A hl ↦ target_adaptive hr A hl)

/-- A strategically k-Menger space with the k-Rothberger property is
strategically k-Rothberger. -/
theorem strategicKRothberger_of_kRothberger (hr : Wins .compact .one .sequence X)
    (hm : Wins .compact .fin .history X) : Wins .compact .one .history X :=
  strategic_one_of_target_selection hr hm

/-- Every Rothberger space with a winning Menger strategy has a winning
Rothberger strategy. -/
theorem strategic_rothberger_of_strategic_menger (hm : Wins .point .fin .history X)
    (hr : Wins .point .one .sequence X) : Wins .point .one .history X :=
  strategic_one_of_target_selection hr hm

end TopologyByExample.CoverGames
