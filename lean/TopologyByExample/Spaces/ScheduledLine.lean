/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Real.Cardinality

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
