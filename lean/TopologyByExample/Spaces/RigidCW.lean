/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# A rigid CW-complex

Each point receives a distinct infinite cardinal label. At every point of every open
cell, attach that many cells of the next dimension, collapsing each boundary sphere to
the given point. The topology recovers the label of a point as the largest size of a
disjoint family of nonclosed sets made closed by adjoining the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.RigidCW

/-- The level indices and the enumerations of points and attached cells. -/
structure Data where
  /-- A common index set for the cells and points at each level. -/
  A : Type
  /-- The number of cells to attach at each point. -/
  κ : ℕ × A → Cardinal.{0}
  /-- The labels distinguish points. -/
  injective : Injective κ
  /-- Each label dominates the size of a cell. -/
  lower : ∀ p, 𝔠 ≤ κ p
  /-- The interiors of the cells partition a level. -/
  e : ∀ n : ℕ, (A × ↥(ball (0 : Fin n → ℝ) 1)) ≃ A
  /-- The family of next-level cells indexed by their attaching points. -/
  w : ∀ n : ℕ, A ≃ Σ a : A, (κ (n, a)).out
  /-- A distinguished index. -/
  a₀ : A

namespace Data

variable (D : Data)

/-- Points are indexed by their dimension and their position at that level. -/
structure X where
  /-- Dimension of the unique open cell containing the point. -/
  level : ℕ
  /-- Index within the level. -/
  index : D.A

instance : Nontrivial D.X :=
  ⟨⟨0, D.a₀⟩, ⟨1, D.a₀⟩, fun h ↦ Nat.zero_ne_one (congrArg X.level h)⟩

/-- The zeroth level alone has cardinality `#D.A`. -/
theorem mk_le : #D.A ≤ #D.X :=
  mk_le_of_injective (f := fun a ↦ (⟨0, a⟩ : D.X)) (fun _ _ h ↦ congrArg X.index h)

/-- The parameter space of an `n`-cell, with the maximum norm. -/
abbrev E (n : ℕ) := Fin n → ℝ

/-- Coordinates for the open cell. -/
abbrev B (n : ℕ) := ball (0 : E n) 1

private lemma mem_zero_ball (v : E 0) : v ∈ B 0 := by
  rw [Subsingleton.elim v 0]
  exact mem_ball_self zero_lt_one

/-- The attaching point, with a dummy value at dimension zero. -/
def parent : ℕ → D.A → D.X
  | 0, c => ⟨0, c⟩
  | n + 1, c => ⟨n, (D.w n c).1⟩

open Classical in
/-- The characteristic map, constant on the exterior of the ball. -/
def chart (n : ℕ) (c : D.A) (v : E n) : D.X :=
  if h : v ∈ B n then ⟨n, D.e n (c, ⟨v, h⟩)⟩ else D.parent n c

private lemma chart_in (n : ℕ) (c : D.A) {v : E n} (hv : v ∈ B n) :
    D.chart n c v = ⟨n, D.e n (c, ⟨v, hv⟩)⟩ := by
  unfold chart
  exact dite_eq_left hv

private lemma chart_out (n : ℕ) (c : D.A) {v : E n} (hv : v ∉ B n) :
    D.chart n c v = D.parent n c := by
  unfold chart
  exact dite_eq_right hv

private lemma chart_dim (n : ℕ) (c : D.A) (v : E n) :
    (D.chart n c v).level ≤ n := by
  by_cases h : v ∈ B n
  · rw [D.chart_in n c h]
  rw [D.chart_out n c h]
  cases n with
  | zero => exact le_rfl
  | succ n => exact Nat.le_succ n

private lemma chart_decode (n : ℕ) (a : D.A) :
    D.chart n ((D.e n).symm a).1 ((D.e n).symm a).2.val = ⟨n, a⟩ := by
  rw [D.chart_in n _ ((D.e n).symm a).2.property, Prod.mk.eta, Equiv.apply_symm_apply]

