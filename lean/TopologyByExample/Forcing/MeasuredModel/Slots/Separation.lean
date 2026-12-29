/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Escape.Separation
public import TopologyByExample.Forcing.MeasuredModel.Slots.Ground
public import TopologyByExample.Forcing.MeasuredQSet.Arith

/-!
# Recognising individual members of any finite set of promises

The test table is independent of the family. It compares a given string to the string
encoded in the last reserved digit. One long enough prefix isolates a chosen real among
any finite collection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open RandomGuess TransitiveModel Encodable CreatureQSet MeasuredQSet PartitionTight Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

private theorem exists_tests (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ P ∈ V, ∀ (c : Str) (q v : ℕ),
      ZFSet.pair (zfNat (encode c)) (ZFSet.pair (zfNat q) (zfNat v)) ∈ P ↔
        Matches c (digit q v (q + 1)) := by
  have hA := arithClosed_reals (V := V)
  obtain ⟨P, hP, hp⟩ := MeasuredQSet.exists_rel (M := V)
    (R := fun n q v ↦ ∃ c : Str, encode c = n ∧ Matches c (digit q v (q + 1))) (by
      simp only [Matches, digit]
      arith hA [primrec_radix, Primrec.nat_div, Primrec.nat_mod, Num.primrec_pow])
  exact ⟨P, hP, fun c q v ↦ (hp _ _ _).trans
    ⟨fun ⟨_, he, hm⟩ ↦ encode_injective he ▸ hm, fun hm ↦ ⟨_, rfl, hm⟩⟩⟩

/-- **Finite separation for the measured family.** This is the hypothesis for preserving
escape at each coding stage. -/
theorem Ground.separated (h : Ground V ι r U) {D : Params V} (hx : D.x = functions V U) :
    ∃ P ∈ V, D.Separated P := by
  obtain ⟨P, hP, hp⟩ := exists_tests V
  refine ⟨P, hP, fun a ha hf α hα ↦ ?_⟩
  have hd (β) (hβ : β ∈ a) : ∀ᶠ n in atTop,
      Pre (row (U β) 3) (seg (pt (row (U α) 3)) n) ↔ α = β := by
    by_cases he : α = β
    · subst β
      exact .of_forall fun n ↦ by simp [pre_iff]
    exact (eventually_not_pre (h.distinct (ha hα) (ha hβ) he)).mono fun _ hn ↦
      iff_of_false hn he
  obtain ⟨n, hn⟩ := (hf.eventually_all.mpr hd).exists
  let c := seg (pt (row (U α) 3)) n
  refine ⟨_, zfNat_mem_omega (encode c), eventually_atTop.mp (hf.eventually_all.mpr ?_)⟩
  intro β hβ
  have hβ' := ha hβ
  filter_upwards [eventually_matches c (row (U β) 3), h.identifies hβ'] with q hm hi
  have hqx := (Params.pair_mem_x (D := D) (j := q) hβ').mpr rfl
  rw [hx, mem_functions] at hqx
  obtain ⟨-, v, hv, he⟩ := hqx
  obtain rfl := zfNat_injective he
  rw [hp, hi _ hv]
  exact hm.trans (hn β hβ)

end TopologyByExample.Forcing.MeasuredModel.Slots
