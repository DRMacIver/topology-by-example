/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosBridge.Rows

/-!
# Comparing sums of nonnegative stabilizing rows

A sum of nonnegative terms that stabilize one at a time is lower semicontinuous.
A second sum with uniformly bounded ratios therefore converges whenever the first does.
This argument controls the weighted energies after grouping rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CompleteErdosBridge

open OpenProblems.Solutions.ErdosCoding OpenProblems.Solutions.ErdosLevels

private theorem eventually_lt_sum {ι : Type*} {l : Filter ι} {x : ι}
    {a : ι → ℕ → ℝ} {A : ι → ℝ} (ha : ∀ i, HasSum (a i) (A i))
    (hn : ∀ i k, 0 ≤ a i k) (he : ∀ k, ∀ᶠ i in l, a i k = a x k)
    (y : ℝ) (hy : y < A x) : ∀ᶠ i in l, y < A i := by
  have h : Tendsto (fun s : Finset ℕ ↦ ∑ k ∈ s, a x k) atTop (𝓝 (A x)) := ha x
  obtain ⟨s, hs⟩ := (h.eventually (lt_mem_nhds hy)).exists
  filter_upwards [s.eventually_all.mpr fun k _ ↦ he k] with i hi
  exact lt_of_lt_of_le hs ((Finset.sum_congr rfl (fun k hk ↦ (hi k hk).symm)).trans_le
    (sum_le_hasSum s (fun k _ ↦ hn i k) (ha i)))

/-- If two nonnegative series stabilize term by term and the second is bounded by a
constant multiple of the first, convergence of the first total implies convergence
of the second. No common summable bound on the changing terms is required. -/
theorem tendsto_of_stable_rows {ι : Type*} {l : Filter ι} {x : ι}
    {a b : ι → ℕ → ℝ} {A B : ι → ℝ} (ha : ∀ i, HasSum (a i) (A i))
    (hb : ∀ i, HasSum (b i) (B i)) (hn : ∀ i k, 0 ≤ b i k) (C : ℝ)
    (hc : ∀ i k, b i k ≤ C * a i k)
    (he : ∀ k, ∀ᶠ i in l, a i k = a x k ∧ b i k = b x k) (h : Tendsto A l (𝓝 (A x))) :
    Tendsto B l (𝓝 (B x)) := by
  apply tendsto_order.mpr
  refine ⟨eventually_lt_sum hb hn (fun k ↦ (he k).mono fun i hi ↦ hi.2), ?_⟩
  intro y hy
  have hd (i : ι) : HasSum (fun k ↦ C * a i k - b i k) (C * A i - B i) :=
    ((ha i).mul_left C).sub (hb i)
  have hs (k : ℕ) : ∀ᶠ i in l, C * a i k - b i k = C * a x k - b x k := by
    filter_upwards [he k] with i hi
    rw [hi.1, hi.2]
  have hl := eventually_lt_sum hd (fun i k ↦ sub_nonneg.mpr (hc i k)) hs
    (C * A x - (B x + y) / 2) (by linarith)
  have hu := (h.const_mul C).eventually_lt_const
    (show C * A x < C * A x + (y - B x) / 2 by linarith)
  filter_upwards [hl, hu] with i hi hj
  linarith

/-- Relabelling the coordinates to make the rows independent preserves the size of each row. -/
theorem card_encode (s : Levels) (hd : Pairwise fun k l ↦ Disjoint (s k) (s l)) (k : ℕ) :
    (encode s k).card = (s k).card := by
  rw [← card_decode, decode_encode s hd]

/-- The same size preservation holds at the level of energy. -/
theorem energy_decode (s : Levels) : energy (decode s) = energy s := by
  funext k
  rw [energy, card_decode]
  rfl

theorem energy_nonneg (s : Levels) (k : ℕ) : 0 ≤ energy s k := by
  unfold energy
  positivity

namespace Rounding

variable (r : Rounding)

/-- The energy of an old row at its new weight. -/
def mass (s : Levels) (k : ℕ) : ℝ := (s k).card * weight (r.index k) ^ 2

theorem energy_le_mass (s : Levels) (k : ℕ) : energy s k ≤ r.mass s k := by
  have h := weight_strictAnti.antitone (r.le k)
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (weight_pos _).le h 2) (by positivity)

theorem mass_le (s : Levels) (k : ℕ) : r.mass s k ≤ (r.factor : ℝ) ^ 2 * energy s k := by
  have h : weight (r.index k) ≤ (r.factor : ℝ) * weight k := by
    unfold weight
    rw [← mul_div_assoc, mul_one, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
    exact_mod_cast r.bound k
  have hp := pow_le_pow_left₀ (weight_pos _).le h 2
  unfold mass energy
  refine (mul_le_mul_of_nonneg_left hp (Nat.cast_nonneg (α := ℝ) (s k).card)).trans_eq ?_
  ring

theorem summable_mass_iff (s : Levels) : Summable (r.mass s) ↔ Summable (energy s) :=
  ⟨fun h ↦ .of_nonneg_of_le (energy_nonneg s) (r.energy_le_mass s) h,
    fun h ↦ .of_nonneg_of_le (fun k ↦ (energy_nonneg s k).trans (r.energy_le_mass s k))
      (r.mass_le s) (h.mul_left ((r.factor : ℝ) ^ 2))⟩

private theorem fiber (s : Levels) (b : ℕ) :
    (∑' k : r.index ⁻¹' {b}, r.mass s k) = energy (r.groupRows s) b := by
  have he : r.index ⁻¹' {b} = ↑(r.block b) := by ext k; exact r.mem_block.symm
  rw [he, Finset.tsum_subtype', energy, card_groupRows, Nat.cast_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun k hk ↦ by rw [mass, r.mem_block.mp hk]

/-- Regrouping the weighted row energies is legitimate in either direction. -/
theorem hasSum_group_iff (s : Levels) (y : ℝ) :
    HasSum (energy (r.groupRows s)) y ↔ HasSum (r.mass s) y := by
  have he : (fun b ↦ ∑' k : r.index ⁻¹' {b}, r.mass s k) = energy (r.groupRows s) :=
    funext (r.fiber s)
  constructor
  · intro h
    have hs : Summable (r.mass s) := by
      refine (summable_partition (s := fun b ↦ r.index ⁻¹' {b})
        (fun k ↦ (energy_nonneg s k).trans (r.energy_le_mass s k)) ?_).mpr ⟨?_, ?_⟩
      · exact fun k ↦ ⟨r.index k, rfl, fun _ h' ↦ Eq.symm h'⟩
      · intro b
        have hf : r.index ⁻¹' {b} = ↑(r.block b) := by ext k; exact r.mem_block.symm
        rw [hf]
        exact (hasSum_fintype _).summable
      · rw [he]
        exact h.summable
    have h' := hs.hasSum.tsum_fiberwise r.index
    rw [he] at h'
    exact (h'.unique h) ▸ hs.hasSum
  · intro h
    exact he ▸ h.tsum_fiberwise r.index

end Rounding

end TopologyByExample.CompleteErdosBridge
