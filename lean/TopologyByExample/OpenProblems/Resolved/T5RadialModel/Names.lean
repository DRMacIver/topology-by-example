/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Internal.NamePools
public import TopologyByExample.Forcing.Iteration.UniformForces
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Choices
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Maximum

/-!
# Uniformly specified iterands with existentially chosen parameters

A single formula may describe many possible orders. We choose names for
a carrier and an order together, allowing such data as ordinal labellings
and maximal families to vary with the preceding generic filter. The
choice is made before forcing with the selected order.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Order in variable zero and carrier in variable one. -/
def assignment (C L : ZFSet.{u}) := envCons L (envCons C (fun _ ↦ ∅))

/-- A specification by a formula, with the empty set as the largest condition. -/
structure Presentation (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) where
  /-- One formula for all models. -/
  formula : ZFFormula
  /-- The presentation always exists. -/
  available : ∀ N : CTM.{u}, ∃ C ∈ N.carrier, ∃ L ∈ N.carrier,
    Realize N.carrier formula (assignment C L)
  /-- Every presentation describes an order with the desired property. -/
  sound : ∀ (N : CTM.{u}) (C L : ZFSet.{u}), C ∈ N.carrier → L ∈ N.carrier →
    Realize N.carrier formula (assignment C L) → ∃ Q : ForcingPoset N.carrier,
      Q.P = C ∧ Q.le = L ∧ Q.one = ∅ ∧ Φ N Q

