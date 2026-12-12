/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Reduction

/-!
# Compactly supported graph coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

/-- Closed planar neighbourhoods and horizontal strips supporting a tree of points.
The strips separate siblings and avoid the layer of the parent. -/
structure StripTree (L : ℕ → Set ℝ) where
  /-- Nodes. -/
  d : List ℕ → ℝ × ℝ
  /-- Layer at a node. -/
  k : List ℕ → ℕ
  /-- Open horizontal intervals, clopen among irrationals. -/
  U : List ℕ → Set ℝ
  /-- Closed planar neighbourhoods. -/
  B : List ℕ → Set (ℝ × ℝ)
  belongs : ∀ t, (d t).1 ∈ L (k t)
  root : U [] = univ
  opened : ∀ t, IsOpen (U t)
  clopen : ∀ t x, Irrational x → x ∈ closure (U t) → x ∈ U t
  closed : ∀ t, IsClosed (B t)
  center : ∀ t, d t ∈ B t
  strip : ∀ t, B t ⊆ Prod.fst ⁻¹' U t
  nested : ∀ t n, B (n :: t) ⊆ B t
  sub : ∀ t n, U (n :: t) ⊆ U t
  away : ∀ t n, Disjoint (U (n :: t)) (L (k t))
  siblings : ∀ t, Pairwise (Disjoint on fun n ↦ U (n :: t))
  small : ∀ t n, B (n :: t) ⊆ ball (d (n :: t)) ((1 / 2 : ℝ) ^ t.length)
  narrow : ∀ t n, U (n :: t) ⊆ ball (d (n :: t)).1 ((1 / 2 : ℝ) ^ t.length)
  accum : ∀ t V, IsOpen V → d t ∈ V → ∀ᶠ n in atTop, B (n :: t) ⊆ V
  collects : ∀ t V, IsOpen V → (d t).1 ∈ V → ∀ᶠ n in atTop, closure (U (n :: t)) ⊆ V

namespace StripTree

variable {L : ℕ → Set ℝ} (A : StripTree L) {x : ℝ} {u v : List ℕ}

/-- The compact support. -/
def E := treeCl (fun t ↦ {A.d t}) []

/-- Every node belongs to the support. -/
theorem subset_E (t : List ℕ) : A.d t ∈ A.E :=
  subset_treeCl (fun t ↦ {A.d t}) t [] (by simp)

/-- A closed set containing all the nodes contains the support. -/
theorem E_subset {K : Set (ℝ × ℝ)} (hc : IsClosed K) (hd : ∀ t, A.d t ∈ K) :
    A.E ⊆ K :=
  closure_minimal (iUnion_subset fun _ ↦ singleton_subset_iff.mpr (hd _)) hc

private theorem memU (t : List ℕ) : (A.d t).1 ∈ A.U t :=
  A.strip _ (A.center t)

/-- A point leaves the tree at the given node. -/
def Stops (x : ℝ) (t : List ℕ) := x ∈ A.U t ∧ ∀ n, x ∉ A.U (n :: t)

private theorem stops (t : List ℕ) : A.Stops (A.d t).1 t :=
  ⟨A.memU t, fun n h ↦ disjoint_left.mp (A.away _ n) h (A.belongs t)⟩

private theorem level (hu : x ∈ A.U u) (hv : x ∈ A.U v)
    (hl : u.length = v.length) : u = v := by
  induction u generalizing v with
  | nil => exact (List.length_eq_zero_iff.mp hl.symm).symm
  | cons i u ih =>
    cases v with
    | nil => simp at hl
    | cons j v =>
      obtain rfl := ih (A.sub _ _ hu) (A.sub _ _ hv) (by simpa using hl)
      obtain rfl : i = j := by_contra fun hn ↦ disjoint_left.mp (A.siblings _ hn) hu hv
      rfl

