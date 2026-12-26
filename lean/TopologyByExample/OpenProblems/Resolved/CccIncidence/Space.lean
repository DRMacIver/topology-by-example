/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Finite

/-!
# Tables for the simultaneous space forcing

We use the safe family construction of Eisworth, Nyikos and Shelah,
*Gently killing S-spaces*, §3. A test on a finite support forbids
closed sections whose complements meet the indicated closed filter
members. A second table records sequences of tests used in the inner
limit argument.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The tables for a family of spaces with countably complete free closed filters.
The underlying set of every space is the first uncountable ordinal. -/
structure SpaceData (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- Ordinal coordinate labels. -/
  I : ZFSet.{u}
  /-- The labels form a set of the model. -/
  labels : I ∈ V
  /-- Every label is an ordinal. -/
  ord : ∀ i ∈ I, ZFSet.IsOrdinal i
  /-- Triples (i,α,x) with x in the α-th closed filter member at i. -/
  core : ZFSet.{u}
  /-- The filter table belongs to the model. -/
  core_mem : core ∈ V
  /-- Pairs (i,s) with s a small set at i. -/
  ideal : ZFSet.{u}
  /-- The table of small sets belongs to the model. -/
  ideal_mem : ideal ∈ V
  /-- Triples (u,β,z) recording the forbidden sets on a given support at β. -/
  rules : ZFSet.{u}
  /-- The rules belong to the model. -/
  rules_mem : rules ∈ V
  /-- Pairs ((u,β),(n,z)) for the inner sequence of tests. -/
  inner : ZFSet.{u}
  /-- The inner table belongs to the model. -/
  inner_mem : inner ∈ V

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}

/-- Finite subsets of the coordinate set. -/
def supports := b3FinSubsetsIn V T.I

/-- The finite subsets form a set in the model. -/
theorem supports_mem : T.supports ∈ V := b3FinSubsetsIn_mem T.labels

/-- The points at all coordinates. -/
def points := ZFSet.prod T.I (aleph1In V)

/-- The set of points belongs to the model. -/
theorem points_mem : T.points ∈ V := prod_mem T.labels aleph1In_mem

/-- Subsets of one coordinate. -/
def sections (V : Set ZFSet.{u}) [TransitiveModel V] := powersetIn V (aleph1In V)

/-- The section space belongs to the model. -/
theorem sections_mem : sections V ∈ V := powersetIn_mem aleph1In_mem

/-- A point belongs to a specified closed filter member. -/
def InCore (i α x : ZFSet.{u}) := ZFSet.pair i (ZFSet.pair α x) ∈ T.core

/-- The nth inner test at stage β on the support u forbids z. -/
def Inner (u β n z : ZFSet.{u}) := ZFSet.pair (ZFSet.pair u β) (ZFSet.pair n z) ∈ T.inner

/-- No point outside the specified coordinates belongs to z. -/
def On (u z : ZFSet.{u}) : Prop :=
  ∀ i ∈ T.I, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ z → i ∈ u

