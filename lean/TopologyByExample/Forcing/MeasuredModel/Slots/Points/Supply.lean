/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Ground
public import TopologyByExample.Forcing.TestSystems.Supply
public import TopologyByExample.Forcing.MeasuredModel.Coded
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Supplying point tests for the digits throughout an iteration

Use the ground value tests once, at the height of a countable elementary submodel,
to obtain a point avoiding all narrow lists in that submodel. The iteration only
needs the preservation theorem for point tests at the fixed lengths `Num.k`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess CreatureQSet
open PointKept SuppliedRates Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {κ β l r ι z₀ : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {S : CSIterSpec M κ} {G : Set ZFSet.{u}}

private theorem uar_hits : UAr V fun _ A a ↦ Hits (digitPoint A) a := by
  have ht : UAr V fun _ A (a : ℕ) ↦ ∃ s : Str, (∃ t : List Str, encode t = a ∧ s ∈ t) ∧
      ∀ i : ℕ, i < s.length → (s[i]? = some true ↔ DigitBit A i) := by
    uarith [uar_digitBit]
  exact ht.of_iff fun _ A _ ↦ exists_congr fun s ↦ and_congr Iff.rfl
    (pre_iff (Y := {i | DigitBit A i}) (c := s))

/-- The family of point systems has a code in the ground model. -/
theorem Ground.exists_pointCodes (h : Ground V ι r U) : ∃ F ∈ V, ∀ b s k,
    ZFSet.pair b (ZFSet.pair s k) ∈ F ↔
      ∃ T ∈ pointSystems V U, b = T.bad ∧ s = T.hit ∧ k = T.K := by
  obtain ⟨P, hP, hPb⟩ := uar_hits (V := V)
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have h0 := empty_mem V
  have hp := powersetIn_mem hω
  have hr := h.mem
  have hF := pairSep_mem (P := fun b _ ↦ ∃ δ ∈ aleph1In V, ∃ w ∈ powersetIn V ZFSet.omega,
    ZFSet.pair δ w ∈ r ∧ ∀ n ∈ ZFSet.omega.{u}, n ∈ b ↔ P w w n) (by zfdef [hP]) hp
    (singleton_mem (TransitiveModel.pair_mem h0 h0))
  refine ⟨_, hF, fun b s k ↦ pair_mem_pairSep.trans ⟨?_, ?_⟩⟩
  · rintro ⟨hb, he, δ, hδ, w, _, hwr, hn⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp he)
    refine ⟨_, ⟨δ, hδ, rfl⟩, ?_, rfl, rfl⟩
    obtain ⟨hU, hw'⟩ := h.real δ hδ
    obtain rfl : natSet (U δ) = w := hw' ▸ apply_eq_of_mem (isFunction_of_isFunc h.func) hwr
    have hbω := ((mem_powersetIn hω).mp hb).2
    ext z
    constructor
    · intro hz
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hbω hz)
      obtain ⟨a, ha, hb⟩ := (hPb _ _ hU hU n).mp ((hn _ (zfNat_mem_omega n)).mp hz)
      obtain rfl : n = a := by simpa using ha
      exact zfNat_mem_natSet.mpr hb
    · intro hz
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
      exact (hn _ (zfNat_mem_omega n)).mpr
        ((hPb _ _ hU hU n).mpr ⟨n, by simp, zfNat_mem_natSet.mp hz⟩)
  · rintro ⟨_, ⟨δ, hδ, rfl⟩, rfl, rfl, rfl⟩
    obtain ⟨hU, hw⟩ := h.real δ hδ
    refine ⟨(mem_powersetIn hω).mpr ⟨(isIn_pointSystem (h.digitPoint_mem hδ)).bad,
      natSet_subset _⟩, ZFSet.mem_singleton.mpr rfl, δ, hδ, natSet (U δ),
      hw ▸ apply_mem_codomain h.func hδ, ?_, fun n hn ↦ ?_⟩
    · rw [← hw]
      exact pair_apply_mem (isFunction_of_isFunc h.func) ((dom_eq_of_isFunc h.func).symm ▸ hδ)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine zfNat_mem_natSet.trans (Iff.trans ?_ (hPb _ _ hU hU n).symm)
      simp

