/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.ProximalHull
public import TopologyByExample.Theorems.Subspaces.RankRefinement
public import TopologyByExample.Theorems.Subspaces.FiniteSupport
import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Topology.Algebra.Indicator

/-!
# Locally compact scattered subspaces of countable height

A rank into a countable well-order isolates each point among points of at least
its rank. In a locally compact Hausdorff subspace of a proximal space these
isolating neighborhoods can be chosen compact open and point-finite. Their
indicators give an embedding into a finite-support product, so normality
implies countable paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {X Y R : Type*} [TopologicalSpace Y] [LinearOrder R]

-- An injective family of indicators detects neighborhoods via compactness
-- of the coordinate neighborhoods.
private theorem embed_indicators (K : Y → Set Y) (hk : ∀ y, IsCompact (K y))
    (hc : ∀ y, IsClopen (K y)) (hy : ∀ y, y ∈ K y)
    (hsep : ∀ x y, x ∈ K y → y ∈ K x → x = y)
    (hfin : ∀ x, {y | x ∈ K y}.Finite) :
    ∃ e : Y → Y → ℕ, IsEmbedding e ∧ ∀ x, {y | e x y ≠ 0}.Finite := by
  let e (x y : Y) := (K y).indicator (fun _ ↦ (1 : ℕ)) x
  have he : Continuous e := continuous_pi fun y ↦ (hc y).continuous_indicator continuous_const
  have active (x y : Y) : e x y ≠ 0 ↔ x ∈ K y := by
    by_cases h : x ∈ K y
    · rw [show e x y = 1 from indicator_of_mem h _]
      exact iff_of_true Nat.one_ne_zero h
    · exact iff_of_false (fun hn ↦ hn (indicator_of_notMem h _)) h
  have inj : Function.Injective e := by
    intro x y h
    apply hsep
    · exact (active x y).mp (by rw [h]; exact (active y y).mpr (hy y))
    · exact (active y x).mp (by rw [← h]; exact (active x x).mpr (hy x))
  refine ⟨e, ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm (he.tendsto x).le_comap ?_, inj⟩,
    fun x ↦ (hfin x).subset fun y h ↦ (active x y).mp h⟩
  intro S hS
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hS
  have him := (((hk x).diff ho).image he).isClosed
  have hmiss : e x ∉ e '' (K x \ U) := by
    rintro ⟨z, hz, heq⟩
    exact hz.2 (inj heq ▸ hx)
  have ha : IsOpen {p : Y → ℕ | p x ≠ 0} := isOpen_ne_fun (continuous_apply x) continuous_const
  refine mem_comap.mpr ⟨_, inter_mem (ha.mem_nhds ((active x x).mpr (hy x)))
    (him.isOpen_compl.mem_nhds hmiss), fun y h ↦ hu ?_⟩
  exact Classical.byContradiction fun hn ↦ h.2 ⟨y, ⟨(active y x).mp h.1, hn⟩, rfl⟩

variable [TopologicalSpace X] [ProximalSpace X] [T2Space Y] [WeaklyLocallyCompactSpace Y]
  [WellFoundedLT R] [Countable R] {f : Y → X}

/-- A locally compact Hausdorff subspace of countable scattered height in a
proximal space embeds in a product of discrete spaces with finite supports.
The given rank isolates each point among the points of at least its rank. -/
theorem finite_support_of_proximal_countableRank (hf : IsInducing f) (r : Y → R)
    (hr : ∀ y, ∀ᶠ z in 𝓝 y, z ≠ y → r z < r y) :
    ∃ e : Y → Y → ℕ, IsEmbedding e ∧ ∀ x, {y | e x y ≠ 0}.Finite := by
  have : ScatteredSpace Y := by
    apply scatteredSpace_iff_exists_isolated.mpr
    intro S hs
    obtain ⟨x, hx, he⟩ := wellFounded_lt.min_mem (r '' S) (hs.image r)
    refine ⟨x, hx, _, hr x, fun z hz ↦ ?_⟩
    exact Classical.byContradiction fun hn ↦ wellFounded_lt.not_lt_min (r '' S)
      (mem_image_of_mem r hz.2) (he ▸ hz.1 hn)
  have ex (y : Y) : ∃ K, IsCompact K ∧ IsClopen K ∧ y ∈ K ∧
      ∀ z ∈ K, z ≠ y → r z < r y := by
    obtain ⟨D, hd, hdy⟩ := exists_compact_mem_nhds y
    obtain ⟨K, ⟨hk, hy⟩, hs⟩ := (nhds_basis_isClopen y).mem_iff.mp (inter_mem hdy (hr y))
    exact ⟨K, hd.of_isClosed_subset hk.isClosed (hs.trans inter_subset_left), hk, hy,
      fun z hz ↦ (hs hz).2⟩
  choose K hk hc hy hlt using ex
  obtain ⟨H, hH, hclosed⟩ := closure_rules_of_proximal hf r fun y ↦
    (hr y).mono fun z hz he ↦ Classical.byContradiction fun hn ↦ (hz hn).ne he
  obtain ⟨U, hu, hfin⟩ := pointFinite_clopen_of_closure_rules r K hk hc hy hlt hH hclosed
  refine embed_indicators U (fun y ↦ (hu y).1) (fun y ↦ (hu y).2.1)
    (fun y ↦ (hu y).2.2.1) (fun x y hxy hyx ↦ ?_) hfin
  by_contra hn
  exact (hlt y x ((hu y).2.2.2 hxy) hn).asymm (hlt x y ((hu x).2.2.2 hyx) (Ne.symm hn))

/-- A normal locally compact Hausdorff subspace of countable scattered height
in a proximal space is countably paracompact. -/
theorem countablyParacompact_of_proximal_countableRank [NormalSpace Y] (hf : IsInducing f)
    (r : Y → R) (hr : ∀ y, ∀ᶠ z in 𝓝 y, z ≠ y → r z < r y) :
    CountablyParacompactSpace Y := by
  obtain ⟨e, he, hs⟩ := finite_support_of_proximal_countableRank hf r hr
  exact countablyParacompact_of_finite_support he.isInducing (fun _ ↦ 0) hs

end TopologyByExample.Subspaces
