/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniformPathFamilies
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Uniform pathwise connectedness and the Cantor fan

For a nonempty compact metric space, uniform pathwise connectedness is
equivalent to being a continuous image of the cone on the Cantor set.
We use the model of the cone as a one-point compactification of the
half-open cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open scoped unitInterval OnePoint

namespace TopologyByExample

/-- Collapsing the nonempty remainder of an open subspace in a compact Hausdorff
space gives its one-point compactification. -/
theorem exists_onePointQuotient {D Z : Type*} [TopologicalSpace D] [T2Space D]
    [TopologicalSpace Z] [CompactSpace Z] [T2Space Z] {e : D → Z} (he : IsOpenEmbedding e)
    (hr : (range e)ᶜ.Nonempty) :
    ∃ q : Z → OnePoint D, IsQuotientMap q ∧ (∀ d, q (e d) = d) ∧ ∀ z ∉ range e, q z = ∞ := by
  let q : Z → OnePoint D := Function.extend e (↑) (fun _ ↦ ∞)
  have hq (d : D) : q (e d) = d := he.injective.extend_apply _ _ d
  have hinf (z : Z) (h : z ∉ range e) : q z = ∞ := extend_apply' _ _ _ h
  have hs : Surjective q := by
    intro d
    induction d using OnePoint.rec with
    | coe d => exact ⟨e d, hq d⟩
    | infty =>
      obtain ⟨z, hz⟩ := hr
      exact ⟨z, hinf z hz⟩
  have hpre (s : Set (OnePoint D)) (hn : ∞ ∉ s) :
      q ⁻¹' s = e '' ((↑) ⁻¹' s : Set D) := by
    ext z
    by_cases hz : z ∈ range e
    · obtain ⟨d, rfl⟩ := hz
      rw [mem_preimage, hq, he.injective.mem_set_image]
      rfl
    · exact iff_of_false (fun h ↦ hn (hinf z hz ▸ (show q z ∈ s from h)))
        (fun h ↦ hz (image_subset_range _ _ h))
  have hc : Continuous q := by
    apply continuous_def.mpr
    intro s ho
    by_cases h : ∞ ∈ s
    · rw [← isClosed_compl_iff, ← preimage_compl, hpre sᶜ (notMem_compl_iff.mpr h)]
      exact (((OnePoint.isOpen_def.mp ho).1 h).image he.continuous).isClosed
    · rw [hpre s h]
      exact he.isOpenMap _ ((OnePoint.isOpen_def.mp ho).2)
  let _ : LocallyCompactSpace D := he.locallyCompactSpace
  exact ⟨q, IsQuotientMap.of_surjective_continuous hs hc, hq, hinf⟩

namespace UniformPaths

/-- A space is an image of the cone on a nonempty compact Hausdorff space
exactly when it is covered by a continuous family of paths to a common point
indexed by that space. -/
theorem cone_image_iff {D X : Type*} [TopologicalSpace D] [T2Space D] [CompactSpace D]
    [Nonempty D] [TopologicalSpace X] :
    (∃ f : OnePoint (D × ↥(Ico (0 : ℝ) 1)) → X, Continuous f ∧ Surjective f) ↔
    ∃ (a : X) (F : D × I → X), Continuous F ∧ Surjective F ∧ ∀ c, F (c, 1) = a := by
  let e : D × ↥(Ico (0 : ℝ) 1) → D × I := Prod.map id (inclusion Ico_subset_Icc_self)
  have he : IsOpenEmbedding e := by
    refine IsOpenEmbedding.id.prodMap (.inclusion _ ?_)
    rw [show (Subtype.val ⁻¹' Ico (0 : ℝ) 1 : Set I) = {t : I | (t : ℝ) < 1} from
      Set.ext fun t ↦ and_iff_right t.property.1]
    exact isOpen_lt continuous_subtypeVal continuous_const
  have he' (d : D) (t : I) : (d, t) ∈ range e ↔ (t : ℝ) < 1 := by
    constructor
    · rintro ⟨⟨_, u⟩, hu⟩
      have htu : t = inclusion Ico_subset_Icc_self u := (congrArg Prod.snd hu).symm
      rw [htu]
      exact u.property.2
    exact fun ht ↦ ⟨(d, ⟨t, t.property.1, ht⟩), rfl⟩
  have ht (d : D) : (d, (1 : I)) ∉ range e := mt (he' d _).mp (lt_irrefl (1 : ℝ))
  obtain ⟨q, hq, heq, hinf⟩ := exists_onePointQuotient he
    ⟨(Classical.arbitrary D, 1), ht _⟩
  constructor
  · rintro ⟨f, hf, hs⟩
    exact ⟨f ∞, f ∘ q, hf.comp hq.continuous, hs.comp hq.surjective,
      fun d ↦ congrArg f (hinf _ (ht d))⟩
  · rintro ⟨a, F, hf, hs, hf₁⟩
    let f (z : OnePoint (D × ↥(Ico (0 : ℝ) 1))) := z.elim a (F ∘ e)
    have hcomp : f ∘ q = F := by
      funext p
      by_cases hp : p ∈ range e
      · obtain ⟨d, rfl⟩ := hp
        rw [Function.comp_apply, heq]
        rfl
      rw [Function.comp_apply, hinf _ hp]
      obtain ⟨d, t⟩ := p
      have ht₁ : t = 1 := Subtype.ext (le_antisymm t.property.2
        (le_of_not_gt (mt (he' d t).mpr hp)))
      rw [ht₁, hf₁]
      rfl
    exact ⟨f, hq.continuous_iff.mpr (by rwa [hcomp]),
      Surjective.of_comp (show Surjective (f ∘ q) by rwa [hcomp])⟩

/-- A nonempty compact metric space is uniformly pathwise connected if and
only if it is a continuous image of the Cantor fan. -/
theorem uniformlyPathwiseConnected_iff_cantorFanImage (X : Type*) [MetricSpace X]
    [CompactSpace X] [Nonempty X] :
    UniformlyPathwiseConnected X ↔
      ∃ f : OnePoint ((ℕ → Bool) × ↥(Ico (0 : ℝ) 1)) → X, Continuous f ∧ Surjective f := by
  rw [cone_image_iff]
  constructor
  · intro h
    let a := Classical.arbitrary X
    obtain ⟨F, hf, hs, ht⟩ := h.cantor_family a a
    exact ⟨a, F, hf, hs, fun c ↦ (ht c).2⟩
  · rintro ⟨a, F, hf, hs, ht⟩
    let _ : MetricSpace (ℕ → Bool) := PiNat.metricSpace
    exact uniformlyPathwiseConnected_of_family hf hs ht

end UniformPaths

end TopologyByExample
