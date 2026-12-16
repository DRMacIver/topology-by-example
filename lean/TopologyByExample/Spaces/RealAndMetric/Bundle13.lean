/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Data.Set.SymmDiff
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.MetricSpace.Pseudo.Basic
public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Spaces.General.Bundle28
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle01
import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle04
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle07
import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle04
import TopologyByExample.Theorems.SeparationVariants

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle13`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BranchingLine
section _Consolidated_001

/-!
# A homogeneous branching line

An open copy of the real line records a finite set of switch times.
At each time one sees only those switches which have already occurred.
The time elapsed since the first switch defines a cozero set that admits
no cozero complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped symmDiff
noncomputable section

namespace TopologyByExample.BranchingLine

/-- A point remembers the switches up to and including its current time. -/
@[ext]
structure Space where
  /-- Current time. -/
  time : ℝ
  /-- Switch times so far. -/
  hist : Set ℝ
  /-- Only finitely many switches are allowed. -/
  fin : hist.Finite
  /-- No future switches are recorded. -/
  past : hist ⊆ Iic time

/-- A finite schedule, without a time cutoff. -/
abbrev Schedule := {F : Set ℝ // F.Finite}

/-- The branch parametrised by a given finite schedule. -/
def branch (F : Schedule) (x : ℝ) : Space :=
  ⟨x, F.val ∩ Iic x, F.property.inter_of_left _, inter_subset_right⟩

private def empty : Schedule := ⟨∅, finite_empty⟩

private theorem branch_self (z : Space) : branch ⟨z.hist, z.fin⟩ z.time = z := by
  exact Space.ext rfl (inter_eq_self_of_subset_left z.past)

private theorem exhaust (z : Space) : ∃ F t, branch F t = z := ⟨_, _, branch_self z⟩

instance : Nontrivial Space :=
  ⟨branch empty 0, branch empty 1, fun h ↦ zero_ne_one (congrArg Space.time h)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ F, IsOpen (branch F ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hu hv := fun F ↦ (hu F).inter (hv F)
  isOpen_sUnion S hs := by
    intro F
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hs U hu F

private theorem op {U : Set Space} : IsOpen U ↔ ∀ F, IsOpen (branch F ⁻¹' U) := Iff.rfl

private theorem cont (F : Schedule) : Continuous (branch F) :=
  continuous_def.mpr fun _ hu ↦ (op.mp hu) F

private theorem along {Y : Type*} [TopologicalSpace Y] {f : Space → Y}
    (h : ∀ F, Continuous (f ∘ branch F)) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ op.mpr fun F ↦ hu.preimage (h F)

private theorem eq_iff (F G : Schedule) (x : ℝ) :
    branch F x = branch G x ↔ x ∈ ⋂ t ∈ F.val ∆ G.val, Iio t := by
  rw [mem_iInter₂]
  constructor
  · intro h t ht
    have he : F.val ∩ Iic x = G.val ∩ Iic x := congrArg Space.hist h
    change x < t
    by_contra! h'
    have hi := Set.ext_iff.mp he t
    simp only [mem_inter_iff, mem_Iic, h', and_true] at hi
    exact (show t ∉ F.val ∆ G.val by simp [mem_symmDiff, hi]) ht
  intro h
  refine Space.ext rfl ?_
  change F.val ∩ Iic x = G.val ∩ Iic x
  ext t
  simp only [mem_inter_iff, mem_Iic]
  constructor
  · exact fun ⟨hf, ht⟩ ↦ ⟨Classical.byContradiction fun hg ↦
      (not_lt.mpr ht) (h t (Or.inl ⟨hf, hg⟩)), ht⟩
  exact fun ⟨hg, ht⟩ ↦ ⟨Classical.byContradiction fun hf ↦
    (not_lt.mpr ht) (h t (Or.inr ⟨hg, hf⟩)), ht⟩

/-- Each branch is an open line. -/
theorem embedding (F : Schedule) : IsOpenEmbedding (branch F) := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨cont _, fun _ _ h ↦ congrArg Space.time h, fun U hu ↦ op.mpr ?_⟩
  intro G
  have he : branch G ⁻¹' (branch F '' U) = U ∩ ⋂ t ∈ F.val ∆ G.val, Iio t := by
    ext x
    rw [mem_inter_iff, ← eq_iff]
    constructor
    · rintro ⟨y, hy, h⟩
      obtain rfl : y = x := congrArg Space.time h
      exact ⟨hy, h⟩
    exact fun h ↦ ⟨x, h.1, h.2⟩
  rw [he]
  have hf : (F.val ∆ G.val).Finite :=
    (F.property.union G.property).subset symmDiff_subset_union
  exact hu.inter (hf.isOpen_biInter fun _ _ ↦ isOpen_Iio)

/-- Open branches supply one-dimensional charts. -/
theorem charts : LocalModels.Charts Space ℝ := by
  constructor
  intro x
  obtain ⟨F, t, rfl⟩ := exhaust x
  exact (LocalModels.self t).push (embedding F)

/-- Time elapsed since the first switch, zero when there has been none. -/
def elapsed (z : Space) := z.time - sInf (insert z.time z.hist)

private theorem zero_elapsed (t) : elapsed (branch empty t) = 0 := by
  simp [elapsed, branch, empty]

private theorem elapsed_eq (F : Schedule) (a : ℝ) (ha : IsLeast F.val a) (t) :
    elapsed (branch F t) = max 0 (t - a) := by
  have hl : IsLeast (insert t (F.val ∩ Iic t)) (min t a) := by
    constructor
    · rcases le_total t a with h | h
      · exact Or.inl (min_eq_left h)
      rw [min_eq_right h]
      exact Or.inr ⟨ha.1, h⟩
    rintro x (rfl | hx)
    · exact min_le_left _ _
    exact (min_le_right _ _).trans (ha.2 hx.1)
  change t - sInf (insert t (F.val ∩ Iic t)) = _
  rw [hl.csInf_eq]
  rcases le_total t a with h | h
  · rw [min_eq_left h, max_eq_left (sub_nonpos.mpr h), sub_self]
  rw [min_eq_right h, max_eq_right (sub_nonneg.mpr h)]

private theorem elapsed_cont : Continuous elapsed := by
  refine along fun F ↦ ?_
  rcases F.val.eq_empty_or_nonempty with h | h
  · rw [show F = empty from Subtype.ext h]
    have he : elapsed ∘ branch empty = fun _ ↦ 0 := funext zero_elapsed
    rw [he]
    exact continuous_const
  obtain ⟨a, ha⟩ := F.property.isCompact.exists_isLeast h
  rw [show elapsed ∘ branch F = fun t ↦ max 0 (t - a) from funext (elapsed_eq F a ha)]
  exact continuous_const.max (continuous_id.sub continuous_const)

/-- Every candidate complement misses the entire empty-schedule branch. -/
theorem not_cozero : ¬ CozeroComplementedSpace Space := by
  intro h
  let U := (elapsed ⁻¹' {0})ᶜ
  have hu : IsCozero U := ⟨elapsed, elapsed_cont, (compl_compl _).symm⟩
  obtain ⟨V, ⟨g, hg, he⟩, hd, hdense⟩ := h.out U hu
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hdense.inter_open_nonempty _ (embedding empty).isOpen_range
    (range_nonempty _)
  rcases hx with hx | hx
  · exact hx (zero_elapsed _)
  let F : Schedule := ⟨{x}, finite_singleton _⟩
  have hz : g (branch F x) = 0 := by
    have hi : Ioi x ⊆ (g ∘ branch F) ⁻¹' {0} := by
      intro t ht
      change branch F t ∈ g ⁻¹' {0}
      rw [he]
      intro hv
      apply disjoint_left.mp hd _ hv
      have hpos : 0 < elapsed (branch F t) := by
        rw [elapsed_eq F x (isLeast_singleton)]
        exact lt_of_lt_of_le (sub_pos.mpr ht) (le_max_right _ _)
      exact hpos.ne'
    have hh := closure_minimal hi (isClosed_singleton.preimage (hg.comp (cont F)))
    rw [closure_Ioi] at hh
    exact hh self_mem_Ici
  have hi : Iio x ⊆ {t | (g ∘ branch empty) t = (g ∘ branch F) t} := by
    intro t ht
    apply congrArg g
    refine Space.ext rfl ?_
    change ∅ ∩ Iic t = {x} ∩ Iic t
    ext a
    simp [not_le.mpr (show t < x from ht)]
  have hh := closure_minimal hi (isClosed_eq (hg.comp (cont _)) (hg.comp (cont _)))
  rw [closure_Iio] at hh
  have hz' : branch empty x ∈ g ⁻¹' {0} :=
    (show g (branch empty x) = g (branch F x) from hh self_mem_Iic).trans hz
  rw [he] at hz'
  exact hz' hx

private def relabel (e : ℝ ≃o ℝ) (z : Space) : Space :=
  ⟨e z.time, e '' z.hist, z.fin.image _, by
    rintro _ ⟨x, hx, rfl⟩
    exact e.monotone (z.past hx)⟩

private theorem relabel_cont (e : ℝ ≃o ℝ) : Continuous (relabel e) := by
  refine along fun F ↦ ?_
  let G : Schedule := ⟨_, F.property.image e⟩
  have he : relabel e ∘ branch F = branch G ∘ e := by
    funext t
    refine Space.ext rfl ?_
    change e '' (F.val ∩ Iic t) = e '' F.val ∩ Iic (e t)
    ext y
    constructor
    · rintro ⟨x, ⟨hx, h⟩, rfl⟩
      exact ⟨mem_image_of_mem _ hx, e.monotone h⟩
    rintro ⟨⟨x, hx, rfl⟩, h⟩
    exact ⟨x, ⟨hx, e.le_iff_le.mp h⟩, rfl⟩
  rw [he]
  exact (cont _).comp e.continuous

private theorem relabel_inv (e : ℝ ≃o ℝ) : Function.LeftInverse (relabel e.symm) (relabel e) := by
  intro z
  exact Space.ext (e.symm_apply_apply _) (by simp [relabel])

private def move (e : ℝ ≃o ℝ) : Space ≃ₜ Space where
  toFun := relabel e
  invFun := relabel e.symm
  left_inv := relabel_inv e
  right_inv := relabel_inv e.symm
  continuous_toFun := relabel_cont _
  continuous_invFun := relabel_cont _

private def toggle (F : Schedule) (z : Space) : Space :=
  ⟨z.time, z.hist ∆ (F.val ∩ Iic z.time),
    (z.fin.union (F.property.inter_of_left _)).subset symmDiff_subset_union,
    symmDiff_subset_union.trans (union_subset z.past inter_subset_right)⟩

private theorem toggle_cont (F : Schedule) : Continuous (toggle F) := by
  refine along fun G ↦ ?_
  let H : Schedule :=
    ⟨G.val ∆ F.val, (G.property.union F.property).subset symmDiff_subset_union⟩
  have he : toggle F ∘ branch G = branch H := by
    funext t
    exact Space.ext rfl (inter_symmDiff_distrib_right _ _ _).symm
  rw [he]
  exact cont _

private def switch (F : Schedule) : Space ≃ₜ Space where
  toFun := toggle F
  invFun := toggle F
  left_inv _ := Space.ext rfl (symmDiff_symmDiff_cancel_right _ _)
  right_inv _ := Space.ext rfl (symmDiff_symmDiff_cancel_right _ _)
  continuous_toFun := toggle_cont _
  continuous_invFun := toggle_cont _

private theorem to_zero (z : Space) : ∃ e : Space ≃ₜ Space, e z = branch empty 0 := by
  let F : Schedule := ⟨z.hist, z.fin⟩
  refine ⟨(switch F).trans (move (OrderIso.addRight (-z.time))), Space.ext ?_ ?_⟩
  · exact add_neg_cancel _
  change OrderIso.addRight (-z.time) '' (z.hist ∆ (z.hist ∩ Iic z.time)) = ∅ ∩ Iic 0
  rw [inter_eq_self_of_subset_left z.past]
  simp

/-- Translate time and toggle finitely many switches to move between points. -/
theorem homogeneous : HomogeneousSpace Space := by
  constructor
  intro x y
  obtain ⟨e, he⟩ := to_zero x
  obtain ⟨f, hf⟩ := to_zero y
  exact ⟨e.trans f.symm, by simp [he, ← hf]⟩

private theorem connected : PreconnectedSpace Space := by
  constructor
  refine isPreconnected_of_forall_pair ?_
  intro x _ y _
  obtain ⟨F, a, rfl⟩ := exhaust x
  obtain ⟨G, b, rfl⟩ := exhaust y
  obtain ⟨t, ht⟩ := (F.property.union G.property).bddBelow
  have he : branch F (t-1) = branch G (t-1) := by
    rw [eq_iff, mem_iInter₂]
    intro p hp
    exact lt_of_lt_of_le (sub_lt_self _ one_pos) (ht (symmDiff_subset_union hp))
  refine ⟨range (branch F) ∪ range (branch G), subset_univ _, Or.inl (mem_range_self _),
    Or.inr (mem_range_self _), ?_⟩
  exact (isPreconnected_range (cont F)).union _ (mem_range_self (t-1)) ⟨_, he.symm⟩
    (isPreconnected_range (cont G))

private def left : Set Space := {z | z.time < 0 ∨ (z.hist ∩ Iic 0).Nonempty}
private def right : Set Space := {z | 0 < z.time ∧ ¬ (z.hist ∩ Iic 0).Nonempty}

private theorem left_open : IsOpen left := by
  refine op.mpr fun F ↦ ?_
  by_cases h : (F.val ∩ Iic 0).Nonempty
  · have he : branch F ⁻¹' left = univ := by
      refine eq_univ_of_forall fun t ↦ ?_
      rcases lt_or_ge t 0 with ht | ht
      · exact Or.inl ht
      obtain ⟨r, hr, hr'⟩ := h
      exact Or.inr ⟨r, ⟨hr, le_trans hr' ht⟩, hr'⟩
    rw [he]
    exact isOpen_univ
  have he : branch F ⁻¹' left = Iio 0 := by
    ext t
    exact ⟨fun ht ↦ ht.elim id (fun ⟨r, hr, hr'⟩ ↦ (h ⟨r, hr.1, hr'⟩).elim), Or.inl⟩
  rw [he]
  exact isOpen_Iio

private theorem right_open : IsOpen right := by
  refine op.mpr fun F ↦ ?_
  by_cases h : (F.val ∩ Iic 0).Nonempty
  · have he : branch F ⁻¹' right = ∅ := by
      apply eq_empty_of_forall_notMem
      intro t ht
      obtain ⟨r, hr, hr'⟩ := h
      exact ht.2 ⟨r, ⟨hr, le_trans hr' ht.1.le⟩, hr'⟩
    rw [he]
    exact isOpen_empty
  have he : branch F ⁻¹' right = Ioi 0 := by
    ext t
    exact ⟨And.left, fun ht ↦ ⟨ht, fun ⟨r, hr, hr'⟩ ↦ h ⟨r, hr.1, hr'⟩⟩⟩
  rw [he]
  exact isOpen_Ioi

/-- Deleting the point of the empty schedule at time zero separates past from future. -/
theorem has_cut : HasCutPoint Space := by
  have := connected
  constructor
  refine ⟨branch empty 0, fun h ↦ ?_⟩
  have cover : ({branch empty 0}ᶜ : Set Space) ⊆ left ∪ right := by
    intro z hz
    by_cases h : (z.hist ∩ Iic 0).Nonempty
    · exact Or.inl (Or.inr h)
    rcases lt_trichotomy z.time 0 with ht | ht | ht
    · exact Or.inl (Or.inl ht)
    · apply (hz _).elim
      refine Space.ext ht ?_
      have he : z.hist ⊆ Iic 0 := ht ▸ z.past
      rw [inter_eq_self_of_subset_left he, not_nonempty_iff_eq_empty] at h
      simp [h, branch, empty]
    exact Or.inr ⟨ht, h⟩
  have hn (t : ℝ) (ht : t ≠ 0) :
      branch empty t ∈ ({branch empty 0}ᶜ : Set Space) :=
    fun h ↦ ht (congrArg Space.time h)
  obtain ⟨z, _, ⟨hl, hr⟩⟩ := h left right left_open right_open cover
    ⟨_, hn (-1) (by norm_num), Or.inl (by norm_num [branch])⟩
    ⟨_, hn 1 one_ne_zero, one_pos, by simp [branch, empty]⟩
  exact hl.elim (not_lt.mpr hr.1.le) hr.2

end TopologyByExample.BranchingLine

end
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CircleHalfPlaneClusterSequence
section _Consolidated_002

/-!
# Circle wedge half-plane with a cofinite-cluster sequence (`Y_D(S¹)`)

Let `E = S¹ ∪ H ⊆ ℝ × ℝ`, where `H = {(x, y) | y ≥ 0}` is the closed upper half-plane and
`S¹ = {(x, y) | x² + (y + 1)² = 1}` is the unit circle tangent to `H` at the origin `(0, 0)`.
The space `Y_D(S¹)` equips `E` with the cofinite-cluster topology on the closed discrete sequence
`D = {(0, n + 2) | n : ℕ}`: a metric-open set is open iff whenever it meets `D` it contains all
but finitely many points of `D`.

This module also provides the shared geometric constructions (`CircleHalfPlane`, injective paths,
circle inclusion and retraction) reused by `Y_{D,z}(S¹)`.

## Main definitions

* `TopologyByExample.CircleHalfPlaneCluster.CircleHalfPlane`: the metric wedge `S¹ ∪ H ⊆ ℝ²`.
* `TopologyByExample.CircleHalfPlaneCluster.clusterData`: `ClusterData` for `Y_D(S¹)`.
* `TopologyByExample.CircleHalfPlaneCluster.Space`: the space `Y_D(S¹)`.

## Main statements

* `Space.instNonempty`, `Space.embeddedArcConnected`, `Space.semiregularSpace`,
  `Space.not_weakHausdorffSpace`, `Space.not_kTwoHausdorff`,
  `Space.not_locallyHausdorffSpace`, `Space.not_soberSpace`,
  `Space.not_firstCountableTopology`, `Space.not_homogeneousSpace`,
  `Space.not_trivialFirstHomologySpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.ClusterSequence

namespace TopologyByExample.CircleHalfPlaneCluster

/-- The metric wedge `S¹ ∪ H` embedded in `ℝ × ℝ`, where `H = {y ≥ 0}` and
`S¹ = {x² + (y + 1)² = 1}` meet at `(0, 0)`. -/
abbrev CircleHalfPlane : Type :=
  {p : ℝ × ℝ // 0 ≤ p.2 ∨ p.1 ^ 2 + (p.2 + 1) ^ 2 = 1}

namespace CircleHalfPlane

/-- The wedge point `(0, 0)`. -/
def origin : CircleHalfPlane := ⟨(0, 0), Or.inl le_rfl⟩

/-- The south pole `(0, -2)` on the circle. -/
def southPole : CircleHalfPlane := ⟨(0, -2), Or.inr (by norm_num)⟩

/-- The `n`-th point `(0, n + 2)` of the cluster sequence `D` in the upper half-plane. -/
def dPt (n : ℕ) : CircleHalfPlane := ⟨(0, (n : ℝ) + 2), Or.inl (by positivity)⟩

/-- The point `z = (3/2, 1)` in the upper half-plane. -/
def zPt : CircleHalfPlane := ⟨(3 / 2, 1), Or.inl (by norm_num)⟩

/-- Every point of `S¹` has `y ≤ 0`. -/
theorem y_le_zero_of_circle {p : ℝ × ℝ} (h : p.1 ^ 2 + (p.2 + 1) ^ 2 = 1) : p.2 ≤ 0 := by
  have h1 : (p.2 + 1) ^ 2 ≤ 1 := by nlinarith [sq_nonneg p.1]
  nlinarith

/-- A point on both `H` and `S¹` is the origin `(0, 0)`. -/
theorem eq_origin_of_halfPlane_and_circle {p : CircleHalfPlane}
    (hH : 0 ≤ p.val.2) (hC : p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1) : p = origin := by
  ext
  · have hy : p.val.2 = 0 := le_antisymm (y_le_zero_of_circle hC) hH
    rw [hy] at hC
    dsimp [origin]
    nlinarith [sq_nonneg p.val.1]
  · exact le_antisymm (y_le_zero_of_circle hC) hH

/-- Distinct points of `dPt` are at distance at least `1`. -/
theorem hdSep (m n : ℕ) (hne : m ≠ n) : 1 ≤ dist (dPt m) (dPt n) := by
  change 1 ≤ dist ((0 : ℝ), (m : ℝ) + 2) ((0 : ℝ), (n : ℝ) + 2)
  rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
  have hdiff : |(m : ℝ) - (n : ℝ)| ≥ 1 := by
    rcases lt_or_gt_of_ne hne with h | h
    · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
    · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast h
      rw [abs_of_pos (by linarith)]; linarith
  have : ((m : ℝ) + 2) - ((n : ℝ) + 2) = (m : ℝ) - (n : ℝ) := by ring
  rw [this]; exact hdiff

/-- `zPt` is at distance at least `1` from every `dPt n`. -/
theorem hzSep (n : ℕ) : 1 ≤ dist zPt (dPt n) := by
  change 1 ≤ dist ((3 / 2 : ℝ), (1 : ℝ)) ((0 : ℝ), (n : ℝ) + 2)
  rw [Prod.dist_eq]
  refine le_trans ?_ (le_max_left _ _)
  rw [Real.dist_eq]
  norm_num

/-- No point `dPt n` is isolated in `CircleHalfPlane`. -/
theorem hdNotIsolated (n : ℕ) (r : ℝ) (hr : 0 < r) :
    ∃ y ∈ Metric.ball (dPt n) r, y ≠ dPt n := by
  let y : CircleHalfPlane := ⟨(r / 2, (n : ℝ) + 2), Or.inl (by positivity)⟩
  refine ⟨y, ?_, ?_⟩
  · rw [Metric.mem_ball]
    change dist ((r / 2 : ℝ), (n : ℝ) + 2) ((0 : ℝ), (n : ℝ) + 2) < r
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
    rw [sub_zero, abs_of_pos (by linarith)]
    linarith
  · intro h
    have hx : r / 2 = 0 := congrArg (fun p : CircleHalfPlane ↦ p.val.1) h
    linarith

/-! ### Injective paths in `CircleHalfPlane` -/

/-- Straight line segment between two points of the upper half-plane. -/
def halfPlaneSeg {a b : CircleHalfPlane} (ha : 0 ≤ a.val.2) (hb : 0 ≤ b.val.2) :
    Path a b where
  toFun t :=
    ⟨((1 - (t : ℝ)) * a.val.1 + (t : ℝ) * b.val.1,
      (1 - (t : ℝ)) * a.val.2 + (t : ℝ) * b.val.2),
      Or.inl (add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) ha)
        (mul_nonneg t.property.1 hb))⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · fun_prop
    · fun_prop
  source' := by ext <;> simp
  target' := by ext <;> simp

