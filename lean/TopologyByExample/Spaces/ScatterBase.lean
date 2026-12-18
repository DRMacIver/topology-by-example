/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterCode
public import Mathlib.Order.Filter.CountableInter

/-!
# Generating operations for the scattered space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Cardinal Ordinal
open scoped Topology

namespace TopologyByExample.Scatter


/-- Read a command. -/
def read (x : X) (i : Tag) : Cmd := decode x.2.2 i

open Classical in
/-- A bit generator cuts out a clopen neighbourhood. A function generator has the
specified open input as its cozero set. -/
def test (i : Tag) (x : X) : ℝ :=
  match i.center with
  | some a => if x ∈ i.input ∧ (x = a ∨ r x < r a ∧ (read x i).1 = true) then 1 else 0
  | none => if x ∈ i.input then if (read x i).2 (h x) = 0 then 1 else (read x i).2 (h x)
    else 0

open Classical in
/-- A continuous function with prescribed open cozero set. -/
def distFn (P : Set ℝ) : C(ℝ, ℝ) :=
  if Pᶜ.Nonempty then ⟨_, Metric.continuous_infDist_pt Pᶜ⟩ else ContinuousMap.const ℝ 1

theorem distFn_ne_zero {P : Set ℝ} (ho : IsOpen P) (t : ℝ) : distFn P t ≠ 0 ↔ t ∈ P := by
  unfold distFn
  split_ifs with hn
  · exact (not_congr (ho.isClosed_compl.mem_iff_infDist_zero hn).symm).trans not_not
  · have ht : t ∈ P := by by_contra ht; exact hn ⟨t, ht⟩
    simp [ht]

/-- Continuous interpretation at a root coordinate. -/
def target (i : Tag) (P : Set ℝ) : C(ℝ, ℝ) :=
  if i.center.isSome then ContinuousMap.const ℝ 0 else distFn P

/-- The topology generated up to a stage. -/
inductive Open : Stage → Set X → Prop where
  | base (ξ : Stage) (U : Set ℝ) (ho : IsOpen U) : Open ξ (h ⁻¹' U)
  | gen {ξ : Stage} (i : Tag) (hlt : i.stage < ξ) (ha : Open i.stage i.input)
      (U : Set ℝ) (ho : IsOpen U) : Open ξ (test i ⁻¹' U)
  | inter {ξ A B} (ha : Open ξ A) (hb : Open ξ B) : Open ξ (A ∩ B)
  | sUnion {ξ S} (ha : ∀ A ∈ S, Open ξ A) : Open ξ (⋃₀ S)

/-- Only tags whose inputs are open at introduction can be used. -/
def Valid (i : Tag) : Prop := Open i.stage i.input

/-- Initial segments of the rank order are countable. -/
theorem countable_Iio (a : Rank) : (Iio a).Countable := by
  let e : Rank ≃o Iio (ω₁ : Ordinal.{0}) := Ordinal.ToType.mk.symm
  exact ((Cardinal.countable_Iio_of_lt_omega_one (e a).property).preimage
    (Subtype.val_injective.comp e.injective)).mono fun _ hx ↦ e.strictMono hx

instance : Nonempty Rank := ⟨Ordinal.ToType.mk ⟨0, Ordinal.omega_pos 1⟩⟩

instance : Uncountable Rank := by
  rw [← aleph0_lt_mk_iff, Cardinal.mk_toType, card_omega]
  exact aleph0_lt_aleph_one

/-- Every countable collection of ranks is strictly bounded. -/
theorem rank_bound {s : Set Rank} (hs : s.Countable) : ∃ a, ∀ b ∈ s, b < a := by
  by_contra! hn
  apply not_countable_univ (α := Rank)
  apply (hs.biUnion (fun a _ ↦ (countable_Iio a).insert a)).mono
  intro x _
  obtain ⟨b, hb, hxb⟩ := hn x
  exact mem_biUnion hb (by rw [insert_Iio]; exact hxb)

instance : NoMaxOrder Rank :=
  ⟨fun a ↦ (rank_bound (countable_singleton a)).imp fun _ h ↦ h a (mem_singleton _)⟩

instance : CountableInterFilter (atTop : Filter Rank) where
  countable_sInter_mem S hS hs := by
    choose f hf using fun s : S ↦ mem_atTop_sets.mp (hs s s.property)
    have := hS.to_subtype
    obtain ⟨a, ha⟩ := rank_bound (countable_range f)
    exact mem_atTop_sets.mpr ⟨a, fun b hb s h ↦ hf ⟨s, h⟩ b
      ((ha _ (mem_range_self ⟨s, h⟩)).le.trans hb)⟩

end TopologyByExample.Scatter