private theorem descend (hu : x ∈ A.U u) (hv : x ∈ A.U v)
    (hl : u.length ≤ v.length) :
    Icc (lft v) (rgt v) ⊆ Icc (lft u) (rgt u) ∧ (A.Stops x u → u = v) := by
  induction v with
  | nil =>
    obtain rfl := A.level hu hv (by simp at hl; simp [hl])
    exact ⟨Subset.rfl, fun _ ↦ rfl⟩
  | cons n v ih =>
    rcases hl.eq_or_lt with he | he
    · obtain rfl := A.level hu hv he
      exact ⟨Subset.rfl, fun _ ↦ rfl⟩
    obtain ⟨hs, ht⟩ := ih (A.sub _ _ hv) (Nat.le_of_lt_succ he)
    refine ⟨(Icc_cons_subset _ _).trans hs, fun h ↦ ?_⟩
    obtain rfl := ht h
    exact (h.2 n hv).elim

private theorem stops_unique (hu : A.Stops x u) (hv : A.Stops x v) : u = v := by
  rcases le_total u.length v.length with h | h
  · exact (A.descend hu.1 hv.1 h).2 hu
  · exact ((A.descend hv.1 hu.1 h).2 hv).symm

private theorem long (h : ¬ ∃ t, A.Stops x t) (m : ℕ) :
    ∃ t, x ∈ A.U t ∧ t.length = m := by
  induction m with
  | zero => exact ⟨[], by simp [A.root], rfl⟩
  | succ m ih =>
    obtain ⟨t, hx, ht⟩ := ih
    obtain ⟨i, hi⟩ := not_forall_not.mp fun hn ↦ h ⟨t, hx, hn⟩
    exact ⟨i :: t, hi, by simp [ht]⟩

private theorem limit_mem (hc : IsCompact A.E) (h : ¬ ∃ t, A.Stops x t) :
    x ∈ Prod.fst '' A.E := by
  apply (hc.image continuous_fst).isClosed.closure_subset
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨_ | ⟨n, t⟩, hx, ht⟩ := A.long h (m + 1)
  · simp at ht
  simp at ht
  exact ⟨_, mem_image_of_mem _ (A.subset_E (n :: t)),
    lt_trans (mem_ball.mp (A.narrow t n hx)) (ht.symm ▸ hm)⟩