theorem halfPlaneSeg_injective {a b : CircleHalfPlane} (ha : 0 ≤ a.val.2) (hb : 0 ≤ b.val.2)
    (hab : a ≠ b) : Function.Injective (halfPlaneSeg ha hb) := by
  intro s t hst
  have hx : (1 - (s : ℝ)) * a.val.1 + (s : ℝ) * b.val.1 =
      (1 - (t : ℝ)) * a.val.1 + (t : ℝ) * b.val.1 :=
    congrArg (fun p : CircleHalfPlane ↦ p.val.1) hst
  have hy : (1 - (s : ℝ)) * a.val.2 + (s : ℝ) * b.val.2 =
      (1 - (t : ℝ)) * a.val.2 + (t : ℝ) * b.val.2 :=
    congrArg (fun p : CircleHalfPlane ↦ p.val.2) hst
  have hdiff : ((s : ℝ) - (t : ℝ)) * (b.val.1 - a.val.1) = 0 ∧
      ((s : ℝ) - (t : ℝ)) * (b.val.2 - a.val.2) = 0 := ⟨by linarith, by linarith⟩
  ext
  by_contra hne
  have h1 : b.val.1 = a.val.1 := by
    have := mul_eq_zero.mp hdiff.1
    rcases this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  have h2 : b.val.2 = a.val.2 := by
    have := mul_eq_zero.mp hdiff.2
    rcases this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  exact hab (Subtype.ext (Prod.ext h1.symm h2.symm))

/-- A straight segment in `H` passing through `zPt = (3/2, 1)` meets `{y = 0}` in at most
one point. -/
theorem halfPlaneSeg_inter_y_zero_subsingleton {a b : CircleHalfPlane}
    (ha : 0 ≤ a.val.2) (hb : 0 ≤ b.val.2)
    (hz : zPt ∈ range (halfPlaneSeg ha hb)) :
    (range (halfPlaneSeg ha hb) ∩ {p : CircleHalfPlane | p.val.2 = 0}).Subsingleton := by
  obtain ⟨t₀, ht₀⟩ := hz
  have hy0 : (1 - (t₀ : ℝ)) * a.val.2 + (t₀ : ℝ) * b.val.2 = 1 :=
    congrArg (fun p : CircleHalfPlane ↦ p.val.2) ht₀
  have hnotBoth : ¬(a.val.2 = 0 ∧ b.val.2 = 0) := by
    rintro ⟨ha0, hb0⟩
    rw [ha0, hb0] at hy0
    norm_num at hy0
  rintro _ ⟨⟨s, rfl⟩, hs0⟩ _ ⟨⟨t, rfl⟩, ht0⟩
  have hsy : (1 - (s : ℝ)) * a.val.2 + (s : ℝ) * b.val.2 = 0 := hs0
  have hty : (1 - (t : ℝ)) * a.val.2 + (t : ℝ) * b.val.2 = 0 := ht0
  have hmul : ((s : ℝ) - (t : ℝ)) * (b.val.2 - a.val.2) = 0 := by linarith
  have hba : b.val.2 ≠ a.val.2 := by
    intro heq
    rw [heq] at hsy
    have ha0 : a.val.2 = 0 := by linarith
    exact hnotBoth ⟨ha0, heq.trans ha0⟩
  have hst : (s : ℝ) = (t : ℝ) := by
    rcases mul_eq_zero.mp hmul with h | h
    · exact sub_eq_zero.mp h
    · exact (hba (sub_eq_zero.mp h)).elim
  exact congrArg (halfPlaneSeg ha hb) (Subtype.ext hst)

/-- Parametrisation of the circle `S¹` by angle `θ ↦ (sin θ, cos θ - 1)`. -/
def circleParam (θ : ℝ) : CircleHalfPlane :=
  ⟨(Real.sin θ, Real.cos θ - 1), Or.inr (by
    have h := Real.sin_sq_add_cos_sq θ
    linarith)⟩

theorem continuous_circleParam : Continuous circleParam := by
  refine Continuous.subtype_mk (Continuous.prodMk Real.continuous_sin ?_) _
  exact Real.continuous_cos.sub continuous_const

/-- `circleParam` is injective on `[0, 2π)`. -/
theorem circleParam_injOn : InjOn circleParam (Ico 0 (2 * Real.pi)) := by
  intro θ₁ h₁ θ₂ h₂ heq
  have hsin : Real.sin θ₁ = Real.sin θ₂ := congrArg (fun p : CircleHalfPlane ↦ p.val.1) heq
  have hcos : Real.cos θ₁ = Real.cos θ₂ := by
    have : Real.cos θ₁ - 1 = Real.cos θ₂ - 1 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) heq
    linarith
  have hexp : Complex.exp (θ₁ * Complex.I) = Complex.exp (θ₂ * Complex.I) := by
    rw [Complex.exp_mul_I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
      ← Complex.ofReal_cos, ← Complex.ofReal_sin, hcos, hsin]
  rw [Complex.exp_eq_exp_iff_exists_int] at hexp
  obtain ⟨k, hk⟩ := hexp
  have hk' : θ₁ = θ₂ + k * (2 * Real.pi) := by
    have := congrArg Complex.im hk
    simp only [Complex.add_im, Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_one, zero_mul, add_zero, Complex.intCast_re,
      Complex.intCast_im, Complex.re_ofNat, Complex.im_ofNat] at this
    linarith
  have hpi : 0 < 2 * Real.pi := by positivity
  have hk0 : k = 0 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have : (k : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hlt
      nlinarith [h₁.1, h₂.2]
    · have : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hgt
      nlinarith [h₁.2, h₂.1]
  subst hk0
  simpa using hk'

/-- Every point of `S¹` is `circleParam θ` for some `θ ∈ [0, 2π)`. -/
theorem exists_angle_of_circle {p : CircleHalfPlane}
    (hp : p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1) :
    ∃ θ ∈ Ico 0 (2 * Real.pi), circleParam θ = p := by
  let w : ℂ := ⟨p.val.2 + 1, p.val.1⟩
  have hnorm : ‖w‖ = 1 := by
    rw [Complex.norm_def, Complex.normSq_apply]
    have : (p.val.2 + 1) * (p.val.2 + 1) + p.val.1 * p.val.1 = 1 := by nlinarith
    simp only [w, this, Real.sqrt_one]
  have hw_ne : w ≠ 0 := by
    intro h; rw [h, norm_zero] at hnorm; norm_num at hnorm
  have hcos : Real.cos w.arg = p.val.2 + 1 := by
    have := Complex.cos_arg hw_ne
    rw [hnorm, div_one] at this
    exact this
  have hsin : Real.sin w.arg = p.val.1 := by
    have := Complex.sin_arg w
    rw [hnorm, div_one] at this
    exact this
  by_cases hnonneg : 0 ≤ w.arg
  · refine ⟨w.arg, ⟨hnonneg, lt_of_le_of_lt (Complex.arg_le_pi w) (by linarith [Real.pi_pos])⟩, ?_⟩
    ext
    · exact hsin
    · dsimp [circleParam]; linarith
  · push Not at hnonneg
    refine ⟨w.arg + 2 * Real.pi, ⟨by linarith [Complex.neg_pi_lt_arg w], by linarith⟩, ?_⟩
    ext
    · dsimp [circleParam]; rw [Real.sin_add_two_pi]; exact hsin
    · dsimp [circleParam]; rw [Real.cos_add_two_pi]; linarith

/-- Injective arc along `S¹` between two distinct angles `θ₁, θ₂ ∈ [0, 2π)`. -/
def circleArc (θ₁ θ₂ : ℝ) : Path (circleParam θ₁) (circleParam θ₂) where
  toFun t := circleParam ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂)
  continuous_toFun := continuous_circleParam.comp (by fun_prop)
  source' := by simp
  target' := by simp

theorem circleArc_injective {θ₁ θ₂ : ℝ} (h₁ : θ₁ ∈ Ico 0 (2 * Real.pi))
    (h₂ : θ₂ ∈ Ico 0 (2 * Real.pi)) (hne : θ₁ ≠ θ₂) :
    Function.Injective (circleArc θ₁ θ₂) := by
  intro s t hst
  have hmem : ∀ u : unitInterval, (1 - (u : ℝ)) * θ₁ + (u : ℝ) * θ₂ ∈ Ico 0 (2 * Real.pi) := by
    intro u
    constructor
    · nlinarith [u.property.1, u.property.2, h₁.1, h₂.1]
    · rcases eq_or_lt_of_le u.property.1 with hu0 | hupos
      · rw [← hu0]; linarith [h₁.2]
      · nlinarith [u.property.2, h₁.2, h₂.2]
  have hangle := circleParam_injOn (hmem s) (hmem t) hst
  have hmul : ((s : ℝ) - (t : ℝ)) * (θ₂ - θ₁) = 0 := by linarith
  ext
  rcases mul_eq_zero.mp hmul with h | h
  · exact sub_eq_zero.mp h
  · exact (hne (sub_eq_zero.mp h).symm).elim

/-- Any point of `circleArc θ₁ θ₂` has `y ≤ 0`, hence is not `zPt`. -/
theorem zPt_notMem_range_circleArc (θ₁ θ₂ : ℝ) : zPt ∉ range (circleArc θ₁ θ₂) := by
  rintro ⟨t, ht⟩
  have hy : Real.cos ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂) - 1 = 1 :=
    congrArg (fun p : CircleHalfPlane ↦ p.val.2) ht
  linarith [Real.cos_le_one ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂)]

