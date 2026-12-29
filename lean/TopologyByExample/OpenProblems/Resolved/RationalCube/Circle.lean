/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Topology.Sequences
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Hitting arcs with a sequence of circle-valued homomorphisms

If all pairwise differences are onto, every arc is hit somewhere in any
given nonempty open subset of the compact domain. The proof uses finite
covers of the circle and a uniform separation estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RationalCube

private theorem close_pair {ι : Type} [Finite ι] (f : ℕ → ι → UnitAddCircle)
    {ε : ℝ} (hε : 0 < ε) : ∃ i j, i < j ∧ ∀ a, ‖f i a - f j a‖ < ε := by
  obtain ⟨p, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq f
  have h (a : ι) : ∀ᶠ i in atTop, dist (f (φ i) a) (p a) < ε / 2 :=
    (tendsto_pi_nhds.mp ht a).eventually (Metric.ball_mem_nhds _ (half_pos hε))
  obtain ⟨n, hn⟩ := eventually_atTop.1 (eventually_all.mpr h)
  refine ⟨φ n, φ (n+1), hφ (Nat.lt_succ_self _), fun a ↦ ?_⟩
  rw [← dist_eq_norm]
  exact lt_of_le_of_lt (dist_triangle_right _ _ (p a)) (by
    linarith only [hn n le_rfl a, hn (n+1) (Nat.le_succ _) a])

private theorem small_step {t : UnitAddCircle} {ε : ℝ} (ht : t ≠ 0) (hε : ‖t‖ < ε)
    (z : UnitAddCircle) : ∃ j : ℤ, dist (j • t) z < ε := by
  obtain ⟨a⟩ := t
  obtain ⟨b⟩ := z
  let u := a - (round a : ℝ)
  have hu : (u : UnitAddCircle) = (a : UnitAddCircle) := by
    have hv : ((round a : ℝ) : UnitAddCircle) = 0 :=
      (AddCircle.coe_eq_zero_iff _).2 ⟨round a, by simp⟩
    rw [show u = _ from rfl, AddCircle.coe_sub, hv, sub_zero]
  have hne : u ≠ 0 := by
    intro h
    exact ht (hu.symm.trans (by rw [h, AddCircle.coe_zero]))
  have huε : |u| < ε := (UnitAddCircle.norm_eq (x := a)) ▸ hε
  let j := round (b / u)
  refine ⟨j, ?_⟩
  change dist (j • (a : UnitAddCircle)) (b : UnitAddCircle) < ε
  rw [← hu, dist_comm, dist_eq_norm, ← AddCircle.coe_zsmul, ← AddCircle.coe_sub,
    zsmul_eq_mul]
  have h : |b / u - j| ≤ 1 / 2 := abs_sub_round _
  have he : b - j * u = (b / u - j) * u := by rw [sub_mul, div_mul_cancel₀ _ hne]
  apply lt_of_le_of_lt (show ‖((b - j * u : ℝ) : UnitAddCircle)‖ ≤ ‖b - j * u‖ from
    QuotientAddGroup.norm_mk_le_norm)
  rw [Real.norm_eq_abs, he, abs_mul]
  exact (mul_le_of_le_one_left (abs_nonneg _) (h.trans (by norm_num))).trans_lt huε

private theorem bounded_return {ε : ℝ} (hε : 0 < ε) :
    ∃ L : ℕ, 0 < L ∧ ∀ t : UnitAddCircle, L • t ≠ 0 →
      ∃ n : ℕ, n • t ≠ 0 ∧ ‖n • t‖ < ε := by
  let U (n : ℕ) := {t : UnitAddCircle | 0 < n ∧ ‖n • t‖ < ε}
  have ho (n) : IsOpen (U n) :=
    (isOpen_const).inter (isOpen_lt ((continuous_id.nsmul n).norm) continuous_const)
  have hc : univ ⊆ ⋃ n, U n := by
    intro t _
    obtain ⟨i, j, hij, h⟩ := close_pair (fun n (_ : Unit) ↦ n • t) hε
    refine mem_iUnion.mpr ⟨j-i, Nat.sub_pos_of_lt hij, ?_⟩
    have he : (j-i) • t = j • t - i • t := by
      apply eq_sub_of_add_eq
      rw [← add_smul, Nat.sub_add_cancel hij.le]
    rw [he, norm_sub_rev]
    exact h ()
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U ho hc
  refine ⟨(s.sup id).factorial, Nat.factorial_pos _, ?_⟩
  intro t ht
  obtain ⟨n, hn, hpos, hsmall⟩ := mem_iUnion₂.mp (hs (mem_univ t))
  obtain ⟨m, hm⟩ := Nat.dvd_factorial hpos (Finset.le_sup (f := id) hn)
  refine ⟨n, fun he ↦ ht ?_, hsmall⟩
  rw [hm, mul_comm, mul_smul, he, smul_zero]

