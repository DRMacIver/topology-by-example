/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.GroupingRecord
public import TopologyByExample.Forcing.Miller.GroupingIntervals

/-!
# Pruning Miller trees along intervals of records

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerGrouping

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
    {T t u a f k : ZFSet.{u}}

/-- Prefixes of splitting nodes satisfying the record constraint. -/
def prune (T a k : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u ∧ Good a k u) T

theorem prune_mem (hT : IsMillerTree M T) (ha : a ∈ M) (hk : k ∈ ZFSet.omega) :
    prune T a k ∈ M := by
  have hd : Definable1 M (fun t ↦ ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u ∧ Good a k u) :=
    DefinablePred.bex_const trans hT.1
      ((PureDelta0.subset 1 0).toDefinablePred.and
        (((DefinablePred.millerSplit 0 1).spec hT.1).and
          (((good_def 0 1 2).spec ha).spec (trans omega_mem hk))))
  exact sep_mem_of_definable hd hT.1

omit [TransitiveModel M] in
theorem good_prune (hT : IsMillerTree M T) (ht : t ∈ prune T a k) : Good a k t := by
  obtain ⟨ht, u, hu, htu, _, hg⟩ := ZFSet.mem_sep.mp ht
  exact hg.prefix (hT.2.1 ht) (hT.2.1 hu) htu

private theorem still_splits (hT : IsMillerTree M T) (hf : f ∈ omegaFunsIn M)
    (hb : ∀ n ∈ ZFSet.omega, Bound T n (apply f n)) (hi : Intervals f a)
    (ht : t ∈ T) (hsp : MillerSplit T t) (hg : Good a k t) :
    MillerSplit (prune T a k) t := by
  intro r hr
  obtain ⟨m, hm, ht'⟩ := exists_millerBounded (hT.2.1 ht)
  obtain ⟨n, hn, hmn, hint⟩ := hi _ (union_mem_of_isOrdinal isOrdinal_omega hm hr)
  have hs : m ⊆ n := fun _ h ↦ hmn (ZFSet.mem_union.mpr (.inl h))
  have hrn : r ⊆ n := fun _ h ↦ hmn (ZFSet.mem_union.mpr (.inr h))
  have hp : MillerProtected n T t :=
    ⟨t, ht, ht'.mono hs, fun _ h ↦ h, ht, hsp, fun _ _ h ↦ .inr h⟩
  obtain ⟨l, hl, hnl, _, hv, rfl, u, hu, hs, hsu, hbu⟩ := hb n hn t ht hp
  have hu' := hg.extend (hT.2.1 ht) (hT.2.1 hu) hl hnl hs hbu
    (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn) hint
  have hrl : r ∈ l := by
    rcases (isOrdinal_omega.mem hr).mem_trichotomous (isOrdinal_omega.mem hn) with h | rfl | h
    · exact (isOrdinal_omega.mem hl).isTransitive _ hnl h
    · exact hnl
    · exact (ZFSet.mem_irrefl n (hrn h)).elim
  exact ⟨l, hl, hrl, ZFSet.mem_sep.mpr ⟨hv, u, hu, hs, hsu, hu'⟩⟩

/-- The prefix closure of the good splitting nodes is a Miller tree
as soon as it contains one such node. -/
theorem pruned_tree (hT : IsMillerTree M T) (ha : a ∈ M) (hk : k ∈ ZFSet.omega)
    (hf : f ∈ omegaFunsIn M) (hb : ∀ n ∈ ZFSet.omega, Bound T n (apply f n))
    (hi : Intervals f a) (ht : t ∈ T) (hsp : MillerSplit T t) (hg : Good a k t) :
    IsMillerTree M (prune T a k) := by
  have hh {u} (hu : u ∈ T) := still_splits (k := k) hT hf hb hi hu
  refine ⟨prune_mem hT ha hk, fun _ h ↦ hT.2.1 (ZFSet.sep_subset h),
    ZFSet.mem_sep.mpr ⟨hT.2.2.1, t, ht, ZFSet.empty_subset _, hsp, hg⟩,
    ?_, ?_, ?_⟩
  · intro u hu v hv hsub
    obtain ⟨hut, w, hw, huw, hsw, hgw⟩ := ZFSet.mem_sep.mp hu
    exact ZFSet.mem_sep.mpr ⟨hT.prefix_mem hut hv hsub, w, hw, fun _ h ↦ huw (hsub h),
      hsw, hgw⟩
  · intro u hu
    obtain ⟨_, w, hw, huw, hsw, hgw⟩ := ZFSet.mem_sep.mp hu
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, w, hw, fun _ h ↦ h, hsw, hgw⟩, huw, hh hw hsw hgw⟩
  · intro u hu i hi j hj hne hvi hvj
    have hut := (ZFSet.mem_sep.mp hu).1
    have hsplit := hT.split_of_two hut hi hj hne (ZFSet.sep_subset hvi) (ZFSet.sep_subset hvj)
    exact hh hut hsplit (good_prune hT hu)

end TopologyByExample.Forcing.MillerGrouping
