/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Plates

/-!
# Reading the tests from a countable trace

At height `a` a relation `R` on conditions and pairs of ordinals supplies a binary matrix on
`a`. A bit is positive when a condition from the trace witnesses its membership. We use all
these matrices for both tests. Before forcing, the singleton trace with sole entry `∅` suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows PPointLimit

/-- The bit of a row read from conditions in the trace. -/
def Bit (g R j k : ZFSet.{u}) : Prop :=
  ∃ p ∈ g, ZFSet.pair p (ZFSet.pair j k) ∈ R

/-- The row of the evaluated matrix, restricted to level `a`. -/
def readRow (a g R j : ZFSet.{u}) := ZFSet.sep (Bit g R j) a

/-- All rows which are points of the prescribed level. -/
def readPoints (H a g R : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ ∃ j ∈ a, readRow a g R j = t) (apply H a)

/-- The first column selects a family from the register. -/
def readPlates (J a g R : ZFSet.{u}) :=
  ZFSet.sep (fun j ↦ fst j ∈ a ∧ Bit g R (fst j) ∅) J

/-- Both tests for the relation `R`. -/
def Tested (V : Set ZFSet.{u}) [TransitiveModel V] (H J a g R : ZFSet.{u}) : Prop :=
  Spread V H a (readPoints H a g R) ∧ Lower V H a (readPlates J a g R)

/-- The trace passes all tests from the submodel. -/
def Good (V : Set ZFSet.{u}) [TransitiveModel V] (H J K g : ZFSet.{u}) : Prop :=
  ∀ R ∈ K, Tested V H J (Model.height V K) g R

/-- The table of traces which pass all tests. -/
def goodTraces (V : Set ZFSet.{u}) [TransitiveModel V] (H J K : ZFSet.{u}) :=
  ZFSet.sep (Good V H J K) (powersetIn V K)

/-- Good models containing any prescribed finite set of parameters. -/
def Rich (V : Set ZFSet.{u}) [TransitiveModel V] (H J : ZFSet.{u}) : Prop :=
  ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ V) →
    ∃ θ K, Model V θ K ∧ (∀ x ∈ l, x ∈ K) ∧ Good V H J K {∅}

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H J K a g R i j k t : ZFSet.{u}}

theorem mem_readRow : k ∈ readRow a g R j ↔ k ∈ a ∧ Bit g R j k := ZFSet.mem_sep

theorem mem_readPoints : t ∈ readPoints H a g R ↔
    t ∈ apply H a ∧ ∃ j ∈ a, readRow a g R j = t := ZFSet.mem_sep

theorem mem_readPlates : j ∈ readPlates J a g R ↔
    j ∈ J ∧ fst j ∈ a ∧ Bit g R (fst j) ∅ := ZFSet.mem_sep

theorem readRow_mem (ha : a ∈ V) (hg : g ∈ V) (hR : R ∈ V) (hj : j ∈ V) :
    readRow a g R j ∈ V :=
  sep_mem_of_definable (by unfold Bit; zfdef) ha

theorem readPoints_mem (hH : H ∈ V) (ha : a ∈ V) (hg : g ∈ V) (hR : R ∈ V) :
    readPoints H a g R ∈ V :=
  sep_mem_of_definable (by unfold readRow Bit; zfdef) (apply_mem hH ha)

theorem readPlates_mem (hJ : J ∈ V) (ha : a ∈ V) (hg : g ∈ V) (hR : R ∈ V) :
    readPlates J a g R ∈ V :=
  sep_mem_of_definable (by unfold Bit; zfdef) hJ

theorem definable_tested (hH : H ∈ V) (hJ : J ∈ V) :
    Definable3 V (Tested V H J) := by
  unfold Tested readPoints readPlates readRow Bit
  zfdef

theorem definable_good (hH : H ∈ V) (hJ : J ∈ V) (hK : K ∈ V) :
    Definable1 V (Good V H J K) := by
  unfold Good Model.height
  zfdef [definable_tested hH hJ]

theorem goodTraces_mem (hH : H ∈ V) (hJ : J ∈ V) (hK : K ∈ V) :
    goodTraces V H J K ∈ V :=
  sep_mem_of_definable (definable_good hH hJ hK) (powersetIn_mem hK)

theorem mem_goodTraces (hK : K ∈ V) : g ∈ goodTraces V H J K ↔
    (g ∈ V ∧ g ⊆ K) ∧ Good V H J K g := by
  rw [goodTraces, ZFSet.mem_sep, mem_powersetIn hK]

theorem Tested.congr {g' R'} (h : Tested V H J a g R)
    (he : ∀ j ∈ a, ∀ k ∈ a, Bit g R j k ↔ Bit g' R' j k) (h0 : ∅ ∈ a) :
    Tested V H J a g' R' := by
  have hr (j) (hj : j ∈ a) : readRow a g R j = readRow a g' R' j := by
    ext k
    rw [mem_readRow, mem_readRow]
    exact and_congr_right (he j hj k)
  have hp : readPoints H a g R = readPoints H a g' R' := by
    ext t
    rw [mem_readPoints, mem_readPoints]
    exact and_congr_right fun _ ↦ exists_congr fun j ↦ and_congr_right fun hj ↦ by rw [hr j hj]
  have hq : readPlates J a g R = readPlates J a g' R' := by
    ext j
    rw [mem_readPlates, mem_readPlates]
    exact and_congr_right fun _ ↦ and_congr_right fun hj ↦ he _ hj _ h0
  exact ⟨hp ▸ h.1, hq ▸ h.2⟩

/-- A page with the prescribed bits yields precisely the tests read from the trace. -/
theorem tested_of_page {Z} (h0 : ∅ ∈ a) (hi : i ∈ a)
    (he : ∀ j ∈ a, ∀ k ∈ a, ZFSet.pair i (ZFSet.pair j k) ∈ Z ↔ Bit g R j k)
    (h : Answer V H J a Z) : Tested V H J a g R := by
  have hr (j) (hj : j ∈ a) : row a Z i j = readRow a g R j := by
    ext k
    rw [mem_row, mem_readRow]
    exact and_congr_right (he j hj k)
  have hp : points H a Z i = readPoints H a g R := by
    ext t
    rw [mem_points, mem_readPoints]
    exact and_congr_right fun _ ↦ exists_congr fun j ↦ and_congr_right fun hj ↦ by rw [hr j hj]
  have hq : plates J a Z i = readPlates J a g R := by
    ext j
    rw [mem_plates, mem_readPlates]
    exact and_congr_right fun _ ↦ and_congr_right fun hj ↦ he _ hj _ h0
  exact ⟨hp ▸ (h i hi).1, hq ▸ (h i hi).2⟩

theorem bit_singleton : Bit {∅} R j k ↔ ZFSet.pair ∅ (ZFSet.pair j k) ∈ R := by
  simp [Bit]

theorem bit_matrix : Bit {∅} (ZFSet.prod {∅} R) j k ↔ ZFSet.pair j k ∈ R := by
  rw [bit_singleton, ZFSet.pair_mem_prod, and_iff_right (ZFSet.mem_singleton.mpr rfl)]

end TopologyByExample.Forcing.SplittingLimit
