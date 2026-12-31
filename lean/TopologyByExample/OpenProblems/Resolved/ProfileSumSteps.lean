/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSumBaire
import Mathlib.Tactic

/-!
# Separating the summability condition from a limit of characters

A small element can contribute to the sum at one arbitrarily late
coordinate. Choose successive elements so these contributions add up
to a harmonic series, while the early terms of any proposed sequence
of characters change only slightly.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SummableTests


@[expose] public noncomputable section

namespace Gauge

open TopologicalSpace

variable {X : Type} [CommGroup X] [TopologicalSpace X] (g : Gauge X)

/-- In every neighborhood there are elements of small norm with most
of the norm concentrated on a single, arbitrarily late coordinate. -/
def Peaks : Prop :=
  ∀ n : ℕ, ∀ U ∈ 𝓝 (1:X), ∀ m : ℕ, ∃ x : g.Domain, g.j x ∈ U ∧
    g.N (g.j x) ≤ 4 * r n ∧ ∃ k > m, r n ≤ g.q k (g.j x)

/-- A partial construction with cutoffs for the gauge and the testing sequence. -/
structure Step where
  /-- Current approximation in the domain. -/
  p : g.Domain
  /-- Index of the current peak. -/
  k : ℕ
  /-- Start of the tail on which the character tests are small. -/
  l : ℕ

variable (v : ℕ → (X →* Circle))

/-- Estimates for a new approximation preserving the earlier lower bounds. -/
structure Link (n : ℕ) (U : Set X) (s t : g.Step) : Prop where
  k : s.k < t.k
  l : s.l < t.l
  near : g.j (s.p⁻¹ * t.p) ∈ U
  norm : g.N (g.j (s.p⁻¹ * t.p)) ≤ 4 * r n
  peak : r n * (3/4) ≤ g.q t.k (g.j t.p)
  preserve : ∀ i ≤ s.k, g.q i (g.j s.p) ≤ g.q i (g.j t.p) + err n / 4
  early : ∀ i < s.l, len (v i (g.j t.p)) ≤ len (v i (g.j s.p)) + err n
  late : ∀ i ≥ t.l, len (v i (g.j t.p)) ≤ r (n+1)

theorem step (hp : g.Peaks) (hc : ∀ i, Continuous (v i))
    (hv : ∀ x : g.Domain, Tendsto (fun i => v i (g.j x)) atTop (𝓝 1))
    (n : ℕ) {U : Set X} (hu : U ∈ 𝓝 (1:X)) (s : g.Step) :
    ∃ t, g.Link v n U s t := by
  have hq : ∀ᶠ a in 𝓝 (1:X), ∀ i ∈ Finset.range (s.k+1), g.q i a ≤ err n / 4 :=
    (eventually_all_finset _).mpr fun i _ =>
      ((g.cont i).tendsto _).eventually_le_const
        (by rw [g.one]; exact div_pos (err_pos n) (by norm_num))
  have har : ∀ᶠ a in 𝓝 (1:X), ∀ i ∈ Finset.range s.l, len (v i a) ≤ err n :=
    (eventually_all_finset _).mpr fun i _ =>
      ((continuous_len.comp (hc i)).tendsto _).eventually_le_const
        (by simpa [Function.comp_def,len_one] using err_pos n)
  obtain ⟨m,hm⟩ := eventually_atTop.mp
    ((g.summ _ (g.mem s.p)).tendsto_atTop_zero.eventually_le_const
      (show (0:ℝ) < r n / 4 from div_pos (r_pos n) (by norm_num)))
  obtain ⟨a, ⟨ha,ha',ha''⟩, hN, k, hk, hpeak⟩ :=
    hp n _ (inter_mem hu (inter_mem hq har)) (max s.k m)
  obtain ⟨l,hl⟩ := eventually_atTop.mp
    ((len_to_one.mp (hv (s.p * a))).eventually_le_const (r_pos (n+1)))
  refine ⟨⟨s.p * a,k,max (s.l+1) l⟩, ?_⟩
  constructor
  · exact (le_max_left _ _).trans_lt hk
  · exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  · simpa using ha
  · simpa using hN
  · change r n * (3/4) ≤ g.q k (g.j (s.p * a))
    rw [map_mul]
    have h1 := g.mul k (g.j s.p)⁻¹ (g.j s.p * g.j a)
    rw [inv_mul_cancel_left, g.inv] at h1
    linarith [hm k ((le_max_right _ _).trans hk.le)]
  · intro i hi
    have h1 := g.mul i (g.j (s.p * a)) (g.j a)⁻¹
    rw [g.inv, ← map_inv, ← map_mul, mul_inv_cancel_right] at h1
    exact h1.trans (add_le_add_right
      (ha' i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))) _)
  · intro i hi
    change len (v i (g.j (s.p*a))) ≤ _
    rw [map_mul,map_mul]
    exact (len_mul _ _).trans (add_le_add_right (ha'' i (Finset.mem_range.mpr hi)) _)
  exact fun i hi => hl i ((le_max_right _ _).trans hi)

theorem procedure [FirstCountableTopology X] (hp : g.Peaks) (hc : ∀ i, Continuous (v i))
    (hv : ∀ x : g.Domain, Tendsto (fun i => v i (g.j x)) atTop (𝓝 1)) :
    ∃ s : ℕ → g.Step, (s 0).p = 1 ∧ (s 0).l = 0 ∧
      (∀ n, g.Link v n univ (s n) (s (n+1))) ∧
      Tendsto (fun n => (s n).p⁻¹ * (s (n+1)).p) atTop (𝓝 1) := by
  obtain ⟨B,hB⟩ := (𝓝 (1:X)).exists_antitone_basis
  choose next hn using fun n => g.step v hp hc hv n (hB.mem n)
  let s : ℕ → g.Step := Nat.rec ⟨1,0,0⟩ next
  have h (n) : g.Link v n (B n) (s n) (s (n+1)) := hn n (s n)
  refine ⟨s,rfl,rfl,fun n => ?_,?_⟩
  · exact ⟨(h n).k, (h n).l, mem_univ _, (h n).norm, (h n).peak, (h n).preserve,
      (h n).early, (h n).late⟩
  have ht : Tendsto (fun n => g.N (g.j ((s n).p⁻¹ * (s (n+1)).p))) atTop (𝓝 0) :=
    squeeze_zero (fun _ => tsum_nonneg (fun i => g.pos i _)) (fun n => (h n).norm)
      (by simpa using r_lim.const_mul 4)
  apply g.emb.tendsto_nhds_iff.mpr
  have he : g.graph 1 = (1,0) := by simp [graph,N,g.one]
  rw [he]
  exact (hB.tendsto (fun n => (h n).near)).prodMk_nhds ht

end Gauge

end

end TopologyByExample.OpenProblems.Resolved.SummableTests