/-- Each sufficiently closed submodel is good for the point at its height. -/
theorem Ground.exists_pointFamily (h : Ground M.carrier ι r U) :
    ∃ F a₀ z₁, Family M (pointSystems M.carrier U) (pointSystem (digitPoint (U ∅)))
      (rates Num.k) F inclusions codedIndices a₀ z₁ := by
  obtain ⟨F, hF, hc⟩ := h.exists_pointCodes
  obtain ⟨z₁, hz₁, hN⟩ := h.toIsBase.exists_param ∅ (empty_mem _)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
    isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero omega_mem_aleph1In
  refine ⟨F, zfNat (encode ([] : List Str)), z₁,
    { set_mem := hF
      coded := hc
      eq := by rintro _ ⟨_, _, rfl⟩; rfl
      isIn := by
        rintro _ ⟨δ, hδ, rfl⟩
        exact isIn_pointSystem (h.digitPoint_mem hδ)
      isIn' := isIn_pointSystem (h.digitPoint_mem h0)
      rates_mem := rates_mem (by arith arithClosed_reals [Num.primrec_k'])
      up_mem := inclusions_mem
      index_mem := codedIndices_mem
      merges := by
        rintro _ ⟨_, _, rfl⟩
        exact ⟨fun _ _ ↦ notMem_bad_of_inclusion, mergesR_pointSystem⟩
      test_mem := zfNat_mem_natSet.mpr ⟨_, rfl⟩
      test_small := ⟨_, mem_rates.mpr ⟨0, rfl⟩, fun _ ↦ mem_rate.mpr isTest_nil⟩
      param_mem := hz₁
      good := fun θ N hm hz ↦ ?_ }⟩
  obtain ⟨ha, h0N, -, -, -, -, hg⟩ := hN θ N hm hz
  obtain ⟨_, hr, -⟩ := h.records _ hm.height_mem
  have hA := ha.arithClosed
  refine ⟨_, ⟨_, hm.height_mem, rfl⟩, ⟨?_, h0N, h0N, h0N, h0N⟩,
    (goodR_iff_covers ha (ar_isTest_of hA (by arith hA [Num.primrec_k']))).mpr
      (hr.covers_digitPoint hA (MeasuredQSet.free_of_goodR ha hg))⟩
  exact natSet_mem (by simp only [Set.mem_ofPred_eq]; arith hA)

/-- **Good submodels for digit points at every stage of the iteration.** -/
theorem suppliedR_points (h : Ground M.carrier ι r U) (hprop : CSIterAllProper M S)
    (hz₀ : z₀ ∈ M.carrier) (hl : l ∈ M.carrier)
    (hreg : ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (csIterPoset M S hβ) G),
      IsRegularCardinalIn (M.extend _ hG).carrier l)
    (hstep : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
        ∀ δ ∈ aleph1In M.carrier, OneStepR (M.extend _ hK) (pointSystem (digitPoint (U δ)))
          (rates Num.k) ((csIterStageQ M S hγ).eval hK)
            (ZFSet.pair z₀ (heredCardLtIn (M.extend _ hK).carrier l)))
    (hβ : β ∈ insert κ κ) (hG : IsGeneric (csIterPoset M S hβ) G) :
    SuppliedR (M.extend _ hG).carrier (pointSystems M.carrier U) (rates Num.k) := by
  obtain ⟨_, _, _, hf⟩ := h.exists_pointFamily
  refine suppliedR_iterate hf hprop hz₀ hl (fun _ _ K hK ↦ (hreg _ _ K hK).1)
    (fun γ hγ K hK _ ↦ ?_) hβ hG
  rintro _ ⟨δ, hδ, rfl⟩
  exact hstep γ hγ K hK δ hδ

end TopologyByExample.Forcing.MeasuredModel.Slots
