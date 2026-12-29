/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Coordinate
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Expressing the next splitting inside the model

A stage of the recursion may quantify over all basic open sets built so far.
To express that condition using fixed bounds, we test a proposed basis on the
power set of the space. Finite lists of earlier tests can be taken from one
fixed set of finite subsets of that power set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a g B s F A U d : ZFSet.{u}}

/-- A literal specified by its truth table on the underlying space. -/
def IsTest (V : Set ZFSet.{u}) [TransitiveModel V] (H a A : ZFSet.{u}) : Prop :=
  ∃ b ∈ a, ∃ s ∈ branches V, dom s ⊆ b ∧ ∃ i ∈ ZFSet.omega, A ⊆ paths V ∧
    ((∀ x ∈ paths V, x ∈ A ↔ read H b s x = i) ∨
      (∀ x ∈ paths V, x ∈ A ↔ read H b s x ≠ i))

theorem isTest_iff (hH : H ∈ V) (ha : a ∈ V) :
    IsTest V H a A ↔ A ∈ lits V H a := by
  simp only [IsTest, mem_lits hH ha, mem_nodes, lit_iff, and_assoc]

/-- The truth table for the basis, with a bound independent of the height
and the earlier choices. -/
def IsBase (V : Set ZFSet.{u}) [TransitiveModel V] (H a B : ZFSet.{u}) : Prop :=
  ∀ U ∈ powersetIn V (paths V), U ∈ B ↔
    ∃ d ∈ finSubsetsIn V (powersetIn V (paths V)), (∀ A ∈ d, IsTest V H a A) ∧
      ∀ x ∈ paths V, x ∈ U ↔ ∀ A ∈ d, x ∈ A

theorem basis_code (hH : H ∈ V) (ha : a ∈ V) : IsBase V H a (base V H a) := by
  have hm := powersetIn_mem (paths_mem (V := V))
  have hl := lits_mem hH ha
  intro U hu
  constructor
  · intro hb
    obtain ⟨d, hd, rfl⟩ := (mem_base hH ha).mp hb
    obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hl).mp hd
    refine ⟨d, mem_finSubsetsIn_of_finite hm hf ?_, ?_, ?_⟩
    · exact fun _ hz ↦ (ZFSet.mem_sep.mp (hs hz)).1
    · exact fun _ hz ↦ (isTest_iff hH ha).mpr (hs hz)
    exact fun _ hx ↦ mem_meet.trans (and_iff_right hx)
  · rintro ⟨d, hd, htest, he⟩
    refine (mem_base hH ha).mpr ⟨d, mem_finSubsetsIn_of_finite hl
      (finite_of_mem_finSubsetsIn hm hd) (fun _ hz ↦ (isTest_iff hH ha).mp (htest _ hz)), ?_⟩
    have hs := ((mem_powersetIn paths_mem).mp hu).2
    ext x
    rw [mem_meet]
    exact ⟨fun hx ↦ ⟨hs hx, (he x (hs hx)).mp hx⟩, fun hx ↦ (he x hx.1).mpr hx.2⟩

theorem base_power (hH : H ∈ V) (ha : a ∈ V) :
    base V H a ∈ powersetIn V (powersetIn V (paths V)) :=
  (mem_powersetIn (powersetIn_mem paths_mem)).mpr
    ⟨base_mem hH ha, fun _ hu ↦ (ZFSet.mem_sep.mp hu).1⟩

theorem IsBase.eq (hH : H ∈ V) (ha : a ∈ V)
    (hB : B ∈ powersetIn V (powersetIn V (paths V))) (he : IsBase V H a B) :
    B = base V H a := by
  have hs := ((mem_powersetIn (powersetIn_mem paths_mem)).mp hB).2
  have ht := basis_code hH ha
  ext U
  by_cases hu : U ∈ powersetIn V (paths V)
  · exact (he U hu).trans (ht U hu).symm
  exact iff_of_false (fun hm ↦ hu (hs hm)) (fun hm ↦ hu (ZFSet.mem_sep.mp hm).1)

/-- The predicate used for choice recursion. -/
def Step (V : Set ZFSet.{u}) [TransitiveModel V] (g a H F : ZFSet.{u}) : Prop :=
  ∃ B ∈ powersetIn V (powersetIn V (paths V)), IsBase V H a B ∧
    ∀ s ∈ branches V, dom s ⊆ a → Coordinate V g a B s (apply F s)

theorem step_iff (hH : H ∈ V) (ha : a ∈ V) :
    Step V g a H F ↔ ∀ s ∈ nodes V a, Coordinate V g a (base V H a) s (apply F s) := by
  constructor
  · rintro ⟨B, hm, he, hs⟩ s h
    rw [← he.eq hH ha hm]
    exact hs s (mem_nodes.mp h).1 (mem_nodes.mp h).2
  · exact fun h ↦ ⟨_, base_power hH ha, basis_code hH ha,
      fun s hs hd ↦ h s (mem_nodes.mpr ⟨hs, hd⟩)⟩

theorem step_definable (hg : g ∈ V) : Definable3 V (Step V g) := by
  have hK := paths_mem (V := V)
  have hR := branches_mem (V := V)
  have hP := powersetIn_mem hK
  have hPP := powersetIn_mem hP
  have hF := finSubsetsIn_mem hP
  have h0 := empty_mem V
  have hw := omega_mem (M := V)
  unfold Step IsBase IsTest read Coordinate Paints Wing Segment mark
  zfdef

end TopologyByExample.Forcing.Tracked
