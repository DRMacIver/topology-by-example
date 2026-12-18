/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.ClusterSequenceBase
import all TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.EuclideanCharts

/-!
# `TopologyByExample.Spaces.LeafBundle025`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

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
  simp only [elapsed, branch, empty, empty_subset, inf_of_le_left, insert_empty_eq,
      csInf_singleton, sub_self]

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
    simp only [empty_subset, inf_of_le_left, mem_empty_iff_false, mem_Iic,
        not_le.mpr (show t < x from ht), not_false_eq_true, singleton_inter_of_notMem]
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
  simp only [OrderIso.addRight_apply, image_add_right, neg_neg, symmDiff_self, bot_eq_empty,
      preimage_empty, empty_subset, inf_of_le_left]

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
      simp only [h, branch, empty, empty_subset, inf_of_le_left]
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

-- Source: TopologyByExample.Spaces.CircleLineHalfPlaneClusterSequence
section _Consolidated_002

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
    ext; have := congrArg Subtype.val this; dsimp only at this; linarith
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
    ext; have := congrArg Subtype.val this; dsimp only at this; linarith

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
  simpa only [Int.cast_zero, zero_mul, add_zero] using hk'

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
    · dsimp only [circleParam]; linarith
    · dsimp only [circleParam]; linarith
  · push Not at hnonneg
    refine ⟨w.arg + 2 * Real.pi, ⟨by linarith [Complex.neg_pi_lt_arg w], by linarith⟩, ?_⟩
    ext
    · exact hx.symm
    · dsimp only [circleParam]; rw [Real.cos_add_two_pi]; linarith
    · dsimp only [circleParam]; rw [Real.sin_add_two_pi]; linarith

