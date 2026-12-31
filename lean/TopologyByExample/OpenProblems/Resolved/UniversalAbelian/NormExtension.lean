/-
Copyright (c) 2026 Deklan Webster and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Completion
public import Mathlib.Analysis.Normed.Group.Seminorm
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import TopologyByExample.OpenProblems.Resolved.UniversalMetric

/-!
# Extending universal seminorms to the completion

The homomorphism on the free generators preserves all distances for the
chosen seminorm. Its limits along approximating sequences define an
additive map on the full group. This adapts the limit and density
arguments from UniversalMetric and NormCompletion, written by Claude
Opus 5.6 (Anthropic's AI model) under Deklan Webster's direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.UniversalAbelian

open TopologicalSpace

private theorem extend_dense {W X B : Type} [AddCommGroup W] [SeminormedAddCommGroup X]
    [NormedAddCommGroup B] [CompleteSpace B] (g : W →+ X) (f : W →+ B)
    (hf : ∀ w, ‖f w‖ = ‖g w‖) (hg : DenseRange g) :
    ∃ e : X →+ B, ∀ x, ‖e x‖ = ‖x‖ := by
  have hd (v w : W) : dist (f v) (f w) = dist (g v) (g w) := by
    rw [dist_eq_norm, dist_eq_norm, ← map_sub, ← map_sub, hf]
  have hseq (x : X) : ∃ a : ℕ → W, Tendsto (fun n ↦ g (a n)) atTop (𝓝 x) := by
    obtain ⟨z, hz, he⟩ := mem_closure_iff_seq_limit.mp (hg x)
    choose a ha using hz
    exact ⟨a, by simpa only [ha] using he⟩
  choose a ha using hseq
  have hlim (x : X) : ∃ y, Tendsto (fun n ↦ f (a x n)) atTop (𝓝 y) := by
    refine cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff.mpr ?_)
    simpa only [hd] using Metric.cauchySeq_iff.mp (ha x).cauchySeq
  choose e he using hlim
  have hadd (x y : X) : e (x + y) = e x + e y := by
    apply dist_eq_zero.mp
    refine tendsto_nhds_unique ((he (x + y)).dist ((he x).add (he y))) ?_
    simpa only [← map_add, hd, dist_self] using
      (ha (x + y)).dist ((ha x).add (ha y))
  refine ⟨AddMonoidHom.mk' e hadd, fun x ↦ ?_⟩
  refine tendsto_nhds_unique (he x).norm ?_
  simpa only [hf] using (ha x).norm

private theorem extend_seminorm {W X B : Type} [AddCommGroup W] [AddCommGroup X]
    [NormedAddCommGroup B] [CompleteSpace B] (p : AddGroupSeminorm X)
    (g : W →+ X) (f : W →+ B) (hf : ∀ w, ‖f w‖ = p (g w))
    (hg : ∀ x, ∀ ε > 0, ∃ w, p (x - g w) < ε) :
    ∃ e : X →+ B, ∀ x, ‖e x‖ = p x := by
  let : SeminormedAddCommGroup X := p.toSeminormedAddCommGroup
  refine extend_dense g f hf fun x ↦ Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨w, hw⟩ := hg x ε hε
  exact ⟨g w, mem_range_self w, by rw [dist_eq_norm]; exact hw⟩

variable {κ : Cardinal.{0}}

private theorem dense_generators {Labels : Type} (hI : #Labels = κ)
    (X : Type) [AddCommGroup X] [TopologicalSpace X]
    (hx : topWeight X ≤ κ) : ∃ g : (Labels →₀ ℤ) →+ X, DenseRange g := by
  obtain ⟨D, hd, hD⟩ := UniversalMetric.exists_dense X
  let : Nonempty D := hd.nonempty.to_subtype
  obtain ⟨j⟩ : Nonempty (D ↪ Labels) := by
    change #D ≤ #Labels
    rw [hI]
    exact hD.trans hx
  let s (i : Labels) := (invFun j i).val
  let g : (Labels →₀ ℤ) →+ X := Finsupp.liftAddHom fun i ↦ zmultiplesHom X (s i)
  refine ⟨g, hd.mono fun x hx ↦ ⟨Finsupp.single (j ⟨x, hx⟩) 1, ?_⟩⟩
  simp [g, s, leftInverse_invFun j.injective _]

/-- Completion of a group realizing every seminorm on the free group of
rank κ realizes every continuous seminorm on an abelian group of weight
at most κ. -/
theorem extend (hκ : ℵ₀ ≤ κ) {I : Type} (hI : #I = κ) (A : Type)
    [SeminormedAddCommGroup A] (ha : #A ≤ κ)
    (huniv : ∀ p : AddGroupSeminorm (I →₀ ℤ),
      ∃ f : (I →₀ ℤ) →+ A, ∀ x, ‖f x‖ = p x) :
    ∃ (B : Type) (_ : NormedAddCommGroup B), topWeight B ≤ κ ∧
      ∀ (X : Type) [AddCommGroup X] [TopologicalSpace X] [IsTopologicalAddGroup X] [T2Space X],
      topWeight X ≤ κ → ∀ p : AddGroupSeminorm X, Continuous p →
        ∃ f : X →+ B, ∀ x, ‖f x‖ = p x := by
  refine ⟨UniformSpace.Completion A, inferInstance,
    UniversalMetric.topWeight_le hκ UniformSpace.Completion.denseRange_coe ha,
    fun X _ _ _ _ hx p hp ↦ ?_⟩
  obtain ⟨g, hg⟩ := dense_generators hI X hx
  obtain ⟨f, hf⟩ := huniv (p.comp g)
  refine extend_seminorm p g (UniformSpace.Completion.toCompl.comp f) ?_ ?_
  · intro w
    exact (UniformSpace.Completion.norm_coe (f w)).trans (hf w)
  intro x ε hε
  have ho : IsOpen {y | p (x - y) < ε} :=
    isOpen_lt (hp.comp (continuous_const.sub continuous_id)) continuous_const
  have hn : x ∈ {y | p (x - y) < ε} := by simpa using hε
  obtain ⟨_, hy, w, rfl⟩ :=
    (show Dense (range g) from hg).inter_open_nonempty _ ho ⟨x, hn⟩
  exact ⟨w, hy⟩

end TopologyByExample.OpenProblems.Resolved.UniversalAbelian
