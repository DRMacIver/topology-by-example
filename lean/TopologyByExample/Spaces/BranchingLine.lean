/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.EuclideanCharts
public import Mathlib.Data.Set.SymmDiff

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
