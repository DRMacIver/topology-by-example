/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# The dendron of a tree

Let `T` be a tree with countable branches in which every node `t` is attached to the arcs of its
predecessors: a node `t > s` is attached at the position `ρ s t` of the arc of `s`, and this
position depends only on the direction of `t` at `s`. The dendron is the closed subspace of the
cube `[0, 1] ^ T` of all points `x` such that `x s = ρ s t` whenever `s < t` and `x t ≠ 0`, and such
that the nodes with `x t ≠ 0` are pairwise comparable. Here `x t` measures how far one moves along
the arc of `t` on the way from the root to `x`.

The dendron is compact, and it is locally path connected because the points below a given point
form an arc and the space is closed under coordinatewise minima. If the nodes are attached at a
dense set of positions of every arc, `T` is uncountable and all antichains of `T` are countable,
then the dendron is hereditarily Lindelöf and not separable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.TreeDendron

/-- A tree with a position for every node on the arcs of its predecessors. -/
structure ArcTree (T : Type) [PartialOrder T] where
  /-- The position on the arc of the first node at which the second node is attached. -/
  pos : T → T → ℝ
  /-- The positions are interior points of the arc. -/
  pos_mem : ∀ s t, pos s t ∈ Ioo (0 : ℝ) 1
  /-- The position depends only on the direction. -/
  pos_eq : ∀ {s t u}, s < t → t ≤ u → pos s t = pos s u
  /-- The predecessors of a node are comparable. -/
  total : ∀ {s t u : T}, s ≤ u → t ≤ u → s ≤ t ∨ t ≤ s
  /-- Every node has countably many predecessors. -/
  countable_Iic : ∀ t : T, (Iic t).Countable
  /-- There are no infinite descending sequences. -/
  wf : WellFounded ((· < ·) : T → T → Prop)
  /-- Nodes are attached at a dense set of positions, in directions that avoid finitely many given
  nodes. -/
  dense : ∀ (s : T) (F : Finset T) (a b : ℝ), 0 ≤ a → a < b → b ≤ 1 →
    ∃ c, s < c ∧ pos s c ∈ Ioo a b ∧ ∀ f ∈ F, ¬c ≤ f ∧ (f ≤ c → f ≤ s)
  /-- The antichains are countable. -/
  antichain : ∀ A : Set T, (∀ s ∈ A, ∀ t ∈ A, s ≤ t → s = t) → A.Countable

variable {T : Type} [PartialOrder T] (P : ArcTree T)

/-- The dendron as a subset of the cube. -/
def carrier : Set (T → ℝ) :=
  {x | (∀ t, x t ∈ Icc (0 : ℝ) 1) ∧ (∀ s t, s < t → x t = 0 ∨ x s = P.pos s t) ∧
    ∀ s t, ¬s ≤ t → ¬t ≤ s → x s = 0 ∨ x t = 0}

/-- The dendron of a tree. -/
abbrev Space : Type := carrier P

variable {P}

private theorem isClosed_carrier : IsClosed (carrier P) := by
  have h (t : T) : Continuous fun x : T → ℝ ↦ x t := continuous_apply t
  have : carrier P = (⋂ t, {x | x t ∈ Icc (0 : ℝ) 1}) ∩
      ((⋂ s, ⋂ t, ⋂ _ : s < t, {x | x t = 0 ∨ x s = P.pos s t}) ∩
        ⋂ s, ⋂ t, ⋂ _ : ¬s ≤ t, ⋂ _ : ¬t ≤ s, {x | x s = 0 ∨ x t = 0}) := by
    ext x
    simp [carrier]
  rw [this]
  refine .inter (isClosed_iInter fun t ↦ isClosed_Icc.preimage (h t)) (.inter ?_ ?_)
  · exact isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
      (isClosed_eq (h t) continuous_const).union (isClosed_eq (h s) continuous_const)
  · exact isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
      isClosed_iInter fun _ ↦
        (isClosed_eq (h s) continuous_const).union (isClosed_eq (h t) continuous_const)