/-- Concatenated injective path from `a ∈ H \ {origin}` to `b ∈ S¹ \ {origin}` via `origin`. -/
private theorem exists_good_path_H_to_C {a b : CircleHalfPlane}
    (haH : 0 ≤ a.val.2) (hbC : b.val.1 ^ 2 + (b.val.2 + 1) ^ 2 = 1)
    (ha0 : a ≠ origin) (hb0 : b ≠ origin) :
    ∃ p : Path a b, Function.Injective p ∧
      (zPt ∈ range p → (range p ∩ {q : CircleHalfPlane | q.val.2 = 0}).Subsingleton) := by
  obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle hbC
  have h0 : circleParam 0 = origin := by ext <;> simp [circleParam, origin]
  have hθpos : 0 < θ := lt_of_le_of_ne hθ.1 (fun h ↦ hb0 (by rw [← h, h0]))
  let p₁ : Path a origin := halfPlaneSeg haH le_rfl
  let p₂ : Path origin (circleParam θ) := (circleArc 0 θ).cast h0.symm rfl
  let p : Path a (circleParam θ) := p₁.trans p₂
  have hp₂_y : ∀ t : unitInterval, 0 < (t : ℝ) → (p₂ t).val.2 < 0 := by
    intro t ht
    change Real.cos ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ) - 1 < 0
    simp only [mul_zero, zero_add]
    have hangle_mem : (t : ℝ) * θ ∈ Ioo 0 (2 * Real.pi) :=
      ⟨mul_pos ht hθpos, by nlinarith [t.property.2, hθ.2]⟩
    have hcos_lt : Real.cos ((t : ℝ) * θ) < 1 := by
      by_contra hge
      push Not at hge
      have hcos1 : Real.cos ((t : ℝ) * θ) = 1 := le_antisymm (Real.cos_le_one _) hge
      have hsin0 : Real.sin ((t : ℝ) * θ) = 0 := by
        have := Real.sin_sq_add_cos_sq ((t : ℝ) * θ)
        nlinarith [sq_nonneg (Real.sin ((t : ℝ) * θ))]
      have heq : circleParam ((t : ℝ) * θ) = circleParam 0 := by
        ext <;> simp [circleParam, hsin0, hcos1]
      have h0eq := circleParam_injOn ⟨hangle_mem.1.le, hangle_mem.2⟩
        ⟨le_rfl, by positivity⟩ heq
      linarith [hangle_mem.1]
    linarith
  have hinj : Function.Injective p := by
    intro s t hst
    by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
    · simp only [p, Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      have := halfPlaneSeg_injective haH le_rfl ha0 hst
      ext; have := congrArg Subtype.val this; dsimp at this; linarith
    · push Not at ht
      simp only [p, Path.trans_apply, hs, not_le.mpr ht, ↓reduceDIte] at hst
      have h1 : 0 ≤ (p₁ ⟨2 * (s : ℝ), by constructor <;> linarith [s.property.1]⟩).val.2 :=
        add_nonneg (mul_nonneg (sub_nonneg.mpr (by linarith)) haH)
          (mul_nonneg (by linarith [s.property.1]) le_rfl)
      have h2 := hp₂_y ⟨2 * (t : ℝ) - 1, by constructor <;> linarith [t.property.2]⟩
        (by dsimp; linarith)
      rw [hst] at h1
      linarith
    · push Not at hs
      simp only [p, Path.trans_apply, not_le.mpr hs, ht, ↓reduceDIte] at hst
      have h1 : 0 ≤ (p₁ ⟨2 * (t : ℝ), by constructor <;> linarith [t.property.1]⟩).val.2 :=
        add_nonneg (mul_nonneg (sub_nonneg.mpr (by linarith)) haH)
          (mul_nonneg (by linarith [t.property.1]) le_rfl)
      have h2 := hp₂_y ⟨2 * (s : ℝ) - 1, by constructor <;> linarith [s.property.2]⟩
        (by dsimp; linarith)
      rw [← hst] at h1
      linarith
    · push Not at hs ht
      simp only [p, Path.trans_apply, not_le.mpr hs, not_le.mpr ht, ↓reduceDIte] at hst
      have := circleArc_injective ⟨le_rfl, by positivity⟩ hθ hθpos.ne hst
      ext; have := congrArg Subtype.val this; dsimp at this; linarith
  refine ⟨p, hinj, fun hz ↦ ?_⟩
  have hz₁ : zPt ∈ range p₁ := by
    obtain ⟨u, hu⟩ := hz
    by_cases hle : (u : ℝ) ≤ 1 / 2
    · simp only [p, Path.trans_apply, hle, ↓reduceDIte] at hu
      exact ⟨⟨2 * (u : ℝ), by constructor <;> linarith [u.property.1]⟩, hu⟩
    · simp only [p, Path.trans_apply, hle, ↓reduceDIte] at hu
      exact (zPt_notMem_range_circleArc 0 θ ⟨_, hu⟩).elim
  have hsub₁ := halfPlaneSeg_inter_y_zero_subsingleton haH le_rfl hz₁
  refine hsub₁.anti ?_
  rintro q ⟨⟨u, rfl⟩, hq0⟩
  by_cases hle : (u : ℝ) ≤ 1 / 2
  · simp only [p, Path.trans_apply, hle, ↓reduceDIte] at hq0 ⊢
    exact ⟨⟨_, rfl⟩, hq0⟩
  · push Not at hle
    simp only [p, Path.trans_apply, not_le.mpr hle, ↓reduceDIte] at hq0
    have hlt := hp₂_y ⟨2 * (u : ℝ) - 1, by constructor <;> linarith [u.property.2]⟩
      (by dsimp; linarith)
    have hq0' : (p₂ ⟨2 * (u : ℝ) - 1, by constructor <;> linarith [u.property.2]⟩).val.2 = 0 := hq0
    linarith

/-- Any two distinct points of `CircleHalfPlane` are joined by an injective path that meets
`{y = 0}` in at most one point whenever it passes through `zPt`. -/
theorem exists_good_path (a b : CircleHalfPlane) (hab : a ≠ b) :
    ∃ p : Path a b, Function.Injective p ∧
      (zPt ∈ range p → (range p ∩ {q : CircleHalfPlane | q.val.2 = 0}).Subsingleton) := by
  rcases a.property with haH | haC <;> rcases b.property with hbH | hbC
  · exact ⟨halfPlaneSeg haH hbH, halfPlaneSeg_injective haH hbH hab,
      halfPlaneSeg_inter_y_zero_subsingleton haH hbH⟩
  · by_cases ha0 : a = origin
    · subst ha0
      obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle hbC
      have h0 : circleParam 0 = origin := by ext <;> simp [circleParam, origin]
      have hθne : 0 ≠ θ := fun h ↦ hab (h0.symm.trans (congrArg circleParam h))
      refine ⟨(circleArc 0 θ).cast h0.symm rfl, ?_, fun hz ↦ ?_⟩
      · intro s t hst
        exact circleArc_injective ⟨le_rfl, by positivity⟩ hθ hθne hst
      · exact (zPt_notMem_range_circleArc 0 θ hz).elim
    · by_cases hb0 : b = origin
      · subst hb0
        exact ⟨halfPlaneSeg haH le_rfl, halfPlaneSeg_injective haH le_rfl hab,
          halfPlaneSeg_inter_y_zero_subsingleton haH le_rfl⟩
      · exact exists_good_path_H_to_C haH hbC ha0 hb0
  · by_cases hb0 : b = origin
    · subst hb0
      obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle haC
      have h0 : circleParam 0 = origin := by ext <;> simp [circleParam, origin]
      have hθne : θ ≠ 0 := fun h ↦ hab (by rw [h, h0])
      refine ⟨(circleArc θ 0).cast rfl h0.symm, ?_, fun hz ↦ ?_⟩
      · intro s t hst
        exact circleArc_injective hθ ⟨le_rfl, by positivity⟩ hθne hst
      · exact (zPt_notMem_range_circleArc θ 0 hz).elim
    · by_cases ha0 : a = origin
      · subst ha0
        exact ⟨halfPlaneSeg le_rfl hbH, halfPlaneSeg_injective le_rfl hbH hab,
          halfPlaneSeg_inter_y_zero_subsingleton le_rfl hbH⟩
      · obtain ⟨q, hqinj, hqsub⟩ := exists_good_path_H_to_C hbH haC hb0 ha0
        have hrange : range q.symm = range q := by
          ext x
          exact ⟨fun ⟨u, hu⟩ ↦ ⟨unitInterval.symm u, hu⟩,
            fun ⟨u, hu⟩ ↦ ⟨unitInterval.symm u, by simpa [Path.symm_apply] using hu⟩⟩
        refine ⟨q.symm, fun s t hst ↦ unitInterval.symm_bijective.injective (hqinj hst),
          fun hz ↦ ?_⟩
        rw [hrange] at hz ⊢
        exact hqsub hz
  · obtain ⟨θ₁, hθ₁, rfl⟩ := exists_angle_of_circle haC
    obtain ⟨θ₂, hθ₂, rfl⟩ := exists_angle_of_circle hbC
    have hne : θ₁ ≠ θ₂ := fun h ↦ hab (congrArg circleParam h)
    exact ⟨circleArc θ₁ θ₂, circleArc_injective hθ₁ hθ₂ hne,
      fun hz ↦ (zPt_notMem_range_circleArc θ₁ θ₂ hz).elim⟩

/-! ### Circle inclusion and retraction -/

/-- Continuous inclusion `Circle → CircleHalfPlane` sending `w ↦ (w.im, w.re - 1)`. -/
def circleIncl : C(Circle, CircleHalfPlane) where
  toFun w := ⟨((w : ℂ).im, (w : ℂ).re - 1), Or.inr (by
    have h := Circle.normSq_coe w
    rw [Complex.normSq_apply] at h
    nlinarith)⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · exact Complex.continuous_im.comp continuous_subtypeVal
    · exact (Complex.continuous_re.comp continuous_subtypeVal).sub continuous_const

/-- Underlying map of the retraction `CircleHalfPlane → Circle`. -/
def circleRetractFun (p : CircleHalfPlane) : Circle :=
  if h : 0 ≤ p.val.2 then 1
  else ⟨⟨p.val.2 + 1, p.val.1⟩, mem_sphere_zero_iff_norm.mpr (by
    rw [Complex.norm_def, Complex.normSq_apply]
    have hC : p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1 := p.property.resolve_left h
    have : (p.val.2 + 1) * (p.val.2 + 1) + p.val.1 * p.val.1 = 1 := by nlinarith
    simp [this])⟩

theorem circleRetractFun_of_nonneg {p : CircleHalfPlane} (h : 0 ≤ p.val.2) :
    circleRetractFun p = 1 := by
  simp [circleRetractFun, h]

theorem circleRetractFun_coe_of_circle {p : CircleHalfPlane}
    (hC : p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1) :
    (circleRetractFun p : ℂ) = ⟨p.val.2 + 1, p.val.1⟩ := by
  by_cases h : 0 ≤ p.val.2
  · rw [circleRetractFun_of_nonneg h]
    have h0 := eq_origin_of_halfPlane_and_circle h hC
    have hx : p.val.1 = 0 := congrArg (fun q : CircleHalfPlane ↦ q.val.1) h0
    have hy : p.val.2 = 0 := congrArg (fun q : CircleHalfPlane ↦ q.val.2) h0
    apply Complex.ext <;> simp [hx, hy]
  · simp [circleRetractFun, h]

/-- Continuous retraction `CircleHalfPlane → Circle` collapsing the upper half-plane to `1`. -/
def circleRetract : C(CircleHalfPlane, Circle) where
  toFun := circleRetractFun
  continuous_toFun := by
    let F₁ : Set CircleHalfPlane := {p | 0 ≤ p.val.2}
    let F₂ : Set CircleHalfPlane := {p | p.val.1 ^ 2 + (p.val.2 + 1) ^ 2 = 1}
    have hF₁ : IsClosed F₁ :=
      isClosed_le continuous_const (continuous_snd.comp continuous_subtypeVal)
    have hF₂ : IsClosed F₂ := isClosed_eq
      (((continuous_fst.comp continuous_subtypeVal).pow 2).add
        (((continuous_snd.comp continuous_subtypeVal).add continuous_const).pow 2))
      continuous_const
    have hcov : F₁ ∪ F₂ = univ := by
      ext p; simp only [F₁, F₂, mem_union, Set.mem_ofPred_eq, mem_univ, iff_true]; exact p.property
    rw [← continuousOn_univ, ← hcov]
    refine ContinuousOn.union_of_isClosed ?_ ?_ hF₁ hF₂
    · exact (continuousOn_const (c := (1 : Circle))).congr fun p hp ↦
        circleRetractFun_of_nonneg hp
    · have hcontC : Continuous (fun p : CircleHalfPlane ↦ (⟨p.val.2 + 1, p.val.1⟩ : ℂ)) :=
        Complex.equivRealProdCLM.symm.continuous.comp (Continuous.prodMk
          ((continuous_snd.comp continuous_subtypeVal).add continuous_const)
          (continuous_fst.comp continuous_subtypeVal))
      have hcontF₂ : ContinuousOn (fun p : CircleHalfPlane ↦ (circleRetractFun p : ℂ)) F₂ :=
        hcontC.continuousOn.congr fun p hp ↦ circleRetractFun_coe_of_circle hp
      exact continuousOn_iff_continuous_domRestrict.mpr
        (Continuous.subtype_mk (continuousOn_iff_continuous_domRestrict.mp hcontF₂) _)

theorem circleRetract_comp_circleIncl :
    circleRetract.comp circleIncl = ContinuousMap.id Circle := by
  ext w
  change (circleRetractFun (circleIncl w) : ℂ) = (w : ℂ)
  have hC : (circleIncl w).val.1 ^ 2 + ((circleIncl w).val.2 + 1) ^ 2 = 1 := by
    have h := Circle.normSq_coe w
    rw [Complex.normSq_apply] at h
    dsimp [circleIncl]
    nlinarith
  rw [circleRetractFun_coe_of_circle hC]
  apply Complex.ext <;> simp [circleIncl]

/-- `circleRetract` remains continuous on `ClusterSpace data` whenever `d`, `z`, and `B` lie in
the upper half-plane `{y ≥ 0}`. -/
theorem continuous_circleRetract_cluster (data : ClusterData CircleHalfPlane)
    (hdH : ∀ n, 0 ≤ (data.d n).val.2) (hzH : 0 ≤ data.z.val.2)
    (hBH : ∀ b ∈ data.B, 0 ≤ b.val.2) :
    Continuous (fun x : ClusterSpace data ↦ circleRetract x.val) := by
  rw [continuous_def]
  intro V hV
  rw [ClusterSpace.isOpen_iff]
  have hpre : ClusterSpace.mk (data := data) ⁻¹'
      ((fun x : ClusterSpace data ↦ circleRetract x.val) ⁻¹' V) = circleRetract ⁻¹' V := rfl
  rw [hpre]
  refine ⟨hV.preimage circleRetract.continuous, ?_, ?_⟩
  · rintro ⟨x, hxV, ⟨n, rfl⟩⟩
    have h1V : (1 : Circle) ∈ V := by
      have : circleRetract (data.d n) = 1 := circleRetractFun_of_nonneg (hdH n)
      rwa [← this]
    have hsub : range data.d \ (circleRetract ⁻¹' V) = ∅ := by
      ext u
      simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
      rintro ⟨m, rfl⟩
      have : circleRetract (data.d m) = 1 := circleRetractFun_of_nonneg (hdH m)
      rwa [this]
    rw [hsub]; exact finite_empty
  · intro hzV
    have h1V : (1 : Circle) ∈ V := by
      have : circleRetract data.z = 1 := circleRetractFun_of_nonneg hzH
      rwa [← this]
    have hsub : data.B \ (circleRetract ⁻¹' V) = ∅ := by
      ext b
      simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
      intro hbB
      have : circleRetract b = 1 := circleRetractFun_of_nonneg (hBH b hbB)
      rwa [this]
    rw [hsub]; exact finite_empty

/-- `ClusterSpace data` has `¬TrivialFirstHomologySpace` whenever `d`, `z`, and `B` lie in the
upper half-plane `{y ≥ 0}`. -/
theorem not_trivialFirstHomologySpace_cluster (data : ClusterData CircleHalfPlane)
    (hdH : ∀ n, 0 ≤ (data.d n).val.2) (hzH : 0 ≤ data.z.val.2)
    (hBH : ∀ b ∈ data.B, 0 ≤ b.val.2) :
    ¬TrivialFirstHomologySpace (ClusterSpace data) := by
  let i : C(Circle, ClusterSpace data) :=
    ⟨ClusterSpace.mk ∘ circleIncl, ClusterSpace.continuous_mk.comp circleIncl.continuous⟩
  let r : C(ClusterSpace data, Circle) :=
    ⟨fun x ↦ circleRetract x.val, continuous_circleRetract_cluster data hdH hzH hBH⟩
  refine not_trivialFirstHomology_of_retract_circle i r ?_
  ext w
  exact congrArg Subtype.val
    (congrFun (congrArg DFunLike.coe circleRetract_comp_circleIncl) w)

end CircleHalfPlane

/-! ### The space `Y_D(S¹)` (`circle-half-plane-cluster-sequence`) -/

/-- `ClusterData` for `Y_D(S¹)`: cofinite cluster on `D = {(0, n + 2)}` and no absorbing point. -/
def clusterData : ClusterData CircleHalfPlane where
  d := CircleHalfPlane.dPt
  z := CircleHalfPlane.zPt
  B := ∅
  hdSep := CircleHalfPlane.hdSep
  hzSep := CircleHalfPlane.hzSep
  hBClosed := isClosed_empty
  hzNotMemB := notMem_empty _
  hBSep := fun _ _ h ↦ h.elim
  hdNotIsolated := CircleHalfPlane.hdNotIsolated

/-- The space `Y_D(S¹)`: circle wedge half-plane with a cofinite-cluster sequence `D`. -/
abbrev Space : Type := ClusterSpace clusterData

namespace Space

/-- `Y_D(S¹)` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨ClusterSpace.mk CircleHalfPlane.origin⟩

/-- `Y_D(S¹)` is connected by embedded arcs. -/
theorem embeddedArcConnected : ArcConnectedSpace Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.val ≠ y.val := fun h ↦ hxy (ClusterSpace.ext h)
  obtain ⟨p, hinj, _⟩ := CircleHalfPlane.exists_good_path x.val y.val hne
  refine ⟨p.map ClusterSpace.continuous_mk,
    ClusterSpace.isEmbedding_of_path p hinj (fun _ ↦ by
      change (range p ∩ ∅).Finite
      simp)⟩

/-- `Y_D(S¹)` is semiregular. -/
theorem semiregularSpace : SemiregularSpace Space :=
  ClusterSpace.semiregularSpace clusterData (Or.inl rfl) (Or.inl rfl)

/-- `Y_D(S¹)` is not weak Hausdorff. -/
theorem not_weakHausdorffSpace : ¬WeakHausdorffSpace Space :=
  ClusterSpace.not_weakHausdorffSpace clusterData

/-- `Y_D(S¹)` is not k₂-Hausdorff. -/
theorem not_kTwoHausdorff : ¬CompactTests.KTwoHausdorff Space :=
  ClusterSpace.not_kTwoHausdorff clusterData

/-- `Y_D(S¹)` is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬LocallyHausdorffSpace Space :=
  ClusterSpace.not_locallyHausdorffSpace clusterData

/-- `Y_D(S¹)` is not sober. -/
theorem not_soberSpace : ¬SoberSpace Space :=
  ClusterSpace.not_soberSpace clusterData

/-- `Y_D(S¹)` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space :=
  ClusterSpace.not_firstCountableTopology clusterData

/-- `Y_D(S¹)` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace Space :=
  ClusterSpace.not_homogeneousSpace clusterData (g := CircleHalfPlane.southPole)
    (by
      rintro ⟨n, hn⟩
      have hy : ((n : ℝ) + 2) = -2 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) hn
      linarith [Nat.cast_nonneg (α := ℝ) n])
    (by
      intro h
      have hy : (-2 : ℝ) = 1 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) h
      norm_num at hy)

/-- `Y_D(S¹)` does not have trivial first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace Space :=
  CircleHalfPlane.not_trivialFirstHomologySpace_cluster clusterData
    (fun n ↦ by dsimp [clusterData, CircleHalfPlane.dPt]; positivity)
    (by dsimp [clusterData, CircleHalfPlane.zPt]; norm_num)
    (fun _ h ↦ h.elim)

end Space

end TopologyByExample.CircleHalfPlaneCluster

end
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint
section _Consolidated_003

/-!
# Circle wedge half-plane with a cluster sequence and absorbing segment point (`Y_{D,z}(S¹)`)

On the metric wedge `E = S¹ ∪ H ⊆ ℝ × ℝ`, the space `Y_{D,z}(S¹)` equips `E` with the
cofinite-cluster condition on `D = {(0, n + 2) | n : ℕ}` together with the absorbing-point
condition at `z = (3/2, 1)` over the boundary segment `B = [1, 2] × {0}`: a metric-open set `U`
is open iff whenever `U` meets `D` it contains all but finitely many points of `D`, and whenever
`z ∈ U` it contains all but finitely many points of `B`.

## Main definitions

* `TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.segmentB`:
  the boundary segment `[1, 2] × {0}`.
* `TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.clusterData`:
  `ClusterData` for `Y_{D,z}(S¹)`.
* `TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space`:
  the space `Y_{D,z}(S¹)`.

## Main statements

* `Space.instNonempty`, `Space.embeddedArcConnected`, `Space.semiregularSpace`,
  `Space.not_weakHausdorffSpace`, `Space.not_kTwoHausdorff`,
  `Space.not_locallyHausdorffSpace`, `Space.not_soberSpace`,
  `Space.not_homogeneousSpace`, `Space.not_gdelta_points`,
  `Space.not_trivialFirstHomologySpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.ClusterSequence
open TopologyByExample.CircleHalfPlaneCluster

namespace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint

/-- The boundary segment `B = [1, 2] × {0}` in `CircleHalfPlane`. -/
def segmentB : Set CircleHalfPlane :=
  {p : CircleHalfPlane | p.val.1 ∈ Icc (1 : ℝ) 2 ∧ p.val.2 = 0}

theorem isClosed_segmentB : IsClosed segmentB :=
  (isClosed_Icc.preimage (continuous_fst.comp continuous_subtypeVal)).inter
    (isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const)

theorem zPt_notMem_segmentB : CircleHalfPlane.zPt ∉ segmentB := by
  intro h
  have hy : (1 : ℝ) = 0 := h.2
  norm_num at hy

theorem hBSep (n : ℕ) (b : CircleHalfPlane) (hb : b ∈ segmentB) :
    1 ≤ dist (CircleHalfPlane.dPt n) b := by
  change 1 ≤ dist ((0 : ℝ), (n : ℝ) + 2) b.val
  rw [Prod.dist_eq]
  refine le_trans ?_ (le_max_right _ _)
  rw [Real.dist_eq, hb.2, sub_zero, abs_of_pos (by positivity)]
  linarith [Nat.cast_nonneg (α := ℝ) n]

/-- `ClusterData` for `Y_{D,z}(S¹)`. -/
def clusterData : ClusterData CircleHalfPlane where
  d := CircleHalfPlane.dPt
  z := CircleHalfPlane.zPt
  B := segmentB
  hdSep := CircleHalfPlane.hdSep
  hzSep := CircleHalfPlane.hzSep
  hBClosed := isClosed_segmentB
  hzNotMemB := zPt_notMem_segmentB
  hBSep := hBSep
  hdNotIsolated := CircleHalfPlane.hdNotIsolated

/-- The space `Y_{D,z}(S¹)`. -/
abbrev Space : Type := ClusterSpace clusterData

namespace Space

/-- `Y_{D,z}(S¹)` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨ClusterSpace.mk CircleHalfPlane.origin⟩

/-- `Y_{D,z}(S¹)` is connected by embedded arcs. -/
theorem embeddedArcConnected : ArcConnectedSpace Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.val ≠ y.val := fun h ↦ hxy (ClusterSpace.ext h)
  obtain ⟨p, hinj, hsub⟩ := CircleHalfPlane.exists_good_path x.val y.val hne
  refine ⟨p.map ClusterSpace.continuous_mk,
    ClusterSpace.isEmbedding_of_path p hinj (fun hz ↦ ?_)⟩
  exact (hsub hz).finite.subset (fun q ⟨hq1, hq2⟩ ↦ ⟨hq1, hq2.2⟩)

/-- `segmentB` is uncountable. -/
private theorem not_countable_segmentB : ¬segmentB.Countable := by
  intro hcnt
  let f : ℝ → CircleHalfPlane := fun x ↦ ⟨(x, 0), Or.inl le_rfl⟩
  have hf_inj : Function.Injective f := fun _ _ h ↦
    congrArg (fun p : CircleHalfPlane ↦ p.val.1) h
  have hsub : f '' Icc (1 : ℝ) 2 ⊆ segmentB := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, rfl⟩
  have hcntIcc : (Icc (1 : ℝ) 2).Countable :=
    ((hcnt.mono hsub).preimage hf_inj).mono (subset_preimage_image f _)
  have hcard : Cardinal.mk (Icc (1 : ℝ) 2) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr hcntIcc
  rw [Cardinal.mk_Icc_real (by norm_num : (1 : ℝ) < 2)] at hcard
  exact not_lt_of_ge hcard Cardinal.aleph0_lt_continuum

/-- `Y_{D,z}(S¹)` does not have `G_δ` points (at `z`). -/
theorem not_gdelta_points : ¬∀ x : Space, IsGδ ({x} : Set Space) :=
  ClusterSpace.not_gdelta_points clusterData not_countable_segmentB

/-- Every closed ball of radius `1/4` misses infinitely many points of `segmentB`. -/
private theorem segmentB_sdiff_closedBall_infinite (x : CircleHalfPlane) :
    ∃ r > 0, (segmentB \ Metric.closedBall x r).Infinite := by
  refine ⟨1 / 4, by norm_num, ?_⟩
  let f : ℝ → CircleHalfPlane := fun t ↦ ⟨(t, 0), Or.inl le_rfl⟩
  have hf_inj : Function.Injective f := fun _ _ h ↦
    congrArg (fun p : CircleHalfPlane ↦ p.val.1) h
  by_cases hx : x.val.1 ≤ 3 / 2
  · refine ((Set.Ioo_infinite (by norm_num : (7 / 4 : ℝ) < 2)).image hf_inj.injOn).mono ?_
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨⟨⟨by linarith [ht.1], ht.2.le⟩, rfl⟩, fun hmem ↦ ?_⟩
    rw [Metric.mem_closedBall] at hmem
    have h1 : |t - x.val.1| ≤ 1 / 4 := by
      have hprod : max |t - x.val.1| |(0 : ℝ) - x.val.2| ≤ 1 / 4 := by
        simpa [f, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq] using hmem
      exact le_trans (le_max_left _ _) hprod
    rw [abs_of_pos (by linarith [ht.1])] at h1
    linarith [ht.1]
  · push Not at hx
    refine ((Set.Ioo_infinite (by norm_num : (1 : ℝ) < 5 / 4)).image hf_inj.injOn).mono ?_
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨⟨⟨ht.1.le, by linarith [ht.2]⟩, rfl⟩, fun hmem ↦ ?_⟩
    rw [Metric.mem_closedBall] at hmem
    have h1 : |t - x.val.1| ≤ 1 / 4 := by
      have hprod : max |t - x.val.1| |(0 : ℝ) - x.val.2| ≤ 1 / 4 := by
        simpa [f, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq] using hmem
      exact le_trans (le_max_left _ _) hprod
    rw [abs_of_neg (by linarith [ht.2])] at h1
    linarith [ht.2]

/-- Regular-open neighbourhood inside `W` at the absorbing point `z`. -/
private theorem semiregular_at_z (W : Set Space) (hWopen : IsOpen W)
    (hzW : ClusterSpace.mk (data := clusterData) CircleHalfPlane.zPt ∈ W) :
    ∃ V : Set Space, IsOpen V ∧
      ClusterSpace.mk (data := clusterData) CircleHalfPlane.zPt ∈ V ∧
      interior (closure V) ⊆ W := by
  let W₀ : Set CircleHalfPlane := ClusterSpace.mk (data := clusterData) ⁻¹' W
  by_cases hWuniv : W₀ = univ
  · refine ⟨univ, isOpen_univ, trivial, fun y _ ↦ ?_⟩
    have : y.val ∈ W₀ := hWuniv ▸ trivial
    exact this
  have hWcompl_ne : W₀ᶜ.Nonempty := nonempty_compl.mpr hWuniv
  have hWcompl_cl : IsClosed W₀ᶜ := hWopen.1.isClosed_compl
  obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hWopen.1 CircleHalfPlane.zPt hzW
  let rz : ℝ := min (r₀ / 2) (1 / 8)
  have hrz_pos : 0 < rz := lt_min (by linarith) (by norm_num)
  have hrz_lt : rz < 1 / 4 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hrz_sub : Metric.closedBall CircleHalfPlane.zPt rz ⊆ W₀ :=
    (Metric.closedBall_subset_ball (lt_of_le_of_lt (min_le_left _ _) (by linarith))).trans hr₀sub
  let r : CircleHalfPlane → ℝ := fun b ↦ min (1 / 4) (Metric.infDist b W₀ᶜ / 2)
  have hr_pos : ∀ b ∈ segmentB ∩ W₀, 0 < r b := by
    intro b ⟨_, hbW⟩
    have hpos : 0 < Metric.infDist b W₀ᶜ :=
      (hWcompl_cl.notMem_iff_infDist_pos hWcompl_ne).mp (not_not.mpr hbW)
    exact lt_min (by norm_num) (by linarith)
  let V₀ : Set CircleHalfPlane :=
    Metric.ball CircleHalfPlane.zPt rz ∪ ⋃ b ∈ segmentB ∩ W₀, Metric.ball b (r b)
  have hV₀open : IsOpen V₀ :=
    Metric.isOpen_ball.union (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball)
  have hV₀_far_D : ∀ n : ℕ, ∀ v ∈ V₀, 1 / 2 ≤ dist (CircleHalfPlane.dPt n) v := by
    intro n v hv
    rcases hv with hvz | hvB
    · have h1 := CircleHalfPlane.hzSep n
      have h2 : dist v CircleHalfPlane.zPt < 1 / 4 := lt_trans (Metric.mem_ball.mp hvz) hrz_lt
      have htri : dist CircleHalfPlane.zPt (CircleHalfPlane.dPt n) ≤
          dist CircleHalfPlane.zPt v + dist v (CircleHalfPlane.dPt n) := dist_triangle _ _ _
      rw [dist_comm CircleHalfPlane.zPt v, dist_comm v (CircleHalfPlane.dPt n)] at htri
      linarith
    · obtain ⟨b, ⟨hbB, _⟩, hvb⟩ := mem_iUnion₂.mp hvB
      have h1 := hBSep n b hbB
      have h2 : dist v b < 1 / 4 := lt_of_lt_of_le (Metric.mem_ball.mp hvb) (min_le_left _ _)
      have htri : dist (CircleHalfPlane.dPt n) b ≤
          dist (CircleHalfPlane.dPt n) v + dist v b := dist_triangle _ _ _
      linarith
  have hVopen : IsOpen (ClusterSpace.mk (data := clusterData) '' V₀) := by
    refine ClusterSpace.isOpen_image_mk hV₀open ?_ ?_
    · rintro ⟨u, huV, ⟨n, rfl⟩⟩
      have := hV₀_far_D n (CircleHalfPlane.dPt n) huV
      rw [dist_self] at this; linarith
    · intro _
      have hfinW : (segmentB \ W₀).Finite := hWopen.2.2 hzW
      refine hfinW.subset ?_
      intro b ⟨hbB, hbNotV⟩
      refine ⟨hbB, fun hbW ↦ hbNotV ?_⟩
      exact Or.inr (mem_iUnion₂.mpr ⟨b, ⟨hbB, hbW⟩, Metric.mem_ball_self (hr_pos b ⟨hbB, hbW⟩)⟩)
  -- `closure V₀` (metric closure) is closed in `Space`.
  have hclV₀_closed : IsClosed (ClusterSpace.mk (data := clusterData) '' closure V₀) := by
    rw [← isOpen_compl_iff]
    have hcompl : (ClusterSpace.mk (data := clusterData) '' closure V₀)ᶜ =
        ClusterSpace.mk '' (closure V₀)ᶜ := by
      ext ⟨u⟩; simp
    rw [hcompl]
    refine ClusterSpace.isOpen_image_mk isClosed_closure.isOpen_compl ?_ ?_
    · intro _
      have : range clusterData.d \ (closure V₀)ᶜ = ∅ := by
        ext u
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
        rintro ⟨n, rfl⟩ hcl
        rw [Metric.mem_closure_iff] at hcl
        obtain ⟨v, hvV, hdv⟩ := hcl (1 / 2) (by norm_num)
        have hfar : 1 / 2 ≤ dist (clusterData.d n) v := hV₀_far_D n v hvV
        linarith
      rw [this]; exact finite_empty
    · intro hz
      exact (hz (subset_closure (Or.inl (Metric.mem_ball_self hrz_pos)))).elim
  have hcl_sub : closure (ClusterSpace.mk (data := clusterData) '' V₀) ⊆
      ClusterSpace.mk '' closure V₀ :=
    closure_minimal (by rintro _ ⟨u, hu, rfl⟩; exact ⟨u, subset_closure hu, rfl⟩) hclV₀_closed
  refine ⟨ClusterSpace.mk '' V₀, hVopen,
    ⟨CircleHalfPlane.zPt, Or.inl (Metric.mem_ball_self hrz_pos), rfl⟩, fun y hy ↦ ?_⟩
  obtain ⟨u, huCl, rfl⟩ := hcl_sub (interior_subset hy)
  by_contra huNotW
  have huNotZ : u ∉ Metric.closedBall CircleHalfPlane.zPt rz := fun h ↦ huNotW (hrz_sub h)
  -- Show `u ∈ segmentB`.
  have huB : u ∈ segmentB := by
    rw [← isClosed_segmentB.closure_eq, Metric.mem_closure_iff]
    intro ε hε
    have hposZ : 0 < dist u CircleHalfPlane.zPt - rz := by
      have : rz < dist u CircleHalfPlane.zPt := by
        simpa [Metric.mem_closedBall] using huNotZ
      linarith
    rw [Metric.mem_closure_iff] at huCl
    obtain ⟨v, hvV, huv⟩ := huCl (min (ε / 2) (dist u CircleHalfPlane.zPt - rz))
      (lt_min (by linarith) hposZ)
    rcases hvV with hvz | hvB
    · have htri : dist u CircleHalfPlane.zPt ≤ dist u v + dist v CircleHalfPlane.zPt :=
        dist_triangle _ _ _
      have h1 : dist u v < dist u CircleHalfPlane.zPt - rz :=
        lt_of_lt_of_le huv (min_le_right _ _)
      have h2 : dist v CircleHalfPlane.zPt < rz := Metric.mem_ball.mp hvz
      linarith
    · obtain ⟨b, ⟨hbB, _⟩, hvb⟩ := mem_iUnion₂.mp hvB
      have hinf : Metric.infDist b W₀ᶜ ≤ dist b u := Metric.infDist_le_dist_of_mem huNotW
      have hrb : dist v b < dist b u / 2 :=
        lt_of_lt_of_le (Metric.mem_ball.mp hvb) (le_trans (min_le_right _ _) (by linarith))
      have htri : dist b u ≤ dist b v + dist v u := dist_triangle _ _ _
      rw [dist_comm b v, dist_comm v u] at htri
      have h1 : dist u v < ε / 2 := lt_of_lt_of_le huv (min_le_left _ _)
      refine ⟨b, hbB, ?_⟩
      rw [dist_comm]; linarith
  -- Since `mk u ∈ interior (closure V)`, a small metric ball around `u` lies in `closure V₀`.
  have hIntOpen : IsOpen (interior (closure
      (ClusterSpace.mk (data := clusterData) '' V₀))) := isOpen_interior
  obtain ⟨ε₀, hε₀pos, hε₀sub⟩ := Metric.isOpen_iff.mp hIntOpen.1 u hy
  let ε : ℝ := min ε₀ (1 / 4)
  have hεpos : 0 < ε := lt_min hε₀pos (by norm_num)
  have hε4 : ε ≤ 1 / 4 := min_le_right _ _
  let q : CircleHalfPlane := ⟨(u.val.1, ε / 2), Or.inl (by positivity)⟩
  have hqu : dist q u < ε₀ := by
    change dist ((u.val.1, ε / 2) : ℝ × ℝ) u.val < ε₀
    rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq, huB.2, sub_zero]
    dsimp only
    rw [abs_of_pos (by positivity)]
    exact lt_of_lt_of_le (by linarith : ε / 2 < ε) (min_le_left ε₀ (1 / 4))
  have hqCl : q ∈ closure V₀ := by
    have := hcl_sub (interior_subset (hε₀sub hqu))
    obtain ⟨w, hwCl, hwq⟩ := this
    have hEq : w = q := congrArg ClusterSpace.val hwq
    exact hEq ▸ hwCl
  rw [Metric.mem_closure_iff] at hqCl
  obtain ⟨v, hvV, hqv⟩ := hqCl (ε / 4) (by linarith)
  rcases hvV with hvz | hvB
  · have hqz : dist q CircleHalfPlane.zPt ≥ 1 - ε / 2 := by
      change 1 - ε / 2 ≤ dist ((u.val.1, ε / 2) : ℝ × ℝ) ((3 / 2 : ℝ), (1 : ℝ))
      rw [Prod.dist_eq]
      refine le_trans ?_ (le_max_right _ _)
      rw [Real.dist_eq, abs_of_neg (by linarith)]
      linarith
    have htri : dist q CircleHalfPlane.zPt ≤ dist q v + dist v CircleHalfPlane.zPt :=
      dist_triangle _ _ _
    have hvz' : dist v CircleHalfPlane.zPt < 1 / 4 := lt_trans (Metric.mem_ball.mp hvz) hrz_lt
    linarith
  · obtain ⟨b, ⟨hbB, _⟩, hvb⟩ := mem_iUnion₂.mp hvB
    have hinf : Metric.infDist b W₀ᶜ ≤ dist b u := Metric.infDist_le_dist_of_mem huNotW
    have hbu : dist b u = |b.val.1 - u.val.1| := by
      change dist b.val u.val = |b.val.1 - u.val.1|
      rw [Prod.dist_eq, hbB.2, huB.2, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
    have hrb : dist v b < |b.val.1 - u.val.1| / 2 := by
      have := lt_of_lt_of_le (Metric.mem_ball.mp hvb) (min_le_right _ _)
      linarith
    have hqb : dist q b = max |u.val.1 - b.val.1| (ε / 2) := by
      change dist ((u.val.1, ε / 2) : ℝ × ℝ) b.val = _
      rw [Prod.dist_eq]
      dsimp only
      rw [hbB.2, Real.dist_eq, Real.dist_eq, sub_zero, abs_of_pos (by linarith : 0 < ε / 2)]
    have htri : dist q b ≤ dist q v + dist v b := dist_triangle _ _ _
    rw [abs_sub_comm u.val.1 b.val.1] at hqb
    rcases le_total |b.val.1 - u.val.1| (ε / 2) with hle | hge
    · rw [hqb, max_eq_right hle] at htri
      linarith
    · rw [hqb, max_eq_left hge] at htri
      linarith

/-- `Y_{D,z}(S¹)` is semiregular. -/
theorem semiregularSpace : SemiregularSpace Space :=
  ClusterSpace.semiregularSpace clusterData
    (Or.inr segmentB_sdiff_closedBall_infinite)
    (Or.inr semiregular_at_z)

/-- `Y_{D,z}(S¹)` is not weak Hausdorff. -/
theorem not_weakHausdorffSpace : ¬WeakHausdorffSpace Space :=
  ClusterSpace.not_weakHausdorffSpace clusterData

/-- `Y_{D,z}(S¹)` is not k₂-Hausdorff. -/
theorem not_kTwoHausdorff : ¬CompactTests.KTwoHausdorff Space :=
  ClusterSpace.not_kTwoHausdorff clusterData

/-- `Y_{D,z}(S¹)` is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬LocallyHausdorffSpace Space :=
  ClusterSpace.not_locallyHausdorffSpace clusterData

/-- `Y_{D,z}(S¹)` is not sober. -/
theorem not_soberSpace : ¬SoberSpace Space :=
  ClusterSpace.not_soberSpace clusterData

/-- `Y_{D,z}(S¹)` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace Space :=
  ClusterSpace.not_homogeneousSpace clusterData (g := CircleHalfPlane.southPole)
    (by
      rintro ⟨n, hn⟩
      have hy : ((n : ℝ) + 2) = -2 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) hn
      linarith [Nat.cast_nonneg (α := ℝ) n])
    (by
      intro h
      have hy : (-2 : ℝ) = 1 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) h
      norm_num at hy)

/-- `Y_{D,z}(S¹)` does not have trivial first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace Space :=
  CircleHalfPlane.not_trivialFirstHomologySpace_cluster clusterData
    (fun n ↦ by dsimp [clusterData, CircleHalfPlane.dPt]; positivity)
    (by dsimp [clusterData, CircleHalfPlane.zPt]; norm_num)
    (fun _ hb ↦ by rw [hb.2])

end Space

end TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint

end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CircleLineHalfPlaneClusterSequence
section _Consolidated_004

/-!
# Circle-line wedge half-plane with a cofinite-cluster sequence (`Y_D(G_∞)`)

Let `G_∞ ⊆ ℝ³` be the `z`-axis `L = {(0, 0, t) | t ∈ ℝ}` with a circle of radius `1/4`
`C_n = {(0, y, t) | (y + 1/4)² + (t - n)² = (1/4)²}` tangent at `(0, 0, n)` for each `n : ℤ`,
and let `H = {(x, y, 0) | y ≥ 0}` be the closed upper half-plane in the `xy`-plane, meeting
`G_∞` only at the origin `(0, 0, 0)`. The space `Y_D(G_∞)` equips `E = G_∞ ∪ H` with the
cofinite-cluster topology on the closed discrete sequence `D = {(0, n + 2, 0) | n : ℕ}`.

## Main definitions

* `TopologyByExample.CircleLineHalfPlaneCluster.CircleLineHalfPlane`:
  the metric wedge `G_∞ ∪ H ⊆ ℝ³`.
* `TopologyByExample.CircleLineHalfPlaneCluster.clusterData`: `ClusterData` for `Y_D(G_∞)`.
* `TopologyByExample.CircleLineHalfPlaneCluster.Space`: the space `Y_D(G_∞)`.

## Main statements

* `Space.instNonempty`, `Space.embeddedArcConnected`, `Space.semiregularSpace`,
  `Space.not_weakHausdorffSpace`, `Space.not_kTwoHausdorff`,
  `Space.not_locallyHausdorffSpace`, `Space.not_soberSpace`,
  `Space.not_homogeneousSpace`, `Space.not_finitelyGeneratedHomologySpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.ClusterSequence

namespace TopologyByExample.CircleLineHalfPlaneCluster

/-- The metric wedge `G_∞ ∪ H` embedded in `ℝ × ℝ × ℝ`. -/
abbrev CircleLineHalfPlane : Type :=
  {p : ℝ × ℝ × ℝ //
    (0 ≤ p.2.1 ∧ p.2.2 = 0) ∨
    (p.1 = 0 ∧ p.2.1 = 0) ∨
    (p.1 = 0 ∧ ∃ n : ℤ, (p.2.1 + 1 / 4) ^ 2 + (p.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2)}

namespace CircleLineHalfPlane

/-- The wedge point `(0, 0, 0)`. -/
def origin : CircleLineHalfPlane := ⟨(0, 0, 0), Or.inl ⟨le_rfl, rfl⟩⟩

/-- The integer point `(0, 0, n)` on the line `L`. -/
def intPt (n : ℤ) : CircleLineHalfPlane := ⟨(0, 0, (n : ℝ)), Or.inr (Or.inl ⟨rfl, rfl⟩)⟩

/-- A point `(0, 0, 1)` on `L` outside `H`, used to witness non-homogeneity. -/
def lineOne : CircleLineHalfPlane := intPt 1

/-- The `n`-th point `(0, n + 2, 0)` of the cluster sequence `D` in `H`. -/
def dPt (n : ℕ) : CircleLineHalfPlane := ⟨(0, (n : ℝ) + 2, 0), Or.inl ⟨by positivity, rfl⟩⟩

/-- An auxiliary point `(3/2, 1, 0)` in `H` (unused absorbing point since `B = ∅`). -/
def zPt : CircleLineHalfPlane := ⟨(3 / 2, 1, 0), Or.inl ⟨by norm_num, rfl⟩⟩

theorem hdSep (m n : ℕ) (hne : m ≠ n) : 1 ≤ dist (dPt m) (dPt n) := by
  change 1 ≤ dist ((0 : ℝ), ((m : ℝ) + 2, (0 : ℝ))) ((0 : ℝ), ((n : ℝ) + 2, (0 : ℝ)))
  rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Prod.dist_eq, dist_self,
    max_eq_left dist_nonneg, Real.dist_eq]
  have hdiff : |(m : ℝ) - (n : ℝ)| ≥ 1 := by
    rcases lt_or_gt_of_ne hne with h | h
    · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
    · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast h
      rw [abs_of_pos (by linarith)]; linarith
  have : ((m : ℝ) + 2) - ((n : ℝ) + 2) = (m : ℝ) - (n : ℝ) := by ring
  rw [this]; exact hdiff

theorem hzSep (n : ℕ) : 1 ≤ dist zPt (dPt n) := by
  change 1 ≤ dist ((3 / 2 : ℝ), ((1 : ℝ), (0 : ℝ))) ((0 : ℝ), ((n : ℝ) + 2, (0 : ℝ)))
  rw [Prod.dist_eq]
  refine le_trans ?_ (le_max_left _ _)
  rw [Real.dist_eq]
  norm_num

theorem hdNotIsolated (n : ℕ) (r : ℝ) (hr : 0 < r) :
    ∃ y ∈ Metric.ball (dPt n) r, y ≠ dPt n := by
  let y : CircleLineHalfPlane := ⟨(r / 2, (n : ℝ) + 2, 0), Or.inl ⟨by positivity, rfl⟩⟩
  refine ⟨y, ?_, ?_⟩
  · rw [Metric.mem_ball]
    change dist ((r / 2 : ℝ), ((n : ℝ) + 2, (0 : ℝ))) ((0 : ℝ), ((n : ℝ) + 2, (0 : ℝ))) < r
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq, sub_zero,
      abs_of_pos (by linarith)]
    linarith
  · intro h
    have hx : r / 2 = 0 := congrArg (fun p : CircleLineHalfPlane ↦ p.val.1) h
    linarith

/-! ### Concatenation helper and basic paths -/

/-- Concatenation of two injective paths that meet only at their junction is injective. -/
theorem pathTrans_injective {X : Type*} [TopologicalSpace X] {a b c : X}
    (p : Path a b) (q : Path b c)
    (hp : Function.Injective p) (hq : Function.Injective q)
    (hmeet : ∀ s t : unitInterval, p s = q t → s = 1 ∧ t = 0) :
    Function.Injective (p.trans q) := by
  intro s t hst
  by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
  · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
    have := hp hst
    ext; have := congrArg Subtype.val this; dsimp at this; linarith
  · push Not at ht
    simp only [Path.trans_apply, hs, not_le.mpr ht, ↓reduceDIte] at hst
    have ⟨_, h2⟩ := hmeet _ _ hst
    have : 2 * (t : ℝ) - 1 = 0 := congrArg Subtype.val h2
    linarith
  · push Not at hs
    simp only [Path.trans_apply, not_le.mpr hs, ht, ↓reduceDIte] at hst
    have ⟨_, h2⟩ := hmeet _ _ hst.symm
    have : 2 * (s : ℝ) - 1 = 0 := congrArg Subtype.val h2
    linarith
  · push Not at hs ht
    simp only [Path.trans_apply, not_le.mpr hs, not_le.mpr ht, ↓reduceDIte] at hst
    have := hq hst
    ext; have := congrArg Subtype.val this; dsimp at this; linarith

/-- Straight segment in the upper half-plane `H`. -/
def halfPlaneSeg {a b : CircleLineHalfPlane}
    (ha : 0 ≤ a.val.2.1 ∧ a.val.2.2 = 0) (hb : 0 ≤ b.val.2.1 ∧ b.val.2.2 = 0) :
    Path a b where
  toFun t :=
    ⟨((1 - (t : ℝ)) * a.val.1 + (t : ℝ) * b.val.1,
      (1 - (t : ℝ)) * a.val.2.1 + (t : ℝ) * b.val.2.1, 0),
      Or.inl ⟨add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) ha.1)
        (mul_nonneg t.property.1 hb.1), rfl⟩⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk (by fun_prop)
      (Continuous.prodMk (by fun_prop) continuous_const)) _
  source' := by ext <;> simp [ha.2]
  target' := by ext <;> simp [hb.2]

