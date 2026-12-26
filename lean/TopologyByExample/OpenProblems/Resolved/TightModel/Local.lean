/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Inspect

/-!
# Reducing the forcing proof to the positive traces and the rows

The promise part of the proof is uniform over all reading tables.
Only the tests for smallness on individual branches still depend on
the particular ideal.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

variable {K L h Y Z θ γ : ZFSet.{u}}
variable {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Positive tests on a countable level, with a final insertion Y. -/
structure TraceTests (K L h Z Y γ : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The inserted set is countable. -/
  count : IsCountableIn V Y
  /-- Only positive points are inserted. -/
  sub : Y ⊆ D.X
  /-- Internal branch tests. -/
  formula : Definable2 V P
  /-- Control of one branch by one restriction. -/
  protect : ∀ p ∈ side D.forcing K, ∀ t ∈ level D.T γ, ∃ z ∈ Z, ∀ q ∈ V,
    q ⊆ K ∪ L → both h p ⊆ q → Avoid (both h p) q z → P t q
  /-- Control on each branch gives smallness of the trace after insertion. -/
  small : ∀ z ∈ V, IsCountableIn V z →
    (∀ x ∈ z, x ∈ D.X → ∀ t ∈ level D.T γ, ∃ b ∈ bounds V K L Z, z ⊆ b ∧ P t b) →
    ∀ x ∈ z ∪ Y, x ∈ D.X → D.small x (z ∪ Y)

namespace Supply

variable {D} (H : D.Supply θ K L h Z Y)

include H

/-- Inspecting every node of the second level suffices for admission. -/
theorem finish (hγ : γ ∈ aleph1In V) (A : D.TraceTests K L h Z Y γ P)
    (hv : z ∈ V) (hc : IsCountableIn V z) (hs : z ⊆ D.forcing.base)
    (hg : Guarded (bounds V K L Z) (level D.T γ) (D.Check Y P) z) :
    z ∪ Y ∈ D.forcing.poset.P := by
  refine D.forcing.mem_conds.mpr ⟨union_mem hv H.mem, ?_,
    isCountableIn_union hv H.mem hc A.count, ?_⟩
  · intro x hx
    exact (ZFSet.mem_union.mp hx).elim (fun h ↦ hs h)
      (fun h ↦ ZFSet.mem_union.mpr (.inl (A.sub h)))
  intro x hx
  by_cases h : x ∈ D.X
  · refine (D.positive h).mpr (A.small z hv hc ?_ x hx h)
    intro y hy hyx t ht
    obtain ⟨b, hb, hzb, ht'⟩ := hg y hy t ht
    exact ⟨b, hb, hzb, D.check_pos hyx ht'⟩
  have hxz : x ∈ z := (ZFSet.mem_union.mp hx).resolve_right fun h' ↦ h (A.sub h')
  obtain ⟨t, ht⟩ := level_nonempty D.tree H.souslin hγ
  obtain ⟨q, -, -, hq⟩ := hg x hxz t ht
  obtain ⟨b, hb, u, hu, f, hf, a, ha, rfl, hl, -⟩ :=
    hq.resolve_left fun h' ↦ h h'.1
  exact D.issued.mpr ⟨hb, hu, hf, ha, hl, D.live_limit H.souslin hγ hg hxz⟩

/-- Derive the inspection schedule for any sufficiently high choice of
the second countable level. -/
theorem tests (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In V)
    (ha : ∀ γ ∈ aleph1In V, δ ⊆ γ → ∃ P, D.TraceTests K L h Z Y γ P) :
    ∃ W R, LocalTests D.forcing K L h Z Y W R := by
  obtain ⟨α, hα, h⟩ := H.uniform
  obtain ⟨γ, hγ, hδγ, hαγ⟩ : ∃ γ ∈ aleph1In V, δ ⊆ γ ∧ α ⊆ γ := by
    rcases (isOrdinal_aleph1In.mem hδ).mem_trichotomous
      (isOrdinal_aleph1In.mem hα) with h | rfl | h
    · exact ⟨α, hα, (isOrdinal_aleph1In.mem hα).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨δ, hδ, fun _ h ↦ h, fun _ h ↦ h⟩
    exact ⟨δ, hδ, fun _ h ↦ h, (isOrdinal_aleph1In.mem hδ).isTransitive _ h⟩
  obtain ⟨P, A⟩ := ha _ hγ hδγ
  refine ⟨level D.T γ, D.Check Y P, level_mem D.tree hγ, level_count D.tree H.souslin hγ,
    level_nonempty D.tree H.souslin hγ, D.check_def H.mem A.formula, ?_,
    fun _ ↦ H.finish hγ A⟩
  intro p hp x hx t ht
  by_cases hpos : x ∈ D.X
  · obtain ⟨z, hz, hv⟩ := A.protect p hp t ht
    exact ⟨z, hz, fun q hq hs he ht ↦ .inl ⟨hpos, hv q hq hs he ht⟩⟩
  obtain ⟨ht', hd⟩ := ZFSet.mem_sep.mp ht
  exact D.protect_ticket H.limits hp hpos (h p hp x hx t ht' (hd.symm ▸ hαγ)) P

end Supply

/-- The single-step criterion for preserving the tree and the
isomorphism condition. -/
theorem preserves
    (H : ∀ θ K L h, IsoPair V θ K L h → powersetIn V D.forcing.poset.P ∈ heredCardLtIn V θ →
      D.forcing.poset.P ∈ K → D.forcing.poset.le ∈ K → apply h D.forcing.poset.P =
      D.forcing.poset.P → apply h D.forcing.poset.le = D.forcing.poset.le →
      ∃ Z, D.Reads θ K L h Z ∧ D.Supply θ K L h Z ∅ ∧
        ∀ γ ∈ aleph1In V, PPointLimit.Model.height V K ⊆ γ →
          ∃ P, D.TraceTests K L h Z ∅ γ P) :
    Preserves D.forcing D.T := by
  apply D.preserves_of_reads
  intro θ K L h hi hp hP hl hfix hfl
  obtain ⟨Z, C, H, ha⟩ := H θ K L h hi hp hP hl hfix hfl
  obtain ⟨W, R, ht⟩ := H.tests _ hi.model₁.height_mem ha
  exact ⟨Z, W, R, C, ht⟩

end Table

end TopologyByExample.Forcing.TreePromises
