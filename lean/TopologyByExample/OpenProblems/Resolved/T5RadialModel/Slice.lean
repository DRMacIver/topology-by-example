/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Witness

/-!
# Restriction of a table to an initial segment

Restrict both points and incidence to the reflected stage. Shrinking
and basic refinement descend. The limit of the selected subsequence
must already have a row in the smaller table.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {κ K X Y T U A B f w c m x y δ γ : ZFSet.{u}}

/-- Agreement of two incidence tables on a subset of the points. -/
structure Slice (κ X T Y U : ZFSet.{u}) : Prop where
  /-- Keep the first uncountably many points. -/
  initial : κ ⊆ Y
  /-- All points come from the original table. -/
  subset : Y ⊆ X
  /-- Basic memberships are unchanged. -/
  at_iff : ∀ x ∈ Y, ∀ i ∈ κ, At U x i ↔ At T x i

/-- Containment descends to the restricted table. -/
theorem Slice.sub (h : Slice κ X T Y U) {i j : ZFSet.{u}} (hi : i ∈ κ) (hj : j ∈ κ)
    (hs : Sub X T i j) : Sub Y U i j :=
  fun _ hx ha ↦ (h.at_iff _ hx _ hj).mpr (hs _ (h.subset hx) ((h.at_iff _ hx _ hi).mp ha))

/-- Refinement, shrinking and the cover obstruction descend. -/
theorem Slice.base (h : Slice κ X T Y U) (hb : Base κ X T) : Base κ Y U := by
  constructor
  · intro i hi j hj x hx ha hd
    obtain ⟨k, hk, hu, hs, ht⟩ := hb.refine _ hi _ hj _ (h.subset hx)
      ((h.at_iff _ hx _ hi).mp ha) ((h.at_iff _ hx _ hj).mp hd)
    exact ⟨k, hk, (h.at_iff _ hx _ hk).mpr hu, h.sub hk hi hs, h.sub hk hj ht⟩
  · intro x hx
    obtain ⟨i, hi, hu, j, hj, ht⟩ := hb.shrink _ (h.subset hx)
    refine ⟨_, hi, (h.at_iff _ hx _ hi).mpr hu, _, hj, fun y hy hn ↦ ?_⟩
    obtain ⟨_, hk, hv, hd⟩ := ht y (h.subset hy) (mt (h.at_iff _ hy _ hj).mpr hn)
    exact ⟨_, hk, (h.at_iff _ hy _ hk).mpr hv, fun _ hz hk' hi' ↦ hd _ (h.subset hz)
      ((h.at_iff _ hz _ hk).mp hk') ((h.at_iff _ hz _ hi).mp hi')⟩
  intro i hi
  obtain ⟨_, hg, hs⟩ := hb.bounded _ hi
  exact ⟨_, hg, fun _ hx ha ↦ hs _ hx ((h.at_iff _ (h.initial hx) _ hi).mp ha)⟩

/-- The selected neighbourhoods still work at a limit point retained in the table. -/
theorem Slice.expansion (h : Slice κ X T Y U) (hw : w ∈ Y)
    (he : Expansion κ X T δ B f w c) : Expansion κ Y U δ B f w c := by
  refine ⟨he.1, fun _ hb _ hx hfx _ hi hc ↦ (h.at_iff _ hx _ hi).mpr
    (he.2.1 _ hb _ (h.subset hx) hfx _ hi hc), fun j hj ha ↦ ?_⟩
  obtain ⟨_, hd, hu⟩ := he.2.2 j hj ((h.at_iff _ hw _ hj).mp ha)
  exact ⟨_, hd, fun _ hb ht _ hi hc ↦ h.sub hi hj (hu _ hb ht _ hi hc)⟩

/-- Truncate to actual points of X and to columns indexed by κ. -/
def portion (κ X T γ : ZFSet.{u}) :=
  (T ∩ ZFSet.prod X κ) ∩ ZFSet.prod γ κ

/-- The truncated relation is a restriction of the original. -/
theorem slice_portion (hi : κ ⊆ X) (hg : κ ⊆ γ) :
    Slice κ X T (X ∩ γ) (portion κ X T γ) := by
  refine ⟨fun _ h ↦ ZFSet.mem_inter.mpr ⟨hi h, hg h⟩, fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    fun x hx i hy ↦ ?_⟩
  obtain ⟨ha, hb⟩ := ZFSet.mem_inter.mp hx
  exact ⟨fun h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp h).1).1,
    fun h ↦ ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr
      ⟨h, ZFSet.pair_mem_prod.mpr ⟨ha, hy⟩⟩, ZFSet.pair_mem_prod.mpr ⟨hb, hy⟩⟩⟩

/-- The set of retained points can be recovered just from the truncated table. -/
theorem portion_dom (hb : Base κ X T) : dom (portion κ X T γ) = X ∩ γ := by
  ext x
  constructor
  · intro h
    obtain ⟨_, hz⟩ := mem_dom.mp h
    obtain ⟨ht, hg⟩ := ZFSet.mem_inter.mp hz
    exact ZFSet.mem_inter.mpr ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp ht).2).1,
      (ZFSet.pair_mem_prod.mp hg).1⟩
  intro hx
  obtain ⟨ha, hg⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨i, hi, ht, _⟩ := hb.shrink _ ha
  exact mem_dom.mpr ⟨i, ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr
    ⟨ht, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩, ZFSet.pair_mem_prod.mpr ⟨hg, hi⟩⟩⟩

end TopologyByExample.Forcing.IncidenceTable