theorem halfPlaneSeg_injective {a b : CircleLineHalfPlane}
    (ha : 0 ≤ a.val.2.1 ∧ a.val.2.2 = 0) (hb : 0 ≤ b.val.2.1 ∧ b.val.2.2 = 0)
    (hab : a ≠ b) : Function.Injective (halfPlaneSeg ha hb) := by
  intro s t hst
  have hx : (1 - (s : ℝ)) * a.val.1 + (s : ℝ) * b.val.1 =
      (1 - (t : ℝ)) * a.val.1 + (t : ℝ) * b.val.1 :=
    congrArg (fun p : CircleLineHalfPlane ↦ p.val.1) hst
  have hy : (1 - (s : ℝ)) * a.val.2.1 + (s : ℝ) * b.val.2.1 =
      (1 - (t : ℝ)) * a.val.2.1 + (t : ℝ) * b.val.2.1 :=
    congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.1) hst
  ext
  by_contra hne
  have h1 : a.val.1 = b.val.1 := by
    have : ((s : ℝ) - (t : ℝ)) * (b.val.1 - a.val.1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  have h2 : a.val.2.1 = b.val.2.1 := by
    have : ((s : ℝ) - (t : ℝ)) * (b.val.2.1 - a.val.2.1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  exact hab (Subtype.ext (Prod.ext h1 (Prod.ext h2 (ha.2.trans hb.2.symm))))

/-- Straight segment along the `z`-axis `L`. -/
def lineSeg {a b : CircleLineHalfPlane}
    (ha : a.val.1 = 0 ∧ a.val.2.1 = 0) (hb : b.val.1 = 0 ∧ b.val.2.1 = 0) :
    Path a b where
  toFun t :=
    ⟨(0, 0, (1 - (t : ℝ)) * a.val.2.2 + (t : ℝ) * b.val.2.2), Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk continuous_const
      (Continuous.prodMk continuous_const (by fun_prop))) _
  source' := by ext <;> simp [ha.1, ha.2]
  target' := by ext <;> simp [hb.1, hb.2]

theorem lineSeg_injective {a b : CircleLineHalfPlane}
    (ha : a.val.1 = 0 ∧ a.val.2.1 = 0) (hb : b.val.1 = 0 ∧ b.val.2.1 = 0)
    (hab : a ≠ b) : Function.Injective (lineSeg ha hb) := by
  intro s t hst
  have hz : (1 - (s : ℝ)) * a.val.2.2 + (s : ℝ) * b.val.2.2 =
      (1 - (t : ℝ)) * a.val.2.2 + (t : ℝ) * b.val.2.2 :=
    congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.2) hst
  ext
  by_contra hne
  have h3 : a.val.2.2 = b.val.2.2 := by
    have : ((s : ℝ) - (t : ℝ)) * (b.val.2.2 - a.val.2.2) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact (hne (sub_eq_zero.mp h)).elim
    · linarith
  exact hab (Subtype.ext (Prod.ext (ha.1.trans hb.1.symm) (Prod.ext (ha.2.trans hb.2.symm) h3)))

/-- Parametrisation of the `n`-th circle `C_n` by angle `θ ↦ (0, (cos θ - 1)/4, n + sin θ / 4)`. -/
def circleParam (n : ℤ) (θ : ℝ) : CircleLineHalfPlane :=
  ⟨(0, (Real.cos θ - 1) / 4, (n : ℝ) + Real.sin θ / 4),
    Or.inr (Or.inr ⟨rfl, n, by
      have h := Real.sin_sq_add_cos_sq θ
      nlinarith⟩)⟩

theorem continuous_circleParam (n : ℤ) : Continuous (circleParam n) := by
  refine Continuous.subtype_mk (Continuous.prodMk continuous_const
    (Continuous.prodMk ((Real.continuous_cos.sub continuous_const).div_const 4)
      (continuous_const.add (Real.continuous_sin.div_const 4)))) _

theorem circleParam_zero (n : ℤ) : circleParam n 0 = intPt n := by
  ext <;> simp [circleParam, intPt]