/-- The points of p at this coordinate lie in the small set s. -/
def Inside (i p s : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ p → x ∈ s

/-- Each positive entry requires its whole coordinate to be small. -/
def Small (t p : ZFSet.{u}) : Prop :=
  ∃ i ∈ T.I, ∃ x ∈ aleph1In V, t = ZFSet.pair i x ∧
    ∃ s ∈ sections V, ZFSet.pair i s ∈ T.ideal ∧ Inside (V := V) i p s

/-- The common forcing mechanism specialized to the five tables. -/
def scheme : Scheme V where
  X := T.points
  U := T.supports
  rules := T.rules
  tag := ZFSet.pair (powersetIn V T.points) (ZFSet.pair T.I (ZFSet.pair T.rules
    (ZFSet.pair T.inner (ZFSet.pair T.core T.ideal))))
  points := T.points_mem
  supports := T.supports_mem
  tests := T.rules_mem
  data := pair_mem (powersetIn_mem T.points_mem) (pair_mem T.labels (pair_mem T.rules_mem
    (pair_mem T.inner_mem (pair_mem T.core_mem T.ideal_mem))))
  small := T.Small
  formula := by
    have hi := T.labels
    have hj := T.ideal_mem
    have hs : sections V ∈ V := sections_mem
    have ho : aleph1In V ∈ V := aleph1In_mem
    unfold Small Inside
    zfdef
  mono := by
    rintro t p q - - hs - - ⟨i, hi, x, hx, ht, s, h, hj, hb⟩
    exact ⟨i, hi, x, hx, ht, s, h, hj, fun y hy hpy ↦
      hb y hy (hs _ hpy (ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩))⟩

/-- The simultaneous space forcing. -/
abbrev poset := T.scheme.system.poset

/-- Basic algebraic requirements on the data, before imposing safety. -/
structure Regular : Prop where
  /-- Permitted tests concern only their support. -/
  on_support : ∀ u ∈ T.supports, ∀ β ∈ aleph1In V, ∀ z ∈ T.scheme.sets,
    ZFSet.pair u (ZFSet.pair β z) ∈ T.rules → T.On u z
  /-- There is an inner test for every support, ordinal and index. -/
  total : ∀ u ∈ T.supports, ∀ β ∈ aleph1In V, ∀ n ∈ ZFSet.omega,
    ∃ z ∈ T.scheme.sets, T.Inner u β n z
  /-- Every inner test is permitted. -/
  legal : ∀ u ∈ T.supports, ∀ β ∈ aleph1In V, ∀ n ∈ ZFSet.omega,
    ∀ z ∈ T.scheme.sets, T.Inner u β n z → ZFSet.pair u (ZFSet.pair β z) ∈ T.rules
  /-- The small sets are closed under finite unions. -/
  join : ∀ i ∈ T.I, ∀ a ∈ sections V, ∀ b ∈ sections V, ZFSet.pair i a ∈ T.ideal →
    ZFSet.pair i b ∈ T.ideal → ZFSet.pair i (a ∪ b) ∈ T.ideal
  /-- Single points are small. -/
  single : ∀ i ∈ T.I, ∀ x ∈ aleph1In V, ZFSet.pair i {x} ∈ T.ideal

/-- On each coordinate with a positive point, the set of all its points is small. -/
theorem small_of_mem (hp : p ∈ T.poset.P) (hi : i ∈ T.I) (hx : x ∈ aleph1In V)
    (ht : ZFSet.pair i x ∈ p) :
    ∃ s ∈ sections V, ZFSet.pair i s ∈ T.ideal ∧ Inside (V := V) i p s := by
  have h := (T.scheme.system.mem_conds.mp hp).2.2.2 _ ht
  obtain ⟨j, -, y, -, he, hc⟩ := (T.scheme.point_iff
    (show ZFSet.pair i x ∈ T.scheme.X from ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩)).mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hc

/-- The empty support supplies an identifiable promise. -/
theorem coordinates (hr : T.Regular) : Coordinates T.scheme T.I := by
  refine ⟨T.ord, rfl, ?_⟩
  let f := ZFSet.sep (fun r ↦ ZFSet.pair ∅ r ∈ T.rules) T.scheme.rows
  have ht := T.rules_mem
  have hv : f ∈ V := sep_mem_of_definable (by zfdef) T.scheme.rows_mem
  have hu : ∅ ∈ T.supports := empty_mem_finSubsetsIn T.labels
  refine ⟨∅, hu, f, (mem_powersetIn T.scheme.rows_mem).mpr ⟨hv, ZFSet.sep_subset⟩,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2, fun α ha ↦ ?_⟩
  have hb := isLimitOrdinal_aleph1In.2.2 _ ha
  obtain ⟨z, hz, h⟩ := hr.total _ hu _ hb _ ZFSet.omega_zero
  exact ⟨_, hb, ZFSet.mem_insert _ _, _, hz, ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hz⟩, hr.legal _ hu _ hb _ ZFSet.omega_zero _ hz h⟩⟩

end SpaceData

end TopologyByExample.Forcing.ENS
