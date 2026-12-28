/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelFresh
public import TopologyByExample.Forcing.PartitionForcing.Poset
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Assigning and freeing one bit in a Silver product

A condition can be refined with a temporary assignment to a free bit.
After erasing the assignment the bit is again free and restoring the
assignment recovers the refinement.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel Forcing.PPointLimit
open ZFSet (pair)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q i j n k b N θ : ZFSet.{u}}

omit [TransitiveModel M] in
/-- Assigning one bit leaves a distinct position free. -/
theorem Free.insert (h : Free p j k) (hne : (j, k) ≠ (i, n)) :
    Free (insert (pair i (pair n b)) p) j k := by
  intro a ha hx
  rcases ZFSet.mem_insert_iff.mp hx with e | hx
  · obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp e
    exact hne (Prod.ext h₁ (ZFSet.pair_inj.mp h₂).1)
  exact h a ha hx

/-- Filling one free place gives another condition. -/
theorem Cond.fill (hp : Cond M κ p) (hi : i ∈ κ) (hn : n ∈ ZFSet.omega)
    (hb : b ∈ zfNat 2) (hf : Free p i n) (hk : κ ∈ M) :
    Cond M κ (insert (pair i (pair n b)) p) := by
  have hiM := trans hk hi
  have hbM := trans (trans (omega_mem (M := M)) (zfNat_mem_omega 2)) hb
  have ht := pair_mem hiM (pair_mem (trans omega_mem hn) hbM)
  have hm := insert_mem ht hp.mem
  refine ⟨hm, ?_, ?_, ?_, ?_⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩⟩
    exact hp.sub hz
  · refine isCountableIn_of_subset (dom_mem hm) (insert_mem hiM (dom_mem hp.mem)) ?_
      (isCountableIn_insert hiM (dom_mem hp.mem) hp.count)
    intro j hj
    obtain ⟨d, hd⟩ := mem_dom.mp hj
    apply ZFSet.mem_insert_iff.mpr
    exact (ZFSet.mem_insert_iff.mp hd).imp (fun e ↦ (ZFSet.pair_inj.mp e).1)
      (fun h ↦ mem_dom.mpr ⟨_, h⟩)
  · intro j k c d hc hd
    have hbad {a} (ha : pair i (pair n a) ∈ p) : False :=
      hf a (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hp.sub ha)).2).2 ha
    rcases ZFSet.mem_insert_iff.mp hc with e | hc₁
    · obtain ⟨rfl, e₂⟩ := ZFSet.pair_inj.mp e
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
      rcases ZFSet.mem_insert_iff.mp hd with e | hd
      · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).2).2.symm
      exact (hbad hd).elim
    rcases ZFSet.mem_insert_iff.mp hd with e | hd
    · obtain ⟨rfl, e₂⟩ := ZFSet.pair_inj.mp e
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
      exact (hbad hc₁).elim
    exact hp.unique hc₁ hd
  · intro j m hm
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, hk', hmk, h⟩ := hp.free j _ (zfNat_mem_omega (max a c))
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hk'
    have hlt := zfNat_mem_iff.mp hmk
    refine ⟨_, zfNat_mem_omega l, zfNat_mem_iff.mpr (by omega), h.insert fun e ↦ ?_⟩
    exact (lt_of_le_of_lt (le_max_right a c) hlt).ne
      (Forcing.zfNat_injective (congrArg Prod.snd e.symm))

/-- Each refinement can be extended to assign a chosen position. -/
theorem assign {hk : κ ∈ M} (hp : p ∈ (product hk).P)
    (hi : i ∈ κ) (hn : n ∈ ZFSet.omega) :
    ∃ q, (product hk).Le q p ∧ ∃ b ∈ zfNat 2, pair i (pair n b) ∈ q := by
  by_cases hf : Free p i n
  · have h := (mem_conditions hk).mp hp
    have hb := zfNat_mem_iff.mpr (show 0 < 2 by decide)
    exact ⟨_, (product_le hk).mpr ⟨h.fill hi hn hb hf hk, h, fun _ hx ↦
      ZFSet.mem_insert_of_mem _ hx⟩, _, hb, ZFSet.mem_insert _ _⟩
  unfold Free at hf
  push Not at hf
  exact ⟨p, .refl hp, hf⟩

private theorem bit_mem (hm : Model M θ N) (hi : i ∈ N) (hn : n ∈ ZFSet.omega)
    (hb : b ∈ zfNat 2) : pair i (pair n b) ∈ N := by
  have hw := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hi⟩
  exact elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hi
    (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 (hw hn)
      (hw (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)))

/-- Temporary assignments at coordinates of an elementary submodel stay in the submodel. -/
theorem fill_mem (hm : Model M θ N) (hp : p ∈ N) (hi : i ∈ N)
    (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2) : insert (pair i (pair n b)) p ∈ N :=
  elemSubmodel_insert_mem hm.mem hm.regular hm.omega hm.elem.2.2 (bit_mem hm hi hn hb) hp

/-- Erasing a temporary bit retains the original assignment and all the new
bits elsewhere. Restoring this one bit gives exactly the chosen refinement. -/
theorem erase {hk : κ ∈ M} (hm : Model M θ N) (hp : p ∈ (product hk).P)
    (hi : i ∈ N) (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2)
    (hf : Free p i n) (hq : (product hk).Le q (insert (pair i (pair n b)) p)) (hqN : q ∈ N) :
    ∃ r ∈ N, (product hk).Le r p ∧ Free r i n ∧ insert (pair i (pair n b)) r = q := by
  let x := pair i (pair n b)
  have hxN : x ∈ N := bit_mem hm hi hn hb
  let r := ZFSet.sep (fun z ↦ ¬ z = x) q
  have hrN : r ∈ N := elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem
    hqN (PureDelta0.eq 0 1).not [x] (by simpa using hxN) fun _ _ ↦ Iff.rfl
  obtain ⟨hc, -, hs⟩ := (product_le hk).mp hq
  have hx := hs (ZFSet.mem_insert _ _)
  have hr : Cond M κ r := hc.shrink (trans hm.elem.1 hrN) ZFSet.sep_subset
  refine ⟨r, hrN, (product_le hk).mpr ⟨hr, (mem_conditions hk).mp hp, fun z hz ↦
    ZFSet.mem_sep.mpr ⟨hs (ZFSet.mem_insert_of_mem _ hz),
      fun e ↦ hf b hb (show x ∈ p from e ▸ hz)⟩⟩, ?_, ?_⟩
  · intro a _ ha
    obtain ⟨ha, hn⟩ := ZFSet.mem_sep.mp ha
    exact hn (by rw [hc.unique ha hx])
  · ext z
    rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
    exact ⟨fun h ↦ h.elim (fun e ↦ e.symm ▸ hx) And.left, fun h ↦
      or_iff_not_imp_left.mpr fun ne ↦ ⟨h, ne⟩⟩

end TopologyByExample.OpenProblems.Resolved.Silver
