/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Inputs
public import TopologyByExample.Forcing.FanGuides.Instance

/-!
# The predicted path and its finite sets of alternatives

An increasing sequence of words determines a path, with the letter at
position i read from the word of length i + 1. We keep just the predicted
alternatives coding subsets of the given length. This can only decrease
the width.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.FanIteration.Decode

open TransitiveModel UniverseCode Filter
open _root_.TopologyByExample.Capturing.Guided
open OrdinalCombinatorics (OmegaOne)
open scoped Finset

open PartitionForcing

variable {b v γ H R δ : ZFSet.{0}}

/-- Read the last letter of each nonempty initial word. -/
def path (b : ZFSet.{0}) : Path :=
  fun i ↦ letter (apply (apply b (zfNat (i + 1))) (zfNat i))

theorem path_word (hb : Through A δ b) (n : ℕ) :
    word (path b) n = apply b (zfNat n) := by
  have hn := (hb.1 _ (zfNat_mem_omega n)).1
  refine isFunc_ext (func_word _ _) hn fun x hx ↦ ?_
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
  have hi := zfNat_mem_iff.mp hx
  have hi' := (hb.1 _ (zfNat_mem_omega (i + 1))).1
  have hm := zfNat_mem_iff.mpr (Nat.lt_succ_self i)
  rw [apply_word hi, path, enc_letter (apply_mem_codomain hi' hm)]
  exact apply_sub hi' hn (hb.2 _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
    (zfNat_subset_iff.mpr hi)) hm

theorem path_below {d : OmegaOne} (hb : Through A (W.enc d) b) (i : ℕ) : path b i < d := by
  have hi := zfNat_mem_iff.mpr (Nat.lt_succ_self i)
  have h := hb.1 _ (zfNat_mem_omega (i + 1))
  apply ord_mem_ord.mp
  rw [path, enc_letter (apply_mem_codomain h.1 hi)]
  exact h.2 _ hi

open Classical in
/-- Retain the predicted sets of indices that fit the word. -/
def choices (v : ZFSet.{0}) (n : ℕ) : Finset (Finset ℕ) :=
  (Finset.range n).powerset.filter fun s ↦ fs s ∈ apply v (zfNat n)

theorem mem_choices {s : Finset ℕ} {n : ℕ} :
    s ∈ choices v n ↔ s ⊆ Finset.range n ∧ fs s ∈ apply v (zfNat n) := by
  classical
  rw [choices, Finset.mem_filter, Finset.mem_powerset]

theorem card_choices {c n : ℕ} (h : Few U (apply v (zfNat n)) (zfNat c)) :
    #(choices v n) ≤ width c := by
  have hP : ZFSet.prod (zfNat (c + 1)) (zfNat (c + 1)) ∈ U := Set.mem_univ _
  have hs := size_powersetIn_of_size hP (n := (c + 1) * (c + 1)) (by
    rw [size_prod, size_zfNat, Nat.cast_mul])
  have hx : size (apply v (zfNat n)) ≤ (width c : ℕ∞) := by
    rw [width, ← hs]
    exact (hasInjectionIn_iff_size (Set.mem_univ _) (powersetIn_mem hP)
      (hs ▸ ENat.natCast_ne_top _)).mp h
  have hl : Set.encard (choices v n : Set (Finset ℕ)) ≤ (width c : ℕ∞) :=
    (Set.encard_le_encard_of_injOn (f := fs) (fun _ h ↦ (mem_choices.mp h).2)
      fs_injective.injOn).trans hx
  rwa [Set.encard_coe_eq_coe_finsetCard, Nat.cast_le] at hl

/-- The numerical rate of a predicted path. -/
def rate (γ b : ZFSet.{0}) (n : ℕ) : ℕ :=
  number (apply γ (apply b (zfNat n)))

theorem enc_rate (hg : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ) (hb : Through A δ b) (n : ℕ) :
    zfNat (rate γ b n) = apply γ (apply b (zfNat n)) :=
  enc_number (apply_mem_codomain hg
    (mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, (hb.1 _ (zfNat_mem_omega n)).1⟩))

theorem grows (hg : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ) (hb : Through A δ b)
    (hr : Rates U H R γ b v) : Tendsto (rate γ b) atTop atTop := by
  apply tendsto_atTop.2
  intro j
  obtain ⟨m, hm, h⟩ := hr.1 _ (zfNat_mem_omega j)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  filter_upwards [eventually_ge_atTop k] with n hn
  have h' := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
  rw [← enc_rate hg hb n, zfNat_mem_iff] at h'
  exact h'.le

theorem delay_few (hg : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ) (hb : Through A δ b)
    (hr : Rates U H R γ b v) (n : ℕ) :
    Delay H R (word (path b) n) (zfNat n) (zfNat (rate γ b n)) ∧
      Few U (apply v (zfNat n)) (zfNat (rate γ b n)) := by
  rw [path_word hb n, enc_rate hg hb n]
  exact hr.2 _ (zfNat_mem_omega n)

/-- A prediction recovered from the table at a height. -/
@[expose] def prediction (γ b v : ZFSet.{0}) : Prediction :=
  ⟨path b, rate γ b, choices v⟩

end TopologyByExample.Forcing.FanIteration.Decode