theorem circleParam_injOn (n : ℤ) : InjOn (circleParam n) (Ico 0 (2 * Real.pi)) := by
  intro θ₁ h₁ θ₂ h₂ heq
  have hcos : Real.cos θ₁ = Real.cos θ₂ := by
    have : (Real.cos θ₁ - 1) / 4 = (Real.cos θ₂ - 1) / 4 :=
      congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.1) heq
    linarith
  have hsin : Real.sin θ₁ = Real.sin θ₂ := by
    have : (n : ℝ) + Real.sin θ₁ / 4 = (n : ℝ) + Real.sin θ₂ / 4 :=
      congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.2) heq
    linarith
  have hexp : Complex.exp (θ₁ * Complex.I) = Complex.exp (θ₂ * Complex.I) := by
    rw [Complex.exp_mul_I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
      ← Complex.ofReal_cos, ← Complex.ofReal_sin, hcos, hsin]
  rw [Complex.exp_eq_exp_iff_exists_int] at hexp
  obtain ⟨k, hk⟩ := hexp
  have hk' : θ₁ = θ₂ + k * (2 * Real.pi) := by
    have := congrArg Complex.im hk
    simp only [Complex.add_im, Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, mul_one, zero_mul, add_zero, Complex.intCast_re,
      Complex.intCast_im, Complex.re_ofNat, Complex.im_ofNat] at this
    linarith
  have hpi : 0 < 2 * Real.pi := by positivity
  have hk0 : k = 0 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have : (k : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hlt
      nlinarith [h₁.1, h₂.2]
    · have : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hgt
      nlinarith [h₁.2, h₂.1]
  subst hk0
  simpa using hk'

theorem exists_angle_of_circle {p : CircleLineHalfPlane} {n : ℤ}
    (hx : p.val.1 = 0)
    (hC : (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2) :
    ∃ θ ∈ Ico 0 (2 * Real.pi), circleParam n θ = p := by
  let w : ℂ := ⟨4 * p.val.2.1 + 1, 4 * (p.val.2.2 - (n : ℝ))⟩
  have hnorm : ‖w‖ = 1 := by
    rw [Complex.norm_def, Complex.normSq_apply]
    have : (4 * p.val.2.1 + 1) * (4 * p.val.2.1 + 1) +
        (4 * (p.val.2.2 - (n : ℝ))) * (4 * (p.val.2.2 - (n : ℝ))) = 1 := by nlinarith
    simp only [w, this, Real.sqrt_one]
  have hw_ne : w ≠ 0 := by
    intro h; rw [h, norm_zero] at hnorm; norm_num at hnorm
  have hcos : Real.cos w.arg = 4 * p.val.2.1 + 1 := by
    have := Complex.cos_arg hw_ne; rw [hnorm, div_one] at this; exact this
  have hsin : Real.sin w.arg = 4 * (p.val.2.2 - (n : ℝ)) := by
    have := Complex.sin_arg w; rw [hnorm, div_one] at this; exact this
  by_cases hnonneg : 0 ≤ w.arg
  · refine ⟨w.arg, ⟨hnonneg, lt_of_le_of_lt (Complex.arg_le_pi w) (by linarith [Real.pi_pos])⟩, ?_⟩
    ext
    · exact hx.symm
    · dsimp [circleParam]; linarith
    · dsimp [circleParam]; linarith
  · push Not at hnonneg
    refine ⟨w.arg + 2 * Real.pi, ⟨by linarith [Complex.neg_pi_lt_arg w], by linarith⟩, ?_⟩
    ext
    · exact hx.symm
    · dsimp [circleParam]; rw [Real.cos_add_two_pi]; linarith
    · dsimp [circleParam]; rw [Real.sin_add_two_pi]; linarith

/-- Injective arc along the `n`-th circle `C_n`. -/
def circleArc (n : ℤ) (θ₁ θ₂ : ℝ) : Path (circleParam n θ₁) (circleParam n θ₂) where
  toFun t := circleParam n ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂)
  continuous_toFun := (continuous_circleParam n).comp (by fun_prop)
  source' := by simp
  target' := by simp

theorem circleArc_injective (n : ℤ) {θ₁ θ₂ : ℝ} (h₁ : θ₁ ∈ Ico 0 (2 * Real.pi))
    (h₂ : θ₂ ∈ Ico 0 (2 * Real.pi)) (hne : θ₁ ≠ θ₂) :
    Function.Injective (circleArc n θ₁ θ₂) := by
  intro s t hst
  have hmem : ∀ u : unitInterval, (1 - (u : ℝ)) * θ₁ + (u : ℝ) * θ₂ ∈ Ico 0 (2 * Real.pi) := by
    intro u
    constructor
    · nlinarith [u.property.1, u.property.2, h₁.1, h₂.1]
    · rcases eq_or_lt_of_le u.property.1 with hu0 | hupos
      · rw [← hu0]; linarith [h₁.2]
      · nlinarith [u.property.2, h₁.2, h₂.2]
  have hangle := circleParam_injOn n (hmem s) (hmem t) hst
  have hmul : ((s : ℝ) - (t : ℝ)) * (θ₂ - θ₁) = 0 := by linarith
  ext
  rcases mul_eq_zero.mp hmul with h | h
  · exact sub_eq_zero.mp h
  · exact (hne (sub_eq_zero.mp h).symm).elim

/-- For `θ ∈ (0, 2π)`, `circleParam n θ` has strictly negative `y`-coordinate. -/
theorem circleParam_y_neg (n : ℤ) {θ : ℝ} (hθ : θ ∈ Ioo 0 (2 * Real.pi)) :
    (circleParam n θ).val.2.1 < 0 := by
  change (Real.cos θ - 1) / 4 < 0
  have hcos_lt : Real.cos θ < 1 := by
    by_contra hge; push Not at hge
    have hcos1 : Real.cos θ = 1 := le_antisymm (Real.cos_le_one _) hge
    have hsin0 : Real.sin θ = 0 := by
      have := Real.sin_sq_add_cos_sq θ
      nlinarith [sq_nonneg (Real.sin θ)]
    have heq : circleParam n θ = circleParam n 0 := by
      ext <;> simp [circleParam, hsin0, hcos1]
    have h0eq := circleParam_injOn n ⟨hθ.1.le, hθ.2⟩ ⟨le_rfl, by positivity⟩ heq
    linarith [hθ.1]
  linarith

/-! ### Injective paths between any two points of `CircleLineHalfPlane` -/

/-- Path from any point `a` of `L ∪ ⋃ C_n` to any point `b` of `L`, staying in `L ∪ C_n`
with `y ≤ 0`. -/
private theorem exists_inj_path_to_line {a b : CircleLineHalfPlane}
    (ha : (a.val.1 = 0 ∧ a.val.2.1 = 0) ∨
      (a.val.1 = 0 ∧ ∃ n : ℤ, (a.val.2.1 + 1 / 4) ^ 2 + (a.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2))
    (hb : b.val.1 = 0 ∧ b.val.2.1 = 0) (hab : a ≠ b) :
    ∃ p : Path a b, Function.Injective p ∧ ∀ t : unitInterval, (p t).val.2.1 ≤ 0 ∧
      ((p t).val.2.1 = 0 → (p t).val.1 = 0) ∧
      ((p t).val.2.1 < 0 →
        ∃ n : ℤ, (a.val.2.1 + 1 / 4) ^ 2 + (a.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2 ∧
          |(p t).val.2.2 - (n : ℝ)| ≤ 1 / 4) := by
  rcases ha with haL | ⟨hax, n, haC⟩
  · refine ⟨lineSeg haL hb, lineSeg_injective haL hb hab,
      fun t ↦ ⟨le_rfl, fun _ ↦ rfl, fun h ↦ (lt_irrefl _ h).elim⟩⟩
  · by_cases ha_int : a = intPt n
    · subst ha_int
      refine ⟨lineSeg ⟨rfl, rfl⟩ hb, lineSeg_injective ⟨rfl, rfl⟩ hb hab,
        fun t ↦ ⟨le_rfl, fun _ ↦ rfl, fun h ↦ (lt_irrefl _ h).elim⟩⟩
    · obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle hax haC
      have hθpos : 0 < θ := lt_of_le_of_ne hθ.1 (fun h ↦ ha_int (by rw [← h, circleParam_zero]))
      let p₁ : Path (circleParam n θ) (intPt n) :=
        (circleArc n θ 0).cast rfl (circleParam_zero n).symm
      have hp₁_inj : Function.Injective p₁ :=
        circleArc_injective n hθ ⟨le_rfl, by positivity⟩ hθpos.ne'
      have hp₁_y : ∀ s : unitInterval, (s : ℝ) < 1 → (p₁ s).val.2.1 < 0 := by
        intro s hs
        have hmem : (1 - (s : ℝ)) * θ + (s : ℝ) * 0 ∈ Ioo 0 (2 * Real.pi) := by
          simp only [mul_zero, add_zero]
          exact ⟨mul_pos (by linarith) hθpos, by nlinarith [s.property.1, hθ.2]⟩
        exact circleParam_y_neg n hmem
      have hp₁_z : ∀ s : unitInterval, |(p₁ s).val.2.2 - (n : ℝ)| ≤ 1 / 4 := by
        intro s
        change |((n : ℝ) + Real.sin ((1 - (s : ℝ)) * θ + (s : ℝ) * 0) / 4) - (n : ℝ)| ≤ 1 / 4
        have hsin := Real.abs_sin_le_one ((1 - (s : ℝ)) * θ + (s : ℝ) * 0)
        have : ((n : ℝ) + Real.sin ((1 - (s : ℝ)) * θ + (s : ℝ) * 0) / 4) - (n : ℝ) =
            Real.sin ((1 - (s : ℝ)) * θ + (s : ℝ) * 0) / 4 := by ring
        rw [this, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
        linarith
      by_cases hb_int : b = intPt n
      · subst hb_int
        refine ⟨p₁, hp₁_inj, fun t ↦ ⟨?_, fun _ ↦ rfl, fun _ ↦ ⟨n, haC, hp₁_z t⟩⟩⟩
        change (Real.cos ((1 - (t : ℝ)) * θ + (t : ℝ) * 0) - 1) / 4 ≤ 0
        linarith [Real.cos_le_one ((1 - (t : ℝ)) * θ + (t : ℝ) * 0)]
      · let p₂ : Path (intPt n) b := lineSeg ⟨rfl, rfl⟩ hb
        have hp₂_inj : Function.Injective p₂ := lineSeg_injective ⟨rfl, rfl⟩ hb (Ne.symm hb_int)
        refine ⟨p₁.trans p₂,
          pathTrans_injective p₁ p₂ hp₁_inj hp₂_inj (fun s t hst ↦ ?_), fun t ↦ ?_⟩
        · have hs1 : s = 1 := by
            by_contra hne
            have hlt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun h ↦ hne (Subtype.ext h))
            have hy1 := hp₁_y s hlt
            have hy2 : (p₂ t).val.2.1 = 0 := rfl
            rw [hst] at hy1; linarith
          subst hs1
          have ht0 : t = 0 := hp₂_inj (by rw [← hst, p₁.target, p₂.source])
          exact ⟨rfl, ht0⟩
        · by_cases hle : (t : ℝ) ≤ 1 / 2
          · simp only [Path.trans_apply, hle, ↓reduceDIte]
            refine ⟨?_, fun _ ↦ rfl, fun _ ↦ ⟨n, haC, hp₁_z _⟩⟩
            change (Real.cos _ - 1) / 4 ≤ 0
            linarith [Real.cos_le_one ((1 - 2 * (t : ℝ)) * θ + (2 * (t : ℝ)) * 0)]
          · simp only [Path.trans_apply, hle, ↓reduceDIte]
            exact ⟨le_rfl, fun _ ↦ rfl, fun h ↦ (lt_irrefl _ h).elim⟩

/-- Path from any point `a ∈ H \ {origin}` to any point `b ∈ G_∞` via `origin`. -/
private theorem exists_inj_path_H_to_G {a b : CircleLineHalfPlane}
    (haH : 0 ≤ a.val.2.1 ∧ a.val.2.2 = 0) (ha0 : a ≠ origin)
    (hbG : (b.val.1 = 0 ∧ b.val.2.1 = 0) ∨
      (b.val.1 = 0 ∧ ∃ n : ℤ, (b.val.2.1 + 1 / 4) ^ 2 + (b.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2)) :
    ∃ p : Path a b, Function.Injective p := by
  by_cases hb0 : b = origin
  · subst hb0
    exact ⟨halfPlaneSeg haH ⟨le_rfl, rfl⟩, halfPlaneSeg_injective haH ⟨le_rfl, rfl⟩ ha0⟩
  · obtain ⟨q, hq_inj, hq_y⟩ := exists_inj_path_to_line hbG ⟨rfl, rfl⟩ hb0
    let p₁ : Path a origin := halfPlaneSeg haH ⟨le_rfl, rfl⟩
    let p₂ : Path origin b := q.symm
    have hp₁_inj : Function.Injective p₁ := halfPlaneSeg_injective haH ⟨le_rfl, rfl⟩ ha0
    have hp₂_inj : Function.Injective p₂ := fun s t hst ↦
      unitInterval.symm_bijective.injective (hq_inj hst)
    refine ⟨p₁.trans p₂, pathTrans_injective p₁ p₂ hp₁_inj hp₂_inj fun s t hst ↦ ?_⟩
    -- At `p₁ s = p₂ t`: `p₁ s ∈ H` (`y ≥ 0, z = 0`) and `p₂ t ∈ G_∞` (`y ≤ 0`, `y = 0 ⇒ x = 0`).
    have h1y : 0 ≤ (p₁ s).val.2.1 :=
      add_nonneg (mul_nonneg (sub_nonneg.mpr s.property.2) haH.1)
        (mul_nonneg s.property.1 le_rfl)
    have h2y := hq_y (unitInterval.symm t)
    have hy0 : (p₁ s).val.2.1 = 0 := le_antisymm (hst ▸ h2y.1) h1y
    have hx0 : (p₁ s).val.1 = 0 := hst ▸ h2y.2.1 (hst ▸ hy0)
    have hz0 : (p₁ s).val.2.2 = 0 := rfl
    have hEq0 : p₁ s = origin := Subtype.ext (Prod.ext hx0 (Prod.ext hy0 hz0))
    have hs1 : s = 1 := hp₁_inj (hEq0.trans p₁.target.symm)
    have ht0 : t = 0 := hp₂_inj (by rw [← hst, hEq0, p₂.source])
    exact ⟨hs1, ht0⟩

/-- Any two distinct points of `CircleLineHalfPlane` are joined by an injective path. -/
theorem exists_inj_path (a b : CircleLineHalfPlane) (hab : a ≠ b) :
    ∃ p : Path a b, Function.Injective p := by
  rcases a.property with haH | haG <;> rcases b.property with hbH | hbG
  · exact ⟨halfPlaneSeg haH hbH, halfPlaneSeg_injective haH hbH hab⟩
  · by_cases ha0 : a = origin
    · subst ha0
      obtain ⟨q, hq_inj, _⟩ := exists_inj_path_to_line hbG ⟨rfl, rfl⟩ hab.symm
      exact ⟨q.symm, fun s t hst ↦ unitInterval.symm_bijective.injective (hq_inj hst)⟩
    · exact exists_inj_path_H_to_G haH ha0 hbG
  · by_cases hb0 : b = origin
    · subst hb0
      obtain ⟨q, hq_inj, _⟩ := exists_inj_path_to_line haG ⟨rfl, rfl⟩ hab
      exact ⟨q, hq_inj⟩
    · obtain ⟨q, hq_inj⟩ := exists_inj_path_H_to_G hbH hb0 haG
      exact ⟨q.symm, fun s t hst ↦ unitInterval.symm_bijective.injective (hq_inj hst)⟩
  · -- Both `a, b ∈ G_∞`.
    rcases hbG with hbL | ⟨hbx, m, hbC⟩
    · obtain ⟨q, hq_inj, _⟩ := exists_inj_path_to_line haG hbL hab
      exact ⟨q, hq_inj⟩
    · rcases haG with haL | ⟨hax, n, haC⟩
      · obtain ⟨q, hq_inj, _⟩ :=
          exists_inj_path_to_line (Or.inr ⟨hbx, m, hbC⟩) haL hab.symm
        exact ⟨q.symm, fun s t hst ↦ unitInterval.symm_bijective.injective (hq_inj hst)⟩
      · -- `a ∈ C_n`, `b ∈ C_m`.
        by_cases hnm : n = m
        · subst hnm
          obtain ⟨θ₁, hθ₁, rfl⟩ := exists_angle_of_circle hax haC
          obtain ⟨θ₂, hθ₂, rfl⟩ := exists_angle_of_circle hbx hbC
          have hne : θ₁ ≠ θ₂ := fun h ↦ hab (congrArg (circleParam n) h)
          exact ⟨circleArc n θ₁ θ₂, circleArc_injective n hθ₁ hθ₂ hne⟩
        · by_cases hb_int : b = intPt m
          · subst hb_int
            obtain ⟨q, hq_inj, _⟩ :=
              exists_inj_path_to_line (Or.inr ⟨hax, n, haC⟩) ⟨rfl, rfl⟩ hab
            exact ⟨q, hq_inj⟩
          · -- Concatenate `a → intPt m` (in `C_n ∪ L`) with `intPt m → b` (in `C_m`).
            obtain ⟨p₁, hp₁_inj, hp₁_y⟩ :=
              exists_inj_path_to_line (b := intPt m) (Or.inr ⟨hax, n, haC⟩) ⟨rfl, rfl⟩
                (by
                  intro h
                  have hzm : a.val.2.2 = (m : ℝ) :=
                    congrArg (fun q : CircleLineHalfPlane ↦ q.val.2.2) h
                  have hdist : |a.val.2.2 - (n : ℝ)| ≤ 1 / 4 :=
                    abs_le.mpr ⟨by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), haC],
                      by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), haC]⟩
                  rw [hzm] at hdist
                  have hmn_ge : (1 : ℝ) ≤ |(m : ℝ) - (n : ℝ)| := by
                    rcases lt_or_gt_of_ne hnm with hlt | hgt
                    · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hlt
                      rw [abs_of_pos (by linarith)]; linarith
                    · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hgt
                      rw [abs_of_neg (by linarith)]; linarith
                  linarith)
            obtain ⟨θ, hθ, rfl⟩ := exists_angle_of_circle hbx hbC
            have hθpos : 0 < θ :=
              lt_of_le_of_ne hθ.1 (fun h ↦ hb_int (by rw [← h, circleParam_zero]))
            let p₂ : Path (intPt m) (circleParam m θ) :=
              (circleArc m 0 θ).cast (circleParam_zero m).symm rfl
            have hp₂_inj : Function.Injective p₂ :=
              circleArc_injective m ⟨le_rfl, by positivity⟩ hθ hθpos.ne
            refine ⟨p₁.trans p₂, pathTrans_injective p₁ p₂ hp₁_inj hp₂_inj fun s t hst ↦ ?_⟩
            -- If `t > 0`, then `p₂ t ∈ C_m \ {intPt m}` has `y < 0` and `|z - m| ≤ 1/4`.
            -- Meanwhile `p₁ s` lies in `C_n ∪ L`: if `y < 0`, it must lie in `C_n`,
            -- where `|z - n| ≤ 1/4`, impossible since `|m - n| ≥ 1`!
            have ht0 : t = 0 := by
              by_contra htne
              have htpos : 0 < (t : ℝ) :=
                lt_of_le_of_ne t.property.1 (fun h ↦ htne (Subtype.ext h.symm))
              have hy_neg : (p₂ t).val.2.1 < 0 := by
                have hmem : (1 - (t : ℝ)) * 0 + (t : ℝ) * θ ∈ Ioo 0 (2 * Real.pi) := by
                  simp only [mul_zero, zero_add]
                  exact ⟨mul_pos htpos hθpos, by nlinarith [t.property.2, hθ.2]⟩
                exact circleParam_y_neg m hmem
              obtain ⟨k, hkC, hkz⟩ := (hp₁_y s).2.2 (hst.symm ▸ hy_neg)
              have hkn : k = n := by
                by_contra hne
                have h1 : |a.val.2.2 - (n : ℝ)| ≤ 1 / 4 :=
                  abs_le.mpr ⟨by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), haC],
                    by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), haC]⟩
                have h2 : |a.val.2.2 - (k : ℝ)| ≤ 1 / 4 :=
                  abs_le.mpr ⟨by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), hkC],
                    by nlinarith [sq_nonneg (a.val.2.1 + 1 / 4), hkC]⟩
                have hkn_ge : (1 : ℝ) ≤ |(k : ℝ) - (n : ℝ)| := by
                  rcases lt_or_gt_of_ne hne with hlt | hgt
                  · have : (k : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
                    rw [abs_of_neg (by linarith)]; linarith
                  · have : (n : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hgt
                    rw [abs_of_pos (by linarith)]; linarith
                have htri : |(k : ℝ) - (n : ℝ)| ≤
                    |a.val.2.2 - (k : ℝ)| + |a.val.2.2 - (n : ℝ)| := by
                  have : (k : ℝ) - (n : ℝ) =
                      (a.val.2.2 - (n : ℝ)) - (a.val.2.2 - (k : ℝ)) := by ring
                  rw [this]
                  linarith [abs_sub (a.val.2.2 - (n : ℝ)) (a.val.2.2 - (k : ℝ))]
                linarith
              rw [hkn] at hkz
              have hmz : |(p₂ t).val.2.2 - (m : ℝ)| ≤ 1 / 4 := by
                change |((m : ℝ) + Real.sin ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ) / 4) -
                  (m : ℝ)| ≤ 1 / 4
                have hsin := Real.abs_sin_le_one ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ)
                have : ((m : ℝ) + Real.sin ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ) / 4) - (m : ℝ) =
                    Real.sin ((1 - (t : ℝ)) * 0 + (t : ℝ) * θ) / 4 := by ring
                rw [this, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
                linarith
              rw [hst] at hkz
              have hmn_ge : (1 : ℝ) ≤ |(m : ℝ) - (n : ℝ)| := by
                rcases lt_or_gt_of_ne hnm with hlt | hgt
                · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hlt
                  rw [abs_of_pos (by linarith)]; linarith
                · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hgt
                  rw [abs_of_neg (by linarith)]; linarith
              have htri : |(m : ℝ) - (n : ℝ)| ≤
                  |(p₂ t).val.2.2 - (m : ℝ)| + |(p₂ t).val.2.2 - (n : ℝ)| := by
                have : (m : ℝ) - (n : ℝ) =
                    ((p₂ t).val.2.2 - (n : ℝ)) - ((p₂ t).val.2.2 - (m : ℝ)) := by ring
                rw [this]
                linarith [abs_sub ((p₂ t).val.2.2 - (n : ℝ)) ((p₂ t).val.2.2 - (m : ℝ))]
              linarith
            subst ht0
            exact ⟨hp₁_inj (by rw [hst, p₂.source, p₁.target]), rfl⟩

/-! ### Circle inclusions and projections for `¬FinitelyGeneratedHomologySpace` -/

/-- Inclusion of `Circle` onto the `n`-th circle `C_n` of `CircleLineHalfPlane`. -/
def circleIncl (n : ℤ) : C(Circle, CircleLineHalfPlane) where
  toFun w := ⟨(0, ((w : ℂ).re - 1) / 4, (n : ℝ) + (w : ℂ).im / 4),
    Or.inr (Or.inr ⟨rfl, n, by
      have h := Circle.normSq_coe w
      rw [Complex.normSq_apply] at h
      nlinarith⟩)⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk continuous_const
      (Continuous.prodMk
        (((Complex.continuous_re.comp continuous_subtypeVal).sub continuous_const).div_const 4)
        (continuous_const.add ((Complex.continuous_im.comp continuous_subtypeVal).div_const 4)))) _

/-- Construct a point of `Circle` from a unit-norm complex number. -/
def mkCircle (z : ℂ) (hz : ‖z‖ = 1) : Circle :=
  ⟨z, mem_sphere_zero_iff_norm.mpr hz⟩

/-- Underlying map collapsing everything outside `C_n` to `1 : Circle`. -/
def circleProjFun (n : ℤ) (p : CircleLineHalfPlane) : Circle :=
  if h : p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2 then
    mkCircle ⟨4 * p.val.2.1 + 1, 4 * (p.val.2.2 - (n : ℝ))⟩ (by
      rw [Complex.norm_def, Complex.normSq_apply]
      have : (4 * p.val.2.1 + 1) * (4 * p.val.2.1 + 1) +
          (4 * (p.val.2.2 - (n : ℝ))) * (4 * (p.val.2.2 - (n : ℝ))) = 1 := by nlinarith [h.2]
      simp [this])
  else 1

theorem circleProjFun_coe_of_mem (n : ℤ) {p : CircleLineHalfPlane}
    (h : p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2) :
    (circleProjFun n p : ℂ) = ⟨4 * p.val.2.1 + 1, 4 * (p.val.2.2 - (n : ℝ))⟩ := by
  unfold circleProjFun
  rw [dite_eq_left_of_eq_true (eq_true h)]
  rfl

theorem circleProjFun_of_notMem (n : ℤ) {p : CircleLineHalfPlane}
    (h : ¬(p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2)) :
    circleProjFun n p = 1 := by
  unfold circleProjFun
  rw [dite_eq_right_of_eq_false (eq_false h)]

theorem circleProjFun_eq_one_of_nonneg (n : ℤ) {p : CircleLineHalfPlane}
    (hy : 0 ≤ p.val.2.1) : circleProjFun n p = 1 := by
  by_cases h : p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2
  · have hy0 : p.val.2.1 = 0 := by nlinarith [sq_nonneg (p.val.2.2 - (n : ℝ)), h.2]
    have hz0 : p.val.2.2 = (n : ℝ) := by
      rw [hy0] at h; nlinarith [sq_nonneg (p.val.2.2 - (n : ℝ)), h.2]
    apply Subtype.ext
    rw [circleProjFun_coe_of_mem n h]
    apply Complex.ext <;> simp [hy0, hz0]
  · exact circleProjFun_of_notMem n h

theorem circleProjFun_eq_one_of_far (n : ℤ) {p : CircleLineHalfPlane}
    (hfar : p.val.2.2 ≤ (n : ℝ) - 1 / 2 ∨ (n : ℝ) + 1 / 2 ≤ p.val.2.2) :
    circleProjFun n p = 1 := by
  refine circleProjFun_of_notMem n ?_
  rintro ⟨_, hC⟩
  rcases hfar with hle | hge
  · nlinarith [sq_nonneg (p.val.2.1 + 1 / 4)]
  · nlinarith [sq_nonneg (p.val.2.1 + 1 / 4)]

/-- Continuous projection `CircleLineHalfPlane → Circle` collapsing everything outside `C_n`
to `1`. -/
def circleProj (n : ℤ) : C(CircleLineHalfPlane, Circle) where
  toFun := circleProjFun n
  continuous_toFun := by
    let F₁ : Set CircleLineHalfPlane :=
      {p | p.val.1 = 0 ∧ (p.val.2.1 + 1 / 4) ^ 2 + (p.val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2}
    let F₂ : Set CircleLineHalfPlane :=
      {p | 0 ≤ p.val.2.1 ∨ p.val.2.2 ≤ (n : ℝ) - 1 / 2 ∨ (n : ℝ) + 1 / 2 ≤ p.val.2.2}
    have hF₁ : IsClosed F₁ :=
      (isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isClosed_eq
          ((((continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)).add
            continuous_const).pow 2).add
            (((continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)).sub
              continuous_const).pow 2))
          continuous_const)
    have hF₂ : IsClosed F₂ :=
      (isClosed_le continuous_const
        (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal))).union
        ((isClosed_le (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))
          continuous_const).union
          (isClosed_le continuous_const
            (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))))
    have hcov : F₁ ∪ F₂ = univ := by
      ext p
      simp only [F₁, F₂, mem_union, Set.mem_ofPred_eq, mem_univ, iff_true]
      rcases p.property with ⟨hy, _⟩ | ⟨_, hy⟩ | ⟨hx, m, hC⟩
      · exact Or.inr (Or.inl hy)
      · exact Or.inr (Or.inl (by linarith))
      · by_cases hmn : m = n
        · subst hmn; exact Or.inl ⟨hx, hC⟩
        · right; right
          have hdist : (p.val.2.2 - (m : ℝ)) ^ 2 ≤ (1 / 4) ^ 2 := by
            nlinarith [sq_nonneg (p.val.2.1 + 1 / 4)]
          rcases lt_or_gt_of_ne hmn with hlt | hgt
          · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
            left; nlinarith
          · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
            right; nlinarith
    rw [← continuousOn_univ, ← hcov]
    refine ContinuousOn.union_of_isClosed ?_ ?_ hF₁ hF₂
    · have hcontC : Continuous (fun p : CircleLineHalfPlane ↦
          (⟨4 * p.val.2.1 + 1, 4 * (p.val.2.2 - (n : ℝ))⟩ : ℂ)) :=
        Complex.equivRealProdCLM.symm.continuous.comp (Continuous.prodMk
          ((continuous_const.mul
            (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal))).add continuous_const)
          (continuous_const.mul
            ((continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)).sub
              continuous_const)))
      have hcontF₁ : ContinuousOn (fun p : CircleLineHalfPlane ↦ (circleProjFun n p : ℂ)) F₁ :=
        hcontC.continuousOn.congr fun p hp ↦ circleProjFun_coe_of_mem n hp
      exact continuousOn_iff_continuous_domRestrict.mpr
        (Continuous.subtype_mk (continuousOn_iff_continuous_domRestrict.mp hcontF₁) _)
    · exact (continuousOn_const (c := (1 : Circle))).congr fun p hp ↦ by
        rcases hp with hy | hfar
        · exact circleProjFun_eq_one_of_nonneg n hy
        · exact circleProjFun_eq_one_of_far n hfar

