/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.EnvelopeExtension
public import TopologyByExample.Theorems.BanachCK.FiniteRank
import all TopologyByExample.Theorems.CantorBendixsonRank
import Mathlib.Topology.DiscreteSubset

/-!
# Lipschitz extension from compacta of finite Cantor–Bendixson rank

Let Y be a compact subspace of a compact Hausdorff space X. Suppose that
Y has finite Cantor–Bendixson rank. Restriction from X to Y admits a
Lipschitz section. We first extend from the derived set of Y by induction,
then use a difference of upper envelopes on the isolated points to correct
the remaining values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped NNReal ZeroAtInfty

namespace TopologyByExample.BanachCK

universe u

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {e : Y → X}

/-- A Lipschitz extension map for a closed set can be enlarged by a layer of isolated points. -/
theorem exists_lipschitz_extension_of_isolated_step (he : Continuous e)
    (hi : Function.Injective e) {D : Set Y} (hc : IsClosed D) [CompactSpace D]
    (ho : ∀ y ∉ D, IsOpen ({y} : Set Y)) {F : C(D, ℝ) → C(X, ℝ)} {c : ℝ≥0}
    (hF : LipschitzWith c F) (h : ∀ f y, F f (e y.val) = f y) :
    ∃ G : C(Y, ℝ) → C(X, ℝ), ∃ b : ℝ≥0, LipschitzWith b G ∧ ∀ f y, G f (e y) = f y := by
  have : DiscreteTopology (↥(Dᶜ)) := discreteTopology_subtype_iff'.mpr fun y hy ↦
    ⟨{y}, ho y hy, inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩
  obtain ⟨G, hG, hG'⟩ := exists_lipschitz_extension_isolated he hi (U := Dᶜ) ho
  let g := F ∘ restrictCLM D
  have hg := hF.comp (restrictCLM D).lipschitzWith
  let p : C(X, ℝ) →L[ℝ] C(Y, ℝ) := compCLM ⟨e, he⟩
  have hv (f : C(Y, ℝ)) : f - p (g f) ∈ restrictionKernel D := by
    refine mem_restrictionKernel_iff.mpr fun y hy ↦ ?_
    exact sub_eq_zero.mpr (h (restrictCLM D f) ⟨y, hy⟩).symm
  let v (f : C(Y, ℝ)) := restrictionKernelEquiv hc ⟨f - p (g f), hv f⟩
  have hl := (restrictionKernelEquiv hc).isometry.lipschitzWith.comp
    ((LipschitzWith.id.sub (p.lipschitzWith.comp hg)).subtype_mk hv)
  refine ⟨fun f ↦ g f + G (v f), _, hg.add (hG.comp hl), fun f y ↦ ?_⟩
  change g f (e y) + G (v f) (e y) = _
  by_cases hy : y ∈ D
  · rw [(hG' (v f)).2.2 y (not_not.mpr hy), add_zero]
    exact h (restrictCLM D f) ⟨y, hy⟩
  rw [show G (v f) (e y) = v f ⟨y, hy⟩ from (hG' (v f)).2.1 ⟨y, hy⟩]
  exact add_sub_cancel (g f (e y)) (f y)

/-- For every embedding of a compact space of finite rank into a compact Hausdorff space,
restriction of continuous real functions has a Lipschitz section. -/
theorem exists_lipschitz_extension_of_finiteRank [FiniteCantorBendixsonRankSpace Y]
    (he : Continuous e) (hi : Function.Injective e) :
    ∃ F : C(Y, ℝ) → C(X, ℝ), ∃ c : ℝ≥0, LipschitzWith c F ∧ ∀ f y, F f (e y) = f y := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := Y)
  suffices ∀ (k : ℕ) (Z : Type u) [TopologicalSpace Z] [CompactSpace Z] [T2Space Z],
      cbDerivedSetIter k (univ : Set Z) = ∅ → ∀ (j : Z → X), Continuous j →
      Function.Injective j → ∃ F : C(Z, ℝ) → C(X, ℝ), ∃ c : ℝ≥0, LipschitzWith c F ∧
        ∀ f z, F f (j z) = f z from this n Y hn e he hi
  intro k
  induction k with
  | zero =>
    intro Z _ _ _ h j _ _
    exact ⟨fun _ ↦ 0, 0, LipschitzWith.const _, fun _ z ↦
      ((show univ = (∅ : Set Z) from h) ▸ mem_univ z : z ∈ (∅ : Set Z)).elim⟩
  | succ k ih =>
    intro Z _ _ _ h j hj hji
    let D := cbDerivedSet (univ : Set Z)
    have hc : IsClosed D := isClosed_cbDerivedSet_univ
    have : CompactSpace D := isCompact_iff_compactSpace.mp hc.isCompact
    have hd : cbDerivedSetIter k (univ : Set D) = ∅ := by
      apply image_eq_empty (f := Subtype.val) |>.mp
      rw [cbDerivedSetIter_subtype_val, Subtype.coe_image_univ]
      exact (cbDerivedSetIter_succ_eq k univ).symm.trans h
    obtain ⟨_, _, hF, hr⟩ := ih D hd (j ∘ Subtype.val) (hj.comp continuous_subtypeVal)
      (hji.comp Subtype.val_injective)
    exact exists_lipschitz_extension_of_isolated_step hj hji hc
      (fun _ hz ↦ not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hz) hF hr

end TopologyByExample.BanachCK
