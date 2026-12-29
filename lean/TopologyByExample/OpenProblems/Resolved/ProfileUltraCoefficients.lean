/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Tactic

/-!
# Uniform coefficient bounds from circle tests

For a pointwise null sequence of continuous characters on a Banach space,
Baire gives a ball around zero on which all sufficiently late characters
avoid a prescribed nonidentity value. Testing on single-coordinate vectors
bounds every integer coefficient by a common bound.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FreeWords


open Real

theorem small {E : Type} [NormedAddCommGroup E] [CompleteSpace E]
    (f : ℕ → E → Circle) (hc : ∀ n, Continuous (f n))
    (ha : ∀ n u v, f n (u + v) = f n u * f n v)
    (ht : ∀ u, Tendsto (fun n => f n u) atTop (𝓝 1)) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ᶠ n in atTop, ∀ v, ‖v‖ < ε → f n v ≠ Circle.exp π := by
  have h : {p : Circle × Circle | p.1 / p.2 ≠ Circle.exp π} ∈ 𝓝 (1,1) :=
    ((continuous_fst.div' continuous_snd).tendsto _)
      (isClosed_singleton.isOpen_compl.mem_nhds (by simpa using Circle.exp_pi_ne_one.symm))
  rw [nhds_prod_eq] at h
  obtain ⟨A, ha', B, hb, hsub⟩ := Filter.mem_prod_iff.mp h
  obtain ⟨V, hv, hV, hv'⟩ := exists_mem_nhds_isClosed_subset (inter_mem ha' hb)
  let D (i : ℕ) := ⋂ n ≥ i, f n ⁻¹' V
  have hd (i) : IsClosed (D i) := isClosed_iInter fun n => isClosed_iInter fun _ =>
    hV.preimage (hc n)
  have hcov : (⋃ i, D i) = univ := by
    apply eq_univ_of_forall
    intro u
    obtain ⟨b, h⟩ := eventually_atTop.mp (show ∀ᶠ n in atTop, f n u ∈ V from (ht u) hv)
    exact mem_iUnion.mpr ⟨b, mem_iInter₂.mpr h⟩
  obtain ⟨b, u, hu⟩ := nonempty_interior_of_iUnion_of_closed hd hcov
  obtain ⟨ε, he, hε⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hu)
  refine ⟨ε, he, (eventually_ge_atTop b).mono fun n hn v hv => ?_⟩
  have huv : u + v ∈ D b := hε (by simpa [Metric.mem_ball, dist_eq_norm] using hv)
  have h₁ : f n (u + v) ∈ V := mem_iInter₂.mp huv n hn
  have h₂ : f n u ∈ V := mem_iInter₂.mp (interior_subset hu) n hn
  have h₃ : f n (u + v) / f n u ≠ Circle.exp π :=
    hsub (a := (f n (u + v), f n u)) ⟨(hv' h₁).1, (hv' h₂).2⟩
  simpa [ha n u v, mul_comm] using h₃

/-- A pointwise null family of characters of ℓ¹ with integral frequencies
has uniformly bounded frequencies on a tail. -/
public theorem coefficients (f : ℕ → lp (fun _ : ℕ => ℝ) 1 → Circle)
    (hc : ∀ n, Continuous (f n))
    (ha : ∀ n u v, f n (u + v) = f n u * f n v)
    (ht : ∀ u, Tendsto (fun n => f n u) atTop (𝓝 1))
    (a : ℕ → ℕ → ℤ) (he : ∀ n i t, f n (lp.single 1 i t) = Circle.exp (a n i * t)) :
    ∃ k : ℕ, ∀ᶠ n in atTop, ∀ i, |a n i| < ((3 ^ k : ℕ) : ℤ) := by
  obtain ⟨ε, hε, h⟩ := small f hc ha ht
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (π / ε) (show (1 : ℝ) < 3 by norm_num)
  refine ⟨k, h.mono fun n hn i => ?_⟩
  by_contra! hle
  have hle' : (3 : ℝ) ^ k ≤ |(a n i : ℝ)| := by exact_mod_cast hle
  have hpos : 0 < |(a n i : ℝ)| := (by positivity : (0 : ℝ) < 3 ^ k).trans_le hle'
  let t := π / (a n i : ℝ)
  have hsmall : |t| < ε := by
    rw [show t = _ from rfl, abs_div, abs_of_pos Real.pi_pos]
    exact (div_lt_iff₀ hpos).mpr <| by
      rw [mul_comm]
      exact (div_lt_iff₀ hε).mp (hk.trans_le hle')
  apply hn (lp.single 1 i t) (by simpa [lp.norm_single zero_lt_one, Real.norm_eq_abs] using hsmall)
  rw [he, show (a n i : ℝ) * t = π from mul_div_cancel₀ _ (abs_pos.mp hpos)]

end TopologyByExample.OpenProblems.Resolved.FreeWords
