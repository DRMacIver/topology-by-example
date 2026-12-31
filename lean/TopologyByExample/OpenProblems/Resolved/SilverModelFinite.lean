/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelBit
import TopologyByExample.Forcing.Ambient.Tree

/-!
# Finite decisions in a Silver product

Preserve a finite set of free positions while making a dense requirement
predense using at most two choices per position, multiplicatively.
The proof applies the induction hypothesis twice, erasing the temporary
assignment between the two applications.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.PPointLimit
open ZFSet (pair)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p N θ : ZFSet.{u}}

/-- Finite decisions for one dense family in the countable elementary submodel. -/
theorem finite_step {hk : κ ∈ M} (hm : Model M θ N) (D : ZFSet.{u} → Prop)
    (hd : ∀ r ∈ N, r ∈ (product hk).P → ∃ a ∈ N, D a ∧ (product hk).Le a r)
    (K : Finset (ZFSet.{u} × ZFSet.{u}))
    (hK : ∀ x ∈ K, x.1 ∈ N ∧ x.1 ∈ κ ∧ x.2 ∈ ZFSet.omega)
    (hp : p ∈ (product hk).P) (hpN : p ∈ N) (hf : ∀ x ∈ K, Free p x.1 x.2) :
    ∃ q ∈ N, (product hk).Le q p ∧ (∀ x ∈ K, Free q x.1 x.2) ∧
      ∃ A : Finset ZFSet.{u}, A.card ≤ 2 ^ K.card ∧ (∀ a ∈ A, D a) ∧
        ∀ r, (product hk).Le r q → ∃ a ∈ A, (product hk).Compat r a := by
  classical
  induction K using Finset.induction_on generalizing p with
  | empty =>
    obtain ⟨a, haN, ha, hap⟩ := hd p hpN hp
    refine ⟨a, haN, hap, by simp, {a}, by simp, by simpa using ha, fun r hr ↦ ?_⟩
    exact ⟨a, by simp, r, hr.mem_left, .refl hr.mem_left, hr⟩
  | @insert x K hnot ih =>
    obtain ⟨i, n⟩ := x
    obtain ⟨hiN, hi, hn⟩ := hK (i, n) (Finset.mem_insert_self ..)
    have hx := hf (i, n) (Finset.mem_insert_self ..)
    have hK' := fun y (h : y ∈ K) ↦ hK y (Finset.mem_insert_of_mem h)
    have pass (s : ZFSet.{u}) (hsN : s ∈ N) (hs : s ∈ (product hk).P)
        (hsf : Free s i n) (hrest : ∀ y ∈ K, Free s y.1 y.2) (b : ZFSet.{u}) (hb : b ∈ zfNat 2) :
        ∃ t ∈ N, (product hk).Le t s ∧ Free t i n ∧ (∀ y ∈ K, Free t y.1 y.2) ∧
          ∃ A : Finset ZFSet.{u}, A.card ≤ 2 ^ K.card ∧ (∀ a ∈ A, D a) ∧
            ∀ r, (product hk).Le r t → pair i (pair n b) ∈ r →
              ∃ a ∈ A, (product hk).Compat r a := by
      have hu := ((mem_conditions hk).mp hs).fill hi hn hb hsf hk
      obtain ⟨q, hqN, hq, hfree, A, hcard, ha, hpred⟩ := ih hK'
        ((mem_conditions hk).mpr hu) (fill_mem hm hsN hiN hn hb) (fun y hy ↦
          (hrest y hy).insert fun e ↦ hnot ((show y = (i, n) from e) ▸ hy))
      obtain ⟨t, htN, hts, hft, he⟩ := erase hm hs hiN hn hb hsf hq hqN
      subst q
      refine ⟨t, htN, hts, hft, fun y hy a ha hx ↦
        hfree y hy a ha (ZFSet.mem_insert_of_mem _ hx), A, hcard, ha, fun r hr hbr ↦ ?_⟩
      apply hpred
      obtain ⟨hr', _, htr⟩ := (product_le hk).mp hr
      exact (product_le hk).mpr ⟨hr', (mem_conditions hk).mp hq.mem_left, fun z hz ↦
        (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e.symm ▸ hbr) (fun h ↦ htr h)⟩
    obtain ⟨s, hsN, hs, hsx, hrest, A, hA, hAD, ha⟩ :=
      pass p hpN hp hx (fun _ h ↦ hf _ (Finset.mem_insert_of_mem h)) _
        (zfNat_mem_iff.mpr (show 0 < 2 by decide))
    obtain ⟨t, htN, ht, htx, htK, B, hB, hBD, hb⟩ :=
      pass s hsN hs.mem_left hsx hrest _ (zfNat_mem_iff.mpr (show 1 < 2 by decide))
    refine ⟨t, htN, ht.trans hs, ?_, A ∪ B, ?_, fun a h ↦
      (Finset.mem_union.mp h).elim (hAD a) (hBD a), fun r hr ↦ ?_⟩
    · intro y hy
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact htx
      exact htK y hy
    · rw [Finset.card_insert_of_notMem hnot, pow_succ, Nat.mul_two]
      exact (Finset.card_union_le ..).trans (Nat.add_le_add hA hB)
    · obtain ⟨v, hv, b, hbit, hvb⟩ := assign hr.mem_left hi hn
      have lift (a) (hva : (product hk).Compat v a) : (product hk).Compat r a := by
        obtain ⟨w, hw, hwv, hwa⟩ := hva
        exact ⟨w, hw, hwv.trans hv, hwa⟩
      rcases mem_zfNat_two.mp hbit with rfl | rfl
      · obtain ⟨a, haA, hva⟩ := ha v ((hv.trans hr).trans ht) hvb
        exact ⟨a, Finset.mem_union_left _ haA, lift a hva⟩
      · obtain ⟨a, haB, hva⟩ := hb v (hv.trans hr) hvb
        exact ⟨a, Finset.mem_union_right _ haB, lift a hva⟩

end TopologyByExample.OpenProblems.Resolved.Silver
