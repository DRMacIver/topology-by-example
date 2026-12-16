/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
public import TopologyByExample.Spaces.RealAndMetric.Bundle07
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# The continuum cube with one point removed

The punctured cube has compact faces meeting any given countable family of nonempty
open sets. It also contains the diagonal sequence line as a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal TopologicalSpace
open scoped OnePoint

namespace TopologyByExample

open OpenProblems.Solutions.Sweep30E2Constructions

/-- The continuum power of the unit interval with the zero vector removed. -/
abbrev PuncturedContinuumCube := ContinuumCubePunctured

namespace PuncturedContinuumCube

/-- Any countable family of nonempty open sets meets a common compact face. -/
theorem compact_transversal (U : ℕ → Set PuncturedContinuumCube) (ho : ∀ n, IsOpen (U n))
    (hne : ∀ n, (U n).Nonempty) :
    ∃ K : Set PuncturedContinuumCube, IsCompact K ∧ ∀ n, (K ∩ U n).Nonempty := by
  classical
  let V (n : ℕ) : Set ContinuumCube := Subtype.val '' U n
  have hv (n : ℕ) : IsOpen (V n) :=
    ContinuumCubePunctured.isOpen_carrier.isOpenEmbedding_subtypeVal.isOpenMap _ (ho n)
  choose x hx using hne
  have hc (n : ℕ) : ∃ F : Finset unitInterval,
      ∀ y : ContinuumCube, (∀ i ∈ F, y i = (x n).val i) → y ∈ V n := by
    obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp (hv n) (x n).val ⟨_, hx n, rfl⟩
    exact ⟨F, fun y hy ↦ hs fun i hi ↦ (hy i hi).symm ▸ (hw i hi).2⟩
  choose F hF using hc
  have hcount := countable_iUnion fun n ↦ (F n).countable_toSet
  have hne : ∃ j : unitInterval, j ∉ ⋃ n, (F n : Set unitInterval) := by
    by_contra! hall
    have h := hcount.mono (show Set.univ ⊆ ⋃ n, (F n : Set unitInterval) from fun i _ ↦ hall i)
    exact aleph0_lt_continuum.not_ge (by simpa only [mk_univ, mk_unitInterval] using h.le_aleph0)
  obtain ⟨j, hj⟩ := hne
  let K : Set PuncturedContinuumCube := {y | y.val j = 1}
  refine ⟨K, ?_, fun n ↦ ?_⟩
  · rw [IsEmbedding.subtypeVal.isCompact_iff]
    have he : Subtype.val '' K = {y : ContinuumCube | y j = 1} := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact hz
      · intro hy
        have hn : y ≠ fun _ ↦ 0 := fun e ↦
          zero_ne_one ((congrFun e j).symm.trans hy)
        exact ⟨⟨y, hn⟩, hy, rfl⟩
    rw [he]
    exact (isClosed_eq (continuous_apply j) continuous_const).isCompact
  · let y := Function.update (x n).val j 1
    have hy : y ∈ V n := hF n y fun i hi ↦
      Function.update_of_ne (show i ≠ j from fun e ↦ hj (mem_iUnion.mpr ⟨n, e ▸ hi⟩)) _ _
    obtain ⟨z, hz, he⟩ := hy
    refine ⟨z, ?_, hz⟩
    change z.val j = 1
    rw [he, show y j = 1 from Function.update_self ..]

/-- Every continuous real function is bounded on the punctured cube. -/
theorem pseudocompactSpace : PseudocompactSpace PuncturedContinuumCube := by
  refine ⟨fun f ↦ ?_⟩
  suffices ∃ M : ℝ, ∀ x, |f x| ≤ M by
    obtain ⟨M, hM⟩ := this
    exact ⟨⟨M, forall_mem_range.mpr fun x ↦ (abs_le.mp (hM x)).2⟩,
      ⟨-M, forall_mem_range.mpr fun x ↦ (abs_le.mp (hM x)).1⟩⟩
  by_contra! h
  obtain ⟨K, hc, hu⟩ := compact_transversal (fun n ↦ {x | (n : ℝ) < |f x|})
    (fun _ ↦ isOpen_lt continuous_const f.continuous.abs) (fun n ↦ h n)
  obtain ⟨M, hM⟩ := (hc.image f.continuous.abs).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt M
  obtain ⟨x, hx, hnx⟩ := hu n
  exact hn.not_ge ((show (n : ℝ) < |f x| from hnx).le.trans (hM (mem_image_of_mem _ hx)))

