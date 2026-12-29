/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLines
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Topology.Homeomorph.Lemmas
import TopologyByExample.Theorems.FixedPointAffineApprox
import Mathlib.Topology.TietzeExtension

/-!
# Embeddings lying on finitely many lines in a chart

We keep the original compact parameter space when restricting an
embedding to smaller pieces or moving it by an ambient homeomorphism.
Any continuous map of the parameter space to Euclidean space can be
approximated by one landing on finitely many lines.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P Q X : Type} [TopologicalSpace P] [TopologicalSpace Q]
  [TopologicalSpace X]
local notation "V" => (Fin m → ℝ)

/-- An embedding represented by a closed subset of finitely many lines
inside the open unit ball of a Euclidean chart. -/
@[expose] def OnChartLines (m : ℕ) (b : P → X) : Prop :=
  ∃ (e : (Fin m → ℝ) → X) (a : P → Fin m → ℝ), IsOpenEmbedding e ∧
    IsClosedEmbedding a ∧ OnLines (range a) ∧ ∀ x, ‖a x‖ < 1 ∧ e (a x) = b x

namespace OnChartLines

variable {b : P → X}

theorem embedding (h : OnChartLines m b) : IsEmbedding b := by
  obtain ⟨e, a, he, ha, -, hb⟩ := h
  rw [show b = e ∘ a from funext fun x ↦ (hb x).2.symm]
  exact he.isEmbedding.comp ha.isEmbedding

theorem restrict (h : OnChartLines m b) {f : Q → P} (hf : IsClosedEmbedding f) :
    OnChartLines m (b ∘ f) := by
  obtain ⟨e, a, he, ha, hG, hb⟩ := h
  exact ⟨e, a ∘ f, he, ha.comp hf, hG.mono (range_comp_subset_range _ _),
    fun x ↦ hb (f x)⟩

theorem move (h : OnChartLines m b) (ψ : X ≃ₜ X) : OnChartLines m (ψ ∘ b) := by
  obtain ⟨e, a, he, ha, hG, hb⟩ := h
  exact ⟨ψ ∘ e, a, ψ.isOpenEmbedding.comp he, ha, hG,
    fun x ↦ ⟨(hb x).1, congrArg ψ (hb x).2⟩⟩

/-- The parameter space of such a compact embedding admits arbitrary
uniform approximations into finite unions of Euclidean lines. -/
theorem approximate [CompactSpace P] [NeZero m] (h : OnChartLines m b) {n : ℕ}
    {g : P → Fin n → ℝ} (hg : Continuous g) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : P → Fin n → ℝ, Continuous p ∧ OnLines (range p) ∧
      ∀ x, dist (p x) (g x) < ε := by
  obtain ⟨e, a, he, ha, hG, hb⟩ := h
  obtain ⟨f, hf⟩ := ContinuousMap.exists_extension' ha (⟨g, hg⟩ : C(P, Fin n → ℝ))
  obtain ⟨q, hq, hq', hq''⟩ := approximate_affine (isCompact_range ha.continuous)
    f.continuous.continuousOn hε
  refine ⟨q ∘ a, hq.comp ha.continuous, ?_, fun x ↦ ?_⟩
  · obtain ⟨S, hs, hS⟩ := hG.graph hq'
    let π (p : ((V × (Fin n → ℝ)) × (V × (Fin n → ℝ)))) := (p.1.2, p.2.2)
    refine ⟨π '' S, hs.image π, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨p, hp, t, ht⟩ := hS _ (mem_image_of_mem _ (mem_range_self x))
    exact ⟨π p, mem_image_of_mem _ hp, t, congrArg Prod.snd ht⟩
  · rw [← show f (a x) = g x from congrFun hf x]
    exact (hq'' _ (mem_range_self x)).2

end OnChartLines

end TopologyByExample.FixedPointIndex