end CircleLineHalfPlane

/-! ### The space `Y_D(G_∞)` (`circle-line-half-plane-cluster-sequence`) -/

/-- `ClusterData` for `Y_D(G_∞)`: cofinite cluster on `D = {(0, n + 2, 0)}`, no absorbing point. -/
def clusterData : ClusterData CircleLineHalfPlane where
  d := CircleLineHalfPlane.dPt
  z := CircleLineHalfPlane.zPt
  B := ∅
  hdSep := CircleLineHalfPlane.hdSep
  hzSep := CircleLineHalfPlane.hzSep
  hBClosed := isClosed_empty
  hzNotMemB := notMem_empty _
  hBSep := fun _ _ h ↦ h.elim
  hdNotIsolated := CircleLineHalfPlane.hdNotIsolated

/-- The space `Y_D(G_∞)`. -/
abbrev Space : Type := ClusterSpace clusterData

namespace Space

/-- `Y_D(G_∞)` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨ClusterSpace.mk CircleLineHalfPlane.origin⟩

/-- `Y_D(G_∞)` is connected by embedded arcs. -/
theorem embeddedArcConnected : ArcConnectedSpace Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.val ≠ y.val := fun h ↦ hxy (ClusterSpace.ext h)
  obtain ⟨p, hinj⟩ := CircleLineHalfPlane.exists_inj_path x.val y.val hne
  refine ⟨p.map ClusterSpace.continuous_mk,
    ClusterSpace.isEmbedding_of_path p hinj (fun _ ↦ by
      change (range p ∩ ∅).Finite; simp)⟩

/-- `Y_D(G_∞)` is semiregular. -/
theorem semiregularSpace : SemiregularSpace Space :=
  ClusterSpace.semiregularSpace clusterData (Or.inl rfl) (Or.inl rfl)

/-- `Y_D(G_∞)` is not weak Hausdorff. -/
theorem not_weakHausdorffSpace : ¬WeakHausdorffSpace Space :=
  ClusterSpace.not_weakHausdorffSpace clusterData

/-- `Y_D(G_∞)` is not k₂-Hausdorff. -/
theorem not_kTwoHausdorff : ¬CompactTests.KTwoHausdorff Space :=
  ClusterSpace.not_kTwoHausdorff clusterData

/-- `Y_D(G_∞)` is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬LocallyHausdorffSpace Space :=
  ClusterSpace.not_locallyHausdorffSpace clusterData

/-- `Y_D(G_∞)` is not sober. -/
theorem not_soberSpace : ¬SoberSpace Space :=
  ClusterSpace.not_soberSpace clusterData

/-- `Y_D(G_∞)` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace Space :=
  ClusterSpace.not_homogeneousSpace clusterData (g := CircleLineHalfPlane.lineOne)
    (by
      rintro ⟨n, hn⟩
      have hy : ((n : ℝ) + 2) = 0 := congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.1) hn
      linarith [Nat.cast_nonneg (α := ℝ) n])
    (by
      intro h
      have hy : (0 : ℝ) = 1 := congrArg (fun p : CircleLineHalfPlane ↦ p.val.2.1) h
      norm_num at hy)

/-- `Y_D(G_∞)` does not have finitely generated homology. -/
theorem not_finitelyGeneratedHomologySpace : ¬FinitelyGeneratedHomologySpace Space := by
  let j : ℤ → C(Circle, Space) := fun n ↦
    ⟨ClusterSpace.mk ∘ CircleLineHalfPlane.circleIncl n,
      ClusterSpace.continuous_mk.comp (CircleLineHalfPlane.circleIncl n).continuous⟩
  let p : ℤ → C(Space, Circle) := fun n ↦
    ⟨fun x ↦ CircleLineHalfPlane.circleProj n x.val, by
      rw [continuous_def]
      intro V hV
      rw [ClusterSpace.isOpen_iff]
      have hpre : ClusterSpace.mk (data := clusterData) ⁻¹'
          ((fun x : Space ↦ CircleLineHalfPlane.circleProj n x.val) ⁻¹' V) =
          CircleLineHalfPlane.circleProj n ⁻¹' V := rfl
      rw [hpre]
      refine ⟨hV.preimage (CircleLineHalfPlane.circleProj n).continuous, ?_,
        fun _ ↦ by change ((∅ : Set CircleLineHalfPlane) \ _).Finite; simp⟩
      rintro ⟨x, hxV, ⟨k, rfl⟩⟩
      have h1V : (1 : Circle) ∈ V := by
        have : CircleLineHalfPlane.circleProj n (clusterData.d k) = 1 :=
          CircleLineHalfPlane.circleProjFun_eq_one_of_nonneg n (by
            dsimp [clusterData, CircleLineHalfPlane.dPt]; positivity)
        rwa [← this]
      have hsub : range clusterData.d \ (CircleLineHalfPlane.circleProj n ⁻¹' V) = ∅ := by
        ext u
        simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
        rintro ⟨m, rfl⟩
        have : CircleLineHalfPlane.circleProj n (clusterData.d m) = 1 :=
          CircleLineHalfPlane.circleProjFun_eq_one_of_nonneg n (by
            dsimp [clusterData, CircleLineHalfPlane.dPt]; positivity)
        rwa [this]
      rw [hsub]; exact finite_empty⟩
  refine not_finitelyGeneratedHomology_of_circle_family j p ?_ ?_
  · intro n
    ext w
    change (CircleLineHalfPlane.circleProjFun n (CircleLineHalfPlane.circleIncl n w) : ℂ) = (w : ℂ)
    have hC : (CircleLineHalfPlane.circleIncl n w).val.1 = 0 ∧
        ((CircleLineHalfPlane.circleIncl n w).val.2.1 + 1 / 4) ^ 2 +
          ((CircleLineHalfPlane.circleIncl n w).val.2.2 - (n : ℝ)) ^ 2 = (1 / 4) ^ 2 := by
      refine ⟨rfl, ?_⟩
      have h := Circle.normSq_coe w
      rw [Complex.normSq_apply] at h
      dsimp [CircleLineHalfPlane.circleIncl]
      nlinarith
    rw [CircleLineHalfPlane.circleProjFun_coe_of_mem n hC]
    apply Complex.ext <;> dsimp [CircleLineHalfPlane.circleIncl] <;> ring
  · intro m n hmn
    refine ⟨1, ?_⟩
    ext w
    change (CircleLineHalfPlane.circleProjFun n (CircleLineHalfPlane.circleIncl m w) : ℂ) = 1
    have hfar : (CircleLineHalfPlane.circleIncl m w).val.2.2 ≤ (n : ℝ) - 1 / 2 ∨
        (n : ℝ) + 1 / 2 ≤ (CircleLineHalfPlane.circleIncl m w).val.2.2 := by
      have him : |(w : ℂ).im| ≤ 1 := by
        have h := Circle.normSq_coe w
        rw [Complex.normSq_apply] at h
        exact abs_le.mpr ⟨by nlinarith [sq_nonneg (w : ℂ).re], by nlinarith [sq_nonneg (w : ℂ).re]⟩
      dsimp [CircleLineHalfPlane.circleIncl]
      rcases lt_or_gt_of_ne hmn with hlt | hgt
      · have : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
        left; linarith [(abs_le.mp him).2]
      · have : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
        right; linarith [(abs_le.mp him).1]
    rw [CircleLineHalfPlane.circleProjFun_eq_one_of_far n hfar]
    rfl

end Space

end TopologyByExample.CircleLineHalfPlaneCluster

end
end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CocountableRealCone
section _Consolidated_005

/-!
# Uniform cones with KC square

We test the diagonal images of compact sets on closed slabs above the apex.
The height map handles the remaining points. The cone over the cocountable reals
gives a contractible example failing Hausdorffness, sobriety and semiregularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample
namespace UniformCone

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem eq_apex_of_height_eq_zero {z : UniformCone X} (hz : height z = 0) :
    z = apex := by
  cases z with
  | none => rfl
  | some p => exact (p.2.property.1.ne' hz).elim

/-- A uniform cone over a space with KC square has KC square. -/
theorem kcSquare [KCSquare X] : KCSquare (UniformCone X) := by
  apply kcSquare_iff_isClosed_diag.mpr
  intro K hK
  apply isClosed_of_closure_subset
  rintro ⟨x, y⟩ hxy
  cases x with
  | none =>
    have hc : IsClosed ((fun z : UniformCone X ↦ (height z, height z)) '' K) :=
      (hK.image (continuous_height.prodMk continuous_height)).isClosed
    have hm : ((0 : ℝ), height y) ∈ (fun z : UniformCone X ↦ (height z, height z)) '' K := by
      refine closure_minimal ?_ (hc.preimage (continuous_height.prodMap continuous_height)) hxy
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨z, hz, rfl⟩
    obtain ⟨z, hz, he⟩ := hm
    have hz0 : height z = 0 := congrArg Prod.fst he
    have hy0 : height y = 0 := (congrArg Prod.snd he).symm.trans hz0
    exact ⟨z, hz, Prod.ext (eq_apex_of_height_eq_zero hz0)
      ((eq_apex_of_height_eq_zero hz0).trans (eq_apex_of_height_eq_zero hy0).symm)⟩
  | some p =>
    obtain ⟨δ, hδ, hp⟩ := exists_between p.2.property.1
    let e := slabMap (X := X) δ hδ
    have he : IsClosedEmbedding e :=
      ⟨isEmbedding_slabMap δ hδ, isClosed_range_slabMap δ hδ⟩
    have : KCSquare (Icc δ 1) := kcSquare_of_t2Space
    have hprod : KCSquare (X × Icc δ 1) := CoreProductTransfers.kcSquare_prod
    have hc := (he.prodMap he).isClosedMap _
      (kcSquare_iff_isClosed_diag.mp hprod _ (he.isCompact_preimage hK))
    let U := {q : UniformCone X × UniformCone X | δ < height q.1}
    have hU : IsOpen U := isOpen_lt continuous_const (continuous_height.comp continuous_fst)
    have hm : (of p, y) ∈ Prod.map e e '' (Function.diag '' (e ⁻¹' K)) := by
      refine closure_minimal ?_ hc (hU.inter_closure ⟨hp, hxy⟩)
      rintro _ ⟨hu, z, hz, rfl⟩
      have hr : z ∈ range e := (range_slabMap δ hδ).symm ▸
        (show z ∈ {w | δ ≤ height w} from (show δ < height z from hu).le)
      obtain ⟨a, rfl⟩ := hr
      exact ⟨(a, a), ⟨a, hz, rfl⟩, rfl⟩
    obtain ⟨_, ⟨a, ha, rfl⟩, heq⟩ := hm
    exact ⟨e a, ha, heq⟩

/-- Sobriety passes from a cone to its closed height-one copy of the base. -/
theorem soberSpace_of [SoberSpace (UniformCone X)] : SoberSpace X where
  toQuasiSober := isClosedEmbedding_base.quasiSober
  toT0Space := t0Space_of

/-- Semiregularity passes from a cone to its open positive part and then to the base. -/
theorem semiregularSpace_of [SemiregularSpace (UniformCone X)] : SemiregularSpace X := by
  have : SemiregularSpace (X × ConeHeight) :=
    SemiregularSpace.of_isOpenEmbedding isOpenEmbedding_of
  have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  exact CoreProductTransfers.semiregularSpace_of_prod_left (Y := ConeHeight)

end UniformCone

namespace CocountableReal

/-- The cone over the cocountable real line has KC square. -/
theorem cone_kcSquare : KCSquare (UniformCone (CocountableTopology ℝ)) := by
  have : KCSquare (CocountableTopology ℝ) := kcSquare_of_t1Space_of_anticompactSpace
  exact UniformCone.kcSquare

/-- The cone contains a nontrivial hyperconnected subspace. -/
theorem cone_not_t2Space : ¬ T2Space (UniformCone (CocountableTopology ℝ)) := by
  intro h
  have : T2Space (CocountableTopology ℝ) := UniformCone.t2Space_of
  exact not_subsingleton (CocountableTopology ℝ) subsingleton_of_preirreducibleSpace_of_t2Space

/-- The cone contains a closed nontrivial hyperconnected T₁ subspace. -/
theorem cone_not_soberSpace : ¬ SoberSpace (UniformCone (CocountableTopology ℝ)) := by
  intro h
  have : SoberSpace (CocountableTopology ℝ) := UniformCone.soberSpace_of
  exact not_subsingleton (CocountableTopology ℝ) subsingleton_of_hyperconnected_t1_sober

/-- Semiregularity would force the cocountable real line to be indiscrete. -/
theorem cone_not_semiregularSpace : ¬ SemiregularSpace (UniformCone (CocountableTopology ℝ)) := by
  intro h
  have : SemiregularSpace (CocountableTopology ℝ) := UniformCone.semiregularSpace_of
  have : IndiscreteTopology (CocountableTopology ℝ) :=
    indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace
  exact IndiscreteTopology.not_t0Space (X := CocountableTopology ℝ) inferInstance

end CocountableReal
end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.LineWithDoubledRationals
section _Consolidated_006

/-!
# The line with doubled rationals

The line with doubled rationals is the subspace of the everywhere doubled line consisting of the
lower line and the upper points over the rational coordinates. A basic neighbourhood of a doubled
point `q'` is `q'` together with a punctured interval of the lower line about `q`.

## Main statements

* `TopologyByExample.LineWithDoubledRationals.secondCountableTopology`: it is second countable.
* `.locallyCompactSpace`, `.charts`, `.hemicompact`: it is locally compact, locally 1-Euclidean
  and hemicompact.
* `.not_t2Space`, `.not_collectionwiseHausdorffSpace`, `.not_locallyRelativelyCompactSpace`: the
  failures of separation, of collectionwise separation and of local relative compactness.
* `.not_symmetrizable`: it is not symmetrizable, by a Baire category argument on the lower line.
* `.not_countablyMetacompactSpace`: it is not countably metacompact.

## Tags

doubled line, locally metrizable, symmetrizable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.EverywhereDoubledLine (pt coord lower)

local notation "dupper" => TopologyByExample.EverywhereDoubledLine.upper

namespace TopologyByExample

/-- The points of the everywhere doubled line that lie on the lower line or over a rational
coordinate. -/
def doubledRationalsCarrier : Set EverywhereDoubledLine :=
  {q | q ∈ dupper → ∃ r : ℚ, (r : ℝ) = coord q}

/-- The *line with doubled rationals*: the subspace of the everywhere doubled line consisting of
the lower line and the upper points over the rationals. -/
def LineWithDoubledRationals : Type :=
  ↥doubledRationalsCarrier

namespace LineWithDoubledRationals

noncomputable instance : TopologicalSpace LineWithDoubledRationals :=
  instTopologicalSpaceSubtype

/-- The line with doubled rationals is nonempty. -/
instance : Nonempty LineWithDoubledRationals :=
  ⟨⟨lower 0, fun h ↦ by
    obtain ⟨x, hx⟩ := h
    exact absurd (EverywhereDoubledLine.pt_injective.1 hx).2 (by decide)⟩⟩

/-- The inclusion into the everywhere doubled line. -/
def val : LineWithDoubledRationals → EverywhereDoubledLine :=
  Subtype.val

theorem isEmbedding_val : Topology.IsEmbedding val :=
  Topology.IsEmbedding.subtypeVal

theorem continuous_val : Continuous val :=
  continuous_subtypeVal

theorem val_injective : Function.Injective val :=
  Subtype.val_injective

/-- The coordinate of a point. -/
def coord' (p : LineWithDoubledRationals) : ℝ :=
  coord (val p)

theorem continuous_coord' : Continuous coord' :=
  EverywhereDoubledLine.continuous_coord.comp continuous_val

theorem lower_notMem_upper (t : ℝ) : lower t ∉ dupper := by
  rintro ⟨x, hx⟩
  exact absurd (EverywhereDoubledLine.pt_injective.1 hx).2 (by decide)

/-- The point `(t, 0)` of the lower line. -/
def lower' (t : ℝ) : LineWithDoubledRationals :=
  ⟨lower t, fun h ↦ (lower_notMem_upper t h).elim⟩

/-- The point over the rational `r` of the dupper line. -/
def upper' (r : ℚ) : LineWithDoubledRationals :=
  ⟨pt r true, fun _ ↦ ⟨r, by simp⟩⟩

@[simp] theorem val_lower' (t : ℝ) : val (lower' t) = lower t := rfl

@[simp] theorem val_upper' (r : ℚ) : val (upper' r) = pt r true := rfl

@[simp] theorem coord'_lower' (t : ℝ) : coord' (lower' t) = t := by
  simp [coord', lower']
  rfl

@[simp] theorem coord'_upper' (r : ℚ) : coord' (upper' r) = r := by
  simp [coord', upper']
  rfl

theorem continuous_lower' : Continuous lower' :=
  Continuous.subtype_mk EverywhereDoubledLine.continuous_lower _

/-- The dupper points. -/
def Up : Set LineWithDoubledRationals :=
  val ⁻¹' dupper

theorem mem_Up {p : LineWithDoubledRationals} : p ∈ Up ↔ val p ∈ dupper :=
  Iff.rfl

theorem lower'_notMem_Up (t : ℝ) : lower' t ∉ Up :=
  lower_notMem_upper t

theorem upper'_mem_Up (r : ℚ) : upper' r ∈ Up :=
  ⟨r, rfl⟩

theorem eq_lower_of_notMem_upper {q : EverywhereDoubledLine} (h : q ∉ dupper) :
    q = lower (coord q) := by
  have he : (EverywhereDoubledLine.toProd q).2 = false := by
    cases hi : (EverywhereDoubledLine.toProd q).2
    · rfl
    · exact (h ⟨coord q, by simpa only [hi] using EverywhereDoubledLine.pt_coord q⟩).elim
  have := EverywhereDoubledLine.pt_coord q
  rw [he] at this
  exact this.symm

theorem eq_lower'_of_notMem_Up {p : LineWithDoubledRationals} (h : p ∉ Up) :
    p = lower' (coord' p) :=
  val_injective (eq_lower_of_notMem_upper h)

theorem isClosed_Up : IsClosed Up :=
  EverywhereDoubledLine.isClosed_upper.preimage continuous_val

theorem isDiscrete_Up : IsDiscrete Up := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun p hp ↦ ?_
  obtain ⟨W, hW, hWs⟩ :=
    isDiscrete_iff_forall_mem_exists_isOpen.1 EverywhereDoubledLine.isDiscrete_upper (val p) hp
  refine ⟨val ⁻¹' W, hW.preimage continuous_val, ?_⟩
  ext q
  have := Set.ext_iff.1 hWs (val q)
  simp only [mem_inter_iff, mem_preimage, mem_singleton_iff] at this ⊢
  rw [Up, mem_preimage]
  exact this.trans val_injective.eq_iff

/-! ### Charts -/

/-- The chart through `p`: it sends the coordinate of `p` to `p`, and every other `t` to the point
`(t, 0)`. -/
noncomputable def chart (p : LineWithDoubledRationals) (t : ℝ) : LineWithDoubledRationals :=
  ⟨EverywhereDoubledLine.chart (val p) t, by
    by_cases h : t = coord (val p)
    · rw [h, EverywhereDoubledLine.chart_coord]
      exact p.property
    · rw [EverywhereDoubledLine.chart_of_ne h]
      exact fun hu ↦ (lower_notMem_upper t hu).elim⟩

@[simp] theorem val_chart (p : LineWithDoubledRationals) (t : ℝ) :
    val (chart p t) = EverywhereDoubledLine.chart (val p) t := rfl

@[simp] theorem chart_coord' (p : LineWithDoubledRationals) : chart p (coord' p) = p :=
  val_injective (EverywhereDoubledLine.chart_coord _)