instance : CompactSpace (Space P) := by
  refine isCompact_iff_compactSpace.1 ((isCompact_univ_pi fun _ : T ↦
    isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset isClosed_carrier fun x hx t _ ↦ ?_)
  exact hx.1 t

/-! ### Coordinates of points -/

private theorem nonneg (x : Space P) (t : T) : 0 ≤ x.val t := (x.property.1 t).1

private theorem le_one (x : Space P) (t : T) : x.val t ≤ 1 := (x.property.1 t).2

private theorem eq_pos (x : Space P) {s t : T} (h : s < t) (ht : 0 < x.val t) :
    x.val s = P.pos s t := (x.property.2.1 s t h).resolve_left ht.ne'

private theorem pos_of_le (x : Space P) {s t : T} (h : s ≤ t) (ht : 0 < x.val t) :
    0 < x.val s := by
  rcases h.eq_or_lt with rfl | h
  · exact ht
  · rw [eq_pos x h ht]
    exact (P.pos_mem _ _).1

private theorem comparable (x : Space P) {s t : T} (hs : 0 < x.val s) (ht : 0 < x.val t) :
    s ≤ t ∨ t ≤ s := by
  by_contra! h
  exact (x.property.2.2 s t h.1 h.2).elim hs.ne' ht.ne'

private theorem continuous_coord (t : T) : Continuous fun x : Space P ↦ x.val t :=
  (continuous_apply t).comp continuous_subtypeVal

/-- The points whose way from the root enters the arc of a node. -/
private def cone (P : ArcTree T) (t : T) : Set (Space P) := {x | 0 < x.val t}

private theorem isOpen_cone (t : T) : IsOpen (cone P t) :=
  isOpen_lt continuous_const (continuous_coord t)

open Classical in
/-- The end point of the arc of a node. -/
private noncomputable def tip (P : ArcTree T) (t : T) : Space P :=
  ⟨fun s ↦ if s < t then P.pos s t else if s = t then 1 else 0, fun s ↦ by
    dsimp only
    split
    · exact Ioo_subset_Icc_self (P.pos_mem _ _)
    · split <;> norm_num, fun r s hrs ↦ by
    dsimp only
    by_cases h : s < t
    · right
      rw [ite_eq_left (hrs.trans h)]
      exact (P.pos_eq hrs h.le).symm
    · by_cases h' : s = t
      · subst h'
        right
        rw [ite_eq_left hrs]
      · left
        rw [ite_eq_right h, ite_eq_right h'], fun r s h1 h2 ↦ by
    dsimp only
    by_cases hr : r ≤ t
    · by_cases hs : s ≤ t
      · exact ((P.total hr hs).elim h1 h2).elim
      · right
        rw [ite_eq_right fun h ↦ hs h.le, ite_eq_right fun h ↦ hs h.le]
    · left
      rw [ite_eq_right fun h ↦ hr h.le, ite_eq_right fun h ↦ hr h.le]⟩

private theorem tip_mem (t : T) : tip P t ∈ cone P t := by
  change 0 < (tip P t).val t
  simp [tip]

private theorem le_of_tip {s t : T} (h : tip P t ∈ cone P s) : s ≤ t := by
  by_contra hs
  have h1 : (tip P t).val s = 0 := by
    simp only [tip]
    rw [ite_eq_right fun h ↦ hs h.le, ite_eq_right fun h ↦ hs h.le]
  exact (show 0 < (tip P t).val s from h).ne' h1

private theorem cone_subset {s t : T} : cone P t ⊆ cone P s ↔ s ≤ t :=
  ⟨fun h ↦ le_of_tip (h (tip_mem t)), fun h x hx ↦ pos_of_le x h hx⟩

/-- Every neighbourhood of a point contains a box given by finitely many nodes. -/
private theorem exists_box {x : Space P} {U : Set (Space P)} (hU : U ∈ 𝓝 x) :
    ∃ (F : Finset T) (ε : ℝ), 0 < ε ∧
      ∀ y : Space P, (∀ t ∈ F, |y.val t - x.val t| < ε) → y ∈ U := by
  rw [nhds_subtype_eq_comap, mem_comap] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  obtain ⟨W, hWV, hW, hxW⟩ := mem_nhds_iff.1 hV
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hW _ hxW
  have h1 (t : T) (ht : t ∈ F) : ∀ᶠ ε in 𝓝[>] (0 : ℝ), Metric.ball (x.val t) ε ⊆ u t := by
    obtain ⟨δ, hδ, h⟩ := Metric.isOpen_iff.1 (hu t ht).1 _ (hu t ht).2
    filter_upwards [Ioo_mem_nhdsGT hδ] with ε hε
    exact (Metric.ball_subset_ball hε.2.le).trans h
  obtain ⟨ε, h2, hε⟩ := (((Finset.eventually_all F).2 h1).and self_mem_nhdsWithin).exists
  refine ⟨F, ε, hε, fun y hy ↦ hVU (hWV (hF fun t ht ↦ h2 t ht ?_))⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact hy t ht

private theorem box_mem (x : Space P) (F : Finset T) {ε : ℝ} (hε : 0 < ε) :
    {y : Space P | ∀ t ∈ F, |y.val t - x.val t| < ε} ∈ 𝓝 x := by
  refine (Finset.eventually_all F).2 fun t _ ↦ ?_
  have h1 : Continuous fun y : Space P ↦ |y.val t - x.val t| :=
    ((continuous_coord t).sub continuous_const).abs
  exact h1.continuousAt.eventually_lt continuousAt_const (by simpa using hε)

/-- Every nonempty open set contains the points above some node. If the set is contained in the
set of points above `t`, then so is this node. -/
private theorem exists_cone_subset {U : Set (Space P)} (hU : IsOpen U) {x : Space P} (hx : x ∈ U)
    {t : T} (ht : x ∈ cone P t) : ∃ s, cone P s ⊆ U := by
  classical
  obtain ⟨F, ε, hε, hF⟩ := exists_box (hU.mem_nhds hx)
  -- the largest relevant node on the way to the point
  obtain ⟨s, hs, hmax⟩ : ∃ s, 0 < x.val s ∧ ∀ f ∈ F, 0 < x.val f → f ≤ s := by
    have h1 (G : Finset T) : ∃ s, 0 < x.val s ∧ ∀ f ∈ G, 0 < x.val f → f ≤ s := by
      induction G using Finset.induction_on with
      | empty => exact ⟨t, ht, by simp⟩
      | insert g G _ ih =>
        obtain ⟨s, hs, h⟩ := ih
        by_cases hg : 0 < x.val g
        · rcases comparable x hs hg with h' | h'
          · refine ⟨g, hg, fun f hf hfx ↦ ?_⟩
            rcases Finset.mem_insert.1 hf with rfl | hf
            · exact le_rfl
            · exact (h f hf hfx).trans h'
          · refine ⟨s, hs, fun f hf hfx ↦ ?_⟩
            rcases Finset.mem_insert.1 hf with rfl | hf
            · exact h'
            · exact h f hf hfx
        · refine ⟨s, hs, fun f hf hfx ↦ ?_⟩
          rcases Finset.mem_insert.1 hf with rfl | hf
          · exact (hg hfx).elim
          · exact h f hf hfx
    exact h1 F
  obtain ⟨c, hsc, hc, hcF⟩ := P.dense s F (max 0 (x.val s - ε)) (x.val s) (le_max_left _ _)
    (max_lt hs (by linarith)) (le_one x s)
  refine ⟨c, fun y hy ↦ hF y fun f hf ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hcF f hf
  by_cases hfc : f ≤ c
  · have hfs := h2 hfc
    rcases hfs.eq_or_lt with rfl | hfs
    · rw [eq_pos y hsc hy]
      have := (le_max_right _ _).trans_lt hc.1
      rw [abs_lt]
      constructor <;> linarith [hc.2]
    · rw [eq_pos y (hfs.trans hsc) hy, eq_pos x hfs hs, P.pos_eq hfs hsc.le, sub_self, abs_zero]
      exact hε
  · have h3 : y.val f = 0 := by
      by_contra h
      rcases comparable y ((nonneg y f).lt_of_ne' h) hy with h | h
      · exact hfc h
      · exact h1 h
    have h4 : x.val f = 0 := by
      by_contra h
      exact hfc ((hmax f hf ((nonneg x f).lt_of_ne' h)).trans hsc.le)
    rw [h3, h4, sub_self, abs_zero]
    exact hε

/-! ### Arcs -/

/-- The coordinatewise minimum of two points. -/
private noncomputable def meet (x y : Space P) : Space P :=
  ⟨fun t ↦ min (x.val t) (y.val t), fun t ↦
    ⟨le_min (nonneg x t) (nonneg y t), (min_le_left _ _).trans (le_one x t)⟩, fun s t h ↦ by
    dsimp only
    by_cases hx : 0 < x.val t
    · by_cases hy : 0 < y.val t
      · right
        rw [eq_pos x h hx, eq_pos y h hy, min_self]
      · left
        rw [le_antisymm (not_lt.1 hy) (nonneg y t), min_eq_right (nonneg x t)]
    · left
      rw [le_antisymm (not_lt.1 hx) (nonneg x t), min_eq_left (nonneg y t)], fun s t h1 h2 ↦ by
    dsimp only
    rcases x.property.2.2 s t h1 h2 with h | h
    · left
      rw [h, min_eq_left (nonneg y s)]
    · right
      rw [h, min_eq_left (nonneg y t)]⟩

private theorem ArcTree.not_lt_min (P : ArcTree T) {B : Set T} (h : B.Nonempty) {x : T}
    (hx : x ∈ B) : ¬x < P.wf.min B h := P.wf.not_lt_min B hx

/-- The chains of the tree are countable. -/
private theorem countable_chain (P : ArcTree T) {C : Set T}
    (hC : ∀ s ∈ C, ∀ t ∈ C, s ≤ t ∨ t ≤ s) : C.Countable := by
  classical
  by_contra hun
  have h1 (s : C) : ∃ t ∈ C, s.val < t ∧ ∀ u ∈ C, s.val < u → t ≤ u := by
    have hne : {t | t ∈ C ∧ s.val < t}.Nonempty := by
      by_contra! h
      refine hun ((P.countable_Iic s).mono fun t ht ↦ ?_)
      rcases hC s s.property t ht with h' | h'
      · rcases h'.eq_or_lt with h' | h'
        · exact h'.ge
        · exact (eq_empty_iff_forall_notMem.1 h t ⟨ht, h'⟩).elim
      · exact h'
    refine ⟨P.wf.min _ hne, (P.wf.min_mem _ hne).1, (P.wf.min_mem _ hne).2, fun u hu hsu ↦ ?_⟩
    rcases hC _ (P.wf.min_mem _ hne).1 u hu with h | h
    · exact h
    · rcases h.eq_or_lt with h | h
      · exact h.ge
      · exact (P.not_lt_min hne ⟨hu, hsu⟩ h).elim
  choose n hnC hn hmin using h1
  have h2 (s : C) : ∃ c, s.val < c ∧ ¬n s ≤ c ∧ ¬c ≤ n s := by
    obtain ⟨c, hc, -, h⟩ := P.dense s {n s} 0 1 le_rfl one_pos le_rfl
    obtain ⟨h3, h4⟩ := h _ (Finset.mem_singleton_self _)
    exact ⟨c, hc, fun h5 ↦ (hn s).not_ge (h4 h5), h3⟩
  choose c hc hnc hcn using h2
  have key {s t : C} (h : s.val < t.val) : ¬c s ≤ c t ∧ ¬c t ≤ c s := by
    have h3 : n s ≤ t := hmin s t t.property h
    refine ⟨fun h4 ↦ ?_, fun h4 ↦ hnc s ((h3.trans (hc t).le).trans h4)⟩
    rcases P.total h4 (h3.trans (hc t).le) with h5 | h5
    · exact hcn s h5
    · exact hnc s h5
  have hne {s t : C} (h : s ≠ t) : ¬c s ≤ c t := by
    rcases hC s s.property t t.property with h3 | h3
    · exact (key (lt_of_le_of_ne h3 fun h' ↦ h (Subtype.ext h'))).1
    · exact (key (lt_of_le_of_ne h3 fun h' ↦ h (Subtype.ext h'.symm))).2
  have hinj : Function.Injective c := fun s t hst ↦ by
    by_contra h
    exact hne h hst.le
  have hcount : (range c).Countable := P.antichain _ (by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    by_contra h
    exact hne (fun h' ↦ h (congrArg c h')) hst)
  have : Countable (range c) := hcount.to_subtype
  exact hun ((rangeFactorization_injective.2 hinj).countable.to_set)

/-- Two comparable points are joined by a monotone path. -/
private theorem exists_path {m x : Space P} (hmx : ∀ t, m.val t ≤ x.val t) :
    ∃ γ : Path m x, ∀ c t, (γ c).val t ∈ Icc (m.val t) (x.val t) := by
  classical
  let C : Set T := {t | 0 < x.val t}
  have hC : Countable C := (countable_chain P fun s hs t ht ↦ comparable x hs ht).to_subtype
  let : LinearOrder C :=
    { (inferInstance : PartialOrder C) with
      le_total := fun s t ↦ comparable x s.property t.property
      toDecidableLE := Classical.decRel _ }
  have hd : DenselyOrdered (Icc (0 : ℝ) 1) := inferInstance
  have : Countable (C ×ₗ Bool) := inferInstanceAs (Countable (C × Bool))
  obtain ⟨e⟩ : Nonempty ((C ×ₗ Bool) ↪o Icc (0 : ℝ) 1) :=
    Order.embedding_from_countable_to_dense _ _
  let a (t : C) : ℝ := e (toLex (t, false))
  let b (t : C) : ℝ := e (toLex (t, true))
  have hab (t : C) : a t < b t := by
    refine Subtype.coe_lt_coe.2 (e.lt_iff_lt.2 ?_)
    rw [Prod.Lex.toLex_lt_toLex]
    exact .inr ⟨rfl, Bool.false_lt_true⟩
  have hba {s t : C} (h : s < t) : b s < a t := by
    refine Subtype.coe_lt_coe.2 (e.lt_iff_lt.2 ?_)
    rw [Prod.Lex.toLex_lt_toLex]
    exact .inl h
  have ha0 (t : C) : 0 ≤ a t := (e (toLex (t, false))).property.1
  have hb1 (t : C) : b t ≤ 1 := (e (toLex (t, true))).property.2
  let r (c : ℝ) (t : C) : ℝ := (c - a t) / (b t - a t)
  let g (c : ℝ) (t : T) : ℝ :=
    if h : 0 < x.val t then max (m.val t) (min (x.val t) (r c ⟨t, h⟩)) else 0
  have hg (c : ℝ) {t : T} (h : 0 < x.val t) :
      g c t = max (m.val t) (min (x.val t) (r c ⟨t, h⟩)) := dite_eq_left h
  have hg0 (c : ℝ) {t : T} (h : ¬0 < x.val t) : g c t = 0 := dite_eq_right h
  have hx0 {t : T} (h : ¬0 < x.val t) : x.val t = 0 := le_antisymm (not_lt.1 h) (nonneg x t)
  have hmem (c : ℝ) (t : T) : g c t ∈ Icc (m.val t) (x.val t) := by
    by_cases h : 0 < x.val t
    · rw [hg c h]
      exact ⟨le_max_left _ _, max_le (hmx t) (min_le_left _ _)⟩
    · rw [hg0 c h, hx0 h]
      exact ⟨(hmx t).trans (hx0 h).le, le_rfl⟩
  have hcar (c : ℝ) : g c ∈ carrier P := by
    refine ⟨fun t ↦ ⟨(nonneg m t).trans (hmem c t).1, (hmem c t).2.trans (le_one x t)⟩,
      fun s t hst ↦ ?_, fun s t h1 h2 ↦ ?_⟩
    · by_cases ht : 0 < x.val t
      swap
      · exact .inl (hg0 c ht)
      have hs : 0 < x.val s := pos_of_le x hst.le ht
      by_cases hmt : 0 < m.val t
      · right
        refine le_antisymm ((hmem c s).2.trans (eq_pos x hst ht).le) ?_
        exact (eq_pos m hst hmt).ge.trans (hmem c s).1
      have hmt : m.val t = 0 := le_antisymm (not_lt.1 hmt) (nonneg m t)
      by_cases hc : c ≤ a ⟨t, ht⟩
      · left
        have h1 : r c ⟨t, ht⟩ ≤ 0 :=
          div_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 hc) (sub_pos.2 (hab _)).le
        rw [hg c ht, hmt, max_eq_left ((min_le_right _ _).trans h1)]
      · right
        have h1 : 1 ≤ r c ⟨s, hs⟩ := by
          rw [one_le_div (sub_pos.2 (hab _))]
          have := hba (s := ⟨s, hs⟩) (t := ⟨t, ht⟩) hst
          linarith [not_le.1 hc]
        rw [hg c hs, min_eq_left ((le_one x s).trans h1), max_eq_right (hmx s), eq_pos x hst ht]
    · rcases x.property.2.2 s t h1 h2 with h | h
      · exact .inl (hg0 c (by rw [h]; exact lt_irrefl _))
      · exact .inr (hg0 c (by rw [h]; exact lt_irrefl _))
  have hcont : Continuous fun c : unitInterval ↦ (⟨g c, hcar c⟩ : Space P) := by
    refine Continuous.subtype_mk (continuous_pi fun t ↦ ?_) _
    by_cases h : 0 < x.val t
    · simp only [hg _ h]
      exact continuous_const.max (continuous_const.min
        ((continuous_subtypeVal.sub continuous_const).div_const _))
    · simp only [hg0 _ h]
      exact continuous_const
  refine ⟨⟨⟨_, hcont⟩, Subtype.ext (funext fun t ↦ ?_), Subtype.ext (funext fun t ↦ ?_)⟩,
    fun c t ↦ hmem c t⟩
  · change g 0 t = m.val t
    by_cases h : 0 < x.val t
    · have h1 : r 0 ⟨t, h⟩ ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg (by linarith [ha0 ⟨t, h⟩]) (sub_pos.2 (hab _)).le
      rw [hg 0 h, max_eq_left ((min_le_right _ _).trans (h1.trans (nonneg m t)))]
    · rw [hg0 0 h]
      exact le_antisymm (nonneg m t) ((hmx t).trans (hx0 h).le)
  · change g 1 t = x.val t
    by_cases h : 0 < x.val t
    · have h1 : 1 ≤ r 1 ⟨t, h⟩ := by
        rw [one_le_div (sub_pos.2 (hab _))]
        linarith [hb1 ⟨t, h⟩]
      rw [hg 1 h, min_eq_left ((le_one x t).trans h1), max_eq_right (hmx t)]
    · rw [hg0 1 h, hx0 h]

instance : LocallyPathConnectedSpace (Space P) := by
  refine .of_bases (p := fun x (i : Finset T × ℝ) ↦ 0 < i.2)
    (s := fun x i ↦ {y : Space P | ∀ t ∈ i.1, |y.val t - x.val t| < i.2}) (fun x ↦ ⟨fun U ↦ ?_⟩)
    fun x i hi ↦ ?_
  · constructor
    · intro hU
      obtain ⟨F, ε, hε, h⟩ := exists_box hU
      exact ⟨(F, ε), hε, h⟩
    · rintro ⟨⟨F, ε⟩, hε, h⟩
      exact mem_of_superset (box_mem x F hε) h
  · refine ⟨x, fun t _ ↦ by rwa [sub_self, abs_zero], fun {y} hy ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := exists_path (m := meet x y) (x := x) fun t ↦ min_le_left _ _
    obtain ⟨δ, hδ⟩ := exists_path (m := meet x y) (x := y) fun t ↦ min_le_right _ _
    have hm (t : T) : (meet x y).val t = min (x.val t) (y.val t) := rfl
    refine JoinedIn.trans (y := meet x y) ⟨γ.symm, fun c t ht ↦ ?_⟩ ⟨δ, fun c t ht ↦ ?_⟩
    · have h1 := hγ (unitInterval.symm c) t
      have h2 := abs_lt.1 (hy t ht)
      change |(γ (unitInterval.symm c)).val t - _| < _
      rw [hm] at h1
      rw [abs_lt]
      constructor
      · rcases min_choice (x.val t) (y.val t) with h | h <;> rw [h] at h1 <;> linarith [h1.1]
      · linarith [h1.2]
    · have h1 := hδ c t
      have h2 := abs_lt.1 (hy t ht)
      rw [hm] at h1
      rw [abs_lt]
      constructor
      · rcases min_choice (x.val t) (y.val t) with h | h <;> rw [h] at h1 <;> linarith [h1.1]
      · linarith [h1.2]

/-! ### Covering properties -/

/-- The dendron is not separable if the tree is uncountable. -/
theorem not_separableSpace (P : ArcTree T) (hT : Uncountable T) : ¬SeparableSpace (Space P) := by
  rintro ⟨D, hD, hd⟩
  have h1 : (⋃ x ∈ D, {t | 0 < x.val t}).Countable :=
    hD.biUnion fun x _ ↦ countable_chain P fun s hs t ht ↦ comparable x hs ht
  refine not_countable (α := T) (countable_univ_iff.1 (h1.mono fun t _ ↦ ?_))
  obtain ⟨x, hx, hxD⟩ := hd.inter_open_nonempty _ (isOpen_cone t) ⟨_, tip_mem t⟩
  exact mem_iUnion₂.2 ⟨x, hxD, hx⟩

/-- The set of points in a family of open sets that are in no cone covered by countably many
members of the family meets only countably many cones. -/
private theorem countable_nodes {ι : Type*} (U : ι → Set (Space P)) (hU : ∀ i, IsOpen (U i))
    {R : Set (Space P)} (hRU : R ⊆ ⋃ i, U i)
    (hR : ∀ t, (∃ J : Set ι, J.Countable ∧ cone P t ⊆ ⋃ i ∈ J, U i) → Disjoint R (cone P t)) :
    {t | (R ∩ cone P t).Nonempty}.Countable := by
  by_contra hun
  let B : Set T := {t | (R ∩ cone P t).Nonempty}
  let M : Set T := {t | t ∉ B ∧ ∀ s < t, s ∈ B}
  have hM : M.Countable := P.antichain M fun s hs t ht hst ↦ by
    by_contra hne
    exact hs.1 (ht.2 s (lt_of_le_of_ne hst hne))
  have h1 : (⋃ m ∈ M, Iic m).Countable := hM.biUnion fun m _ ↦ P.countable_Iic m
  obtain ⟨t, htB, ht⟩ : ∃ t ∈ B, t ∉ ⋃ m ∈ M, Iic m := by
    by_contra! h
    exact hun (h1.mono h)
  have habove (s : T) (hts : t ≤ s) : s ∈ B := by
    by_contra hs
    have hne : {u | u ∉ B ∧ u ≤ s}.Nonempty := ⟨s, hs, le_rfl⟩
    have hm := P.wf.min_mem _ hne
    have hmM : P.wf.min _ hne ∈ M := ⟨hm.1, fun u hu ↦ by
      by_contra huB
      exact P.not_lt_min hne ⟨huB, hu.le.trans hm.2⟩ hu⟩
    rcases P.total hts hm.2 with h | h
    · exact ht (mem_iUnion₂.2 ⟨_, hmM, h⟩)
    · obtain ⟨x, hxR, hx⟩ := htB
      exact hm.1 ⟨x, hxR, cone_subset.2 h hx⟩
  obtain ⟨x, hxR, hx⟩ := htB
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hRU hxR)
  obtain ⟨s, hs⟩ := exists_cone_subset ((hU i).inter (isOpen_cone t)) ⟨hi, hx⟩ hx
  have hts : t ≤ s := cone_subset.1 (hs.trans inter_subset_right)
  obtain ⟨y, hyR, hy⟩ := habove s hts
  refine disjoint_left.1 (hR s ⟨{i}, countable_singleton i, ?_⟩) hyR hy
  simpa using hs.trans inter_subset_left

instance : HereditarilyLindelofSpace (Space P) := by
  refine ⟨fun A _ ↦ isLindelof_of_countable_subcover fun {ι} U hU hAU ↦ ?_⟩
  let good : Set T := {t | ∃ J : Set ι, J.Countable ∧ cone P t ⊆ ⋃ i ∈ J, U i}
  let M : Set T := {t | t ∈ good ∧ ∀ s < t, s ∉ good}
  have hM : M.Countable := P.antichain M fun s hs t ht hst ↦ by
    by_contra hne
    exact ht.2 s (lt_of_le_of_ne hst hne) hs.1
  choose! J hJ hJU using fun t (ht : t ∈ good) ↦ ht
  let R : Set (Space P) := A \ ⋃ t ∈ good, cone P t
  have hB := countable_nodes U hU (R := R) (sdiff_subset.trans hAU) fun t ht ↦
    disjoint_left.2 fun x hx hxt ↦ hx.2 (mem_iUnion₂.2 ⟨t, ht, hxt⟩)
  have hsc : SecondCountableTopology R := by
    let B : Set T := {t | (R ∩ cone P t).Nonempty}
    have : Countable B := hB.to_subtype
    let f : R → B → ℝ := fun x t ↦ x.val.val t
    have hf : IsInducing f := by
      refine isInducing_iff_nhds.2 fun x ↦ le_antisymm ?_ ?_
      · refine (Continuous.tendsto ?_ x).le_comap
        exact continuous_pi fun t ↦ (continuous_coord _).comp continuous_subtypeVal
      · intro V hV
        rw [nhds_subtype_eq_comap, mem_comap] at hV
        obtain ⟨V', hV', hVV⟩ := hV
        obtain ⟨F, ε, hε, h⟩ := exists_box hV'
        have h1 : {z : B → ℝ | ∀ t ∈ F, ∀ h : t ∈ B, |z ⟨t, h⟩ - f x ⟨t, h⟩| < ε} ∈ 𝓝 (f x) := by
          refine (Finset.eventually_all F).2 fun t _ ↦ ?_
          by_cases h : t ∈ B
          · have h2 : Continuous fun z : B → ℝ ↦ |z ⟨t, h⟩ - f x ⟨t, h⟩| :=
              ((continuous_apply _).sub continuous_const).abs
            filter_upwards [h2.continuousAt.eventually_lt continuousAt_const
              (show |f x ⟨t, h⟩ - f x ⟨t, h⟩| < ε by simpa using hε)] with z hz _
            exact hz
          · exact Eventually.of_forall fun z h' ↦ (h h').elim
        refine ⟨_, h1, fun y hy ↦ hVV (h _ fun t ht ↦ ?_)⟩
        by_cases hB : t ∈ B
        · exact hy t ht hB
        · have h3 (z : R) : z.val.val t = 0 := by
            by_contra hz
            exact hB ⟨z, z.property, (nonneg z.val t).lt_of_ne' hz⟩
          rw [h3, h3, sub_self, abs_zero]
          exact hε
    exact hf.secondCountableTopology
  have hRL : IsLindelof R := isLindelof_iff_isLindelof_univ.2 isLindelof_univ
  obtain ⟨J', hJ', hcov⟩ := hRL.elim_countable_subcover U hU (sdiff_subset.trans hAU)
  refine ⟨J' ∪ ⋃ t ∈ M, J t, hJ'.union (hM.biUnion fun t ht ↦ hJ t ht.1), fun x hx ↦ ?_⟩
  by_cases hxg : x ∈ ⋃ t ∈ good, cone P t
  · obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 hxg
    have hne : {s | s ∈ good ∧ s ≤ t}.Nonempty := ⟨t, ht, le_rfl⟩
    have hm := P.wf.min_mem _ hne
    have hmM : P.wf.min _ hne ∈ M := ⟨hm.1, fun u hu hug ↦
      P.not_lt_min hne ⟨hug, hu.le.trans hm.2⟩ hu⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hJU _ hm.1 (cone_subset.2 hm.2 hxt))
    exact mem_iUnion₂.2 ⟨i, .inr (mem_iUnion₂.2 ⟨_, hmM, hi⟩), hxi⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hcov ⟨hx, hxg⟩)
    exact mem_iUnion₂.2 ⟨i, .inl hi, hxi⟩

end TopologyByExample.OpenProblems.Resolved.TreeDendron
