/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Model
public import TopologyByExample.Forcing.Principles.SmallHitting
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for the finite block principles

Use injections into members of ω for the size condition. Quantification
over subsets of ω of the model suffices because the condition itself
implies finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel PartitionForcing IndexedRows FormulaMeta TreePoset

/-- The size condition on a block is absolute. -/
theorem blocks_iff {V : Set ZFSet.{u}} [TransitiveModel V] {D : ZFSet.{u}} (hd : D ∈ V) :
    Blocks D ↔ ∀ a ∈ V, a ∈ D ↔ a ⊆ ZFSet.omega ∧ ∀ i ∈ a, HasInjectionIn V a i := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have e (a) (ha : a ∈ V) : (a ⊆ ZFSet.omega ∧ {x | x ∈ a}.Finite ∧
      ∀ i ∈ a, size a ≤ size i) ↔ a ⊆ ZFSet.omega ∧ ∀ i ∈ a, HasInjectionIn V a i := by
    refine ⟨fun ⟨hs, _, hb⟩ ↦ ⟨hs, fun i hi ↦ ?_⟩, fun ⟨hs, hb⟩ ↦ ?_⟩
    · exact (hasInjectionIn_iff_size ha (trans hw (hs hi))
        (finite_of_mem_omega (hs hi)).encard_lt_top.ne).mpr (hb _ hi)
    refine ⟨hs, ?_, fun i hi ↦ size_le_of_injection (hb i hi)⟩
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨i, hi⟩
    · simp
    exact Set.encard_lt_top_iff.mp ((size_le_of_injection (hb _ hi)).trans_lt
      (finite_of_mem_omega (hs hi)).encard_lt_top)
  refine ⟨fun h a ha ↦ (h a).trans (e a ha), fun h a ↦ ?_⟩
  constructor
  · exact fun ha ↦ (e a (trans hd ha)).mpr ((h a (trans hd ha)).mp ha)
  intro h'
  have ha := mem_of_mem_finSubsetsIn hw (mem_finSubsetsIn_of_finite hw h'.2.1 h'.1)
  exact (h a ha).mpr ((e a ha).mp h')

@[zf_formula]
theorem uniform_blocks : Uniform.{u} fun _ _ ρ ↦ Blocks (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ a ∈ V, a ∈ ρ 0 ↔
      a ⊆ ZFSet.omega ∧ ∀ i ∈ a, HasInjectionIn V a i := by uform_auto
  exact h.of_iff fun _ _ _ hρ ↦ (blocks_iff (hρ 0)).symm

private theorem uniform_small : Uniform.{u} fun V _ _ ↦ Small V := by
  simp only [Small, Joins, mem_decode, CatchesRows, Sequence, mem_rows, RowHitting.MeetsAll]
  uform_auto

private theorem uniform_bound : Uniform.{u} fun V _ _ ↦ Bound V := by
  unfold Bound Traps Captures
  uform_auto

/-- One closed formula expresses all three principles. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ Principles V :=
  HasSentence.of_uniform (by
    have h : Uniform.{0} fun V _ _ ↦ BoundingNumberEqAleph1In V := by
      unfold BoundingNumberEqAleph1In IsUnboundedIn
      uform_auto
    exact uniform_small.and (uniform_bound.and h.not))

end TopologyByExample.Forcing.LaverBlocks