/-- Injective arc along the `n`-th circle `C_n`. -/
def circleArc (n : ℤ) (θ₁ θ₂ : ℝ) : Path (circleParam n θ₁) (circleParam n θ₂) where
  toFun t := circleParam n ((1 - (t : ℝ)) * θ₁ + (t : ℝ) * θ₂)
  continuous_toFun := (continuous_circleParam n).comp (by fun_prop)
  source' := by simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]
  target' := by simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add]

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
      simp only [this, Real.sqrt_one])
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
      change (range p ∩ ∅).Finite; simp only [empty_subset, inf_of_le_right, finite_empty])⟩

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
            dsimp only [clusterData, CircleLineHalfPlane.dPt]; positivity)
        rwa [← this]
      have hsub : range clusterData.d \ (CircleLineHalfPlane.circleProj n ⁻¹' V) = ∅ := by
        ext u
        simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
        rintro ⟨m, rfl⟩
        have : CircleLineHalfPlane.circleProj n (clusterData.d m) = 1 :=
          CircleLineHalfPlane.circleProjFun_eq_one_of_nonneg n (by
            dsimp only [clusterData, CircleLineHalfPlane.dPt]; positivity)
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
      dsimp only [CircleLineHalfPlane.circleIncl, ContinuousMap.coe_mk]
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
      dsimp only [CircleLineHalfPlane.circleIncl, ContinuousMap.coe_mk]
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
end _Consolidated_002

-- Source: TopologyByExample.Spaces.FortRows
section _Consolidated_003

/-!
# A space of uncountable rows and one limit point

All countable sets are closed. The positive rows form a cozero set,
but a disjoint cozero set can cover only countably much of the bottom row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FortRows

/-- The rows and one additional point. -/
inductive Space
  | pt (n : ℕ) (x : ℝ)
  | tip

open Space

instance : Nontrivial Space := ⟨pt 0 0, tip, by simp only [ne_eq, reduceCtorEq, not_false_eq_true]⟩

/-- Each neighbourhood meets the bottom row and every sufficiently high row
in a cocountable set. -/
def Open (U : Set Space) : Prop := tip ∈ U → ∃ N : ℕ,
  ∀ n : ℕ, n = 0 ∨ N < n → {x | pt n x ∉ U}.Countable

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := by
    intro _
    exact ⟨0, fun _ _ ↦ by simp only [mem_univ, not_true_eq_false, ofPred_false, countable_empty]⟩
  isOpen_inter U V hu hv h := by
    obtain ⟨i, hi⟩ := hu h.1
    obtain ⟨j, hj⟩ := hv h.2
    refine ⟨max i j, fun n hn ↦ ?_⟩
    refine ((hi n (by omega)).union (hj n (by omega))).mono ?_
    intro x hx
    exact or_iff_not_imp_left.mpr fun hn hm ↦ hx ⟨Classical.byContradiction hn, hm⟩
  isOpen_sUnion U hu h := by
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    obtain ⟨N, hn⟩ := hu V hv ht
    refine ⟨N, fun n h ↦ (hn n h).mono ?_⟩
    intro x hx he
    exact hx (mem_sUnion.mpr ⟨_, hv, he⟩)

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

private theorem isolated {U : Set Space} (h : tip ∉ U) : IsOpen U :=
  op.mpr fun ht ↦ (h ht).elim

instance : CountableSetsClosed Space := by
  constructor
  intro A ha
  refine isOpen_compl_iff.mp (op.mpr fun _ ↦ ⟨0, fun n _ ↦ ?_⟩)
  have hi : Function.Injective (pt n) := fun _ _ h ↦ (pt.inj h).2
  simp only [notMem_compl_iff]
  exact ha.preimage hi

instance : AlmostDiscreteSpace Space := by
  refine ⟨tip, ?_, ?_⟩
  · intro h
    obtain ⟨_, h'⟩ := op.mp h rfl
    exact not_countable_univ (by simpa using h' 0 (Or.inl rfl))
  rintro (_ | _) h
  · exact isolated (by simp only [mem_singleton_iff, reduceCtorEq, not_false_eq_true])
  exact (h rfl).elim

private def row (n : ℕ) := range (pt (n + 1))

private theorem row_clopen (n) : IsClopen (row n) := by
  refine ⟨isOpen_compl_iff.mp (op.mpr fun _ ↦ ?_), isolated (by simp [row])⟩
  refine ⟨n + 1, fun m hm ↦ ?_⟩
  have h : n + 1 ≠ m := by omega
  simp only [row, mem_compl_iff, mem_range, pt.injEq, h, false_and, exists_const,
      not_false_eq_true, not_true_eq_false, ofPred_false, countable_empty]

/-- Any disjoint cozero set leaves uncountably many bottom points uncovered. -/
theorem not_cozero : ¬ CozeroComplementedSpace Space := by
  intro h
  let U := ⋃₀ range row
  have hu : IsCozero U := isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun n ↦ clopen_zero (row_clopen n).compl)
  have ht : tip ∈ closure U := by
    refine mem_closure_iff.mpr fun V hv hm ↦ ?_
    obtain ⟨n, hn⟩ := op.mp hv hm
    by_contra he
    apply not_countable_univ (α := ℝ)
    refine (hn (n + 1) (Or.inr (by omega))).mono ?_
    intro x _ hx
    exact he ⟨_, hx, mem_sUnion.mpr ⟨_, mem_range_self n, mem_range_self x⟩⟩
  obtain ⟨V, hv, hd, hden⟩ := h.out U hu
  have hh := CozeroMore.miss hd hv ht
  obtain ⟨S, hs, hc, hS⟩ := CozeroMore.closed_cover hv
  have hcount : (pt 0 ⁻¹' V).Countable := by
    rw [← hS, preimage_sUnion]
    refine hs.biUnion fun s hm ↦ ?_
    have he : tip ∉ s := fun ht ↦ hh (hS ▸ subset_sUnion_of_mem hm ht)
    obtain ⟨_, hn⟩ := op.mp (hc s hm).isOpen_compl he
    have h₀ := hn 0 (Or.inl rfl)
    simp only [notMem_compl_iff] at h₀
    exact h₀
  apply not_countable_univ (α := ℝ)
  refine hcount.mono fun x _ ↦ ?_
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp (hden (pt 0 x)) {pt 0 x} (isolated (by simp)) rfl
  rcases hx with hx | hx
  · obtain ⟨_, ⟨n, rfl⟩, y, hy⟩ := mem_sUnion.mp hx
    simp only [pt.injEq, Nat.add_eq_zero_iff, one_ne_zero, and_false, false_and] at hy
  exact hx

end TopologyByExample.FortRows

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.FortSeparation
section _Consolidated_004

/-!
# Two disjoint cozero sets with intersecting closures

Separate the positive rows according to the parity of their indices.
Each union is a cozero set accumulating at the extra point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.FortRows

open Space

private def rows (i : ℕ) := ⋃₀ range (fun n : ℕ ↦ row (2 * n + i))

private theorem isCozero_rows (i : ℕ) : IsCozero (rows i) :=
  isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun _ ↦ clopen_zero (row_clopen _).compl)

private theorem tip_mem (i : ℕ) : tip ∈ closure (rows i) := by
  refine mem_closure_iff.mpr fun V hv hm ↦ ?_
  obtain ⟨n, hn⟩ := op.mp hv hm
  by_contra he
  apply not_countable_univ (α := ℝ)
  refine (hn (2 * n + i + 1) (Or.inr (by omega))).mono ?_
  intro x _ hx
  exact he ⟨_, hx, mem_sUnion.mpr ⟨_, mem_range_self n, mem_range_self x⟩⟩

/-- The two unions of alternate rows are disjoint with a common limit. -/
theorem not_f_space : ¬ FSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := cozero_repr (isCozero_rows 0)
  obtain ⟨g, hg⟩ := cozero_repr (isCozero_rows 1)
  have hd : Disjoint (rows 0) (rows 1) := by
    apply disjoint_left.mpr
    intro z h₀ h₁
    obtain ⟨_, ⟨n, rfl⟩, x, rfl⟩ := mem_sUnion.mp h₀
    obtain ⟨_, ⟨m, rfl⟩, y, hy⟩ := mem_sUnion.mp h₁
    have he := (pt.inj hy).1
    omega
  have hh := h.out f g (by rwa [hf, hg])
  rw [hf, hg] at hh
  exact disjoint_left.mp hh (tip_mem 0) (tip_mem 1)

end TopologyByExample.FortRows

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.ManyLines
section _Consolidated_005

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
end _Consolidated_005

-- Source: TopologyByExample.Spaces.SumOfEuclideanSpaces
section _Consolidated_006

/-!
# Disjoint sum of Euclidean spaces

The topological disjoint union `Σ n : ℕ, (Fin (n + 1) → ℝ)` of the finite-dimensional Euclidean
spaces `ℝⁿ` for `n ≥ 1`.

Each summand `ℝⁿ` is strongly locally homogeneous via radial pushes supported on open balls, so
the disjoint sum is strongly locally homogeneous. Every summand `ℝⁿ` is finite-dimensional, while
`[0, 1]^(D + 1)` does not have covering dimension at most `D`; since autohomeomorphisms carry
connected components homeomorphically onto connected components, the space has infinitely many
homeomorphism orbits.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SumOfEuclideanSpaces

/-- The `n`-th summand `ℝ^(n + 1)`. -/
abbrev Fiber (n : ℕ) : Type := Fin (n + 1) → ℝ

/-- The disjoint sum of `ℝ^(n + 1)` over all `n : ℕ`. -/
abbrev Space : Type := Sigma Fiber

instance : Nonempty Space := ⟨⟨0, 0⟩⟩

instance : Nontrivial Space := ⟨⟨⟨0, 0⟩, ⟨1, 0⟩, fun h ↦ by cases h⟩⟩

/-! ### Strong local homogeneity of `Fin (n + 1) → ℝ` and `Space` -/

/-- The radial push `x ↦ x + max (1 - ‖x‖) 0 • a` on `Fin (n + 1) → ℝ`. -/
noncomputable def radialPushFun {n : ℕ} (a : Fin (n + 1) → ℝ) (x : Fin (n + 1) → ℝ) :
    Fin (n + 1) → ℝ :=
  x + max (1 - ‖x‖) 0 • a

theorem continuous_radialPushFun {n : ℕ} (a : Fin (n + 1) → ℝ) :
    Continuous (radialPushFun a) := by
  unfold radialPushFun
  fun_prop

theorem radialPushFun_zero {n : ℕ} (a : Fin (n + 1) → ℝ) : radialPushFun a 0 = a := by
  simp only [radialPushFun, norm_zero, sub_zero, zero_le_one, sup_of_le_left, one_smul, zero_add]

theorem radialPushFun_of_one_le_norm {n : ℕ} (a x : Fin (n + 1) → ℝ) (hx : 1 ≤ ‖x‖) :
    radialPushFun a x = x := by
  have hmax : max (1 - ‖x‖) 0 = 0 := max_eq_right (by linarith)
  simp only [radialPushFun, hmax, zero_smul, add_zero]

theorem norm_radialPushFun_le_one {n : ℕ} {a x : Fin (n + 1) → ℝ} (ha : ‖a‖ < 1) (hx : ‖x‖ ≤ 1) :
    ‖radialPushFun a x‖ ≤ 1 := by
  have hmax : max (1 - ‖x‖) 0 = 1 - ‖x‖ := max_eq_left (by linarith)
  calc
    ‖radialPushFun a x‖ = ‖x + (1 - ‖x‖) • a‖ := by rw [radialPushFun, hmax]
    _ ≤ ‖x‖ + ‖(1 - ‖x‖) • a‖ := norm_add_le _ _
    _ = ‖x‖ + (1 - ‖x‖) * ‖a‖ := by rw [norm_smul, Real.norm_of_nonneg (by linarith)]
    _ ≤ ‖x‖ + (1 - ‖x‖) * 1 := by gcongr
    _ = 1 := by ring

theorem radialPushFun_injective {n : ℕ} {a : Fin (n + 1) → ℝ} (ha : ‖a‖ < 1) :
    Function.Injective (radialPushFun a) := by
  intro x y hxy
  have hsub : x - y = (max (1 - ‖y‖) 0 - max (1 - ‖x‖) 0) • a := by
    have h1 : x + max (1 - ‖x‖) 0 • a = y + max (1 - ‖y‖) 0 • a := hxy
    rw [sub_smul]
    exact eq_sub_of_add_eq (by rw [sub_add_eq_add_sub, h1, add_sub_cancel_left])
  have hdiff : |max (1 - ‖y‖) 0 - max (1 - ‖x‖) 0| ≤ ‖x - y‖ := by
    have h1 : |max (1 - ‖y‖) 0 - max (1 - ‖x‖) 0| ≤ |(1 - ‖y‖) - (1 - ‖x‖)| :=
      abs_max_sub_max_le_abs (1 - ‖y‖) (1 - ‖x‖) 0
    have h2 : |(1 - ‖y‖) - (1 - ‖x‖)| = |‖x‖ - ‖y‖| := by ring_nf
    exact h1.trans (h2 ▸ abs_norm_sub_norm_le x y)
  have hle : ‖x - y‖ ≤ ‖x - y‖ * ‖a‖ := by
    calc
      ‖x - y‖ = |max (1 - ‖y‖) 0 - max (1 - ‖x‖) 0| * ‖a‖ := by
        rw [hsub, norm_smul, Real.norm_eq_abs]
      _ ≤ ‖x - y‖ * ‖a‖ := mul_le_mul_of_nonneg_right hdiff (norm_nonneg a)
  have hzero : ‖x - y‖ = 0 := by nlinarith [norm_nonneg (x - y)]
  exact sub_eq_zero.mp (norm_eq_zero.mp hzero)

theorem radialPushFun_surjOn_closedBall {n : ℕ} {a : Fin (n + 1) → ℝ} (ha : ‖a‖ < 1) :
    MapsTo (radialPushFun a) (Metric.closedBall 0 1) (Metric.closedBall 0 1) ∧
    SurjOn (radialPushFun a) (Metric.closedBall 0 1) (Metric.closedBall 0 1) := by
  refine ⟨fun x hx ↦ ?_, fun y hy ↦ ?_⟩
  · rw [Metric.mem_closedBall, dist_zero_right] at hx ⊢
    exact norm_radialPushFun_le_one ha hx
  · rw [Metric.mem_closedBall, dist_zero_right] at hy
    let h : ℝ → ℝ := fun t ↦ t - ‖y - (1 - t) • a‖
    have hcont : ContinuousOn h (Icc 0 1) := by
      have : Continuous h := by unfold h; fun_prop
      exact this.continuousOn
    have h0 : h 0 ≤ 0 := by simp only [zero_sub, sub_zero, one_smul, Left.neg_nonpos_iff,
        norm_nonneg, h]
    have h1 : 0 ≤ h 1 := by simp only [sub_self, zero_smul, sub_zero, sub_nonneg, hy, h]
    obtain ⟨t, ht, htz⟩ := intermediate_value_Icc (zero_le_one : (0 : ℝ) ≤ 1) hcont ⟨h0, h1⟩
    have hnorm : ‖y - (1 - t) • a‖ = t := by
      have : t - ‖y - (1 - t) • a‖ = 0 := htz
      linarith
    refine ⟨y - (1 - t) • a, ?_, ?_⟩
    · rw [Metric.mem_closedBall, dist_zero_right, hnorm]
      exact ht.2
    · have hmax : max (1 - ‖y - (1 - t) • a‖) 0 = 1 - t := by
        rw [hnorm]
        exact max_eq_left (by linarith [ht.2])
      rw [radialPushFun, hmax, sub_add_cancel]

/-- A homeomorphism of `Fin (n + 1) → ℝ` sending `0` to `a` (for `‖a‖ < 1`) and fixing every point
outside the open unit ball. -/
noncomputable def radialPushHomeomorph {n : ℕ} (a : Fin (n + 1) → ℝ) (ha : ‖a‖ < 1) :
    (Fin (n + 1) → ℝ) ≃ₜ (Fin (n + 1) → ℝ) := by
  classical
  have ⟨hmaps, hsurj⟩ := radialPushFun_surjOn_closedBall ha
  let fBall : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 →
      Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 :=
    fun x ↦ ⟨radialPushFun a x.val, hmaps x.property⟩
  have hfBall_cont : Continuous fBall :=
    ((continuous_radialPushFun a).comp continuous_subtypeVal).subtype_mk _
  have hfBall_bij : Function.Bijective fBall := by
    refine ⟨fun x y hxy ↦ Subtype.ext (radialPushFun_injective ha (congrArg Subtype.val hxy)),
      fun y ↦ ?_⟩
    obtain ⟨x, hx, hxy⟩ := hsurj y.property
    exact ⟨⟨x, hx⟩, Subtype.ext hxy⟩
  haveI : CompactSpace (Metric.closedBall (0 : Fin (n + 1) → ℝ) 1) :=
    isCompact_iff_compactSpace.mp (isCompact_closedBall 0 1)
  let eBall : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 ≃ₜ
      Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 :=
    (Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective fBall hfBall_bij) hfBall_cont)
  have heBall_apply (x : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1) :
      (eBall x).val = radialPushFun a x.val := rfl
  have heBall_symm_boundary (y : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1) (hy : ‖y.val‖ = 1) :
      (eBall.symm y).val = y.val := by
    have hfix : eBall y = y := Subtype.ext (radialPushFun_of_one_le_norm a y.val hy.ge)
    have := congrArg (fun z ↦ (eBall.symm z).val) hfix
    simpa only [Homeomorph.symm_apply_apply] using this.symm
  let invF : (Fin (n + 1) → ℝ) → (Fin (n + 1) → ℝ) :=
    fun y ↦ if h : y ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 then (eBall.symm ⟨y, h⟩).val else y
  have hleft : Function.LeftInverse invF (radialPushFun a) := by
    intro x
    by_cases hx : x ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1
    · have hfx : radialPushFun a x ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 := hmaps hx
      simp only [invF, hfx, ↓reduceDIte]
      have : (⟨radialPushFun a x, hfx⟩ : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1) =
          eBall ⟨x, hx⟩ := rfl
      rw [this, eBall.symm_apply_apply]
    · have hge : 1 ≤ ‖x‖ := by
        rw [Metric.mem_closedBall, dist_zero_right] at hx
        linarith
      have hfix : radialPushFun a x = x := radialPushFun_of_one_le_norm a x hge
      rw [hfix]
      exact dite_eq_right hx
  have hright : Function.RightInverse invF (radialPushFun a) := by
    intro y
    by_cases hy : y ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1
    · simp only [invF, hy, ↓reduceDIte]
      have := congrArg Subtype.val (eBall.apply_symm_apply ⟨y, hy⟩)
      exact this
    · have hge : 1 ≤ ‖y‖ := by
        rw [Metric.mem_closedBall, dist_zero_right] at hy
        linarith
      simp only [invF, hy, ↓reduceDIte]
      exact radialPushFun_of_one_le_norm a y hge
  have hinv_cont : Continuous invF := by
    let C₁ : Set (Fin (n + 1) → ℝ) := Metric.closedBall 0 1
    let C₂ : Set (Fin (n + 1) → ℝ) := {y | 1 ≤ ‖y‖}
    have hC₁ : IsClosed C₁ := Metric.isClosed_closedBall
    have hC₂ : IsClosed C₂ := isClosed_le continuous_const continuous_norm
    have hcov : C₁ ∪ C₂ = univ := by
      ext y
      simp only [mem_union, C₁, C₂, Metric.mem_closedBall, dist_zero_right, mem_ofPred_eq,
        mem_univ, iff_true]
      exact le_total ‖y‖ 1
    have hcont₁ : ContinuousOn invF C₁ := by
      have hfun : Continuous (fun y : C₁ ↦ (eBall.symm y).val) :=
        continuous_subtypeVal.comp eBall.symm.continuous
      rw [continuousOn_iff_continuous_domRestrict]
      refine hfun.congr fun y ↦ ?_
      change (eBall.symm y).val = invF y.val
      have hy : y.val ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 := y.property
      simp only [invF, hy, ↓reduceDIte]
      rfl
    have hcont₂ : ContinuousOn invF C₂ := by
      refine continuousOn_id.congr fun y hy ↦ ?_
      by_cases h1 : y ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1
      · rw [show invF y = (eBall.symm ⟨y, h1⟩).val from dite_eq_left h1]
        have hnorm : ‖y‖ = 1 := le_antisymm (by simpa [Metric.mem_closedBall] using h1) hy
        exact heBall_symm_boundary ⟨y, h1⟩ hnorm
      · exact dite_eq_right h1
    rw [← continuousOn_univ, ← hcov]
    exact hcont₁.union_of_isClosed hcont₂ hC₁ hC₂
  exact
    { toFun := radialPushFun a
      invFun := invF
      left_inv := hleft
      right_inv := hright
      continuous_toFun := continuous_radialPushFun a
      continuous_invFun := hinv_cont }

