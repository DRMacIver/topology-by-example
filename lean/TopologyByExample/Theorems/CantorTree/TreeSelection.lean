/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.TreeData

/-!
# Approximating continuous maps into the Cantor set

In the complete space of maps with fixed values on a finite set, use Baire
category to separate every clopen set missing the prescribed points from its
complement. Simultaneously avoid a closed obstacle on all those clopen sets
and omit a countable dense family of target values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

local instance cc : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
local instance td : TotallyDisconnectedSpace cantorSet :=
  totallyDisconnectedSpace_subtype_iff.mpr BernsteinMeagreReservoir.totallyDisconnected_cantorSet
local instance pe : PerfectSpace cantorSet := Conj5CantorCenters.cantor_perfectSpace
local instance ne : Nonempty cantorSet := ⟨⟨0, zero_mem_cantorSet⟩⟩

variable {X : Type} [MetricSpace X] [CompactSpace X] [ZeroDimensionalSpace X]

/-- A clopen refinement supplies a continuous selection with finite range. -/
theorem finite_selection {R : X → cantorSet → Prop}
    (ho : ∀ y, IsOpen {x | R x y}) (h : ∀ x, ∃ y, R x y) :
    ∃ g : C(X, cantorSet), (range g).Finite ∧ ∀ x, R x (g x) := by
  classical
  choose y hy using h
  choose U hUc hxU hUV using fun x ↦ exists_isClopen_mem_of_isOpen (ho (y x)) (hy x)
  obtain ⟨I, hI⟩ := isCompact_univ.elim_finite_subcover U (fun x ↦ (hUc x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  obtain ⟨C, hCc, _, hCD, hcover, hdis⟩ := exists_clopen_partition_of_clopen_cover
    (Z := fun _ : I ↦ (∅ : Set X)) (D := fun i ↦ U i.val) (fun _ ↦ isClosed_empty)
    (fun i ↦ hUc i) (fun _ ↦ empty_subset _) (by intro i hi j hj hij; simp)
  have hchoose (x : X) : ∃ i : I, x ∈ C i := by
    apply mem_iUnion.mp
    apply hcover
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hI (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩
  choose k hk using hchoose
  let g (x : X) := y (k x).val
  have hg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply (continuousAt_const (y := g x)).congr_of_eventuallyEq
    filter_upwards [(hCc (k x)).isOpen.mem_nhds (hk x)] with z hz
    have he : k z = k x := by
      by_contra hne
      exact disjoint_left.mp (hdis (mem_univ _) (mem_univ _) hne) (hk z) hz
    simp [g, he]
  exact ⟨⟨g, hg⟩, (I.finite_toSet.image y).subset (by
    rintro _ ⟨x, rfl⟩
    exact ⟨_, (k x).property, rfl⟩),
    fun x ↦ hUV _ (hCD _ (hk x))⟩

/-- Pin constraints used in a selection. -/
def Match (S : Set X) (f : X → cantorSet) (x : X) (y : cantorSet) : Prop :=
  x ∈ S → y = f x

omit [CompactSpace X] [ZeroDimensionalSpace X] in
/-- Local pin conditions are open. -/
theorem open_match {S : Set X} (hs : S.Finite) (f : X → cantorSet) (y : cantorSet) :
    IsOpen {x | Match S f x y} := by
  apply isClosed_compl_iff.mp
  exact (hs.subset (by intro x hx; by_contra hn; exact hx (fun h ↦ (hn h).elim))).isClosed

/-- Maps retaining the specified values. -/
abbrev Fixed (S : Set X) (f : C(X, cantorSet)) :=
  {g : C(X, cantorSet) // ∀ x ∈ S, g x = f x}

instance fixed_complete (S : Set X) (f : C(X, cantorSet)) : CompleteSpace (Fixed S f) := by
  have hc : IsClosed {g : C(X, cantorSet) | ∀ x ∈ S, g x = f x} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_eval_const x) continuous_const
  exact hc.completeSpace_coe

/-- Open condition on a compact parameter. -/
theorem open_all {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] [CompactSpace Z]
    {P : Y → Z → Prop} (h : IsOpen {p : Y × Z | P p.1 p.2}) :
    IsOpen {y | ∀ z, P y z} := by
  apply isClosed_compl_iff.mp
  convert isClosedMap_fst_of_compactSpace _ h.isClosed_compl using 1
  ext y
  simp [mem_image]


variable {S : Set X} {f : C(X, cantorSet)}

/-- Maps missing a closed obstacle at every parameter. -/
def Avoid (S : Set X) (f : C(X, cantorSet)) (E : Set (X × cantorSet)) :
    Set (Fixed S f) := {g | ∀ x, (x, g.val x) ∉ E}

omit [ZeroDimensionalSpace X] in
/-- Avoidance is open. -/
theorem open_avoid {E : Set (X × cantorSet)} (he : IsClosed E) :
    IsOpen (Avoid S f E) := by
  apply open_all
  exact he.isOpen_compl.preimage (continuous_snd.prodMk (by fun_prop))

/-- Avoidance is dense when the sections have dense complements. -/
theorem dense_avoid (hs : S.Finite) {E : Set (X × cantorSet)} (he : IsClosed E)
    (hd : ∀ x, Dense {y | (x, y) ∉ E}) (hp : ∀ x ∈ S, (x, f x) ∉ E) :
    Dense (Avoid S f E) := by
  intro g
  rw [Metric.mem_closure_iff]
  intro ε hε
  let R (x : X) (y : cantorSet) := Match S f x y ∧ (x, y) ∉ E ∧ dist y (g.val x) < ε
  have ho (y) : IsOpen {x | R x y} :=
    (open_match hs f y).inter ((he.isOpen_compl.preimage
      (continuous_id.prodMk continuous_const)).inter
      (isOpen_lt (continuous_const.dist g.val.continuous) continuous_const))
  have h (x) : ∃ y, R x y := by
    by_cases hx : x ∈ S
    · exact ⟨f x, fun _ ↦ rfl, hp x hx, by simpa [g.property x hx]⟩
    obtain ⟨y, hy, hye⟩ := (hd x).inter_open_nonempty _ Metric.isOpen_ball
      (Metric.nonempty_ball.mpr hε : (Metric.ball (g.val x) ε).Nonempty)
    exact ⟨y, fun h ↦ (hx h).elim, hye, hy⟩
  obtain ⟨u, _, hu⟩ := finite_selection ho h
  refine ⟨⟨u, fun x hx ↦ (hu x).1 hx⟩, fun x ↦ (hu x).2.1, ?_⟩
  rw [dist_comm]
  exact (ContinuousMap.dist_lt_iff hε).mpr fun x ↦ (hu x).2.2

/-- Separation of a clopen set from its complement. -/
def Sep (S : Set X) (f : C(X, cantorSet)) (A : Set X) :
    Set (Fixed S f) := {g | ∀ p : X × X, p.1 ∈ A → p.2 ∉ A → g.val p.1 ≠ g.val p.2}

omit [ZeroDimensionalSpace X] in
/-- Separation is open. -/
theorem open_sep {A : Set X} (ha : IsClopen A) : IsOpen (Sep S f A) := by
  apply open_all
  simp only [ne_eq, ← not_and]
  apply isClosed_compl_iff.mp
  simp only [compl_ofPred, not_not, ofPred_and]
  exact (ha.isClosed.preimage continuous_snd.fst).inter
    ((ha.isOpen.isClosed_compl.preimage continuous_snd.snd).inter
      (isClosed_eq (by fun_prop) (by fun_prop)))

/-- Separation is dense when the clopen side has no pins. -/
theorem dense_sep (hs : S.Finite) {A : Set X} (ha : IsClopen A)
    (hsa : Disjoint S A) : Dense (Sep S f A) := by
  intro g
  rw [Metric.mem_closure_iff]
  intro ε hε
  have hr : ∀ x, ∃ y : cantorSet, Match S f x y ∧ dist y (g.val x) < ε :=
    fun x ↦ ⟨g.val x, g.property x, by simpa⟩
  obtain ⟨v, hv, hvx⟩ := finite_selection
    (fun y ↦ (open_match hs f y).inter
      (isOpen_lt (continuous_const.dist g.val.continuous) continuous_const)) hr
  have hu : ∀ x, ∃ y : cantorSet, y ∉ range v ∧ dist y (g.val x) < ε := by
    intro x
    obtain ⟨y, hy, hyv⟩ := Conj5CantorCenters.exists_cantor_point_avoiding_countable
      hv.countable Metric.isOpen_ball (Metric.nonempty_ball.mpr hε :
        (Metric.ball (g.val x) ε).Nonempty)
    exact ⟨y, hyv, hy⟩
  obtain ⟨u, _, hux⟩ := finite_selection
    (fun y ↦ (isOpen_const (p := y ∉ range v)).inter
      (isOpen_lt (continuous_const.dist g.val.continuous) continuous_const)) hu
  classical
  let w : C(X, cantorSet) :=
    ⟨A.piecewise u v, continuous_piecewise (by simp [isClopen_iff_frontier_eq_empty.mp ha])
      u.continuous.continuousOn v.continuous.continuousOn⟩
  have hw (x) (hx : x ∈ S) : w x = f x := by
    exact (piecewise_eq_of_notMem _ _ _ (hsa.notMem_of_mem_left hx)).trans ((hvx x).1 hx)
  refine ⟨⟨w, hw⟩, ?_, ?_⟩
  · intro p hp hq he
    change A.piecewise u v p.1 = A.piecewise u v p.2 at he
    simp [piecewise, hp, hq] at he
    exact (hux _).1 ⟨_, he.symm⟩
  rw [dist_comm]
  apply (ContinuousMap.dist_lt_iff hε).mpr
  intro x
  change dist (A.piecewise u v x) (g.val x) < ε
  by_cases hx : x ∈ A
  · simpa [piecewise, hx] using (hux x).2
  · simpa [piecewise, hx] using (hvx x).2

/-- Dense avoidance of a closed obstacle off the specified points,
together with separation of points outside the pin set. -/
theorem refine_map (hs : S.Finite) {E : Set (X × cantorSet)} (he : IsClosed E)
    (hd : ∀ x, Dense {y | (x, y) ∉ E}) (f : C(X, cantorSet)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, cantorSet), dist g f < ε ∧ (∀ x ∈ S, g x = f x) ∧
      (∀ x ∉ S, (x, g x) ∉ E) ∧ (∀ x ∉ S, ∀ y, g x = g y → x = y) ∧
      Dense (range g)ᶜ := by
  classical
  let I := {A : Clopens X // Disjoint S (A : Set X)}
  let : Countable (Clopens X) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let L (i : I) : Set (X × cantorSet) := E ∩ Prod.fst ⁻¹' (i.val : Set X)
  have hc (i : I) : IsClosed (L i) :=
    he.inter (i.val.isClopen.isClosed.preimage continuous_fst)
  let V (i : I) := Avoid S f (L i) ∩ Sep S f i.val
  have hvo (i : I) : IsOpen (V i) := (open_avoid (hc i)).inter (open_sep i.val.isClopen)
  have hvd (i : I) : Dense (V i) := by
    apply Dense.inter_of_Gδ (open_avoid (hc i)).isGδ (open_sep i.val.isClopen).isGδ
    · exact dense_avoid hs (hc i) (fun x ↦ by
        refine Dense.mono ?_ (hd x)
        exact fun _ hy hy' ↦ hy hy'.1)
        (fun x hx h ↦ i.property.notMem_of_mem_left hx h.2)
    exact dense_sep hs i.val.isClopen i.property
  have hh : Dense (f '' S)ᶜ := by
    apply dense_iff_inter_open.mpr
    exact fun _ hu hn ↦ Conj5CantorCenters.exists_cantor_point_avoiding_countable
      (hs.image f).countable hu hn
  obtain ⟨T, ht, htc, htd⟩ := hh.exists_countable_dense_subset
  let : Countable T := htc.to_subtype
  let H (t : T) : Set (X × cantorSet) := Prod.snd ⁻¹' {t.val}
  have hh' (t : T) : IsClosed (H t) := isClosed_singleton.preimage continuous_snd
  have hdo (t : T) : IsOpen (Avoid S f (H t)) := open_avoid (hh' t)
  have hdd (t : T) : Dense (Avoid S f (H t)) := by
    apply dense_avoid hs (hh' t) _ (fun x hx heq ↦ ht t.property ⟨x, hx, heq⟩)
    intro x
    apply dense_iff_inter_open.mpr
    exact fun _ hu hn ↦ Conj5CantorCenters.exists_cantor_point_avoiding_countable
      (countable_singleton t.val) hu hn
  have hh'' := Dense.inter_of_Gδ (IsGδ.iInter fun i ↦ (hvo i).isGδ)
    (IsGδ.iInter fun t ↦ (hdo t).isGδ) (dense_iInter_of_isOpen hvo hvd)
    (dense_iInter_of_isOpen hdo hdd)
  obtain ⟨g, ⟨gv, gt⟩, gd⟩ := Metric.mem_closure_iff.mp
    (hh'' ⟨f, fun _ _ ↦ rfl⟩) ε hε
  refine ⟨g.val, by rw [dist_comm]; exact gd, g.property, ?_, ?_, ?_⟩
  · intro x hx h
    obtain ⟨A, ha, hxa, has⟩ := exists_isClopen_mem_of_isOpen hs.isClosed.isOpen_compl hx
    exact (mem_iInter.mp gv ⟨⟨A, ha⟩, disjoint_left.mpr fun _ h h' ↦ has h' h⟩).1 x
      ⟨h, hxa⟩
  · intro x hx y eq
    by_contra hxy
    obtain ⟨A, ha, hxa, has⟩ := exists_isClopen_mem_of_isOpen
      (hs.insert y).isClosed.isOpen_compl (show x ∉ insert y S from by simp [hx, hxy])
    exact (mem_iInter.mp gv ⟨⟨A, ha⟩,
      disjoint_left.mpr fun _ h h' ↦ has h' (Or.inr h)⟩).2 (x, y) hxa
      (fun h ↦ has h (Or.inl rfl)) eq
  · refine Dense.mono ?_ htd
    rintro _ ht' ⟨x, rfl⟩
    exact mem_iInter.mp gt ⟨_, ht'⟩ x rfl

end TopologyByExample.MetricZFC