theorem chart_of_ne {p : LineWithDoubledRationals} {t : ℝ} (h : t ≠ coord' p) :
    chart p t = lower' t :=
  val_injective (EverywhereDoubledLine.chart_of_ne h)

@[simp] theorem coord'_chart (p : LineWithDoubledRationals) (t : ℝ) : coord' (chart p t) = t :=
  EverywhereDoubledLine.coord_chart _ _

theorem continuous_chart (p : LineWithDoubledRationals) : Continuous (chart p) :=
  Continuous.subtype_mk (EverywhereDoubledLine.continuous_chart _) _

/-- Each chart is an open embedding. -/
theorem isOpenEmbedding_chart (p : LineWithDoubledRationals) :
    Topology.IsOpenEmbedding (chart p) := by
  have hemb : Topology.IsEmbedding (chart p) :=
    Topology.IsEmbedding.of_comp (continuous_chart p) continuous_val
      (EverywhereDoubledLine.isOpenEmbedding_chart (val p)).isEmbedding
  refine ⟨hemb, ?_⟩
  have : range (chart p) = val ⁻¹' range (EverywhereDoubledLine.chart (val p)) := by
    ext q
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨t, rfl⟩
    · rintro ⟨t, ht⟩
      exact ⟨t, val_injective ht⟩
  rw [this]
  exact (EverywhereDoubledLine.isOpenEmbedding_chart _).isOpen_range.preimage continuous_val

/-- The neighbourhoods of `p` are the images of those of its coordinate under its chart. -/
theorem nhds_eq (p : LineWithDoubledRationals) : 𝓝 p = map (chart p) (𝓝 (coord' p)) := by
  rw [(isOpenEmbedding_chart p).map_nhds_eq, chart_coord']

/-- The punctured neighbourhoods of `p` are the images of those of its coordinate. -/
theorem nhdsNE_eq (p : LineWithDoubledRationals) :
    𝓝[≠] p = map (chart p) (𝓝[≠] (coord' p)) := by
  rw [nhdsWithin, nhds_eq, ← map_inf_principal_preimage, nhdsWithin]
  congr 3
  ext t
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
  constructor
  · intro h ht
    exact h (by rw [ht, chart_coord'])
  · intro h hq
    exact h (by simpa using congrArg coord' hq)

/-! ### Values -/

/-- The line with doubled rationals is T₁. -/
theorem t1Space : T1Space LineWithDoubledRationals :=
  have := EverywhereDoubledLine.t1Space
  isEmbedding_val.t1Space

/-- The line with doubled rationals is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace LineWithDoubledRationals := by
  refine ⟨fun q n hn ↦ ?_⟩
  rw [nhds_eq] at hn ⊢
  obtain ⟨s, hs, hsn, hsc⟩ := local_compact_nhds (X := ℝ) hn
  exact ⟨chart q '' s, image_mem_map hs, image_subset_iff.2 hsn,
    hsc.image (continuous_chart q)⟩

/-- The line with doubled rationals is locally 1-Euclidean: each point has a chart onto the real
line. -/
theorem charts : LocalModels.Charts LineWithDoubledRationals ℝ := by
  constructor
  intro x
  simpa using (LocalModels.self (coord' x)).push (isOpenEmbedding_chart x)

/-- The two points over `r` have the same punctured neighbourhoods. -/
theorem nhdsNE_upper'_lower' (r : ℚ) : 𝓝[≠] (upper' r) = 𝓝[≠] (lower' r) := by
  rw [nhdsNE_eq, nhdsNE_eq, coord'_upper', coord'_lower']
  refine map_congr (eventually_nhdsWithin_of_forall fun t ht ↦ ?_)
  rw [chart_of_ne (by simpa using ht), chart_of_ne (by simpa using ht)]

/-- No point of the line with doubled rationals is isolated. -/
instance (p : LineWithDoubledRationals) : (𝓝[≠] p).NeBot := by
  rw [nhdsNE_eq]
  infer_instance

/-- The line with doubled rationals is not Hausdorff: the two points over `0` have no disjoint
neighbourhoods. -/
theorem not_t2Space : ¬T2Space LineWithDoubledRationals := by
  intro h
  have hne : upper' 0 ≠ lower' ((0 : ℚ) : ℝ) := fun he ↦ by
    have := congrArg val he
    simp only [val_upper', val_lower'] at this
    exact absurd (EverywhereDoubledLine.pt_injective.1 this).2 (by decide)
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
  have h1 : U ∈ 𝓝[≠] (upper' 0) := mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hxU)
  have h2 : V ∈ 𝓝[≠] (upper' 0) := by
    rw [nhdsNE_upper'_lower']
    exact mem_nhdsWithin_of_mem_nhds (hV.mem_nhds hyV)
  obtain ⟨z, hz1, hz2⟩ := Filter.nonempty_of_mem (inter_mem h1 h2)
  exact hUV.le_bot ⟨hz1, hz2⟩

/-- The line with doubled rationals is not collectionwise Hausdorff: the pair of points over `0`
is closed and discrete but cannot be separated. -/
theorem not_collectionwiseHausdorffSpace :
    ¬CollectionwiseHausdorffSpace LineWithDoubledRationals := by
  intro h
  have := t1Space
  have hne : upper' 0 ≠ lower' ((0 : ℚ) : ℝ) := fun he ↦ by
    have := congrArg val he
    simp only [val_upper', val_lower'] at this
    exact absurd (EverywhereDoubledLine.pt_injective.1 this).2 (by decide)
  let D : Set LineWithDoubledRationals := {upper' 0, lower' ((0 : ℚ) : ℝ)}
  have hDf : D.Finite := (finite_singleton _).insert _
  obtain ⟨U, hU, hmem, hdisj⟩ := h.expand D hDf.isClosed (hDf.isDiscrete)
  let a : D := ⟨upper' 0, by simp [D]⟩
  let b : D := ⟨lower' ((0 : ℚ) : ℝ), by simp [D]⟩
  have hab : a ≠ b := fun he ↦ hne (congrArg Subtype.val he)
  have h1 : U a ∈ 𝓝[≠] (upper' 0) := mem_nhdsWithin_of_mem_nhds ((hU a).mem_nhds (hmem a))
  have h2 : U b ∈ 𝓝[≠] (upper' 0) := by
    rw [nhdsNE_upper'_lower']
    exact mem_nhdsWithin_of_mem_nhds ((hU b).mem_nhds (hmem b))
  obtain ⟨z, hz1, hz2⟩ := Filter.nonempty_of_mem (inter_mem h1 h2)
  exact (hdisj hab).le_bot ⟨hz1, hz2⟩

theorem eq_upper'_of_mem_Up {p : LineWithDoubledRationals} (h : p ∈ Up) :
    ∃ r : ℚ, p = upper' r := by
  obtain ⟨x, hx⟩ := h
  obtain ⟨r, hr⟩ := p.property ⟨x, hx⟩
  have hc : coord (val p) = x := by rw [← hx]; simp
  have hrx : (r : ℝ) = x := (hr : (r : ℝ) = coord (val p)).trans hc
  exact ⟨r, val_injective (by rw [val_upper', hrx]; exact hx.symm)⟩

theorem upper'_injective : Function.Injective upper' := fun r s h ↦ by
  have := congrArg coord' h
  simpa using this

theorem lower'_eq_chart (t : ℝ) : lower' t = chart (lower' 0) t := by
  by_cases h : t = coord' (lower' 0)
  · rw [h, chart_coord']
    simp
  · rw [chart_of_ne h]

/-- The line with doubled rationals is second countable: it is covered by countably many open
copies of the real line. -/
theorem secondCountableTopology : SecondCountableTopology LineWithDoubledRationals := by
  let f : Option ℚ → ℝ → LineWithDoubledRationals
    | none => chart (lower' 0)
    | some r => chart (upper' r)
  have hf : ∀ i, Topology.IsOpenEmbedding (f i) := by
    rintro (_ | r) <;> exact isOpenEmbedding_chart _
  have hcover : ∀ p, ∃ i t, f i t = p := by
    intro p
    by_cases hp : p ∈ Up
    · obtain ⟨r, rfl⟩ := eq_upper'_of_mem_Up hp
      exact ⟨some r, _, chart_coord' _⟩
    · refine ⟨none, coord' p, ?_⟩
      change chart (lower' 0) (coord' p) = p
      rw [← lower'_eq_chart]
      exact (eq_lower'_of_notMem_Up hp).symm
  have hB : IsTopologicalBasis (⋃ i, (fun b ↦ f i '' b) '' countableBasis ℝ) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro u hu
      obtain ⟨i, hi⟩ := mem_iUnion.1 hu
      obtain ⟨b, hb, rfl⟩ := hi
      exact (hf i).isOpenMap _ (isOpen_of_mem_countableBasis hb)
    · intro a u ha hu
      obtain ⟨i, t, rfl⟩ := hcover a
      obtain ⟨v, hv, htv, hvu⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
        (show t ∈ f i ⁻¹' u from ha) (hu.preimage (hf i).continuous)
      exact ⟨f i '' v, mem_iUnion.2 ⟨i, v, hv, rfl⟩, ⟨t, htv, rfl⟩, image_subset_iff.2 hvu⟩
  exact hB.secondCountableTopology (countable_iUnion fun i ↦
    (countable_countableBasis ℝ).image _)

/-- Every neighbourhood of a point `p` contains the points `(t, 0)` for `t` in some interval
`(coord' p, u)`. -/
theorem exists_Ioo_subset_of_mem_nhds {p : LineWithDoubledRationals}
    {U : Set LineWithDoubledRationals} (hU : U ∈ 𝓝 p) :
    ∃ u, coord' p < u ∧ ∀ t ∈ Ioo (coord' p) u, lower' t ∈ U := by
  rw [nhds_eq, mem_map] at hU
  obtain ⟨u, hu, hsub⟩ := exists_Ico_subset_of_mem_nhds hU ⟨coord' p + 1, lt_add_one _⟩
  refine ⟨u, hu, fun t ht ↦ ?_⟩
  have := hsub ⟨ht.1.le, ht.2⟩
  rwa [mem_preimage, chart_of_ne ht.1.ne'] at this

/-- The line with doubled rationals is not locally relatively compact: the closure of a
neighbourhood of a point contains infinitely many of the closed discrete upper points. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace LineWithDoubledRationals := by
  intro ⟨h⟩
  obtain ⟨U, hU, hqU, hc⟩ := h (lower' 0)
  obtain ⟨u, hu, hsub⟩ := exists_Ioo_subset_of_mem_nhds (hU.mem_nhds hqU)
  simp only [coord'_lower'] at hu hsub
  have hfin : (closure U ∩ Up).Finite :=
    (hc.inter_right isClosed_Up).finite (isDiscrete_Up.mono inter_subset_right)
  obtain ⟨a, ha0, hau⟩ := exists_rat_btwn hu
  obtain ⟨b, hab, hbu⟩ := exists_rat_btwn hau
  have hab' : (a : ℚ) < b := by exact_mod_cast hab
  have hinf : (upper' '' Ioo a (b : ℚ)).Infinite :=
    (Ioo_infinite hab').image upper'_injective.injOn
  refine hinf.mono ?_ hfin
  rintro _ ⟨r, hr, rfl⟩
  refine ⟨mem_closure_iff_nhds.2 fun V hV ↦ ?_, upper'_mem_Up r⟩
  obtain ⟨v, hv, hvsub⟩ := exists_Ioo_subset_of_mem_nhds hV
  simp only [coord'_upper'] at hv hvsub
  have hr1 : (a : ℝ) < r := by exact_mod_cast hr.1
  have hr2 : (r : ℝ) < b := by exact_mod_cast hr.2
  obtain ⟨s, hs⟩ := nonempty_Ioo.2 (lt_min hv (hr2.trans hbu))
  exact ⟨lower' s, hvsub s ⟨hs.1, hs.2.trans_le (min_le_left _ _)⟩,
    hsub s ⟨ha0.trans (hr1.trans hs.1), hs.2.trans_le (min_le_right _ _)⟩⟩

/-- The enumeration of the rationals used for the compact exhaustion. -/
noncomputable def enum (n : ℕ) : ℚ :=
  Denumerable.ofNat ℚ n

theorem enum_injective : Function.Injective enum :=
  (Denumerable.eqv ℚ).symm.injective

theorem enum_surjective : Function.Surjective enum :=
  (Denumerable.eqv ℚ).symm.surjective

/-- The line with doubled rationals is hemicompact. -/
theorem hemicompact : CompactTests.Hemicompact LineWithDoubledRationals := by
  refine ⟨⟨fun n ↦ chart (lower' 0) '' Icc (-(n : ℝ)) n ∪
    ⋃ k ∈ Iic n, chart (upper' (enum k)) '' Icc (-(n : ℝ)) n, fun n ↦ ?_, fun A hA ↦ ?_⟩⟩
  · refine (isCompact_Icc.image (continuous_chart _)).union ?_
    exact (finite_Iic n).isCompact_biUnion fun k _ ↦ isCompact_Icc.image (continuous_chart _)
  · obtain ⟨u, hu⟩ := (hA.image continuous_coord').bddAbove
    obtain ⟨l, hl⟩ := (hA.image continuous_coord').bddBelow
    obtain ⟨n, hn⟩ := exists_nat_ge (max u (-l))
    have hfin : (A ∩ Up).Finite :=
      (hA.inter_right isClosed_Up).finite (isDiscrete_Up.mono inter_subset_right)
    have hN : {k : ℕ | upper' (enum k) ∈ A}.Finite := by
      refine (hfin.preimage (f := fun k ↦ upper' (enum k)) ?_).subset ?_
      · intro j _ k _ h
        exact enum_injective (upper'_injective h)
      · intro k hk
        exact ⟨hk, upper'_mem_Up _⟩
    obtain ⟨m, hm⟩ := hN.bddAbove
    refine ⟨max n m, fun p hp ↦ ?_⟩
    have hb : coord' p ∈ Icc (-(max n m : ℕ) : ℝ) (max n m : ℕ) := by
      have h1 : coord' p ≤ u := hu ⟨p, hp, rfl⟩
      have h2 : l ≤ coord' p := hl ⟨p, hp, rfl⟩
      have h3 : ((n : ℕ) : ℝ) ≤ ((max n m : ℕ) : ℝ) := by exact_mod_cast le_max_left n m
      constructor
      · linarith [le_max_right u (-l)]
      · linarith [le_max_left u (-l)]
    by_cases hpu : p ∈ Up
    · obtain ⟨r, rfl⟩ := eq_upper'_of_mem_Up hpu
      obtain ⟨k, rfl⟩ := enum_surjective r
      right
      refine mem_iUnion₂.2 ⟨k, le_trans (hm hp) (le_max_right _ _), ⟨_, hb, ?_⟩⟩
      simpa using chart_coord' (upper' (enum k))
    · left
      refine ⟨coord' p, hb, ?_⟩
      rw [← lower'_eq_chart]
      exact (eq_lower'_of_notMem_Up hpu).symm

/-- The rational tails in the upper points. -/
def upperRationalTail (n : ℕ) : Set LineWithDoubledRationals :=
  upper' '' {q | n ≤ Encodable.encode q}

theorem isClosed_upperRationalTail (n : ℕ) : IsClosed (upperRationalTail n) :=
  isClosed_of_subset_discrete_closed
    (by rintro _ ⟨q, _, rfl⟩; exact upper'_mem_Up q) isDiscrete_Up isClosed_Up

theorem antitone_upperRationalTail : Antitone upperRationalTail := by
  intro m n hmn
  exact image_mono fun q hq ↦ hmn.trans hq

theorem iInter_upperRationalTail : ⋂ n, upperRationalTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := upper'_injective (hrx.trans hqx.symm)
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

/-- The coordinates of an upper rational tail are dense in the real line. -/
theorem dense_coord'_upperRationalTail (n : ℕ) : Dense (coord' '' upperRationalTail n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨upper' q, ⟨q, ?_, rfl⟩, by simp⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The line with doubled rationals is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace LineWithDoubledRationals := by
  apply not_countablyMetacompactSpace_of_dense_traces lower' continuous_lower'
    upperRationalTail isClosed_upperRationalTail antitone_upperRationalTail
    iInter_upperRationalTail
  intro n U hU hFU
  apply dense_iff_closure_eq.mpr
  have hsub : coord' '' upperRationalTail n ⊆ closure (lower' ⁻¹' U) := by
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨u, hpu, hu⟩ := exists_Ioo_subset_of_mem_nhds (hU.mem_nhds (hFU hp))
    apply closure_mono (show Ioo (coord' p) u ⊆ lower' ⁻¹' U from fun t ht ↦ hu t ht)
    rw [closure_Ioo hpu.ne]
    exact ⟨le_rfl, hpu.le⟩
  simpa only [closure_closure] using
    ((dense_coord'_upperRationalTail n).mono hsub).closure_eq

/-- The line with doubled rationals is not symmetrizable. A symmetric system of balls testing
openness would give, by the Baire category theorem on the lower line, a rational `q` and a
sequence of lower points converging to `q` whose balls miss the upper points; the lower copy of the
sequence together with `q` would then be closed, though every neighbourhood of the upper point over
`q` meets it. -/
theorem not_symmetrizable : ¬Develop.Symmetrizable LineWithDoubledRationals := by
  rintro ⟨B, -, hs, hanti, hsep, ho⟩
  let A (k : ℕ) : Set ℝ := {t | B k (lower' t) ⊆ Upᶜ}
  have hcover : ∀ t : ℝ, ∃ k, t ∈ A k := fun t ↦ by
    obtain ⟨k, hk⟩ := (ho _).1 isClosed_Up.isOpen_compl (lower' t) (lower'_notMem_Up t)
    exact ⟨k, hk⟩
  have hU : ⋃ k, closure (A k) = univ :=
    eq_univ_of_forall fun t ↦ by
      obtain ⟨k, hk⟩ := hcover t
      exact mem_iUnion.2 ⟨k, subset_closure hk⟩
  obtain ⟨k, hk⟩ := nonempty_interior_of_iUnion_of_closed (fun k ↦ isClosed_closure) hU
  obtain ⟨r, hr⟩ := Rat.denseRange_cast.exists_mem_open isOpen_interior hk
  have hq : (r : ℝ) ∈ closure (A k \ {(r : ℝ)}) := by
    rw [mem_closure_iff_nhds]
    intro t ht
    have hI : interior t ∩ interior (closure (A k)) ∈ 𝓝 (r : ℝ) :=
      inter_mem (interior_mem_nhds.2 ht) (isOpen_interior.mem_nhds hr)
    obtain ⟨p, ⟨hp1, hp2⟩, hpr⟩ := Filter.nonempty_of_mem
      (inter_mem (mem_nhdsWithin_of_mem_nhds hI) (self_mem_nhdsWithin (s := {(r : ℝ)}ᶜ)))
    obtain ⟨a, ha1, ha2⟩ := mem_closure_iff.1 (interior_subset hp2)
      (interior t ∩ interior (closure (A k)) ∩ {(r : ℝ)}ᶜ) (by
        exact (isOpen_interior.inter isOpen_interior).inter isClosed_singleton.isOpen_compl)
      ⟨⟨hp1, hp2⟩, hpr⟩
    exact ⟨a, interior_subset ha1.1.1, ha2, ha1.2⟩
  obtain ⟨a, ha, hlim⟩ := mem_closure_iff_seq_limit.1 hq
  let S : Set LineWithDoubledRationals := lower' '' insert (r : ℝ) (range a)
  have hSc : IsClosed S := by
    rw [← isOpen_compl_iff, ho]
    intro p hp
    by_cases hpU : p ∈ Up
    · have : ∃ n0, lower' (r : ℝ) ∉ B n0 p := by
        by_contra hcon
        push Not at hcon
        have := hsep p _ hcon
        exact lower'_notMem_Up _ (this ▸ hpU)
      obtain ⟨n0, hn0⟩ := this
      refine ⟨max k n0, fun z hz hzS ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hzS
      rcases hy with rfl | ⟨j, rfl⟩
      · exact hn0 (hanti p (le_max_right k n0) hz)
      · have h1 : lower' (a j) ∈ B k p := hanti p (le_max_left k n0) hz
        have h2 : p ∈ B k (lower' (a j)) := hs _ _ _ h1
        exact (((ha j).1 : a j ∈ A k) h2) hpU
    · have hne : coord' p ∉ insert (r : ℝ) (range a) := fun hc ↦
        hp ⟨_, hc, (eq_lower'_of_notMem_Up hpU).symm⟩
      have hW : IsOpen (coord' ⁻¹' (insert (r : ℝ) (range a))ᶜ) :=
        (hlim.isCompact_insert_range.isClosed.isOpen_compl).preimage continuous_coord'
      obtain ⟨n, hn⟩ := (ho _).1 hW p hne
      refine ⟨n, fun z hz hzS ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hzS
      exact hn hz (by simpa using hy)
  have hmem : upper' r ∈ Sᶜ := by
    rintro ⟨y, -, hy⟩
    have := congrArg val hy
    simp only [val_upper', val_lower'] at this
    exact absurd (EverywhereDoubledLine.pt_injective.1 this).2 (by decide)
  have hn : Sᶜ ∈ 𝓝 (upper' r) := hSc.isOpen_compl.mem_nhds hmem
  rw [nhds_eq, mem_map] at hn
  rw [coord'_upper'] at hn
  obtain ⟨j, hj⟩ := (hlim.eventually hn).exists
  have hne : a j ≠ coord' (upper' r) := by simpa using (ha j).2
  rw [chart_of_ne hne] at hj
  exact hj ⟨a j, Or.inr (mem_range_self _), rfl⟩

end LineWithDoubledRationals

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.ManyLines
section _Consolidated_007

/-!
# A large sum of lines with finitely many origins

The numbers of origins in the summands are unbounded. The number of
points inseparable from an origin by disjoint open sets distinguishes
the orbits of these origins.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.ManyLines

/-- The first index ensures many summands, the second controls their multiplicities. -/
abbrev Index := Set (Set ℝ) × ℕ

/-- The summand with a specified number of origins. -/
abbrev Branch (i : Index) := LineWithOrigins (Fin (i.2 + 1))

/-- A topological sum containing many copies of each of the lines with finitely many origins. -/
abbrev Space := Σ i : Index, Branch i

/-- The origins in a summand. -/
def origin (i : Index) (k : Fin (i.2 + 1)) : Space :=
  ⟨i, WithOrigins.origin k⟩

private theorem origin_inj (i : Index) : Function.Injective (origin i) :=
  sigma_mk_injective.comp WithOrigins.origin_injective

/-- Already a single summand contains two distinct origins. -/
theorem nontrivial : Nontrivial Space :=
  (origin_inj (∅, 1)).nontrivial

/-- The real charts in each summand are also charts on the sum. -/
theorem line : LocalModels.Charts Space ℝ := by
  constructor
  rintro ⟨i, x⟩
  exact (LocalModels.line_origins.out x).push IsOpenEmbedding.sigmaMk

/-- Every dense subset must hit every summand. -/
theorem dense_card {D : Set Space} (hd : Dense D) : 2 ^ 𝔠 < #D := by
  let f : D → Set (Set ℝ) := fun z ↦ z.val.1.1
  have hf : Function.Surjective f := by
    intro A
    let i : Index := (A, 0)
    obtain ⟨x, ⟨y, rfl⟩, hy⟩ := hd.inter_open_nonempty
      (range (Sigma.mk (β := Branch) i)) IsOpenEmbedding.sigmaMk.isOpen_range
      ⟨origin i 0, _, rfl⟩
    exact ⟨⟨⟨i, y⟩, hy⟩, rfl⟩
  have h := mk_le_of_surjective hf
  rw [mk_set, mk_set, mk_real] at h
  exact (Cardinal.cantor _).trans_le h

/-- The cardinality exceeds the cardinality of the power set of the reals. -/
theorem large : ¬#Space ≤ 2 ^ 𝔠 := by
  have h := dense_card (dense_univ : Dense (univ : Set Space))
  rw [mk_univ] at h
  exact h.not_ge

/-- The density exceeds the continuum. -/
theorem large_density : ¬Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  exact (dense_card hd).not_ge (hn.trans (Cardinal.cantor _).le)

/-- Points that have no open neighbourhood disjoint from one of the given point. -/
def contacts (x : Space) : Set Space :=
  {y | ∀ U V : Set Space, IsOpen U → IsOpen V → x ∈ U → y ∈ V → (U ∩ V).Nonempty}

private theorem maps_contacts (h : Space ≃ₜ Space) {x y : Space} (hy : y ∈ contacts x) :
    h y ∈ contacts (h x) := by
  intro U V hu hv hx hy'
  obtain ⟨z, hz, hz'⟩ := hy _ _ (hu.preimage h.continuous) (hv.preimage h.continuous) hx hy'
  exact ⟨h z, hz, hz'⟩

private theorem invariant (h : Space ≃ₜ Space) (x : Space) :
    (contacts (h x)).ncard = (contacts x).ncard := by
  have he : h '' contacts x = contacts (h x) := by
    refine Subset.antisymm (image_subset_iff.mpr fun _ hy ↦ maps_contacts h hy) ?_
    intro y hy
    exact ⟨h.symm y, by simpa using maps_contacts h.symm hy, h.apply_symm_apply y⟩
  rw [← he, ncard_image_of_injective _ h.injective]

/-- The points inseparable from one origin are exactly the origins in the same summand. -/
theorem contacts_origin (i : Index) (k : Fin (i.2 + 1)) :
    contacts (origin i k) = range (origin i) := by
  ext ⟨j, z⟩
  constructor
  · intro h
    obtain ⟨_, ⟨a, rfl⟩, b, hb⟩ := h (range (Sigma.mk (β := Branch) i))
      (range (Sigma.mk (β := Branch) j)) IsOpenEmbedding.sigmaMk.isOpen_range
      IsOpenEmbedding.sigmaMk.isOpen_range ⟨_, rfl⟩ ⟨_, rfl⟩
    obtain rfl := (Sigma.mk.inj hb).1
    obtain ⟨t, l, rfl⟩ := WithOrigins.exists_mk z
    obtain rfl : (0 : ℝ) = t := by
      by_contra hne
      let f : Space → ℝ := fun x ↦ WithOrigins.proj x.2
      have hf : Continuous f := continuous_sigma fun _ ↦ WithOrigins.continuous_proj
      obtain ⟨U, V, hu, hv, h₀, ht, hd⟩ := t2_separation hne
      obtain ⟨w, hw, hw'⟩ := h _ _ (hu.preimage hf) (hv.preimage hf) h₀ ht
      exact disjoint_left.mp hd hw hw'
    exact ⟨l, rfl⟩
  · rintro ⟨l, hl⟩
    rw [← hl]
    intro U V hu hv h₁ h₂
    have hf : Continuous (Sigma.mk (β := Branch) i) := continuous_sigmaMk
    obtain ⟨t, -, ht⟩ := WithOrigins.exists_mk_mem_inter (i := k) (j := l)
      ((hu.preimage hf).mem_nhds h₁) ((hv.preimage hf).mem_nhds h₂)
    exact ⟨_, ht⟩

/-- The sizes of the contact sets are unbounded, ruling out finitely many orbits. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image fun x ↦ (contacts x).ncard).bddAbove
  let i : Index := (∅, n)
  obtain ⟨s, hs', u, hu⟩ := he (origin i 0)
  have hm : (contacts s).ncard ≤ n := hn ⟨s, hs', rfl⟩
  rw [← invariant u s, hu, contacts_origin, ncard_range_of_injective (origin_inj i),
    Nat.card_fin] at hm
  exact Nat.not_succ_le_self n hm

end TopologyByExample.ManyLines

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
section _Consolidated_008

/-!
# A Menger set of reals that is not σ-compact

The recorded theorem supplies a set `A` of reals of cardinality `𝔡` that is Menger and not
σ-compact. We fix one such set and study it as a space. The selection principle `Menger` of the
selection framework implies the winning condition `Wins .point .fin .sequence` of the cover games,
which is how the property is stated for spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Cardinal

namespace TopologyByExample.SatSEMengerSet

open CoverGames SelectionPrinciples CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

/-- The selection principle `Menger` yields a winning selection of the cover games. -/
theorem wins_of_menger (h : Menger X) : Wins .point .fin .sequence X := by
  classical
  have key : ∀ U : ℕ → Set (Set X), ∃ S : ℕ → Set (Set X),
      (∀ n, Legal .point (U n)) → (∀ n, S n ⊆ U n ∧ (S n).Finite) ∧
        Covers .point (⋃ n, S n) := by
    intro U
    by_cases hL : ∀ n, Legal .point (U n)
    · by_cases hu : ∃ n₀, Set.univ ∈ U n₀
      · obtain ⟨n₀, hn₀⟩ := hu
        refine ⟨fun n ↦ if n = n₀ then {Set.univ} else ∅, fun _ ↦ ⟨fun n ↦ ?_, ?_⟩⟩
        · by_cases hn : n = n₀
          · subst hn
            simpa using hn₀
          · simp [hn]
        · rintro s ⟨x, rfl⟩
          exact ⟨Set.univ, mem_iUnion.2 ⟨n₀, by simp⟩, Set.subset_univ _⟩
      · push Not at hu
        have hc : ∀ n, U n ∈ openCovers X := fun n ↦
          ⟨⟨(hL n).1, fun x ↦ by
            obtain ⟨u, hu, hxu⟩ := (hL n).2.2.2 {x} ⟨x, rfl⟩
            exact ⟨u, hu, hxu rfl⟩, hu n⟩, (hL n).2.1⟩
        obtain ⟨F, hF, hr⟩ := h U hc
        refine ⟨fun n ↦ ↑(F n), fun _ ↦ ⟨fun n ↦ ⟨hF n, (F n).finite_toSet⟩, ?_⟩⟩
        rintro s ⟨x, rfl⟩
        obtain ⟨u, hu, hxu⟩ := hr.toIsCover.covers x
        exact ⟨u, hu, singleton_subset_iff.2 hxu⟩
    · exact ⟨fun _ ↦ ∅, fun h' ↦ absurd h' hL⟩
  choose S hS using key
  refine ⟨⟨S, fun U V n hUV ↦ ?_, fun U hU ↦ hS U hU⟩⟩
  have : U = V := funext fun i ↦ hUV i trivial
  rw [this]

/-- A set of reals of cardinality `𝔡` that is Menger and not σ-compact, chosen by the existence
theorem. -/
def mengerSet : Set ℝ := ScaleSets.exists_real_menger_not_hurewicz_cardinal_d.choose

/-- The chosen set as a space, with the subspace topology from the real line. -/
abbrev MengerSetSpace : Type := ↥mengerSet

/-- The defining properties of the chosen set. -/
theorem spec : #mengerSet = dominatingNumber ∧
    SOne (gammaCovers mengerSet) (openCovers mengerSet) ∧ Menger mengerSet ∧
      ¬Hurewicz mengerSet ∧ ¬SigmaCompactSpace mengerSet :=
  ScaleSets.exists_real_menger_not_hurewicz_cardinal_d.choose_spec

/-- The chosen set has cardinality `𝔡`. -/
theorem cardinal : #MengerSetSpace = dominatingNumber := spec.1

/-- The chosen set is nonempty, since its cardinality is `𝔡`, which is positive. -/
instance nonempty : Nonempty MengerSetSpace := by
  rw [← mk_ne_zero_iff, cardinal]
  exact (aleph0_pos.trans
    (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber)).ne'

/-- The chosen set has at most the cardinality of the continuum. -/
theorem cardinal_le_continuum : #MengerSetSpace ≤ 𝔠 := cardinal ▸ dominatingNumber_le_continuum

/-- The chosen set is metrizable, as a subspace of the real line. -/
theorem metrizableSpace : TopologicalSpace.MetrizableSpace MengerSetSpace := inferInstance

/-- The chosen set is Menger. -/
theorem menger : Wins .point .fin .sequence MengerSetSpace := wins_of_menger spec.2.2.1

/-- The chosen set is not σ-compact. -/
theorem not_sigmaCompact : ¬ SigmaCompactSpace MengerSetSpace := spec.2.2.2.2

end TopologyByExample.SatSEMengerSet

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.RealDirectSumCountability
section _Consolidated_009

/-!
# Failure of first countability at zero in the direct sum of real lines

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5708

open TopologyByExample TopologyByExample.OpenProblems Filter Topology

/-- The countable direct sum of real lines is not first countable at `0`. -/
theorem not_isCountablyGenerated_nhds_zero : ¬ (𝓝 (0 : RealDirectSum)).IsCountablyGenerated := by
  intro hcg
  obtain ⟨u, hu⟩ := (𝓝 (0 : RealDirectSum)).exists_antitone_basis
  have ht : ∀ n : ℕ, ∃ t : ℝ, 0 < t ∧ t • RealDirectSum.single n 1 ∈ u n := by
    intro n
    have hc : Tendsto (fun t : ℝ ↦ t • RealDirectSum.single n 1) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous (fun t : ℝ ↦ t • RealDirectSum.single n 1) :=
        continuous_id.smul continuous_const
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    obtain ⟨t, ht1, ht2⟩ := ((hc.eventually (hu.mem n)).and self_mem_nhdsWithin).exists
    exact ⟨t, ht2, ht1⟩
  choose t htpos htmem using ht
  have hbox : RealDirectSum.openBox 0 t ∈ 𝓝 (0 : RealDirectSum) :=
    (RealDirectSum.isOpen_openBox 0 t).mem_nhds (RealDirectSum.mem_openBox_self 0 htpos)
  obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp hbox
  have := hn (htmem n) n
  simp [RealDirectSum.smul_apply, RealDirectSum.single_apply, RealDirectSum.zero_apply,
    abs_of_pos (htpos n)] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5708

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.ScheduledLine
section _Consolidated_010

/-!
# A locally Euclidean space without a countable cover by Hausdorff subspaces

A schedule can have infinitely many events converging to a time from
the left. At the limiting time one can still prescribe an arbitrary
label. A diagonal choice of the preceding history obstructs every
proposed countable cover by Hausdorff subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScheduledLine

/-- Every time is followed by an open interval of silence. -/
def Gaps (F : ℝ → ℝ) : Prop := ∀ t : ℝ, ∃ v > t, ∀ u ∈ Ioo t v, F u = 0

/-- An admissible assignment of real labels to times. -/
abbrev Schedule := {F : ℝ → ℝ // Gaps F}

/-- Current time together with the recorded history through this time. -/
@[ext]
structure Space where
  /-- Time. -/
  time : ℝ
  /-- Recorded labels. -/
  hist : ℝ → ℝ
  /-- There are gaps immediately on the right. -/
  gaps : Gaps hist
  /-- No future labels have been recorded. -/
  past : ∀ u > time, hist u = 0

/-- Follow a schedule, recording the labels through time t. -/
def branch (F : Schedule) (t : ℝ) : Space where
  time := t
  hist := fun u ↦ if u ≤ t then F.val u else 0
  gaps := by
    intro x
    obtain ⟨v, hv, h⟩ := F.property x
    exact ⟨v, hv, fun u hu ↦ by simp [h u hu]⟩
  past := fun u hu ↦ ite_eq_right hu.not_ge

private theorem at_time (F : Schedule) (x : Space)
    (h : ∀ u ≤ x.time, F.val u = x.hist u) : branch F x.time = x := by
  refine Space.ext rfl (funext fun u ↦ ?_)
  by_cases hu : u ≤ x.time
  · exact (ite_eq_left hu).trans (h u hu)
  · exact (ite_eq_right hu).trans (x.past u (lt_of_not_ge hu)).symm

private theorem through (x : Space) : branch ⟨x.hist, x.gaps⟩ x.time = x :=
  at_time _ _ (fun _ _ ↦ rfl)

private def silent : Schedule := ⟨fun _ ↦ 0, fun t ↦ ⟨t+1, by linarith, fun _ _ ↦ rfl⟩⟩

instance : Nontrivial Space :=
  ⟨branch silent 0, branch silent 1, fun h ↦ zero_ne_one (congrArg Space.time h)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ F, IsOpen (branch F ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hU hV := fun F ↦ (hU F).inter (hV F)
  isOpen_sUnion S h := by
    intro F
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ h U hu F

private theorem op {U : Set Space} : IsOpen U ↔ ∀ F, IsOpen (branch F ⁻¹' U) := Iff.rfl

private theorem branch_inj (F : Schedule) : Function.Injective (branch F) :=
  fun _ _ h ↦ congrArg Space.time h

private theorem open_agreement (F G : Schedule) : IsOpen {t | branch F t = branch G t} := by
  apply isOpen_iff_forall_mem_open.mpr
  intro t ht
  obtain ⟨v, hv, hf⟩ := F.property t
  obtain ⟨w, hw, hg⟩ := G.property t
  refine ⟨Iio (min v w), ?_, isOpen_Iio, lt_min hv hw⟩
  intro z hz
  refine Space.ext rfl (funext fun u ↦ ?_)
  have he : F.val u = G.val u ∨ z < u := by
    by_cases hu : u ≤ t
    · left
      have hh := congrFun (congrArg Space.hist (show branch F t = branch G t from ht)) u
      simpa [branch, hu] using hh
    by_cases h : u ≤ z
    · have h' := lt_min_iff.mp (h.trans_lt hz)
      exact Or.inl ((hf u ⟨lt_of_not_ge hu, h'.1⟩).trans (hg u ⟨lt_of_not_ge hu, h'.2⟩).symm)
    exact Or.inr (lt_of_not_ge h)
  rcases he with he | he
  · simp [branch, he]
  · simp [branch, he.not_ge]

/-- Each schedule gives an open embedding of the real line. -/
theorem embedding (F : Schedule) : IsOpenEmbedding (branch F) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ hu ↦ (op.mp hu) F) (branch_inj F) ?_
  intro U hu
  refine op.mpr fun G ↦ ?_
  have he : branch G ⁻¹' (branch F '' U) = U ∩ {t | branch F t = branch G t} := by
    ext t
    constructor
    · rintro ⟨u, h, he⟩
      obtain rfl : u = t := congrArg Space.time he
      exact ⟨h, he⟩
    exact fun h ↦ ⟨t, h.1, h.2⟩
  rw [he]
  exact hu.inter (open_agreement F G)

/-- The schedules supply real charts at all points. -/
theorem charts : LocalModels.Charts Space ℝ := by
  constructor
  intro x
  simpa only [through] using (LocalModels.self x.time).push (embedding ⟨x.hist, x.gaps⟩)

/-- A point has at most one preimage on each branch. -/
instance : T1Space Space := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  refine op.mpr fun F ↦ ?_
  rw [preimage_compl]
  exact ((subsingleton_singleton.preimage (branch_inj F)).isClosed).isOpen_compl

private structure State where
  x : Space
  bound : ℝ
  lt : x.time < bound

private def Next (s : State) (z : Space) : Prop :=
  s.x.time < z.time ∧ z.time < s.bound ∧ ∀ u ≤ s.x.time, z.hist u = s.x.hist u

private theorem later (s : State) : ∃ z : Space, Next s z := by
  obtain ⟨v, hv, hv'⟩ := exists_between s.lt
  refine ⟨branch ⟨s.x.hist, s.x.gaps⟩ v, hv, hv', fun u hu ↦ ?_⟩
  exact ite_eq_left (hu.trans hv.le)

private theorem step (s : State) (A : Set Space) :
    ∃ t : State, Next s t.x ∧ t.bound < s.bound ∧
      ((∃ z ∈ A, Next s z) → t.x ∈ A) := by
  obtain ⟨z, hz, ha⟩ : ∃ z, Next s z ∧ ((∃ z ∈ A, Next s z) → z ∈ A) := by
    by_cases h : ∃ z ∈ A, Next s z
    · obtain ⟨z, ha, hz⟩ := h
      exact ⟨z, hz, fun _ ↦ ha⟩
    obtain ⟨z, hz⟩ := later s
    exact ⟨z, hz, fun h' ↦ (h h').elim⟩
  obtain ⟨v, hv, hv'⟩ := exists_between hz.2.1
  exact ⟨⟨z, v, hv⟩, hz, hv', ha⟩

private theorem run (A : ℕ → Set Space) :
    ∃ s : ℕ → State, ∀ i, Next (s i) (s (i+1)).x ∧ (s (i+1)).bound < (s i).bound ∧
      ((∃ z ∈ A (Nat.unpair i).1, Next (s i) z) → (s (i+1)).x ∈ A (Nat.unpair i).1) := by
  choose f hf using step
  let s : ℕ → State := Nat.rec ⟨branch silent 0, 1, zero_lt_one⟩
    (fun i t ↦ f t (A (Nat.unpair i).1))
  exact ⟨s, fun i ↦ hf _ _⟩

private theorem fusion (s : ℕ → State) (h : ∀ i, Next (s i) (s (i + 1)).x)
    (hb : ∀ i, (s (i + 1)).bound < (s i).bound) :
    ∃ (L : ℝ) (F : ℝ → Schedule), Tendsto (fun i ↦ (s i).x.time) atTop (𝓝 L) ∧
      (∀ i, (s i).x.time < L ∧ L < (s i).bound) ∧
      (∀ r, (F r).val L = r) ∧
      (∀ r i u, u ≤ (s i).x.time → (F r).val u = (s i).x.hist u) := by
  let t : ℕ → ℝ := fun i ↦ (s i).x.time
  let L := ⨆ i, t i
  have hm : StrictMono t := strictMono_nat_of_lt_succ fun i ↦ (h i).1
  have hd : Antitone (fun i ↦ (s i).bound) := antitone_nat_of_succ_le fun i ↦ (hb i).le
  have ht (i j : ℕ) : t i < (s j).bound := by
    rcases le_total i j with h' | h'
    · exact (hm.monotone h').trans_lt (s j).lt
    · exact (s i).lt.trans_le (hd h')
  have hbd : BddAbove (range t) := ⟨(s 0).bound, by rintro _ ⟨i, rfl⟩; exact (ht i 0).le⟩
  have hl (i : ℕ) : t i < L := (hm (Nat.lt_succ_self i)).trans_le (le_ciSup hbd _)
  have hu (i : ℕ) : L < (s i).bound :=
    (ciSup_le fun j ↦ (ht j (i+1)).le).trans_lt (hb i)
  have persist {i j : ℕ} (e : i ≤ j) (u : ℝ) (he : u ≤ t i) :
      (s j).x.hist u = (s i).x.hist u := by
    induction j, e using Nat.le_induction with
    | base => rfl
    | succ j hij ih => exact ((h j).2.2 u (he.trans (hm.monotone hij))).trans ih
  have past (u : ℝ) : ∃ a : ℝ, ∀ i, u ≤ t i → a = (s i).x.hist u := by
    by_cases he : ∃ i, u ≤ t i
    · obtain ⟨i, hi⟩ := he
      refine ⟨(s i).x.hist u, fun j hj ↦ ?_⟩
      rcases le_total i j with e | e
      · exact (persist e u hi).symm
      exact persist e u hj
    exact ⟨0, fun i hi ↦ (he ⟨i, hi⟩).elim⟩
  choose H hH using past
  let f (r u : ℝ) := if u < L then H u else if u = L then r else 0
  have agrees (r : ℝ) (i : ℕ) (u : ℝ) (he : u ≤ t i) : f r u = (s i).x.hist u := by
    simpa [f, he.trans_lt (hl i)] using hH u i he
  have gaps (r : ℝ) : Gaps (f r) := by
    intro v
    by_cases hv : v < L
    · obtain ⟨i, hi⟩ := (lt_ciSup_iff hbd).mp hv
      obtain ⟨w, hw, hw'⟩ := (s i).x.gaps v
      refine ⟨min w (t i), lt_min hw hi, fun u hu' ↦ ?_⟩
      have e := lt_min_iff.mp hu'.2
      exact (agrees r i u e.2.le).trans (hw' u ⟨hu'.1, e.1⟩)
    have hn : L ≤ v := not_lt.mp hv
    refine ⟨v+1, by linarith, fun u hu' ↦ ?_⟩
    have he := hn.trans_lt hu'.1
    simp [f, he.not_gt, he.ne']
  exact ⟨L, fun r ↦ ⟨f r, gaps r⟩, tendsto_atTop_ciSup hm.monotone hbd,
    fun i ↦ ⟨hl i, hu i⟩, fun r ↦ by simp [f], agrees⟩

/-- There is no countable cover by Hausdorff subspaces. -/
theorem no_cover (A : ℕ → Set Space) (ha : (⋃ n, A n) = univ) :
    ¬∀ n, T2Space (A n) := by
  intro ht
  obtain ⟨s, hs⟩ := run A
  obtain ⟨L, F, hl, hb, hv, he⟩ := fusion s (fun i ↦ (hs i).1) (fun i ↦ (hs i).2.1)
  let x (r : ℝ) := branch (F r) L
  have hx (r : ℝ) (i : ℕ) : Next (s i) (x r) := by
    refine ⟨(hb i).1, (hb i).2, fun u hu ↦ ?_⟩
    exact (ite_eq_left (hu.trans (hb i).1.le)).trans (he r i u hu)
  have mem (r : ℝ) : ∃ n, x r ∈ A n :=
    mem_iUnion.mp (show x r ∈ ⋃ n, A n from ha.symm ▸ mem_univ _)
  choose colour hc using mem
  have hi : Function.Injective colour := by
    intro r r' h
    let n := colour r
    have hr : x r ∈ A n := hc r
    have hr' : x r' ∈ A n := by unfold n; rw [h]; exact hc r'
    let k (j : ℕ) := Nat.pair n j + 1
    have hk : Tendsto k atTop atTop := tendsto_atTop_mono
      (fun j ↦ (Nat.right_le_pair n j).trans (Nat.le_succ _)) tendsto_id
    have hz (j : ℕ) : (s (k j)).x ∈ A n := by
      have hstep := (hs (Nat.pair n j)).2.2
      rw [Nat.unpair_pair] at hstep
      exact hstep ⟨x r, hr, hx r _⟩
    let z : ℕ → A n := fun j ↦ ⟨(s (k j)).x, hz j⟩
    have tends (a : ℝ) (hmem : x a ∈ A n) :
        Tendsto z atTop (𝓝 (⟨x a, hmem⟩ : A n)) := by
      apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
      apply (((embedding (F a)).continuous.tendsto L).comp (hl.comp hk)).congr
      exact fun j ↦ at_time _ _ (he a (k j))
    have ht' := ht n
    have heq : x r = x r' := congrArg Subtype.val
      (tendsto_nhds_unique (tends r hr) (tends r' hr'))
    have hv' := congrFun (congrArg Space.hist heq) L
    simpa [x, branch, hv] using hv'
  exact not_countable hi.countable

/-- Every zero-dimensional subspace is Hausdorff, excluding countable dimension. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace Space := by
  intro h
  obtain ⟨A, ha, hd⟩ := h.out
  apply no_cover A ha
  intro n
  refine ⟨fun x y hxy ↦ ?_⟩
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp (hd n)
  obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ ({y}ᶜ : Set (A n)) from hxy) isClosed_singleton.isOpen_compl
  exact ⟨U, Uᶜ, hu.isOpen, hu.isClosed.isOpen_compl, hx, fun h' ↦ hs h' rfl,
    disjoint_compl_right⟩

end TopologyByExample.ScheduledLine

end

end _Consolidated_010
