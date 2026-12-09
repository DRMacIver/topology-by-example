/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0465.Action
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import Mathlib.Topology.UniformSpace.OfCompactT2
public import Mathlib.Topology.UniformSpace.HeineCantor
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# TBE-OP-0465: a nontrivial Tychonoff `G`-space with only trivial `G`-compactifications

Smirnov asked (in the 1980s; recorded by Megrelishvili, *Open Problems in Topology II*, Ch. 43,
Question 2.2) whether there are a Hausdorff topological group `G` and a nontrivial Tychonoff
`G`-space `X` whose only equivariant compactification is a point, i.e. every continuous equivariant
map from `X` into a compact Hausdorff `G`-space is constant. Pestov (*A topological transformation
group without non-trivial equivariant compactifications*, Adv. Math. 311 (2017),
arXiv:1601.03084; full text read) answered yes, with a separable metrizable group acting on the
space of rationals.

We prove `proved : SmirnovNontrivialTychonoffTrivialGCompactifications` with a variant of Pestov's
construction (files `Space`, `Group`, `Action`): the space `Pt` of iterated double fans with a
tree ultrametric, acted on by the group `Gsub` of lifted slot shifts with the topology of pointwise
convergence.

The collapse argument (`const_of_equivariant`) follows Megrelishvili's fan argument as presented
by Pestov (§3.1, §3.5, §5.3). Let `f : Pt → Y` be continuous and equivariant, `Y` compact
Hausdorff. Since `Y` is compact, group elements close to the identity move every point of `Y` by
a uniformly small amount (`IsCompact.mem_uniformity_of_prod`); such elements include every shift
of a slot not occurring in a given finite set of points. On the `n`-th edge of the double fan from
`x` to `y`, the shift carrying a point near the mark `mark s k` to a point near the next mark
outwards shows that `f` of these two marks are close for all large `n`; by induction on `k`, `f`
of `mark s k` is close to `f` of the tip for large `n`. As the marks `mark s k` converge to the
base point uniformly in `n`, `f (tip n) → f x` (side `false`) and `f (tip n) → f y` (side `true`),
so `f x = f y`.

Departures from Pestov: all stages are built at once as an inductive type, with fans on all ordered
pairs (including `x = y`); rational intervals are replaced by `ℤ`-chains, and the acting group
consists of lifted integer shifts of these chains rather than all order-preserving bijections of
the intervals; the metric is a tree ultrametric rather than a path metric. The resulting space
is countable and metrizable, and every point is the limit of the marks of the fans based at it;
we do not formalize its identification with the rationals, which the question does not require.
The detailed proofs of continuity are our own (written by the agents, not taken from the paper).

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Uniformity

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

open Pt

theorem isGAction_act : Opit2Ch38To55.IsGAction act :=
  ⟨continuous_act, fun _ => rfl, fun _ _ _ => rfl⟩

