/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Algebra.Module.Submodule.Ker
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.RingTheory.Noetherian.Basic
public import Mathlib.Topology.ClopenBox
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Semicontinuity.Basic
public import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle08
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle13
public import TopologyByExample.Spaces.General.Bundle19
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
public import TopologyByExample.Spaces.Polish.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle13
public import TopologyByExample.Spaces.Polish.Bundle14
public import TopologyByExample.Spaces.Polish.Bundle16
import all TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle06
public import TopologyByExample.Spaces.SetTheoretic.Bundle10
import all TopologyByExample.Spaces.SetTheoretic.Bundle10
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle04
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
import TopologyByExample.Theorems.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle12
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.General.Bundle28`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BaseLevels
section _Consolidated_001

/-!
# Developments and countably many locally finite families

A development exhibits closed sets as countable intersections of opens.
A σ-locally finite base gives point-countable refinements of open covers.
The space of Sierpiński levels shows that local countability may fail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Each closed set is the intersection of its stars in a development. -/
theorem Develop.gDelta [h : Develop.Developable X] : GDeltaSpace X := by
  obtain ⟨V, ho, hb⟩ := h.out
  constructor
  intro F hf
  let W (n) := ⋃ x, ⋃ (_ : (V n x ∩ F).Nonempty), V n x
  refine isGδ_iff_eq_iInter_nat.mpr ⟨W, fun n ↦
    isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (ho n x).1, ?_⟩
  ext x
  constructor
  · exact fun hx ↦ mem_iInter.mpr fun n ↦
      mem_iUnion₂.mpr ⟨x, ⟨x, (ho n x).2, hx⟩, (ho n x).2⟩
  intro hx
  by_contra he
  obtain ⟨n, hn⟩ := hb x Fᶜ (hf.isOpen_compl.mem_nhds he)
  obtain ⟨y, ⟨z, hz, hz'⟩, hy⟩ := mem_iUnion₂.mp (mem_iInter.mp hx n)
  exact hn y hy hz hz'

/-- Members of a σ-locally finite base subordinate to a cover refine it point-countably. -/
theorem SigmaLocallyFiniteBase.metaLindelof [h : SigmaLocallyFiniteBase X] :
    MetaLindelofSpace X := by
  obtain ⟨B, hb, hf⟩ := h.exists_basis
  constructor
  intro U hu hc
  let V := {v ∈ ⋃ n, B n | ∃ u ∈ U, v ⊆ u}
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨fun _ hv ↦ hb.isOpen hv.1, ?_, fun _ hv ↦ hv.2⟩, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu', hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨v, hv, hx', hs⟩ := hb.isOpen_iff.mp (hu u hu') x hx
    exact mem_sUnion.mpr ⟨v, ⟨hv, u, hu', hs⟩, hx'⟩
  intro x
  apply (countable_iUnion fun n ↦ ((hf n).point_finite x).countable.image Subtype.val).mono
  rintro v ⟨⟨h, _⟩, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨n, ⟨v, hn⟩, hx, rfl⟩

namespace SierpinskiLevels

/-- An apex and a sequence of levels of Sierpiński pairs. -/
inductive Space
  | apex
  | point (n : ℕ) (x : ℝ) (generic : Bool)

open Space

instance : Nontrivial Space := ⟨apex, point 0 0 true, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ n x, point n x false ∈ U → point n x true ∈ U) ∧
    (apex ∈ U → ∃ k, ∀ n ≥ k, ∀ x, point n x true ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n x hx ↦ ⟨hu.1 n x hx.1, hv.1 n x hx.2⟩, fun h ↦ ?_⟩
    obtain ⟨k, hk⟩ := hu.2 h.1
    obtain ⟨l, hl⟩ := hv.2 h.2
    exact ⟨max k l, fun n hn x ↦ ⟨hk n (le_of_max_le_left hn) x, hl n (le_of_max_le_right hn) x⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · intro n x h
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).1 n x hx⟩
    intro h
    obtain ⟨U, hu, ha⟩ := mem_sUnion.mp h
    obtain ⟨k, hk⟩ := (hs U hu).2 ha
    exact ⟨k, fun n hn x ↦ mem_sUnion.mpr ⟨U, hu, hk n hn x⟩⟩

/-- The apex and generic points at or above level k. -/
def tail (k : ℕ) : Set Space :=
  {z | match z with
  | apex => True
  | point n _ b => n ≥ k ∧ b = true}

/-- A single pair. -/
def pair (n : ℕ) (x : ℝ) : Set Space := {point n x false, point n x true}

/-- The nth level of the base, including the nth basic neighbourhood of the apex. -/
def basic (n : ℕ) : Option (ℝ × Bool) → Set Space
  | none => tail n
  | some (x, false) => pair n x
  | some (x, true) => {point n x true}

private theorem tail_open (k) : IsOpen (tail k) :=
  ⟨fun _ _ h ↦ by simp [tail] at h, fun _ ↦ ⟨k, fun _ hn _ ↦ ⟨hn, rfl⟩⟩⟩

private theorem pair_open (n x) : IsOpen (pair n x) :=
  ⟨fun _ _ h ↦ by simpa [pair] using h, by simp [pair]⟩

private theorem basic_open (n i) : IsOpen (basic n i) := by
  rcases i with _ | ⟨x, _ | _⟩
  · exact tail_open _
  · exact pair_open _ _
  exact ⟨by simp [basic], by simp [basic]⟩

private theorem finite_level (n) : LocallyFinite (basic n) := by
  rintro (_ | ⟨m, x, b⟩)
  · refine ⟨tail (n + 1), (tail_open _).mem_nhds trivial, (finite_singleton none).subset ?_⟩
    rintro (_ | ⟨x, _ | _⟩) ⟨z, hz, ht⟩
    · exact rfl
    · rcases hz with rfl | rfl <;> simp [tail] at ht
    rw [show z = point n x true from hz] at ht
    simp [tail] at ht
  refine ⟨pair m x, (pair_open _ _).mem_nhds (by cases b <;> simp [pair]),
    (((finite_singleton (some (x, true))).insert (some (x, false))).insert none).subset ?_⟩
  rintro (_ | ⟨y, _ | _⟩) ⟨z, hz, ht⟩
  · exact Or.inl rfl
  · rcases hz with rfl | rfl <;> simp [pair] at ht <;> simp [ht.2]
  rw [show z = point n y true from hz] at ht
  simp [pair] at ht
  simp [ht.2]

instance : SigmaLocallyFiniteBase Space := by
  refine ⟨⟨fun k ↦ range (basic k), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    fun k ↦ (finite_level k).on_range⟩⟩
  · intro U h
    obtain ⟨k, i, rfl⟩ := mem_iUnion.mp h
    exact basic_open _ _
  rintro (_ | ⟨n, x, _ | _⟩) U h hu
  · obtain ⟨k, hk⟩ := hu.2 h
    refine ⟨_, mem_iUnion.mpr ⟨k, mem_range_self none⟩, trivial, ?_⟩
    rintro (_ | ⟨n, x, b⟩) hz
    · exact h
    rw [show b = true from hz.2]
    exact hk n hz.1 x
  · exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self (some (x, false))⟩, Or.inl rfl,
      insert_subset h (singleton_subset_iff.mpr (hu.1 n x h))⟩
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self (some (x, true))⟩, rfl, singleton_subset_iff.mpr h⟩

/-- Every refinement of the pair cover with the largest tail meets every apex
neighbourhood in uncountably many members. -/
theorem not_paraLindelof : ¬ ParaLindelofSpace Space := by
  intro h
  let U := insert (tail 0) (⋃ n, range (pair n))
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | hu)
    · exact tail_open _
    obtain ⟨n, x, rfl⟩ := mem_iUnion.mp hu
    exact pair_open _ _
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (_ | ⟨n, x, b⟩)
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, trivial⟩
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_iUnion.mpr ⟨n, mem_range_self x⟩), by
      cases b <;> simp [pair]⟩
  obtain ⟨V, hv, hp⟩ := h.refineCover _ ho hc
  obtain ⟨S, hs, hc'⟩ := hp apex
  obtain ⟨W, hw, hw', ha⟩ := mem_nhds_iff.mp hs
  obtain ⟨n, hn⟩ := hw'.2 ha
  choose f hf hm using fun x ↦ mem_sUnion.mp
    ((hv 0).cover.symm ▸ mem_univ (point n x false) : point n x false ∈ ⋃₀ V 0)
  have hi : Function.Injective f := by
    intro x y hxy
    obtain ⟨_, h | h, hs⟩ := (hv 0).refines _ (hf x)
    · rw [h] at hs
      exact False.elim (by simpa [tail] using hs (hm x))
    obtain ⟨m, z, rfl⟩ := mem_iUnion.mp h
    have hx := hs (hm x)
    have hy := hs (hxy.symm ▸ hm y : point n y false ∈ f x)
    simp only [pair, mem_insert_iff, mem_singleton_iff, point.injEq,
      Bool.false_eq_true, and_false, or_false, and_true] at hx hy
    exact hx.2.trans hy.2.symm
  apply not_countable_univ (α := ℝ)
  refine Set.countable_of_injective_of_countable_image hi.injOn (hc'.mono ?_)
  rintro _ ⟨x, _, rfl⟩
  exact ⟨hf x, point n x true, ((hv 0).isOpen _ (hf x)).1 n x (hm x), hw (hn n le_rfl x)⟩

end SierpinskiLevels
end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.BingExampleHCone
section _Consolidated_002

/-!
# The cone over Bing's Example H

Bing's Example H is perfectly normal, but neither metacompact nor countably tight. The uniform
cone over a space is contractible, and it is perfectly normal exactly when its base is. The base
sits in the cone as a closed subspace. Metacompactness passes to closed subspaces and countable
tightness to all subspaces, so the cone over Example H is contractible, hence simply connected,
and perfectly normal, but neither metacompact nor countably tight. No set-theoretic hypothesis is
used.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.BingExampleHCone

/-- The uniform cone over Bing's Example H. -/
abbrev Space : Type := UniformCone BingExampleH.Space

/-- The cone over Bing's Example H is contractible. -/
theorem contractibleSpace : ContractibleSpace Space :=
  PolishSpaces.uniformCone_contractible

/-- The cone over Bing's Example H is perfectly normal, since Example H is. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace Space :=
  UniformCone.perfectlyNormalSpace_iff.2 inferInstance

/-- The cone over Bing's Example H is simply connected, being contractible. -/
theorem simplyConnectedSpace : SimplyConnectedSpace Space :=
  have := contractibleSpace
  inferInstance

/-- The cone over Bing's Example H is not metacompact: Example H is a closed subspace. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  BingExampleH.not_metacompactSpace UniformCone.isClosedEmbedding_base.metacompactSpace

/-- The cone over Bing's Example H is not countably tight: Example H is a subspace. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := fun h ↦
  BingSupport.h_not_tight (CompactHausdorff.countablyTight_of_isEmbedding (hct := h)
    UniformCone.isClosedEmbedding_base.isEmbedding)

end TopologyByExample.BingExampleHCone

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ClusterSequenceBase
section _Consolidated_003

/-!
# Shared infrastructure for cofinite-cluster and absorbing-point topologies

This module formalises the absorption-topology construction on a metric space `E` with a
`1`-separated sequence `d : ℕ → E` carrying a cofinite-cluster condition and an optional
absorbing point `z : E` over a closed subset `B ⊆ E`.

## Main definitions

* `TopologyByExample.ClusterSequence.ClusterData`: geometric data `(d, z, B)` in a metric space.
* `TopologyByExample.ClusterSequence.ClusterSpace`: the underlying type `E` equipped with the
  absorption topology.

## Main statements

* `ClusterSpace.isEmbedding_of_path`: injective paths in `E` meeting `B` finitely when they pass
  through `z` remain embeddings in `ClusterSpace`.
* `ClusterSpace.not_weakHausdorffSpace`, `ClusterSpace.not_kTwoHausdorff`,
  `ClusterSpace.not_locallyHausdorffSpace`, `ClusterSpace.not_soberSpace`,
  `ClusterSpace.not_firstCountableTopology`, `ClusterSpace.not_homogeneousSpace`: separation,
  sobriety, countability, and homogeneity failures coming from the cofinite cluster `d`.
* `ClusterSpace.semiregularSpace`: semiregularity of the absorption topology.
* `ClusterSpace.not_gdelta_points`: failure of `G_δ` points at `z` when `B` is uncountable.
* `not_trivialFirstHomology_of_retract_circle`, `not_finitelyGeneratedHomology_of_circle_family`:
  homological obstructions from circle retractions.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Metric
open scoped OnePoint CategoryTheory

namespace TopologyByExample.ClusterSequence

/-- Geometric data for a cofinite-cluster and optional absorbing-point topology on a metric
space `E`. Setting `B = ∅` disables the absorbing-point condition. -/
structure ClusterData (E : Type) [MetricSpace E] where
  /-- The sequence carrying the cofinite-cluster condition. -/
  d : ℕ → E
  /-- The absorbing point (active when `B` is nonempty). -/
  z : E
  /-- The closed subset absorbed by `z` (empty when unused). -/
  B : Set E
  /-- Distinct points of `d` are at distance at least `1`. -/
  hdSep : ∀ m n : ℕ, m ≠ n → 1 ≤ dist (d m) (d n)
  /-- `z` is at distance at least `1` from every point of `d`. -/
  hzSep : ∀ n : ℕ, 1 ≤ dist z (d n)
  /-- `B` is closed in the metric topology. -/
  hBClosed : IsClosed B
  /-- `z` does not belong to `B`. -/
  hzNotMemB : z ∉ B
  /-- Every point of `B` is at distance at least `1` from every point of `d`. -/
  hBSep : ∀ n : ℕ, ∀ b ∈ B, 1 ≤ dist (d n) b
  /-- No point of `d` is isolated in `E`. -/
  hdNotIsolated : ∀ n : ℕ, ∀ r : ℝ, 0 < r → ∃ y ∈ Metric.ball (d n) r, y ≠ d n

/-- A type synonym for `E` carrying the cofinite-cluster / absorbing-point topology. -/
@[ext]
structure ClusterSpace {E : Type} [MetricSpace E] (data : ClusterData E) where
  /-- The underlying point in the metric space `E`. -/
  val : E

namespace ClusterData

variable {E : Type} [MetricSpace E]

/-- `data.d` is injective. -/
theorem d_injective (data : ClusterData E) : Function.Injective data.d := by
  intro m n h
  by_contra hne
  have h1 := data.hdSep m n hne
  rw [h, dist_self] at h1
  linarith

/-- `range data.d` is infinite. -/
theorem infinite_range_d (data : ClusterData E) : (range data.d).Infinite :=
  infinite_range_of_injective data.d_injective

/-- `data.z` is not in `range data.d`. -/
theorem z_notMem_range_d (data : ClusterData E) : data.z ∉ range data.d := by
  rintro ⟨n, hn⟩
  have h1 := data.hzSep n
  rw [hn, dist_self] at h1
  linarith

/-- `data.B` is disjoint from `range data.d`. -/
theorem disjoint_B_range_d (data : ClusterData E) : Disjoint data.B (range data.d) := by
  rw [Set.disjoint_left]
  rintro b hb ⟨n, rfl⟩
  have h1 := data.hBSep n (data.d n) hb
  rw [dist_self] at h1
  linarith

/-- Any `δ`-separated subset of a metric space is closed. -/
theorem isClosed_of_sep {S : Set E} {δ : ℝ} (hδ : 0 < δ)
    (hsep : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → δ ≤ dist x y) : IsClosed S := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro x hx
  by_cases hhit : ∃ y ∈ S, dist x y < δ / 2
  · obtain ⟨y, hyS, hxy⟩ := hhit
    have hpos : 0 < dist x y := dist_pos.mpr (fun h ↦ hx (h ▸ hyS))
    refine ⟨min (dist x y) (δ / 2 - dist x y), lt_min hpos (by linarith), fun u hu huS ↦ ?_⟩
    rw [Metric.mem_ball] at hu
    have hu1 : dist u x < dist x y := lt_of_lt_of_le hu (min_le_left _ _)
    have hu2 : dist u x < δ / 2 - dist x y := lt_of_lt_of_le hu (min_le_right _ _)
    have huy : u ≠ y := by
      intro h
      rw [h, dist_comm] at hu1
      exact lt_irrefl _ hu1
    have h1 := hsep u huS y hyS huy
    have h2 : dist u y ≤ dist u x + dist x y := dist_triangle u x y
    linarith
  · push Not at hhit
    refine ⟨δ / 2, by linarith, fun u hu huS ↦ ?_⟩
    rw [Metric.mem_ball, dist_comm] at hu
    linarith [hhit u huS]

/-- `range data.d` is closed in the metric topology. -/
theorem isClosed_range_d (data : ClusterData E) : IsClosed (range data.d) := by
  refine isClosed_of_sep (δ := 1) zero_lt_one ?_
  rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
  exact data.hdSep m n (fun h ↦ hne (congrArg data.d h))

end ClusterData

namespace ClusterSpace

variable {E : Type} [MetricSpace E] {data : ClusterData E}

/-- A compact subset of `E` meets `range data.d` in finitely many points. -/
theorem finite_inter_range_d_of_isCompact {K : Set E} (hK : IsCompact K) :
    (K ∩ range data.d).Finite := by
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : E ↦ Metric.ball x (1 / 4))
    (fun _ ↦ Metric.isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (by norm_num)⟩)
  have hball_sub : ∀ x : E, (Metric.ball x (1 / 4) ∩ range data.d).Subsingleton := by
    rintro x _ ⟨h1, ⟨m, rfl⟩⟩ _ ⟨h2, ⟨n, rfl⟩⟩
    by_contra hne
    have hmn : m ≠ n := fun h ↦ hne (congrArg data.d h)
    have hsep := data.hdSep m n hmn
    have htri : dist (data.d m) (data.d n) ≤ dist (data.d m) x + dist x (data.d n) :=
      dist_triangle _ _ _
    rw [Metric.mem_ball] at h1 h2
    rw [dist_comm x (data.d n)] at htri
    linarith
  have hfin : (⋃ x ∈ t, Metric.ball x (1 / 4) ∩ range data.d).Finite :=
    t.finite_toSet.biUnion fun x _ ↦ (hball_sub x).finite
  refine hfin.subset ?_
  intro y ⟨hyK, hyD⟩
  obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.mp (ht hyK)
  exact mem_iUnion₂.mpr ⟨x, hxt, hyx, hyD⟩

/-- The absorption topology on `ClusterSpace data`. -/
instance instTopologicalSpace : TopologicalSpace (ClusterSpace data) where
  IsOpen s :=
    IsOpen (ClusterSpace.mk ⁻¹' s) ∧
    (((ClusterSpace.mk ⁻¹' s) ∩ range data.d).Nonempty →
      (range data.d \ (ClusterSpace.mk ⁻¹' s)).Finite) ∧
    (data.z ∈ ClusterSpace.mk ⁻¹' s → (data.B \ (ClusterSpace.mk ⁻¹' s)).Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp, fun _ ↦ by simp⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, ?_, ?_⟩
    · rintro ⟨x, ⟨hxs, hxt⟩, hxd⟩
      have h1 := hs.2.1 ⟨x, hxs, hxd⟩
      have h2 := ht.2.1 ⟨x, hxt, hxd⟩
      have hsub : range data.d \ (ClusterSpace.mk ⁻¹' (s ∩ t)) =
          (range data.d \ (ClusterSpace.mk ⁻¹' s)) ∪ (range data.d \ (ClusterSpace.mk ⁻¹' t)) := by
        ext y; simp only [Set.mem_sdiff, mem_preimage, mem_inter_iff, mem_union]; tauto
      rw [hsub]
      exact h1.union h2
    · rintro ⟨hzs, hzt⟩
      have h1 := hs.2.2 hzs
      have h2 := ht.2.2 hzt
      have hsub : data.B \ (ClusterSpace.mk ⁻¹' (s ∩ t)) =
          (data.B \ (ClusterSpace.mk ⁻¹' s)) ∪ (data.B \ (ClusterSpace.mk ⁻¹' t)) := by
        ext y; simp only [Set.mem_sdiff, mem_preimage, mem_inter_iff, mem_union]; tauto
      rw [hsub]
      exact h1.union h2
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rintro ⟨x, hx, hxd⟩
      rw [preimage_sUnion, mem_iUnion₂] at hx
      obtain ⟨s, hsS, hxs⟩ := hx
      have hfin := (hS s hsS).2.1 ⟨x, hxs, hxd⟩
      refine hfin.subset ?_
      intro y ⟨hyd, hynot⟩
      refine ⟨hyd, fun hys ↦ hynot ?_⟩
      exact mem_sUnion.mpr ⟨s, hsS, hys⟩
    · intro hz
      rw [preimage_sUnion, mem_iUnion₂] at hz
      obtain ⟨s, hsS, hzs⟩ := hz
      have hfin := (hS s hsS).2.2 hzs
      refine hfin.subset ?_
      intro y ⟨hyB, hynot⟩
      refine ⟨hyB, fun hys ↦ hynot ?_⟩
      exact mem_sUnion.mpr ⟨s, hsS, hys⟩

/-- Characterisation of open sets in `ClusterSpace data`. -/
theorem isOpen_iff {s : Set (ClusterSpace data)} :
    IsOpen s ↔
      IsOpen (ClusterSpace.mk ⁻¹' s) ∧
      (((ClusterSpace.mk ⁻¹' s) ∩ range data.d).Nonempty →
        (range data.d \ (ClusterSpace.mk ⁻¹' s)).Finite) ∧
      (data.z ∈ ClusterSpace.mk ⁻¹' s → (data.B \ (ClusterSpace.mk ⁻¹' s)).Finite) :=
  Iff.rfl

/-- Helper to show a set `mk '' U` is open from a metric-open set `U ⊆ E`. -/
theorem isOpen_image_mk {U : Set E} (hU : IsOpen U)
    (hD : (U ∩ range data.d).Nonempty → (range data.d \ U).Finite)
    (hB : data.z ∈ U → (data.B \ U).Finite) :
    IsOpen (ClusterSpace.mk (data := data) '' U) := by
  have hpre : ClusterSpace.mk (data := data) ⁻¹' (ClusterSpace.mk '' U) = U :=
    preimage_image_eq U (fun _ _ h ↦ congrArg ClusterSpace.val h)
  rw [isOpen_iff, hpre]
  exact ⟨hU, hD, hB⟩

/-- The canonical map `E → ClusterSpace data` is continuous. -/
theorem continuous_mk : Continuous (ClusterSpace.mk (data := data)) :=
  continuous_def.mpr fun _ hs ↦ hs.1

/-- `ClusterSpace data` is T₁. -/
instance instT1Space : T1Space (ClusterSpace data) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  have hpre : ClusterSpace.mk (data := data) ⁻¹' ({x}ᶜ) = {x.val}ᶜ := by
    ext y; simp [ClusterSpace.ext_iff]
  rw [hpre]
  refine ⟨isClosed_singleton.isOpen_compl, fun _ ↦ ?_, fun _ ↦ ?_⟩
  · exact (finite_singleton x.val).subset (fun y hy ↦ by simpa using hy.2)
  · exact (finite_singleton x.val).subset (fun y hy ↦ by simpa using hy.2)

/-! ### Lemma E2: embedded arcs -/

/-- Any injective path in `E` that meets `B` finitely whenever it passes through `z` is an
embedding into `ClusterSpace data`. -/
theorem isEmbedding_of_path {x y : E} (p : Path x y) (hinj : Function.Injective p)
    (hBfin : data.z ∈ range p → (range p ∩ data.B).Finite) :
    IsEmbedding (ClusterSpace.mk (data := data) ∘ p) := by
  have hcont : Continuous (ClusterSpace.mk (data := data) ∘ p) :=
    continuous_mk.comp p.continuous
  have hinj' : Function.Injective (ClusterSpace.mk (data := data) ∘ p) :=
    Function.Injective.comp (fun _ _ h ↦ congrArg ClusterSpace.val h) hinj
  refine ⟨⟨?_⟩, hinj'⟩
  -- Compare topologies on `unitInterval`: `inst ≤ induced` by continuity; prove `induced ≤ inst`.
  refine le_antisymm hcont.le_induced ?_
  intro V hV
  -- For every `t ∈ V`, construct an open set `U_t` in `ClusterSpace data` with `p t ∈ U_t`
  -- and `(mk ∘ p) ⁻¹' U_t ⊆ V`.
  have hpt : ∀ t ∈ V, ∃ U : Set (ClusterSpace data),
      IsOpen U ∧ ClusterSpace.mk (p t) ∈ U ∧ (ClusterSpace.mk (data := data) ∘ p) ⁻¹' U ⊆ V := by
    intro t htV
    let K : Set E := p '' Vᶜ
    have hKcomp : IsCompact K := hV.isClosed_compl.isCompact.image p.continuous
    have hKcl : IsClosed K := hKcomp.isClosed
    have hpt_notK : p t ∉ K := by
      rintro ⟨s, hs, hst⟩
      exact hs (hinj hst ▸ htV)
    by_cases hmemD : p t ∈ range data.d
    · let W : Set E := (K ∪ {data.z})ᶜ
      have hWopen : IsOpen W := (hKcl.union isClosed_singleton).isOpen_compl
      have hptW : p t ∈ W := by
        refine fun h ↦ h.elim hpt_notK ?_
        intro hz
        exact data.z_notMem_range_d (mem_singleton_iff.mp hz ▸ hmemD)
      have hU : IsOpen (ClusterSpace.mk (data := data) '' W) := by
        refine isOpen_image_mk hWopen (fun _ ↦ ?_) (fun hz ↦ (hz (Or.inr rfl)).elim)
        have hsub : range data.d \ W ⊆ (K ∩ range data.d) ∪ {data.z} := by
          intro u ⟨huD, huW⟩
          simp only [W, mem_compl_iff, not_not, mem_union, mem_singleton_iff] at huW
          rcases huW with huK | rfl
          · exact Or.inl ⟨huK, huD⟩
          · exact Or.inr rfl
        exact ((finite_inter_range_d_of_isCompact hKcomp).union (finite_singleton _)).subset hsub
      refine ⟨ClusterSpace.mk '' W, hU, ⟨p t, hptW, rfl⟩, fun s hs ↦ ?_⟩
      rw [mem_preimage, Function.comp_apply] at hs
      obtain ⟨w, hwW, hwp⟩ := hs
      have hEq : w = p s := congrArg ClusterSpace.val hwp
      subst hEq
      by_contra hsV
      exact hwW (Or.inl ⟨s, hsV, rfl⟩)
    · by_cases hEqz : p t = data.z
      · let W : Set E := (K ∪ range data.d)ᶜ
        have hWopen : IsOpen W := (hKcl.union data.isClosed_range_d).isOpen_compl
        have hptW : p t ∈ W := fun h ↦ h.elim hpt_notK hmemD
        have hU : IsOpen (ClusterSpace.mk (data := data) '' W) := by
          refine isOpen_image_mk hWopen ?_ ?_
          · rintro ⟨u, huW, huD⟩
            exact (huW (Or.inr huD)).elim
          · intro _
            have hfin : (range p ∩ data.B).Finite := hBfin ⟨t, hEqz⟩
            refine hfin.subset ?_
            intro u ⟨huB, huW⟩
            simp only [W, mem_compl_iff, not_not, mem_union] at huW
            rcases huW with ⟨s, _, rfl⟩ | huD
            · exact ⟨⟨s, rfl⟩, huB⟩
            · exact (Set.disjoint_left.mp data.disjoint_B_range_d huB huD).elim
        refine ⟨ClusterSpace.mk '' W, hU, ⟨p t, hptW, rfl⟩, fun s hs ↦ ?_⟩
        rw [mem_preimage, Function.comp_apply] at hs
        obtain ⟨w, hwW, hwp⟩ := hs
        have hEq : w = p s := congrArg ClusterSpace.val hwp
        subst hEq
        by_contra hsV
        exact hwW (Or.inl ⟨s, hsV, rfl⟩)
      · let W : Set E := (K ∪ range data.d ∪ {data.z})ᶜ
        have hWopen : IsOpen W :=
          ((hKcl.union data.isClosed_range_d).union isClosed_singleton).isOpen_compl
        have hptW : p t ∈ W := by
          rintro ((h | h) | h)
          · exact hpt_notK h
          · exact hmemD h
          · exact hEqz h
        have hU : IsOpen (ClusterSpace.mk (data := data) '' W) := by
          refine isOpen_image_mk hWopen ?_ ?_
          · rintro ⟨u, huW, huD⟩
            exact (huW (Or.inl (Or.inr huD))).elim
          · intro hz
            exact (hz (Or.inr rfl)).elim
        refine ⟨ClusterSpace.mk '' W, hU, ⟨p t, hptW, rfl⟩, fun s hs ↦ ?_⟩
        rw [mem_preimage, Function.comp_apply] at hs
        obtain ⟨w, hwW, hwp⟩ := hs
        have hEq : w = p s := congrArg ClusterSpace.val hwp
        subst hEq
        by_contra hsV
        exact hwW (Or.inl (Or.inl ⟨s, hsV, rfl⟩))
  choose U hUopen hUmem hUsub using hpt
  let Wbig : Set (ClusterSpace data) := ⋃ (t : unitInterval) (ht : t ∈ V), U t ht
  have hWbig : IsOpen Wbig := isOpen_iUnion fun t ↦ isOpen_iUnion fun ht ↦ hUopen t ht
  refine ⟨Wbig, hWbig, ?_⟩
  ext t
  simp only [Wbig, mem_preimage, Function.comp_apply, mem_iUnion]
  exact ⟨fun ⟨s, hs, hts⟩ ↦ hUsub s hs hts, fun ht ↦ ⟨t, ht, hUmem t ht⟩⟩

