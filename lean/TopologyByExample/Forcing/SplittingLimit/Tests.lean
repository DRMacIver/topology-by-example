/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Levels

/-!
# Lifting accumulation points in a binary inverse system

There are two tests at a countable ordinal. For a set of projected points we ask that
every neighbourhood above an accumulation point contain a whole fibre of the set.
For a family of perfect sets we ask for a sequence from that family whose members
eventually supply such a fibre in every neighbourhood. Before passing to the limit
we only test specified projections on one higher level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- A row of a binary table at height `a`. -/
def row (a Z i j : ZFSet.{u}) :=
  ZFSet.sep (fun k ↦ ZFSet.pair i (ZFSet.pair j k) ∈ Z) a

/-- The rows on the indicated page which belong to the level. -/
def points (H a Z i : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ j ∈ a, row a Z i j = x) (apply H a)

/-- A second reading of the page, selecting entries of the register by rank. -/
def plates (J a Z i : ZFSet.{u}) :=
  ZFSet.sep (fun j ↦ fst j ∈ a ∧ ZFSet.pair i (ZFSet.pair (fst j) ∅) ∈ Z) J

/-- The union of the lifts of the selected sets. -/
def combined (H a A : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ j ∈ A, x ∈ lift H a j) (apply H a)

/-- A whole fibre in the indicated neighbourhood away from the centre. -/
def Within (H a b D t U : ZFSet.{u}) : Prop :=
  ∃ d ∈ D, d ≠ t ∧ Covers H a b d U

/-- The point test. -/
def Spread (V : Set ZFSet.{u}) [TransitiveModel V] (H a D : ZFSet.{u}) : Prop :=
  ∀ t ∈ apply H a, Derived V a D t → ∀ b ∈ aleph1In V, a ⊆ b →
    ∀ U ∈ basic V b, Touches H a b t U → Within H a b D t U

/-- The lower limit test for a family of perfect sets. -/
def Lower (V : Set ZFSet.{u}) [TransitiveModel V] (H a A : ZFSet.{u}) : Prop :=
  ∀ t ∈ apply H a, Adh V a (combined H a A) t →
    ∃ f ∈ funsIn V ZFSet.omega A, ∀ b ∈ aleph1In V, a ⊆ b →
      ∀ U ∈ basic V b, Touches H a b t U → ∃ k ∈ ZFSet.omega,
        ∀ n ∈ ZFSet.omega, k ∈ n → Within H a b (lift H a (apply f n)) t U

/-- The two tests on every page of the table. -/
def Answer (V : Set ZFSet.{u}) [TransitiveModel V] (H J a Z : ZFSet.{u}) : Prop :=
  ∀ i ∈ a, Spread V H a (points H a Z i) ∧ Lower V H a (plates J a Z i)

/-- At a single level test the prescribed centres. Allow the exclusion of
some countable compact sets of candidates. -/
def PreSpread (V : Set ZFSet.{u}) [TransitiveModel V] (H a b D Z W : ZFSet.{u}) : Prop :=
  ∀ t ∈ Z, Derived V a D t → ∀ U ∈ basic V b, Touches H a b t U →
    ∀ Q ∈ insert ∅ W, ∃ d ∈ D, d ≠ t ∧ d ∉ Q ∧ Covers H a b d U

/-- At a single level ask for one perfect set serving finitely many neighbourhoods. -/
def PreLower (V : Set ZFSet.{u}) [TransitiveModel V] (H a b A Z : ZFSet.{u}) : Prop :=
  ∀ t ∈ Z, Adh V a (combined H a A) t → ∀ C ∈ finSubsetsIn V (basic V b),
    (∀ U ∈ C, Touches H a b t U) → ∃ j ∈ A, ∀ U ∈ C, Within H a b (lift H a j) t U

/-- Both tests at a prescribed level. -/
def Ready (V : Set ZFSet.{u}) [TransitiveModel V] (H J a b R Z W : ZFSet.{u}) : Prop :=
  ∀ i ∈ a, PreSpread V H a b (points H a R i) Z W ∧ PreLower V H a b (plates J a R i) Z

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a H J A Z i j k x : ZFSet.{u}}

theorem mem_row : k ∈ row a Z i j ↔ k ∈ a ∧ ZFSet.pair i (ZFSet.pair j k) ∈ Z :=
  ZFSet.mem_sep

theorem mem_points : x ∈ points H a Z i ↔ x ∈ apply H a ∧ ∃ j ∈ a, row a Z i j = x :=
  ZFSet.mem_sep

theorem mem_plates : j ∈ plates J a Z i ↔
    j ∈ J ∧ fst j ∈ a ∧ ZFSet.pair i (ZFSet.pair (fst j) ∅) ∈ Z := ZFSet.mem_sep

theorem mem_combined :
    x ∈ combined H a A ↔ x ∈ apply H a ∧ ∃ j ∈ A, x ∈ lift H a j := ZFSet.mem_sep

theorem row_mem (ha : a ∈ V) (hZ : Z ∈ V) (hi : i ∈ V) (hj : j ∈ V) : row a Z i j ∈ V :=
  sep_mem_of_definable (by zfdef) ha

theorem definable_row (ha : a ∈ V) (hZ : Z ∈ V) (hi : i ∈ V) :
    Definable2 V fun x j ↦ x = row a Z i j := by
  refine (show Definable2 V fun x j ↦ x ⊆ a ∧
    ∀ k ∈ a, k ∈ x ↔ ZFSet.pair i (ZFSet.pair j k) ∈ Z from by zfdef).of_iff ?_
  intro ρ _
  constructor
  · rintro ⟨hs, he⟩
    exact ZFSet.ext fun k ↦ ⟨fun hk ↦ mem_row.mpr ⟨hs hk, (he _ (hs hk)).mp hk⟩,
      fun hk ↦ (he _ (mem_row.mp hk).1).mpr (mem_row.mp hk).2⟩
  · intro he
    rw [he]
    exact ⟨ZFSet.sep_subset, fun _ hk ↦ mem_row.trans (and_iff_right hk)⟩

theorem points_mem (hH : H ∈ V) (ha : a ∈ V) (hZ : Z ∈ V) (hi : i ∈ V) :
    points H a Z i ∈ V := by
  refine sep_mem_of_definable ?_ (apply_mem hH ha)
  exact (show Definable1 V fun x ↦ ∃ j ∈ a, x = row a Z i j from by
    zfdef [definable_row ha hZ hi]).of_iff fun _ _ ↦ exists_congr fun _ ↦
      and_congr_right fun _ ↦ eq_comm

theorem plates_mem (hJ : J ∈ V) (ha : a ∈ V) (hZ : Z ∈ V) (hi : i ∈ V) :
    plates J a Z i ∈ V := by
  have := empty_mem V
  exact sep_mem_of_definable (by zfdef [definable_fst] <;> exact fun _ ↦ fst_mem) hJ

theorem combined_mem (hH : H ∈ V) (ha : a ∈ V) (hA : A ∈ V) : combined H a A ∈ V := by
  refine sep_mem_of_definable ?_ (apply_mem hH ha)
  simp only [mem_lift]
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

end TopologyByExample.Forcing.SplittingLimit