open DiagonalSequenceLine

/-- Use the clopen basic sets of the line as coordinates on its one-point compactification. -/
private theorem compact_embedding :
    ∃ f : OnePoint DiagonalSequenceLine → ContinuumCube,
      IsClosedEmbedding f ∧ f ∞ = fun _ ↦ 0 := by
  classical
  have he : #(ℕ × DiagonalSequenceLine) = #unitInterval := by
    simp only [mk_prod, lift_id, mk_nat, cardinality, aleph0_mul_continuum, mk_unitInterval]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let B (p : ℕ × DiagonalSequenceLine) : Set (OnePoint DiagonalSequenceLine) :=
    (↑) '' basic p.2 p.1
  have hb (p : ℕ × DiagonalSequenceLine) : IsClopen (B p) :=
    ⟨OnePoint.isClosed_image_coe.mpr ⟨(basic_compact _ _).isClosed, basic_compact _ _⟩,
      OnePoint.isOpen_image_coe.mpr (basic_open _ _)⟩
  let f (x : OnePoint DiagonalSequenceLine) : ContinuumCube :=
    fun i ↦ (B (e.symm i)).indicator (fun _ ↦ (1 : unitInterval)) x
  have hc : Continuous f :=
    continuous_pi fun i ↦ (hb (e.symm i)).continuous_indicator continuous_const
  have hzero : f ∞ = fun _ ↦ 0 :=
    funext fun _ ↦ indicator_of_notMem OnePoint.infty_notMem_image_coe _
  have sep (x : DiagonalSequenceLine) (y : OnePoint DiagonalSequenceLine)
      (hne : (x : OnePoint DiagonalSequenceLine) ≠ y) : f x ≠ f y := by
    have hu : ((↑) : DiagonalSequenceLine → OnePoint DiagonalSequenceLine) ⁻¹' {y}ᶜ ∈ 𝓝 x :=
      OnePoint.continuous_coe.continuousAt (isClosed_singleton.isOpen_compl.mem_nhds hne)
    obtain ⟨n, -, hn⟩ := (nhds_basis x).mem_iff.mp hu
    have hx : (x : OnePoint DiagonalSequenceLine) ∈ B (n, x) :=
      mem_image_of_mem _ (mem_insert _ _)
    have hy : y ∉ B (n, x) := by
      rintro ⟨z, hz, heq⟩
      exact hn hz heq
    intro hh
    have h := congrFun hh (e (n, x))
    simp only [f, Equiv.symm_apply_apply, indicator_of_mem hx, indicator_of_notMem hy] at h
    exact one_ne_zero h
  refine ⟨f, hc.isClosedEmbedding ?_, hzero⟩
  intro x y h
  by_contra hn
  cases x with
  | coe x => exact sep x y hn h
  | infty =>
    cases y with
    | coe y => exact sep y ∞ (OnePoint.coe_ne_infty y) h.symm
    | infty => exact hn rfl

/-- The diagonal sequence line embeds as a closed subspace of the punctured cube. -/
theorem closed_copy :
    ∃ e : DiagonalSequenceLine → PuncturedContinuumCube, IsClosedEmbedding e := by
  obtain ⟨f, hf, hzero⟩ := compact_embedding
  let e (x : DiagonalSequenceLine) : PuncturedContinuumCube :=
    ⟨f x, fun h ↦ OnePoint.coe_ne_infty x (hf.injective (h.trans hzero.symm))⟩
  refine ⟨e, ?_, ?_⟩
  · exact IsEmbedding.subtypeVal.of_comp_iff.mp
      (hf.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding)
  · have he : range e = Subtype.val ⁻¹' range f := by
      ext y
      constructor
      · rintro ⟨x, rfl⟩
        exact ⟨x, rfl⟩
      · rintro ⟨x, hx⟩
        cases x with
        | infty => exact (y.property (hx.symm.trans hzero)).elim
        | coe x => exact ⟨x, Subtype.ext hx⟩
    rw [he]
    exact hf.isClosed_range.preimage continuous_subtypeVal

/-- Countable metacompactness would pass to the closed copy of the diagonal sequence line. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace PuncturedContinuumCube := by
  intro h
  obtain ⟨_, he⟩ := closed_copy
  exact DiagonalSequenceLine.not_countablyMetacompactSpace he.countablyMetacompactSpace

end PuncturedContinuumCube
end TopologyByExample
