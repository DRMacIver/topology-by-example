/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Matrix
public import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A permutation table on finite functions

Fix the stages on which to use each of two actions. This determines the action on
all finite functions before any order has been imposed on them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel

local notation "ω" => ZFSet.omega

/-- Use `ρ` at stages in `J` and `σ` at the other stages. -/
@[expose] def slot (J ρ σ β : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if β ∈ J then ρ else σ

theorem slot_in {J β : ZFSet.{u}} (h : β ∈ J) (ρ σ : ZFSet.{u}) : slot J ρ σ β = ρ := by
  unfold slot
  exact ite_eq_left h

theorem slot_out {J β : ZFSet.{u}} (h : β ∉ J) (ρ σ : ZFSet.{u}) : slot J ρ σ β = σ := by
  unfold slot
  exact ite_eq_right h

/-- The coordinate permutations and the map they induce on conditions. -/
structure Table (V : Set ZFSet.{u}) [TransitiveModel V] (μ : ZFSet.{u} → ZFSet.{u})
    (A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  perms : ∀ β, Perm (aleph1In V) (finSubsetsIn V ω) (μ β)
  map : ∀ g ∈ finSubsetsIn V ω, ∀ p ∈ fsDomain V (aleph2In V),
    apply (apply A g) p ∈ fsDomain V (aleph2In V) ∧
    dom (apply (apply A g) p) = dom p ∧ ∀ β ∈ dom p,
      apply (apply (apply A g) p) β = apply (apply (μ β) g) (apply p β)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J ρ σ g p : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V
local notation "Γ" => finSubsetsIn V ω

private def Value (J ρ σ g p β i : ZFSet.{u}) : Prop :=
  (β ∈ J → i = apply (apply ρ g) (apply p β)) ∧
    (β ∉ J → i = apply (apply σ g) (apply p β))

private theorem value_iff {β i : ZFSet.{u}} :
    Value J ρ σ g p β i ↔ i = apply (apply (slot J ρ σ β) g) (apply p β) := by
  by_cases h : β ∈ J
  · simp [Value, slot_in h, h]
  simp [Value, slot_out h, h]

private theorem exists_map (hJ : J ∈ V) (hρ : ρ ∈ V) (hσ : σ ∈ V)
    (h : ∀ β, Perm W Γ (slot J ρ σ β)) (hg : g ∈ Γ) (hp : p ∈ fsDomain V κ) :
    ∃ q ∈ fsDomain V κ, dom q = dom p ∧ ∀ β ∈ dom p, Value J ρ σ g p β (apply q β) := by
  obtain ⟨hm, hs, hf, hfin⟩ := (mem_fsDomain aleph2In_mem).mp hp
  have hval (β) (h : β ∈ dom p) := ZFSet.pair_mem_prod.mp (hs (pair_apply_mem hf h))
  have hg' := mem_of_mem_finSubsetsIn omega_mem hg
  have hd : Definable2 V (Value J ρ σ g p) := by unfold Value; zfdef
  obtain ⟨q, hq, hqf, hq'⟩ := exists_selector_of_definable (dom_mem hm) aleph1In_mem hd
    fun β hβ ↦ ⟨_, (h β).mem hg (hval β hβ).2, value_iff.mpr rfl⟩
  have he := dom_eq_of_isFunc hqf
  refine ⟨q, (mem_fsDomain aleph2In_mem).mpr ⟨hq, ?_, isFunction_of_isFunc hqf,
    he.symm ▸ hfin⟩, he, hq'⟩
  intro x hx
  obtain ⟨β, hβ, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hqf.1 hx)
  exact ZFSet.pair_mem_prod.mpr ⟨(hval β hβ).1, hi⟩

theorem exists_table (hJ : J ∈ V) (hρ : ρ ∈ V) (hσ : σ ∈ V) (hp : Perm W Γ ρ)
    (hq : Perm W Γ σ) : ∃ A, Table V (slot J ρ σ) A := by
  have h (β : ZFSet.{u}) : Perm W Γ (slot J ρ σ β) := by
    by_cases hb : β ∈ J
    · rwa [slot_in hb]
    rwa [slot_out hb]
  have hd : Definable3 V fun g p q ↦ dom q = dom p ∧
      ∀ β ∈ dom p, Value J ρ σ g p β (apply q β) := by unfold Value; zfdef
  obtain ⟨A, ha, hA⟩ := matrix (finSubsetsIn_mem omega_mem) (fsDomain_mem aleph2In_mem) hd
    fun _ hg _ hp ↦ exists_map hJ hρ hσ h hg hp
  refine ⟨A, ha, h, fun g hg p hp ↦ ⟨apply_mem_codomain (hA _ hg).1 hp, ?_⟩⟩
  obtain ⟨hs, hv⟩ := (hA _ hg).2 _ hp
  exact ⟨hs, fun _ hb ↦ value_iff.mp (hv _ hb)⟩

end TopologyByExample.Forcing.DiagonalQ
