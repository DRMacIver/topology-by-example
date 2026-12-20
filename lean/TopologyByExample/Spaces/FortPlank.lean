/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.ParacompactRealcompactness

/-!
# The punctured product of two Fort spaces

Every continuous real-valued function has a limit along the countable edge of the
deleted plank. The edge itself converges only to the missing corner.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample.FortPlank

variable {A : Type} [TopologicalSpace A] [DiscreteTopology A]

private abbrev Punctured (A : Type) :=
  ↥({(∞, ∞)}ᶜ : Set (OnePoint ℕ × OnePoint A))

private def row (n : ℕ) (y : OnePoint A) : Punctured A :=
  ⟨(n, y), fun he ↦ OnePoint.coe_ne_infty n (congrArg Prod.fst he)⟩

private def column (a : A) (x : OnePoint ℕ) : Punctured A :=
  ⟨(x, a), fun he ↦ OnePoint.coe_ne_infty a (congrArg Prod.snd he)⟩

private def edge (n : ℕ) : Punctured A := row n ∞

private theorem edge_real [Uncountable A] :
    RealConvergent (map (edge (A := A)) atTop) := by
  intro f
  let bad (n : ℕ) := {a : A | f (row n a) ≠ f (edge n)}
  have hc (n : ℕ) : (bad n).Countable := by
    have hr : Continuous (row (A := A) n) :=
      (continuous_const.prodMk continuous_id).subtype_mk _
    have ht : Tendsto (fun a : A ↦ f (row n a)) cofinite (𝓝 (f (edge n))) :=
      (OnePoint.continuous_iff_from_discrete _).mp (f.continuous.comp hr)
    simpa only [ker_nhds] using! ht.countable_compl_preimage_ker
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, bad n := by
    by_contra! hall
    exact not_countable_univ ((countable_iUnion hc).mono fun a _ ↦ hall a)
  have he : f ∘ edge = (fun n : ℕ ↦ f (column a n)) := by
    funext n
    exact Eq.symm (Classical.byContradiction fun h ↦ ha (mem_iUnion.mpr ⟨n, h⟩))
  have hcol : Continuous (column a) :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  refine ⟨f (column a ∞), ?_⟩
  rw [tendsto_map'_iff, he]
  exact (OnePoint.continuous_iff_from_nat _).mp (f.continuous.comp hcol)

/-- Deleting the corner of an uncountable Fort plank destroys realcompactness. -/
theorem not_realcompact [Uncountable A] :
    ¬RealcompactSpace ↥({(∞, ∞)}ᶜ : Set (OnePoint ℕ × OnePoint A)) := by
  intro h
  obtain ⟨p, hp⟩ := (edge_real (A := A)).exists_tendsto_of_realcompactSpace continuous_id
  have ht : Tendsto (fun n : ℕ ↦ ((n : OnePoint ℕ), (∞ : OnePoint A))) atTop (𝓝 p.val) :=
    ((continuous_subtypeVal.tendsto p).comp hp).comp tendsto_map
  have hs : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 ∞) :=
    (OnePoint.continuous_iff_from_nat id).mp continuous_id
  exact p.property (tendsto_nhds_unique ht (hs.prodMk_nhds tendsto_const_nhds))

/-- The compact product of the two Fort spaces is not hereditarily realcompact. -/
theorem not_hereditary : ¬HereditarilyRealcompactSpace
    (OnePoint ℕ × OnePoint (WithDiscreteTopology ℝ)) := by
  have : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  exact fun h ↦ not_realcompact (h.out _)

end TopologyByExample.FortPlank
