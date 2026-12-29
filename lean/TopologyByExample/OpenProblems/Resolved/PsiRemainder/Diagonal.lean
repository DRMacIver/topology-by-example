/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Frame

/-!
# Countably many conditions on a sequence

Finite groups of conditions can be met eventually. In addition, for
each prescribed value, arbitrarily large indices permit that value
and meet some stronger conditions. We can meet all the conditions
eventually and keep the prescribed values on a subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.PsiRemainder

open Set Filter Topology

theorem agenda (J : Type) [Countable J] :
    ∃ a : ℕ → Set J, Monotone a ∧ (∀ n, (a n).Finite) ∧ ∀ j, ∃ n, j ∈ a n := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat J
  exact ⟨fun n ↦ e ⁻¹' Iic n, fun _ _ h ↦ preimage_mono (Iic_subset_Iic.mpr h),
    fun n ↦ (finite_Iic n).preimage he.injOn, fun j ↦ ⟨e j, show e j ≤ e j from le_rfl⟩⟩

private theorem floorIndex (t : ℕ → ℕ) (ht : StrictMono t) :
    ∃ q : ℕ → ℕ, ∀ i n, t i ≤ n → i ≤ q n ∧ t (q n) ≤ n := by
  refine ⟨fun n ↦ Nat.findGreatest (fun i ↦ t i ≤ n) n, fun i n hi ↦ ?_⟩
  exact ⟨Nat.le_findGreatest ((ht.id_le i).trans hi) hi,
    Nat.findGreatest_spec (P := fun j ↦ t j ≤ n) ((ht.id_le i).trans hi) hi⟩

private theorem assemble {J Y : Type} [Nonempty Y]
    (R : J → ℕ → Y → Prop) (W : J → ℕ → Prop) (y : ℕ → Y)
    (a : ℕ → Set J) (hm : Monotone a) (ha : ∀ j, ∃ n, j ∈ a n)
    (b : ℕ → ℕ) (hb : ∀ i, ∀ n ≥ b i, ∃ x, ∀ j ∈ a i, R j n x)
    (t : ℕ → ℕ) (ht : StrictMono t)
    (htt : ∀ i, b i ≤ t i ∧ ∀ j ∈ a i, R j (t i) (y i) ∧ W j (t i)) :
    ∃ (z : ℕ → Y) (t : ℕ → ℕ), StrictMono t ∧ (∀ i, z (t i) = y i) ∧
      (∀ j, ∀ᶠ n in atTop, R j n (z n)) ∧ (∀ j, ∀ᶠ i in atTop, W j (t i)) := by
  classical
  obtain ⟨q, hq⟩ := floorIndex t ht
  choose! g hg using hb
  let z (n : ℕ) := if t (q n) = n then y (q n) else g (q n) n
  refine ⟨z, t, ht, ?_, ?_, ?_⟩
  · intro i
    have hi : q (t i) = i := le_antisymm (ht.le_iff_le.mp (hq i _ le_rfl).2)
      (hq i _ le_rfl).1
    simp [z, hi]
  · intro j
    obtain ⟨i, hi⟩ := ha j
    filter_upwards [eventually_ge_atTop (t i)] with n hn
    have hj := hm (hq i _ hn).1 hi
    unfold z
    split_ifs with he
    · exact (show R j (t (q n)) (y (q n)) from ((htt _).2 _ hj).1) |>
        fun h ↦ by rwa [he] at h
    · exact hg _ _ ((htt _).1.trans (hq i _ hn).2) _ hj
  · intro j
    obtain ⟨i, hi⟩ := ha j
    filter_upwards [eventually_ge_atTop i] with n hn
    exact ((htt n).2 j (hm hn hi)).2

theorem diagonal {J Y : Type} [Countable J] [Nonempty Y]
    (R : J → ℕ → Y → Prop) (W : J → ℕ → Prop)
    (hr : ∀ s : Set J, s.Finite → ∀ᶠ n in atTop, ∃ y, ∀ j ∈ s, R j n y)
    (hw : ∀ s : Set J, s.Finite → ∀ y (m : ℕ), ∃ n > m, ∀ j ∈ s, R j n y ∧ W j n)
    (y : ℕ → Y) :
    ∃ (z : ℕ → Y) (t : ℕ → ℕ), StrictMono t ∧ (∀ i, z (t i) = y i) ∧
      (∀ j, ∀ᶠ n in atTop, R j n (z n)) ∧ (∀ j, ∀ᶠ i in atTop, W j (t i)) := by
  classical
  obtain ⟨a, hm, hf, ha⟩ := agenda J
  choose b hb using fun (i : ℕ) ↦ eventually_atTop.1 (hr (a i) (hf i))
  choose u hu hu' using fun (i k : ℕ) ↦ hw (a i) (hf i) (y i) (max (b i) k)
  let t : ℕ → ℕ := Nat.rec (motive := fun _ ↦ ℕ) (u 0 0) fun i k ↦ u (i + 1) k
  have ht : StrictMono t :=
    strictMono_nat_of_lt_succ fun n ↦ (le_max_right ..).trans_lt (hu (n + 1) (t n))
  have htt (i) : b i ≤ t i ∧ ∀ j ∈ a i, R j (t i) (y i) ∧ W j (t i) := by
    cases i with
    | zero => exact ⟨(le_max_left ..).trans (hu 0 0).le, hu' 0 0⟩
    | succ i => exact ⟨(le_max_left ..).trans (hu (i + 1) (t i)).le, hu' (i + 1) (t i)⟩
  exact assemble R W y a hm ha b hb t ht htt

/-- Distance less than the reciprocal of `m + 1`. -/
def Close (a b : unitInterval) (m : ℕ) : Prop :=
  dist a b < 1 / ((m : ℝ) + 1)

theorem close_of_tendsto {l : Filter ℕ} {f : ℕ → unitInterval} {y : unitInterval}
    (h : Tendsto f l (𝓝 y)) (m : ℕ) : ∀ᶠ n in l, Close (f n) y m :=
  Metric.tendsto_nhds.mp h _ (by positivity)

theorem eq_of_close {p : Ultrafilter ℕ} {f g : ℕ → unitInterval}
    (h : ∀ m, ∀ᶠ n in p, Close (f n) (g n) m) :
    Ultrafilter.extend f p = Ultrafilter.extend g p := by
  have ht : Tendsto (fun n ↦ dist (f n) (g n)) (p : Filter ℕ) (𝓝 0) := by
    refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt he
    filter_upwards [h m] with n hn
    simpa [Real.dist_eq, abs_of_nonneg dist_nonneg] using lt_trans hn hm
  exact dist_eq_zero.mp (tendsto_nhds_unique ((ext_lim f p).dist (ext_lim g p)) ht)

end TopologyByExample.OpenProblems.Resolved.PsiRemainder