theorem radialPushHomeomorph_zero {n : ℕ} (a : Fin (n + 1) → ℝ) (ha : ‖a‖ < 1) :
    radialPushHomeomorph a ha 0 = a :=
  radialPushFun_zero a

theorem radialPushHomeomorph_outside {n : ℕ} (a : Fin (n + 1) → ℝ) (ha : ‖a‖ < 1)
    {x : Fin (n + 1) → ℝ} (hx : 1 ≤ ‖x‖) :
    radialPushHomeomorph a ha x = x :=
  radialPushFun_of_one_le_norm a x hx

/-- Every Euclidean space `Fin (n + 1) → ℝ` is strongly locally homogeneous. -/
theorem finReal_stronglyLocallyHomogeneousSpace (n : ℕ) :
    StronglyLocallyHomogeneousSpace (Fin (n + 1) → ℝ) where
  out x W hWo hxW := by
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hWo x hxW
    refine ⟨Metric.ball x r, Metric.isOpen_ball, Metric.mem_ball_self hr, hball, fun a ha b hb ↦ ?_⟩
    let aff : (Fin (n + 1) → ℝ) ≃ₜ (Fin (n + 1) → ℝ) :=
      (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addLeft x)
    have haff_apply (y : Fin (n + 1) → ℝ) : aff y = x + r • y := rfl
    have haff_symm_apply (y : Fin (n + 1) → ℝ) : aff.symm y = r⁻¹ • (y - x) := by
      change r⁻¹ • (-x + y) = r⁻¹ • (y - x)
      rw [sub_eq_add_neg, add_comm (-x) y]
    have haff_zero : aff 0 = x := by simp only [haff_apply, smul_zero, add_zero]
    have hnorm_symm (u : Fin (n + 1) → ℝ) (hu : u ∈ Metric.ball x r) : ‖aff.symm u‖ < 1 := by
      rw [haff_symm_apply, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr.le)]
      rw [Metric.mem_ball, dist_eq_norm] at hu
      calc
        r⁻¹ * ‖u - x‖ < r⁻¹ * r := mul_lt_mul_of_pos_left hu (inv_pos.mpr hr)
        _ = 1 := inv_mul_cancel₀ hr.ne'
    let fa := radialPushHomeomorph (aff.symm a) (hnorm_symm a ha)
    let fb := radialPushHomeomorph (aff.symm b) (hnorm_symm b hb)
    let h : (Fin (n + 1) → ℝ) ≃ₜ (Fin (n + 1) → ℝ) :=
      (aff.symm.trans (fa.symm.trans fb)).trans aff
    refine ⟨h, ?_, ?_⟩
    · change aff (fb (fa.symm (aff.symm a))) = b
      have hfa0 : fa.symm (aff.symm a) = 0 := by
        rw [← radialPushHomeomorph_zero (aff.symm a) (hnorm_symm a ha)]
        exact fa.symm_apply_apply 0
      rw [hfa0, radialPushHomeomorph_zero, aff.apply_symm_apply]
    · intro z hz
      have hnorm_z : 1 ≤ ‖aff.symm z‖ := by
        rw [Metric.mem_ball, dist_eq_norm, not_lt] at hz
        rw [haff_symm_apply, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr.le)]
        calc
          1 = r⁻¹ * r := (inv_mul_cancel₀ hr.ne').symm
          _ ≤ r⁻¹ * ‖z - x‖ := mul_le_mul_of_nonneg_left hz (inv_nonneg.mpr hr.le)
      have hfa_fix : fa.symm (aff.symm z) = aff.symm z := by
        have h1 : fa (aff.symm z) = aff.symm z := radialPushHomeomorph_outside _ _ hnorm_z
        simpa only [Homeomorph.symm_apply_apply] using congrArg fa.symm h1.symm
      have hfb_fix : fb (aff.symm z) = aff.symm z := radialPushHomeomorph_outside _ _ hnorm_z
      change aff (fb (fa.symm (aff.symm z))) = z
      rw [hfa_fix, hfb_fix, aff.apply_symm_apply]

/-- Lift a homeomorphism of the `n`-th summand to a homeomorphism of `Space` acting as the identity
on all other summands. -/
def liftSummandHomeomorph (n : ℕ) (h : Fiber n ≃ₜ Fiber n) : Space ≃ₜ Space :=
  { toFun := fun p ↦ if hp : p.1 = n then ⟨n, h (hp ▸ p.2)⟩ else p
    invFun := fun p ↦ if hp : p.1 = n then ⟨n, h.symm (hp ▸ p.2)⟩ else p
    left_inv := fun ⟨k, v⟩ ↦ by
      by_cases hk : k = n
      · subst hk
        let f : Space → Space := fun p ↦ if hp : p.1 = k then ⟨k, h (hp ▸ p.2)⟩ else p
        let g : Space → Space := fun p ↦ if hp : p.1 = k then ⟨k, h.symm (hp ▸ p.2)⟩ else p
        change g (f ⟨k, v⟩) = ⟨k, v⟩
        have hf : f ⟨k, v⟩ = ⟨k, h v⟩ := by simp only [f, ↓reduceDIte]
        rw [hf]
        simp only [g, ↓reduceDIte, h.symm_apply_apply]
      · simp only [hk, ↓reduceDIte]
    right_inv := fun ⟨k, v⟩ ↦ by
      by_cases hk : k = n
      · subst hk
        let f : Space → Space := fun p ↦ if hp : p.1 = k then ⟨k, h (hp ▸ p.2)⟩ else p
        let g : Space → Space := fun p ↦ if hp : p.1 = k then ⟨k, h.symm (hp ▸ p.2)⟩ else p
        change f (g ⟨k, v⟩) = ⟨k, v⟩
        have hg : g ⟨k, v⟩ = ⟨k, h.symm v⟩ := by simp only [g, ↓reduceDIte]
        rw [hg]
        simp only [f, ↓reduceDIte, h.apply_symm_apply]
      · simp only [hk, ↓reduceDIte]
    continuous_toFun := by
      rw [continuous_sigma_iff]
      intro k
      by_cases hk : k = n
      · subst hk
        have hcont : Continuous (fun a : Fiber k ↦ (⟨k, h a⟩ : Space)) :=
          (continuous_sigmaMk (i := k)).comp h.continuous
        exact hcont.congr fun a ↦ by simp only [↓reduceDIte]
      · have hcont : Continuous (fun a : Fiber k ↦ (⟨k, a⟩ : Space)) :=
          continuous_sigmaMk (i := k)
        exact hcont.congr fun a ↦ by simp only [hk, ↓reduceDIte]
    continuous_invFun := by
      rw [continuous_sigma_iff]
      intro k
      by_cases hk : k = n
      · subst hk
        have hcont : Continuous (fun a : Fiber k ↦ (⟨k, h.symm a⟩ : Space)) :=
          (continuous_sigmaMk (i := k)).comp h.symm.continuous
        exact hcont.congr fun a ↦ by simp only [↓reduceDIte]
      · have hcont : Continuous (fun a : Fiber k ↦ (⟨k, a⟩ : Space)) :=
          continuous_sigmaMk (i := k)
        exact hcont.congr fun a ↦ by simp only [hk, ↓reduceDIte] }

/-- The disjoint sum of Euclidean spaces is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneousSpace : StronglyLocallyHomogeneousSpace Space where
  out p W hWo hpW := by
    rcases p with ⟨n, x⟩
    have hWn : IsOpen (Sigma.mk (β := Fiber) n ⁻¹' W) :=
      hWo.preimage (continuous_sigmaMk (i := n))
    have hxn : x ∈ Sigma.mk (β := Fiber) n ⁻¹' W := hpW
    obtain ⟨U, hUo, hxU, hUW, hact⟩ :=
      (finReal_stronglyLocallyHomogeneousSpace n).out x _ hWn hxn
    let V : Set Space := Sigma.mk (β := Fiber) n '' U
    have hVo : IsOpen V :=
      (Topology.IsOpenEmbedding.sigmaMk (i := n) :
        Topology.IsOpenEmbedding (Sigma.mk (β := Fiber) n)).isOpenMap U hUo
    refine ⟨V, hVo, ⟨x, hxU, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hUW hy
    · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨h, hab, hfix⟩ := hact a ha b hb
      refine ⟨liftSummandHomeomorph n h, ?_, ?_⟩
      · simp only [liftSummandHomeomorph, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
          ↓reduceDIte, hab]
      · rintro ⟨k, z⟩ hz
        by_cases hk : k = n
        · subst hk
          have hzU : z ∉ U := fun hzU ↦ hz ⟨z, hzU, rfl⟩
          simp only [liftSummandHomeomorph, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
              ↓reduceDIte, hfix z hzU]
        · simp only [liftSummandHomeomorph, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hk,
            ↓reduceDIte]

/-! ### Finite dimensionality of `Fin n → ℝ` and infinitely many orbits -/

/-- The 1D open staggered tile: `(2k - 1, 2k + 1)` for `false` and `(2k, 2k + 2)` for `true`. -/
def realTileOpen (a : Bool) (k : ℤ) : Set ℝ :=
  if a then Ioo ((2 * k : ℤ) : ℝ) ((2 * k + 2 : ℤ) : ℝ)
  else Ioo ((2 * k - 1 : ℤ) : ℝ) ((2 * k + 1 : ℤ) : ℝ)

/-- The 1D closed staggered tile: `[2k - 1, 2k + 1]` for `false` and `[2k, 2k + 2]` for `true`. -/
def realTileClosed (a : Bool) (k : ℤ) : Set ℝ :=
  if a then Icc ((2 * k : ℤ) : ℝ) ((2 * k + 2 : ℤ) : ℝ)
  else Icc ((2 * k - 1 : ℤ) : ℝ) ((2 * k + 1 : ℤ) : ℝ)

theorem isOpen_realTileOpen (a : Bool) (k : ℤ) : IsOpen (realTileOpen a k) := by
  cases a <;> simp [realTileOpen, isOpen_Ioo]

theorem realTileOpen_subset_closed (a : Bool) (k : ℤ) : realTileOpen a k ⊆ realTileClosed a k := by
  cases a <;> simp [realTileOpen, realTileClosed, Ioo_subset_Icc_self]

theorem realTileOpen_disjoint (a : Bool) {k₁ k₂ : ℤ} (hne : k₁ ≠ k₂) :
    Disjoint (realTileOpen a k₁) (realTileOpen a k₂) := by
  rw [Set.disjoint_left]
  intro x hx₁ hx₂
  cases a <;> simp only [realTileOpen, ↓reduceIte, Bool.false_eq_true, mem_Ioo] at hx₁ hx₂
  · have hlt : k₁ < k₂ ∨ k₂ < k₁ := lt_or_gt_of_ne hne
    rcases hlt with h | h <;> push_cast at hx₁ hx₂ <;>
      have : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) ∨ (k₂ : ℝ) + 1 ≤ (k₁ : ℝ) := by
        exact_mod_cast (show k₁ + 1 ≤ k₂ ∨ k₂ + 1 ≤ k₁ by omega)
    · have : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) := by exact_mod_cast (show k₁ + 1 ≤ k₂ by omega)
      linarith
    · have : (k₂ : ℝ) + 1 ≤ (k₁ : ℝ) := by exact_mod_cast (show k₂ + 1 ≤ k₁ by omega)
      linarith
  · have hlt : k₁ < k₂ ∨ k₂ < k₁ := lt_or_gt_of_ne hne
    rcases hlt with h | h <;> push_cast at hx₁ hx₂
    · have : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) := by exact_mod_cast (show k₁ + 1 ≤ k₂ by omega)
      linarith
    · have : (k₂ : ℝ) + 1 ≤ (k₁ : ℝ) := by exact_mod_cast (show k₂ + 1 ≤ k₁ by omega)
      linarith

