/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Schedule
public import Mathlib.Topology.UniformSpace.UniformApproximation
import Mathlib.Tactic.Linarith

/-!
# Uniform convergence on both sides of a homeomorphism

The forward estimate telescopes. For the inverses, all changes after a given stage
are walks in the collars then unallocated. The largest native radius in this tail
tends to zero. Uniform convergence in both directions gives a homeomorphic limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

section

variable {X : Type} [MetricSpace X] [CompleteSpace X]

private theorem limit {F : ℕ → X → X} (h : UniformCauchySeqOn F atTop univ) :
    ∃ f, TendstoUniformly F f atTop := by
  choose f hf using fun x ↦ cauchySeq_tendsto_of_complete (h.cauchySeq (mem_univ x))
  exact ⟨f, tendstoUniformlyOn_univ.mp
    (h.tendstoUniformlyOn_of_tendsto (fun _ _ ↦ hf _))⟩

/-- A uniformly Cauchy sequence of homeomorphisms with uniformly Cauchy inverses
on a complete metric space converges to a homeomorphism. -/
theorem homeo_limit (F : ℕ → X ≃ₜ X)
    (h₁ : UniformCauchySeqOn (fun n ↦ ⇑(F n)) atTop univ)
    (h₂ : UniformCauchySeqOn (fun n ↦ ⇑(F n).symm) atTop univ) :
    ∃ e : X ≃ₜ X, TendstoUniformly (fun n ↦ ⇑(F n)) e atTop ∧
      TendstoUniformly (fun n ↦ ⇑(F n).symm) e.symm atTop := by
  obtain ⟨f, hf⟩ := limit h₁
  obtain ⟨g, hg⟩ := limit h₂
  have hc := hf.continuous (Eventually.of_forall (fun i ↦ (F i).continuous)).frequently
  have hd := hg.continuous (Eventually.of_forall (fun i ↦ (F i).symm.continuous)).frequently
  have hl : LeftInverse g f := by
    intro x
    have ht := hg.tendsto_comp hd.continuousAt (hf.tendsto_at x)
    exact tendsto_nhds_unique ht (by simp)
  have hr : RightInverse g f := by
    intro x
    have ht := hf.tendsto_comp hc.continuousAt (hg.tendsto_at x)
    exact tendsto_nhds_unique ht (by simp)
  exact ⟨⟨⟨f, g, hl, hr⟩, hc, hd⟩, hf, hg⟩

end

namespace Run

variable {M : Set P} (R : Run M)

theorem dist_bound {m n : ℕ} (h : n ≤ m) (x : P) :
    dist ((R.level n).H x) ((R.level m).H x) ≤
      24 * (OpenApproximation.scale n - OpenApproximation.scale m) := by
  induction m, h using Nat.le_induction with
  | base => simp
  | succ m _ ih =>
    rw [OpenApproximation.scale_succ]
    linarith [dist_triangle ((R.level n).H x) ((R.level m).H x) ((R.level (m + 1)).H x),
      (R.progress m).close x]

theorem cauchy :
    UniformCauchySeqOn (fun n ↦ ⇑(R.level n).H) atTop univ := by
  apply Metric.uniformCauchySeqOn_iff.mpr
  intro ε hε
  obtain ⟨N, hN⟩ := (OpenApproximation.scale_zero.eventually
    (gt_mem_nhds (show 0 < ε / 48 by linarith))).exists
  refine ⟨N, ?_⟩
  intro m hm n hn x _
  have hv : OpenApproximation.scale N < ε / 48 := hN
  linarith [R.dist_bound hm x, R.dist_bound hn x, OpenApproximation.scale_pos m,
    OpenApproximation.scale_pos n, dist_comm ((R.level N).H x) ((R.level m).H x),
    dist_triangle ((R.level m).H x) ((R.level N).H x) ((R.level n).H x)]

theorem walk {m n : ℕ} (h : n ≤ m) (x : P) :
    Walk (R.level n).todo ((R.level n).H.symm x) ((R.level m).H.symm x) := by
  induction m, h using Nat.le_induction with
  | base => exact .refl _
  | succ m h ih => exact ih.trans (((R.progress m).inverse x).mono (R.todo_anti h))

theorem cauchy_inverse :
    UniformCauchySeqOn (fun n ↦ ⇑(R.level n).H.symm) atTop univ := by
  apply Metric.uniformCauchySeqOn_iff.mpr
  intro ε hε
  have hlarge : ∀ᶠ n in atTop, ∀ D ∈ {E ∈ holes | ε / 2 ≤ 2 * E.r},
      D ∈ (R.level n).I := by
    rw [(finite_large (half_pos hε)).eventually_all]
    intro D hd
    obtain ⟨n, hn⟩ := R.exhaustive hd.1
    exact (eventually_ge_atTop n).mono fun m hm ↦ R.monotone hm hn
  obtain ⟨N, hN⟩ := hlarge.exists
  refine ⟨N, ?_⟩
  intro m hm n hn x _
  exact ((R.walk hm x).symm.trans (R.walk hn x)).small sdiff_subset hε
    (fun D hd ↦ lt_of_not_ge fun h ↦ hd.2 (hN D ⟨hd.1, h⟩))

/-- The limiting plane homeomorphism of one side of the matching. -/
theorem converges :
    ∃ e : P ≃ₜ P, TendstoUniformly (fun n ↦ ⇑(R.level n).H) e atTop ∧
      TendstoUniformly (fun n ↦ ⇑(R.level n).H.symm) e.symm atTop :=
  homeo_limit _ R.cauchy R.cauchy_inverse

end Run

end TopologyByExample.CarpetMatching