/-- The final topology of the characteristic maps. -/
instance topo : TopologicalSpace D.X :=
  ⨆ n, ⨆ c, TopologicalSpace.coinduced (D.chart n c) inferInstance

private lemma open_iff (U : Set D.X) :
    IsOpen U ↔ ∀ n c, IsOpen (D.chart n c ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

private lemma closed_iff (U : Set D.X) :
    IsClosed U ↔ ∀ n c, IsClosed (D.chart n c ⁻¹' U) := by
  simp only [← isOpen_compl_iff, D.open_iff, preimage_compl]

private lemma continuous_chart (n : ℕ) (c : D.A) : Continuous (D.chart n c) :=
  continuous_def.mpr fun U hU ↦ (D.open_iff U).mp hU n c

/-! ## Descendants of subsets of an open cell -/

/-- Index of the ancestor at level `n`, for points at or above that level. -/
def ancestor (n : ℕ) : ℕ → D.A → D.A
  | 0, a => a
  | m + 1, a =>
    if n < m + 1 then ancestor n m (D.w m ((D.e (m + 1)).symm a).1).1 else a

private lemma ancestor_self (n : ℕ) (a : D.A) : D.ancestor n n a = a := by
  cases n <;> simp [ancestor]

/-- Descendants of the cell points whose coordinates lie in `V`. -/
def sector (n : ℕ) (c : D.A) (V : Set (E n)) : Set D.X :=
  {x | n ≤ x.level ∧ ((D.e n).symm (D.ancestor n x.level x.index)).1 = c ∧
    ((D.e n).symm (D.ancestor n x.level x.index)).2.val ∈ V}

private lemma sector_level (n : ℕ) (c a : D.A) (V : Set (E n)) :
    (⟨n, a⟩ : D.X) ∈ D.sector n c V ↔
      ((D.e n).symm a).1 = c ∧ ((D.e n).symm a).2.val ∈ V := by
  simp [sector, ancestor_self]

private lemma sector_mono (n : ℕ) (c : D.A) {V W : Set (E n)} (h : V ⊆ W) :
    D.sector n c V ⊆ D.sector n c W := fun _ hx ↦ ⟨hx.1, hx.2.1, h hx.2.2⟩

private lemma sector_chart (n : ℕ) (c d : D.A) (V : Set (E n)) (v : E n) :
    D.chart n d v ∈ D.sector n c V ↔ v ∈ B n ∧ d = c ∧ v ∈ V := by
  by_cases h : v ∈ B n
  · rw [D.chart_in n d h, D.sector_level, Equiv.symm_apply_apply]
    simp [h]
  rw [D.chart_out n d h]
  cases n with
  | zero => exact (h (mem_zero_ball v)).elim
  | succ n => simp [h, parent, sector]

private lemma preimage_own (n : ℕ) (c : D.A) (V : Set (E n)) :
    D.chart n c ⁻¹' D.sector n c V = B n ∩ V := by
  ext v
  simp [sector_chart]

private lemma sector_above (n m : ℕ) (c d : D.A) (V : Set (E n)) (h : n ≤ m)
    (v : E (m + 1)) :
    D.chart (m + 1) d v ∈ D.sector n c V ↔ D.parent (m + 1) d ∈ D.sector n c V := by
  by_cases hv : v ∈ B (m + 1)
  · rw [D.chart_in _ _ hv]
    simp [sector, parent, ancestor, h, Nat.le_succ_of_le h]
  rw [D.chart_out _ _ hv]

private lemma preimage_other (n : ℕ) (c : D.A) (V : Set (E n)) (m : ℕ) (d : D.A)
    (h : (m, d) ≠ (n, c)) :
    D.chart m d ⁻¹' D.sector n c V = ∅ ∨ D.chart m d ⁻¹' D.sector n c V = univ := by
  rcases lt_trichotomy m n with hlt | rfl | hgt
  · left
    exact eq_empty_of_forall_notMem fun v hv ↦
      (not_le.mpr hlt) (hv.1.trans (D.chart_dim m d v))
  · left
    exact eq_empty_of_forall_notMem fun v hv ↦
      h (congrArg (Prod.mk m) ((D.sector_chart m c d V v).mp hv).2.1)
  · cases m with
    | zero => omega
    | succ m =>
      have ha := D.sector_above n m c d V (Nat.le_of_lt_succ hgt)
      by_cases hp : D.parent (m + 1) d ∈ D.sector n c V
      · exact Or.inr (eq_univ_of_forall fun v ↦ (ha v).mpr hp)
      exact Or.inl (eq_empty_of_forall_notMem fun v hv ↦ hp ((ha v).mp hv))

private lemma sector_open (n : ℕ) (c : D.A) {V : Set (E n)} (ho : IsOpen V) :
    IsOpen (D.sector n c V) := by
  rw [D.open_iff]
  intro m d
  by_cases h : (m, d) = (n, c)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [D.preimage_own]
    exact isOpen_ball.inter ho
  rcases D.preimage_other n c V m d h with e | e
  · rw [e]; exact isOpen_empty
  · rw [e]; exact isOpen_univ

private lemma sector_closed (n : ℕ) (c : D.A) {V : Set (E n)} (hc : IsClosed V)
    (hb : V ⊆ B n) : IsClosed (D.sector n c V) := by
  rw [D.closed_iff]
  intro m d
  by_cases h : (m, d) = (n, c)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [D.preimage_own, inter_eq_self_of_subset_right hb]
    exact hc
  rcases D.preimage_other n c V m d h with e | e
  · rw [e]; exact isClosed_empty
  · rw [e]; exact isClosed_univ

private lemma separate {m n : ℕ} {a b : D.A} (h : m ≤ n)
    (hne : (⟨n, a⟩ : D.X) ≠ ⟨m, b⟩) :
    Disjoint (𝓝 (⟨n, a⟩ : D.X)) (𝓝 (⟨m, b⟩ : D.X)) := by
  let c := ((D.e n).symm a).1
  let v := ((D.e n).symm a).2.val
  have hv : v ∈ B n := ((D.e n).symm a).2.property
  have hex : ∃ V : Set (E n), IsOpen V ∧ v ∈ V ∧ (⟨m, b⟩ : D.X) ∉ D.sector n c V := by
    by_cases hy : (⟨m, b⟩ : D.X) ∈ D.sector n c univ
    · obtain rfl : m = n := le_antisymm h hy.1
      have hc := ((D.sector_level _ c b univ).mp hy).1
      refine ⟨{((D.e m).symm b).2.val}ᶜ, isClosed_singleton.isOpen_compl, ?_, ?_⟩
      · intro he
        apply hne
        apply congrArg (@X.mk D m)
        exact (D.e m).symm.injective (Prod.ext hc.symm (Subtype.ext he))
      · exact fun hx ↦ ((D.sector_level _ c b _).mp hx).2 rfl
    exact ⟨univ, isOpen_univ, mem_univ _, hy⟩
  obtain ⟨V, ho, hvV, hV⟩ := hex
  obtain ⟨K, hK, hc, hs⟩ :=
    exists_mem_nhds_isClosed_subset ((isOpen_ball.inter ho).mem_nhds ⟨hv, hvV⟩)
  refine Filter.disjoint_iff.mpr ⟨D.sector n c (interior K), ?_, (D.sector n c K)ᶜ,
    ?_, disjoint_compl_right.mono_left (D.sector_mono n c interior_subset)⟩
  · exact (D.sector_open n c isOpen_interior).mem_nhds
      ((D.sector_level n c a _).mpr ⟨rfl, mem_interior_iff_mem_nhds.mpr hK⟩)
  · exact (D.sector_closed n c hc (hs.trans inter_subset_left)).isOpen_compl.mem_nhds
      (fun hy ↦ hV (D.sector_mono n c (hs.trans inter_subset_right) hy))

/-- A small closed neighborhood inside an open cell separates a point from any
other point of the same or a lower level, after passing to descendants. -/
instance : T2Space D.X := by
  rw [t2Space_iff_disjoint_nhds]
  rintro ⟨n, a⟩ ⟨m, b⟩ h
  rcases le_total m n with hmn | hnm
  · exact D.separate hmn h
  exact (D.separate hnm h.symm).symm

/-! ## The CW structure -/

private def coord (n : ℕ) (x : D.X) : E n := ((D.e n).symm x.index).2.val

private lemma coord_chart (n : ℕ) (c : D.A) {v : E n} (hv : v ∈ B n) :
    D.coord n (D.chart n c v) = v := by
  rw [D.chart_in n c hv]
  simp [coord]

private def cellMap (n : ℕ) (c : D.A) : PartialEquiv (E n) D.X where
  toFun := D.chart n c
  invFun := D.coord n
  source := B n
  target := D.chart n c '' B n
  map_source' v hv := mem_image_of_mem _ hv
  map_target' x _ := ((D.e n).symm x.index).2.property
  left_inv' _ hv := D.coord_chart n c hv
  right_inv' := by
    rintro _ ⟨v, hv, rfl⟩
    rw [D.coord_chart n c hv]

private lemma continuousOn_coord (n : ℕ) (c : D.A) :
    ContinuousOn (D.coord n) (D.chart n c '' B n) := by
  rw [_root_.continuousOn_iff']
  intro V hV
  refine ⟨D.sector n c V, D.sector_open n c hV, ?_⟩
  ext x
  by_cases hx : x ∈ D.chart n c '' B n
  · obtain ⟨v, hv, rfl⟩ := hx
    simp only [mem_inter_iff, mem_preimage, D.coord_chart n c hv, D.sector_chart, hv,
      true_and]
  simp [hx]

private lemma chart_disjoint :
    (univ : Set (Σ _ : ℕ, D.A)).PairwiseDisjoint
      (fun i ↦ D.chart i.1 i.2 '' B i.1) := by
  rintro ⟨n, c⟩ _ ⟨m, d⟩ _ hne
  apply Set.disjoint_left.mpr
  rintro _ ⟨v, hv, rfl⟩ ⟨u, hu, he⟩
  change D.chart m d u = D.chart n c v at he
  rw [D.chart_in m d hu, D.chart_in n c hv] at he
  obtain ⟨rfl, he⟩ := X.mk.inj he
  have hdc := congrArg Prod.fst ((D.e m).injective he)
  exact hne (congrArg (Sigma.mk m) hdc.symm)

private lemma mem_own (n : ℕ) (a : D.A) :
    (⟨n, a⟩ : D.X) ∈ D.chart n ((D.e n).symm a).1 '' closedBall 0 1 :=
  ⟨_, ball_subset_closedBall ((D.e n).symm a).2.property, D.chart_decode n a⟩

private lemma chart_mem_closed (n : ℕ) (c : D.A) (v : E n) :
    D.chart n c v ∈ D.chart n c '' closedBall 0 1 := by
  by_cases hv : v ∈ B n
  · exact mem_image_of_mem _ (ball_subset_closedBall hv)
  cases n with
  | zero => exact (hv (mem_zero_ball v)).elim
  | succ n =>
    obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (n + 1)))).mpr
      (show (0 : ℝ) ≤ 1 from zero_le_one)
    refine ⟨u, sphere_subset_closedBall hu, ?_⟩
    rw [D.chart_out _ c (Set.disjoint_left.mp sphere_disjoint_ball hu), D.chart_out _ c hv]