theorem exists_realTileOpen_mem (x : ℝ) : ∃ a : Bool, ∃ k : ℤ, x ∈ realTileOpen a k := by
  have hm₁ : (⌊x⌋ : ℝ) ≤ x := Int.floor_le x
  have hm₂ : x < (⌊x⌋ : ℝ) + 1 := Int.lt_floor_add_one x
  rcases Int.even_or_odd' ⌊x⌋ with ⟨k, hk | hk⟩
  · rw [hk] at hm₁ hm₂
    by_cases h : ((2 * k : ℤ) : ℝ) < x
    · refine ⟨true, k, ?_⟩
      simp only [realTileOpen, ↓reduceIte, mem_Ioo]
      push_cast at h hm₂ ⊢
      exact ⟨h, by linarith⟩
    · refine ⟨false, k, ?_⟩
      simp only [realTileOpen, Bool.false_eq_true, ↓reduceIte, mem_Ioo]
      push_cast at h hm₁ ⊢
      exact ⟨by linarith, by linarith⟩
  · rw [hk] at hm₁ hm₂
    refine ⟨true, k, ?_⟩
    simp only [realTileOpen, ↓reduceIte, mem_Ioo]
    push_cast at hm₁ hm₂ ⊢
    exact ⟨by linarith, by linarith⟩