private theorem follows {z : ℝ × ℝ} (hz : z ∈ A.E) (hx : z.1 ∈ A.U u) :
    z ∈ treeCl (fun t ↦ {A.d t}) u := by
  induction u with
  | nil => exact hz
  | cons n t ih =>
    have h := ih (A.sub _ _ hx)
    rw [treeCl_eq (fun _ ↦ isClosed_singleton) A.closed
      (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested
      (fun s U ho hs ↦ A.accum _ U ho (singleton_subset_iff.mp hs))] at h
    rcases h with rfl | h
    · exact ((A.stops _).2 n hx).elim
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    have hi' : z.1 ∈ A.U (i :: t) := A.strip _
      (treeCl_subset A.closed (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested _ hi)
    obtain rfl : i = n := by_contra fun hn ↦ disjoint_left.mp (A.siblings _ hn) hi' hx
    exact hi

private theorem at_stop {z : ℝ × ℝ} (hz : z ∈ A.E) (hx : A.Stops z.1 u) :
    z = A.d u := by
  have h := A.follows hz hx.1
  rw [treeCl_eq (fun _ ↦ isClosed_singleton) A.closed
    (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested
    (fun s U ho hs ↦ A.accum _ U ho (singleton_subset_iff.mp hs))] at h
  rcases h with h | h
  · exact h
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  exact (hx.2 i (A.strip _ (treeCl_subset A.closed
    (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested _ hi))).elim

/-- The first coordinate determines either a node or a unique branch limit. -/
theorem horizontal : InjOn Prod.fst A.E := by
  intro z hz w hw he
  change z.1 = w.1 at he
  by_cases h : ∃ t, A.Stops z.1 t
  · obtain ⟨t, ht⟩ := h
    exact (A.at_stop hz ht).trans (A.at_stop hw (he ▸ ht)).symm
  by_contra hn
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (half_pos (dist_pos.mpr hn))
    (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨_ | ⟨n, t⟩, hx, ht⟩ := A.long h (m + 1)
  · simp at ht
  simp at ht
  subst m
  have hb := treeCl_subset A.closed
    (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested (n :: t)
  have h₁ := mem_ball.mp (A.small t n (hb (A.follows hz hx)))
  have h₂ := mem_ball.mp (A.small t n (hb (A.follows hw (he ▸ hx))))
  linarith [dist_triangle_right z w (A.d (n :: t))]

/-- Assign the midpoint where the point leaves the tree, and use the common
point of the shrinking intervals along an infinite branch. -/
def f (x : ℝ) : ℝ := by
  classical
  exact if h : ∃ t, A.Stops x t then mid h.choose
    else sSup (lft '' {u | x ∈ A.U u})

private theorem f_stop (h : A.Stops x u) : A.f x = mid u := by
  have h' : ∃ t, A.Stops x t := ⟨u, h⟩
  rw [f, dite_eq_left h', A.stops_unique h'.choose_spec h]

private theorem inside_stop (h : A.Stops x u) (hv : x ∈ A.U v) :
    Icc (lft u) (rgt u) ⊆ Icc (lft v) (rgt v) := by
  rcases le_total v.length u.length with hl | hl
  · exact (A.descend hv h.1 hl).1
  · rw [(A.descend h.1 hv hl).2 h]

private theorem inside (hu : x ∈ A.U u) : A.f x ∈ Icc (lft u) (rgt u) := by
  by_cases h : ∃ t, A.Stops x t
  · obtain ⟨t, ht⟩ := h
    rw [A.f_stop ht]
    exact A.inside_stop ht hu ⟨lft_le_mid _, mid_le_rgt _⟩
  rw [f, dite_eq_right h]
  have he : lft u ∈ lft '' {v | x ∈ A.U v} := ⟨u, hu, rfl⟩
  have hb : rgt u ∈ upperBounds (lft '' {v | x ∈ A.U v}) := by
    rintro _ ⟨v, hv, rfl⟩
    rcases le_total u.length v.length with hl | hl
    · exact ((A.descend hu hv hl).1
        (left_mem_Icc.mpr ((lft_le_mid _).trans (mid_le_rgt _)))).2
    · exact ((A.descend hv hu hl).1
        (right_mem_Icc.mpr ((lft_le_mid _).trans (mid_le_rgt _)))).1
  exact ⟨le_csSup ⟨_, hb⟩ he, csSup_le ⟨_, he⟩ hb⟩

private theorem narrow_height (hu : x ∈ A.U u) {y : ℝ} (hy : y ∈ Icc (lft u) (rgt u)) :
    dist y (A.f x) ≤ (1 / 2 : ℝ) ^ u.length := by
  rw [← rgt_sub_lft, Real.dist_eq, abs_le]
  have ⟨h₁, h₂⟩ := A.inside hu
  exact ⟨by linarith [hy.1], by linarith [hy.2]⟩

private theorem f_cont {B : Set ℝ} (hi : Irrational x)
    (h : ∀ t, x = (A.d t).1 → B ⊆ L (A.k t)) : ContinuousWithinAt A.f B x := by
  rw [Metric.continuousWithinAt_iff]
  intro ε hε
  by_cases hs : ∃ t, A.Stops x t
  · obtain ⟨t, ht⟩ := hs
    have hn : ∀ᶠ y in 𝓝 x, y ∈ B → A.Stops y t := by
      by_cases he : x = (A.d t).1
      · filter_upwards [(A.opened t).mem_nhds ht.1] with y hy hy'
        exact ⟨hy, fun n hn ↦ disjoint_left.mp (A.away _ _) hn (h _ he hy')⟩
      have hc : IsClosed ({(A.d t).1} ∪ ⋃ n, closure (A.U (n :: t))) :=
        isClosed_union_iUnion_of_eventually isClosed_singleton (fun _ ↦ isClosed_closure)
          fun U ho hs ↦ A.collects _ _ ho (singleton_subset_iff.mp hs)
      have hx : x ∈ ({(A.d t).1} ∪ ⋃ n, closure (A.U (n :: t)))ᶜ :=
        fun hm ↦ hm.elim he fun hm' ↦ by
          obtain ⟨n, hn⟩ := mem_iUnion.mp hm'
          exact ht.2 n (A.clopen _ _ hi hn)
      filter_upwards [(A.opened t).mem_nhds ht.1, hc.isOpen_compl.mem_nhds hx] with y hy hy' _
      exact ⟨hy, fun n hn ↦ hy' (Or.inr (mem_iUnion.mpr ⟨n, subset_closure hn⟩))⟩
    obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp hn
    refine ⟨δ, hδ, fun y hy hy' ↦ ?_⟩
    rw [A.f_stop (hd (mem_ball.mpr hy') hy), A.f_stop ht, dist_self]
    exact hε
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨t, ht, rfl⟩ := A.long hs m
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp ((A.opened t).mem_nhds ht)
  exact ⟨δ, hδ, fun y _ hy ↦ (A.narrow_height ht (A.inside (hd hy))).trans_lt hm⟩

private theorem meas_f : Measurable A.f := by
  let D := range (fun q : ℚ ↦ (q : ℝ)) ∪ range (fun t ↦ (A.d t).1)
  apply measurable_of_measurable_on_compl_countable D
    ((countable_range _).union (countable_range _))
  apply Continuous.measurable
  apply continuousOn_iff_continuous_domRestrict.mp
  exact fun x hx ↦ A.f_cont (fun h ↦ hx (Or.inl h)) fun t he ↦
    (hx (Or.inr ⟨t, he.symm⟩)).elim

/-- Only the points of the compact support itself require unrestricted values.
Omit other points in those vertical fibers from the extension. -/
def g (z : ℝ × ℝ) : ℝ := by
  classical
  exact if z.1 ∈ Prod.fst '' A.E ∧ z ∉ A.E then 0 else A.f z.1

/-- The graph coordinate is Borel whenever the support is compact. -/
theorem measurable (hc : IsCompact A.E) : Measurable A.g := by
  classical
  exact Measurable.ite (((hc.image continuous_fst).measurableSet.preimage measurable_fst).inter
    hc.measurableSet.compl) measurable_const (A.meas_f.comp measurable_fst)

/-- Outside the compact support the only values are zero and node midpoints. -/
theorem exceptions (hc : IsCompact A.E) : (A.g '' A.Eᶜ).Countable := by
  refine ((countable_singleton (0 : ℝ)).union (countable_range mid)).mono ?_
  rintro _ ⟨z, hz, rfl⟩
  unfold g
  split
  · exact Or.inl rfl
  · rename_i hn
    obtain ⟨t, ht⟩ := by_contra (fun hh ↦ hn ⟨A.limit_mem hc hh, hz⟩)
    exact Or.inr ⟨t, (A.f_stop ht).symm⟩

/-- On a partial graph over the irrationals, the coordinate is continuous
away from nodes and continuous at each node within its layer. -/
theorem continuous {Z : Set (ℝ × ℝ)} (hh : InjOn Prod.fst (A.E ∪ Z))
    {z : ℝ × ℝ} (hz : z ∈ Z) (hi : Irrational z.1)
    (hl : ∀ t, z = A.d t → Prod.fst '' Z ⊆ L (A.k t)) :
    ContinuousWithinAt A.g Z z := by
  have he (w) (hw : w ∈ Z) : A.g w = A.f w.1 := by
    unfold g
    split
    · rename_i h
      obtain ⟨⟨v, hv, hv'⟩, hn⟩ := h
      exact (hn (hh (Or.inl hv) (Or.inr hw) hv' ▸ hv)).elim
    · rfl
  have hf := A.f_cont (B := Prod.fst '' Z) hi fun t ht ↦ hl t
    (hh (Or.inr hz) (Or.inl (A.subset_E _)) ht)
  exact (hf.comp continuous_fst.continuousWithinAt
    (mapsTo_image _ _)).congr he (he _ hz)

/-- The intervals attached to the tree give a closed relation with vertical
segments at the nodes, even on a trace retaining only some branch limits. -/
theorem segments {S : Set (ℝ × ℝ)} (hs : ∀ t, A.d t ∈ S) :
    Nonempty (Segments (S ∩ A.E) (fun x ↦ A.g x.val)) := by
  let C := S ∩ A.E
  let D (t : List ℕ) : C := ⟨A.d t, hs _, A.subset_E _⟩
  have hi : Injective D := by
    intro t u h
    have he : (A.d t).1 = (A.d u).1 := congrArg (fun p : C ↦ p.val.1) h
    exact A.stops_unique (A.stops t) (he.symm ▸ A.stops u)
  let idx := invFun D
  have hi' (t) : idx (D t) = t := leftInverse_invFun hi t
  let R (t : List ℕ) := {p : C × ℝ | p.1.val.1 ∈ A.U t → p.2 ∈ Icc (lft t) (rgt t)}
  have hg (z : C) : A.g z.val = A.f z.val.1 := by
    unfold g
    split
    · rename_i h
      exact (h.2 z.prop.2).elim
    · rfl
  have hm (t) : A.g (D t).val = mid t := (hg _).trans (A.f_stop (A.stops t))
  refine ⟨{
    D := range D
    T := ⋂ t, R t
    l := lft ∘ idx
    r := rgt ∘ idx
    seq := fun z n ↦ D (n :: idx z)
    countable := countable_range _
    closed := isClosed_iInter fun t ↦ isClosed_imp
      ((A.opened t).preimage (continuous_subtypeVal.comp continuous_fst).fst)
      (isClosed_Icc.preimage continuous_snd)
    bounded := fun p hp ↦ ⟨trivial, Icc_subset_unit []
      ((mem_iInter.mp hp []) (by simp [A.root]))⟩
    unique := ?_
    segment := ?_
    lower := ?_
    upper := ?_
    children := fun _ _ _ ↦ mem_range_self _
    distinct := ?_
    even := ?_
    odd := ?_
    converges := ?_
    root := ⟨D [], mem_range_self _, by rw [hm, comp_apply, hi']; exact mid_lt_rgt _⟩
  }⟩
  · intro p hp
    by_cases h : ∃ t, A.Stops p.1.val.1 t
    · obtain ⟨t, ht⟩ := h
      exact Or.inl ⟨t, Subtype.ext (A.at_stop p.1.prop.2 ht).symm⟩
    right
    rw [hg]
    by_contra hn
    obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (dist_pos.mpr hn)
      (show (1 / 2 : ℝ) < 1 by norm_num)
    obtain ⟨t, ht, rfl⟩ := A.long h m
    exact hm.not_ge (A.narrow_height ht (mem_iInter.mp hp t ht))
  · rintro _ ⟨t, rfl⟩ ⟨z, y⟩ ⟨hz, hy⟩
    change z = D t at hz
    subst z
    simp only [comp_apply, hi'] at hy
    exact mem_iInter.mpr fun u hu ↦ A.inside_stop (A.stops t) hu hy
  · rintro _ ⟨t, rfl⟩
    rw [comp_apply, hi', hm]
    exact lft_le_mid _
  · rintro _ ⟨t, rfl⟩
    rw [comp_apply, hi', hm]
    exact mid_le_rgt _
  · rintro _ ⟨t, rfl⟩ n he
    rw [hi'] at he
    have := congrArg List.length (hi he)
    simp at this
  · rintro _ ⟨t, rfl⟩ n
    have he : Even (2 * n) := even_two_mul _
    simp only [comp_apply, hi', hm, lft_cons_even he, rgt_cons_even he, and_self]
  · rintro _ ⟨t, rfl⟩ n
    have ho : ¬ Even (2 * n + 1) := by simp
    simp only [comp_apply, hi', hm, lft_cons_odd ho, rgt_cons_odd ho, and_self]
  · rintro _ ⟨t, rfl⟩
    rw [hi', IsInducing.subtypeVal.tendsto_nhds_iff]
    apply _root_.tendsto_nhds.mpr
    intro W ho hz
    filter_upwards [A.accum t W ho hz] with n hn
    exact hn (A.center _)

end StripTree

/-- Family of compacta relevant to the separator argument. -/
abbrev Obstacles := {K : Set (ℝ × ℝ) // IsCompact K ∧ (interior (Prod.fst '' K)).Nonempty}

/-- Reserved subsets of the obstacles, arranged on a common countable set of
layers. Every nonempty relatively open set still admits nodes off any one layer. -/
structure Reserves where
  /-- Countably many closed layers. -/
  L : ℕ → Set ℝ
  /-- The portion of each obstacle used. -/
  C : Obstacles → Set (ℝ × ℝ)
  closed : ∀ n, IsClosed (L n)
  disjoint : Pairwise (Disjoint on L)
  compact : ∀ i, IsCompact (C i)
  nonempty : ∀ i, (C i).Nonempty
  sub : ∀ i, C i ⊆ i.val
  irr : ∀ i, ∀ z ∈ C i, Irrational z.1
  apart : Pairwise (Disjoint on fun i ↦ Prod.fst '' C i)
  select : ∀ S : Set (ℝ × ℝ), Rich S → ∀ i V, IsOpen V → (V ∩ C i).Nonempty →
    ∀ n, ∃ z ∈ V ∩ C i, z ∈ S ∧ z.1 ∉ L n ∧ ∃ m, z.1 ∈ L m

namespace Reserves

variable (R : Reserves) {S : Set (ℝ × ℝ)}

include R in
/-- Construct the graph functions on an entire family of trees simultaneously. -/
theorem planarFamily (A : Obstacles → StripTree R.L)
    (hs : ∀ i t, (A i).d t ∈ S ∩ R.C i) : Nonempty (PlanarFamily Obstacles S) := by
  let E (i) := (A i).E
  have hE (i) : E i ⊆ R.C i := (A i).E_subset (R.compact i).isClosed fun t ↦ (hs i t).2
  have hc (i) : IsCompact (E i) :=
    (R.compact i).of_isClosed_subset (isClosed_treeCl _ _) (hE i)
  have hh : InjOn Prod.fst (⋃ i, E i) := by
    intro z hz w hw he
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    obtain ⟨j, hj⟩ := mem_iUnion.mp hw
    obtain rfl : i = j := by_contra fun hn ↦ disjoint_left.mp (R.apart hn)
      (mem_image_of_mem _ (hE _ hi)) ⟨w, hE _ hj, he.symm⟩
    exact (A i).horizontal hi hj he
  let Z := S ∩ ⋃ i, E i
  have cont (Y : Set (ℝ × ℝ)) (hY : Y ⊆ Z) (i : Obstacles) (z : ℝ × ℝ) (hz : z ∈ Y)
      (hl : ∀ t, z = (A i).d t → Prod.fst '' Y ⊆ R.L ((A i).k t)) :
      ContinuousWithinAt (A i).g Y z := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hY hz).2
    exact (A i).continuous (hh.mono (union_subset (subset_iUnion E i)
      (hY.trans inter_subset_right))) hz (R.irr j _ (hE _ hj)) hl
  refine ⟨{
    E := E
    g := fun i ↦ (A i).g
    compact := hc
    disjoint := fun i j hij ↦ disjoint_left.mpr fun z hz hw ↦
      disjoint_left.mp (R.apart hij) (mem_image_of_mem _ (hE i hz)) (mem_image_of_mem _ (hE j hw))
    horizontal := hh
    measurable := fun i ↦ (A i).measurable (hc i)
    exceptions := fun i ↦ (A i).exceptions (hc i)
    D := fun i ↦ range (A i).d
    nodes := fun i ↦ range_subset_iff.mpr (A i).subset_E
    countable := fun _ ↦ countable_range _
    ordinary := fun i z hz hn ↦ cont Z (Subset.refl _) i z hz fun t he ↦ (hn ⟨t, he.symm⟩).elim
    irrational := fun i z hz ↦ R.irr i z (hE i hz)
    layers := ?_
    segments := fun i ↦ (A i).segments fun t ↦ (hs i t).1
    hits := fun K hk hi ↦ ⟨⟨K, hk, hi⟩, (hE _).trans (R.sub _)⟩
  }⟩
  let Y : ℕ → Set (ℝ × ℝ)
    | 0 => Z \ Prod.fst ⁻¹' (⋃ n, R.L n)
    | n + 1 => Z ∩ Prod.fst ⁻¹' R.L n
  refine ⟨Y, ?_, ?_⟩
  · intro z hz
    by_cases h : z.1 ∈ ⋃ n, R.L n
    · obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨n + 1, hz, hn⟩
    · exact mem_iUnion.mpr ⟨0, hz, h⟩
  · rintro (_ | n) i z hz
    · refine cont _ sdiff_subset i z hz ?_
      rintro t rfl
      exact (hz.2 (mem_iUnion.mpr ⟨_, (A i).belongs t⟩)).elim
    · refine cont _ inter_subset_left i z hz ?_
      rintro t rfl
      obtain rfl : n = (A i).k t := by_contra fun hn ↦
        disjoint_left.mp (R.disjoint hn) hz.2 ((A i).belongs _)
      exact image_subset_iff.mpr inter_subset_right

end Reserves

end TopologyByExample.OpenProblems.TierS.Op0081
