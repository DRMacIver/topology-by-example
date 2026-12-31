/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Labels

/-!
# Simultaneous selection with a growing number of tests

Require the tests at a point to include all tests numbered up to every earlier
selected point. Pseudointersections control individual ultrafilters. A common
division into intervals and a gap between occupied intervals give joint control.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

namespace Labels

variable {I : Type} [Countable I] (P : Labels I)

/-- Select a member of each ultrafilter and a bound at each selected point.
The bound tends to infinity and exceeds every earlier selected natural number. -/
theorem thin (R : I → ℕ → ℕ → Prop) (hR : ∀ i k, ∀ᶠ n in (P.p i : Filter ℕ), R i k n) :
    ∃ (W : I → Set ℕ) (k : ℕ → ℕ), (∀ i, W i ∈ P.p i) ∧ Tendsto k atTop atTop ∧ (∀ n, k n ≤ n) ∧
      (∀ i n, n ∈ W i → R i (k n) n) ∧
      (∀ i j n, n ∈ W i → n ∈ W j → i = j) ∧
      ∀ i j n m, n ∈ W i → m ∈ W j → n < m → n < k m := by
  classical
  choose D hD hf using fun i ↦ (P.sel i).pseudointersection
    (fun k ↦ {n | R i k n}) (hR i)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  have ht (j k : ℕ) : ∃ t, ∀ i, e i ≤ j → ∀ n ∈ D i, t ≤ n → R i k n := by
    have hs : {i | e i ≤ j}.Finite := (finite_Iic j).preimage he.injOn
    obtain ⟨m, hm⟩ := (hs.biUnion fun i _ ↦ hf i k).bddAbove
    refine ⟨m + 1, fun i hi n hn h ↦ by_contra fun hr ↦ ?_⟩
    exact (hm (mem_iUnion₂.mpr ⟨i, hi, hn, hr⟩)).not_gt h
  choose t ht using ht
  let a : ℕ → ℕ := Nat.rec 0 fun j x ↦ max (x + 1) (t j x)
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun j ↦
    (Nat.lt_succ_self _).trans_le (le_max_left _ _)
  have hex (n : ℕ) : ∃ j, n < a (j + 1) := ⟨n, (Nat.lt_succ_self _).trans_le (ha.id_le _)⟩
  let b n := Nat.find (hex n)
  have hhi n : n < a (b n + 1) := Nat.find_spec (hex n)
  have hlo n : a (b n) ≤ n := by
    by_cases h : b n = 0
    · rw [h]; exact Nat.zero_le _
    have h' := Nat.find_min (hex n) (show b n - 1 < b n by omega)
    rw [show b n - 1 + 1 = b n by omega] at h'
    exact not_lt.mp h'
  have hb : Tendsto b atTop atTop := by
    refine tendsto_atTop.mpr fun j ↦ ?_
    filter_upwards [eventually_ge_atTop (a j)] with n hn
    exact Nat.le_of_lt_succ (ha.lt_iff_lt.mp (hn.trans_lt (hhi n)))
  obtain ⟨L, hL, hsep⟩ := P.separate b hb
  choose K hK hspace using fun i ↦ (P.sel i).spaced (P.free i) (fun n ↦ a (b n + 2))
  let W i := {n | n ∈ D i ∧ n ∈ L i ∧ n ∈ K i ∧ e i + 1 ≤ b n}
  let k n := a (b n - 1)
  refine ⟨W, k, ?_, ?_, fun n ↦ (ha.monotone (Nat.sub_le _ 1)).trans (hlo n), ?_,
    fun i j n hn hm ↦ hsep i j n n hn.2.1 hm.2.1 (.inl rfl), ?_⟩
  · intro i
    exact inter_mem (hD i) (inter_mem (hL i) (inter_mem (hK i)
      ((P.tails i) (hb (eventually_ge_atTop (e i + 1))))))
  · refine tendsto_atTop.mpr fun m ↦ ?_
    filter_upwards [hb (eventually_ge_atTop (m + 1))] with n hn
    change m + 1 ≤ b n at hn
    exact (show m ≤ b n - 1 by omega).trans (ha.id_le _)
  · rintro i n ⟨hd, -, -, he⟩
    have hle : e i ≤ b n - 1 := by omega
    refine ht _ _ i hle n hd (le_trans ?_ (hlo n))
    have h' : t (b n - 1) (k n) ≤ a (b n - 1 + 1) := le_max_right _ _
    rwa [show b n - 1 + 1 = b n by omega] at h'
  · rintro i j n m ⟨-, hn, hn', -⟩ ⟨-, hm, hm', -⟩ hnm
    apply (hhi n).trans_le
    change a (b n + 1) ≤ a (b m - 1)
    refine ha.monotone (show b n + 1 ≤ b m - 1 from ?_)
    by_contra! h
    have hle : b n ≤ b m :=
      Nat.le_of_lt_succ (ha.lt_iff_lt.mp ((hlo n).trans_lt (hnm.trans (hhi m))))
    obtain rfl := hsep i j n m hn hm (by omega)
    exact (not_lt_of_ge (ha.monotone (show b m + 1 ≤ b n + 2 by omega)))
      ((hspace i n hn' m hm' hnm).trans (hhi m))

end Labels

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
