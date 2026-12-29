/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Outputs

/-!
# A bound on the rate along each requested subsequence

The function attached to a letter is a pointwise majorant. Once the
rate has passed this letter, the delay condition bounds the value at
every index below the cost. If the length is itself a term of a
sequence dominated by the letter, its index must therefore be at
least the cost.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.FanIteration.Decode

open TransitiveModel UniverseCode Filter
open _root_.TopologyByExample.Capturing.Guided
open OrdinalCombinatorics (OmegaOne)
open scoped Finset

variable {H b γ v δ : ZFSet.{0}}

/-- The cost prescribed for the guided system. -/
@[expose] def cost := nat.graph nat bound

theorem graph_mem (f : ℕ → ℕ) : nat.graph nat f ∈ omegaFunsIn U :=
  mem_omegaFunsIn.mpr ⟨Set.mem_univ _, nat.isFunc_graph nat f⟩

/-- The function indexed by a letter. -/
def major (H : ZFSet.{0}) (a : OmegaOne) (k : ℕ) : ℕ :=
  number (apply (apply H (W.enc a)) (zfNat k))

theorem enc_major (hH : Majorants U A H) (a : OmegaOne) (k : ℕ) :
    zfNat (major H a k) = apply (apply H (W.enc a)) (zfNat k) :=
  enc_number (apply_mem_codomain (mem_omegaFunsIn.mp
    (apply_mem_codomain hH.1 (W.mem a))).2 (zfNat_mem_omega k))

theorem exists_major (hH : Majorants U A H) (f : ℕ → ℕ) :
    ∃ a, ∀ k, f k < major H a k := by
  obtain ⟨x, hx, hf⟩ := hH.2 _ (graph_mem f)
  obtain ⟨a, rfl⟩ := (W.mem_iff _).mp hx
  refine ⟨a, fun k ↦ zfNat_mem_iff.mp ?_⟩
  rw [enc_major hH]
  have he : apply (nat.graph nat f) (zfNat k) = zfNat (f k) := nat.apply_graph nat f k
  rw [← he]
  exact hf _ (zfNat_mem_omega _)

theorem before (hH : Majorants U A H) (hg : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ)
    (hb : Through A δ b) (hr : Rates U H cost γ b v) {n i k : ℕ}
    (hi : i < rate γ b n) (hk : k < bound (rate γ b n)) :
    major H (path b i) k < n := by
  have hd := (delay_few hg hb hr n).1
  have hin := hi.trans_le (zfNat_subset_iff.mp hd.1)
  have he : apply cost (zfNat (rate γ b n)) = zfNat (bound (rate γ b n)) :=
    nat.apply_graph nat bound _
  have hx := hd.2 _ (zfNat_mem_iff.mpr hi) (zfNat k) (by rw [he]; exact zfNat_mem_iff.mpr hk)
  rw [apply_word hin, ← enc_major hH, zfNat_mem_iff] at hx
  exact hx

theorem delay (hH : Majorants U A H) (hg : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ)
    (hb : Through A δ b) (hr : Rates U H cost γ b v) (i n : ℕ)
    (hi : n ≤ major H (path b i) 0) : rate γ b n ≤ i :=
  le_of_not_gt fun h ↦ hi.not_gt (before hH hg hb hr h
    (pow_pos (pow_pos (by decide) _) _))

theorem slow (hH : Majorants U A H) (hg : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ)
    (hb : Through A δ b) (hr : Rates U H cost γ b v) {a : OmegaOne} {f : ℕ → ℕ}
    (hf : ∀ k, f k < major H a k) (i : ℕ) (hi : path b i = a) :
    Slow (prediction γ b v) f := by
  obtain ⟨m, hm⟩ := eventually_atTop.1 ((grows hg hb hr).eventually (eventually_gt_atTop i))
  filter_upwards [eventually_ge_atTop m] with k hk h
  change bound (rate γ b (f k)) ≤ k
  refine le_of_not_gt fun h' ↦ ?_
  have ha := before hH hg hb hr (hm (f k) (hk.trans h)) h'
  rw [hi] at ha
  exact (hf k).asymm ha

end TopologyByExample.Forcing.FanIteration.Decode