/-- The full name pool for a carrier has a definable graph with variable forcing. -/
theorem def_nice (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable3 V fun P σ B ↦ B = niceNamePool V P σ := by
  have hn : Definable2 V IsName := DefinablePred.isName 0 1
  have hd : Definable3 V fun P σ B ↦ ∃ S ∈ V, ∃ T ∈ V, (σ ∈ S ∧ ∀ x ∈ S, x = σ) ∧
      T = tc S ∧ ∀ τ ∈ V, (τ ∈ B ↔ IsName P τ ∧
        ∀ z ∈ τ, ∃ a ∈ T, ∃ b ∈ P, z = ZFSet.pair a b) := by
    zfdef [hn, definable2_tc (M := V)]
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨S, _, _, _, ⟨hs, hu⟩, rfl, hh⟩
    have he : S = {ρ 1} := ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_singleton.mpr (hu x hx),
      fun hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ hs⟩
    subst S
    refine ZFSet.ext fun τ ↦ ?_
    rw [mem_niceNamePool (hρ 0) (hρ 1)]
    constructor
    · intro h
      have ht := trans (hρ 2) h
      obtain ⟨hn', hb⟩ := (hh τ ht).mp h
      exact ⟨ht, fun z hz ↦ ZFSet.mem_prod.mpr (hb z hz), hn'⟩
    exact fun ⟨ht, hb, hn'⟩ ↦ (hh τ ht).mpr ⟨hn', fun _ hz ↦ ZFSet.mem_prod.mp (hb hz)⟩
  intro he
  have hs := singleton_mem (hρ 1)
  refine ⟨_, hs, _, tc_mem hs, ⟨ZFSet.mem_singleton.mpr rfl, fun _ h ↦ ZFSet.mem_singleton.mp h⟩,
    rfl, fun τ ht ↦ ?_⟩
  change ρ 2 = _ at he
  rw [he, mem_niceNamePool (hρ 0) (hρ 1)]
  exact ⟨fun ⟨_, hb, hn'⟩ ↦ ⟨hn', fun _ hz ↦ ZFSet.mem_prod.mp (hb hz)⟩,
    fun ⟨hn', hb⟩ ↦ ⟨ht, fun z hz ↦ ZFSet.mem_prod.mpr (hb z hz), hn'⟩⟩

/-- A stage record contains the name pool, carrier name and order name. -/
def record (B σ τ : ZFSet.{u}) := ZFSet.pair B (ZFSet.pair σ τ)

/-- A valid record relative to a forcing carrier P and order L. -/
def Valid (V : Set ZFSet.{u}) [TransitiveModel V] (φ : ZFFormula) (P L y : ZFSet.{u}) : Prop :=
  ∃ σ ∈ V, ∃ τ ∈ V, ∃ B ∈ V, y = record B σ τ ∧ B = niceNamePool V P σ ∧
    IsName P σ ∧ IsName P τ ∧ UniformForces V P L φ ∅ (assignment σ τ)

/-- The variable-forcing test needed to choose names. -/
theorem def_valid (φ : ZFFormula) : Definable3 V (Valid V φ) := by
  have hn : Definable2 V IsName := DefinablePred.isName 0 1
  have hu : DefinablePred V fun ρ ↦
      UniformForces V (ρ 3) (ρ 4) φ ∅ (assignment (ρ 2) (ρ 1)) := by
    have h := DefinablePred.uniformForces (M := V) φ 4 5 0
      (fun | 0 => 2 | 1 => 3 | _ => 0)
    have hd : DefinablePred V fun ρ ↦ UniformForces V (ρ 4) (ρ 5) φ (ρ 0)
        (envCons (ρ 2) (envCons (ρ 3) (fun _ ↦ ρ 0))) := by
      refine h.of_iff fun ρ _ ↦ ?_
      apply Iff.of_eq
      apply congrArg
      funext i
      rcases i with _ | _ | i <;> rfl
    refine (DefinablePred.ex ((DefinablePred.eq' (.var 0) (.const (empty_mem V))).and hd)).of_iff
      fun ρ _ ↦ ?_
    exact ⟨fun ⟨_, _, he, h'⟩ ↦ by subst_vars; exact h', fun h' ↦ ⟨∅, empty_mem V, rfl, h'⟩⟩
  unfold Valid record
  zfdef [hn, def_nice V, hu]

variable {M : CTM.{u}} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- Two uses of the maximum principle choose a carrier and then a compatible order. -/
theorem Presentation.valid (D : Presentation Φ) (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
    ∃ y ∈ M.carrier, Valid M.carrier D.formula P.P P.le y := by
  have hm (i : ℕ) : (fun _ ↦ (∅ : ZFSet.{u})) i ∈ M.carrier := empty_mem _
  have hn (i : ℕ) : IsName P.P ((fun _ ↦ ∅) i) := isName_empty _
  have h : Forces P (.ex (.ex D.formula)) P.one (fun _ ↦ ∅) := by
    refine (forces_iff_forall_generic M P _ P.one_mem_P hm hn).mpr fun G hG _ ↦ ?_
    have he : val G ∘ (fun _ : ℕ ↦ ∅) = (fun _ ↦ ∅) := funext fun _ ↦ val_empty G
    rw [he, realize_ex]
    exact D.available (M.extend P hG)
  obtain ⟨σ, hσ, hσn, hσf⟩ := maximum hm hn h
  have hm' (i : ℕ) : envCons σ (fun _ ↦ ∅) i ∈ M.carrier := by
    cases i
    exacts [hσ, empty_mem _]
  have hn' (i : ℕ) : IsName P.P (envCons σ (fun _ ↦ ∅) i) := by
    cases i
    exacts [hσn, isName_empty _]
  obtain ⟨τ, hτ, hτn, hτf⟩ := maximum hm' hn' hσf
  have ha (i : ℕ) : assignment σ τ i ∈ M.carrier := by
    cases i
    exacts [hτ, hm' _]
  have hb := niceNamePool_mem P.P_mem hσ
  refine ⟨_, pair_mem hb (pair_mem hσ hτ), _, hσ, _, hτ, _, hb, rfl, rfl, hσn, hτn,
    (uniformForces_iff_forces P _ (empty_mem _) ha).mpr ?_⟩
  rw [← ho]
  exact hτf

end TopologyByExample.Forcing.StageChoice