/-! ### Failures of weak Hausdorff, k₂-Hausdorff, locally Hausdorff, sober -/

/-- Continuous map from `OnePoint ℕ` sending `∞ ↦ d k₀` and `n ↦ d (n + 2)`. -/
private def onePointMap (data : ClusterData E) (k₀ : ℕ) : OnePoint ℕ → ClusterSpace data
  | ∞ => ClusterSpace.mk (data.d k₀)
  | (n : ℕ) => ClusterSpace.mk (data.d (n + 2))

private theorem continuous_onePointMap (data : ClusterData E) (k₀ : ℕ) :
    Continuous (onePointMap data k₀) := by
  rw [continuous_def]
  intro U hU
  by_cases hinf : (∞ : OnePoint ℕ) ∈ onePointMap data k₀ ⁻¹' U
  · rw [OnePoint.isOpen_iff_of_mem hinf]
    have hd0 : data.d k₀ ∈ ClusterSpace.mk ⁻¹' U := hinf
    have hfin : (range data.d \ (ClusterSpace.mk ⁻¹' U)).Finite :=
      hU.2.1 ⟨data.d k₀, hd0, ⟨k₀, rfl⟩⟩
    have hsub : ((↑) : ℕ → OnePoint ℕ) ⁻¹' (onePointMap data k₀ ⁻¹' U)ᶜ ⊆
        (fun n : ℕ ↦ data.d (n + 2)) ⁻¹' (range data.d \ (ClusterSpace.mk ⁻¹' U)) := by
      intro n hn
      exact ⟨⟨n + 2, rfl⟩, hn⟩
    have hinj : Function.Injective (fun n : ℕ ↦ data.d (n + 2)) :=
      data.d_injective.comp (fun _ _ h ↦ by omega)
    exact ⟨isClosed_discrete _, ((hfin.preimage hinj.injOn).subset hsub).isCompact⟩
  · rw [OnePoint.isOpen_iff_of_notMem hinf]
    exact isOpen_discrete _

/-- `ClusterSpace data` is not weak Hausdorff. -/
theorem not_weakHausdorffSpace (data : ClusterData E) :
    ¬WeakHausdorffSpace (ClusterSpace data) := by
  intro hwh
  have hcl : IsClosed (range (onePointMap data 0)) :=
    hwh.out (OnePoint ℕ) (onePointMap data 0) (continuous_onePointMap data 0)
  have hopen : IsOpen (range (onePointMap data 0))ᶜ := hcl.isOpen_compl
  have hd1 : data.d 1 ∈ ClusterSpace.mk (data := data) ⁻¹' (range (onePointMap data 0))ᶜ := by
    rintro ⟨x, hx⟩
    cases x with
    | infty =>
      have := data.d_injective (congrArg ClusterSpace.val hx)
      omega
    | coe n =>
      have := data.d_injective (congrArg ClusterSpace.val hx)
      omega
  have hfin := hopen.2.1 ⟨data.d 1, hd1, ⟨1, rfl⟩⟩
  have hinf : (range data.d \ (ClusterSpace.mk (data := data) ⁻¹'
      (range (onePointMap data 0))ᶜ)).Infinite := by
    refine (infinite_range_of_injective
      (data.d_injective.comp (fun a b (h : a + 2 = b + 2) ↦ by omega))).mono ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨⟨n + 2, rfl⟩, not_not.mpr ⟨(n : ℕ), rfl⟩⟩
  exact hinf hfin

/-- `ClusterSpace data` is not k₂-Hausdorff. -/
theorem not_kTwoHausdorff (data : ClusterData E) :
    ¬CompactTests.KTwoHausdorff (ClusterSpace data) := by
  intro hk2
  have hcl : IsClosed {x : OnePoint ℕ | onePointMap data 0 x = onePointMap data 1 x} :=
    hk2.out (OnePoint ℕ) (onePointMap data 0) (onePointMap data 1)
      (continuous_onePointMap data 0)
      (continuous_onePointMap data 1)
  have heq : {x : OnePoint ℕ | onePointMap data 0 x = onePointMap data 1 x} = {∞}ᶜ := by
    ext x
    cases x with
    | infty =>
      simp only [Set.mem_ofPred_eq, onePointMap, mem_compl_iff, mem_singleton_iff,
        not_true_eq_false, iff_false]
      intro h
      have := data.d_injective (congrArg ClusterSpace.val h)
      omega
    | coe n =>
      simp [onePointMap]
  rw [heq, isClosed_compl_iff] at hcl
  have huniv : IsCompact (univ : Set ℕ) := by
    have := ((OnePoint.isOpen_iff_of_mem (mem_singleton (∞ : OnePoint ℕ))).mp hcl).2
    simpa [Set.preimage_compl] using this
  exact Set.infinite_univ huniv.finite_of_discrete

