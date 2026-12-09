/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import TopologyByExample.OpenProblems.Solutions.TbeOp1916

/-!
# TBE-OP-1918: a connected topological group not homeomorphic to any `ω`-narrow group

We disprove `ArhangelskiiTkachenkoGroups1.At346ConnectedGroupHomeoOmegaNarrowGroup` (Open Problem
3.4.6 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*): not every
connected Hausdorff topological group is homeomorphic to an `ω`-narrow Hausdorff topological
group.

The negative answer is due to H. Wang and W. He, *Notes on K-topological groups and
homeomorphisms of topological groups*, Bull. Aust. Math. Soc. 87 (2013), 493–502, Theorem 2.3
(its abstract, introduction and Section 2 were read directly). Their witness is the
Hartman–Mycielski group of step functions `[0, 1) → ℝ_discrete`, a connected metrizable group of
weight at least `𝔠`; a first-countable `ω`-narrow topological group is second countable
(Arhangel'skii–Tkachenko, Proposition 3.4.5), and second countability passes along
homeomorphisms.

Our witness is different and simpler but works by the same mechanism: the additive group of the
Banach space `ℓ^∞(ℝ)` of bounded real functions on `ℝ` with the supremum norm (written
multiplicatively). It is connected (a real normed space is path connected) and metrizable, but
not separable: the indicator functions of the singletons are pairwise at distance `1`, so the
open balls of radius `1/2` about them form an uncountable disjoint family of open sets. Instead
of second countability we transport separability: a homeomorphic copy `H` would be a
first-countable `ω`-narrow group, hence separable by
`TbeOp1916.separableSpace_of_isLeftOmegaNarrow`, and then so would `ℓ^∞(ℝ)` be.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1918

open Set TopologicalSpace ENNReal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- The Banach space `ℓ^∞(ℝ)` of bounded real functions on `ℝ` with the supremum norm. -/
abbrev LInfty : Type := lp (fun _ : ℝ => ℝ) ∞

/-- The indicator functions of distinct singletons are at distance at least `1` in `ℓ^∞(ℝ)`. -/
theorem one_le_dist_single {i j : ℝ} (hij : i ≠ j) :
    1 ≤ dist (lp.single ∞ i (1 : ℝ) : LInfty) (lp.single ∞ j 1) := by
  rw [dist_eq_norm]
  have h := lp.norm_apply_le_norm ENNReal.top_ne_zero
    ((lp.single ∞ i (1 : ℝ) : LInfty) - lp.single ∞ j 1) i
  rw [lp.coeFn_sub, Pi.sub_apply, lp.single_apply_self, lp.single_apply_ne ∞ j _ hij] at h
  simpa using h

/-- `ℓ^∞(ℝ)` is not separable. -/
theorem not_separableSpace_lInfty : ¬ SeparableSpace LInfty := by
  intro hsep
  have hc : (univ : Set ℝ).Countable := by
    refine Set.PairwiseDisjoint.countable_of_isOpen
      (s := fun i : ℝ ↦ Metric.ball (lp.single ∞ i (1 : ℝ) : LInfty) (1 / 2))
      ?_ (fun _ _ ↦ Metric.isOpen_ball) (fun _ _ ↦ Metric.nonempty_ball.2 (by norm_num))
    intro i _ j _ hij
    refine Metric.ball_disjoint_ball ?_
    have := one_le_dist_single hij
    linarith
  exact Cardinal.not_countable_real (by simpa using hc)

/-- The witness group: `ℓ^∞(ℝ)` written multiplicatively. -/
abbrev G : Type := Multiplicative LInfty

instance : ConnectedSpace G := inferInstanceAs (ConnectedSpace LInfty)

instance : FirstCountableTopology G := inferInstanceAs (FirstCountableTopology LInfty)

/-- The witness group is not separable. -/
theorem not_separableSpace_G : ¬ SeparableSpace G := not_separableSpace_lInfty

/-- A topological group homeomorphic to a first-countable non-separable space is not `ω`-narrow.
-/
theorem not_isOmegaNarrowGroup_of_homeomorph (X : Type) [TopologicalSpace X]
    [FirstCountableTopology X] (hX : ¬ SeparableSpace X) (H : Type) [Group H]
    [TopologicalSpace H] (e : X ≃ₜ H) : ¬ IsOmegaNarrowGroup H := by
  rintro ⟨htop, hn⟩
  have : FirstCountableTopology H := e.symm.isInducing.firstCountableTopology
  have : SeparableSpace H :=
    TbeOp1916.separableSpace_of_isLeftOmegaNarrow H htop.continuous_mul hn
  exact hX (e.symm.surjective.denseRange.separableSpace e.symm.continuous)

/-- **TBE-OP-1918**: not every connected Hausdorff topological group is homeomorphic to an
`ω`-narrow Hausdorff topological group. -/
theorem disproved : ¬ At346ConnectedGroupHomeoOmegaNarrowGroup := by
  intro h
  obtain ⟨H, _, _, hn, -, ⟨e⟩⟩ := h G inferInstance inferInstance inferInstance
  exact not_isOmegaNarrowGroup_of_homeomorph G not_separableSpace_G H e hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1918
