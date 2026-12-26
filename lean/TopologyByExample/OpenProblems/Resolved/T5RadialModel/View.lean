/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Bijection
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.StageBase

/-!
# Changing the point set of a small table to the first uncountable ordinal

The graph d assigns to each column its preimage under the bijection e.
The range of d is the required family of basic sets.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y U i j x y B : ZFSet.{u}}

/-- The two maps needed to read an incidence table as a family of basic sets. -/
structure View (V : Set ZFSet.{u}) [TransitiveModel V] (Y U : ZFSet.{u}) where
  /-- Points of the original space. -/
  points : Y ∈ V
  /-- The reindexing bijection. -/
  e : ZFSet.{u}
  /-- The bijection is internal. -/
  em : e ∈ V
  /-- The new points range through Y without repeats. -/
  bij : IsBijection (aleph1In V) Y e
  /-- The reindexed columns. -/
  d : ZFSet.{u}
  /-- The list belongs to the intermediate model. -/
  dm : d ∈ V
  /-- All columns are lists of point ordinals. -/
  func : ZFSet.IsFunc (aleph1In V) (powersetIn V (aleph1In V)) d
  /-- The reindexed columns record exactly the same incidences. -/
  read : ∀ i ∈ aleph1In V, ∀ x ∈ aleph1In V, x ∈ apply d i ↔ At U (apply e x) i

/-- The necessary reindexing exists for every reflected table. -/
theorem exists_view (hy : Y ∈ V) (hu : U ∈ V) (hi : aleph1In V ⊆ Y)
    (hs : HasInjectionIn V Y (aleph1In V)) : Nonempty (View V Y U) := by
  have hk : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨e, he, hb⟩ := reindex hk hy hi hs
  let R (i A : ZFSet.{u}) := ∀ x ∈ aleph1In V, ∀ y ∈ Y, ZFSet.pair x y ∈ e → (x ∈ A ↔ At U y i)
  have hd : Definable2 V R := by
    unfold R At
    zfdef
  have ha : ∀ i ∈ aleph1In V, ∃ A ∈ powersetIn V (aleph1In V), R i A := by
    intro i h
    have hm := trans hk h
    let A := ZFSet.sep (fun x ↦ ∃ y ∈ Y, ZFSet.pair x y ∈ e ∧ ZFSet.pair y i ∈ U) (aleph1In V)
    have ham : A ∈ V := sep_mem_of_definable (by zfdef) hk
    refine ⟨A, (mem_powersetIn hk).mpr ⟨ham, ZFSet.sep_subset⟩, fun x hx y hy' hxy ↦
      ⟨fun ht ↦ ?_, fun ht ↦ ZFSet.mem_sep.mpr ⟨hx, _, hy', hxy, ht⟩⟩⟩
    obtain ⟨_, z, _, hxz, hz⟩ := ZFSet.mem_sep.mp ht
    exact (isFunction_of_isFunc hb.1.1).2 _ _ _ hxz hxy ▸ hz
  obtain ⟨d, hm, hf, hs⟩ := exists_selector_of_definable hk (powersetIn_mem hk) hd ha
  exact ⟨hy, e, he, hb, d, hm, hf, fun i hi x hx ↦
    hs _ hi _ hx _ (apply_mem_codomain hb.1.1 hx) (edge hb.1.1 hx)⟩

namespace View

variable (s : View V Y U)

/-- The reindexed base. -/
def D := ran s.d

/-- It belongs to the model. -/
theorem mem : s.D ∈ V := ran_mem s.dm

/-- Membership of the column with a given index. -/
theorem column (hi : i ∈ aleph1In V) : apply s.d i ∈ s.D :=
  mem_ran.mpr ⟨_, edge s.func hi⟩

/-- Choose an index for any column. -/
theorem index (hb : B ∈ s.D) : ∃ i ∈ aleph1In V, B = apply s.d i :=
  value s.func hb

/-- Each reindexed column consists of point ordinals. -/
theorem subset (hb : B ∈ s.D) : B ⊆ aleph1In V := by
  obtain ⟨_, hi, rfl⟩ := s.index hb
  exact ((mem_powersetIn aleph1In_mem).mp (apply_mem_codomain s.func hi)).2

/-- Read the original point. -/
theorem point (hx : x ∈ aleph1In V) : apply s.e x ∈ Y :=
  apply_mem_codomain s.bij.1.1 hx

/-- Every point is listed. -/
theorem onto (hy : y ∈ Y) : ∃ x ∈ aleph1In V, apply s.e x = y := by
  obtain ⟨_, hx, he⟩ := s.bij.2.2 _ hy
  exact ⟨_, hx, apply_eq_of_mem (isFunction_of_isFunc s.bij.1.1) he⟩

/-- Containment is preserved by reindexing. -/
theorem sub (hi : i ∈ aleph1In V) (hj : j ∈ aleph1In V) (hs : Sub Y U i j) :
    apply s.d i ⊆ apply s.d j := by
  intro x hx
  have hm := s.subset (s.column hi) hx
  exact (s.read _ hj x hm).mpr (hs _ (s.point hm) ((s.read _ hi x hm).mp hx))

end View

end TopologyByExample.Forcing.IncidenceTable