/-- An affine homeomorphism from `[a, b]` to `[0, 1]` when `a < b`. -/
noncomputable def iccHomeomorphUnitInterval {a b : ℝ} (hab : a < b) : Icc a b ≃ₜ I where
  toFun x := ⟨(x.val - a) / (b - a),
    div_nonneg (sub_nonneg.mpr x.property.1) (sub_pos.mpr hab).le,
    (div_le_one (sub_pos.mpr hab)).mpr (sub_le_sub_right x.property.2 a)⟩
  invFun t := ⟨a + (b - a) * (t : ℝ),
    ⟨by nlinarith [t.property.1], by nlinarith [t.property.2]⟩⟩
  left_inv x := Subtype.ext (by field_simp [(sub_pos.mpr hab).ne']; ring)
  right_inv t := Subtype.ext (by field_simp [(sub_pos.mpr hab).ne']; ring)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem realTileClosed_homeomorph (a : Bool) (k : ℤ) : Nonempty (realTileClosed a k ≃ₜ I) := by
  cases a
  · refine ⟨iccHomeomorphUnitInterval ?_⟩
    push_cast; linarith
  · refine ⟨iccHomeomorphUnitInterval ?_⟩
    push_cast; linarith

/-- Every finite-dimensional Euclidean space `Fin n → ℝ` has finite covering dimension. -/
theorem finiteDimensional_fin_real (n : ℕ) : FiniteDimensionalSpace (Fin n → ℝ) := by
  classical
  obtain ⟨d, hd⟩ := (CWComplexes.finiteDimensional_fin_unitInterval n).out
  refine ⟨Fintype.card (Fin n → Bool) * (d + 1), fun m U hUo hUcov ↦ ?_⟩
  let tileOpen (a : Fin n → Bool) (k : Fin n → ℤ) : Set (Fin n → ℝ) :=
    Set.univ.pi fun i ↦ realTileOpen (a i) (k i)
  let tileClosed (a : Fin n → Bool) (k : Fin n → ℤ) : Set (Fin n → ℝ) :=
    Set.univ.pi fun i ↦ realTileClosed (a i) (k i)
  have htile : ∀ (a : Fin n → Bool) (k : Fin n → ℤ), ∃ W : Fin m → Set (Fin n → ℝ),
      (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i ∩ tileOpen a k) ∧
      (⋃ i, W i) = tileOpen a k ∧
      ∀ p : Fin n → ℝ, {i : Fin m | p ∈ W i}.ncard ≤ d + 1 := by
    intro a k
    let e : ∀ j : Fin n, realTileClosed (a j) (k j) ≃ₜ I :=
      fun j ↦ (realTileClosed_homeomorph (a j) (k j)).some
    let K := tileClosed a k
    let O := tileOpen a k
    have hOK : O ⊆ K := Set.pi_mono fun j _ ↦ realTileOpen_subset_closed (a j) (k j)
    have hOo : IsOpen O := isOpen_set_pi finite_univ fun j _ ↦ isOpen_realTileOpen (a j) (k j)
    let eK : K ≃ₜ (Fin n → I) :=
      { toFun := fun p j ↦ e j ⟨p.val j, p.property j trivial⟩
        invFun := fun q ↦ ⟨fun j ↦ ((e j).symm (q j)).val, fun j _ ↦ ((e j).symm (q j)).property⟩
        left_inv := fun p ↦ Subtype.ext (funext fun j ↦ by
          have := (e j).symm_apply_apply ⟨p.val j, p.property j trivial⟩
          exact congrArg Subtype.val this)
        right_inv := fun q ↦ funext fun j ↦ by simp only [Subtype.coe_eta,
            Homeomorph.apply_symm_apply]
        continuous_toFun := continuous_pi fun j ↦
          (e j).continuous.comp (((continuous_apply j).comp continuous_subtypeVal).subtype_mk _)
        continuous_invFun := (continuous_pi fun j ↦
          continuous_subtypeVal.comp
            ((e j).symm.continuous.comp (continuous_apply j))).subtype_mk _ }
    have hKdim : CoveringDimLe K d := Homeomorph.coveringDimLe_of_homeomorph eK.symm hd
    let UK : Fin m → Set K := fun i ↦ Subtype.val ⁻¹' U i
    have hUKo : ∀ i, IsOpen (UK i) := fun i ↦ (hUo i).preimage continuous_subtypeVal
    have hUKcov : (⋃ i, UK i) = univ := by
      ext p
      simp only [mem_iUnion, mem_univ, iff_true, UK, mem_preimage]
      exact mem_iUnion.mp (hUcov ▸ mem_univ p.val)
    obtain ⟨VK, hVKo, hVKsub, hVKcov, hVKord⟩ := hKdim m UK hUKo hUKcov
    let W : Fin m → Set (Fin n → ℝ) := fun i ↦ (Subtype.val '' VK i) ∩ O
    refine ⟨W, ?_, ?_, ?_, ?_⟩
    · intro i
      obtain ⟨G, hGo, hGpre⟩ := isOpen_induced_iff.mp (hVKo i)
      have hWeq : W i = G ∩ O := by
        ext p
        simp only [W, mem_inter_iff, mem_image]
        constructor
        · rintro ⟨⟨q, hq, rfl⟩, hpO⟩
          have hqG : q ∈ Subtype.val ⁻¹' G := hGpre.symm ▸ hq
          exact ⟨hqG, hpO⟩
        · rintro ⟨hpG, hpO⟩
          exact ⟨⟨⟨p, hOK hpO⟩, hGpre ▸ hpG, rfl⟩, hpO⟩
      rw [hWeq]
      exact hGo.inter hOo
    · intro i p ⟨⟨q, hq, hqp⟩, hpO⟩
      exact ⟨hqp ▸ hVKsub i hq, hpO⟩
    · ext p
      simp only [mem_iUnion, W, mem_inter_iff, mem_image]
      constructor
      · rintro ⟨_, _, hpO⟩; exact hpO
      · intro hpO
        have hmem : (⟨p, hOK hpO⟩ : K) ∈ ⋃ i, VK i := hVKcov ▸ mem_univ _
        obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
        exact ⟨i, ⟨⟨p, hOK hpO⟩, hi, rfl⟩, hpO⟩
    · intro p
      by_cases hpO : p ∈ O
      · have hsub : {i : Fin m | p ∈ W i} ⊆ {i : Fin m | (⟨p, hOK hpO⟩ : K) ∈ VK i} := by
          rintro i ⟨⟨q, hq, hqp⟩, -⟩
          have : q = ⟨p, hOK hpO⟩ := Subtype.ext hqp
          exact this ▸ hq
        exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hVKord ⟨p, hOK hpO⟩)
      · have hempty : {i : Fin m | p ∈ W i} = ∅ := by
          ext i
          simp only [mem_ofPred_eq, W, mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
          intro _; exact hpO
        rw [hempty, Set.ncard_empty]
        exact Nat.zero_le _
  choose W hWo hWsub hWcov hWord using htile
  let V : Fin m → Set (Fin n → ℝ) := fun i ↦ ⋃ (a : Fin n → Bool) (k : Fin n → ℤ), W a k i
  refine ⟨V, fun i ↦ isOpen_iUnion fun a ↦ isOpen_iUnion fun k ↦ hWo a k i, ?_, ?_, ?_⟩
  · intro i p hp
    obtain ⟨a, hp⟩ := mem_iUnion.mp hp
    obtain ⟨k, hp⟩ := mem_iUnion.mp hp
    exact (hWsub a k i hp).1
  · ext p
    simp only [mem_iUnion, mem_univ, iff_true, V]
    choose a k hak using fun j : Fin n ↦ exists_realTileOpen_mem (p j)
    have hpO : p ∈ tileOpen a k := fun j _ ↦ hak j
    have hpW : p ∈ ⋃ i, W a k i := (hWcov a k).symm ▸ hpO
    obtain ⟨i, hi⟩ := mem_iUnion.mp hpW
    exact ⟨i, a, k, hi⟩
  · intro p
    have hdisj (a : Fin n → Bool) {k₁ k₂ : Fin n → ℤ} (hp₁ : p ∈ tileOpen a k₁)
        (hp₂ : p ∈ tileOpen a k₂) : k₁ = k₂ := by
      ext j
      by_contra hne
      exact Set.disjoint_left.mp (realTileOpen_disjoint (a j) hne) (hp₁ j trivial) (hp₂ j trivial)
    have hcard_a (a : Fin n → Bool) :
        {i : Fin m | ∃ k, p ∈ W a k i}.ncard ≤ d + 1 := by
      by_cases hex : ∃ k, p ∈ tileOpen a k
      · obtain ⟨k₀, hk₀⟩ := hex
        have hsub : {i : Fin m | ∃ k, p ∈ W a k i} ⊆ {i : Fin m | p ∈ W a k₀ i} := by
          rintro i ⟨k, hki⟩
          have hk : k = k₀ := hdisj a (hWsub a k i hki).2 hk₀
          exact hk ▸ hki
        exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hWord a k₀ p)
      · have hempty : {i : Fin m | ∃ k, p ∈ W a k i} = ∅ := by
          ext i
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists]
          intro k hki
          exact hex ⟨k, (hWsub a k i hki).2⟩
        rw [hempty, Set.ncard_empty]
        exact Nat.zero_le _
    let S : Finset (Fin m) := Finset.univ.filter fun i ↦ p ∈ V i
    let Sa (a : Fin n → Bool) : Finset (Fin m) :=
      Finset.univ.filter fun i ↦ ∃ k, p ∈ W a k i
    have hScard : {i : Fin m | p ∈ V i}.ncard = S.card := by
      rw [Set.ncard_eq_toFinset_card']
      congr 1
      ext i
      simp only [toFinset_ofPred, Finset.mem_filter, Finset.mem_univ, true_and, S]
    have hSacard (a : Fin n → Bool) : (Sa a).card ≤ d + 1 := by
      have : {i : Fin m | ∃ k, p ∈ W a k i}.ncard = (Sa a).card := by
        rw [Set.ncard_eq_toFinset_card']
        congr 1
        ext i
        simp only [toFinset_ofPred, Finset.mem_filter, Finset.mem_univ, true_and, Sa]
      exact this ▸ hcard_a a
    have hSsub : S ⊆ Finset.univ.biUnion Sa := by
      intro i hi
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, V, mem_iUnion] at hi
      obtain ⟨a, k, hki⟩ := hi
      exact Finset.mem_biUnion.mpr ⟨a, Finset.mem_univ a,
        Finset.mem_filter.mpr ⟨Finset.mem_univ i, k, hki⟩⟩
    calc
      {i : Fin m | p ∈ V i}.ncard = S.card := hScard
      _ ≤ (Finset.univ.biUnion Sa).card := Finset.card_le_card hSsub
      _ ≤ ∑ a ∈ (Finset.univ : Finset (Fin n → Bool)), (Sa a).card := Finset.card_biUnion_le
      _ ≤ ∑ _a ∈ (Finset.univ : Finset (Fin n → Bool)), (d + 1) :=
            Finset.sum_le_sum fun a _ ↦ hSacard a
      _ = Fintype.card (Fin n → Bool) * (d + 1) := by simp only [Finset.sum_const,
          Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const,
          Fintype.card_fin, Nat.nsmul_eq_mul]
      _ ≤ Fintype.card (Fin n → Bool) * (d + 1) + 1 := Nat.le_succ _

/-- The connected component of `⟨n, v⟩` in `Space` is homeomorphic to `Fin (n + 1) → ℝ`. -/
noncomputable def connectedComponentHomeomorph (n : ℕ) (v : Fiber n) :
    connectedComponent (⟨n, v⟩ : Space) ≃ₜ Fiber n := by
  let ι : Fiber n → Space := Sigma.mk (β := Fiber) n
  have hcc : connectedComponent (⟨n, v⟩ : Space) = range ι := by
    apply subset_antisymm
    · have hclopen : IsClopen (range ι) :=
        ⟨isClosed_range_sigmaMk, isOpen_range_sigmaMk⟩
      exact hclopen.connectedComponent_subset ⟨v, rfl⟩
    · have hconn : IsConnected (range ι) :=
        isConnected_range (continuous_sigmaMk (i := n))
      exact hconn.subset_connectedComponent ⟨v, rfl⟩
  let e1 : connectedComponent (⟨n, v⟩ : Space) ≃ₜ range ι := Homeomorph.setCongr hcc
  let e2 : Fiber n ≃ₜ range ι :=
    (Topology.IsOpenEmbedding.sigmaMk (i := n) :
      Topology.IsOpenEmbedding (Sigma.mk (β := Fiber) n)).toHomeomorph
  exact e1.trans e2.symm

/-- The disjoint sum of Euclidean spaces has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace Space := by
  intro hfin
  have : Finite (Quotient (homeoOrbitSetoid Space)) := hfin.out
  have : Fintype (Quotient (homeoOrbitSetoid Space)) := Fintype.ofFinite _
  let rep : Quotient (homeoOrbitSetoid Space) → Space := Quotient.out
  choose dim hdim using fun q ↦ (finiteDimensional_fin_real ((rep q).1 + 1)).out
  let D : ℕ := Finset.univ.sup dim
  let x : Space := ⟨D, 0⟩
  let q : Quotient (homeoOrbitSetoid Space) := Quotient.mk (homeoOrbitSetoid Space) x
  have hrel : homeoOrbitSetoid Space (rep q) x := Quotient.exact (Quotient.out_eq q)
  obtain ⟨h, hhx⟩ := hrel
  have hcc_eq : h '' connectedComponent (rep q) = connectedComponent x := by
    apply subset_antisymm
    · exact (isConnected_connectedComponent.image h
        h.continuous.continuousOn).subset_connectedComponent
        ⟨rep q, mem_connectedComponent, hhx⟩
    · intro y hy
      have hpre : h.symm y ∈ connectedComponent (rep q) := by
        have hconn := (isConnected_connectedComponent (x := x)).image h.symm
          h.symm.continuous.continuousOn
        have hmem : rep q ∈ h.symm '' connectedComponent x :=
          ⟨x, mem_connectedComponent, by rw [← hhx, h.symm_apply_apply]⟩
        exact hconn.subset_connectedComponent hmem ⟨y, hy, rfl⟩
      exact ⟨h.symm y, hpre, h.apply_symm_apply y⟩
  let eComp : connectedComponent (rep q) ≃ₜ connectedComponent x :=
    (h.image (connectedComponent (rep q))).trans (Homeomorph.setCongr hcc_eq)
  let eDim : (Fin ((rep q).1 + 1) → ℝ) ≃ₜ (Fin (D + 1) → ℝ) :=
    ((connectedComponentHomeomorph (rep q).1 (rep q).2).symm.trans eComp).trans
      (connectedComponentHomeomorph D 0)
  have hD_real : CoveringDimLe (Fin (D + 1) → ℝ) D :=
    (Homeomorph.coveringDimLe_of_homeomorph eDim (hdim q)).mono
      (Finset.le_sup (f := dim) (Finset.mem_univ q))
  let emb : (Fin (D + 1) → I) → (Fin (D + 1) → ℝ) := fun f i ↦ (f i : ℝ)
  have hemb : Topology.IsClosedEmbedding emb := by
    have hI : Topology.IsClosedEmbedding (Subtype.val : I → ℝ) :=
      isClosed_Icc.isClosedEmbedding_subtypeVal
    exact Topology.IsClosedEmbedding.piMap fun _ : Fin (D + 1) ↦ hI
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval D
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hemb hD_real)

end TopologyByExample.SumOfEuclideanSpaces

end
end _Consolidated_006