private lemma chart_frontier (n : ℕ) (c : D.A) :
    ∃ I : ℕ → Finset D.A, MapsTo (D.chart n c) (sphere 0 1)
      (⋃ m < n, ⋃ j ∈ I m, D.chart m j '' closedBall 0 1) := by
  cases n with
  | zero =>
    exact ⟨fun _ ↦ ∅, fun v hv ↦
      (Set.disjoint_left.mp sphere_disjoint_ball hv (mem_zero_ball v)).elim⟩
  | succ n =>
    let a := (D.w n c).1
    let j := ((D.e n).symm a).1
    refine ⟨fun _ ↦ {j}, fun v hv ↦ ?_⟩
    rw [D.chart_out _ c (Set.disjoint_left.mp sphere_disjoint_ball hv)]
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Nat.lt_succ_self n, mem_iUnion.mpr
      ⟨j, mem_iUnion.mpr ⟨Finset.mem_singleton_self j, D.mem_own n a⟩⟩⟩⟩

/-- All the attaching maps are constant on the boundary sphere. -/
instance : CWComplexSpace D.X := by
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk (fun _ ↦ D.A) D.cellMap (fun _ _ ↦ rfl)
    (fun n c ↦ (D.continuous_chart n c).continuousOn) D.continuousOn_coord
    D.chart_disjoint D.chart_frontier ?_ ?_⟩⟩
  · intro H _ hh
    rw [D.closed_iff]
    intro n c
    have hc := (hh n c).preimage (D.continuous_chart n c)
    rw [preimage_inter, show D.chart n c ⁻¹' (D.cellMap n c '' closedBall 0 1) = univ from
      eq_univ_of_forall (D.chart_mem_closed n c), inter_univ] at hc
    exact hc
  · apply eq_univ_of_forall
    rintro ⟨n, a⟩
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨_, D.mem_own n a⟩⟩

