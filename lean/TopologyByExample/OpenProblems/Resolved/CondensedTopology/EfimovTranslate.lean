/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Axioms.CichonDiagram
import Mathlib.MeasureTheory.Measure.ContinuousPreimage
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import TopologyByExample.Theorems.TinyBundle047
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# Stabilizing measurable tests by small translations

The bounding number gives one sequence of translations whose errors for
each individual test have summable tails. The covering number of the null
ideal lets us choose a single point where every test stabilizes and where
specified almost sure properties hold throughout the translated sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Filter MeasureTheory Function Cardinal
open scoped ENNReal Topology symmDiff

namespace TopologyByExample.OpenProblems.Resolved.CTEfimov

open MeasureAlgebraStoneSpace CardinalCharacteristics

private def step (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem step_lim : Tendsto step atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

private theorem step_anti : StrictAnti step := by
  intro i j h
  exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.add_lt_add_right h 1)

private def errorSet (s : Set ℝ) (n : ℕ) : Set ℝ :=
  ((· + step n) ⁻¹' s) ∆ s

private theorem error_lim {s : Set ℝ} (hs : MeasurableSet s) (hfin : volume s ≠ ∞) :
    Tendsto (fun n ↦ volume (errorSet s n)) atTop (𝓝 0) := by
  let f : C(ℝ × ℝ, ℝ) := ⟨fun p ↦ p.2 + p.1, continuous_snd.add continuous_fst⟩
  have h : Tendsto (fun n ↦ f.curry (step n)) atTop (𝓝 (ContinuousMap.id ℝ)) := by
    have he : f.curry 0 = ContinuousMap.id ℝ := by ext x; exact add_zero x
    rw [← he]
    exact (f.curry.continuous.tendsto _).comp step_lim
  exact tendsto_measure_symmDiff_preimage_nhds_zero h
    (Eventually.of_forall fun n ↦ measurePreserving_add_right volume (step n))
    (MeasurePreserving.id volume) hs.nullMeasurableSet hfin

variable {ι : Type}

private theorem stable (hb : #ι < boundingNumber) (E : ι → Set ℝ)
    (he : ∀ i, MeasurableSet (E i) ∧ volume (E i) ≠ ∞) :
    ∃ r : ℕ → ℕ, StrictMono r ∧
      ∀ i, ∀ᵐ x ∂volume, ∀ᶠ n in atTop, x ∈ E i → x + step (r n) ∈ E i := by
  have thresholds (i : ι) (j : ℕ) : ∃ N, ∀ n ≥ N,
      volume (errorSet (E i) n) ≤ (2⁻¹ : ℝ≥0∞) ^ j :=
    eventually_atTop.mp (ENNReal.tendsto_nhds_zero.mp
      (error_lim (he i).1 (he i).2) _ (pos_iff_ne_zero.mpr (pow_ne_zero _ (by simp))))
  choose a ha using thresholds
  obtain ⟨b, hb'⟩ := isEventuallyBounded_of_cardinal_lt
    ((mk_range_le (f := a)).trans_lt hb)
  obtain ⟨r, hr, hbr⟩ := exists_strictMono_majorant b
  refine ⟨r, hr, fun i ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hb' (a i) (mem_range_self i))
  let D (j : ℕ) := if N ≤ j then errorSet (E i) (r j) else ∅
  have hD (j : ℕ) : volume (D j) ≤ (2⁻¹ : ℝ≥0∞) ^ j := by
    unfold D
    split
    · rename_i h
      exact ha i j _ ((hN j h).trans (hbr j))
    · simp
  have hsum : (∑' j, volume (D j)) ≠ ∞ :=
    ne_top_of_le_ne_top (by rw [ENNReal.tsum_geometric_two]; norm_num) (tsum_le_tsum hD)
  filter_upwards [ae_eventually_notMem hsum] with x hx
  filter_upwards [hx, eventually_ge_atTop N] with n hn hge
  simp only [D, ite_eq_left hge] at hn
  exact fun h ↦ by_contra fun h' ↦ hn (Or.inr ⟨h, h'⟩)

private theorem shifted {P : ℝ → Prop} (h : ∀ᵐ x ∂μ, P x) (r : ℕ → ℕ) :
    ∀ᵐ x ∂μ, ∀ n, x + step (r n) ∈ Icc (0 : ℝ) 1 → P (x + step (r n)) := by
  have h' := (ae_restrict_iff' measurableSet_Icc).mp h
  refine ae_restrict_of_ae (ae_all_iff.mpr fun n ↦ ?_)
  exact (measurePreserving_add_right volume (step (r n))).quasiMeasurePreserving.ae h'

/-- Simultaneously stabilize the positive tests at one point, while
satisfying each prescribed full-measure condition at every term. -/
theorem exists_stable_sequence {J : Type} [Nonempty ι] [Nonempty J]
    (hb : #ι < boundingNumber) (hc : #(ι × J) < nullCoveringNumber)
    (E : ι → Set ℝ) (he : ∀ i, MeasurableSet (E i) ∧ volume (E i) ≠ ∞)
    (P : J → ℝ → Prop) (hp : ∀ j, ∀ᵐ x ∂μ, P j x) :
    ∃ (x : ℝ) (y : ℕ → ℝ), Injective y ∧ (∀ j, P j x) ∧
      (∀ n j, P j (y n)) ∧ ∀ i, x ∈ E i → ∀ᶠ n in atTop, y n ∈ E i := by
  have : IsProbabilityMeasure μ := ⟨μ_univ⟩
  obtain ⟨r, hr, hE⟩ := stable hb E he
  let Q (ij : ι × J) (x : ℝ) : Prop :=
    x ∈ Ioo (0 : ℝ) 1 ∧ P ij.2 x ∧
      (∀ n, x + step (r n) ∈ Icc (0 : ℝ) 1 → P ij.2 (x + step (r n))) ∧
      (∀ᶠ n in atTop, x ∈ E ij.1 → x + step (r n) ∈ E ij.1)
  have hQ (ij : ι × J) : ∀ᵐ x ∂μ, Q ij x := by
    filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Icc,
      ae_restrict_of_ae (volume.ae_ne (0 : ℝ)), ae_restrict_of_ae (volume.ae_ne (1 : ℝ)),
      hp ij.2, shifted (hp ij.2) r, ae_restrict_of_ae (s := Icc 0 1) (hE ij.1)]
      with x hx h0 h1 ha hb hc
    exact ⟨⟨hx.1.lt_of_ne h0.symm, hx.2.lt_of_ne h1⟩, ha, hb, hc⟩
  obtain ⟨x, hx⟩ := SetTheory.exists_forall_of_cardinal_lt_nullCoveringNumber μ hc hQ
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  obtain ⟨j₀⟩ := ‹Nonempty J›
  have hlim : Tendsto (fun n ↦ x + step (r n)) atTop (𝓝 x) := by
    simpa using (tendsto_const_nhds (x := x)).add (step_lim.comp hr.tendsto_atTop)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually
    (isOpen_Ioo.mem_nhds (hx (i₀, j₀)).1))
  refine ⟨x, fun n ↦ x + step (r (n + N)), fun a b h ↦ ?_, fun j ↦ (hx (i₀, j)).2.1,
    fun n j ↦ (hx (i₀, j)).2.2.1 _ (Ioo_subset_Icc_self (hN _ (Nat.le_add_left N n))),
    fun i hi ↦ ?_⟩
  · exact Nat.add_right_cancel (hr.injective (step_anti.injective (add_left_cancel h)))
  · exact (tendsto_add_atTop_nat N).eventually ((hx (i, j₀)).2.2.2.mono fun _ h ↦ h hi)

end TopologyByExample.OpenProblems.Resolved.CTEfimov