private theorem finite_tests {W : Set UnitAddCircle} (ho : IsOpen W) (hw : W.Nonempty) :
    ∃ L : ℕ, 0 < L ∧ ∃ J : Finset ℤ, ∀ b t : UnitAddCircle,
      (∀ j ∈ J, b + j • t ∉ W) → ‖L • t‖ < 1 / 8 := by
  obtain ⟨w, hw⟩ := hw
  obtain ⟨ε, hε, he⟩ := Metric.isOpen_iff.mp ho w hw
  obtain ⟨L, hL, hr⟩ := bounded_return hε
  let S := {p : UnitAddCircle × UnitAddCircle | 1 / 8 ≤ ‖L • p.2‖}
  have hc : IsCompact S :=
    (isClosed_le continuous_const (continuous_snd.nsmul L).norm).isCompact
  let U (j : ℤ) := {p : UnitAddCircle × UnitAddCircle | p.1 + j • p.2 ∈ W}
  have hu (j) : IsOpen (U j) := ho.preimage (continuous_fst.add (continuous_snd.zsmul j))
  have hs : S ⊆ ⋃ j, U j := by
    rintro ⟨b, t⟩ hb
    change 1 / 8 ≤ ‖L • t‖ at hb
    obtain ⟨n, hn, hnε⟩ := hr t (fun h ↦ by rw [h, norm_zero] at hb; norm_num at hb)
    obtain ⟨j, hj⟩ := small_step hn hnε (w - b)
    refine mem_iUnion.mpr ⟨j * n, he ?_⟩
    have hh := dist_add_right (j • n • t) (w - b) b
    rw [sub_add_cancel, add_comm (j • n • t)] at hh
    rw [Metric.mem_ball, mul_smul, natCast_zsmul, hh]
    exact hj
  obtain ⟨J, hJ⟩ := hc.elim_finite_subcover U hu hs
  refine ⟨L, hL, J, fun b t h ↦ lt_of_not_ge fun he ↦ ?_⟩
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hJ (show (b,t) ∈ S from he))
  exact h j hj hm

/-- Every nonempty arc is hit on every nonempty open set if the pairwise differences
take a value far from zero after every positive integer scaling. -/
theorem hit_arc {K : Type} [AddCommGroup K] [TopologicalSpace K] [IsTopologicalAddGroup K]
    [CompactSpace K] (f : ℕ → K →+ UnitAddCircle)
    (hf : ∀ i j, i < j → ∀ L : ℕ, 0 < L → ∃ x, 1 / 2 ≤ ‖L • (f i x - f j x)‖)
    {U : Set K} (ho : IsOpen U) (hu : U.Nonempty)
    {W : Set UnitAddCircle} (hw : IsOpen W) (hne : W.Nonempty) :
    ∃ x ∈ U, ∃ i, f i x ∈ W := by
  obtain ⟨a, ha⟩ := hu
  obtain ⟨L, hL, J, hJ⟩ := finite_tests hw hne
  by_contra! h
  let V := ⋂ j ∈ J, {x : K | a + j • x ∈ U}
  have hv : IsOpen V := isOpen_biInter_finset fun j _ ↦
    ho.preimage (continuous_const.add (continuous_id.zsmul j))
  have hz : (0 : K) ∈ V := mem_iInter₂.mpr fun j _ ↦ by simpa using ha
  have hs (x : K) (hx : x ∈ V) (i) : ‖L • f i x‖ < 1 / 8 := by
    apply hJ (f i a)
    intro j hj
    simpa only [map_add, map_zsmul] using h _ (mem_iInter₂.mp hx j hj) i
  let T (z : K) := {x | x - z ∈ V}
  have hc : univ ⊆ ⋃ z, T z := fun x _ ↦ mem_iUnion.mpr ⟨x, by simpa [T] using hz⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover T
    (fun z ↦ hv.preimage (continuous_id.sub continuous_const)) hc
  obtain ⟨i, j, hij, hh⟩ := close_pair (fun n (z : F) ↦ L • f n z)
    (show (0 : ℝ) < 1 / 8 by norm_num)
  obtain ⟨x, hx⟩ := hf i j hij L hL
  obtain ⟨z, hz, hvz⟩ := mem_iUnion₂.mp (hF (mem_univ x))
  have h₁ := hs (x-z) hvz i
  have h₂ := hs (x-z) hvz j
  rw [map_sub, smul_sub] at h₁ h₂
  rw [smul_sub] at hx
  have h₃ := hh ⟨z, hz⟩
  simp only [← dist_eq_norm] at h₁ h₂ h₃ hx
  linarith only [h₁, h₂, h₃, hx, dist_triangle (L • f i x) (L • f i z) (L • f j z),
    dist_triangle_right (L • f i x) (L • f j x) (L • f j z)]

end TopologyByExample.OpenProblems.Resolved.RationalCube
