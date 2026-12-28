/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsSeparation
public import TopologyByExample.Operators.OnePoint

/-!
# Maximal traces in a γℕ compactification

For the increasing towers of Nyikos, Soukup and Veličković, *Hereditary normality of
γℕ-spaces* (1995), a set of isolated points escaping every level but having no infinite
subset almost disjoint from all the levels witnesses failure of radiality at infinity.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Filter Topology TopologicalSpace GammaNSpace
open scoped _root_.OnePoint

variable {A : OmegaOne → Set ℕ}

/-- Every level misses infinitely many points of the trace, but the trace contains no
infinite pseudointersection of the complements. -/
@[expose] def MaximalOn (A : OmegaOne → Set ℕ) (c : Set ℕ) : Prop :=
  (∀ α, (c \ A α).Infinite) ∧
    ∀ T ⊆ c, T.Infinite → ∃ α, (T ∩ A α).Infinite

open TowerPaths

/-- The additional requirements on the tower. The last condition allows an
edge to be joined to its predecessor for every isolated label. -/
@[expose] def BlockTower : Prop :=
  ∃ A : OmegaOne → Set ℕ, OrdinalCombinatorics.IsIncreasingOmega1Tower A ∧
    Separates A ∧ (∃ c, MaximalOn A c) ∧
    ∀ n, (∀ α, n ∈ A (Order.succ α)) ∨ ∃ m < n, ∀ α, n ∈ A (Order.succ α) ↔ m ∈ A α

variable (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
include h

/-- The isolated points escaping every cut accumulate at infinity. -/
theorem accumulates {c : Set ℕ} (hc : ∀ α, (c \ A α).Infinite) :
    (∞ : Base A) ∈ closure (pt A '' c) := by
  rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
  intro K hK
  obtain ⟨α, F, hF⟩ := exists_compact_bound h hK.2
  obtain ⟨n, ⟨hn, hna⟩, hnf⟩ := ((hc α).sdiff F.finite_toSet).nonempty
  refine ⟨pt A n, mem_image_of_mem _ hn, Or.inl ⟨nat n, fun he ↦ ?_, rfl⟩⟩
  rcases hF he with he | ⟨m, hm, he⟩
  · exact hna (nat_mem_basic.mp he).1
  exact hnf (nat_inj.mp he ▸ hm)

/-- The labels are dense even after compactification. -/
theorem labels_dense : DenseRange (pt A) := by
  intro x
  induction x using OnePoint.rec with
  | infty =>
    rw [← image_univ]
    exact accumulates h fun α ↦ (h.2 α _ (Order.lt_succ α)).2.mono
      (sdiff_subset_sdiff (subset_univ _) Subset.rfl)
  | coe y =>
    refine closure_mono ?_ (image_closure_subset_closure_image OnePoint.continuous_coe
      (mem_image_of_mem _ (dense_range_nat h y)))
    rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
    exact ⟨n, rfl⟩

variable {Y : Type} [TopologicalSpace Y] {g : Base A → Y}
  (hg : Continuous g) (hcut : ∀ α, ∃ V ∈ 𝓝 (g ∞), ∀ x ∈ low A α, g x ∉ V)
include hg hcut

/-- Uncountable tightness survives any map separating infinity from each cut. -/
theorem not_tight_image : ¬ CountablyTightSpace Y := by
  have hi : (∞ : Base A) ∈ closure (range (stage A)) := by
    rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
    intro K hK
    obtain ⟨α, F, hF⟩ := exists_compact_bound h hK.2
    refine ⟨_, mem_range_self (Order.succ α), Or.inl ⟨idx _, fun hx ↦ ?_, rfl⟩⟩
    rcases hF hx with hx | ⟨_, _, he⟩
    · exact (Order.lt_succ α).not_ge (idx_mem_basic.mp hx).2
    exact Sum.inl_ne_inr he
  intro ht
  obtain ⟨C, hs, hc, hp⟩ := ht.out _ _ (image_closure_subset_closure_image hg
    (mem_image_of_mem _ hi))
  choose i he using fun x : C ↦ show ∃ α, g (stage A α) = x.val by
    obtain ⟨_, ⟨α, rfl⟩, rfl'⟩ := hs x.property
    exact ⟨α, rfl'⟩
  have : Countable C := hc.to_subtype
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  obtain ⟨V, hv, hn⟩ := hcut β
  obtain ⟨x, hxV, hx⟩ := mem_closure_iff_nhds.mp hp _ hv
  exact hn _ (stage_low.mpr (hb (mem_range_self ⟨x, hx⟩))) (by rw [he]; exact hxV)

/-- A maximal trace still obstructs radiality after any such map. -/
theorem not_radial_image {c : Set ℕ} (hc : MaximalOn A c) : ¬ RadialSpace Y := by
  let d := {n ∈ c | ∃ α, n ∈ A α}
  have hf : (c \ d).Finite := by
    by_contra hi
    obtain ⟨α, hα⟩ := hc.2 _ sdiff_subset hi
    apply hα
    exact finite_empty.subset fun n hn ↦ (hn.1.2 ⟨hn.1.1, α, hn.2⟩).elim
  have ht : (∞ : Base A) ∈ closure (pt A '' d) := by
    refine accumulates h fun α ↦ ((hc.1 α).sdiff hf).mono ?_
    intro n hn
    exact ⟨by_contra fun hd ↦ hn.2 ⟨hn.1.1, hd⟩, hn.1.2⟩
  intro hr
  obtain ⟨S, hS, ho, _, hs, hlim⟩ := hr.out _ _
    (image_closure_subset_closure_image hg (mem_image_of_mem _ ht))
  have : Countable S := ((((to_countable d).image _).image _).mono hs).to_subtype
  obtain ⟨u, hu⟩ := exists_seq_tendsto (atTop : Filter S)
  choose v hv he using fun i ↦ show ∃ n ∈ d, g (pt A n) = (u i).val by
    obtain ⟨_, ⟨n, hn, rfl⟩, hy⟩ := hs (u i).property
    exact ⟨n, hn, hy⟩
  have escapes (α : OmegaOne) : ∀ᶠ i in atTop, v i ∉ A α := by
    obtain ⟨V, hv, hn⟩ := hcut α
    filter_upwards [(hlim.comp hu).eventually hv] with i hi
    exact fun h ↦ hn _ (pt_low.mpr h) ((he i).symm ▸ hi)
  have hi : (range v).Infinite := by
    intro hfin
    have hev : ∀ᶠ i in atTop, ∀ n ∈ range v, v i ≠ n := by
      refine (eventually_all_finite hfin).mpr ?_
      rintro _ ⟨j, rfl⟩
      obtain ⟨α, hα⟩ := (hv j).2
      exact (escapes α).mono fun _ ha e ↦ ha (e.symm ▸ hα)
    obtain ⟨i, hi⟩ := hev.exists
    exact hi _ (mem_range_self _) rfl
  obtain ⟨α, hα⟩ := hc.2 _ (range_subset_iff.mpr fun i ↦ (hv i).1) hi
  obtain ⟨k, hk⟩ := eventually_atTop.1 (escapes α)
  apply hα
  refine ((finite_lt_nat k).image v).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, lt_of_not_ge fun hki ↦ hk i hki hi, rfl⟩

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
