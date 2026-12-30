/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Sentence
public import TopologyByExample.Theorems.SchreierSelection

/-!
# Coding the finite blocks in the universe

The same membership relation represents the admissible sets on the
two sides. In particular it respects unions, tests for lower bounds and
injections into the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel UniverseCode MillerBridge Schreier Set Cardinal

variable {D : ZFSet.{0}} (h : Blocks D)

/-- The coding of the Schreier family in the full universe. -/
def family (h : Blocks D) : UniverseCode Block D where
  enc a := R.enc a.val
  inj := fun _ _ he ↦ Subtype.ext (R.inj he)
  mem_iff a := by
    have he := (blocks_iff (mem_univ D)).mp h a (mem_univ _)
    have hc (s : Set ℕ) :
        (∀ i ∈ R.enc s, HasInjectionIn U (R.enc s) i) ↔ ∀ n ∈ s, #s ≤ n := by
      refine nat.all_subset_iff.trans (forall_congr' fun n ↦ imp_congr_right fun _ ↦ ?_)
      change HasInjectionIn U (nat.subsetCode s) (zfNat n) ↔ _
      rw [hasInjectionIn_univ_iff, nat.card_subsetCode, zfNat_eq_toZFSet,
        Ordinal.card_toZFSet, Ordinal.card_nat]
    rw [he]
    constructor
    · rintro ⟨hs, hh⟩
      obtain ⟨s, rfl⟩ := (R.mem_iff a).mp (mem_powersetIn_univ.mpr hs)
      exact ⟨⟨s, (hc s).mp hh⟩, rfl⟩
    rintro ⟨s, rfl⟩
    exact ⟨nat.subsetCode_subset s.val, (hc _).mpr s.property⟩

theorem enc_union (a b : Set ℕ) : R.enc (a ∪ b) = R.enc a ∪ R.enc b := by
  ext i
  rw [ZFSet.mem_union]
  change i ∈ nat.subsetCode (a ∪ b) ↔ i ∈ nat.subsetCode a ∨ i ∈ nat.subsetCode b
  simp only [mem_subsetCode, Set.mem_union]
  grind

theorem above_iff (a : Block) (m : ℕ) :
    (∀ i ∈ (family h).enc a, nat.enc m ∈ i) ↔ Schreier.Above a m :=
  nat.all_subset_iff.trans (forall_congr' fun _ ↦ imp_congr_right fun _ ↦ nat_mem_nat)

theorem code_injection (c : Block → ℕ) :
    IsInjection D ZFSet.omega ((family h).graph nat c) ↔ Function.Injective c := by
  have he := (family h).apply_graph nat c
  constructor
  · intro hi a b hab
    apply (family h).inj
    exact hi.apply_inj ((family h).mem a) ((family h).mem b) (by rw [he, he, hab])
  intro hc
  refine isInjection_of_apply_inj ((family h).isFunc_graph nat c) fun a ha b hb ↦ ?_
  obtain ⟨x, rfl⟩ := ((family h).mem_iff a).mp ha
  obtain ⟨y, rfl⟩ := ((family h).mem_iff b).mp hb
  rw [he, he]
  exact fun hxy ↦ congrArg _ (hc (nat.inj hxy))

theorem decoded_iff (c : Block → ℕ) (B : Set ℕ) (a : Block) :
    (family h).enc a ∈ decode D ((family h).graph nat c) (R.enc B) ↔ c a ∈ B := by
  rw [mem_decode, and_iff_right ((family h).mem a)]
  change (∃ i ∈ nat.subsetCode B, _) ↔ _
  rw [nat.ex_subset_iff]
  simp only [pair_mem_graph]
  exact ⟨fun ⟨_, hi, he⟩ ↦ he.symm ▸ hi, fun h ↦ ⟨_, h, rfl⟩⟩

theorem closed_iff_graph (c : Block → ℕ) (B : Set ℕ) :
    Joins D (decode D ((family h).graph nat c) (R.enc B)) ↔ Closed c B := by
  constructor
  · intro hj a b e he ha hb
    have hu : (family h).enc a ∪ (family h).enc b = (family h).enc e :=
      (enc_union _ _).symm.trans (congrArg R.enc he.symm)
    have h' := hj _ ((family h).mem a) _ ((family h).mem b)
      ((decoded_iff h c B a).mpr ha) ((decoded_iff h c B b).mpr hb)
      (hu.symm ▸ (family h).mem e)
    exact (decoded_iff h c B e).mp (hu ▸ h')
  intro hc x hx y hy
  obtain ⟨a, rfl⟩ := ((family h).mem_iff _).mp hx
  obtain ⟨b, rfl⟩ := ((family h).mem_iff _).mp hy
  intro ha hb he
  obtain ⟨e, hu⟩ := ((family h).mem_iff _).mp he
  have he' : e.val = a.val ∪ b.val := R.inj (hu.trans (enc_union _ _).symm)
  rw [← hu]
  exact (decoded_iff h c B e).mpr (hc a b e he'
    ((decoded_iff h c B a).mp ha) ((decoded_iff h c B b).mp hb))

end TopologyByExample.Forcing.LaverBlocks
