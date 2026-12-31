/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Splitting.OneSidedMix
public import TopologyByExample.Forcing.CompactPoints.Schedule

/-!
# Interleaving Q-set codes with compact point stages

The stages with tasks include the stages where a set has to be coded and also
arbitrarily late stages without a set to code. This gives room for a further
arbitrary iterand besides the iterand at stages with the empty value.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration BoundedQSet
open PartitionForcing (small_empty small_pair small_trans)

variable {M : CTM.{u}} {b : ZFSet.{u}}
    {C A R : CSIterSpec M (aleph2In M.carrier)}

/-- Reserve the tasks that are not codes for `A`. -/
abbrev codeStages (hb : b ∈ M.carrier) (C A : CSIterSpec M (aleph2In M.carrier)) :=
  mix C A (PartitionQSet.codes_mem hb)

/-- Both `A` and `R` still occur cofinally. This is the case of `A`. -/
theorem IsPointBook.cofinally_uncoded {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hB : IsPointBook M b) (hb : b ∈ M.carrier) (hA : Supplies A Φ) :
    Cofinally (mix (codeStages hb C A) R (tasks_mem hb)) Φ := by
  intro α hα
  have hs : tag ∈ PartitionForcing.Small M.carrier :=
    small_trans (small_pair small_empty small_empty) (ZFSet.mem_pair.mpr (.inl rfl))
  let x := ZFSet.pair tag.{u} tag
  have hu {y} (hy : y ∈ x) : tag ∈ y := by
    obtain rfl | rfl := ZFSet.mem_pair.mp hy
    · exact ZFSet.mem_singleton.mpr rfl
    · exact ZFSet.mem_insert _ _
  have hn : x ≠ ∅ := by
    have h : ({tag.{u}} : ZFSet.{u}) ∈ x := ZFSet.mem_pair.mpr (.inl rfl)
    exact fun he ↦ ZFSet.notMem_empty _ (he ▸ h)
  obtain ⟨β, hβ, hαβ, _, hx⟩ := hB.late x (small_pair hs hs) α hα
  have hf := isFunction_of_isFunc hB.func
  have ht := (mem_tasks hf hβ hx).mpr ⟨hn, fun h ↦ ZFSet.mem_irrefl _ (hu h)⟩
  have hc : β ∉ PartitionQSet.codes M b := fun h ↦
    ZFSet.notMem_empty _ (hu ((PartitionQSet.mem_codes hf hβ hx).mp h).1)
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦
    ((SameStage.mix_left _ ht).trans (.mix_right _ hc)).stage hA hβ hK⟩

/-- Every small set to be coded is dealt with at arbitrarily late stages. -/
theorem IsPointBook.codesOccur_interleave (hB : IsPointBook M b) (hb : b ∈ M.carrier)
    (D : Ground M.carrier) :
    OneSidedCoding.CodesOccur D hb
      (mix (codeStages hb (OneSidedCoding.taskSpec D hb) A) R (tasks_mem hb)) := by
  intro x hx h0 h1 α hα
  obtain ⟨β, hβ, hαβ, -, hx'⟩ := hB.late x hx α hα
  have hf := isFunction_of_isFunc hB.func
  have ht := (mem_tasks hf hβ hx').mpr ⟨fun he ↦ ZFSet.notMem_empty _ (he ▸ h0), h1⟩
  have hc := (PartitionQSet.mem_codes hf hβ hx').mpr ⟨h0, h1⟩
  exact ⟨β, hβ, hαβ, hx', fun _ hK _ hH ↦ OneSidedCoding.exists_generic_of_eq
    ((OneSidedCoding.taskData D).eval_of_sameStage hb
      ((SameStage.mix_left _ ht).trans (.mix_left _ hc)) hβ hK) hH⟩

end TopologyByExample.Forcing.CompactPoints