/-! ## How many disjoint sets can be made closed by adjoining a point? -/

/-- Cardinality of the family of cells attached to a point. -/
abbrev label (p : D.X) := D.κ (p.level, p.index)

private lemma label_injective : Injective D.label := by
  rintro ⟨n, a⟩ ⟨m, b⟩ h
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (D.injective h)
  rfl

/-- The cell with index `i` among the cells attached to `p`. -/
def child (p : D.X) (i : (D.label p).out) : D.A :=
  (D.w p.level).symm ⟨p.index, i⟩

private lemma child_injective (p : D.X) : Injective (D.child p) := by
  intro i j h
  exact eq_of_heq (Sigma.mk.inj_iff.mp ((D.w p.level).symm.injective h)).2

private lemma parent_child (p : D.X) (i : (D.label p).out) :
    D.parent (p.level + 1) (D.child p i) = p := by
  simp [parent, child]

/-- The open cell attached at `p` with index `i`, together with all its descendants. -/
def branch (p : D.X) (i : (D.label p).out) : Set D.X :=
  D.sector (p.level + 1) (D.child p i) univ

/-- A branch is an open subset of the complex. -/
lemma branch_open (p : D.X) (i : (D.label p).out) : IsOpen (D.branch p i) :=
  D.sector_open _ _ isOpen_univ

