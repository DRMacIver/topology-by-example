/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2409.IsoGroup
public import TopologyByExample.OpenProblems.Solutions.TbeOp2409.Witness

/-!
# TBE-OP-2409: the weak ball need not dominate the maximal equivariant compactification

We disprove `Opit2Ch38To55.MegrelishviliReflexiveSphereMaximalCompactificationWeakBall`. It
asks whether, for every separable reflexive real Banach space `V`, every bounded function on
the unit sphere `S` which is right-uniformly continuous for the action of the isometry group
`Is(V)` (with the strong operator topology) extends to a function on the closed unit ball `B`
continuous for the weak topology. This is the direction "`B` with the weak topology dominates
the maximal `Is(V)`-compactification of `S`" of Megrelishvili's question (Open Problems in
Topology II, Ch. 43, Question 2.5), which asks whether the two compactifications are
equivalent; a negative answer to the formal statement therefore also answers the question
negatively.

The answer is negative. V. Pestov (*A topological transformation group without non-trivial
equivariant compactifications*, Adv. Math. 311 (2017), §6.5) remarks that the answer to the
question as stated is negative: by a theorem of Jarosz, every Banach space has an equivalent
norm whose only isometries are scalar multiples of the identity; for such a norm the
Stone–Čech compactification of the projective space is an equivariant compactification of the
sphere, and it is not metrizable when the space is infinite-dimensional. (Pestov's remark was
read directly; Jarosz's renorming theorem was not.) Pestov proposes restricting the question to
spaces whose isometry group has a dense orbit in the sphere; that variant is not addressed here.

We do not formalize Pestov's argument. The witness below is the agents' own elementary example,
neither Pestov's nor Jarosz's, and is not claimed as new. Let `V = ℝ × ℓ²` with the maximum
norm. The function `f`, distance to the set of extreme points of the unit ball, is invariant
under every surjective linear isometry, so it is right-uniformly continuous. It vanishes at the
points `(1, bₙ)` of the sphere, which converge weakly to the point `(1, 0)` of the sphere, where
`f ≥ 1`; so no weakly continuous function on the ball agrees with `f` on the sphere. The acting
group is the isometry group `IsoSOT V` itself, a topological group for the strong operator
topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function Metric Set
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2409

/-- In `W`, the points `(1, bₙ)` of the closed unit ball converge weakly to `(1, 0)`. -/
theorem tendsto_weak_one_basis :
    @Tendsto ℕ {v : W | ‖v‖ ≤ 1}
      (fun n => ⟨(1, stdBasis n), (norm_one_basis n).le⟩) atTop
      (@nhds {v : W | ‖v‖ ≤ 1}
        (TopologicalSpace.induced (Subtype.val : {v : W | ‖v‖ ≤ 1} → W)
          (⨅ φ : W →L[ℝ] ℝ, TopologicalSpace.induced (φ : W → ℝ) inferInstance))
        ⟨(1, 0), norm_one_zero.le⟩) := by
  rw [@nhds_induced W {v : W | ‖v‖ ≤ 1}
      (⨅ φ : W →L[ℝ] ℝ, TopologicalSpace.induced (φ : W → ℝ) inferInstance),
    tendsto_comap_iff, nhds_iInf, tendsto_iInf]
  intro φ
  rw [@nhds_induced ℝ W _, tendsto_comap_iff]
  exact tendsto_functional_one_basis φ

/-- Megrelishvili's Question 2.5 has a negative answer, in the formal direction asked:
the weak closed ball of `ℝ × ℓ²` does not dominate the maximal equivariant compactification
of the unit sphere. -/
theorem disproved : ¬ MegrelishviliReflexiveSphereMaximalCompactificationWeakBall := by
  intro h
  have h' := h W isReflexiveBanach_W separableSpace_W (IsoSOT W) (IsoSOT.isoSOTHomeomorph W)
    inferInstance (fun _ => rfl) (fun _ _ _ => rfl)
  obtain ⟨F, hF, hFf⟩ := h' (fun x => distExt x.val) ⟨
    (continuous_infDist_pt _).comp continuous_subtypeVal,
    ⟨2, fun x => by
      change |distExt x.val| ≤ 2
      rw [distExt, abs_of_nonneg infDist_nonneg]
      refine (infDist_le_dist_of_mem (mem_extremeSet_one_basis 0)).trans
        ((dist_le_norm_add_norm _ _).trans ?_)
      rw [x.property, norm_one_basis]
      norm_num⟩,
    fun ε hε => ⟨univ, isOpen_univ, mem_univ _, fun g _ x => by
      change |distExt (IsoSOT.toLIE g x.val) - distExt x.val| < ε
      rw [distExt_map, sub_self, abs_zero]
      exact hε⟩⟩
  have hlim := (@Continuous.tendsto _ ℝ
    (TopologicalSpace.induced (Subtype.val : {v : W | ‖v‖ ≤ 1} → W)
      (⨅ φ : W →L[ℝ] ℝ, TopologicalSpace.induced (φ : W → ℝ) inferInstance)) _ F hF
    ⟨(1, 0), norm_one_zero.le⟩).comp tendsto_weak_one_basis
  have h0 : Tendsto (fun _ : ℕ => (0 : ℝ)) atTop (𝓝 (F ⟨(1, 0), norm_one_zero.le⟩)) :=
    hlim.congr fun n => (hFf ⟨_, norm_one_basis n⟩).trans (distExt_one_basis n)
  have hval : F ⟨(1, 0), norm_one_zero.le⟩ = 0 := tendsto_nhds_unique h0 tendsto_const_nhds
  have hone := one_le_distExt_one_zero
  rw [← hFf ⟨_, norm_one_zero⟩] at hone
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp2409