theorem dist_mark_side (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    dist (Pt.fan x y n (.mark s k)) (side s x y) = (2⁻¹ : ℝ) ^ (k + 1) := by
  have := dist_par (fan_ne_root x y n (.mark s k))
  rw [show par (Pt.fan x y n (.mark s k)) = side s x y from rfl] at this
  rw [this]; simp [wt]

theorem dist_slot_neg (x y : Pt) (n : ℕ) (s : Bool) (k J : ℕ) :
    dist (Pt.fan x y n (.slot s k (-(J : ℤ)))) (Pt.fan x y n (.mark s k)) =
      (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ J := by
  have := dist_par (fan_ne_root x y n (.slot s k (-(J : ℤ))))
  have hp : par (Pt.fan x y n (.slot s k (-(J : ℤ)))) = Pt.fan x y n (.mark s k) := by
    rw [par_slot]; simp only [show -(J : ℤ) ≤ 0 by omega, ↓reduceIte]
  rw [hp] at this
  rw [this, wt_slot]; simp

theorem dist_slot_pos (x y : Pt) (n : ℕ) (s : Bool) (k J : ℕ) :
    dist (Pt.fan x y n (.slot s k ((J : ℤ) + 1))) (Pt.fan x y n (outerPos s k)) =
      (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ (J + 1) := by
  have := dist_par (fan_ne_root x y n (.slot s k ((J : ℤ) + 1)))
  have hp : par (Pt.fan x y n (.slot s k ((J : ℤ) + 1))) = Pt.fan x y n (outerPos s k) := by
    rw [par_slot]; simp only [show ¬ (J : ℤ) + 1 ≤ 0 by omega, ↓reduceIte]
  rw [hp] at this
  rw [this, wt_slot]
  have : ((J : ℤ) + 1).natAbs = J + 1 := by omega
  simp [this]

theorem tendsto_slot_neg (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    Tendsto (fun J : ℕ => Pt.fan x y n (.slot s k (-(J : ℤ)))) atTop
      (𝓝 (Pt.fan x y n (.mark s k))) := by
  rw [tendsto_iff_dist_tendsto_zero]
  simp only [dist_slot_neg]
  have := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
    (by norm_num)).const_mul ((2⁻¹ : ℝ) ^ (k + 2))
  simpa using this

theorem tendsto_slot_pos (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    Tendsto (fun J : ℕ => Pt.fan x y n (.slot s k ((J : ℤ) + 1))) atTop
      (𝓝 (Pt.fan x y n (outerPos s k))) := by
  rw [tendsto_iff_dist_tendsto_zero]
  simp only [dist_slot_pos]
  have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
    (by norm_num)).comp (tendsto_add_atTop_nat 1)).const_mul ((2⁻¹ : ℝ) ^ (k + 2))
  simpa [Function.comp_def] using this

/-- For a finite set of points, all large edges carry slots not occurring in these points. -/
theorem eventually_not_mem_slots (F : Finset Pt) (x y : Pt) (s : Bool) (k : ℕ) :
    ∀ᶠ n in atTop, ∀ q ∈ F, (x, y, n, s, k) ∉ slots q := by
  refine Filter.eventually_atTop.2 ⟨(F.biUnion slots).sup (fun t => t.2.2.1) + 1, ?_⟩
  intro n hn q hq ht
  have : n ≤ (F.biUnion slots).sup (fun t => t.2.2.1) :=
    Finset.le_sup (f := fun t : Slot => t.2.2.1) (Finset.mem_biUnion.2 ⟨q, hq, ht⟩)
  omega

section Collapse

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
  {actY : Gsub → Y → Y} {f : Pt → Y}

/-- Every continuous equivariant map from `Pt` into a compact Hausdorff `Gsub`-space is
constant. -/
theorem const_of_equivariant (hY : Opit2Ch38To55.IsGAction actY) (hf : Continuous f)
    (heq : ∀ g x, f (act g x) = actY g (f x)) (x₁ x₂ : Pt) : f x₁ = f x₂ := by
  let _ : UniformSpace Y := uniformSpaceOfCompactR1
  -- group elements fixing a finite set move all points of `Y` uniformly little
  have hunif : ∀ U ∈ 𝓤 Y, ∃ F : Finset Pt, ∀ g : Gsub,
      (∀ p ∈ F, (g : Equiv.Perm Pt) p = p) → ∀ z, (actY g z, z) ∈ U := by
    intro U hU
    obtain ⟨v, hv, hvU⟩ := isCompact_univ.mem_uniformity_of_prod (f := actY)
      (s := univ) (q := 1) hY.1.continuousOn (mem_univ _) hU
    rw [nhdsWithin_univ] at hv
    obtain ⟨F, hF⟩ := exists_finset_of_mem_nhds_one hv
    refine ⟨F, fun g hg z => ?_⟩
    have := hvU g (hF g hg) z (mem_univ _)
    rwa [hY.2.1] at this
  -- the slot step on side `s`
  have step : ∀ (x y : Pt) (s : Bool) (k : ℕ), ∀ U ∈ 𝓤 Y, ∀ᶠ n in atTop,
      (f (.fan x y n (.mark s k)), f (.fan x y n (outerPos s k))) ∈ U := by
    intro x y s k U hU
    obtain ⟨W, hW, hWs, hWU⟩ := comp_comp_symm_mem_uniformity_sets hU
    obtain ⟨F, hF⟩ := hunif W hW
    filter_upwards [eventually_not_mem_slots F x y s k] with n hn
    have h1 : ∀ᶠ J : ℕ in atTop,
        (f (.fan x y n (.slot s k (-(J : ℤ)))), f (.fan x y n (.mark s k))) ∈ W :=
      ((hf.tendsto _).comp (tendsto_slot_neg x y n s k)) (SetRel.ball_mem_nhds _ hW)
    have h2 : ∀ᶠ J : ℕ in atTop,
        (f (.fan x y n (.slot s k ((J : ℤ) + 1))), f (.fan x y n (outerPos s k))) ∈ W :=
      ((hf.tendsto _).comp (tendsto_slot_pos x y n s k)) (SetRel.ball_mem_nhds _ hW)
    obtain ⟨J, hJ1, hJ2⟩ := (h1.and h2).exists
    set g := shiftElt (x, y, n, s, k) (2 * (J : ℤ) + 1)
    have hg : ∀ p ∈ F, (g : Equiv.Perm Pt) p = p := fun p hp =>
      shiftElt_apply_of_not_mem _ (hn p hp)
    have hgz : act g (.fan x y n (.slot s k (-(J : ℤ)))) =
        .fan x y n (.slot s k ((J : ℤ) + 1)) := by
      change ((shiftElt (x, y, n, s, k) (2 * (J : ℤ) + 1) : Gsub) : Equiv.Perm Pt) _ = _
      have hj : -(J : ℤ) + (2 * J + 1) = J + 1 := by ring
      rw [shiftElt_apply_slot, hj]
    have h3 := hF g hg (f (.fan x y n (.slot s k (-(J : ℤ)))))
    rw [← heq, hgz] at h3
    exact hWU (SetRel.prodMk_mem_comp (SetRel.prodMk_mem_comp (SetRel.symm W hJ1)
      (SetRel.symm W h3)) hJ2)
  -- by induction, marks are close to the tip on all large edges
  have marks : ∀ (x y : Pt) (s : Bool) (k : ℕ), ∀ U ∈ 𝓤 Y, ∀ᶠ n in atTop,
      (f (.fan x y n (.mark s k)), f (.fan x y n .tip)) ∈ U := by
    intro x y s k
    induction k with
    | zero => exact step x y s 0
    | succ k ih =>
      intro U hU
      obtain ⟨W, hW, hWU⟩ := comp_mem_uniformity_sets hU
      filter_upwards [step x y s (k + 1) W hW, ih W hW] with n h1 h2
      exact hWU (SetRel.prodMk_mem_comp h1 h2)
  -- the tips converge to the base point of each side
  have tips : ∀ (x y : Pt) (s : Bool),
      Tendsto (fun n => f (.fan x y n .tip)) atTop (𝓝 (f (side s x y))) := by
    intro x y s
    rw [nhds_eq_comap_uniformity, tendsto_comap_iff]
    intro U hU
    obtain ⟨W, hW, hWs, hWU⟩ := comp_symm_mem_uniformity_sets hU
    have hball : f ⁻¹' SetRel.ball W (f (side s x y)) ∈ 𝓝 (side s x y) :=
      hf.continuousAt.preimage_mem_nhds (SetRel.ball_mem_nhds _ hW)
    obtain ⟨δ, hδ, hδb⟩ := Metric.mem_nhds_iff.1 hball
    obtain ⟨K, hK⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (2⁻¹ : ℝ) < 1)
    have hclose : ∀ n, (f (side s x y), f (.fan x y n (.mark s K))) ∈ W := by
      intro n
      have hmem : Pt.fan x y n (.mark s K) ∈ Metric.ball (side s x y) δ := by
        rw [Metric.mem_ball, dist_mark_side]
        calc (2⁻¹ : ℝ) ^ (K + 1) ≤ 2⁻¹ ^ K :=
              pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
          _ < δ := hK
      exact SetRel.symm W (hδb hmem)
    apply Filter.mem_map.2
    filter_upwards [marks x y s K W hW] with n hn
    exact hWU (SetRel.prodMk_mem_comp (hclose n) hn)
  exact tendsto_nhds_unique (tips x₁ x₂ false) (tips x₁ x₂ true)

end Collapse

/-- **TBE-OP-0465** (Smirnov's question, answered by Pestov 2017): there are a Hausdorff
topological group `G` and a nontrivial Tychonoff `G`-space `X` such that every continuous
equivariant map from `X` into a compact Hausdorff `G`-space is constant. -/
theorem proved : Opit2Ch38To55.SmirnovNontrivialTychonoffTrivialGCompactifications :=
  ⟨Gsub, Pt, inferInstance, inferInstance, inferInstance, act, inferInstance, inferInstance,
    inferInstance, ⟨⟨.base false, .base true, by simp⟩⟩, isGAction_act,
    fun _ _ _ _ _ _ hY hf heq => const_of_equivariant hY hf heq⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0465
