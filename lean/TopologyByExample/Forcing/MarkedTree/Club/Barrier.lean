/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Intervals

/-!
# Blocking commitments across a cut

Select an ancestor `d` of `δ` above the support of the part below `δ` and
above all intervals that come from heights strictly greater than `δ` and
start below `δ`. If `δ` carries a commitment, require `d` to be ready.
Then every forbidden interval coming from above `d` and starting below it
ends strictly below it. Adding these intervals to the common part requires
only finitely many pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

/-- The part of a condition with both coordinates below a height. -/
def part (p δ : ZFSet.{u}) : ZFSet.{u} := p ∩ ZFSet.prod δ δ

/-- The hypotheses on the cutting height and the common part. -/
structure Cut (κ T S p δ d c : ZFSet.{u}) : Prop where
  ord : ZFSet.IsOrdinal κ
  cond : Cond κ T S p
  hit : ZFSet.pair δ δ ∈ p
  base : part p δ = c
  below : Below T d δ
  ready : δ ∈ S → Ready T S d
  small : c ∪ intervals κ T S p δ ⊆ ZFSet.prod d d

variable {κ T S p δ d c i a x y z s : ZFSet.{u}}

theorem mem_part : ZFSet.pair x y ∈ part p δ ↔ ZFSet.pair x y ∈ p ∧ x ∈ δ ∧ y ∈ δ := by
  rw [part, ZFSet.mem_inter, ZFSet.pair_mem_prod]

theorem part_bound (hκ : ZFSet.IsOrdinal κ) (ht : Labels κ T) (hp : Cond κ T S p)
    (hδ : IsLimitOrdinal δ) (hd : ZFSet.pair δ δ ∈ p) :
    ∃ ξ ∈ δ, part p δ ∪ intervals κ T S p δ ⊆ ZFSet.prod ξ ξ := by
  have hf : {z | z ∈ part p δ}.Finite :=
    hp.fin.subset fun _ hz ↦ (ZFSet.mem_inter.mp hz).1
  exact bound_pairs hδ ((hf.union (finite_intervals ht hp)).subset
    fun _ hz ↦ ZFSet.mem_union.mp hz) fun _ hz ↦
      (ZFSet.mem_union.mp hz).elim (fun h ↦ (ZFSet.mem_inter.mp h).2)
        (intervals_below hκ hp hd ·)

namespace Cut

variable (H : Cut κ T S p δ d c)
include H

theorem ordδ : ZFSet.IsOrdinal δ := H.ord.mem (H.cond.coords H.hit).1

theorem ordd : ZFSet.IsOrdinal d := H.ordδ.mem H.below.1

theorem mem_base : ZFSet.pair x y ∈ c ↔ ZFSet.pair x y ∈ p ∧ x ∈ δ ∧ y ∈ δ :=
  H.base ▸ mem_part

theorem short (h : ZFSet.pair i a ∈ intervals κ T S p d) : i ∈ d ∧ a ∈ d := by
  obtain ⟨hi, e, k, hk, hke, hde, ha, n, hn, hnk, hm⟩ := (mem_intervals H.ord H.cond).mp h
  have he := H.ord.mem (H.cond.coords hk).1
  refine ⟨hi, ?_⟩
  rcases he.mem_trichotomous H.ordδ with heδ | rfl | hδe
  · have hec := H.mem_base.mpr ⟨hk, heδ, H.ordδ.isTransitive _ heδ hke⟩
    exact (ZFSet.mem_asymm hde
      (ZFSet.pair_mem_prod.mp (H.small (ZFSet.mem_union.mpr (.inl hec)))).1).elim
  · have hr := H.ready ((H.cond.admits hk).2 hke).2.1
    obtain ⟨b, hb, hS, hib, hs⟩ := hr.2 i hi
    exact ha.lt he H.ordd ⟨b, he.isTransitive _ hde hb, hS, hib, hs.trans H.below.2, hb⟩
  · have hia := (mem_intervals H.ord H.cond (i := i) (a := a) (d := δ)).mpr
      ⟨H.ordδ.isTransitive _ H.below.1 hi, e, k, hk, hke, hδe, ha, n, hn, hnk, hm⟩
    exact (ZFSet.pair_mem_prod.mp (H.small (ZFSet.mem_union.mpr (.inr hia)))).2

theorem support : c ∪ intervals κ T S p d ⊆ ZFSet.prod d d := by
  intro z hz
  rcases ZFSet.mem_union.mp hz with hz | hz
  · exact H.small (ZFSet.mem_union.mpr (.inl hz))
  obtain ⟨i, -, a, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
  exact ZFSet.pair_mem_prod.mpr (H.short hz)

theorem asc (h : ZFSet.pair i a ∈ intervals κ T S p d) : i ∈ a := by
  obtain ⟨-, _, _, -, -, -, ha, -⟩ := (mem_intervals H.ord H.cond).mp h
  exact ha.2.1.2.1

/-- The forbidden intervals can be adjoined to any condition that agrees on
the common part, even if it adds new requirements higher up. -/
theorem add_intervals (ht : Labels κ T) (hs : Cond κ T S s)
    (h : ∀ ⦃z⦄, ZFSet.pair z z ∈ s → z ∈ d → ZFSet.pair z z ∈ c) :
    Cond κ T S (s ∪ intervals κ T S p d) := by
  have hn {z} (hz : ZFSet.pair z z ∈ intervals κ T S p d) := ZFSet.mem_irrefl _ (H.asc hz)
  have hI : Cond κ T S (intervals κ T S p d) := by
    refine ⟨ZFSet.sep_subset, finite_intervals ht H.cond, ?_⟩
    intro i _ a _ hia
    have hi := H.asc hia
    exact ⟨⟨fun he ↦ (ZFSet.mem_irrefl _ (he ▸ hi)).elim,
      fun h' ↦ (ZFSet.mem_asymm hi h').elim⟩, fun _ _ hz ↦ (hn hz).elim⟩
  refine hs.union hI (fun _ _ _ _ hz ↦ (hn hz).elim) ?_
  intro i a z hia hz
  have hi := H.asc hia
  refine ⟨fun _ hiz ↦ ?_, fun h' ↦ (ZFSet.mem_asymm hi h').elim⟩
  rcases (H.ord.mem (hs.coords hz).1).mem_trichotomous H.ordd with hz' | rfl | hz'
  · exact permits_intervals H.ord H.cond hia (H.mem_base.mp (h hz hz')).1 hiz
  · exact (H.short hia).2
  · exact (H.ord.mem (hs.coords hz).1).isTransitive _ hz' (H.short hia).2

end Cut

end TopologyByExample.Forcing.MarkedTree.Club
