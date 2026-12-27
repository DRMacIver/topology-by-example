/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Maximal

/-!
# Maximal safe subfamilies in the ground model

Safety is a definable predicate on the finite supports of a table.
The greedy construction returns a set of labels and an obstructing
promise for each label outside it.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {J : ZFSet.{u}}

/-- All cofinal lists on the support have a safety bound. -/
def SafeSupport (u : ZFSet.{u}) : Prop := ∀ f ∈ T.scheme.lists,
  T.scheme.Legal u f → T.scheme.Cofinal f → ∃ γ ∈ aleph1In V, T.SafeAt u f γ

/-- The empty support has only vacuous tests. -/
theorem empty_safe (hr : T.Regular) : T.SafeSupport ∅ := by
  intro f _ hl hc
  refine ⟨_, omega_mem_aleph1In, fun _ _ _ α ha ↦ ?_⟩
  obtain ⟨β, hb, he, z, hz, hm⟩ := hc _ ha
  refine ⟨β, hb, he, z, hz, hm, fun t _ ht ↦ ?_⟩
  obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((T.scheme.mem_sets.mp hz).2 ht)
  exact ZFSet.notMem_empty _ (hr.on_support _ (empty_mem_finSubsetsIn T.labels) β hb z hz
    (hl _ hm) j hj x hx ht)

/-- A family is maximal safe when it is safe on finite subsets, and every
excluded label completes a finite unsafe support. -/
def Maximal (J : ZFSet.{u}) : Prop :=
  J ⊆ T.I ∧ (∀ u ∈ T.supports, u ⊆ J → T.SafeSupport u) ∧
    ∀ i ∈ T.I, i ∉ J → ∃ v ∈ T.supports, i ∈ v ∧ v ⊆ insert i J ∧ ¬ T.SafeSupport v

/-- Choose a maximal safe subfamily using only internal recursion. -/
theorem maximal (hr : T.Regular) (ho : ZFSet.IsOrdinal T.I) :
    ∃ J ∈ V, T.Maximal J := by
  let B := ZFSet.sep (fun u ↦ ¬ T.SafeSupport u) T.supports
  have hm : B ∈ V := by
    have h1 : aleph1In V ∈ V := aleph1In_mem
    have h₂ := T.scheme.lists_mem
    have h₃ := T.scheme.sets_mem
    have h₄ := T.scheme.tests
    have h₅ := T.core_mem
    refine sep_mem_of_definable ?_ T.supports_mem
    unfold SafeSupport Scheme.Legal Scheme.Cofinal SafeAt Fits InCore Permits
    zfdef
  obtain ⟨J, hj, hs, ha, hb⟩ := maximal_family T.labels ho hm
    (fun _ h ↦ ((mem_finSubsetsIn_iff T.labels).mp (ZFSet.mem_sep.mp h).1).2)
    (fun h ↦ (ZFSet.mem_sep.mp h).2 (T.empty_safe hr))
  refine ⟨J, hj, hs, fun u hu h ↦ Classical.byContradiction fun hn ↦
    ha u (ZFSet.mem_sep.mpr ⟨hu, hn⟩) h, ?_⟩
  intro i hi hi'
  obtain ⟨v, hv, h, h'⟩ := hb i hi hi'
  exact ⟨v, (ZFSet.mem_sep.mp hv).1, h, h', (ZFSet.mem_sep.mp hv).2⟩

variable (D : SpaceData V)

/-- Each label missed by a maximal safe family carries an obstruction. -/
theorem obstruction (hr : T.Regular) (hb : ∀ i ∈ T.I, ∃ B, T.NeighbourhoodBase i B)
    (hd : T.Restricts D) (hm : T.Maximal D.I) (hi : i ∈ T.I) (hi' : i ∉ D.I) :
    ∃ u ∈ D.supports, ∃ f ∈ T.scheme.lists, T.scheme.Legal (insert i u) f ∧
      T.scheme.Cofinal f ∧ T.Obstructs D i f := by
  obtain ⟨v, hv, hiv, hs, hn⟩ := hm.2.2 i hi hi'
  let u := v ∩ D.I
  have hu : u ∈ D.supports := (mem_finSubsetsIn_iff D.labels).mpr
    ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, ((mem_finSubsetsIn_iff T.labels).mp hv).2.subset
      fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
  have he : insert i u = v := by
    ext t
    rw [ZFSet.mem_insert_iff, show t ∈ u ↔ _ from ZFSet.mem_inter]
    refine ⟨fun h ↦ h.elim (fun e ↦ e.symm ▸ hiv) And.left, fun h ↦ ?_⟩
    exact (ZFSet.mem_insert_iff.mp (hs h)).imp_right fun h' ↦ ⟨h, h'⟩
  rw [← he] at hn hv
  unfold SafeSupport at hn
  push Not at hn
  obtain ⟨f, hf, hl, hc, hn⟩ := hn
  exact ⟨u, hu, f, hf, hl, hc, T.obstructs D hr hd hi hb hu hv hl
    fun ⟨γ, hγ, h⟩ ↦ hn γ hγ h⟩

end SpaceData

end TopologyByExample.Forcing.ENS
