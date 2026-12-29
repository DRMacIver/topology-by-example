/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderPoints.Interleave
public import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.CompactPoints.Preserve

/-!
# The first free stages of the point construction

Use the first two unreserved positions of each block for the chosen iterand. The
preceding five stages are totally proper. Thus the model at the first free stage has
the same functions and sequences of sets of natural numbers as the model at the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect FarRelationRows FarQSetRows
open BoundedQSet (tasks_mem)
open PointProduct (noSequences_of_totallyProper)

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {b : ZFSet.{u}} {hb : b ∈ M.carrier}
  {C R A : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
  (hB : IsPointBook M b)
  (hc : ∀ β ∈ aleph2In M.carrier, β ∈ offsets M 5 ∨ β ∈ offsets M 6 → ZFSet.pair β ∅ ∈ b)

include hB hc

/-- The first two unreserved positions carry the chosen iterand. -/
theorem sameStage_of_clear {i : ℕ} (hi : i = 5 ∨ i = 6) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (ho : ∀ k, β ∈ offsets M k ↔ i = k) :
    SameStage (interleave B hb C R) R β := by
  have he := hc β hβ (hi.imp (ho 5).mpr (ho 6).mpr)
  have hf (k : ℕ) (hk : k < 5) : β ∉ offsets M k := fun h ↦ by
    have := (ho k).mp h
    omega
  have hfree : IsFree M β :=
    ⟨⟨hf 0 (by decide), hf 1 (by decide), hf 2 (by decide)⟩, hf 3 (by decide), hf 4 (by decide)⟩
  exact (SameStage.mix_right _ (hB.isClearBook.notMem_tasks β hβ _ he (.inl rfl))).trans
    (.mix_left _ (ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hβ, hfree⟩, he⟩))

/-- Either of the first two free positions can be used to witness cofinal occurrence. -/
theorem cofinally_of_clear {i : ℕ} (hi : i = 5 ∨ i = 6)
    (h : ∀ β ∈ aleph2In M.carrier, (∀ k, β ∈ offsets M k ↔ i = k) → SameStage R A β)
    (hA : Supplies A Φ) : Cofinally (interleave B hb C R) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, ho, -⟩ := exists_offset hα i
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦
    ((sameStage_of_clear hB hc hi hβ ho).trans (h β hβ ho)).stage hA hβ hK⟩

/-- The first unreserved stage follows the limit before any sequences of reals are added. -/
theorem afterLimits_of_clear {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (interleave B hb C R)) G)
    (h : ∀ β ∈ aleph2In M.carrier, (∀ k, β ∈ offsets M k ↔ 5 = k) → SameStage R A β)
    (hA : Supplies A Φ) :
    AfterLimits hG Φ := by
  intro α hα hl
  have step (i : ℕ) (hi : i ≤ 5) : ∃ β, ∃ hβ : β ∈ aleph2In M.carrier,
      (∀ k, β ∈ offsets M k ↔ i = k) ∧ (stage hG hα).carrier ⊆ (stage hG hβ).carrier ∧
      powersetIn (stage hG hβ).carrier ZFSet.omega = powersetIn (stage hG hα).carrier ZFSet.omega ∧
      ∀ Z ∈ (stage hG hα).carrier, funsIn (stage hG hβ).carrier ZFSet.omega Z =
        funsIn (stage hG hα).carrier ZFSet.omega Z := by
    induction i with
    | zero => exact ⟨α, hα, offsets_limit hα hl, fun _ h ↦ h, rfl, fun _ _ ↦ rfl⟩
    | succ i ih =>
      obtain ⟨β, hβ, ho, hm, hr, hf⟩ := ih (Nat.le_of_lt hi)
      have hn : ¬ IsFree M β := by
        intro h
        have hi' : i < 5 := hi
        interval_cases i
        · exact h.1.1 ((ho 0).mpr rfl)
        · exact h.1.2.1 ((ho 1).mpr rfl)
        · exact h.1.2.2 ((ho 2).mpr rfl)
        · exact h.2.1 ((ho 3).mpr rfl)
        · exact h.2.2 ((ho 4).mpr rfl)
      have hs := insert_self_mem_aleph2In hβ
      have ht := (sameStage_of_not_isFree hb hB β hn).stage
        (isFiller_reserved isFiller_freeThirds).total hβ (generic_upTo hG hβ)
      obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
      have hm' := stage_mono hG hβ hs fun _ h ↦ ZFSet.mem_insert_of_mem _ h
      refine ⟨_, hs, offsets_succ hs ho, hm.trans hm', ?_, fun Z hZ ↦ ?_⟩
      · rw [CTM.eq_of_carrier_eq he]
        exact (reals_extend ht hH).trans hr
      rw [← hf Z hZ]
      ext f
      rw [mem_funsIn omega_mem (hm' (hm hZ)), mem_funsIn omega_mem (hm hZ)]
      exact ⟨fun ⟨h, h'⟩ ↦ ⟨noSequences_of_totallyProper ht H hH Z (hm hZ) f (he ▸ h) h', h'⟩,
        fun ⟨h, h'⟩ ↦ ⟨hm' h, h'⟩⟩
  obtain ⟨β, hβ, ho, hm, hr, hf⟩ := step 5 le_rfl
  refine ⟨β, hβ, hm, hf _ omega_mem, ?_, fun _ hK ↦
    ((sameStage_of_clear hB hc (.inl rfl) hβ ho).trans (h β hβ ho)).stage hA hβ hK⟩
  rw [hr, hf _ (powersetIn_mem omega_mem)]

end TopologyByExample.Forcing.CompactPoints