/-- `ClusterSpace data` is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace (data : ClusterData E) :
    ¬LocallyHausdorffSpace (ClusterSpace data) := by
  intro hlh
  obtain ⟨s, hs_nhds, hs_t2⟩ := hlh.out (ClusterSpace.mk (data.d 0))
  obtain ⟨U, hUs, hUopen, hd0U⟩ := mem_nhds_iff.mp hs_nhds
  have hfinU : (range data.d \ (ClusterSpace.mk ⁻¹' U)).Finite :=
    hUopen.2.1 ⟨data.d 0, hd0U, ⟨0, rfl⟩⟩
  have hinf : (range data.d \ (ClusterSpace.mk ⁻¹' U) ∪ {data.d 0}).Finite :=
    hfinU.union (finite_singleton _)
  obtain ⟨y, hyD, hyNot⟩ := (data.infinite_range_d.sdiff hinf).nonempty
  obtain ⟨n, rfl⟩ := hyD
  have hdnU : ClusterSpace.mk (data := data) (data.d n) ∈ U := by
    by_contra h
    exact hyNot (Or.inl ⟨⟨n, rfl⟩, h⟩)
  have hne : (⟨ClusterSpace.mk (data.d 0), hUs hd0U⟩ : s) ≠
      ⟨ClusterSpace.mk (data.d n), hUs hdnU⟩ := by
    intro h
    apply hyNot
    exact Or.inr (congrArg (fun p : s ↦ p.val.val) h.symm)
  obtain ⟨V₀, V₁, hV₀, hV₁, h0V₀, hnV₁, hdisj⟩ := @t2_separation s _ hs_t2 _ _ hne
  obtain ⟨W₀, hW₀open, rfl⟩ := isOpen_induced_iff.mp hV₀
  obtain ⟨W₁, hW₁open, rfl⟩ := isOpen_induced_iff.mp hV₁
  have hfin0 : (range data.d \ (ClusterSpace.mk ⁻¹' (W₀ ∩ U))).Finite :=
    (hW₀open.inter hUopen).2.1 ⟨data.d 0, ⟨h0V₀, hd0U⟩, ⟨0, rfl⟩⟩
  have hfin1 : (range data.d \ (ClusterSpace.mk ⁻¹' (W₁ ∩ U))).Finite :=
    (hW₁open.inter hUopen).2.1 ⟨data.d n, ⟨hnV₁, hdnU⟩, ⟨n, rfl⟩⟩
  obtain ⟨w, hwD, hwNot⟩ := (data.infinite_range_d.sdiff (hfin0.union hfin1)).nonempty
  have hw0 : ClusterSpace.mk (data := data) w ∈ W₀ ∩ U := by
    by_contra h
    exact hwNot (Or.inl ⟨hwD, h⟩)
  have hw1 : ClusterSpace.mk (data := data) w ∈ W₁ ∩ U := by
    by_contra h
    exact hwNot (Or.inr ⟨hwD, h⟩)
  exact Set.disjoint_left.mp hdisj
    (show (⟨ClusterSpace.mk w, hUs hw0.2⟩ : s) ∈ Subtype.val ⁻¹' W₀ from hw0.1)
    (show (⟨ClusterSpace.mk w, hUs hw0.2⟩ : s) ∈ Subtype.val ⁻¹' W₁ from hw1.1)

/-- `ClusterSpace data` is not sober: `range (mk ∘ d)` is a closed irreducible set with no
generic point. -/
theorem not_soberSpace (data : ClusterData E) : ¬SoberSpace (ClusterSpace data) := by
  intro hsob
  let D : Set (ClusterSpace data) := ClusterSpace.mk '' range data.d
  have hDcl : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff]
    have hpre : ClusterSpace.mk (data := data) ⁻¹' Dᶜ = (range data.d)ᶜ := by
      ext y; simp [D]
    rw [hpre]
    refine ⟨data.isClosed_range_d.isOpen_compl, ?_, ?_⟩
    · rintro ⟨x, hx1, hx2⟩; exact (hx1 hx2).elim
    · intro _
      have : data.B \ (range data.d)ᶜ = ∅ := by
        ext y
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
        exact fun hyB hyD ↦ Set.disjoint_left.mp data.disjoint_B_range_d hyB hyD
      rw [this]; exact finite_empty
  have hDirr : IsIrreducible D := by
    refine ⟨⟨ClusterSpace.mk (data.d 0), ⟨data.d 0, ⟨0, rfl⟩, rfl⟩⟩, ?_⟩
    intro U V hU hV ⟨_, ⟨_, ⟨m, rfl⟩, rfl⟩, hmU⟩ ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, hnV⟩
    have hfinU : (range data.d \ (ClusterSpace.mk ⁻¹' U)).Finite :=
      hU.2.1 ⟨data.d m, hmU, ⟨m, rfl⟩⟩
    have hfinV : (range data.d \ (ClusterSpace.mk ⁻¹' V)).Finite :=
      hV.2.1 ⟨data.d n, hnV, ⟨n, rfl⟩⟩
    obtain ⟨w, hwD, hwNot⟩ := (data.infinite_range_d.sdiff (hfinU.union hfinV)).nonempty
    have hwU : ClusterSpace.mk (data := data) w ∈ U := by
      by_contra h; exact hwNot (Or.inl ⟨hwD, h⟩)
    have hwV : ClusterSpace.mk (data := data) w ∈ V := by
      by_contra h; exact hwNot (Or.inr ⟨hwD, h⟩)
    exact ⟨ClusterSpace.mk w, ⟨w, hwD, rfl⟩, hwU, hwV⟩
  obtain ⟨x, hx⟩ := hsob.sober hDirr hDcl
  have hclx : closure ({x} : Set (ClusterSpace data)) = {x} := isClosed_singleton.closure_eq
  have hDeq : D = {x} := hx.symm.trans hclx
  have h0 : ClusterSpace.mk (data := data) (data.d 0) ∈ ({x} : Set (ClusterSpace data)) :=
    hDeq ▸ ⟨data.d 0, ⟨0, rfl⟩, rfl⟩
  have h1 : ClusterSpace.mk (data := data) (data.d 1) ∈ ({x} : Set (ClusterSpace data)) :=
    hDeq ▸ ⟨data.d 1, ⟨1, rfl⟩, rfl⟩
  have heq : data.d 0 = data.d 1 :=
    congrArg ClusterSpace.val ((mem_singleton_iff.mp h0).trans (mem_singleton_iff.mp h1).symm)
  have := data.d_injective heq
  omega

/-! ### Failure of first countability and homogeneity -/

/-- `𝓝 (mk (d 0))` is not countably generated. -/
theorem not_isCountablyGenerated_nhds_d0 (data : ClusterData E) :
    ¬(𝓝 (ClusterSpace.mk (data := data) (data.d 0))).IsCountablyGenerated := by
  intro hcg
  obtain ⟨U, hUbase⟩ := (𝓝 (ClusterSpace.mk (data := data) (data.d 0))).exists_antitone_basis
  -- For each `j`, pick `k j` strictly increasing (hence injective) with `k j ≥ 1` and
  -- `mk (d (k j)) ∈ U j`.
  have hstep : ∀ (j : ℕ) (N : ℕ), ∃ k : ℕ, N < k ∧
      ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧
        ClusterSpace.mk (data := data) '' Metric.ball (data.d k) r ⊆ U j := by
    intro j N
    have hmem : U j ∈ 𝓝 (ClusterSpace.mk (data := data) (data.d 0)) := hUbase.mem j
    obtain ⟨W, hWU, hWopen, hd0W⟩ := mem_nhds_iff.mp hmem
    have hfin := hWopen.2.1 ⟨data.d 0, hd0W, ⟨0, rfl⟩⟩
    have hfinN : (data.d '' (Finset.range (N + 1) : Set ℕ)).Finite :=
      (Finset.finite_toSet _).image _
    obtain ⟨x, hxD, hxNot⟩ := (data.infinite_range_d.sdiff (hfin.union hfinN)).nonempty
    obtain ⟨k, rfl⟩ := hxD
    have hNk : N < k := by
      by_contra hle
      push Not at hle
      exact hxNot (Or.inr ⟨k, Finset.mem_range.mpr (by omega), rfl⟩)
    have hdkW : data.d k ∈ ClusterSpace.mk (data := data) ⁻¹' W := by
      by_contra h
      exact hxNot (Or.inl ⟨⟨k, rfl⟩, h⟩)
    obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hWopen.1 (data.d k) hdkW
    refine ⟨k, hNk, min r₀ (1 / 8), lt_min hr₀pos (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num), ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hWU (hr₀sub (Metric.ball_subset_ball (min_le_left _ _) hw))
  -- Build a strictly increasing sequence `k : ℕ → ℕ` recursively.
  let buildK : ℕ → ℕ := Nat.rec (hstep 0 0).choose (fun j prev ↦ (hstep (j + 1) prev).choose)
  have hbuildK_gt : ∀ j, buildK j < buildK (j + 1) := fun j ↦
    (hstep (j + 1) (buildK j)).choose_spec.1
  have hbuildK_strict : StrictMono buildK := strictMono_nat_of_lt_succ hbuildK_gt
  have hbuildK_ball : ∀ j, ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧
      ClusterSpace.mk (data := data) '' Metric.ball (data.d (buildK j)) r ⊆ U j := by
    intro j
    cases j with
    | zero => exact (hstep 0 0).choose_spec.2
    | succ j => exact (hstep (j + 1) (buildK j)).choose_spec.2
  have hy_exists : ∀ j : ℕ, ∃ y : E,
      dist y (data.d (buildK j)) < 1 / 4 ∧ y ≠ data.d (buildK j) ∧
      ClusterSpace.mk (data := data) y ∈ U j := by
    intro j
    obtain ⟨r, hrpos, hr4, hrsub⟩ := hbuildK_ball j
    obtain ⟨y, hyball, hyne⟩ := data.hdNotIsolated (buildK j) r hrpos
    exact ⟨y, lt_trans (Metric.mem_ball.mp hyball) hr4, hyne, hrsub ⟨y, hyball, rfl⟩⟩
  choose y hyDist hyNe hyMem using hy_exists
  -- `range y` is `1/2`-separated, hence closed in `E`.
  have hyClosed : IsClosed (range y) := by
    refine ClusterData.isClosed_of_sep (δ := 1 / 2) (by norm_num) ?_
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    have hij : i ≠ j := fun h ↦ hne (congrArg y h)
    have hki : buildK i ≠ buildK j := hbuildK_strict.injective.ne hij
    have h1 := data.hdSep (buildK i) (buildK j) hki
    have htri1 : dist (data.d (buildK i)) (data.d (buildK j)) ≤
        dist (data.d (buildK i)) (y j) + dist (y j) (data.d (buildK j)) := dist_triangle _ _ _
    have htri2 : dist (data.d (buildK i)) (y j) ≤
        dist (data.d (buildK i)) (y i) + dist (y i) (y j) := dist_triangle _ _ _
    have hi : dist (data.d (buildK i)) (y i) < 1 / 4 := by simpa [dist_comm] using hyDist i
    have hj : dist (y j) (data.d (buildK j)) < 1 / 4 := hyDist j
    linarith
  -- `range y` misses `range data.d`, `data.z`, and `data.B`.
  have hyDisjD : Disjoint (range y) (range data.d) := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨m, hm⟩
    rcases eq_or_ne (buildK i) m with hkm | hkm
    · exact hyNe i (hm.symm.trans (congrArg data.d (Eq.symm hkm)))
    · have h1 := data.hdSep (buildK i) m hkm
      have h2 := hyDist i
      rw [← hm, dist_comm] at h2
      linarith
  have hyNotZ : data.z ∉ range y := by
    rintro ⟨i, hi⟩
    have h1 := data.hzSep (buildK i)
    have h2 := hyDist i
    rw [hi] at h2
    linarith
  have hyDisjB : Disjoint (range y) data.B := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ hb
    have h1 := data.hBSep (buildK i) (y i) hb
    have h2 := hyDist i
    rw [dist_comm] at h2
    linarith
  let V : Set (ClusterSpace data) := ClusterSpace.mk '' (range y)ᶜ
  have hVopen : IsOpen V := by
    refine isOpen_image_mk hyClosed.isOpen_compl ?_ ?_
    · intro _
      have : range data.d \ (range y)ᶜ = ∅ := by
        ext w
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
        exact fun hwD hwY ↦ Set.disjoint_left.mp hyDisjD hwY hwD
      rw [this]; exact finite_empty
    · intro _
      have : data.B \ (range y)ᶜ = ∅ := by
        ext w
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
        exact fun hwB hwY ↦ Set.disjoint_left.mp hyDisjB hwY hwB
      rw [this]; exact finite_empty
  have hd0V : ClusterSpace.mk (data := data) (data.d 0) ∈ V :=
    ⟨data.d 0, fun h ↦ Set.disjoint_left.mp hyDisjD h ⟨0, rfl⟩, rfl⟩
  obtain ⟨j, hj⟩ := hUbase.mem_iff.mp (hVopen.mem_nhds hd0V)
  obtain ⟨w, hwNotY, hwy⟩ := hj (hyMem j)
  exact hwNotY ⟨j, congrArg ClusterSpace.val hwy.symm⟩

/-- `ClusterSpace data` is not first countable. -/
theorem not_firstCountableTopology (data : ClusterData E) :
    ¬FirstCountableTopology (ClusterSpace data) := fun h ↦
  not_isCountablyGenerated_nhds_d0 data (h.nhds_generated_countable _)

/-- At any point `g ∉ range data.d` with `g ≠ data.z`, the neighbourhood filter is countably
generated (it agrees with the metric neighbourhood filter). -/
theorem isCountablyGenerated_nhds_of_outside (data : ClusterData E) {g : E}
    (hgD : g ∉ range data.d) (hgZ : g ≠ data.z) :
    (𝓝 (ClusterSpace.mk (data := data) g)).IsCountablyGenerated := by
  have hcl : IsClosed (range data.d ∪ {data.z}) := data.isClosed_range_d.union isClosed_singleton
  have hgNot : g ∉ range data.d ∪ {data.z} := fun h ↦ h.elim hgD hgZ
  obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hcl.isOpen_compl g hgNot
  -- The balls `mk '' ball g (1 / (n + 1))` for small `n` form a countable neighbourhood basis.
  have hnhds : 𝓝 (ClusterSpace.mk (data := data) g) =
      Filter.map (ClusterSpace.mk (data := data)) (𝓝 g) := by
    refine le_antisymm ?_ (continuous_mk.continuousAt.tendsto)
    intro s hs
    obtain ⟨r, hrpos, hrsub⟩ := Metric.mem_nhds_iff.mp hs
    let r' := min r r₀
    have hr'pos : 0 < r' := lt_min hrpos hr₀pos
    have hball_open : IsOpen (ClusterSpace.mk (data := data) '' Metric.ball g r') := by
      refine isOpen_image_mk Metric.isOpen_ball ?_ ?_
      · rintro ⟨u, hu, huD⟩
        exact (hr₀sub (Metric.ball_subset_ball (min_le_right _ _) hu) (Or.inl huD)).elim
      · intro hz
        exact (hr₀sub (Metric.ball_subset_ball (min_le_right _ _) hz) (Or.inr rfl)).elim
    have hmem : ClusterSpace.mk (data := data) '' Metric.ball g r' ∈
        𝓝 (ClusterSpace.mk (data := data) g) :=
      hball_open.mem_nhds ⟨g, Metric.mem_ball_self hr'pos, rfl⟩
    exact Filter.mem_of_superset hmem (by
      rintro _ ⟨w, hw, rfl⟩
      exact hrsub (Metric.ball_subset_ball (min_le_left _ _) hw))
  rw [hnhds]
  infer_instance

/-- If `E` has any point outside `range data.d ∪ {data.z}`, then `ClusterSpace data` is not
homogeneous. -/
theorem not_homogeneousSpace (data : ClusterData E) {g : E}
    (hgD : g ∉ range data.d) (hgZ : g ≠ data.z) :
    ¬HomogeneousSpace (ClusterSpace data) := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (ClusterSpace.mk g) (ClusterSpace.mk (data.d 0))
  have hcg : (𝓝 (ClusterSpace.mk (data := data) g)).IsCountablyGenerated :=
    isCountablyGenerated_nhds_of_outside data hgD hgZ
  have hmap : Filter.map e (𝓝 (ClusterSpace.mk (data := data) g)) =
      𝓝 (ClusterSpace.mk (data := data) (data.d 0)) := by
    rw [← he]
    exact e.map_nhds_eq _
  have hcg0 : (𝓝 (ClusterSpace.mk (data := data) (data.d 0))).IsCountablyGenerated := by
    rw [← hmap]
    infer_instance
  exact not_isCountablyGenerated_nhds_d0 data hcg0

/-! ### Non-`G_δ` point at `z` when `B` is uncountable -/

/-- When `B` is uncountable, `{mk z}` is not a `G_δ` set. -/
theorem not_isGδ_singleton_z (data : ClusterData E) (hBunc : ¬data.B.Countable) :
    ¬IsGδ ({ClusterSpace.mk (data := data) data.z} : Set (ClusterSpace data)) := by
  intro hgδ
  rw [isGδ_iff_eq_iInter_nat] at hgδ
  obtain ⟨U, hUopen, hUeq⟩ := hgδ
  have hfin : ∀ n : ℕ, (data.B \ (ClusterSpace.mk (data := data) ⁻¹' U n)).Finite := by
    intro n
    have hz : ClusterSpace.mk (data := data) data.z ∈ U n := by
      have : ClusterSpace.mk (data := data) data.z ∈ ⋂ m, U m := by
        rw [← hUeq]; exact mem_singleton _
      exact mem_iInter.mp this n
    exact (hUopen n).2.2 hz
  have hcnt : (⋃ n : ℕ, data.B \ (ClusterSpace.mk (data := data) ⁻¹' U n)).Countable :=
    countable_iUnion fun n ↦ (hfin n).countable
  have hne : (data.B \ ⋃ n : ℕ, data.B \ (ClusterSpace.mk (data := data) ⁻¹' U n)).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hBunc (hcnt.mono hemp)
  obtain ⟨b, hbB, hbNot⟩ := hne
  have hbU : ClusterSpace.mk (data := data) b ∈ ⋂ n : ℕ, U n := by
    rw [mem_iInter]
    intro n
    by_contra h
    exact hbNot (mem_iUnion.mpr ⟨n, hbB, h⟩)
  rw [← hUeq, mem_singleton_iff] at hbU
  have hbz : b = data.z := congrArg ClusterSpace.val hbU
  exact data.hzNotMemB (hbz ▸ hbB)

/-- When `B` is uncountable, `ClusterSpace data` does not have `G_δ` points. -/
theorem not_gdelta_points (data : ClusterData E) (hBunc : ¬data.B.Countable) :
    ¬∀ x : ClusterSpace data, IsGδ ({x} : Set (ClusterSpace data)) := fun h ↦
  not_isGδ_singleton_z data hBunc (h (ClusterSpace.mk data.z))

/-! ### Semiregularity -/

/-- Helper: `interior (closure (interior (closure V))) = interior (closure V)`. -/
private theorem interior_closure_regular {X : Type*} [TopologicalSpace X] (V : Set X) :
    interior (closure (interior (closure V))) = interior (closure V) := by
  refine subset_antisymm ?_ ?_
  · exact interior_mono (closure_minimal interior_subset isClosed_closure)
  · exact interior_maximal (subset_closure.trans (closure_mono subset_rfl)) isOpen_interior

/-- Regular-open neighbourhood inside `W` at a point `x₀ ∈ range data.d`. -/
private theorem semiregular_at_d (data : ClusterData E) {x₀ : E} {W : Set (ClusterSpace data)}
    (hWopen : IsOpen W) (hxW : ClusterSpace.mk (data := data) x₀ ∈ W) (hxD : x₀ ∈ range data.d) :
    ∃ V : Set (ClusterSpace data), IsOpen V ∧ ClusterSpace.mk x₀ ∈ V ∧
      interior (closure V) ⊆ W := by
  have hfin : (range data.d \ (ClusterSpace.mk ⁻¹' W)).Finite :=
    hWopen.2.1 ⟨x₀, hxW, hxD⟩
  have hr_exists : ∀ n : ℕ, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W →
      ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧ Metric.closedBall (data.d n) r ⊆ ClusterSpace.mk ⁻¹' W := by
    intro n hn
    obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hWopen.1 (data.d n) hn
    refine ⟨min (r₀ / 2) (1 / 8), lt_min (by linarith) (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num), ?_⟩
    exact (Metric.closedBall_subset_ball (lt_of_le_of_lt (min_le_left _ _) (by linarith))).trans
      hr₀sub
  classical
  let r : ℕ → ℝ := fun n ↦
    if h : data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W then (hr_exists n h).choose else 0
  have hr_pos : ∀ n, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W → 0 < r n := by
    intro n h; simp only [r, h, ↓reduceDIte]; exact (hr_exists n h).choose_spec.1
  have hr_lt : ∀ n, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W → r n < 1 / 4 := by
    intro n h; simp only [r, h, ↓reduceDIte]; exact (hr_exists n h).choose_spec.2.1
  have hr_sub : ∀ n, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W →
      Metric.closedBall (data.d n) (r n) ⊆ ClusterSpace.mk ⁻¹' W := by
    intro n h; simp only [r, h, ↓reduceDIte]; exact (hr_exists n h).choose_spec.2.2
  let V₀ : Set E := ⋃ (n : ℕ) (_ : data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W),
    Metric.ball (data.d n) (r n)
  let C₀ : Set E := ⋃ (n : ℕ) (_ : data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W),
    Metric.closedBall (data.d n) (r n)
  let F : Set E := range data.d \ (ClusterSpace.mk ⁻¹' W)
  have hV₀open : IsOpen V₀ := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  have hV₀notZ : data.z ∉ V₀ := by
    simp only [V₀, mem_iUnion, Metric.mem_ball, not_exists]
    intro n hn hlt
    linarith [data.hzSep n, hr_lt n hn]
  have hVopen : IsOpen (ClusterSpace.mk (data := data) '' V₀) := by
    refine isOpen_image_mk hV₀open (fun _ ↦ ?_) (fun hz ↦ (hV₀notZ hz).elim)
    refine hfin.subset ?_
    rintro _ ⟨⟨n, rfl⟩, hnot⟩
    refine ⟨⟨n, rfl⟩, fun hnW ↦ hnot ?_⟩
    exact mem_iUnion₂.mpr ⟨n, hnW, Metric.mem_ball_self (hr_pos n hnW)⟩
  have hxV : ClusterSpace.mk (data := data) x₀ ∈ ClusterSpace.mk '' V₀ := by
    obtain ⟨n, rfl⟩ := hxD
    exact ⟨data.d n, mem_iUnion₂.mpr ⟨n, hxW, Metric.mem_ball_self (hr_pos n hxW)⟩, rfl⟩
  have hC₀cl : IsClosed C₀ := by
    rw [← isOpen_compl_iff, Metric.isOpen_iff]
    intro p hp
    by_cases hnear : ∃ n : ℕ, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W ∧
        dist p (data.d n) < 1 / 2
    · obtain ⟨n, hnW, hpn⟩ := hnear
      have hgt : r n < dist p (data.d n) := by
        by_contra hle
        push Not at hle
        exact hp (mem_iUnion₂.mpr ⟨n, hnW, hle⟩)
      refine ⟨min (dist p (data.d n) - r n) (1 / 4), lt_min (by linarith) (by norm_num),
        fun q hq hqC ↦ ?_⟩
      rw [Metric.mem_ball] at hq
      obtain ⟨m, hmW, hqm⟩ := mem_iUnion₂.mp hqC
      rw [Metric.mem_closedBall] at hqm
      by_cases hmn : m = n
      · subst hmn
        have htri : dist p (data.d m) ≤ dist p q + dist q (data.d m) := dist_triangle _ _ _
        have hq1 : dist p q < dist p (data.d m) - r m := by
          rw [dist_comm]; exact lt_of_lt_of_le hq (min_le_left _ _)
        linarith
      · have h1 := data.hdSep m n hmn
        have hq2 : dist q p < 1 / 4 := lt_of_lt_of_le hq (min_le_right _ _)
        have htri1 : dist (data.d m) (data.d n) ≤ dist (data.d m) p + dist p (data.d n) :=
          dist_triangle _ _ _
        have htri2 : dist (data.d m) p ≤ dist (data.d m) q + dist q p :=
          dist_triangle _ _ _
        rw [dist_comm (data.d m) q] at htri2
        linarith [hr_lt m hmW]
    · push Not at hnear
      refine ⟨1 / 4, by norm_num, fun q hq hqC ↦ ?_⟩
      rw [Metric.mem_ball] at hq
      obtain ⟨m, hmW, hqm⟩ := mem_iUnion₂.mp hqC
      rw [Metric.mem_closedBall] at hqm
      have htri : dist p (data.d m) ≤ dist p q + dist q (data.d m) := dist_triangle _ _ _
      rw [dist_comm p q] at htri
      linarith [hnear m hmW, hr_lt m hmW]
  have hCFcl : IsClosed (ClusterSpace.mk (data := data) '' (C₀ ∪ F)) := by
    rw [← isOpen_compl_iff]
    have hcompl : (ClusterSpace.mk (data := data) '' (C₀ ∪ F))ᶜ =
        ClusterSpace.mk '' (C₀ ∪ F)ᶜ := by
      ext ⟨u⟩; simp
    rw [hcompl]
    refine isOpen_image_mk (hC₀cl.union hfin.isClosed).isOpen_compl ?_ ?_
    · rintro ⟨u, hu, ⟨n, rfl⟩⟩
      by_cases hnW : data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W
      · exact (hu (Or.inl (mem_iUnion₂.mpr
          ⟨n, hnW, Metric.mem_closedBall_self (hr_pos n hnW).le⟩))).elim
      · exact (hu (Or.inr ⟨⟨n, rfl⟩, hnW⟩)).elim
    · intro _
      have : data.B \ (C₀ ∪ F)ᶜ = ∅ := by
        ext u
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false,
          not_and]
        rintro huB (huC | huF)
        · obtain ⟨n, hnW, hun⟩ := mem_iUnion₂.mp huC
          rw [Metric.mem_closedBall, dist_comm] at hun
          linarith [data.hBSep n u huB, hr_lt n hnW]
        · exact Set.disjoint_left.mp data.disjoint_B_range_d huB huF.1
      rw [this]; exact finite_empty
  have hcl_sub : closure (ClusterSpace.mk (data := data) '' V₀) ⊆
      ClusterSpace.mk '' (C₀ ∪ F) := by
    refine closure_minimal ?_ hCFcl
    rintro _ ⟨u, hu, rfl⟩
    obtain ⟨n, hnW, hun⟩ := mem_iUnion₂.mp hu
    exact ⟨u, Or.inl (mem_iUnion₂.mpr ⟨n, hnW, Metric.ball_subset_closedBall hun⟩), rfl⟩
  refine ⟨ClusterSpace.mk '' V₀, hVopen, hxV, fun y hy ↦ ?_⟩
  have hyCF : y ∈ ClusterSpace.mk '' (C₀ ∪ F) := hcl_sub (interior_subset hy)
  obtain ⟨u, huCF, rfl⟩ := hyCF
  rcases huCF with huC | huF
  · obtain ⟨n, hnW, hun⟩ := mem_iUnion₂.mp huC
    exact hr_sub n hnW hun
  · obtain ⟨⟨m, rfl⟩, hmNotW⟩ := huF
    have hIntOpen : IsOpen (interior (closure (ClusterSpace.mk (data := data) '' V₀))) :=
      isOpen_interior
    have hopen_int : IsOpen (ClusterSpace.mk (data := data) ⁻¹'
        interior (closure (ClusterSpace.mk '' V₀))) := hIntOpen.1
    obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hopen_int (data.d m) hy
    obtain ⟨q, hqball, hqne⟩ :=
      data.hdNotIsolated m (min ε (1 / 4)) (lt_min hεpos (by norm_num))
    have hqCF : ClusterSpace.mk (data := data) q ∈ ClusterSpace.mk '' (C₀ ∪ F) :=
      hcl_sub (interior_subset (hεsub (Metric.ball_subset_ball (min_le_left _ _) hqball)))
    obtain ⟨w, hwCF, hwq⟩ := hqCF
    have hEq : w = q := congrArg ClusterSpace.val hwq
    rw [hEq] at hwCF
    have hq4 : dist q (data.d m) < 1 / 4 :=
      lt_of_lt_of_le (Metric.mem_ball.mp hqball) (min_le_right _ _)
    rcases hwCF with hqC | hqF
    · obtain ⟨n, hnW, hqn⟩ := mem_iUnion₂.mp hqC
      rw [Metric.mem_closedBall] at hqn
      have hnm : n ≠ m := fun h ↦ hmNotW (h ▸ hnW)
      have h1 := data.hdSep n m hnm
      have htri : dist (data.d n) (data.d m) ≤ dist (data.d n) q + dist q (data.d m) :=
        dist_triangle _ _ _
      rw [dist_comm (data.d n) q] at htri
      linarith [hr_lt n hnW]
    · obtain ⟨⟨n, rfl⟩, _⟩ := hqF
      have hnm : n ≠ m := fun h ↦ hqne (congrArg data.d h)
      linarith [data.hdSep n m hnm]

/-- Regular-open neighbourhood inside `W` at a point `x₀ ∉ range data.d ∪ {data.z}`. -/
private theorem semiregular_at_outside (data : ClusterData E)
    (hBInf : data.B = ∅ ∨ ∀ x : E, ∃ r > 0, (data.B \ Metric.closedBall x r).Infinite)
    {x₀ : E} {W : Set (ClusterSpace data)}
    (hWopen : IsOpen W) (hxW : ClusterSpace.mk (data := data) x₀ ∈ W)
    (hxD : x₀ ∉ range data.d) (hxZ : x₀ ≠ data.z) :
    ∃ V : Set (ClusterSpace data), IsOpen V ∧ ClusterSpace.mk x₀ ∈ V ∧
      interior (closure V) ⊆ W := by
  have hclDZ : IsClosed (range data.d ∪ {data.z}) :=
    data.isClosed_range_d.union isClosed_singleton
  obtain ⟨r₁, hr₁pos, hr₁sub⟩ :=
    Metric.isOpen_iff.mp (hWopen.1.inter hclDZ.isOpen_compl) x₀ ⟨hxW, fun h ↦ h.elim hxD hxZ⟩
  have hrB : ∃ r₂ > 0, data.B = ∅ ∨ (data.B \ Metric.closedBall x₀ r₂).Infinite := by
    rcases hBInf with hBempty | hInf
    · exact ⟨1, zero_lt_one, Or.inl hBempty⟩
    · obtain ⟨r₂, hr₂pos, hr₂inf⟩ := hInf x₀
      exact ⟨r₂, hr₂pos, Or.inr hr₂inf⟩
  obtain ⟨r₂, hr₂pos, hr₂B⟩ := hrB
  let r := min (r₁ / 2) r₂
  have hrpos : 0 < r := lt_min (by linarith) hr₂pos
  have hcb_sub : Metric.closedBall x₀ r ⊆
      (ClusterSpace.mk (data := data) ⁻¹' W) ∩ (range data.d ∪ {data.z})ᶜ :=
    (Metric.closedBall_subset_ball
      (lt_of_le_of_lt (min_le_left _ _) (by linarith))).trans hr₁sub
  have hball_open : IsOpen (ClusterSpace.mk (data := data) '' Metric.ball x₀ r) := by
    refine isOpen_image_mk Metric.isOpen_ball ?_ ?_
    · rintro ⟨u, hu, huD⟩
      exact ((hcb_sub (Metric.ball_subset_closedBall hu)).2 (Or.inl huD)).elim
    · intro hz
      exact ((hcb_sub (Metric.ball_subset_closedBall hz)).2 (Or.inr rfl)).elim
  have hcl_z : IsClosed (ClusterSpace.mk (data := data) ''
      (Metric.closedBall x₀ r ∪ {data.z})) := by
    rw [← isOpen_compl_iff]
    have hcompl : (ClusterSpace.mk (data := data) ''
        (Metric.closedBall x₀ r ∪ {data.z}))ᶜ =
        ClusterSpace.mk '' (Metric.closedBall x₀ r ∪ {data.z})ᶜ := by
      ext ⟨u⟩; simp
    rw [hcompl]
    refine isOpen_image_mk (Metric.isClosed_closedBall.union isClosed_singleton).isOpen_compl
      ?_ (fun hz ↦ (hz (Or.inr rfl)).elim)
    intro _
    have : range data.d \ (Metric.closedBall x₀ r ∪ {data.z})ᶜ = ∅ := by
      ext u
      simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
      rintro huD (huCB | rfl)
      · exact (hcb_sub huCB).2 (Or.inl huD)
      · exact data.z_notMem_range_d huD
    rw [this]; exact finite_empty
  have hcl_sub : closure (ClusterSpace.mk (data := data) '' Metric.ball x₀ r) ⊆
      ClusterSpace.mk '' (Metric.closedBall x₀ r ∪ {data.z}) := by
    refine closure_minimal ?_ hcl_z
    rintro _ ⟨u, hu, rfl⟩
    exact ⟨u, Or.inl (Metric.ball_subset_closedBall hu), rfl⟩
  refine ⟨ClusterSpace.mk '' Metric.ball x₀ r, hball_open,
    ⟨x₀, Metric.mem_ball_self hrpos, rfl⟩, fun y hy ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hcl_sub (interior_subset hy)
  rcases hu with huCB | rfl
  · exact (hcb_sub huCB).1
  · rcases hr₂B with hBempty | hBinf'
    · have hcl_only : IsClosed (ClusterSpace.mk (data := data) '' Metric.closedBall x₀ r) := by
        rw [← isOpen_compl_iff]
        have hcompl : (ClusterSpace.mk (data := data) '' Metric.closedBall x₀ r)ᶜ =
            ClusterSpace.mk '' (Metric.closedBall x₀ r)ᶜ := by
          ext ⟨u⟩; simp
        rw [hcompl]
        refine isOpen_image_mk Metric.isClosed_closedBall.isOpen_compl ?_
          (fun _ ↦ by simp [hBempty])
        intro _
        have : range data.d \ (Metric.closedBall x₀ r)ᶜ = ∅ := by
          ext u
          simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false,
            not_and]
          exact fun huD huCB ↦ (hcb_sub huCB).2 (Or.inl huD)
        rw [this]; exact finite_empty
      have hz_in : ClusterSpace.mk (data := data) data.z ∈
          ClusterSpace.mk '' Metric.closedBall x₀ r := by
        refine closure_minimal ?_ hcl_only (interior_subset hy)
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨u, Metric.ball_subset_closedBall hu, rfl⟩
      obtain ⟨w, hwCB, hwz⟩ := hz_in
      have hEq : w = data.z := congrArg ClusterSpace.val hwz
      subst hEq
      exact ((hcb_sub hwCB).2 (Or.inr rfl)).elim
    · have hIntOpen : IsOpen (interior (closure
          (ClusterSpace.mk (data := data) '' Metric.ball x₀ r))) := isOpen_interior
      have hfinB : (data.B \ (ClusterSpace.mk (data := data) ⁻¹'
          interior (closure (ClusterSpace.mk '' Metric.ball x₀ r)))).Finite :=
        hIntOpen.2.2 hy
      have hsubB : data.B \ Metric.closedBall x₀ r₂ ⊆
          data.B \ (ClusterSpace.mk (data := data) ⁻¹'
            interior (closure (ClusterSpace.mk '' Metric.ball x₀ r))) := by
        intro b ⟨hbB, hbNot⟩
        refine ⟨hbB, fun hbInt ↦ ?_⟩
        obtain ⟨w, hw, hwb⟩ := hcl_sub (interior_subset hbInt)
        have hEq : w = b := congrArg ClusterSpace.val hwb
        subst hEq
        rcases hw with hwCB | rfl
        · exact hbNot (Metric.closedBall_subset_closedBall (min_le_right _ _) hwCB)
        · exact data.hzNotMemB hbB
      exact (hBinf' (hfinB.subset hsubB)).elim

/-- Semiregularity of `ClusterSpace data`, assuming the two `B`-side conditions (both automatic
when `B = ∅`). -/
theorem semiregularSpace (data : ClusterData E)
    (hBInf : data.B = ∅ ∨ ∀ x : E, ∃ r > 0, (data.B \ Metric.closedBall x r).Infinite)
    (hZ : data.B = ∅ ∨
      ∀ W : Set (ClusterSpace data), IsOpen W → ClusterSpace.mk data.z ∈ W →
        ∃ V : Set (ClusterSpace data), IsOpen V ∧ ClusterSpace.mk data.z ∈ V ∧
          interior (closure V) ⊆ W) :
    SemiregularSpace (ClusterSpace data) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro s hs
    rw [← hs]
    exact isOpen_interior
  · intro x W hxW hWopen
    suffices ∃ V : Set (ClusterSpace data), IsOpen V ∧ x ∈ V ∧ interior (closure V) ⊆ W by
      obtain ⟨V, hVopen, hxV, hVsub⟩ := this
      refine ⟨interior (closure V), interior_closure_regular V, ?_, hVsub⟩
      exact interior_maximal subset_closure hVopen hxV
    obtain ⟨x₀⟩ := x
    by_cases hxD : x₀ ∈ range data.d
    · exact semiregular_at_d data hWopen hxW hxD
    · by_cases hxZ : x₀ = data.z
      · subst hxZ
        rcases hZ with hBempty | hZcase
        · obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hWopen.1 data.z hxW
          let r := min (r₀ / 2) (1 / 2)
          have hrpos : 0 < r := lt_min (by linarith) (by norm_num)
          have hball_open : IsOpen (ClusterSpace.mk (data := data) '' Metric.ball data.z r) := by
            refine isOpen_image_mk Metric.isOpen_ball ?_ (fun _ ↦ by simp [hBempty])
            rintro ⟨u, hu, ⟨n, rfl⟩⟩
            have h1 := data.hzSep n
            have h2 : dist (data.d n) data.z < 1 / 2 :=
              lt_of_lt_of_le (Metric.mem_ball.mp hu) (min_le_right _ _)
            rw [dist_comm] at h2
            linarith
          have hcl : IsClosed (ClusterSpace.mk (data := data) '' Metric.closedBall data.z r) := by
            rw [← isOpen_compl_iff]
            have hcompl : (ClusterSpace.mk (data := data) '' Metric.closedBall data.z r)ᶜ =
                ClusterSpace.mk '' (Metric.closedBall data.z r)ᶜ := by
              ext ⟨u⟩; simp
            rw [hcompl]
            refine isOpen_image_mk Metric.isClosed_closedBall.isOpen_compl ?_
              (fun _ ↦ by simp [hBempty])
            intro _
            have : range data.d \ (Metric.closedBall data.z r)ᶜ = ∅ := by
              ext u
              simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false,
                not_and]
              rintro ⟨n, rfl⟩ hle
              have h1 := data.hzSep n
              have h2 : dist (data.d n) data.z ≤ 1 / 2 := le_trans hle (min_le_right _ _)
              rw [dist_comm] at h2
              linarith
            rw [this]; exact finite_empty
          refine ⟨ClusterSpace.mk '' Metric.ball data.z r, hball_open,
            ⟨data.z, Metric.mem_ball_self hrpos, rfl⟩, ?_⟩
          refine interior_subset.trans ((closure_minimal ?_ hcl).trans ?_)
          · rintro _ ⟨u, hu, rfl⟩; exact ⟨u, Metric.ball_subset_closedBall hu, rfl⟩
          · rintro _ ⟨u, hu, rfl⟩
            exact hr₀sub (Metric.closedBall_subset_ball
              (lt_of_le_of_lt (min_le_left _ _) (by linarith)) hu)
        · exact hZcase W hWopen hxW
      · exact semiregular_at_outside data hBInf hWopen hxW hxD hxZ

end ClusterSpace

/-! ### Homology obstructions from circle retractions -/

/-- A constant continuous map induces the zero map on first singular homology. -/
theorem singularHomologyMap_const_eq_zero {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (y₀ : Y) (x : SingularHomology ℤ X 1) :
    singularHomologyMap ℤ (ContinuousMap.const X y₀) 1 x = 0 := by
  let f₁ : C(X, PUnit) := ContinuousMap.const X PUnit.unit
  let f₂ : C(PUnit, Y) := ContinuousMap.const PUnit y₀
  have hcomp : ContinuousMap.const X y₀ = f₂.comp f₁ := rfl
  rw [hcomp, singularHomologyMap_comp]
  have hsub : Subsingleton (SingularHomology ℤ PUnit 1) :=
    totallyDisconnected_singularHomology_subsingleton ℤ (by omega)
  change (singularHomologyMap ℤ f₂ 1) ((singularHomologyMap ℤ f₁ 1) x) = 0
  rw [Subsingleton.elim ((singularHomologyMap ℤ f₁ 1) x) 0, map_zero]

/-- If `Circle` is a retract of `X`, then `X` does not have trivial first homology. -/
theorem not_trivialFirstHomology_of_retract_circle {X : Type} [TopologicalSpace X]
    (i : C(Circle, X)) (r : C(X, Circle)) (hri : r.comp i = ContinuousMap.id Circle) :
    ¬TrivialFirstHomologySpace X := by
  intro htriv
  have hsubX : Subsingleton (SingularHomology ℤ X 1) := htriv.out
  apply CWManifolds.circle_not_trivialFirstHomology
  refine ⟨⟨fun a b ↦ ?_⟩⟩
  have hmap : singularHomologyMap ℤ i 1 ≫ singularHomologyMap ℤ r 1 =
      𝟙 (SingularHomology ℤ Circle 1) := by
    rw [← singularHomologyMap_comp, hri, singularHomologyMap_id]
  have ha : singularHomologyMap ℤ r 1 (singularHomologyMap ℤ i 1 a) = a :=
    congrArg (fun f ↦ f a) hmap
  have hb : singularHomologyMap ℤ r 1 (singularHomologyMap ℤ i 1 b) = b :=
    congrArg (fun f ↦ f b) hmap
  rw [← ha, ← hb, Subsingleton.elim (singularHomologyMap ℤ i 1 a) (singularHomologyMap ℤ i 1 b)]

/-- If `X` admits a `ℤ`-indexed family of circle inclusions `j n : Circle → X` and continuous
projections `p n : X → Circle` with `p n ∘ j n = id` and `p n ∘ j m` constant for `m ≠ n`, then
`X` does not have finitely generated homology. -/
theorem not_finitelyGeneratedHomology_of_circle_family {X : Type} [TopologicalSpace X]
    (j : ℤ → C(Circle, X)) (p : ℤ → C(X, Circle))
    (hself : ∀ n : ℤ, (p n).comp (j n) = ContinuousMap.id Circle)
    (hne : ∀ m n : ℤ, m ≠ n → ∃ c : Circle, (p n).comp (j m) = ContinuousMap.const Circle c) :
    ¬FinitelyGeneratedHomologySpace X := by
  intro hfg
  -- Obtain a nonzero element `x₀ ∈ H₁(S¹; ℤ)`.
  have hnotSub : ¬Subsingleton (SingularHomology ℤ Circle 1) := fun h ↦
    CWManifolds.circle_not_trivialFirstHomology ⟨h⟩
  have : Nontrivial (SingularHomology ℤ Circle 1) := not_subsingleton_iff_nontrivial.mp hnotSub
  obtain ⟨a, b, hab⟩ := exists_pair_ne (SingularHomology ℤ Circle 1)
  let x₀ : SingularHomology ℤ Circle 1 := a - b
  have hx₀ : x₀ ≠ 0 := sub_ne_zero.mpr hab
  -- `c n := (j n)_* x₀ ∈ H₁(X; ℤ)`.
  let c : ℤ → SingularHomology ℤ X 1 := fun n ↦ singularHomologyMap ℤ (j n) 1 x₀
  -- Since `H₁(X; ℤ)` is finitely generated over the Noetherian ring `ℤ`, its submodule
  -- `N = span (range c)` is finitely generated, hence spanned by `c '' F` for some `F : Finset ℤ`.
  have hfin : Module.Finite ℤ (SingularHomology ℤ X 1) := hfg.fg 1
  have hnoeth : IsNoetherian ℤ (SingularHomology ℤ X 1) :=
    isNoetherian_of_isNoetherianRing_of_finite ℤ (SingularHomology ℤ X 1)
  let N : Submodule ℤ (SingularHomology ℤ X 1) := Submodule.span ℤ (range c)
  have hNfg : N.FG := IsNoetherian.noetherian N
  obtain ⟨S, hS⟩ := hNfg
  have hSsub : ∀ s ∈ S, ∃ F : Finset ℤ, s ∈ Submodule.span ℤ (c '' (F : Set ℤ)) := by
    intro s hs
    have hsN : s ∈ N := by
      rw [← hS]; exact Submodule.subset_span hs
    obtain ⟨T, hTsub, hsT⟩ := Submodule.mem_span_finite_of_mem_span hsN
    classical
    have hchoose : ∀ t ∈ T, ∃ n : ℤ, c n = t := fun t ht ↦ hTsub ht
    let F : Finset ℤ := T.attach.image fun t ↦ (hchoose t.val t.property).choose
    refine ⟨F, Submodule.span_mono ?_ hsT⟩
    intro t ht
    exact ⟨(hchoose t ht).choose, Finset.mem_image.mpr ⟨⟨t, ht⟩, Finset.mem_attach _ _, rfl⟩,
      (hchoose t ht).choose_spec⟩
  classical
  let Fbig : Finset ℤ := S.biUnion fun s ↦ if h : s ∈ S then (hSsub s h).choose else ∅
  have hNle : N ≤ Submodule.span ℤ (c '' (Fbig : Set ℤ)) := by
    rw [← hS, Submodule.span_le]
    intro s hs
    have hsub := (hSsub s hs).choose_spec
    refine Submodule.span_mono (image_mono ?_) hsub
    intro n hn
    refine Finset.mem_biUnion.mpr ⟨s, hs, ?_⟩
    split_ifs with h
    · exact hn
    · exact (h hs).elim
  -- Pick `n₀ ∉ Fbig`.
  obtain ⟨n₀, hn₀⟩ := Infinite.exists_notMem_finset Fbig
  have hcn₀ : c n₀ ∈ Submodule.span ℤ (c '' (Fbig : Set ℤ)) :=
    hNle (Submodule.subset_span ⟨n₀, rfl⟩)
  -- Apply `(p n₀)_*` to `c n₀`: it vanishes on `span (c '' Fbig)` yet equals `x₀ ≠ 0`.
  have hzero : ∀ v ∈ Submodule.span ℤ (c '' (Fbig : Set ℤ)),
      singularHomologyMap ℤ (p n₀) 1 v = 0 := by
    intro v hv
    refine Submodule.span_induction ?_ (map_zero _) (fun u w _ _ hu hw ↦ by simp [hu, hw])
      (fun r u _ hu ↦ by simp [hu]) hv
    rintro _ ⟨m, hmF, rfl⟩
    have hmn₀ : m ≠ n₀ := fun h ↦ hn₀ (h ▸ hmF)
    obtain ⟨y₀, hy₀⟩ := hne m n₀ hmn₀
    change (singularHomologyMap ℤ (j m) 1 ≫ singularHomologyMap ℤ (p n₀) 1) x₀ = 0
    rw [← singularHomologyMap_comp, hy₀]
    exact singularHomologyMap_const_eq_zero y₀ x₀
  have h0 := hzero (c n₀) hcn₀
  have h1 : singularHomologyMap ℤ (p n₀) 1 (c n₀) = x₀ := by
    change (singularHomologyMap ℤ (j n₀) 1 ≫ singularHomologyMap ℤ (p n₀) 1) x₀ = x₀
    rw [← singularHomologyMap_comp, hself n₀, singularHomologyMap_id]
    rfl
  exact hx₀ (h1.symm.trans h0)

end TopologyByExample.ClusterSequence

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CodedCylinderSpace
section _Consolidated_004

/-!
# A countable second countable core-compact space without local compactness

Each finite binary word is assigned a rational height and a closed support
inside its cylinder. A basic open set imposes a strict upper bound on height
and confines supports to a clopen set, with finitely many deletions. Lowering
the height bound gives a way-below neighbourhood.

An infinite binary sequence codes a subset of words. The support test
ensures that the closed subspace supported at the code of a neighbourhood
of the empty word meets that neighbourhood in a set without a highest word.
Upper semicontinuity of height then rules out compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CodedCylinderSpace

/-- Binary sequences, also used as codes for subsets of the space. -/
abbrev Paths := ℕ → Bool

/-- A point is a finite binary word. -/
structure Point where
  /-- The length of the word. -/
  depth : ℕ
  /-- The letter at each position. -/
  bits : Fin depth → Bool

instance : Countable Point :=
  (show Function.Injective (fun x : Point ↦ (⟨x.depth, x.bits⟩ : Σ n, Fin n → Bool)) by
    rintro ⟨n, s⟩ ⟨m, t⟩ he
    cases he
    rfl).countable

/-- The empty word. -/
def root : Point := ⟨0, fun _ ↦ false⟩

/-- Initial word of a path. -/
def word (p : Paths) (n : ℕ) : Point := ⟨n, fun i ↦ p i⟩

instance : Nontrivial Point :=
  ⟨root, word (fun _ ↦ false) 1, fun h ↦ Nat.zero_ne_one (congrArg Point.depth h)⟩

/-- An injection of words into the naturals. -/
def idx := (Countable.exists_injective_nat Point).choose

/-- Each word is recorded after its own last bit. -/
def pos (x : Point) := Nat.pair x.depth (idx x)

private theorem pos_injective : Function.Injective pos := by
  intro x y he
  have h := congrArg (fun n ↦ (Nat.unpair n).2) he
  apply (Countable.exists_injective_nat Point).choose_spec
  simpa [pos, idx] using h

/-- A surjective enumeration of labels. -/
def labels := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose

/-- Heights and witness parameters assigned to a depth, with unbounded repetition. -/
def label (n : ℕ) := labels (Nat.unpair n).1

private theorem repeat_label (q r : ℚ) (N d : ℕ) :
    ∃ n > d, label n = (q, r, N) := by
  obtain ⟨k, hk⟩ := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose_spec (q, r, N)
  exact ⟨Nat.pair k (d + 1), Nat.right_le_pair _ _, by simpa [label, labels] using hk⟩

/-- The height of a word depends only on its depth. -/
def height (x : Point) : ℚ := (label x.depth).1

/-- The path marks every sufficiently deep word in a specified height interval. -/
def full (p : Paths) (q r : ℚ) (N : ℕ) : Prop :=
  ∀ k ≥ N, q < (label k).1 → (label k).1 < r → p (pos (word p k)) = true

/-- The closed support of a word. A marked nonempty word can be supported only
if its label witnesses a full interval above its height. -/
def supp (x : Point) : Set Paths :=
  {p | (∀ i : Fin x.depth, p i = x.bits i) ∧
    (x.depth = 0 ∨ p (pos x) = false ∨
      (height x < (label x.depth).2.1 ∧
        full p (height x) (label x.depth).2.1 (label x.depth).2.2))}

private theorem supp_nonempty (x : Point) : (supp x).Nonempty := by
  let p : Paths := fun i ↦ if h : i < x.depth then x.bits ⟨i, h⟩ else false
  exact ⟨p, fun i ↦ by simp [p], Or.inr (Or.inl (by
    have h : x.depth ≤ pos x := Nat.left_le_pair _ _
    simp [p, not_lt.mpr h]))⟩

private theorem supp_sub {x : Point} {p : Paths} (hp : p ∈ supp x) :
    supp x ⊆ PiNat.cylinder p x.depth := by
  intro q hq
  exact PiNat.mem_cylinder_iff.mpr fun i hi ↦
    (hq.1 ⟨i, hi⟩).trans (hp.1 ⟨i, hi⟩).symm

private theorem continuous_bit (k : ℕ) :
    Continuous (fun p : Paths ↦ p (pos (word p k))) := by
  let f : (Fin k → Bool) → ℕ := fun s ↦ pos ⟨k, s⟩
  have hf : Continuous f := continuous_of_discreteTopology
  have hg : Continuous (fun p : Paths ↦ f (fun i ↦ p i)) :=
    hf.comp (continuous_pi fun i ↦ continuous_apply i.val)
  apply continuous_iff_continuousAt.mpr
  intro p
  have he := hg.continuousAt.preimage_mem_nhds (isOpen_discrete
    {f (fun i ↦ p i)} |>.mem_nhds (x := f (fun i ↦ p i)) rfl)
  apply (continuous_apply (A := fun _ : ℕ ↦ Bool) (f (fun i ↦ p i))).continuousAt.congr
  exact Filter.eventually_of_mem he fun q hq ↦ congrArg q (Eq.symm hq)

private theorem closed_supp (x : Point) : IsClosed (supp x) := by
  unfold supp
  simp only [ofPred_and, ofPred_or]
  apply IsClosed.inter
  · change IsClosed {p : Paths | ∀ i : Fin x.depth, p i = x.bits i}
    rw [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_eq (continuous_apply _) continuous_const
  apply IsClosed.union (isClosed_const)
  apply IsClosed.union (isClosed_eq (continuous_apply _) continuous_const)
  apply IsClosed.inter isClosed_const
  unfold full
  simp only [ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_bit k) continuous_const

private theorem word_supported (p : Paths) (n : ℕ)
    (h : p (pos (word p n)) = false ∨
      (label n).1 < (label n).2.1 ∧ full p (label n).1 (label n).2.1 (label n).2.2) :
    p ∈ supp (word p n) := ⟨fun _ ↦ rfl, Or.inr h⟩

private theorem higher_word {p : Paths} {a b : ℚ} {N : ℕ} (hab : a < b)
    (hf : full p a b N) (d : ℕ) :
    ∃ n > d, a < height (word p n) ∧ height (word p n) < b ∧
      p ∈ supp (word p n) ∧ p (pos (word p n)) = true := by
  obtain ⟨q, hq, hq'⟩ := exists_between hab
  obtain ⟨n, hn, he⟩ := repeat_label q b N (max N d)
  have hh : (label n).1 = q := by rw [he]
  have ha : a < (label n).1 := hh.symm ▸ hq
  have hb : (label n).1 < b := hh.symm ▸ hq'
  refine ⟨n, lt_of_le_of_lt (le_max_right _ _) hn, ha, hb, ?_,
    hf n ((le_max_left _ _).trans hn.le) (hh.symm ▸ hq) (hh.symm ▸ hq')⟩
  apply word_supported
  right
  rw [he]
  exact ⟨hq', fun k hk h₁ ↦ hf k hk (hq.trans h₁)⟩

private theorem deep_word (p : Paths) {a b : ℚ} (hab : a < b) (d : ℕ) :
    ∃ n > d, a < height (word p n) ∧ height (word p n) < b ∧ p ∈ supp (word p n) := by
  by_cases h : full p a b (d + 1)
  · obtain ⟨n, hn, ha, hb, hs, _⟩ := higher_word hab h d
    exact ⟨n, hn, ha, hb, hs⟩
  unfold full at h
  push Not at h
  obtain ⟨n, hn, ha, hb, he⟩ := h
  exact ⟨n, hn, ha, hb, word_supported p n (Or.inl (by simpa using he))⟩

private theorem exists_cyl {U : Set Paths} (hu : IsOpen U) {p : Paths} (hp : p ∈ U) :
    ∃ n, PiNat.cylinder p n ⊆ U := by
  obtain ⟨W, ⟨q, n, rfl⟩, h, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hp hu
  exact ⟨n, by rw [PiNat.mem_cylinder_iff_eq.mp h]; exact hs⟩

private theorem clopen_cyl (p : Paths) (n : ℕ) : IsClopen (PiNat.cylinder p n) := by
  refine ⟨?_, PiNat.isOpen_cylinder _ p n⟩
  rw [PiNat.cylinder_eq_pi]
  exact isClosed_set_pi fun i _ ↦ isClosed_singleton

/-- Basic sets confine supports to a clopen region, bound heights and omit finitely many words. -/
def basic (U : Clopens Paths) (a : ℚ) (F : Finset Point) : Set Point :=
  {x | supp x ⊆ U ∧ height x < a ∧ x ∉ F}

instance : TopologicalSpace Point :=
  generateFrom {W | ∃ U a F, W = basic U a F}

/-- The punctured sets with bounded heights and restricted supports form a basis. -/
theorem basis : IsTopologicalBasis {W | ∃ U a F, W = basic U a F} := by
  classical
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨U, a, F, rfl⟩ _ ⟨V, b, G, rfl⟩ x ⟨hx, hy⟩
    refine ⟨_, ⟨U ⊓ V, min a b, F ∪ G, rfl⟩, ?_, ?_⟩
    · exact ⟨subset_inter hx.1 hy.1, lt_min hx.2.1 hy.2.1, by simp [hx.2.2, hy.2.2]⟩
    · rintro z ⟨hz, h, hf⟩
      simp only [Finset.mem_union, not_or] at hf
      exact ⟨⟨fun _ hp ↦ (hz hp).1, (lt_min_iff.mp h).1, hf.1⟩,
        fun _ hp ↦ (hz hp).2, (lt_min_iff.mp h).2, hf.2⟩
  · exact eq_univ_of_forall fun x ↦
      ⟨_, ⟨⊤, height x + 1, ∅, rfl⟩, subset_univ _, by simp, by simp⟩

/-- Every basic set is open. -/
theorem open_basic (U : Clopens Paths) (a : ℚ) (F : Finset Point) :
    IsOpen (basic U a F) := basis.isOpen ⟨U, a, F, rfl⟩

instance : SecondCountableTopology Point := by
  have : Countable (Clopens Paths) := Clopens.countable_iff_secondCountable.mpr inferInstance
  apply basis.secondCountableTopology
  exact (countable_range (fun t : Clopens Paths × ℚ × Finset Point ↦
    basic t.1 t.2.1 t.2.2)).mono (by rintro _ ⟨U, a, F, rfl⟩; exact ⟨(U, a, F), rfl⟩)

instance : T1Space Point where
  t1 x := by
    classical
    apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨_, ?_, open_basic ⊤ (height y + 1) {x}, subset_univ _, by simp, by simpa using hy⟩
    exact fun z hz ↦ by simpa using hz.2.2

private theorem closed_slice (p : Paths) : IsClosed {x | p ∈ supp x} := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨n, hn⟩ := exists_cyl (closed_supp x).isOpen_compl (show p ∈ (supp x)ᶜ from hx)
  let U : Clopens Paths := ⟨(PiNat.cylinder p n)ᶜ, (clopen_cyl p n).compl⟩
  refine ⟨_, ?_, open_basic U (height x + 1) ∅,
    fun q hq hc ↦ hn hc hq, by simp, by simp⟩
  exact fun y hy hp ↦ hy.1 hp (PiNat.self_mem_cylinder _ _)
private theorem shallow_finite (N : ℕ) : {x : Point | x.depth ≤ N}.Finite := by
  let f : (Σ n : Fin (N + 1), Fin n.val → Bool) → Point := fun z ↦ ⟨z.1.val, z.2⟩
  apply (finite_range f).subset
  rintro ⟨n, w⟩ (h : n ≤ N)
  exact ⟨⟨⟨n, Nat.lt_succ_of_le h⟩, w⟩, rfl⟩

private theorem bound_depth (F : Finset Point) : ∃ n, ∀ x ∈ F, x.depth ≤ n := by
  obtain ⟨n, hn⟩ := (F.finite_toSet.image Point.depth).bddAbove
  exact ⟨n, fun _ hx ↦ hn (mem_image_of_mem _ hx)⟩

private theorem patch {U : Clopens Paths} {a b : ℚ} {F : Finset Point}
    (hab : a < b) {𝒰 : Set (Set Point)} (ho : ∀ W ∈ 𝒰, IsOpen W)
    (hc : basic U b F ⊆ ⋃₀ 𝒰) (p : Paths) (hp : p ∈ U) :
    ∃ W ∈ 𝒰, ∃ k : ℕ, ∀ x : Point, height x < a → k < x.depth →
      ∀ z ∈ supp x, z ∈ PiNat.cylinder p k → x ∈ W := by
  obtain ⟨d, hd⟩ := exists_cyl U.isOpen hp
  obtain ⟨l, hl⟩ := bound_depth F
  obtain ⟨n, hn, h₁, h₂, hs⟩ := deep_word p hab (max d l)
  have hmem : word p n ∈ basic U b F :=
    ⟨(supp_sub hs).trans ((PiNat.cylinder_anti p ((le_max_left d l).trans hn.le)).trans hd),
      h₂, fun h ↦ (not_lt.mpr (hl _ h)) (lt_of_le_of_lt (le_max_right d l) hn)⟩
  obtain ⟨W, hw, hm⟩ := hc hmem
  obtain ⟨_, ⟨V, c, G, rfl⟩, hv, hsub⟩ := basis.exists_subset_of_mem_open hm (ho W hw)
  obtain ⟨e, he⟩ := exists_cyl V.isOpen (hv.1 hs)
  obtain ⟨j, hj⟩ := bound_depth G
  refine ⟨W, hw, max e j, fun x hx hdepth z hz hzp ↦ hsub ⟨?_, hx.trans (h₁.trans hv.2.1), ?_⟩⟩
  · apply (supp_sub hz).trans
    apply (PiNat.cylinder_anti z hdepth.le).trans
    rw [PiNat.mem_cylinder_iff_eq.mp hzp]
    exact (PiNat.cylinder_anti p (le_max_left _ _)).trans he
  · exact fun h ↦ (hj x h).not_gt (lt_of_le_of_lt (le_max_right e j) hdepth)

/-- Lowering the height bound gives a way-below pair of basic neighbourhoods. -/
theorem wayBelow_basic (U : Clopens Paths) {a b : ℚ} (hab : a < b) (F : Finset Point) :
    WayBelowOpen (basic U a F) (basic U b F) := by
  classical
  have hs : basic U a F ⊆ basic U b F := fun x hx ↦ ⟨hx.1, hx.2.1.trans hab, hx.2.2⟩
  refine ⟨hs, fun 𝒰 ho hc ↦ ?_⟩
  choose! W hw k hk using patch hab ho hc
  obtain ⟨I, hi, hfin, hcov⟩ := U.isClosed.isCompact.elim_finite_subcover_image
    (b := (U : Set Paths)) (c := fun p ↦ PiNat.cylinder p (k p))
    (fun _ _ ↦ PiNat.isOpen_cylinder _ _ _)
    (fun p hp ↦ mem_iUnion₂.mpr ⟨p, hp, PiNat.self_mem_cylinder _ _⟩)
  obtain ⟨N, hn⟩ := (hfin.image k).bddAbove
  have hrest : (basic U a F \ ⋃₀ (W '' I)).Finite := by
    apply (shallow_finite N).subset
    rintro x ⟨hx, hm⟩
    change x.depth ≤ N
    by_contra! h
    obtain ⟨z, hz⟩ := supp_nonempty x
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.mp (hcov (hx.1 hz))
    exact hm ⟨W p, mem_image_of_mem _ hp,
      hk p (hi hp) x hx.2.1 (lt_of_le_of_lt (hn (mem_image_of_mem _ hp)) h) z hz hzp⟩
  obtain ⟨J, hj, hjf, hjc⟩ := hrest.isCompact.elim_finite_subcover_image ho
    (by rw [← sUnion_eq_biUnion]; exact sdiff_subset.trans (hs.trans hc))
  refine ⟨W '' I ∪ J, union_subset (image_subset_iff.mpr fun p hp ↦ hw p (hi hp)) hj,
    (hfin.image W).union hjf, ?_⟩
  rw [sUnion_union]
  rw [← sUnion_eq_biUnion] at hjc
  exact fun x hx ↦ or_iff_not_imp_left.mpr fun h ↦ hjc ⟨hx, h⟩

instance : CoreCompactSpace Point where
  exists_wayBelowOpen W hw x hx := by
    obtain ⟨_, ⟨U, b, F, rfl⟩, hb, hs⟩ := basis.exists_subset_of_mem_open hx hw
    obtain ⟨a, ha, hab⟩ := exists_between hb.2.1
    exact ⟨_, open_basic U a F, ⟨hb.1, ha, hb.2.2⟩,
      WayBelowOpen.mono subset_rfl (wayBelow_basic U hab F) hs⟩

private theorem upper_height : UpperSemicontinuous height := by
  apply upperSemicontinuous_iff_isOpen_preimage.mpr
  intro a
  have he : height ⁻¹' Iio a = basic ⊤ a ∅ := by
    ext x
    simp [basic]
  rw [he]
  exact open_basic _ _ _

private theorem coding (K : Set Point) : ∃ p : Paths, ∀ x, p (pos x) = true ↔ x ∈ K := by
  classical
  refine ⟨fun i ↦ decide (i ∈ pos '' K), fun x ↦ ?_⟩
  simp only [decide_eq_true_eq, pos_injective.mem_set_image]

private theorem root_supp (p : Paths) : p ∈ supp root :=
  ⟨fun i ↦ Fin.elim0 i, Or.inl rfl⟩

/-- No neighbourhood of the empty word is compact. -/
theorem not_compact_nhds {K : Set Point} (hk : K ∈ 𝓝 root) : ¬ IsCompact K := by
  intro hc
  obtain ⟨p, hp⟩ := coding K
  obtain ⟨x, ⟨hx, hs⟩, hmax⟩ := UpperSemicontinuousOn.exists_isMaxOn
    (f := height) (s := K ∩ {x | p ∈ supp x})
    ⟨root, mem_of_mem_nhds hk, root_supp p⟩ (hc.inter_right (closed_slice p))
      (upper_height.upperSemicontinuousOn _)
  have hf : ∃ b N, height x < b ∧ full p (height x) b N := by
    rcases hs.2 with hzero | hfalse | ⟨hl, ht⟩
    · obtain ⟨W, hwk, hw, hr⟩ := mem_nhds_iff.mp hk
      obtain ⟨_, ⟨U, b, F, rfl⟩, hb, hsub⟩ := basis.exists_subset_of_mem_open hr hw
      obtain ⟨d, hd⟩ := bound_depth F
      have he : height x = height root := by rw [height, hzero]; rfl
      refine ⟨b, d + 1, he ▸ hb.2.1, fun k h _ hl ↦ (hp _).mpr (hwk (hsub ?_))⟩
      exact ⟨fun q _ ↦ hb.1 (root_supp q), hl, fun hm ↦ (hd _ hm).not_gt h⟩
    · exact (Bool.false_ne_true (hfalse.symm.trans ((hp x).mpr hx))).elim
    · exact ⟨_, _, hl, ht⟩
  obtain ⟨b, N, hl, ht⟩ := hf
  obtain ⟨n, _, hn, _, hsp, hbit⟩ := higher_word hl ht 0
  exact hn.not_ge (hmax (show word p n ∈ K ∩ {y | p ∈ supp y} from
    ⟨(hp _).mp hbit, hsp⟩))

/-- Even weak local compactness fails. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Point := by
  intro h
  obtain ⟨K, hc, hk⟩ := h.exists_compact_mem_nhds root
  exact not_compact_nhds hk hc

/-- A countable second countable T₁ core-compact space need not be locally compact. -/
theorem exists_counterexample : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ SecondCountableTopology X ∧ T1Space X ∧ CoreCompactSpace X ∧
      ¬ LocallyCompactSpace X :=
  ⟨Point, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_weaklyLocallyCompactSpace inferInstance⟩

/-- At each path in the support, a neighbourhood contains all sufficiently long
words supported at that path whose heights do not exceed the centre's height. -/
theorem deep_in_nhds {p : Paths} {x : Point} (hs : p ∈ supp x)
    {W : Set Point} (hw : W ∈ 𝓝 x) :
    ∃ n, ∀ y : Point, n < y.depth → p ∈ supp y → height y ≤ height x → y ∈ W := by
  obtain ⟨U, huw, huo, hux⟩ := mem_nhds_iff.mp hw
  obtain ⟨_, ⟨V, a, F, rfl⟩, hv, hsub⟩ := basis.exists_subset_of_mem_open hux huo
  obtain ⟨m, hm⟩ := exists_cyl V.isOpen (hv.1 hs)
  obtain ⟨d, hd⟩ := bound_depth F
  refine ⟨max d m, fun y hy hsy hl ↦ huw (hsub ⟨?_, hl.trans_lt hv.2.1, ?_⟩)⟩
  · exact (supp_sub hsy).trans ((PiNat.cylinder_anti p
      ((le_max_right d m).trans hy.le)).trans hm)
  · exact fun h ↦ (hd y h).not_gt (lt_of_le_of_lt (le_max_left d m) hy)

/-- Every open neighbourhood contains words of greater depth than its centre. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Point := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨p, hs⟩ := supp_nonempty x
  obtain ⟨d, hd⟩ := deep_in_nhds hs (hx.mem_nhds (mem_singleton x))
  obtain ⟨n, hn, _, hl, hsp⟩ :=
    deep_word p (sub_lt_self (height x) zero_lt_one) (max d x.depth)
  have he : word p n = x := hd _ (lt_of_le_of_lt (le_max_left _ _) hn) hsp hl.le
  exact (lt_of_le_of_lt (le_max_right d x.depth) hn).ne (congrArg Point.depth he).symm

private theorem compact_insert {p : Paths} {x : Point} (hs : p ∈ supp x) {a : ℚ}
    (ha : a ≤ height x) : IsCompact (insert x {y | p ∈ supp y ∧ height y < a}) := by
  let S := {y | p ∈ supp y ∧ height y < a}
  have ht : Filter.Tendsto (Subtype.val : S → Point) Filter.cofinite (𝓝 x) := by
    intro W hw
    obtain ⟨n, hn⟩ := deep_in_nhds hs hw
    apply Filter.mem_cofinite.mpr
    apply ((shallow_finite n).preimage Subtype.val_injective.injOn).subset
    intro y hy
    exact le_of_not_gt fun h ↦ hy (hn y.val h y.property.1 (y.property.2.le.trans ha))
  simpa [S] using ht.isCompact_insert_range_of_cofinite

/-- Two compact sets intersect in a strict lower ray of a closed slice. -/
theorem noncompact_intersection (p : Paths) :
    ∃ K L : Set Point, IsCompact K ∧ IsSaturated K ∧ IsCompact L ∧ IsSaturated L ∧
      K ∩ L = {y | p ∈ supp y ∧ height y < 0} ∧ ¬ IsCompact (K ∩ L) := by
  obtain ⟨n, _, h₁, h₂, hs⟩ := deep_word p (show (0 : ℚ) < 1 by decide) 0
  obtain ⟨m, _, h₃, _, ht⟩ := deep_word p (show (1 : ℚ) < 2 by decide) 0
  have hne : word p n ≠ word p m := fun he ↦ (h₂.trans h₃).ne (congrArg height he)
  have hsat (S : Set Point) : IsSaturated S :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  let S := {y | p ∈ supp y ∧ height y < 0}
  have he : insert (word p n) S ∩ insert (word p m) S = S := by
    ext y
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  refine ⟨_, _, compact_insert hs h₁.le, hsat _, compact_insert ht (zero_lt_one.trans h₃).le,
    hsat _, he, ?_⟩
  rw [he]
  intro hc
  obtain ⟨k, _, _, hl, hsp⟩ := deep_word p (show (-1 : ℚ) < 0 by decide) 0
  obtain ⟨x, hx, hmax⟩ := UpperSemicontinuousOn.exists_isMaxOn (f := height) (s := S)
    ⟨word p k, hsp, hl⟩ hc (upper_height.upperSemicontinuousOn _)
  obtain ⟨i, _, hi, hi', hsi⟩ := deep_word p hx.2 0
  exact hi.not_ge (hmax (show word p i ∈ S from ⟨hsi, hi'⟩))

/-- The space is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace Point := by
  intro h
  obtain ⟨K, L, hk, hs, hl, ht, _, hn⟩ := noncompact_intersection (fun _ ↦ false)
  exact hn (h.isCompact_inter K L hk hs hl ht)

private theorem root_meets {U V : Set Point} (hu : IsOpen U) (hr : root ∈ U)
    (hv : IsOpen V) (hne : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨p, hs⟩ := supp_nonempty x
  obtain ⟨m, hm⟩ := deep_in_nhds (root_supp p) (hu.mem_nhds hr)
  obtain ⟨n, hn⟩ := deep_in_nhds hs (hv.mem_nhds hx)
  obtain ⟨k, hk, _, hl, hsp⟩ := deep_word p
    (sub_lt_self (min (height root) (height x)) zero_lt_one) (max m n)
  exact ⟨_, hm _ (lt_of_le_of_lt (le_max_left _ _) hk) hsp ((lt_min_iff.mp hl).1.le),
    hn _ (lt_of_le_of_lt (le_max_right _ _) hk) hsp ((lt_min_iff.mp hl).2.le)⟩

instance : PreconnectedSpace Point where
  isPreconnected_univ U V hu hv hc hn hm := by
    rcases hc (mem_univ root) with hr | hr
    · obtain ⟨x, hx⟩ := root_meets hu hr hv (hm.mono inter_subset_right)
      exact ⟨x, trivial, hx⟩
    · obtain ⟨x, hx, hy⟩ := root_meets hv hr hu (hn.mono inter_subset_right)
      exact ⟨x, trivial, hy, hx⟩

private theorem cylinder_nonempty (p : Paths) :
    ∃ x : Point, supp x ⊆ PiNat.cylinder p 1 ∧ height x < 1 := by
  obtain ⟨n, hn, _, hl, hs⟩ := deep_word p (zero_lt_one (α := ℚ)) 1
  exact ⟨_, (supp_sub hs).trans (PiNat.cylinder_anti p hn.le), hl⟩

/-- Two disjoint prefix cylinders yield disjoint nonempty open sets. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace Point := by
  intro h
  let C := fun p : Paths ↦ (⟨PiNat.cylinder p 1, clopen_cyl p 1⟩ : Clopens Paths)
  have hn (p : Paths) : (basic (C p) 1 ∅).Nonempty := by
    obtain ⟨x, hx, hl⟩ := cylinder_nonempty p
    exact ⟨x, hx, hl, by simp⟩
  obtain ⟨y, hy, hz⟩ := nonempty_preirreducible_inter (open_basic _ _ _) (open_basic _ _ _)
    (hn (fun _ ↦ false)) (hn (fun _ ↦ true))
  obtain ⟨q, hq⟩ := supp_nonempty y
  exact Bool.false_ne_true ((PiNat.mem_cylinder_iff.mp (hy.1 hq) 0 zero_lt_one).symm.trans
    (PiNat.mem_cylinder_iff.mp (hz.1 hq) 0 zero_lt_one))

/-- The closed height bound at the root gives a compact set with nonempty interior. -/
theorem not_nowhereLocallyCompactSpace : ¬ NowhereLocallyCompactSpace Point := by
  intro h
  let S := {x | height x ≤ height root}
  have ht : Filter.Tendsto (Subtype.val : S → Point) Filter.cofinite (𝓝 root) := by
    intro W hw
    obtain ⟨V, hvw, hv, hr⟩ := mem_nhds_iff.mp hw
    obtain ⟨_, ⟨U, a, F, rfl⟩, ha, hs⟩ := basis.exists_subset_of_mem_open hr hv
    apply Filter.mem_cofinite.mpr
    apply (F.finite_toSet.preimage Subtype.val_injective.injOn).subset
    intro x hx
    exact by_contra fun hn ↦ hx (hvw (hs ⟨fun p _ ↦ ha.1 (root_supp p),
      lt_of_le_of_lt x.property ha.2.1, hn⟩))
  have hc : IsCompact S := by
    have hr : root ∈ S := le_refl (height root)
    simpa [insert_eq_of_mem hr] using ht.isCompact_insert_range_of_cofinite
  obtain ⟨n, _, _, hl, _⟩ := deep_word (fun _ ↦ false) (sub_lt_self (height root) zero_lt_one) 0
  have hi : word (fun _ ↦ false) n ∈ interior S :=
    interior_maximal (show height ⁻¹' Iio (height root) ⊆ S from
      fun x hx ↦ (show height x < height root from hx).le)
      (upper_height.isOpen_preimage _) hl
  rw [h.out S hc] at hi
  exact hi
/-- Compactness and the Baire property can be independently prescribed among
countable second countable T₁ core-compact spaces failing local compactness. -/
theorem exists_variants (k b : Bool) : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ SecondCountableTopology X ∧ T1Space X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧
    (CompactSpace X ↔ k = true) ∧ (BaireSpace X ↔ b = true) := by
  have hn : ¬ BaireSpace Point := fun _ ↦ not_hasIsolatedPoint
    (hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace)
  have hl : ¬ LocallyCompactSpace Point := fun _ ↦ not_weaklyLocallyCompactSpace inferInstance
  have hbase : ∃ X : Type, ∃ _ : TopologicalSpace X,
      Countable X ∧ FirstCountableTopology X ∧ T1Space X ∧ CoreCompactSpace X ∧
      ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧
      (CompactSpace X ↔ k = true) ∧ ¬ BaireSpace X := by
    cases k with
    | false =>
      exact ⟨Point, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, hl,
        not_coherentSpace, iff_of_false (fun _ ↦ not_weaklyLocallyCompactSpace inferInstance)
          Bool.false_ne_true, hn⟩
    | true =>
      exact ⟨CofinitePoint Point, inferInstance, inferInstance, CofinitePoint.firstCountable,
        CofinitePoint.t1Space_iff.mpr inferInstance,
        CofinitePoint.coreCompactSpace_iff.mpr inferInstance,
        fun h ↦ hl (CofinitePoint.locallyCompactSpace_iff.mp h),
        fun h ↦ not_coherentSpace (CofinitePoint.reflectCoherentSpace h),
        iff_of_true CofinitePoint.compactSpace rfl, fun h ↦ hn (CofinitePoint.baireSpace_iff.mp h)⟩
  obtain ⟨X, t, hc, hf, ht, hcc, hlc, hco, hk, hb⟩ := hbase
  cases b with
  | false =>
    exact ⟨X, t, hc, inferInstance, ht, hcc, hlc, hco, hk, iff_of_false hb Bool.false_ne_true⟩
  | true =>
    have : Countable (AlexandroffDuplicate X) := AlexandroffDuplicate.countable_iff.mpr hc
    exact ⟨AlexandroffDuplicate X, inferInstance, inferInstance, inferInstance,
      AlexandroffDuplicate.t1Space_iff.mpr ht, AlexandroffDuplicate.coreCompactSpace_iff.mpr hcc,
      fun h ↦ hlc (AlexandroffDuplicate.locallyCompactSpace_iff.mp h),
      fun h ↦ hco (AlexandroffDuplicate.reflectCoherentSpace h),
      AlexandroffDuplicate.compactSpace_iff.trans hk,
      iff_of_true AlexandroffDuplicate.baireSpace rfl⟩
end TopologyByExample.CodedCylinderSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CountableDenseExtensionBingExampleH
section _Consolidated_005

/-!
# The countable dense extension of a space

For a space `Z`, the *countable dense extension* `CountableDenseExtension Z` is the set `Z ⊕ ℕ` in
which a set is open when its trace on `Z` is open in `Z` and, if that trace is nonempty, its trace
on `ℕ` is cofinite. The points of `ℕ` are isolated, they form a dense set, and `Z` is a subspace.
Every point of `ℕ` converges to every point of `Z`.

For `Z` a nonempty `G_δ` space the extension is a `G_δ` space, and it has a nontrivial convergent
sequence. If `Z` is T₁ the extension is T₁; if `Z` has two points it is not Hausdorff, not KC,
not `k₂`-Hausdorff (nor `k₁`-Hausdorff), not anticompact and not countable dense homogeneous.
It is separable with a countable `π`-base, and countable tightness fails if it fails in `Z`.
With `Z` Bing's Example H these are the properties of the brief.

## Main results

* `CountableDenseExtension.t1Space`, `gDeltaSpace`, `separableSpace`, `countablePiWeight`,
  `hasNontrivialConvergentSequence`
* `CountableDenseExtension.not_t2Space`, `not_kcSpace`, `not_kTwoHausdorff`, `not_anticompactSpace`,
  `not_countableDenseHomogeneousSpace`, `not_countablyTightSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

/-- The countable dense extension of `Z`: the space `Z ⊕ ℕ` in which a set is open when its trace
on `Z` is open and, if that trace is nonempty, its trace on `ℕ` is cofinite. -/
def CountableDenseExtension (Z : Type u) : Type u := Z ⊕ ℕ

namespace CountableDenseExtension

variable {Z : Type u}

/-- The point of the extension coming from `Z`. -/
def ofZ (z : Z) : CountableDenseExtension Z := Sum.inl z

/-- The isolated point of the extension with index `n`. -/
def ofNat (n : ℕ) : CountableDenseExtension Z := Sum.inr n

lemma ofZ_injective : Function.Injective (ofZ : Z → CountableDenseExtension Z) :=
  fun _ _ h ↦ Sum.inl_injective h

lemma ofNat_injective : Function.Injective (ofNat : ℕ → CountableDenseExtension Z) :=
  fun _ _ h ↦ Sum.inr_injective h

/-- Induction on points of the extension. -/
lemma ind {P : CountableDenseExtension Z → Prop} (hz : ∀ z, P (ofZ z)) (hn : ∀ n, P (ofNat n))
    (x : CountableDenseExtension Z) : P x := by
  rcases x with z | n
  · exact hz z
  · exact hn n

lemma ofZ_ne_ofNat (z : Z) (n : ℕ) : (ofZ z : CountableDenseExtension Z) ≠ ofNat n :=
  fun h ↦ Sum.inl_ne_inr h

@[simp] lemma ofZ_ne_ofNat' (z : Z) (n : ℕ) : (ofZ z : CountableDenseExtension Z) = ofNat n ↔
    False := iff_false_intro (ofZ_ne_ofNat z n)

@[simp] lemma ofNat_ne_ofZ (n : ℕ) (z : Z) : (ofNat n : CountableDenseExtension Z) = ofZ z ↔
    False := iff_false_intro (ofZ_ne_ofNat z n).symm

@[simp] lemma ofZ_inj {z w : Z} : (ofZ z : CountableDenseExtension Z) = ofZ w ↔ z = w :=
  ofZ_injective.eq_iff

@[simp] lemma ofNat_inj {n m : ℕ} : (ofNat n : CountableDenseExtension Z) = ofNat m ↔ n = m :=
  ofNat_injective.eq_iff

/-- The trace of a set on `Z`. -/
def trZ (s : Set (CountableDenseExtension Z)) : Set Z := {z | ofZ z ∈ s}

/-- The trace of a set on the isolated points. -/
def trN (s : Set (CountableDenseExtension Z)) : Set ℕ := {n | ofNat n ∈ s}

@[simp] lemma mem_trZ {s : Set (CountableDenseExtension Z)} {z : Z} : z ∈ trZ s ↔ ofZ z ∈ s :=
  Iff.rfl

@[simp] lemma mem_trN {s : Set (CountableDenseExtension Z)} {n : ℕ} : n ∈ trN s ↔ ofNat n ∈ s :=
  Iff.rfl

/-- The set with trace `V` on `Z` and trace `T` on the isolated points. -/
def mk (V : Set Z) (T : Set ℕ) : Set (CountableDenseExtension Z) := ofZ '' V ∪ ofNat '' T

@[simp] lemma trZ_mk (V : Set Z) (T : Set ℕ) : trZ (mk V T) = V := by
  ext z
  simp only [mk, mem_trZ, mem_union, mem_image]
  constructor
  · rintro (⟨w, hw, e⟩ | ⟨k, _, e⟩)
    · exact ofZ_injective e ▸ hw
    · exact absurd e.symm (ofZ_ne_ofNat z k)
  · exact fun h ↦ Or.inl ⟨z, h, rfl⟩

@[simp] lemma trN_mk (V : Set Z) (T : Set ℕ) : trN (mk V T) = T := by
  ext n
  simp only [mk, mem_trN, mem_union, mem_image]
  constructor
  · rintro (⟨w, _, e⟩ | ⟨k, hk, e⟩)
    · exact absurd e (ofZ_ne_ofNat w n)
    · exact ofNat_injective e ▸ hk
  · exact fun h ↦ Or.inr ⟨n, h, rfl⟩

variable [TopologicalSpace Z]

instance instTopologicalSpace : TopologicalSpace (CountableDenseExtension Z) where
  IsOpen s := IsOpen (trZ s) ∧ ((trZ s).Nonempty → (trN s)ᶜ.Finite)
  isOpen_univ := by
    refine ⟨?_, by simp [trN]⟩
    have : trZ (univ : Set (CountableDenseExtension Z)) = univ := by ext; simp
    rw [this]; exact isOpen_univ
  isOpen_inter s t hs ht := by
    have e1 : trZ (s ∩ t) = trZ s ∩ trZ t := by ext; simp
    have e2 : trN (s ∩ t) = trN s ∩ trN t := by ext; simp
    refine ⟨by rw [e1]; exact hs.1.inter ht.1, fun h ↦ ?_⟩
    rw [e1] at h
    have h1 : (trZ s).Nonempty := h.mono inter_subset_left
    have h2 : (trZ t).Nonempty := h.mono inter_subset_right
    rw [e2, compl_inter]
    exact (hs.2 h1).union (ht.2 h2)
  isOpen_sUnion S hS := by
    have e1 : trZ (⋃₀ S) = ⋃ t ∈ S, trZ t := by ext; simp [trZ]
    refine ⟨by rw [e1]; exact isOpen_biUnion fun t ht ↦ (hS t ht).1, fun h ↦ ?_⟩
    rw [e1] at h
    obtain ⟨z, hz⟩ := h
    simp only [mem_iUnion] at hz
    obtain ⟨t, ht, hzt⟩ := hz
    refine ((hS t ht).2 ⟨z, hzt⟩).subset ?_
    intro n hn hn'
    exact hn ⟨t, ht, hn'⟩

lemma isOpen_iff {s : Set (CountableDenseExtension Z)} :
    IsOpen s ↔ IsOpen (trZ s) ∧ ((trZ s).Nonempty → (trN s)ᶜ.Finite) := Iff.rfl

lemma isOpen_singleton_ofNat (n : ℕ) : IsOpen ({ofNat n} : Set (CountableDenseExtension Z)) := by
  refine isOpen_iff.2 ⟨?_, fun ⟨z, hz⟩ ↦ ?_⟩
  · have : trZ ({ofNat n} : Set (CountableDenseExtension Z)) = ∅ := by
      ext z; simp [ofZ_ne_ofNat]
    rw [this]; exact isOpen_empty
  · exact absurd hz (by simp [ofZ_ne_ofNat])

/-- Every open set meeting `Z` contains all but finitely many of the points `ofNat n`. -/
lemma finite_compl_of_mem {s : Set (CountableDenseExtension Z)} (hs : IsOpen s) {z : Z}
    (hz : ofZ z ∈ s) : (trN s)ᶜ.Finite :=
  hs.2 ⟨z, hz⟩

lemma exists_mem_ofNat {s : Set (CountableDenseExtension Z)} (hs : IsOpen s) {z : Z}
    (hz : ofZ z ∈ s) : ∃ N, ∀ n, N ≤ n → ofNat n ∈ s := by
  obtain ⟨N, hN⟩ := (finite_compl_of_mem hs hz).bddAbove
  refine ⟨N + 1, fun n hn ↦ ?_⟩
  by_contra h
  have := hN (show n ∈ (trN s)ᶜ from h)
  omega

/-- The isolated points converge to each point of `Z`. -/
theorem tendsto_ofNat (z : Z) : Tendsto (ofNat : ℕ → CountableDenseExtension Z) atTop
    (𝓝 (ofZ z)) := by
  intro s hs
  obtain ⟨t, hts, ht, hzt⟩ := mem_nhds_iff.1 hs
  obtain ⟨N, hN⟩ := exists_mem_ofNat ht hzt
  rw [mem_map, mem_atTop_sets]
  exact ⟨N, fun n hn ↦ hts (hN n hn)⟩

/-- The inclusion of `Z` is an embedding. -/
theorem isEmbedding_ofZ : IsEmbedding (ofZ : Z → CountableDenseExtension Z) := by
  refine ⟨⟨le_antisymm (fun U hU ↦ ?_) (fun U hU ↦ ?_)⟩, ofZ_injective⟩
  · obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    exact hV.1
  · refine isOpen_induced_iff.2 ⟨mk U univ, isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩, ?_⟩
    · simpa using hU
    · simp
    · ext z
      have : z ∈ trZ (mk U univ) ↔ z ∈ U := by rw [trZ_mk]
      exact this

lemma isOpen_compl_singleton_ofNat (n : ℕ) :
    IsOpen ({ofNat n} : Set (CountableDenseExtension Z))ᶜ := by
  refine isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
  · have : trZ ({ofNat n} : Set (CountableDenseExtension Z))ᶜ = univ := by
      ext z; simp [ofZ_ne_ofNat]
    rw [this]; exact isOpen_univ
  · have : (trN ({ofNat n} : Set (CountableDenseExtension Z))ᶜ)ᶜ = {n} := by
      ext m; simp [ofNat_injective.eq_iff]
    rw [this]; exact finite_singleton n

instance t1Space [T1Space Z] : T1Space (CountableDenseExtension Z) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  induction x using ind with
  | hn n => exact isOpen_compl_singleton_ofNat n
  | hz z =>
  refine isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
  · have : trZ ({ofZ z} : Set (CountableDenseExtension Z))ᶜ = {z}ᶜ := by
      ext w; simp [ofZ_injective.eq_iff]
    rw [this]; exact isOpen_compl_singleton
  · have : (trN ({ofZ z} : Set (CountableDenseExtension Z))ᶜ)ᶜ = ∅ := by
      ext m; simp [trN]
    rw [this]; exact finite_empty

/-- The extension of a space with two points is not Hausdorff. -/
theorem not_t2Space [Nontrivial Z] : ¬ T2Space (CountableDenseExtension Z) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Z
  exact hab (ofZ_injective (tendsto_nhds_unique (tendsto_ofNat a) (tendsto_ofNat b)))

/-- The isolated points are dense. -/
theorem dense_range_ofNat : Dense (range (ofNat : ℕ → CountableDenseExtension Z)) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  induction x using ind with
  | hn n => exact ⟨ofNat n, hx, mem_range_self _⟩
  | hz z =>
    obtain ⟨N, hN⟩ := exists_mem_ofNat hU hx
    exact ⟨ofNat N, hN N le_rfl, mem_range_self _⟩

/-- The isolated points are dense, so the extension is separable. -/
instance separableSpace : SeparableSpace (CountableDenseExtension Z) :=
  ⟨⟨range ofNat, countable_range _, dense_range_ofNat⟩⟩

/-- The singletons of isolated points form a countable `π`-base. -/
instance countablePiWeight : CountablePiWeight (CountableDenseExtension Z) := by
  refine ⟨⟨range fun n ↦ ({ofNat n} : Set (CountableDenseExtension Z)), ⟨?_, ?_⟩,
    countable_range _⟩⟩
  · rintro b ⟨n, rfl⟩
    exact ⟨isOpen_singleton_ofNat n, singleton_nonempty _⟩
  · intro U hU ⟨x, hx⟩
    induction x using ind with
    | hn n => exact ⟨_, ⟨n, rfl⟩, by simpa using hx⟩
    | hz z =>
      obtain ⟨N, hN⟩ := exists_mem_ofNat hU hx
      exact ⟨_, ⟨N, rfl⟩, by simpa using hN N le_rfl⟩

/-- The extension of a nonempty space has a nontrivial convergent sequence. -/
instance hasNontrivialConvergentSequence [Nonempty Z] :
    HasNontrivialConvergentSequence (CountableDenseExtension Z) := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  exact ⟨⟨ofNat, ofZ z, ofNat_injective, tendsto_ofNat z⟩⟩

/-- The extension of a nonempty space is not anticompact: a sequence together with its limit is an
infinite compact set. -/
theorem not_anticompactSpace [Nonempty Z] : ¬ AnticompactSpace (CountableDenseExtension Z) := by
  intro h
  obtain ⟨z⟩ := ‹Nonempty Z›
  have hc := (tendsto_ofNat z).isCompact_insert_range
  have := h.finite_of_isCompact _ hc
  exact (infinite_range_of_injective (ofNat_injective (Z := Z)))
    (this.subset (subset_insert _ _))

/-- The extension of a space with two points is not KC. -/
theorem not_kcSpace [Nontrivial Z] : ¬ KCSpace (CountableDenseExtension Z) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Z
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := CountableDenseExtension Z)
  exact hab (ofZ_injective (this.eq_of_tendsto (tendsto_ofNat a) (tendsto_ofNat b)))

/-- The extension of a space with two points is not `k₂`-Hausdorff. -/
theorem not_kTwoHausdorff [Nontrivial Z] :
    ¬ CompactTests.KTwoHausdorff (CountableDenseExtension Z) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Z
  exact hab (ofZ_injective ((CompactTests.k2h_us (X := CountableDenseExtension Z)).eq_of_tendsto
    (tendsto_ofNat a) (tendsto_ofNat b)))

/-- The extension of a nonempty space is not countable dense homogeneous: a homeomorphism
preserves the set of isolated points, so it cannot carry the dense set of isolated points onto that
set together with a point of `Z`. -/
theorem not_countableDenseHomogeneousSpace [Nonempty Z] :
    ¬ CountableDenseHomogeneousSpace (CountableDenseExtension Z) := by
  intro h
  obtain ⟨z⟩ := ‹Nonempty Z›
  have hd' : Dense (insert (ofZ z) (range (ofNat : ℕ → CountableDenseExtension Z))) :=
    dense_range_ofNat.mono (subset_insert _ _)
  obtain ⟨e, he⟩ := h.out _ _ (countable_range _) dense_range_ofNat
    ((countable_range _).insert _) hd'
  have hmem : ofZ z ∈ e '' range (ofNat : ℕ → CountableDenseExtension Z) := by
    rw [he]; exact mem_insert _ _
  obtain ⟨x, ⟨n, rfl⟩, hx⟩ := hmem
  have hopen : IsOpen ({ofZ z} : Set (CountableDenseExtension Z)) := by
    have := e.isOpenMap _ (isOpen_singleton_ofNat (Z := Z) n)
    rwa [image_singleton, hx] at this
  have hfin := finite_compl_of_mem hopen (mem_singleton _)
  have hinf : (trN ({ofZ z} : Set (CountableDenseExtension Z)))ᶜ = (univ : Set ℕ) := by
    ext m; simp [trN]
  rw [hinf] at hfin
  exact infinite_univ hfin

/-- If the space `Z` is not countably tight, neither is its extension, since `Z` is a
subspace. -/
theorem not_countablyTightSpace (h : ¬ CountablyTightSpace Z) :
    ¬ CountablyTightSpace (CountableDenseExtension Z) := fun hc ↦
  h (CompactHausdorff.countablyTight_of_isEmbedding (hct := hc) isEmbedding_ofZ)

/-- If `Z` is a `G_δ` space, so is its countable dense extension: a closed set `C` is the
intersection of the open sets `V_n ∪ (C ∩ ℕ ∪ [n, ∞))`, where `V_n` are open sets of `Z` with
intersection `C ∩ Z`. -/
instance gDeltaSpace [GDeltaSpace Z] : GDeltaSpace (CountableDenseExtension Z) := by
  refine ⟨fun C hC ↦ ?_⟩
  have hCz : IsClosed (trZ C) := hC.preimage isEmbedding_ofZ.continuous
  obtain ⟨V, hV, hCV⟩ := (GDeltaSpace.out hCz).eq_iInter_nat
  let W : ℕ → Set (CountableDenseExtension Z) := fun n ↦ mk (V n) (trN C ∪ Ici n)
  have hrepr : C = ⋂ n : ℕ, W n := by
    ext x
    induction x using ind with
    | hz z =>
      have h1 : ∀ n, ofZ z ∈ W n ↔ z ∈ V n := fun n ↦ by
        have : z ∈ trZ (W n) ↔ z ∈ V n := by simp only [W, trZ_mk]
        exact this
      simp only [mem_iInter, h1]
      have : ofZ z ∈ C ↔ z ∈ trZ C := Iff.rfl
      rw [this, hCV, mem_iInter]
    | hn m =>
      have h1 : ∀ n, ofNat m ∈ W n ↔ m ∈ trN C ∨ n ≤ m := fun n ↦ by
        have : m ∈ trN (W n) ↔ m ∈ trN C ∪ Ici n := by simp only [W, trN_mk]
        simpa using this
      simp only [mem_iInter, h1]
      constructor
      · intro hm n
        exact Or.inl hm
      · intro h
        rcases h (m + 1) with hk | hk
        · exact hk
        · omega
  rw [hrepr]
  refine IsGδ.iInter_of_isOpen fun n ↦ isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
  · simpa only [W, trZ_mk] using hV n
  · refine (finite_Iio n).subset fun m hm ↦ ?_
    by_contra hmn
    apply hm
    have : m ∈ trN (W n) ↔ m ∈ trN C ∪ Ici n := by simp only [W, trN_mk]
    exact this.2 (Or.inr (mem_Ici.2 (not_lt.1 hmn)))

end CountableDenseExtension

namespace CountableDenseExtensionBingExampleH

/-- The countable dense extension of Bing's Example H. -/
abbrev Space : Type := CountableDenseExtension BingExampleH.Space

instance : Nonempty Space := ⟨CountableDenseExtension.ofZ (Classical.arbitrary _)⟩

instance : Nontrivial Space :=
  ⟨⟨CountableDenseExtension.ofNat 0, CountableDenseExtension.ofNat 1, by simp⟩⟩

/-- The extension is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space Space := CountableDenseExtension.not_t2Space

/-- The extension is not anticompact. -/
theorem not_anticompactSpace : ¬ AnticompactSpace Space :=
  CountableDenseExtension.not_anticompactSpace

/-- The extension is not KC. -/
theorem not_kcSpace : ¬ KCSpace Space := CountableDenseExtension.not_kcSpace

/-- The extension is not `k₂`-Hausdorff. -/
theorem not_kTwoHausdorff : ¬ CompactTests.KTwoHausdorff Space :=
  CountableDenseExtension.not_kTwoHausdorff

/-- The extension is not `k₁`-Hausdorff. -/
theorem not_kOneHausdorff : ¬ CompactTests.KOneHausdorff Space := fun _ ↦
  not_kTwoHausdorff (CompactTests.k1h_k2h (X := Space))

/-- The extension is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace Space :=
  CountableDenseExtension.not_countableDenseHomogeneousSpace

/-- The extension is not countably tight, since Example H is not. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace Space :=
  CountableDenseExtension.not_countablyTightSpace BingSupport.h_not_tight

/-- The extension is a `G_δ` space, since Example H is perfectly normal. -/
theorem gDeltaSpace : GDeltaSpace Space :=
  have : GDeltaSpace BingExampleH.Space := GDeltaSpace.of_perfectlyNormal
  inferInstance

/-- The extension has countable `π`-weight. -/
theorem countablePiWeight : CountablePiWeight Space := inferInstance

/-- The extension has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := inferInstance

/-- The extension is separable. -/
theorem separableSpace : SeparableSpace Space := inferInstance

/-- The extension is T₁. -/
theorem t1Space : T1Space Space := inferInstance

end CountableDenseExtensionBingExampleH

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.DispersionCardinality
section _Consolidated_006

/-!
# Cardinalities of dispersion spaces and ultrafilter constructions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal
namespace TopologyByExample.DispersionCardinality

theorem compactT1_countable : Countable Spaces.CompactT1NonCompactOpenHomeoSpace.Point := by
  open Spaces.CompactT1NonCompactOpenHomeoSpace in
    let f : Option (Option (ℕ × ℤ)) → Point
      | none => .apex
      | some none => .infinity
      | some (some (r, c)) => .cell r c
    have hf : Function.Surjective f := by
      rintro (_ | _ | ⟨r, c⟩)
      · exact ⟨none, rfl⟩
      · exact ⟨some none, rfl⟩
      · exact ⟨some (some (r, c)), rfl⟩
    exact hf.countable

private theorem tail_surj (X : Type) :
    ∃ f : Option (X × Option ℕ) → DispersionTail X, Function.Surjective f := by
  let f : Option (X × Option ℕ) → DispersionTail X
    | none => .apex
    | some (x, none) => .lim x
    | some (x, some n) => .iso x n
  have hf : Function.Surjective f := by
    rintro (⟨x, n⟩ | x | _)
    · exact ⟨some (x, some n), rfl⟩
    · exact ⟨some (x, none), rfl⟩
    · exact ⟨none, rfl⟩
  exact ⟨f, hf⟩

private theorem tail_countable (X : Type) [Countable X] : Countable (DispersionTail X) := by
  obtain ⟨_, hf⟩ := tail_surj X
  exact hf.countable

theorem tailNat_countable : Countable DispersionTailNat := tail_countable ℕ

theorem tailOnePointNat_countable : Countable DispersionTailOnePointNat := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  exact tail_countable (OnePoint ℕ)

theorem doubledRationals_countable :
    Countable T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals := inferInstance

private theorem tail_lower (X : Type) : #X ≤ #(DispersionTail X) := by
  apply mk_le_of_injective (f := DispersionTail.lim)
  exact fun _ _ h ↦ DispersionTail.lim.inj h

theorem rudin_not_lt_continuum : ¬ #(DispersionTailRudinDowker) < 𝔠 :=
  not_lt_of_ge (RudinDowker.continuum_le_cardinal.trans (tail_lower _))

theorem dispersionTree_not_countable : ¬ Countable S1ClusterCT2NonUrysohnCM := by
  intro h
  let b := NonUrysohn.pole false
  let f : OmegaOne → S1ClusterCT2NonUrysohnCM := fun a ↦
    .node (.child (.base b) 0 (DeletedTychonoffPlank.mkCoe a (0 : ℕ)))
  have hf : Function.Injective f := by
    intro x y he
    have hy := (CorkscrewDispersionTree.Node.child.inj
      (CorkscrewDispersionTree.node.inj he)).2.2
    exact OnePoint.coe_injective (congrArg (fun z ↦ z.val.1) hy)
  exact not_countable hf.countable

open UltrafilterCorkscrew

private noncomputable def ordinary (a : OmegaOne) : HalfCorkscrew.Ord :=
  ⟨HalfCorkscrew.chart 0 (UltrafilterPlank.mkCoe a .infty), by
    constructor
    · intro h
      cases h
    · intro n he
      have h := HalfCorkscrew.chart_injective 0 he
      exact OnePoint.coe_ne_infty a (congrArg (fun z ↦ z.val.1) h)⟩

private theorem tree_not_countable (B : Type) : ¬ Countable (UltrafilterCorkscrewTree B) := by
  intro h
  let f : OmegaOne → UltrafilterCorkscrewTree B := fun a ↦ .child (.apex 0) (ordinary a)
  have hf : Function.Injective f := by
    intro a b he
    have ho := (UltrafilterCorkscrewTree.child.inj he).2
    have hp := HalfCorkscrew.chart_injective 0 (congrArg Subtype.val ho)
    exact OnePoint.coe_injective (congrArg (fun z ↦ z.val.1) hp)
  exact not_countable hf.countable

theorem irregularTree_not_countable : ¬ Countable UltrafilterCorkscrewTreeIrregularLattice :=
  tree_not_countable _

theorem nonUrysohnTree_not_countable : ¬ Countable UltrafilterCorkscrewTreeNonUrysohn :=
  tree_not_countable _

private theorem cantor_card : #(ℕ → Bool) = 𝔠 := by
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0]

private theorem continuum_of_layers {X : Type} (i : (ℕ → Bool) → X) (hi : Function.Injective i)
    (f : Option ℕ ⊕ (ℕ × (ℕ → Bool)) → X) (hf : Function.Surjective f) : #X = 𝔠 := by
  refine le_antisymm ((mk_le_of_surjective hf).trans ?_) (cantor_card ▸ mk_le_of_injective hi)
  simp only [mk_sum, mk_option, mk_prod, lift_id, mk_nat, cantor_card]
  rw [Cardinal.add_eq_left le_rfl one_le_aleph0,
    Cardinal.mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero,
    Cardinal.add_eq_right aleph0_le_continuum aleph0_le_continuum]

theorem dispersionCantor_card : #DispersionCantorChain = 𝔠 := by
  refine continuum_of_layers (.layer 0) (fun _ _ he ↦ (DispersionCantorChain.layer.inj he).2)
    (fun | .inl _ => .apex | .inr (m, c) => .layer m c) ?_
  rintro (_ | ⟨m, c⟩)
  · exact ⟨.inl none, rfl⟩
  · exact ⟨.inr (m, c), rfl⟩

theorem ultrafilterCantor_card : #UltrafilterCantorChain = 𝔠 := by
  refine continuum_of_layers (.layer 0) (fun _ _ he ↦ (UltrafilterCantorChain.layer.inj he).2)
    (fun | .inl none => .infty | .inl (some n) => .nat n | .inr (m, c) => .layer m c) ?_
  rintro (_ | n | ⟨m, c⟩)
  · exact ⟨.inl none, rfl⟩
  · exact ⟨.inl (some n), rfl⟩
  · exact ⟨.inr (m, c), rfl⟩

theorem doubledCantor_card : #CompactUltrafilterDoubledCantor = 𝔠 := by
  refine continuum_of_layers .base (fun _ _ he ↦ CompactUltrafilterDoubledCantor.base.inj he)
    (fun | .inl none => .infty | .inl (some n) => .nat n
         | .inr (0, c) => .base c | .inr (_ + 1, c) => .dup c) ?_
  rintro (_ | n | c | c)
  · exact ⟨.inl none, rfl⟩
  · exact ⟨.inl (some n), rfl⟩
  · exact ⟨.inr (0, c), rfl⟩
  · exact ⟨.inr (1, c), rfl⟩

open PointAttachment in
theorem attachedCantor_card : #AttachedDispersionCantorChain = 𝔠 := by
  let p := DispersionCantorChain.apex
  let f : Option DispersionCantorChain → AttachedDispersionCantorChain
    | none => point p
    | some x => base p x
  have hf : Function.Surjective f := by
    intro z
    rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
    · exact ⟨some x, rfl⟩
    · exact ⟨none, rfl⟩
  refine le_antisymm ((mk_le_of_surjective hf).trans ?_) ?_
  · rw [mk_option, dispersionCantor_card, Cardinal.add_eq_left aleph0_le_continuum
      (one_le_aleph0.trans aleph0_le_continuum)]
  · rw [← dispersionCantor_card]
    exact mk_le_of_surjective (retract_surjective p)

open Spaces.WilanskyUltrafilterSpace

private theorem free_card : #Free = 2 ^ 𝔠 := by
  have hu : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  refine le_antisymm ((mk_subtype_le _).trans hu.le) ?_
  let i : StoneCechRemainder → Free := fun u ↦
    ⟨u.val, (Ultrafilter.le_cofinite_or_eq_pure u.val).resolve_right fun ⟨a, ha⟩ ↦
      u.property ⟨a, ha.symm⟩⟩
  rw [← StoneCechRemainder.cardinality]
  exact mk_le_of_injective (f := i) fun _ _ h ↦ Subtype.ext (congrArg (fun z : Free ↦ z.val) h)

theorem wilansky_card : #Space = 2 ^ 𝔠 := by
  have h : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) := aleph0_le_continuum.trans (Cardinal.cantor _).le
  change #(ℕ ⊕ Option (Free × ℕ)) = _
  simp only [mk_sum, mk_option, mk_prod, lift_id, mk_nat, free_card]
  rw [Cardinal.mul_eq_left h h aleph0_ne_zero, Cardinal.add_eq_left h (one_le_aleph0.trans h),
    Cardinal.add_eq_right h h]

theorem wilansky_not_le : ¬ #Space ≤ 𝔠 := by
  rw [wilansky_card]
  exact (Cardinal.cantor _).not_ge

theorem wilansky_le : #Space ≤ 2 ^ 𝔠 := wilansky_card.le

private theorem mul_le {X Y : Type} {c : Cardinal.{0}} (h : ℵ₀ ≤ c)
    (hx : #X ≤ c) (hy : #Y ≤ c) : #(X × Y) ≤ c := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hx hy).trans_eq (Cardinal.mul_eq_self h)

private theorem add_le {X Y : Type} {c : Cardinal.{0}} (h : ℵ₀ ≤ c)
    (hx : #X ≤ c) (hy : #Y ≤ c) : #(X ⊕ Y) ≤ c := by
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hx hy).trans_eq (Cardinal.add_eq_self h)

private theorem opt_le {X : Type} {c : Cardinal.{0}} (h : ℵ₀ ≤ c)
    (hx : #X ≤ c) : #(Option X) ≤ c := by
  rw [mk_option]
  exact (add_le_add hx (one_le_aleph0.trans h)).trans_eq (Cardinal.add_eq_self h)

private theorem tail_card (X : Type) (h : ℵ₀ ≤ #X) : #(DispersionTail X) = #X := by
  obtain ⟨_, hf⟩ := tail_surj X
  exact le_antisymm ((mk_le_of_surjective hf).trans
    (opt_le h (mul_le h le_rfl (mk_le_aleph0.trans h)))) (tail_lower _)

private theorem solomon_middle_le : #Solomon.Middle ≤ 𝔠 := by
  have he (m : Solomon.Middle) : ∃ u : ℕ → ℝ, range u = m.2.val := by
    obtain ⟨u, _, _, _, hu⟩ := Solomon.family_leftSequence m.2.property
    exact ⟨u, hu⟩
  choose u hu using he
  let f : Solomon.Middle → SolomonInterval × (ℕ → ℝ) := fun m ↦ (m.1, u m)
  have hf : Function.Injective f := by
    rintro ⟨r, s⟩ ⟨r', t⟩ h
    obtain ⟨hr, hu'⟩ := Prod.mk.inj h
    change r = r' at hr
    subst r'
    have hst : s = t := Subtype.ext ((hu ⟨r, s⟩).symm.trans
      ((congrArg Set.range hu').trans (hu ⟨r, t⟩)))
    rw [hst]
  refine (mk_le_of_injective hf).trans (mul_le aleph0_le_continuum ?_ ?_)
  · exact (mk_Ioo_real (show (0 : ℝ) < 1 by norm_num)).le
  · rw [← power_def, mk_real, mk_nat, continuum_power_aleph0]

theorem solomon_card : #DispersionTailSolomonScattered = 𝔠 := by
  have h : #SolomonInterval = 𝔠 := mk_Ioo_real (by norm_num)
  have hi : 𝔠 ≤ #SolomonScattered := h.ge.trans (mk_le_of_injective
    (f := SolomonSystem.Space.isolated) fun _ _ he ↦ SolomonSystem.Space.isolated.inj he)
  let f : Option (SolomonInterval ⊕ Solomon.Middle) → SolomonScattered
    | none => .apex
    | some (.inl x) => .isolated x
    | some (.inr m) => .middle m
  have hf : Function.Surjective f := by
    rintro (x | m | _)
    · exact ⟨some (.inl x), rfl⟩
    · exact ⟨some (.inr m), rfl⟩
    · exact ⟨none, rfl⟩
  exact (tail_card _ (aleph0_le_continuum.trans hi)).trans (le_antisymm
    ((mk_le_of_surjective hf).trans (opt_le aleph0_le_continuum
      (add_le aleph0_le_continuum h.le solomon_middle_le))) hi)

theorem rudin_card : #DispersionTailRudinDowker = #RudinDowker.Space :=
  tail_card _ (aleph0_le_continuum.trans RudinDowker.continuum_le_cardinal)

open Ordinal in
theorem rudin_continuum (h : aleph.{0} ω ≤ 𝔠) : #DispersionTailRudinDowker = 𝔠 :=
  rudin_card.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

open Ordinal in
theorem rudin_not_continuum (h : ¬ aleph.{0} ω ≤ 𝔠) : ¬ #DispersionTailRudinDowker = 𝔠 :=
  fun he ↦ RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h (rudin_card.symm.trans he)

open Ordinal in
theorem rudin_power (h : aleph.{0} ω ≤ 2 ^ 𝔠) : #DispersionTailRudinDowker ≤ 2 ^ 𝔠 :=
  rudin_card.le.trans (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

open Ordinal in
theorem rudin_not_power (h : ¬ aleph.{0} ω ≤ 2 ^ 𝔠) : ¬ #DispersionTailRudinDowker ≤ 2 ^ 𝔠 :=
  fun he ↦ RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h
    (rudin_card.ge.trans he)


private theorem tree_lower {X : Type} (h : ¬ Countable X) : aleph 1 ≤ #X :=
  aleph_one_le_iff.mpr (lt_of_not_ge (fun he ↦ h (mk_le_aleph0_iff.mp he)))

private theorem list_le {X : Type} (h : #X ≤ aleph 1) : #(List X) ≤ aleph 1 :=
  (mk_list_le_max _).trans (max_le (aleph0_le_aleph _) h)

open CorkscrewDispersionTree in
theorem dispersionTree_card : #S1ClusterCT2NonUrysohnCM = aleph 1 := by
  let f : NonUrysohn × List (ℤ × DeletedTychonoffPlank) → Node NonUrysohn :=
    fun ⟨b, l⟩ ↦ l.foldr (fun ⟨k, y⟩ w ↦ .child w k y) (.base b)
  have hf : Function.Surjective f := by
    intro w
    induction w with
    | base b => exact ⟨(b, []), rfl⟩
    | child w k y ih =>
      obtain ⟨⟨b, l⟩, rfl⟩ := ih
      exact ⟨(b, (k, y) :: l), rfl⟩
  have hn : #(Node NonUrysohn) ≤ aleph 1 :=
    (mk_le_of_surjective hf).trans (mul_le (aleph0_le_aleph _)
      (mk_le_aleph0.trans (aleph0_le_aleph _)) (list_le (mul_le (aleph0_le_aleph _)
        (mk_le_aleph0.trans (aleph0_le_aleph _)) OrdinalCardinalities.deletedTychonoff.le)))
  let g : Option (Node NonUrysohn) → S1ClusterCT2NonUrysohnCM
    | none => .apex
    | some w => .node w
  have hg : Function.Surjective g := by
    rintro (_ | w)
    · exact ⟨none, rfl⟩
    · exact ⟨some w, rfl⟩
  exact le_antisymm ((mk_le_of_surjective hg).trans (opt_le (aleph0_le_aleph _) hn))
    (tree_lower dispersionTree_not_countable)

private theorem ord_le : #HalfCorkscrew.Ord ≤ aleph 1 := by
  have hc : Countable UltrafilterNat := by
    let u : Option ℕ → UltrafilterNat
      | none => .infty
      | some n => .ofNat n
    have hu : Function.Surjective u := by
      rintro (_ | n)
      · exact ⟨none, rfl⟩
      · exact ⟨some n, rfl⟩
    exact hu.countable
  have h := aleph0_le_aleph.{0} 1
  have hω : #(OnePoint OmegaOne) ≤ aleph 1 := opt_le h OrdinalCardinalities.omegaOne.le
  have hp : #UltrafilterPlank ≤ aleph 1 :=
    (mk_set_le _).trans (mul_le h hω (mk_le_aleph0.trans h))
  let f : Option (ℕ × UltrafilterPlank) → HalfCorkscrew
    | none => .neg
    | some (k, p) => .point k p
  have hf : Function.Surjective f := by
    rintro (_ | ⟨k, p⟩)
    · exact ⟨none, rfl⟩
    · exact ⟨some (k, p), rfl⟩
  exact (mk_subtype_le _).trans ((mk_le_of_surjective hf).trans
    (opt_le h (mul_le h (mk_le_aleph0.trans h) hp)))

private theorem tree_card (B : Type) [Countable B] : #(UltrafilterCorkscrewTree B) = aleph 1 := by
  let f : (ℕ ⊕ B) × List HalfCorkscrew.Ord → UltrafilterCorkscrewTree B :=
    fun ⟨b, l⟩ ↦ l.foldr (fun p w ↦ .child w p) (b.elim .apex .base)
  have hf : Function.Surjective f := by
    intro w
    induction w with
    | apex n => exact ⟨(.inl n, []), rfl⟩
    | base b => exact ⟨(.inr b, []), rfl⟩
    | child w p ih =>
      obtain ⟨⟨b, l⟩, rfl⟩ := ih
      exact ⟨(b, p :: l), rfl⟩
  have h := aleph0_le_aleph.{0} 1
  exact le_antisymm ((mk_le_of_surjective hf).trans
    (mul_le h (mk_le_aleph0.trans h) (list_le ord_le))) (tree_lower (tree_not_countable B))

theorem irregularTree_card : #UltrafilterCorkscrewTreeIrregularLattice = aleph 1 :=
  tree_card _

theorem nonUrysohnTree_card : #UltrafilterCorkscrewTreeNonUrysohn = aleph 1 :=
  tree_card _

end TopologyByExample.DispersionCardinality

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.DoubledBridgePoint
section _Consolidated_007

/-!
# The ultrafilter bridge tree with its base point doubled

Two copies of the bridge tree over a point are identified everywhere except at their base
points. The resulting space is paracompact, biconnected, and has no dispersion point.
Its two base points are closed and cannot be separated by disjoint open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample

/-- The bridge tree over a point, with a second copy of the base point. -/
inductive DoubledBridgePoint where
  /-- A point in the original tree. -/
  | original (x : BridgeProfiles.Point)
  /-- The extra base point. -/
  | extra

namespace DoubledBridgePoint

private abbrev B := BridgeProfiles.Point

private abbrev root : B := .base ()

/-- The embedding of the second copy, using the extra point above the root. -/
def other (x : BridgeProfiles.Point) : DoubledBridgePoint := by
  classical
  exact if x = .base () then extra else original x

/-- The projection identifying the two base points. -/
def fold : DoubledBridgePoint → BridgeProfiles.Point
  | original x => x
  | extra => .base ()

private theorem fold_other (x : B) : fold (other x) = x := by
  by_cases hx : x = .base () <;> simp [other, fold, hx]

private theorem injective_other : Function.Injective other :=
  (show Function.LeftInverse fold other from fold_other).injective

private theorem fold_surjective : Function.Surjective fold := fun x ↦ ⟨original x, rfl⟩

/-- A set is open when its traces on the two copies of the bridge tree are open. -/
instance : TopologicalSpace DoubledBridgePoint where
  IsOpen U := IsOpen (original ⁻¹' U) ∧ IsOpen (other ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ⟩
  isOpen_inter _ _ hs ht := ⟨hs.1.inter ht.1, hs.2.inter ht.2⟩
  isOpen_sUnion S hS := by
    constructor <;> rw [preimage_sUnion]
    · exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · exact isOpen_biUnion fun U hU ↦ (hS U hU).2

private theorem continuous_original : Continuous original := ⟨fun _ h ↦ h.1⟩

private theorem continuous_other : Continuous other := ⟨fun _ h ↦ h.2⟩

/-- Folding the two copies onto the original tree is continuous. -/
theorem continuous_fold : Continuous fold := by
  refine ⟨fun U hU ↦ ⟨hU, ?_⟩⟩
  simpa only [← preimage_comp, Function.comp_def, fold_other, preimage_id'] using hU

instance : Nonempty DoubledBridgePoint := ⟨extra⟩

instance : Nontrivial DoubledBridgePoint := ⟨⟨extra, original root, nofun⟩⟩

attribute [local instance] BridgeProfiles.Point.t2Space BridgeProfiles.Point.biconnectedSpace
  BridgeProfiles.Point.paracompactSpace

/-- Each singleton has a closed trace of at most one point on each sheet. -/
instance t1Space : T1Space DoubledBridgePoint where
  t1 x := by
    rw [← isOpen_compl_iff]
    have ho : Function.Injective original := fun _ _ h ↦ original.inj h
    exact ⟨((subsingleton_singleton.preimage ho).finite.isClosed).isOpen_compl,
      ((subsingleton_singleton.preimage injective_other).finite.isClosed).isOpen_compl⟩

/-- The two lifts of the base point cannot be separated by disjoint neighbourhoods. -/
theorem not_t2Space : ¬T2Space DoubledBridgePoint := by
  intro ht
  have he : {x : B | original x = other x} = ({root} : Set B)ᶜ := by
    ext x
    by_cases h : x = root <;> simp [other, h]
  have hclosed := isClosed_eq continuous_original continuous_other
  rw [he, isClosed_compl_iff] at hclosed
  have hall := (show IsClopen ({root} : Set B) from ⟨isClosed_singleton, hclosed⟩).eq_univ
    (singleton_nonempty _)
  exact (show (BiconnectedBridgeTree.apex 0 : B) ≠ root from nofun)
    (show (.apex 0 : B) ∈ ({root} : Set B) by rw [hall]; trivial)

private theorem range_union : range original ∪ range other = univ := by
  apply eq_univ_of_forall
  rintro (x | _)
  · exact Or.inl (mem_range_self x)
  · exact Or.inr ⟨root, by simp [other]⟩

private instance : PreconnectedSpace DoubledBridgePoint where
  isPreconnected_univ := by
    rw [← range_union]
    exact IsPreconnected.union (original (.apex 0)) (mem_range_self _)
      ⟨.apex 0, by simp [other]⟩
      (isPreconnected_range continuous_original) (isPreconnected_range continuous_other)

/-- Any nondegenerate connected subset meets an ultrafilter-large set of the common apexes. -/
private theorem trace_mem {S : Set DoubledBridgePoint} (hS : IsPreconnected S)
    (hn : ¬S.Subsingleton) : {n : ℕ | original (.apex n) ∈ S} ∈ freeU := by
  have himg := hS.image fold continuous_fold.continuousOn
  have hns : ¬(fold '' S).Subsingleton := by
    intro h
    have hnt := Set.not_subsingleton_iff.mp hn
    obtain ⟨x, hx⟩ := hnt.nonempty
    have hsub : S ⊆ {extra, original (fold x)} := by
      rintro (y | _) hy
      · exact Or.inr (congrArg original (h (mem_image_of_mem fold hy) (mem_image_of_mem fold hx)))
      · exact Or.inl rfl
    exact hS.infinite_of_nontrivial hnt (((finite_singleton _).insert _).subset hsub)
  apply (freeU.mem_or_compl_mem _).resolve_right
  intro hc
  apply hns
  apply BiconnectedBridgeTree.isTotallyDisconnected_compl_apex hc _ _ himg
  rintro _ ⟨x, hx, rfl⟩ ⟨n, hn', he⟩
  cases x with
  | original y =>
    change (.apex n : B) = y at he
    subst y
    exact hn' hx
  | extra => cases he

/-- Two nondegenerate connected sets share an apex. -/
instance biconnectedSpace : BiconnectedSpace DoubledBridgePoint where
  partition_subsingleton s t hs ht hd _ := by
    by_contra! hn
    obtain ⟨n, hns, hnt⟩ := freeU.nonempty_of_mem <|
      freeU.inter_mem (trace_mem hs hn.1.not_subsingleton) (trace_mem ht hn.2.not_subsingleton)
    exact disjoint_left.mp hd hns hnt

/-- A dispersion point upstairs would give a dispersion point downstairs. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledBridgePoint := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  apply BridgeProfiles.Point.not_hasDispersionPoint
  refine ⟨⟨fold p, fun s hs hc ↦ ?_⟩⟩
  have havoid : original '' s ⊆ {p}ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ he
    exact hs hx (congrArg fold (show original x = p from he))
  exact fun x hx y hy ↦ original.inj <|
    hp _ havoid (hc.image _ continuous_original.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- A nonconstant continuous real function on the original tree lifts along the projection. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace DoubledBridgePoint := fun _ ↦
  BridgeProfiles.Point.not_stronglyConnectedSpace
    (stronglyConnectedSpace_of_surjective fold_surjective continuous_fold)

/-- The projection maps onto a nontrivial Hausdorff biconnected space, which cannot be compact. -/
theorem not_compactSpace : ¬CompactSpace DoubledBridgePoint := by
  intro _
  have : CompactSpace B := fold_surjective.compactSpace continuous_fold
  exact BiconnectedBridgeTree.not_subsingleton (B := Unit)
    subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace

/-- Refine simultaneously on both sheets, then split each lifted refinement member in two. -/
instance paracompactSpace : ParacompactSpace DoubledBridgePoint where
  locallyFinite_refinement α U hU hcov := by
    classical
    choose i hi using iUnion_eq_univ_iff.mp hcov
    let V (x : B) := (original ⁻¹' U (i (original x))) ∩ (other ⁻¹' U (i (other x)))
    have hV x : IsOpen (V x) :=
      ((hU _).preimage continuous_original).inter ((hU _).preimage continuous_other)
    have hcovV : ⋃ x, V x = univ :=
      iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hi (original x), hi (other x)⟩
    obtain ⟨W, hWo, hWcov, hWlf, hWV⟩ := precise_refinement V hV hcovV
    let A (x : B) := (fold ⁻¹' W x) ∩ U (i (original x))
    let D (x : B) := (fold ⁻¹' W x) ∩ U (i (other x))
    have hlf := hWlf.preimage_continuous continuous_fold
    refine ⟨B ⊕ B, Sum.elim A D, ?_, ?_, ?_, ?_⟩
    · rintro (x | x) <;> exact ((hWo x).preimage continuous_fold).inter (hU _)
    · apply iUnion_eq_univ_iff.mpr
      intro z
      obtain ⟨x, hx⟩ := iUnion_eq_univ_iff.mp hWcov (fold z)
      have hv := hWV x hx
      cases z with
      | original y => exact ⟨.inl x, hx, hv.1⟩
      | extra =>
        refine ⟨.inr x, hx, ?_⟩
        simpa [other, fold] using hv.2
    · exact (hlf.subset (fun _ ↦ inter_subset_left (t := U _))).sumElim
        (hlf.subset (fun _ ↦ inter_subset_left (t := U _)))
    · rintro (x | x) <;> exact ⟨_, inter_subset_right⟩

end DoubledBridgePoint

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.DuplicateBranchSpace
section _Consolidated_008

/-!
# The Alexandroff duplicate of the countable branch space

The duplicate gives a countable T₁ Baire space that is core-compact but fails
even weak local compactness. It is neither coherent nor first countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CountableCoreExample

open AlexandroffDuplicate

/-- A countable T₁ Baire witness to the failure of core compactness to imply
local compactness, even in its weak form. -/
theorem exists_baire_counterexample : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ BaireSpace X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ WeaklyLocallyCompactSpace X ∧ ¬ CoherentSpace X ∧
    ¬ FirstCountableTopology X :=
  ⟨AlexandroffDuplicate Point, inferInstance, AlexandroffDuplicate.countable_iff.mpr inferInstance,
    AlexandroffDuplicate.t1Space_iff.mpr inferInstance, AlexandroffDuplicate.baireSpace,
    AlexandroffDuplicate.coreCompactSpace_iff.mpr inferInstance,
    fun h ↦ not_locallyCompactSpace (AlexandroffDuplicate.locallyCompactSpace_iff.mp h),
    fun h ↦ not_weaklyLocallyCompactSpace (AlexandroffDuplicate.weaklyLocallyCompactSpace_iff.mp h),
    fun h ↦ not_coherentSpace (reflectCoherentSpace h),
    fun h ↦ not_firstCountableTopology (reflectFirstCountableTopology h)⟩

end TopologyByExample.CountableCoreExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.ForkTips
section _Consolidated_009

/-!
# A contractible space with a nondiscrete open subspace of tips

For each point of a Fortissimo space, adjoin a point to which both the corresponding
tip and a single common centre specialise. The two copies carry the Fortissimo
topology, allowing the contraction to move all tips to their corresponding edges
continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A star with a Fortissimo space of tips and one edge for each tip. -/
inductive ForkTips
  /-- The centre of the star. -/
  | centre
  /-- A tip of the star. -/
  | tip (t : Fortissimo ℝ)
  /-- An edge from the centre to a tip. -/
  | edge (t : Fortissimo ℝ)

namespace ForkTips

instance : TopologicalSpace ForkTips where
  IsOpen U := IsOpen (tip ⁻¹' U) ∧ IsOpen (edge ⁻¹' U) ∧
    ∀ t, edge t ∈ U → centre ∈ U ∧ tip t ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ ⟨trivial, trivial⟩⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, h.2.1.inter k.2.1, fun t ht ↦
    ⟨⟨(h.2.2 t ht.1).1, (k.2.2 t ht.2).1⟩, ⟨(h.2.2 t ht.1).2, (k.2.2 t ht.2).2⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1
    rintro t ⟨U, hU, ht⟩
    obtain ⟨hc, hv⟩ := (hS U hU).2.2 t ht
    exact ⟨⟨U, hU, hc⟩, ⟨U, hU, hv⟩⟩

/-- An open set has open traces and must contain both endpoints of each edge it meets. -/
theorem isOpen_iff {U : Set ForkTips} :
    IsOpen U ↔ IsOpen (tip ⁻¹' U) ∧ IsOpen (edge ⁻¹' U) ∧
      ∀ t, edge t ∈ U → centre ∈ U ∧ tip t ∈ U := Iff.rfl

instance : PSpace ForkTips where
  isOpen_of_isGδ U hU := by
    have : PSpace (Fortissimo ℝ) := Fortissimo.p_space
    obtain ⟨V, hV, rfl⟩ := hU.eq_iInter_nat
    refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
    · rw [preimage_iInter]
      exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_iff.mp (hV n)).1
    · rw [preimage_iInter]
      exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_iff.mp (hV n)).2.1
    intro t ht
    have hn (n : ℕ) := (isOpen_iff.mp (hV n)).2.2 t (mem_iInter.mp ht n)
    exact ⟨mem_iInter.mpr fun n ↦ (hn n).1, mem_iInter.mpr fun n ↦ (hn n).2⟩

/-- The original Fortissimo space embeds openly as the tips of the star. -/
theorem isOpenEmbedding_tip : IsOpenEmbedding tip := by
  have hi : Function.Injective tip := fun _ _ ↦ tip.inj
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1, hi, fun U hU ↦
      isOpen_iff.mpr ⟨?_, ?_, ?_⟩⟩
  · rwa [preimage_image_eq _ hi]
  · simp [preimage]
  rintro _ ⟨_, _, h⟩
  cases h

/-- An uncountable family of isolated tips violates the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set ForkTips), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  apply not_countableChainCondition_of_isOpenEmbedding isOpenEmbedding_tip
  exact not_ccc_of_disjoint_opens (fun t : ℝ ↦ {(t : Fortissimo ℝ)})
    Fortissimo.isOpen_singleton_some (fun _ ↦ singleton_nonempty _)
    (fun _ _ h ↦ disjoint_singleton.mpr fun e ↦ h (Fortissimo.some_injective e))

/-- Local connectedness would make the tips discrete. -/
theorem not_locallyConnected : ¬ LocallyConnectedSpace ForkTips := by
  intro h
  have := isOpenEmbedding_tip.locallyConnectedSpace
  have : AlmostDiscreteSpace (Fortissimo ℝ) := Fortissimo.almostDiscreteSpace
  have := discreteTopology_of_locallyConnectedSpace (X := Fortissimo ℝ)
  exact Fortissimo.not_isOpen_singleton_point (X := ℝ) (isOpen_discrete _)

/-- The space is not locally path connected. -/
theorem not_locallyPathConnected : ¬ LocallyPathConnectedSpace ForkTips :=
  fun _ ↦ not_locallyConnected inferInstance

private theorem centre_edge (t : Fortissimo ℝ) : centre ⤳ edge t :=
  specializes_iff_forall_open.mpr fun _ h ht ↦ ((isOpen_iff.mp h).2.2 t ht).1

private theorem tip_edge (t : Fortissimo ℝ) : tip t ⤳ edge t :=
  specializes_iff_forall_open.mpr fun _ h ht ↦ ((isOpen_iff.mp h).2.2 t ht).2

private theorem from_edge {t : Fortissimo ℝ} {y : ForkTips} (h : edge t ⤳ y) : y = edge t := by
  have hc : IsClosed ({edge t} : Set ForkTips) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    suffices IsOpen {x | x ≠ t} by simpa [preimage] using this
    exact isClosed_singleton.isOpen_compl
  exact h.mem_closed hc rfl

private theorem from_tip {t : Fortissimo ℝ} {y : ForkTips} (h : tip t ⤳ y) :
    y = tip t ∨ y = edge t := by
  have hc : IsClosed ({tip t, edge t} : Set ForkTips) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    suffices IsOpen {x | x ≠ t} by simpa [preimage] using this
    exact isClosed_singleton.isOpen_compl
  exact h.mem_closed hc (mem_insert _ _)

private theorem to_tip {t : Fortissimo ℝ} {y : ForkTips} (h : y ⤳ tip t) : y = tip t := by
  obtain ⟨s, rfl⟩ := h.mem_open isOpenEmbedding_tip.isOpen_range (mem_range_self t)
  rcases from_tip h with he | he
  · exact he.symm
  · cases he

instance : AnticompactSpace ForkTips := by
  apply anticompactSpace_of_finite_specializations
  rintro (_ | t | t)
  · refine (finite_singleton centre).subset fun y (h : y ⤳ centre) ↦ ?_
    cases y with
    | centre => rfl
    | tip s => simpa using from_tip h
    | edge s => simpa using from_edge h
  · exact (finite_singleton (tip t)).subset fun _ h ↦ to_tip h
  · refine (((finite_singleton (edge t)).insert (tip t)).insert centre).subset ?_
    rintro (_ | s | s) h
    · exact mem_insert _ _
    · rcases from_tip h with he | he
      · cases he
      · cases he
        simp
    · cases from_edge h
      simp

instance : FixedPointProperty ForkTips where
  out f hf := by
    cases hc : f centre with
    | centre => exact ⟨centre, hc⟩
    | tip t =>
      have he := (centre_edge t).map hf
      rw [hc] at he
      rcases from_tip he with he | he
      · have ht := (tip_edge t).map hf
        rw [he] at ht
        exact ⟨tip t, to_tip ht⟩
      · exact ⟨edge t, he⟩
    | edge t =>
      have he := (centre_edge t).map hf
      rw [hc] at he
      exact ⟨edge t, from_edge he⟩

private def retract : ForkTips → ForkTips
  | centre => centre
  | tip t | edge t => edge t

instance : ContractibleSpace ForkTips := by
  refine contractibleSpace_of_common_specialization centre retract ?_ ?_ ?_
  · refine continuous_def.mpr fun U hU ↦ ?_
    obtain ⟨_, he, hc⟩ := isOpen_iff.mp hU
    exact isOpen_iff.mpr ⟨he, he, fun t ht ↦ ⟨(hc t ht).1, ht⟩⟩
  · rintro (_ | t | t)
    · exact specializes_rfl
    · exact tip_edge t
    · exact specializes_rfl
  · rintro (_ | t | t)
    · exact specializes_rfl
    · exact centre_edge t
    · exact centre_edge t

end ForkTips

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.ForwardGrid
section _Consolidated_010

/-!
# A grid with countably many self-maps and discontinuous compact-open inversion

Use the open sets of the Kannan grid stable under all sufficiently late horizontal
translations by factorials as a basis for a coarser topology. Residue classes of
the horizontal coordinate remain visible, so rigidity of the copies persists.
The translations converge to the identity in the compact-open topology, while
their inverses move a fixed point outside a given neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ForwardGrid

open KannanGrid Kannan.Space

/-- Horizontal translation on the original grid. -/
def move (d : ℤ) := act 1 (d, 0)

private theorem motion (d : ℤ) (a : Index) (x : Base) :
    move d (chart a x) = chart (a.1 + d, a.2) x := by
  simp [move, act_chart, affine]

private theorem commute (d e : ℤ) (z : Space) : move d (move e z) = move e (move d z) := by
  rw [← chart_self z, motion, motion, motion, motion, add_right_comm]

/-- Distances used to impose forward stability. -/
def step (n : ℕ) : ℤ := n.factorial

/-- A basic set is originally open and eventually stable under the forward shifts. -/
def Basic (V : Set Space) : Prop :=
  IsOpen V ∧ ∀ᶠ n in atTop, MapsTo (move (step n)) V V

/-- The grid with its forward topology. -/
def Forward := Space

/-- Identify the two underlying sets. -/
def point : Space ≃ Forward := Equiv.refl _

instance : Countable Forward := point.symm.injective.countable

instance : Nontrivial Forward := point.injective.nontrivial

instance : TopologicalSpace Forward where
  IsOpen U := ∀ z, point z ∈ U → ∃ V, Basic V ∧ z ∈ V ∧ ∀ w ∈ V, point w ∈ U
  isOpen_univ := fun _ _ ↦
    ⟨univ, ⟨isOpen_univ, Eventually.of_forall fun _ _ _ ↦ trivial⟩, trivial, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv z hz := by
    obtain ⟨A, ⟨ha, ha'⟩, hza, hA⟩ := hu z hz.1
    obtain ⟨B, ⟨hb, hb'⟩, hzb, hB⟩ := hv z hz.2
    refine ⟨A ∩ B, ⟨ha.inter hb, ?_⟩, ⟨hza, hzb⟩, fun w hw ↦ ⟨hA w hw.1, hB w hw.2⟩⟩
    filter_upwards [ha', hb'] with n hna hnb
    exact fun w hw ↦ ⟨hna hw.1, hnb hw.2⟩
  isOpen_sUnion S hs z hz := by
    obtain ⟨U, hu, hz⟩ := hz
    obtain ⟨V, hv, hzv, hV⟩ := hs U hu z hz
    exact ⟨V, hv, hzv, fun w hw ↦ mem_sUnion_of_mem (hV w hw) hu⟩

private theorem basis {U : Set Forward} :
    IsOpen U ↔ ∀ z, point z ∈ U → ∃ V, Basic V ∧ z ∈ V ∧ ∀ w ∈ V, point w ∈ U := Iff.rfl

private theorem basic_open {V : Set Space} (h : Basic V) : IsOpen (point.symm ⁻¹' V) :=
  basis.mpr fun _ hz ↦ ⟨V, h, hz, fun _ h ↦ h⟩

private theorem point_cont : Continuous point := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
  obtain ⟨V, hv, hzv, hV⟩ := basis.mp hu z hz
  exact ⟨V, fun w hw ↦ hV w hw, hv.1, hzv⟩

private theorem project : Continuous (Space.base ∘ point.symm) :=
  continuous_def.mpr fun _ hu ↦
    basic_open ⟨hu.preimage proj, Eventually.of_forall fun _ _ h ↦ h⟩

private def res (k : ℕ) (a : Index) : Index := (a.1 % (↑(k + 1) : ℤ), a.2)

private theorem distinguish {a b : Index} (h : ∀ k, res k a = res k b) : a = b := by
  have hs := congrArg Prod.snd (h 0)
  refine Prod.ext ?_ hs
  let k := (b.1 - a.1).natAbs
  have e : a.1 ≡ b.1 [ZMOD ↑(k + 1)] := congrArg Prod.fst (h k)
  exact (sub_eq_zero.mp (Int.eq_zero_of_dvd_of_natAbs_lt_natAbs e.dvd (by omega))).symm

private theorem stable (k n : ℕ) (h : k + 1 ≤ n) (t : Base) (a : Index) :
    res k (canon t (a.1 + step n, a.2)) = res k (canon t a) := by
  have hd : (↑(k + 1) : ℤ) ∣ step n := by
    unfold step
    exact_mod_cast Nat.dvd_factorial (by omega) h
  have e (i : ℤ) : (i + step n) % (↑(k + 1) : ℤ) = i % (↑(k + 1) : ℤ) := by
    rw [Int.add_emod, Int.emod_eq_zero_of_dvd hd, add_zero, Int.emod_emod]
  unfold canon
  split_ifs <;> simp only [res, e, add_right_comm a.1 (step n) a.2]

private def test (t : Base) (k : ℕ) (P : Index → Prop) : Set Space :=
  {z | z.base ∉ marks \ {t} ∧ P (res k (canon t z.label))}

private theorem test_open (t : Base) (k : ℕ) (P : Index → Prop) :
    IsOpen (point.symm ⁻¹' test t k P) := by
  apply basic_open
  constructor
  · refine isOpen_iff_forall_mem_open.mpr fun z hz ↦
      ⟨window t (canon t z.label), ?_, window_open _ _, hz.1, rfl⟩
    intro w hw
    exact ⟨hw.1, by rw [hw.2]; exact hz.2⟩
  filter_upwards [eventually_ge_atTop (k + 1)] with n hn
  intro z hz
  refine ⟨hz.1, ?_⟩
  change P (res k (canon t (canon z.base (affine 1 (step n, 0) z.label))))
  have he (a : Index) : canon t (canon z.base a) = canon t a := by
    by_cases h : z.base = t
    · rw [h, idem]
    rw [free (fun hm ↦ hz.1 ⟨hm, h⟩)]
  rw [he]
  simpa only [affine, mul_one, add_zero, stable k n hn] using hz.2

private theorem propagate (M : Set Base) (hM : M ⊆ marks) (c : Base → Index)
    (ho : ∀ P : Index → Prop, IsOpen {x | x ∉ M ∧ P (c x)})
    (x : Base) (hx : x ∉ M) : c x = c top := by
  let U : Set Base := {y | y ∉ M ∧ c y = c x}
  have hu : IsOpen U := ho (· = c x)
  have hcl {z : Base} (hz : z ∉ M) (hc : z ∈ closure U) : c z = c x := by
    by_contra hn
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (ho (· ≠ c x)) ⟨hz, hn⟩
    exact hw.2 hw'.2
  obtain ⟨i, _, hi⟩ := Kannan.odd_meets hu ⟨x, hx, rfl⟩
  have hr : ∀ j, ∃ y, pt j y ∈ U := by
    refine Kannan.all_layers hu hi ?_
    intro k hk hne l hl
    have ht : Kannan.TreeOpen k (pt k ⁻¹' U) :=
      fun _ hm ↦ (Kannan.open_iff.mp hu).tree _ _ hm
    obtain ⟨y, hy, hc⟩ := Kannan.hit_even hk hl ht hne (pt l [])
    have hy' : y ≠ [] := fun e ↦ hy (congrArg (pt l) e)
    have hn : pt l y ∉ M := fun hm ↦ (show pt l y ∉ marks by simp [marks, hy']) (hM hm)
    exact ⟨y, hn, hcl hn (closure_mono (image_preimage_subset _ _) hc)⟩
  exact (hcl (fun hm ↦ (show top ∉ marks by simp [marks]) (hM hm)) (Kannan.ends hr).1).symm

private theorem lift_continuous (f : Base → Forward) (hf : Continuous f) :
    Continuous (point.symm ∘ f) := by
  let g := point.symm ∘ f
  have ho (t : Base) (k : ℕ) (P : Index → Prop) :
      IsOpen {x | (g x).base ∉ marks \ {t} ∧ P (res k (canon t (g x).label))} :=
    (test_open t k P).preimage hf
  change Continuous g
  rcases Kannan.rigid _ (project.comp hf) with he | ⟨t, ht⟩
  · have h (x) : (g x).base = x := congrFun he x
    have eq : g = chart (g top).label := by
      funext t
      refine Space.ext (h t) (distinguish fun k ↦ ?_)
      have e := propagate (marks \ {t}) sdiff_subset (fun x ↦ res k (canon t (g x).label))
        (fun P ↦ by simpa only [h] using ho t k P) t (by simp)
      have ht := (g t).fixed
      rw [h] at ht
      rw [ht] at e
      exact e
    exact eq.symm ▸ cont _
  have h (x) : (g x).base = t := ht x
  have eq : g = fun _ ↦ g top := by
    funext x
    refine Space.ext ((h x).trans (h top).symm) (distinguish fun k ↦ ?_)
    have hh (y) : canon t (g y).label = (g y).label := by
      have hy := (g y).fixed
      rwa [h] at hy
    exact propagate ∅ (empty_subset _) (fun y ↦ res k (g y).label)
      (fun P ↦ by simpa [h, hh] using ho t k P) x (by simp)
  exact eq.symm ▸ continuous_const

/-- Passing to the coarser topology adds no continuous self-maps. -/
theorem original (f : C(Forward, Forward)) : Continuous (point.symm ∘ f ∘ point) :=
  along fun a ↦ lift_continuous _ (f.continuous.comp (point_cont.comp (cont a)))

/-- The old countable list of continuous self-maps still suffices. -/
theorem countableMaps : CountableEndomorphisms Forward := by
  have := KannanGrid.countableMaps.out
  let liftMap (f : C(Forward, Forward)) : C(Space, Space) := ⟨_, original f⟩
  refine ⟨Function.Injective.countable (f := liftMap) fun f g he ↦ ContinuousMap.ext fun x ↦ ?_⟩
  exact point.symm.injective (DFunLike.congr_fun he (point.symm x))

/-- Translation is continuous for the forward topology. -/
theorem move_cont (d : ℤ) : Continuous (point ∘ move d ∘ point.symm) := by
  refine continuous_def.mpr fun U hu ↦ basis.mpr fun z hz ↦ ?_
  obtain ⟨V, ⟨hv, hv'⟩, hzv, hV⟩ := basis.mp hu (move d z) hz
  refine ⟨move d ⁻¹' V, ⟨hv.preimage (act_continuous _ _), ?_⟩, hzv, fun w hw ↦ hV _ hw⟩
  filter_upwards [hv'] with n hn
  intro w hw
  exact mem_preimage.mpr (by rw [commute]; exact hn hw)

/-- Any horizontal translation is still a homeomorphism. -/
def translate (d : ℤ) : Forward ≃ₜ Forward where
  toFun := point ∘ move d ∘ point.symm
  invFun := point ∘ move (-d) ∘ point.symm
  left_inv := fun z ↦ congrArg point (shift_cancel d (point.symm z))
  right_inv := fun z ↦ by
    have h := shift_cancel (-d) (point.symm z)
    rw [neg_neg] at h
    exact congrArg point h
  continuous_toFun := move_cont _
  continuous_invFun := move_cont _

instance : T2Space Forward := by
  constructor
  intro z w h
  let x := point.symm z
  let y := point.symm w
  by_cases e : x.base = y.base
  · have hn : x.label ≠ y.label := fun he ↦ h (point.symm.injective (Space.ext e he))
    obtain ⟨k, hk⟩ := not_forall.mp (mt distinguish hn)
    let a := res k x.label
    refine ⟨_, _, test_open x.base k (· = a), test_open x.base k (· ≠ a), ?_, ?_,
      disjoint_left.mpr fun _ h1 h2 ↦ h2.2 h1.2⟩
    · change x ∈ test x.base k (· = a)
      simp [test, x.fixed, a]
    change y ∈ test x.base k (· ≠ a)
    rw [e]
    exact ⟨by simp, by rw [y.fixed]; exact Ne.symm hk⟩
  obtain ⟨U, V, hu, hv, hz, hw, hd⟩ := t2_separation e
  exact ⟨_, _, hu.preimage project, hv.preimage project, hz, hw, hd.preimage _⟩

/-- The factorial translations converge to the identity, uniformly in the sense
of compact-open tests. -/
theorem forward_limit :
    let : TopologicalSpace (Forward ≃ₜ Forward) := compactOpenHomeoTopology Forward
    Tendsto (fun n ↦ translate (step n)) atTop (𝓝 (_root_.Homeomorph.refl Forward)) := by
  rw [nhds_induced, tendsto_comap_iff]
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hmap
  choose V hv hz hvu using fun z : K ↦ basis.mp hu (point.symm z.val) (hmap z.property)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun z ↦ point.symm ⁻¹' V z)
    (fun z ↦ basic_open (hv z)) (fun z h ↦ mem_iUnion.mpr ⟨⟨z, h⟩, hz _⟩)
  have he : ∀ᶠ n in atTop, ∀ z ∈ s, MapsTo (move (step n)) (V z) (V z) :=
    (eventually_all_finite s.finite_toSet).mpr fun z _ ↦ (hv z).2
  filter_upwards [he] with n hn
  intro w hw
  obtain ⟨z, hzs, hwz⟩ := mem_iUnion₂.mp (hs hw)
  exact hvu z _ (hn z hzs hwz)

private def right : Set Space := {z | z.base ∉ marks ∧ 0 ≤ z.label.1}

private theorem right_open : IsOpen (point.symm ⁻¹' right) := by
  refine basic_open ⟨free_open fun a ↦ 0 ≤ a.1, Eventually.of_forall fun n z hz ↦ ?_⟩
  refine ⟨hz.1, ?_⟩
  change 0 ≤ (canon z.base (affine 1 (step n, 0) z.label)).1
  rw [free hz.1]
  simpa [affine] using add_nonneg hz.2 (show 0 ≤ step n by unfold step; positivity)

/-- The inverse translations do not converge even at one fixed point. -/
theorem not_compactOpen : ¬ CompactOpenHomeoGroup Forward := by
  intro h
  let : TopologicalSpace (Forward ≃ₜ Forward) := compactOpenHomeoTopology Forward
  have ht := (h.continuous_symm.tendsto _).comp forward_limit
  rw [nhds_induced, tendsto_comap_iff] at ht
  let z := point (chart 0 top)
  have hz : z ∈ point.symm ⁻¹' right := by
    change chart 0 top ∈ right
    simp [right, chart, marks, canon]
  have he := ContinuousMap.tendsto_nhds_compactOpen.mp ht {z} isCompact_singleton _
    right_open (by rintro _ rfl; exact hz)
  obtain ⟨n, hn⟩ := he.exists
  have hn' : move (-step n) (chart 0 top) ∈ right := hn (mem_singleton z)
  rw [motion] at hn'
  have hp : 0 < step n := by unfold step; exact_mod_cast n.factorial_pos
  simp [right, marks, chart, canon, not_le.mpr hp] at hn'

end TopologyByExample.ForwardGrid

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.GapGrid
section _Consolidated_011

/-!
# A grid with a gap in the vertical order

An order cover increases either the first coordinate by one or the second by two
or three. A coincidence of a two-edge path with a three-edge path identifies the
vertical edges. Every homeomorphism is therefore a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Spaces.GapGrid

/-- Points of the gap grid. -/
@[ext] structure X where
  /-- Horizontal coordinate. -/
  i : ℤ
  /-- Vertical coordinate. -/
  j : ℤ

instance : Countable X := Function.Injective.countable (f := fun x : X ↦ (x.i, x.j))
  (fun _ _ h ↦ X.ext_iff.mpr (Prod.mk.inj h))

instance : Infinite X := Infinite.of_injective (fun i : ℤ ↦ X.mk i 0)
  (fun _ _ h ↦ congrArg X.i h)

instance : PartialOrder X where
  le x y := x.i ≤ y.i ∧ (x.j = y.j ∨ x.j + 2 ≤ y.j)
  le_refl x := ⟨le_rfl, Or.inl rfl⟩
  le_trans x y z := by omega
  le_antisymm x y := by rw [X.ext_iff]; omega

instance : TopologicalSpace X := Topology.upperSet X
instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem le_def {x y : X} : x ≤ y ↔ x.i ≤ y.i ∧ (x.j = y.j ∨ x.j + 2 ≤ y.j) := Iff.rfl

private def E (x : X) : X := ⟨x.i + 1, x.j⟩
private def V (x : X) (k : ℤ) : X := ⟨x.i, x.j + k⟩

private def Edge (x y : X) : Prop := x ≤ y ∧ x ≠ y ∧
    ∀ z, x ≤ z → z ≤ y → z = x ∨ z = y

private theorem edge_iff {x y : X} : Edge x y ↔ y = E x ∨ y = V x 2 ∨ y = V x 3 := by
  constructor
  · rintro ⟨h, hn, hmin⟩
    have h₁ := hmin (E x)
    have h₂ := hmin (V x 2)
    simp [le_def, ne_eq, X.ext_iff, E, V] at h hn h₁ h₂ ⊢
    omega
  · intro h
    refine ⟨?_, ?_, fun z ↦ ?_⟩ <;> simp only [le_def, ne_eq, X.ext_iff, E, V] at h ⊢ <;> omega

private theorem mono (f : X ≃ₜ X) : Monotone f := fun _ _ h ↦
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private theorem map_edge (f : X ≃ₜ X) {x y : X} (h : Edge x y) : Edge (f x) (f y) := by
  refine ⟨mono f h.1, f.injective.ne h.2.1, ?_⟩
  intro z hz hz'
  obtain ⟨w, rfl⟩ := f.surjective z
  have h₁ : x ≤ w := by simpa using mono f.symm hz
  have h₂ : w ≤ y := by simpa using mono f.symm hz'
  exact (h.2.2 _ h₁ h₂).imp (congrArg f) (congrArg f)

private theorem weight {x y : X} (h : Edge x y) :
    2 ≤ 2 * (y.i - x.i) + y.j - x.j ∧ 2 * (y.i - x.i) + y.j - x.j ≤ 3 ∧ x.i ≤ y.i := by
  simp only [edge_iff, X.ext_iff, E, V] at h
  omega

private theorem paths {x y z t w : X} (a : Edge x y) (b : Edge y w)
    (c : Edge x z) (d : Edge z t) (e : Edge t w) : y = V x 3 ∧ z = V x 2 := by
  have ha := weight a
  have hb := weight b
  have hc := weight c
  have hd := weight d
  have he := weight e
  simp only [edge_iff, X.ext_iff, E, V] at a b c ⊢
  omega

private theorem vertical (f : X ≃ₜ X) (x : X) :
    f (V x 3) = V (f x) 3 ∧ f (V x 2) = V (f x) 2 := by
  apply paths (t := f (V x 4)) (w := f (V x 6)) <;> apply map_edge <;>
    simp [edge_iff, E, V, add_assoc]

private theorem horizontal (f : X ≃ₜ X) (x : X) : f (E x) = E (f x) := by
  rcases edge_iff.mp (map_edge f (edge_iff.mpr (Or.inl (rfl : E x = _)))) with h | h | h
  · exact h
  · have := f.injective (h.trans (vertical f x).2.symm)
    simp [E, V] at this
  · have := f.injective (h.trans (vertical f x).1.symm)
    simp [E, V] at this

private theorem const_of_step (g : ℤ → ℤ × ℤ) (step : ∀ n, g (n + 1) = g n) (n : ℤ) :
    g n = g 0 := by
  induction n using Int.induction_on with
  | zero => rfl
  | succ n ih => exact (step _).trans ih
  | pred n ih => exact (show g (-↑n - 1) = g (-↑n) by simpa using (step (-↑n - 1)).symm).trans ih

private theorem translation (f : X ≃ₜ X) (x y : X) :
    (f x).i - x.i = (f y).i - y.i ∧ (f x).j - x.j = (f y).j - y.j := by
  let g (i j : ℤ) := ((f ⟨i, j⟩).i - i, (f ⟨i, j⟩).j - j)
  have hc (i j : ℤ) : g i j = g 0 0 := by
    refine (const_of_step (fun k ↦ g k j) ?_ i).trans (const_of_step (g 0) ?_ j)
    · intro n
      have h := horizontal f ⟨n, j⟩
      simp only [g, E, X.ext_iff, Prod.mk.injEq] at h ⊢
      omega
    · intro n
      have h := (vertical f ⟨0, n + 1⟩).2
      have k := (vertical f ⟨0, n⟩).1
      simp only [V, add_assoc, show (1 : ℤ) + 2 = 3 by decide] at h k
      rw [k] at h
      simp only [g, X.ext_iff, Prod.mk.injEq] at h ⊢
      omega
  exact Prod.mk.inj ((hc x.i x.j).trans (hc y.i y.j).symm)

private theorem cont {a b : ℤ} : Continuous (fun x : X ↦ X.mk (x.i + a) (x.j + b)) := by
  refine continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage ?_)
  intro x y h
  simp only [le_def] at h ⊢
  omega

private def shift (a b : ℤ) : X ≃ₜ X where
  toFun x := ⟨x.i + a, x.j + b⟩
  invFun x := ⟨x.i + -a, x.j + -b⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := cont
  continuous_invFun := cont

/-- Each ordered pair of points specifies exactly one translation. -/
theorem unique : UniquelyHomogeneousSpace X where
  out x y := by
    refine ⟨shift (y.i - x.i) (y.j - x.j), ?_, fun f hf ↦ Homeomorph.ext fun z ↦ ?_⟩
    · change X.mk _ _ = y
      rw [X.ext_iff]
      dsimp
      omega
    · have h := translation f z x
      rw [hf] at h
      change f z = X.mk _ _
      rw [X.ext_iff]
      dsimp
      omega

/-- Coordinate translations commute. -/
theorem abelian : AbelianHomeomorphismGroup X where
  out f g := by
    apply Homeomorph.ext
    intro x
    have := translation f (g x) x
    have := translation g (f x) x
    change g (f x) = f (g x)
    rw [X.ext_iff]
    omega

/-- The specialization order is antisymmetric. -/
theorem t0Space : T0Space X :=
  (t0Space_iff_inseparable _).2 fun _ _ h ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

/-- Strictly comparable points witness the failure of T₁. -/
theorem not_t1 : ¬ T1Space X := by
  intro h
  have hs : (X.mk 1 0) ⤳ (X.mk 0 0) :=
    Topology.IsUpperSet.specializes_iff_le.mpr (by simp [le_def])
  exact (by simp : X.mk 1 0 ≠ X.mk 0 0) (specializes_iff_eq.mp hs)

open CofiniteRefinement

private theorem separates : SeparatesInfinitely X := by
  intro x y h
  by_cases hi : x.i ≤ y.i
  · let f := fun n : ℕ ↦ X.mk (y.i + n) y.j
    have hinj : Function.Injective f := by
      intro n m he
      simpa [f] using congrArg X.i he
    refine (infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨n, rfl⟩
    simp only [Set.mem_sdiff, mem_Ici, le_def, f, true_or, and_true] at *
    omega
  · let f := fun n : ℕ ↦ X.mk y.i (y.j + 2 + n)
    have hinj : Function.Injective f := by
      intro n m he
      simpa [f] using congrArg X.j he
    refine (infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨n, rfl⟩
    simp only [Set.mem_sdiff, mem_Ici, le_def, f]
    omega

/-- The refined grid has the same commuting translations. -/
theorem refined_abelian : AbelianHomeomorphismGroup (CofiniteRefinement X) := by
  have := abelian
  exact CofiniteRefinement.abelian separates

/-- Horizontal translations by natural numbers witness discontinuity of inversion. -/
theorem refined_not_cog : ¬ CompactOpenHomeoGroup (CofiniteRefinement X) := by
  apply CofiniteRefinement.not_compactOpen (fun n ↦ shift n 0)
  · intro n x
    change x ≤ X.mk _ _
    simp [le_def]
  intro x z
  filter_upwards [eventually_ge_atTop (z.i - x.i + 1).toNat] with n hn
  change ¬ X.mk _ _ ≤ z
  simp only [le_def]
  omega

/-- Every nonempty open set in the refinement contains a final diagonal segment. -/
private theorem diagonal {U : Set (CofiniteRefinement X)} (hu : IsOpen U) (x) (hx : x ∈ U) :
    ∀ᶠ n : ℤ in atTop, mk (X.mk n n) ∈ U := by
  obtain ⟨V, F, hv, hf, h, hs⟩ := isOpen_iff.mp hu x hx
  obtain ⟨b, hb⟩ := (hf.image X.i).bddAbove
  filter_upwards [eventually_ge_atTop (b + 1), eventually_ge_atTop x.val.i,
    eventually_ge_atTop (x.val.j + 2)] with n hn hi hj
  refine hs ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv ?_ h.1, ?_⟩
  · exact ⟨hi, Or.inr hj⟩
  · intro he
    have hnb : n ≤ b := hb (mem_image_of_mem X.i he)
    omega

/-- Two nonempty opens meet along the diagonal after refinement. -/
theorem refined_hyperconnected : PreirreducibleSpace (CofiniteRefinement X) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := ((diagonal hu x hx).and (diagonal hv y hy)).exists
    exact ⟨_, trivial, hn, hn'⟩

/-- Two nonempty opens in the original grid meet along the same diagonal. -/
theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := ((diagonal (hu.preimage continuous_val) (mk x) hx).and
      (diagonal (hv.preimage continuous_val) (mk y) hy)).exists
    exact ⟨X.mk n n, trivial, hn, hn'⟩

end TopologyByExample.Spaces.GapGrid

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
section _Consolidated_012

/-!
# Remaining Hausdorff T₄/T₅ witness spaces for the 30-property study (Parcel 3D)

This file provides the Lean declarations for the four remaining spaces of Parcel 3D:

1. `TopologyByExample.LongLexicographicRayProfile`: top-level profile lemmas for the existing
   `LongLexicographicRay` (linearly orderable, connected, totally path disconnected, weakly locally
   compact, ω-bounded, not compact, not perfectly normal).
2. `TopologyByExample.KnasterOmegaOnePlusOneBouquet`: the Knaster–Kuratowski bouquet over `[0, ω₁]`,
   a ZFC paracompact, completely normal, non-perfectly-normal space with a dispersion point.
3. `TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals`: under `CH`, the Miller
   attachment of `βℕ`, a paracompact, normal, non-completely-normal, dispersion-free biconnected
   space.
4. `TopologyByExample.S2MillerRefinements.MillerDiamondSum`: under `◇`, the Miller attachment of
   `OnePoint (SpaceOf D) ⊕ SpaceOf D`, a non-paracompact, completely normal, non-perfectly-normal,
   countably metacompact, dispersion-free biconnected space.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-! ### 1. Top-level profile lemmas for `LongLexicographicRay` -/

namespace LongLexicographicRayProfile

private theorem perfectlyNormalSpace_of_isInducing {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [PerfectlyNormalSpace Y]
    {f : X → Y} (hf : IsInducing f) : PerfectlyNormalSpace X := by
  have _ : CompletelyNormalSpace X :=
    let _ : CompletelyNormalSpace Y := inferInstance
    ⟨fun s t hst hts ↦ by
      have h1 : Disjoint (closure (f '' s)) (f '' t) := by
        refine disjoint_left.mpr fun y hy1 hy2 ↦ ?_
        obtain ⟨x, hxt, rfl⟩ := hy2
        have hxs : x ∈ closure s := by
          rw [hf.closure_eq_preimage_closure_image]
          exact hy1
        exact disjoint_left.mp hst hxs hxt
      have h2 : Disjoint (f '' s) (closure (f '' t)) := by
        refine disjoint_left.mpr fun y hy1 hy2 ↦ ?_
        obtain ⟨x, hxs, rfl⟩ := hy1
        have hxt : x ∈ closure t := by
          rw [hf.closure_eq_preimage_closure_image]
          exact hy2
        exact disjoint_right.mp hts hxt hxs
      obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ :=
        separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h1 h2)
      exact separatedNhds_iff_disjoint.mp ⟨f ⁻¹' U, f ⁻¹' V,
        hUo.preimage hf.continuous, hVo.preimage hf.continuous,
        image_subset_iff.mp hsU, image_subset_iff.mp htV, hUV.preimage f⟩⟩
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨F, hFc, rfl⟩ := hf.isClosed_iff.mp hs
  exact hFc.isGδ.preimage hf.continuous

/-- `LongLexicographicRay` is nonempty. -/
theorem nonempty : Nonempty LongLexicographicRay := ⟨⊥⟩

/-- `LongLexicographicRay` is nontrivial. -/
theorem nontrivial : Nontrivial LongLexicographicRay :=
  ⟨⟨_, _, (TopologyByExample.LongLexicographicRay.strictMono_ofOmegaOne (Order.lt_succ ⊥)).ne⟩⟩

/-- `LongLexicographicRay` is linearly orderable. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder LongLexicographicRay, @OrderTopology LongLexicographicRay _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- `LongLexicographicRay` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace LongLexicographicRay := inferInstance

/-- `LongLexicographicRay` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace LongLexicographicRay :=
  inferInstance

/-- `LongLexicographicRay` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace LongLexicographicRay :=
  inferInstance

/-- `LongLexicographicRay` is ω-bounded. -/
theorem omegaBounded : ∀ s : Set LongLexicographicRay, s.Countable → IsCompact (closure s) :=
  TopologyByExample.LongLexicographicRay.omegaBounded

/-- `LongLexicographicRay` is not compact, as it contains `ω₁` as a closed subspace. -/
theorem not_compactSpace : ¬CompactSpace LongLexicographicRay := fun _ ↦
  OmegaOne.not_compactSpace
    TopologyByExample.LongLexicographicRay.isClosedEmbedding_ofOmegaOne.compactSpace

/-- `LongLexicographicRay` is not perfectly normal, as it contains `ω₁` as a closed subspace. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace LongLexicographicRay := fun _ ↦
  OmegaOne.not_perfectlyNormalSpace
    (perfectlyNormalSpace_of_isInducing
      TopologyByExample.LongLexicographicRay.isClosedEmbedding_ofOmegaOne.isInducing)

end LongLexicographicRayProfile

/-! ### 2. `KnasterOmegaOnePlusOneBouquet` (ZFC) -/

/-- The Knaster–Kuratowski bouquet over the closed ordinal space `[0, ω₁]`. -/
abbrev KnasterOmegaOnePlusOneBouquet : Type := KnasterDowkerBouquet (OnePoint OmegaOne)

namespace KnasterOmegaOnePlusOneBouquet

/-- `KnasterOmegaOnePlusOneBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterOmegaOnePlusOneBouquet := inferInstance

/-- `KnasterOmegaOnePlusOneBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterOmegaOnePlusOneBouquet := inferInstance

/-- `KnasterOmegaOnePlusOneBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterOmegaOnePlusOneBouquet := inferInstance

/-- `KnasterOmegaOnePlusOneBouquet` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace KnasterOmegaOnePlusOneBouquet := by
  let _ : CompletelyNormalSpace (OnePoint OmegaOne) := completelyNormalSpace_onePoint
  exact inferInstance

/-- `KnasterOmegaOnePlusOneBouquet` is not perfectly normal, since `ω₁` embeds into `[0, ω₁]`. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace KnasterOmegaOnePlusOneBouquet :=
  KnasterDowkerBouquet.not_perfectlyNormalSpace_of_not fun _ ↦
    OmegaOne.not_perfectlyNormalSpace
      (LongLexicographicRayProfile.perfectlyNormalSpace_of_isInducing
        OnePoint.isOpenEmbedding_coe.isInducing)

/-- `KnasterOmegaOnePlusOneBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterOmegaOnePlusOneBouquet := by
  have _ : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
  have _ : TotallyDisconnectedSpace (WithTop OmegaOne) := inferInstance
  have _ : TotallyDisconnectedSpace (OnePoint OmegaOne) :=
    ⟨fun s _ hs x hx y hy ↦
      OmegaOnePlusOne.homeomorphWithTop.injective
        (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
          (hs.image _ OmegaOnePlusOne.homeomorphWithTop.continuous.continuousOn)
          ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)⟩
  exact inferInstance

/-- `KnasterOmegaOnePlusOneBouquet` is paracompact, as `[0, ω₁]` is compact. -/
theorem paracompactSpace : ParacompactSpace KnasterOmegaOnePlusOneBouquet :=
  CompactParacompactProfiles.knasterDowkerBouquet_paracompactSpace_of_compactSpace

end KnasterOmegaOnePlusOneBouquet

/-! ### 3. `MillerStoneCechNaturals` (under `CH`) -/

namespace S2MillerRefinements

/-- Attachment of the Stone–Čech compactification `βℕ` at an off-seed point of Miller's
biconnected set under `CH`. -/
def MillerStoneCechNaturals (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type :=
  MillerAttach hCH (Ultrafilter ℕ)

namespace MillerStoneCechNaturals

attribute [local instance] StoneCechNaturals.separableSpace

instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (MillerStoneCechNaturals hCH) :=
  inferInstanceAs (TopologicalSpace (MillerAttach hCH (Ultrafilter ℕ)))

/-- `MillerStoneCechNaturals` is nonempty. -/
theorem nonempty (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Nonempty (MillerStoneCechNaturals hCH) :=
  MillerAttach.instNonempty

/-- `MillerStoneCechNaturals` is nontrivial. -/
theorem nontrivial (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Nontrivial (MillerStoneCechNaturals hCH) :=
  MillerAttach.nontrivial

/-- `MillerStoneCechNaturals` is Hausdorff. -/
theorem t2Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    T2Space (MillerStoneCechNaturals hCH) :=
  MillerAttach.t2Space

/-- `MillerStoneCechNaturals` is not completely normal, as `βℕ` embeds as a closed subspace. -/
theorem not_completelyNormalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬CompletelyNormalSpace (MillerStoneCechNaturals hCH) :=
  MillerAttach.not_completelyNormalSpace StoneCechNaturals.not_completelyNormalSpace

/-- `MillerStoneCechNaturals` is biconnected. -/
theorem biconnectedSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    BiconnectedSpace (MillerStoneCechNaturals hCH) :=
  MillerAttach.biconnectedSpace

/-- `MillerStoneCechNaturals` has no dispersion point. -/
theorem not_hasDispersionPoint (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬HasDispersionPoint (MillerStoneCechNaturals hCH) :=
  MillerAttach.not_hasDispersionPoint

/-- `MillerStoneCechNaturals` is paracompact, as `βℕ` is compact and separable. -/
theorem paracompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ParacompactSpace (MillerStoneCechNaturals hCH) :=
  CompactParacompactProfiles.millerAttach_paracompactSpace_of_compactSpace

end MillerStoneCechNaturals

/-! ### 4. `MillerDiamondSum` (under `◇`) -/

section DiamondSum

open Conj3ScatteredNormalZD OrdinalCombinatorics

/-- Bottom element on `Ω₁` from its well-founded linear order. -/
local instance : OrderBot Ω₁ := WellFoundedLT.toOrderBot Ω₁
/-- Successor order on `Ω₁` from its well-founded linear order. -/
local instance : SuccOrder Ω₁ := SuccOrder.ofLinearWellFoundedLT Ω₁

/-- `SpaceOf D` is not paracompact: it is separable, whereas its open cover
`{belowOf D α | α < ω₁}` has no countable subcover. -/
theorem not_paracompactSpace_spaceOf (D : DiamondData) :
    ¬ParacompactSpace (SpaceOf D) := by
  intro hPara
  let _ : ParacompactSpace (SpaceOf D) := hPara
  let U : Set (Set (SpaceOf D)) := range (belowOf D)
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro _ ⟨α, rfl⟩
    exact isOpen_belowOf D α
  have hUcov : ⋃₀ U = univ := eq_univ_of_forall fun p ↦
    mem_sUnion.mpr ⟨belowOf D (Order.succ p.level), mem_range_self _, Order.lt_succ p.level⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := paracompactSpace_iff_sets.mp hPara U hUo hUcov
  obtain ⟨E, hEc, hEd⟩ := TopologicalSpace.exists_countable_dense (SpaceOf D)
  let Vne : Set (Set (SpaceOf D)) := {v ∈ V | v.Nonempty}
  have hVne_count : Vne.Countable := by
    have hsub : Vne ⊆ ⋃ e ∈ E, {v ∈ V | e ∈ v} := by
      intro v ⟨hvV, hvne⟩
      obtain ⟨e, hev, heE⟩ := hEd.inter_open_nonempty v (hVo v hvV) hvne
      exact mem_iUnion₂.mpr ⟨e, heE, hvV, hev⟩
    refine (hEc.biUnion fun e _ ↦ ?_).mono hsub
    obtain ⟨t, ht, hfin⟩ := locallyFinite_subtype_iff.mp hVlf e
    refine (hfin.subset ?_).countable
    rintro v ⟨hvV, hev⟩
    exact ⟨hvV, e, hev, mem_of_mem_nhds ht⟩
  have hα (v : Vne) : ∃ α : Ω₁, v.val ⊆ belowOf D α := by
    have hvV : v.val ∈ V := v.property.1
    obtain ⟨u, huU, hvu⟩ := hVref v.val hvV
    obtain ⟨α, rfl⟩ := huU
    exact ⟨α, hvu⟩
  choose αf hαf using hα
  have _ : Countable Vne := hVne_count.to_subtype
  obtain ⟨β, hβ⟩ := exists_bound_of_countable (countable_range αf)
  let p0 : Point := ⟨β, β, 0, le_rfl⟩
  let p : SpaceOf D := p0
  obtain ⟨v, hvV, hpv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ p)
  let v' : Vne := ⟨v, hvV, p, hpv⟩
  have hlt1 : p.level < αf v' := hαf v' hpv
  have hlt2 : αf v' < β := hβ (mem_range_self v')
  exact lt_irrefl β (hlt1.trans hlt2)

/-- Disjoint sum of `OnePoint (SpaceOf D)` and `SpaceOf D`: separable, totally disconnected,
completely normal, countably metacompact, not perfectly normal, and not paracompact. -/
abbrev DiamondSumRemainder (D : DiamondData) : Type :=
  OnePoint (SpaceOf D) ⊕ SpaceOf D

/-- Attachment of `OnePoint (SpaceOf D) ⊕ SpaceOf D` at an off-seed point of Miller's biconnected
set under `◇`. -/
def MillerDiamondSum (hdiam : OrdinalCombinatorics.Diamond) : Type :=
  MillerAttach (Diamond.continuum_hypothesis hdiam)
    (DiamondSumRemainder (Classical.choice (Diamond.exists_diamondData hdiam)))

namespace MillerDiamondSum

private local instance instSeparableSum (D : DiamondData) :
    SeparableSpace (DiamondSumRemainder D) := by
  let _ : SeparableSpace (OnePoint (SpaceOf D)) := DiamondCompact.instSeparableSpaceOnePoint D
  let _ : SeparableSpace (SpaceOf D) := DiamondCompact.instSeparableSpaceSpaceOf D
  exact inferInstance

private local instance instCompletelyNormalSum (D : DiamondData) :
    CompletelyNormalSpace (DiamondSumRemainder D) := by
  let _ : CompletelyNormalSpace (OnePoint (SpaceOf D)) :=
    DiamondCompact.instCompletelyNormalSpaceOnePoint D
  exact inferInstance

private local instance instTotallyDisconnectedSum (D : DiamondData) :
    TotallyDisconnectedSpace (DiamondSumRemainder D) := by
  let _ : TotallyDisconnectedSpace (OnePoint (SpaceOf D)) :=
    DiamondCompact.instTotallyDisconnectedSpaceOnePoint D
  exact totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

private local instance instCountablyMetacompactSum (D : DiamondData) :
    CountablyMetacompactSpace (DiamondSumRemainder D) := by
  let _ : CountablyMetacompactSpace (OnePoint (SpaceOf D)) :=
    DiamondCompact.instCountablyMetacompactSpaceOnePoint D
  exact countablyMetacompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

instance instTopologicalSpace (hdiam : OrdinalCombinatorics.Diamond) :
    TopologicalSpace (MillerDiamondSum hdiam) :=
  inferInstanceAs (TopologicalSpace (MillerAttach _ _))

/-- `MillerDiamondSum` is nonempty. -/
theorem nonempty (hdiam : OrdinalCombinatorics.Diamond) :
    Nonempty (MillerDiamondSum hdiam) :=
  MillerAttach.instNonempty

/-- `MillerDiamondSum` is nontrivial. -/
theorem nontrivial (hdiam : OrdinalCombinatorics.Diamond) :
    Nontrivial (MillerDiamondSum hdiam) :=
  MillerAttach.nontrivial

/-- `MillerDiamondSum` is completely normal. -/
theorem completelyNormalSpace (hdiam : OrdinalCombinatorics.Diamond) :
    CompletelyNormalSpace (MillerDiamondSum hdiam) :=
  MillerAttach.completelyNormalSpace

/-- `MillerDiamondSum` is not perfectly normal, as `OnePoint (SpaceOf D)` embeds as a closed
subspace. -/
theorem not_perfectlyNormalSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬PerfectlyNormalSpace (MillerDiamondSum hdiam) :=
  MillerAttach.not_perfectlyNormalSpace fun hPN ↦
    DiamondCompact.not_perfectlyNormalSpaceOnePoint _ (perfectlyNormalSpace_sum_iff.mp hPN).1

/-- `MillerDiamondSum` is biconnected. -/
theorem biconnectedSpace (hdiam : OrdinalCombinatorics.Diamond) :
    BiconnectedSpace (MillerDiamondSum hdiam) :=
  MillerAttach.biconnectedSpace

/-- `MillerDiamondSum` has no dispersion point. -/
theorem not_hasDispersionPoint (hdiam : OrdinalCombinatorics.Diamond) :
    ¬HasDispersionPoint (MillerDiamondSum hdiam) :=
  MillerAttach.not_hasDispersionPoint

/-- `MillerDiamondSum` is countably metacompact. -/
theorem countablyMetacompactSpace (hdiam : OrdinalCombinatorics.Diamond) :
    CountablyMetacompactSpace (MillerDiamondSum hdiam) :=
  MillerAttach.countablyMetacompactSpace

/-- `MillerDiamondSum` is not paracompact, as `SpaceOf D` embeds as a closed subspace. -/
theorem not_paracompactSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬ParacompactSpace (MillerDiamondSum hdiam) := fun hPara ↦ by
  let _ : ParacompactSpace (MillerAttach (Diamond.continuum_hypothesis hdiam)
      (DiamondSumRemainder (Classical.choice (Diamond.exists_diamondData hdiam)))) := hPara
  have hemb : IsClosedEmbedding
      (MillerAttach.rem (hCH := Diamond.continuum_hypothesis hdiam)
        (D := DiamondSumRemainder (Classical.choice (Diamond.exists_diamondData hdiam))) ∘
        Sum.inr) :=
    MillerAttach.isClosedEmbedding_rem.comp IsClosedEmbedding.inr
  exact not_paracompactSpace_spaceOf _ hemb.paracompactSpace

end MillerDiamondSum

end DiamondSum

end S2MillerRefinements

end TopologyByExample

end

end _Consolidated_012
