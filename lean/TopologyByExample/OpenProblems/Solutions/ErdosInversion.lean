/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
public import TopologyByExample.Theorems.TotallySeparatedInversion
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Compact-open inversion on the two Erdős spaces

Ordinary Erdős space is homogeneous by translation and meagre in itself. For complete
Erdős space it suffices to find one orbit escaping compact sets in every neighbourhood.
Take a point of infinite support. Swapping one small nonzero coordinate with arbitrarily
far coordinates gives an infinite uniformly separated sequence as close to the point
as desired. All these points lie in one orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Solutions.ErdosInversion

open HomeoGroups CompactOpenQuestions CompleteErdos

/-- TBE-OP-5974. Inversion fails on the homeomorphisms of rational Erdős space. -/
theorem op5974 : ¬ CompactOpenGroupErdosSpace := by
  intro h
  have : CompactOpenHomeoGroup ErdosSpace := h
  have : HomogeneousSpace ErdosSpace := ⟨fun x y ↦
    ⟨Homeomorph.addRight (y - x), show x + (y - x) = y by abel⟩⟩
  have : LocallyCompactSpace ErdosSpace :=
    locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty ErdosSpace.isMeagre_univ

private def exchange (i j : ℕ) (x : CompleteErdos) : Ambient :=
  x.val + lp.single 2 i (x.val j - x.val i) + lp.single 2 j (x.val i - x.val j)

private theorem exchange_apply (i j : ℕ) (x : CompleteErdos) (k : ℕ) :
    exchange i j x k = x.val (Equiv.swap i j k) := by
  by_cases hij : i = j
  · subst j
    simp [exchange]
  by_cases hki : k = i
  · subst k
    simp [exchange, lp.single_apply, hij]
  by_cases hkj : k = j
  · subst k
    simp [exchange, lp.single_apply, Ne.symm hij]
  rw [Equiv.swap_apply_of_ne_of_ne hki hkj]
  simp [exchange, lp.single_apply, hki, hkj]

private def permute (i j : ℕ) (x : CompleteErdos) : CompleteErdos :=
  ⟨exchange i j x, fun k ↦ by rw [exchange_apply]; exact x.property _⟩

private theorem continuous_permute (i j : ℕ) : Continuous (permute i j) := by
  apply Continuous.subtype_mk
  exact (continuous_subtypeVal.add ((lp.isometry_single (p := 2) i).continuous.comp
    ((continuous_coordinate j).sub (continuous_coordinate i)))).add
    ((lp.isometry_single (p := 2) j).continuous.comp
      ((continuous_coordinate i).sub (continuous_coordinate j)))

private theorem involutive_permute (i j : ℕ) : Function.Involutive (permute i j) := by
  intro x
  apply Subtype.ext
  apply lp.ext
  funext k
  simp [permute, exchange_apply]

private def swap (i j : ℕ) : CompleteErdos ≃ₜ CompleteErdos :=
  ⟨⟨permute i j, permute i j, involutive_permute i j, involutive_permute i j⟩,
    continuous_permute i j, continuous_permute i j⟩

private theorem small_tail (x : CompleteErdos) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ n ≥ N, |x.val n| < ε := by
  obtain ⟨N, hN⟩ := ((tendsto_truncate x).eventually
    (Metric.ball_mem_nhds x hε)).exists
  refine ⟨N, fun n hn ↦ ?_⟩
  have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
    (x.val - (truncate x N).val) n
  rw [lp.coeFn_sub, Pi.sub_apply, truncate_mem_finiteStage x N n hn, sub_zero,
    Real.norm_eq_abs] at h
  rw [dist_comm, Subtype.dist_eq, dist_eq_norm] at hN
  exact h.trans_lt hN

private theorem infinite_support : ∃ x : CompleteErdos, ∀ N, ∃ i ≥ N, x.val i ≠ 0 := by
  by_contra! h
  have hc : (univ : Set CompleteErdos).Countable := by
    apply (countable_iUnion countable_finiteStage).mono
    intro x _
    obtain ⟨N, hN⟩ := h x
    exact mem_iUnion.mpr ⟨N, hN⟩
  have hm := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
  rw [cardinal_mk] at hm
  exact Cardinal.aleph0_lt_continuum.not_ge hm

private theorem near_swap (x : CompleteErdos) (i j : ℕ) :
    dist (swap i j x) x ≤ 2 * (|x.val i| + |x.val j|) := by
  rw [Subtype.dist_eq, dist_eq_norm]
  change ‖exchange i j x - x.val‖ ≤ _
  unfold exchange
  rw [add_assoc, add_sub_cancel_left]
  apply (norm_add_le _ _).trans
  rw [lp.norm_single (by norm_num), lp.norm_single (by norm_num), Real.norm_eq_abs,
    Real.norm_eq_abs]
  linarith [abs_sub (x.val i) (x.val j), abs_sub (x.val j) (x.val i)]

private theorem escape (x : CompleteErdos) (hx : ∀ N, ∃ i ≥ N, x.val i ≠ 0)
    {K V : Set CompleteErdos} (hK : IsCompact K) (hV : IsOpen V) (hxV : x ∈ V) :
    ∃ f : CompleteErdos ≃ₜ CompleteErdos, f x ∈ V ∧ f x ∉ K := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV x hxV
  obtain ⟨N, hN⟩ := small_tail x (show 0 < ε / 4 by positivity)
  obtain ⟨i, hi, hi'⟩ := hx N
  have hi0 := abs_pos.mpr hi'
  obtain ⟨M, hM⟩ := small_tail x (show 0 < |x.val i| / 2 by positivity)
  let j (n : ℕ) := M + i + 1 + n
  let u (n : ℕ) := swap i (j n) x
  by_contra! h
  have hu (n : ℕ) : u n ∈ K := by
    apply h
    apply hball
    rw [Metric.mem_ball]
    exact (near_swap x i (j n)).trans_lt (by linarith [hN i hi, hN (j n) (by unfold j; omega)])
  refine no_compact_separated_sequence hK u hu (|x.val i| / 2) (by positivity) ?_
  intro n m hnm
  have h1 : (u n).val (j n) = x.val i := by
    change exchange _ _ _ _ = _
    rw [exchange_apply, Equiv.swap_apply_right]
  have h2 : (u m).val (j n) = x.val (j n) := by
    change exchange _ _ _ _ = _
    rw [exchange_apply, Equiv.swap_apply_of_ne_of_ne (by unfold j; omega) (by unfold j; omega)]
  have hle := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
    ((u n).val - (u m).val) (j n)
  rw [lp.coeFn_sub, Pi.sub_apply, h1, h2, Real.norm_eq_abs] at hle
  rw [Subtype.dist_eq, dist_eq_norm]
  apply le_trans _ hle
  linarith [hM (j n) (by unfold j; omega), abs_sub_abs_le_abs_sub (x.val i) (x.val (j n))]

/-- TBE-OP-5964. Inversion also fails on the homeomorphisms of complete Erdős space. -/
theorem op5964 : ¬ CompactOpenGroupCompleteErdosSpace := by
  obtain ⟨x, hx⟩ := infinite_support
  apply not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit x
  rintro z ⟨g, rfl⟩ K V hK hV hz
  obtain ⟨f, hf, hf'⟩ := escape x hx (hK.image g.symm.continuous)
    (hV.preimage g.continuous) hz
  exact ⟨g (f x), hf, fun hn ↦ hf' ⟨_, hn, g.symm_apply_apply _⟩, f.trans g, rfl⟩

end TopologyByExample.OpenProblems.Solutions.ErdosInversion
