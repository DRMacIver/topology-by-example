/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Words

/-!
# Coding the dense sets and the finite reading

A test indexed by a countable ordinal asks for that letter at an even
position. At a finite ordinal it asks in addition for a prefix meeting
the corresponding dense set. Passing to a prefix here lets the original
dense sets be arbitrary, without any closure assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.FanIteration.Decode

open TransitiveModel UniverseCode Filter
open _root_.TopologyByExample.Capturing.Guided
open OrdinalCombinatorics (OmegaOne)
open scoped Finset

/-- A table of tests with one row per letter. -/
def tests (D : ℕ → Path → ℕ → Prop) : ZFSet.{0} :=
  ZFSet.sep (fun z ↦ ∃ a p n, z = ZFSet.pair (W.enc a) (word p n) ∧
    (∃ i, 2 * i < n ∧ p (2 * i) = a) ∧ ∃ m ≤ n, D (number (W.enc a)) p m)
    (ZFSet.prod A (finSeqs A))

variable {D : ℕ → Path → ℕ → Prop}

theorem dense_tests (h : ∀ j, Dense (D j)) : Tests A (tests D) := by
  refine ⟨ZFSet.sep_subset, fun x hx s hs ↦ ?_⟩
  obtain ⟨a, rfl⟩ := (W.mem_iff _).mp hx
  obtain ⟨p, n, rfl⟩ := exists_word hs
  obtain ⟨q, m, hnm, hq, hd⟩ := (h (number (W.enc a))).extend p n
  let r : Path := fun i ↦ if i < m then q i else a
  have hr : Prefix m q r := fun i hi ↦ (ite_eq_left hi).symm
  have hm : m ≤ 2 * m + 1 := by omega
  refine ⟨_, word_mem r (2 * m + 1), sub_of_prefix (hnm.trans hm)
    (fun i hi ↦ (hq i hi).trans (hr i (hi.trans_le hnm))), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨W.mem a, word_mem _ _⟩, a, r, _, rfl,
        ⟨m, Nat.lt_succ_self _, ite_eq_right (by omega)⟩, m, hm, ?_⟩⟩
  exact ((h _).onWord _ _ _ hr) ▸ hd

theorem pass_test (h : ∀ j, Dense (D j)) {a : OmegaOne} {p : Path} {n : ℕ}
    (ht : ZFSet.pair (W.enc a) (word p n) ∈ tests D) :
    (∃ i, p (2 * i) = a) ∧ ∃ m, D (number (W.enc a)) p m := by
  obtain ⟨-, a', q, l, he, ⟨i, hi, hq⟩, m, hm, hd⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨hx, hw⟩ := ZFSet.pair_inj.mp he
  obtain rfl := W.inj hx
  have hs : word q l ⊆ word p n := by rw [hw]
  have hp := (prefix_of_sub hs).2
  exact ⟨⟨i, (hp _ hi).symm.trans hq⟩, m, ((h _).onWord q p m
    (fun j hj ↦ hp j (hj.trans_le hm))) ▸ hd⟩

/-- The code of a finite set of naturals. -/
def fs (s : Finset ℕ) : ZFSet.{0} := nat.subsetCode (s : Set ℕ)

theorem fs_injective : Function.Injective fs :=
  fun _ _ h ↦ Finset.coe_injective (nat.pow.inj h)

theorem fs_subset {s : Finset ℕ} {n : ℕ} (hs : s ⊆ Finset.range n) : fs s ⊆ zfNat n := by
  intro x hx
  obtain ⟨i, hi, rfl⟩ := nat.mem_subsetCode.mp hx
  exact zfNat_mem_iff.mpr (Finset.mem_range.mp (hs hi))

/-- A singleton reading of the given finite set at a word. -/
def reading (Φ : Path → ℕ → Finset ℕ) : ZFSet.{0} :=
  funGraph (finSeqs A) fun t ↦ {fs (Φ (extend t.val) (number (dom t.val)))}

variable {Φ : Path → ℕ → Finset ℕ}

theorem apply_reading (h : Local Φ) (p : Path) (n : ℕ) :
    apply (reading Φ) (word p n) = {fs (Φ p n)} := by
  rw [reading, apply_funGraph _ (word_mem _ _)]
  exact congrArg (fun x ↦ ({fs x} : ZFSet)) (local_extend h p n)

theorem reading_ok (h : Local Φ) (hb : ∀ p n, Φ p n ⊆ Finset.range n) :
    Reading U A (reading Φ) := by
  refine ⟨isFunc_funGraph fun t ↦ mem_powersetIn_univ.mpr fun x hx ↦ ?_, fun t ht ↦ ?_⟩
  · obtain rfl := ZFSet.mem_singleton.mp hx
    exact nat.pow.mem _
  · obtain ⟨p, n, rfl⟩ := exists_word ht
    exact ⟨_, Set.mem_univ _, by rw [dom_word]; exact fs_subset (hb p n), apply_reading h p n⟩

end TopologyByExample.Forcing.FanIteration.Decode
