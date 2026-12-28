/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LaverChains
public import TopologyByExample.OpenProblems.Resolved.TauTrace
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.AnalyticFilter

/-!
# Splitting the open tau-covers of separable metrizable spaces

Under two principles that hold in the Laver model, the members of a chain of sets of natural numbers
(with respect to inclusion modulo finite sets) are all split by one set. So every open tau-cover of
a hereditarily Lindelöf space is the disjoint union of two tau-covers, and in particular this
property is preserved by finite powers of sets of reals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.SplitTau

open SelectionPrinciples Alpha LaverChains TauSelections

/-- A partition of the indices of an enumeration of a subfamily gives a partition of the family. -/
theorem exists_partition {X : Type} {𝒰 : Set (Set X)} {U : ℕ → Set X} (hU : Function.Injective U)
    (h : range U ⊆ 𝒰) (B : Set ℕ) :
    ∃ 𝒰₁ 𝒰₂ : Set (Set X), Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧ U '' B ⊆ 𝒰₁ ∧ U '' Bᶜ ⊆ 𝒰₂ := by
  refine ⟨U '' B, 𝒰 \ U '' B, disjoint_sdiff_right,
    union_sdiff_cancel ((image_subset_range U B).trans h), subset_rfl, fun u hu ↦
      ⟨h (image_subset_range U _ hu), ?_⟩⟩
  exact fun hu' ↦ ((disjoint_image_iff hU).mpr disjoint_compl_right).le_bot ⟨hu', hu⟩

/-- Every infinite countable family has an enumeration without repetitions. -/
theorem exists_enumeration {X : Type} {V : Set (Set X)} (hc : V.Countable) (hi : V.Infinite) :
    ∃ U : ℕ → Set X, Function.Injective U ∧ range U = V := by
  have : Countable V := hc.to_subtype
  have : Infinite V := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  refine ⟨fun n ↦ e n, Subtype.val_injective.comp e.injective, ?_⟩
  rw [show (fun n ↦ (e n : Set X)) = Subtype.val ∘ e from rfl, range_comp, e.surjective.range_eq,
    image_univ, Subtype.range_coe]

/-- An injective enumeration of a tau-cover lists a tau-family. -/
theorem isTauFamily_of_injective {X : Type} [TopologicalSpace X] {U : ℕ → Set X}
    (hU : Function.Injective U) (h : range U ∈ tauCovers X) : IsTauFamily U :=
  isTauFamily_of_range (fun _ ↦ (finite_singleton _).preimage hU.injOn) h

/-- If some set of indices splits the trace of every point, then the tau-cover splits. -/
theorem split_of_trace {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (h : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → IsTauFamily U →
      ∃ B : Set ℕ, ∀ x, {n | n ∈ B ∧ x ∈ U n}.Infinite ∧ {n | n ∉ B ∧ x ∈ U n}.Infinite) :
    Opit2Ch01To17.SplitCovers (tauCovers X) (tauCovers X) := by
  intro 𝒰 h𝒰
  have hX : Nonempty X := h𝒰.1.toIsCover.nonempty_type
  obtain ⟨V, hV, hVt, hVc⟩ := tauCovers_countable h𝒰
  obtain ⟨U, hU, rfl⟩ := exists_enumeration hVc ((hVt.2.1 hX.some).mono (sep_subset _ _))
  obtain ⟨B, hB⟩ := h U (fun n ↦ hVt.1.isOpen _ (mem_range_self n))
    (isTauFamily_of_injective hU hVt)
  have key {A : Set ℕ} (hA : ∀ x, {n | n ∈ A ∧ x ∈ U n}.Infinite) : U '' A ∈ tauCovers X := by
    have hi (x : X) : {u ∈ U '' A | x ∈ u}.Infinite := by
      refine ((hA x).image hU.injOn).mono ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨mem_image_of_mem U hn.1, hn.2⟩
    refine tauCovers_of_subset hVt (image_subset_range U A) ⟨⟨⟨(hi hX.some).nonempty.imp
      fun _ hu ↦ hu.1, fun x ↦ (hi x).nonempty, fun hu ↦
        hVt.1.not_univ (image_subset_range U A hu)⟩, ?_⟩, hi⟩
    rintro _ ⟨n, -, rfl⟩
    exact hVt.1.isOpen _ (mem_range_self n)
  obtain ⟨𝒰₁, 𝒰₂, hd, hu, h1, h2⟩ := exists_partition hU hV B
  exact ⟨𝒰₁, 𝒰₂, hd, hu, ⟨_, h1, key fun x ↦ (hB x).1⟩, _, h2, key fun x ↦ (hB x).2⟩

/-- Under the Laver principles one set of natural numbers splits all members of a chain. -/
theorem IsChainFamily.exists_split {X : Type} {a : X → Set ℕ} (h : IsChainFamily a)
    (hp : LaverPrinciples) :
    ∃ B : Set ℕ, ∀ x, {n | n ∈ B ∧ n ∈ a x}.Infinite ∧ {n | n ∉ B ∧ n ∈ a x}.Infinite := by
  obtain ⟨g, hg⟩ := h.exists_meeting hp
  let s : ℕ → ℕ := Nat.rec 0 fun _ m ↦ max (g m) (m + 1)
  have hs' (k : ℕ) : s (k + 1) = max (g (s k)) (s k + 1) := rfl
  have hs : StrictMono s := strictMono_nat_of_lt_succ fun k ↦ by
    rw [hs']
    exact lt_max_of_lt_right (Nat.lt_succ_self _)
  refine ⟨{i | ∃ k, s (2 * k) ≤ i ∧ i < s (2 * k + 1)}, fun x ↦
    AnalyticSplitting.split_of_intervals hs ?_⟩
  filter_upwards [hs.tendsto_atTop.eventually (hg x)] with k ⟨n, hn, h1, h2⟩
  exact ⟨n, h1, (hs' k).symm ▸ lt_max_of_lt_left h2, hn⟩

/-- Consistently, the property that open tau-covers split is preserved by finite powers of sets of
reals; indeed all sets of reals have it. -/
theorem op3743 (hp : LaverPrinciples) : Opit2Ch01To17.TsabanSplitTauTauFinitePowers := by
  intro X k _
  refine split_of_trace fun U _ hU ↦ ?_
  exact IsChainFamily.exists_split (a := fun x ↦ {n | x ∈ U n}) ⟨hU.1, hU.2⟩ hp

end TopologyByExample.OpenProblems.Resolved.SplitTau