/-- Two distinct branches at a point are disjoint. -/
lemma branch_disjoint (p : D.X) :
    Pairwise fun i j ↦ Disjoint (D.branch p i) (D.branch p j) := by
  intro i j h
  exact Set.disjoint_left.mpr fun _ hi hj ↦
    h (D.child_injective p (hi.2.1.symm.trans hj.2.1))

/-- The characteristic map pulls the branch back to a nonclosed ball. -/
lemma branch_not_closed (p : D.X) (i : (D.label p).out) :
    ¬IsClosed (D.branch p i) := by
  intro h
  have hc := (D.closed_iff _).mp h (p.level + 1) (D.child p i)
  rw [branch, D.preimage_own, inter_univ] at hc
  obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (p.level + 1)))).mpr
    (show (0 : ℝ) ≤ 1 from zero_le_one)
  apply Set.disjoint_left.mp sphere_disjoint_ball hu
  change u ∈ B (p.level + 1)
  rw [← hc.closure_eq, B, closure_ball _ one_ne_zero]
  exact sphere_subset_closedBall hu

/-- Adjoining the attaching point makes each branch closed. -/
lemma branch_closed_insert (p : D.X) (i : (D.label p).out) :
    IsClosed (insert p (D.branch p i)) := by
  rw [D.closed_iff]
  intro m d
  by_cases h : (m, d) = (p.level + 1, D.child p i)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h.symm
    suffices D.chart (p.level + 1) (D.child p i) ⁻¹' insert p (D.branch p i) = univ by
      rw [this]; exact isClosed_univ
    apply eq_univ_of_forall
    intro v
    by_cases hv : v ∈ B (p.level + 1)
    · exact Or.inr ((D.sector_chart _ _ _ _ _).mpr ⟨hv, rfl, mem_univ _⟩)
    exact Or.inl ((D.chart_out _ _ hv).trans (D.parent_child p i))
  rw [insert_eq, preimage_union]
  refine (isClosed_singleton.preimage (D.continuous_chart m d)).union ?_
  unfold branch
  rcases D.preimage_other _ _ _ _ _ h with e | e
  · rw [e]; exact isClosed_empty
  · rw [e]; exact isClosed_univ

