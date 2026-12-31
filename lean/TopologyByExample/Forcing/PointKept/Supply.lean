/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Coded
public import TopologyByExample.Forcing.PointKept.Random
public import TopologyByExample.Forcing.RandomGuess.SystemCodes
public import TopologyByExample.Forcing.TestSystems.Supply
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.RandomGuess.Submodel

/-!
# A family of ground points for narrow tests

Start with the family used to pass sets of strings of finite weight. Forget all the tests
except narrow lists of strings. The resulting family can be iterated even if the original
tests would no longer be passed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess RandomGuess.IsGround
open CreatureQSet Encodable MeasuredModel

/-- The systems testing the points of the ground family. -/
@[expose] def systemsOf (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    Set TestSystem.{u} := {T | ∃ δ ∈ aleph1In V, T = pointSystem (ptY (U δ))}

/-- The lengths of strings used to test the points are arithmetical in every model. -/
theorem ar_lengths {𝒩 : Set (Set ℕ)} (h : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ ↦ Num.k p.1 = p.2 := by arith h [Num.primrec_k']

variable {M : CTM.{u}} {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- Every sufficiently closed countable elementary submodel omits the narrow tests
of some point of the family. All the data are in the ground model. -/
theorem exists_family (h : IsGround M.carrier ι r U) :
    ∃ F a₀ z₁, SuppliedRates.Family M (systemsOf M.carrier U) (pointSystem (ptY (U ∅)))
      (rates Num.k) F inclusions codedIndices a₀ z₁ := by
  have hω := omega_mem (M := M.carrier)
  have hR := powersetIn_mem hω
  have hRR := powersetIn_mem hR
  have ha := aleph1In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hz : ∅ ∈ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  obtain ⟨F, hF, hFc⟩ := h.exists_systemCodes
  obtain ⟨z₁, hz₁, hzg⟩ := h.exists_param ∅ h0
  let P := powersetIn M.carrier ZFSet.omega
  let F' := ZFSet.pairSep (fun b _ ↦ ∃ k ∈ aleph1In M.carrier, ∃ s ∈ powersetIn M.carrier P,
    ZFSet.pair b (ZFSet.pair s k) ∈ F) P {ZFSet.pair ∅ ∅}
  have hF' : F' ∈ M.carrier :=
    pairSep_mem (by zfdef) hR (singleton_mem (pair_mem h0 h0))
  refine ⟨F', zfNat (encode ([] : List Str)), z₁,
    { set_mem := hF'
      coded := fun b s k ↦ ?_
      eq := by rintro _ ⟨δ, hδ, rfl⟩; rfl
      isIn := by
        rintro _ ⟨δ, hδ, rfl⟩
        exact isIn_pointSystem (h.ptY_mem hδ)
      isIn' := isIn_pointSystem (h.ptY_mem hz)
      rates_mem := rates_mem (ar_lengths arithClosed_reals)
      up_mem := inclusions_mem
      index_mem := codedIndices_mem
      merges := by
        rintro _ ⟨δ, hδ, rfl⟩
        exact ⟨fun _ _ ↦ notMem_bad_of_inclusion, mergesR_pointSystem⟩
      test_mem := zfNat_mem_natSet.mpr ⟨_, rfl⟩
      test_small := ⟨_, mem_rates.mpr ⟨0, rfl⟩, fun _ ↦ mem_rate.mpr isTest_nil⟩
      param_mem := hz₁
      good := fun θ N hN hzN ↦ ?_ }⟩
  · refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨-, he, k', -, s', -, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp he)
      obtain ⟨_, ⟨δ, hδ, rfl⟩, hb, -, -⟩ := (hFc _ _ _).mp h1
      exact ⟨_, ⟨_, hδ, rfl⟩, hb, rfl, rfl⟩
    · rintro ⟨_, ⟨δ, hδ, rfl⟩, rfl, rfl, rfl⟩
      have hi := h.isIn ⟨δ, hδ, rfl⟩
      have hs : (sys M.carrier U δ).hit ⊆ P := by
        rw [sys, tests]
        dsimp only
        exact ZFSet.sep_subset
      exact ⟨(mem_powersetIn hω).mpr ⟨hi.bad, natSet_subset _⟩, ZFSet.mem_singleton.mpr rfl,
        δ, hδ, _, (mem_powersetIn hR).mpr ⟨hi.hit, hs⟩,
        (hFc _ _ _).mpr ⟨_, ⟨δ, hδ, rfl⟩, rfl, rfl, rfl⟩⟩
  · obtain ⟨hm, h0N, -, -, h1, h2⟩ := hzg θ N hN hzN
    have hA := hm.arithClosed
    refine ⟨_, ⟨_, hN.height_mem, rfl⟩, ⟨h1.A, h0N, h0N, h0N, h0N⟩,
      (goodR_iff_covers hm (ar_isTest_of hA (ar_lengths hA))).mpr ?_⟩
    exact covers_of_passes hA fun _ ↦ passes_of_good hm h1 h2

end TopologyByExample.Forcing.PointKept