-- The maps incident with p are its own map and those of its immediate children.
private abbrev Domain (p : D.X) := E p.level ⊕ ((D.label p).out × E (p.level + 1))

private def incident (p : D.X) : D.Domain p → D.X :=
  Sum.elim (D.chart p.level ((D.e p.level).symm p.index).1)
    (fun z ↦ D.chart (p.level + 1) (D.child p z.1) z.2)

private lemma incident_hit (p : D.X) (m : ℕ) (d : D.A) (v : E m)
    (h : D.chart m d v = p) (u : E m) :
    ∃ z : D.Domain p, D.incident p z = D.chart m d u := by
  subst p
  by_cases hv : v ∈ B m
  · rw [D.chart_in m d hv]
    refine ⟨Sum.inl u, ?_⟩
    simp [incident]
  rw [D.chart_out m d hv]
  cases m with
  | zero => exact (hv (mem_zero_ball v)).elim
  | succ m =>
    refine ⟨Sum.inr ((D.w m d).2, u), ?_⟩
    exact congrArg (fun c ↦ D.chart (m + 1) c u) ((D.w m).symm_apply_apply d)

private lemma hit_of_insert (p : D.X) {U : Set D.X} (hu : ¬IsClosed U)
    (hc : IsClosed (insert p U)) : ∃ z : D.Domain p, D.incident p z ∈ U := by
  rw [D.closed_iff] at hu hc
  push Not at hu
  obtain ⟨m, d, h⟩ := hu
  have hv : ∃ v, D.chart m d v = p := by
    by_contra! hn
    apply h
    have he : D.chart m d ⁻¹' insert p U = D.chart m d ⁻¹' U := by
      ext v
      simp [hn]
    exact he ▸ hc m d
  obtain ⟨v, hv⟩ := hv
  obtain ⟨u, hu⟩ := Set.ne_empty_iff_nonempty.mp
    (show D.chart m d ⁻¹' U ≠ ∅ from fun he ↦ h (he.symm ▸ isClosed_empty))
  obtain ⟨z, hz⟩ := D.incident_hit p m d v hv u
  exact ⟨z, hz.symm ▸ hu⟩

private lemma dim_size (n : ℕ) : #(E n) ≤ 𝔠 := by
  rw [mk_arrow, Cardinal.lift_id, Cardinal.lift_id, mk_real]
  exact (power_le_power_left continuum_pos.ne' (mk_le_aleph0_iff.mpr inferInstance)).trans
    continuum_power_aleph0.le

private lemma domain_size (p : D.X) : #(D.Domain p) ≤ D.label p := by
  have h : 𝔠 ≤ D.label p := D.lower _
  have hi := aleph0_le_continuum.trans h
  rw [mk_sum, mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id,
    mk_out]
  calc
    _ ≤ D.label p + D.label p * D.label p := add_le_add ((dim_size _).trans h)
      (mul_le_mul' le_rfl ((dim_size _).trans h))
    _ = D.label p := by rw [mul_eq_self hi, add_eq_self hi]

private lemma upper_bound {ι : Type} (p : D.X) (U : ι → Set D.X)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (hn : ∀ i, ¬IsClosed (U i)) (hc : ∀ i, IsClosed (insert p (U i))) :
    #ι ≤ D.label p := by
  choose z hz using fun i ↦ D.hit_of_insert p (hn i) (hc i)
  refine (mk_le_of_injective (f := z) ?_).trans (D.domain_size p)
  intro i j he
  by_contra h
  exact Set.disjoint_left.mp (hd h) (hz i) (he.symm ▸ hz j)

private lemma label_le (h : D.X ≃ₜ D.X) (p : D.X) : D.label p ≤ D.label (h p) := by
  rw [← mk_out (D.label p)]
  apply D.upper_bound (h p) (fun i ↦ h '' D.branch p i)
  · exact fun _ _ hij ↦ (disjoint_image_iff h.injective).mpr (D.branch_disjoint p hij)
  · exact fun i hc ↦ D.branch_not_closed p i (h.isClosed_image.mp hc)
  intro i
  rw [← image_insert_eq]
  exact h.isClosed_image.mpr (D.branch_closed_insert p i)

/-- The topology recovers each label, so a self-homeomorphism fixes every point. -/
instance : RigidSpace D.X := by
  constructor
  intro h
  apply Homeomorph.ext
  intro p
  apply D.label_injective
  exact le_antisymm (by simpa using D.label_le h.symm (h p)) (D.label_le h p)

/-! ## Consequences for covers and countability -/

/-- At each point there are uncountably many branches. -/
lemma index_large (p : D.X) : ℵ₀ < #(D.label p).out := by
  rw [mk_out]
  exact aleph0_lt_continuum.trans_le (D.lower (p.level, p.index))

private lemma not_countable : ¬Countable D.A := by
  intro hc
  let p : D.X := ⟨0, D.a₀⟩
  exact (D.index_large p).not_ge
    ((mk_le_of_injective (D.child_injective p)).trans (mk_le_aleph0_iff.mpr hc))

private def piece (c : D.A) : Set D.X := D.sector 0 c univ

private lemma piece_open (c : D.A) : IsOpen (D.piece c) := D.sector_open 0 c isOpen_univ

private lemma piece_ne (c : D.A) : (D.piece c).Nonempty :=
  ⟨D.chart 0 c 0, (D.sector_chart _ _ _ _ _).mpr ⟨mem_zero_ball _, rfl, mem_univ _⟩⟩

private lemma piece_eq {c d : D.A} {x : D.X} (hc : x ∈ D.piece c) (hd : x ∈ D.piece d) :
    c = d := hc.2.1.symm.trans hd.2.1

/-- The descendant sets of the vertices form an uncountable disjoint open family. -/
theorem not_ccc : ¬∀ S : Set (Set D.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hi : Injective D.piece := by
    intro c d he
    obtain ⟨x, hx⟩ := D.piece_ne c
    exact D.piece_eq hx (he ▸ hx)
  apply D.not_countable
  apply countable_univ_iff.mp
  apply countable_of_injective_of_countable_image hi.injOn
  rw [image_univ]
  apply h
  · rintro _ ⟨c, rfl⟩
    exact ⟨D.piece_open c, D.piece_ne c⟩
  rintro _ ⟨c, rfl⟩ _ ⟨d, rfl⟩ hne
  exact Set.disjoint_left.mpr fun _ hc hd ↦ hne (congrArg D.piece (D.piece_eq hc hd))

/-- Separable spaces have the countable chain condition. -/
theorem not_separable : ¬SeparableSpace D.X :=
  fun _ ↦ D.not_ccc countableChainCondition_of_separableSpace

/-- The open cover by descendants of all vertices has no countable subcover. -/
theorem not_lindelof : ¬LindelofSpace D.X := by
  intro h
  have hcov : univ ⊆ ⋃ c, D.piece c := fun x _ ↦
    mem_iUnion.mpr ⟨_, Nat.zero_le _, rfl, mem_univ _⟩
  obtain ⟨r, hr, hsub⟩ :=
    isLindelof_univ.elim_countable_subcover D.piece D.piece_open hcov
  apply D.not_countable
  apply countable_univ_iff.mp
  apply hr.mono
  intro c _
  obtain ⟨x, hx⟩ := D.piece_ne c
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
  exact (D.piece_eq hx hxd).symm ▸ hd

private lemma chart_branch_unique (p : D.X) (m : ℕ) (d : D.A) {u v : E m}
    {i j : (D.label p).out} (hu : D.chart m d u ∈ D.branch p i)
    (hv : D.chart m d v ∈ D.branch p j) : i = j := by
  rcases (hu.1.trans (D.chart_dim m d u)).eq_or_lt with h | h
  · subst m
    exact D.child_injective p
      (((D.sector_chart _ _ _ _ _).mp hu).2.1.symm.trans ((D.sector_chart _ _ _ _ _).mp hv).2.1)
  cases m with
  | zero => omega
  | succ m =>
    have hi := (D.sector_above _ m _ d _ (Nat.le_of_lt_succ h) u).mp hu
    have hj := (D.sector_above _ m _ d _ (Nat.le_of_lt_succ h) v).mp hv
    exact D.child_injective p (hi.2.1.symm.trans hj.2.1)

/-- A set obtained by choosing one point from each of any collection of distinct
branches at a point is closed. Each characteristic map meets at most one branch. -/
theorem branch_selection_closed (p : D.X) {ι : Type} {f : ι → (D.label p).out}
    (hf : Injective f) (x : ι → D.X) (hx : ∀ i, x i ∈ D.branch p (f i)) :
    IsClosed (range x) := by
  rw [D.closed_iff]
  intro m d
  have hs : (range (D.chart m d) ∩ range x).Subsingleton := by
    rintro _ ⟨⟨u, rfl⟩, i, hi⟩ _ ⟨⟨v, rfl⟩, j, hj⟩
    have he := hf (D.chart_branch_unique p m d (hi ▸ hx i) (hj ▸ hx j))
    exact hi.symm.trans ((congrArg x he).trans hj)
  have hc := hs.isClosed.preimage (D.continuous_chart m d)
  simpa only [preimage_inter, preimage_range, univ_inter] using hc

/-- The attaching point belongs to the closure of each branch. -/
theorem mem_closure_branch (p : D.X) (i : (D.label p).out) : p ∈ closure (D.branch p i) := by
  by_contra h
  have he : closure (D.branch p i) = D.branch p i := by
    apply Subset.antisymm _ subset_closure
    intro x hx
    rcases closure_minimal (subset_insert _ _) (D.branch_closed_insert p i) hx with he | hin
    · exact (h (he ▸ hx)).elim
    exact hin
  exact D.branch_not_closed p i (he ▸ isClosed_closure)

/-- No point has a countable neighborhood base. -/
theorem not_firstCountable_at (p : D.X) : ¬(𝓝 p).IsCountablyGenerated := by
  intro h
  obtain ⟨V, _, hV⟩ := (nhds_basis_opens p).exists_antitone_subbasis
  let : Uncountable (D.label p).out := aleph0_lt_mk_iff.mp (D.index_large p)
  let f := Infinite.natEmbedding (D.label p).out
  choose x hx hmem using fun n ↦
    mem_closure_iff_nhds.mp (D.mem_closure_branch p (f n)) (V n) (hV.mem n)
  have hc := D.branch_selection_closed p f.injective x hmem
  have hp : p ∉ range x := by
    rintro ⟨n, hn⟩
    have hm := (hmem n).1
    rw [hn] at hm
    exact Nat.not_succ_le_self _ hm
  obtain ⟨n, hn⟩ := hV.mem_iff.mp (hc.isOpen_compl.mem_nhds hp)
  exact hn (hx n) (mem_range_self n)

/-- The space fails first countability. -/
theorem not_firstCountable : ¬FirstCountableTopology D.X :=
  fun _ ↦ D.not_firstCountable_at ⟨0, D.a₀⟩ inferInstance

end Data

end TopologyByExample.RigidCW
