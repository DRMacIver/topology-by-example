/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Data.Set.Card
public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Slices.FiniteT0.VanKampenLocalSystem

/-!
# The graph of double overlaps of an open cover

The vertices are charts and the edges are the path components of intersections.
Multiplicities at most two permit arbitrary discrete group labels on these edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Filter Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u w

/-- A cover of multiplicity at most two, with simply connected charts and a choice of chart
at each point. -/
structure DoubleOverlapCover (X : Type u) [TopologicalSpace X] (ι : Type u) where
  /-- The indexed open subsets of the base space. -/
  chart : ι → Set X
  open_chart : ∀ i, IsOpen (chart i)
  simplyConnected_chart : ∀ i, SimplyConnectedSpace (chart i)
  /-- A chart containing each point, used for the preferred local coordinate. -/
  index : X → ι
  mem_chart_index : ∀ x, x ∈ chart (index x)
  not_mem_three : ∀ {i j k x}, i ≠ j → i ≠ k → j ≠ k →
    x ∈ chart i → x ∈ chart j → x ∉ chart k

namespace DoubleOverlapCover

variable {X : Type u} [TopologicalSpace X] {ι : Type u} [LinearOrder ι]
  (C : DoubleOverlapCover X ι)

/-- A directed edge from the smaller index to the larger index for each path component
of the corresponding double overlap. -/
def Edge (i j : ι) : Type u :=
  {s : Set X // i < j ∧ ∃ x ∈ C.chart i ∩ C.chart j, pathComponentIn (C.chart i ∩ C.chart j) x = s}

/-- The edge of the double overlap containing the given point. -/
def edgeAt {i j : ι} (h : i < j) (x : X) (hx : x ∈ C.chart i ∩ C.chart j) : C.Edge i j :=
  ⟨pathComponentIn (C.chart i ∩ C.chart j) x, h, x, hx, rfl⟩

/-- A chosen point on an edge component. -/
noncomputable def edgePoint {i j : ι} (e : C.Edge i j) : X := e.property.2.choose

theorem edgePoint_mem {i j : ι} (e : C.Edge i j) : C.edgePoint e ∈ C.chart i ∩ C.chart j :=
  e.property.2.choose_spec.1

theorem edgeAt_edgePoint {i j : ι} (e : C.Edge i j) :
    C.edgeAt e.property.1 (C.edgePoint e) (C.edgePoint_mem e) = e :=
  Subtype.ext e.property.2.choose_spec.2

variable {G : Type w} [Group G] (L : ∀ i j, C.Edge i j → G)

/-- An edge labelling gives a transition on intersections by reversing labels in the
opposite direction. -/
noncomputable def labelledTransition (i j : ι) (x : X) : G := by
  classical
  exact if h : x ∈ C.chart i ∩ C.chart j then
    if hlt : i < j then L i j (C.edgeAt hlt x h)
    else if hgt : j < i then (L j i (C.edgeAt hgt x ⟨h.2, h.1⟩))⁻¹
    else 1
  else 1

@[simp]
theorem labelledTransition_self (i : ι) (x : X) : C.labelledTransition L i i x = 1 := by
  classical
  by_cases h : x ∈ C.chart i <;> simp [labelledTransition, h]

theorem labelledTransition_of_lt {i j : ι} (hij : i < j) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    C.labelledTransition L i j x = L i j (C.edgeAt hij x hx) := by
  simp [labelledTransition, hx, hij]

theorem labelledTransition_of_gt {i j : ι} (hji : j < i) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    C.labelledTransition L i j x = (L j i (C.edgeAt hji x ⟨hx.2, hx.1⟩))⁻¹ := by
  simp [labelledTransition, hx, hji, not_lt_of_ge hji.le]

theorem labelledTransition_swap {i j : ι} {x : X} (hx : x ∈ C.chart i ∩ C.chart j) :
    C.labelledTransition L j i x = (C.labelledTransition L i j x)⁻¹ := by
  have hy : x ∈ C.chart j ∩ C.chart i := ⟨hx.2, hx.1⟩
  rcases lt_trichotomy i j with h | rfl | h
  · rw [C.labelledTransition_of_gt L h hy, C.labelledTransition_of_lt L h hx]
  · simp
  · rw [C.labelledTransition_of_lt L h hy, C.labelledTransition_of_gt L h hx, inv_inv]

theorem labelledTransition_comp {i j k : ι} {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j ∩ C.chart k) :
    C.labelledTransition L j k x * C.labelledTransition L i j x =
      C.labelledTransition L i k x := by
  by_cases hij : i = j
  · subst j
    simp
  by_cases hjk : j = k
  · subst k
    simp
  have hik : i = k := by
    by_contra h
    exact C.not_mem_three hij h hjk hx.1.1 hx.1.2 hx.2
  subst k
  rw [C.labelledTransition_swap L hx.1, C.labelledTransition_self, inv_mul_cancel]

theorem labelledTransition_eq_of_joinedIn {i j : ι} {x y : X}
    (h : JoinedIn (C.chart i ∩ C.chart j) x y) :
    C.labelledTransition L i j x = C.labelledTransition L i j y := by
  rcases lt_trichotomy i j with hij | rfl | hji
  · rw [C.labelledTransition_of_lt L hij h.source_mem,
      C.labelledTransition_of_lt L hij h.target_mem]
    exact congrArg _ (Subtype.ext (pathComponentIn_congr h).symm)
  · simp
  · rw [C.labelledTransition_swap L (i := j) (j := i) ⟨h.source_mem.2, h.source_mem.1⟩,
      C.labelledTransition_swap L (i := j) (j := i) ⟨h.target_mem.2, h.target_mem.1⟩]
    apply congrArg Inv.inv
    have h' : JoinedIn (C.chart j ∩ C.chart i) x y := by rwa [inter_comm]
    rw [C.labelledTransition_of_lt L hji h'.source_mem,
      C.labelledTransition_of_lt L hji h'.target_mem]
    exact congrArg _ (Subtype.ext (pathComponentIn_congr h').symm)

variable [LocallyPathConnectedSpace X] [TopologicalSpace G] [DiscreteTopology G]

/-- The edge labelling defines a locally constant transition system. -/
noncomputable def transitionSystem : DiscreteTransitionSystem X ι G where
  chart := C.chart
  open_chart := C.open_chart
  index := C.index
  mem_chart_index := C.mem_chart_index
  transition := C.labelledTransition L
  transition_self i x _ := C.labelledTransition_self L i x
  transition_comp _ _ _ _ hx := C.labelledTransition_comp L hx
  continuousOn_transition i j x hx := by
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := C.labelledTransition L i j x)).congr_of_eventuallyEq ?_
    filter_upwards [((C.open_chart i).inter (C.open_chart j)).pathComponentIn x
      |>.mem_nhds (mem_pathComponentIn_self hx)] with y hy
    exact (C.labelledTransition_eq_of_joinedIn L hy).symm

section ChartGroupoid

omit [LinearOrder ι] [LocallyPathConnectedSpace X]

/-- A choice of point in each simply connected chart. -/
noncomputable def chartPoint (i : ι) : C.chart i :=
  letI := C.simplyConnected_chart i
  Classical.arbitrary (C.chart i)

/-- The full groupoid on the distinguished chart points, retaining the chart index even when
two charts have the same distinguished point. -/
abbrev ChartGroupoid :=
  InducedCategory (FundamentalGroupoid X) (fun i : ι ↦ ⟨(C.chartPoint i).val⟩)

noncomputable instance : Groupoid C.ChartGroupoid :=
  { (inferInstance : Category (InducedCategory (FundamentalGroupoid X)
        (fun i : ι ↦ ⟨(C.chartPoint i).val⟩))) with
    inv := fun f ↦ InducedCategory.homMk (CategoryTheory.inv f.hom)
    inv_comp := fun f ↦ InducedCategory.hom_ext (IsIso.inv_hom_id f.hom)
    comp_inv := fun f ↦ InducedCategory.hom_ext (IsIso.hom_inv_id f.hom) }

/-- The distinguished point of a chart, as an object of the ambient fundamental groupoid. -/
noncomputable abbrev obj (i : C.ChartGroupoid) : FundamentalGroupoid X := ⟨(C.chartPoint i).val⟩

/-- The forgetful functor from the chart groupoid to the ambient fundamental groupoid. -/
noncomputable def chartFunctor : C.ChartGroupoid ⥤ FundamentalGroupoid X where
  obj := C.obj
  map f := (show InducedCategory.Hom _ _ from f).hom
  map_id _ := rfl
  map_comp _ _ := rfl

/-- The path chosen from the distinguished point of a chart to a point in that chart. -/
noncomputable def spokePath (i : ι) {x : X} (hx : x ∈ C.chart i) :
    Path (C.chartPoint i).val x :=
  letI := C.simplyConnected_chart i
  (PathConnectedSpace.somePath (C.chartPoint i) ⟨x, hx⟩).map continuous_subtypeVal

theorem range_spokePath_subset (i : ι) {x : X} (hx : x ∈ C.chart i) :
    range (C.spokePath i hx) ⊆ C.chart i := by
  let _ := C.simplyConnected_chart i
  rintro _ ⟨t, rfl⟩
  exact Subtype.prop (PathConnectedSpace.somePath (C.chartPoint i) ⟨x, hx⟩ t)

/-- The arrow from the distinguished point of a chart to a point in that chart. -/
noncomputable def spoke (i : C.ChartGroupoid) {x : X} (hx : x ∈ C.chart i) :
    C.obj i ⟶ FundamentalGroupoid.mk x :=
  FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (C.spokePath i hx))

theorem spoke_comp_of_range_subset (i : C.ChartGroupoid)
    {x y : X} (hx : x ∈ C.chart i) (hy : y ∈ C.chart i) (γ : Path x y)
    (hγ : range γ ⊆ C.chart i) :
    C.spoke i hx ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) = C.spoke i hy := by
  let _ := C.simplyConnected_chart i
  let p : Path (⟨x, hx⟩ : C.chart i) ⟨y, hy⟩ :=
    { toFun := fun t ↦ ⟨γ t, hγ (mem_range_self t)⟩
      continuous_toFun := γ.continuous.subtype_mk _
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  have hp : p.map continuous_subtypeVal = γ := Path.ext (funext (fun _ ↦ rfl))
  let F := FundamentalGroupoid.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(C.chart i, X))
  let s (z : C.chart i) : FundamentalGroupoid.mk (C.chartPoint i) ⟶
      FundamentalGroupoid.mk z :=
    FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath (C.chartPoint i) z))
  let f := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)
  have he : s ⟨x, hx⟩ ≫ f = s ⟨y, hy⟩ :=
    Subsingleton.elim (α := Path.Homotopic.Quotient (C.chartPoint i) ⟨y, hy⟩) _ _
  have h := congrArg F.map he
  rw [Functor.map_comp] at h
  have hmap : F.map f = FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) :=
    congrArg (fun p' ↦ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p')) hp
  rw [hmap] at h
  exact h

/-- The chosen arrow between charts through a point in their overlap. -/
noncomputable def overlapArrow (i j : C.ChartGroupoid) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) : C.obj i ⟶ C.obj j :=
  C.spoke i hx.1 ≫ Groupoid.inv (C.spoke j hx.2)

theorem overlapArrow_swap (i j : C.ChartGroupoid) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    C.overlapArrow j i ⟨hx.2, hx.1⟩ = Groupoid.inv (C.overlapArrow i j hx) := by
  simp [overlapArrow, Groupoid.inv_eq_inv, IsIso.inv_comp]

theorem overlapArrow_self (i : C.ChartGroupoid) {x : X} (hx : x ∈ C.chart i) :
    C.overlapArrow i i ⟨hx, hx⟩ = 𝟙 (C.obj i) := by
  simp [overlapArrow]

theorem overlapArrow_eq_of_joinedIn (i j : C.ChartGroupoid) {x y : X}
    (h : JoinedIn (C.chart i ∩ C.chart j) x y) :
    C.overlapArrow i j h.source_mem = C.overlapArrow i j h.target_mem := by
  obtain ⟨γ, hγ⟩ := h
  have h₁ := C.spoke_comp_of_range_subset i
    (show x ∈ C.chart i from γ.source ▸ (hγ 0).1)
    (show y ∈ C.chart i from γ.target ▸ (hγ 1).1) γ
    (fun _ ⟨t, ht⟩ ↦ ht ▸ (hγ t).1)
  have h₂ := C.spoke_comp_of_range_subset j
    (show x ∈ C.chart j from γ.source ▸ (hγ 0).2)
    (show y ∈ C.chart j from γ.target ▸ (hγ 1).2) γ
    (fun _ ⟨t, ht⟩ ↦ ht ▸ (hγ t).2)
  unfold overlapArrow
  rw [← h₁, ← h₂]
  simp [Groupoid.inv_eq_inv, IsIso.inv_comp]

/-- The ambient arrow represented by an oriented edge of the chart graph. -/
noncomputable def edgeArrow {i j : C.ChartGroupoid} (e : C.Edge i j) : i ⟶ j :=
  InducedCategory.homMk (C.overlapArrow i j (C.edgePoint_mem e))

end ChartGroupoid

section UniversalProperty

/-- Given any labelling of the oriented overlap graph by a group, the chart groupoid maps to
that group. The change of coordinates at the distinguished points uses their own charts. -/
noncomputable def graphHolonomy : C.ChartGroupoid ⥤ SingleObj G where
  obj _ := SingleObj.star G
  map {i j} f :=
    let Z := C.transitionSystem L
    Z.transition (C.index (C.obj j).as) j (C.obj j).as *
      Z.holonomy.map (C.chartFunctor.map f) *
      (Z.transition (C.index (C.obj i).as) i (C.obj i).as)⁻¹
  map_id i := by
    let Z := C.transitionSystem L
    let a : G := Z.transition (C.index (C.obj i).as) i (C.obj i).as
    change a * Z.holonomy.map (C.chartFunctor.map (𝟙 i)) * a⁻¹ = 1
    rw [C.chartFunctor.map_id, Z.holonomy.map_id]
    change a * 1 * a⁻¹ = 1
    simp
  map_comp {i j k} f g := by
    let Z := C.transitionSystem L
    let a (i : C.ChartGroupoid) := Z.transition (C.index (C.obj i).as) i (C.obj i).as
    let F := C.chartFunctor ⋙ Z.holonomy
    change a k * F.map (f ≫ g) * (a i)⁻¹ =
      (a k * F.map g * (a j)⁻¹) * (a j * F.map f * (a i)⁻¹)
    rw [F.map_comp]
    change a k * ((F.map g : G) * F.map f) * (a i)⁻¹ = _
    simp [mul_assoc]

theorem graphHolonomy_map_overlapArrow (i j : C.ChartGroupoid) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    (C.graphHolonomy L).map (InducedCategory.homMk (C.overlapArrow i j hx)) =
      C.labelledTransition L i j x := by
  let T := C.transitionSystem L
  let a (i : C.ChartGroupoid) := T.transition (C.index (C.obj i).as) i (C.obj i).as
  let q (i : C.ChartGroupoid) := T.transition i (C.index x) x
  have hi : (T.holonomy.map (C.spoke i hx.1) : G) = q i * a i :=
    T.holonomy_of_range_subset_chart (C.spokePath i hx.1) i (C.range_spokePath_subset i hx.1)
  have hj : (T.holonomy.map (C.spoke j hx.2) : G) = q j * a j :=
    T.holonomy_of_range_subset_chart (C.spokePath j hx.2) j (C.range_spokePath_subset j hx.2)
  have hc : (q j)⁻¹ * q i = C.labelledTransition L i j x := by
    have he := C.labelledTransition_swap L (i := j) (j := C.index x)
      ⟨hx.2, C.mem_chart_index x⟩
    have hm := C.labelledTransition_comp L (i := i) (j := C.index x) (k := j)
      ⟨⟨hx.1, C.mem_chart_index x⟩, hx.2⟩
    change (C.labelledTransition L j (C.index x) x)⁻¹ *
      C.labelledTransition L i (C.index x) x = _
    rw [← he]
    exact hm
  change a j * T.holonomy.map (C.overlapArrow i j hx) * (a i)⁻¹ = _
  rw [overlapArrow, T.holonomy.map_comp, Groupoid.inv_eq_inv, T.holonomy.map_inv,
    SingleObj.comp_as_mul, SingleObj.inv_as_inv]
  rw [hi, hj, ← hc]
  simp [mul_inv_rev, mul_assoc]

theorem graphHolonomy_map_edgeArrow (i j : C.ChartGroupoid) (e : C.Edge i j) :
    (C.graphHolonomy L).map (C.edgeArrow e) = L i j e := by
  unfold edgeArrow
  rw [C.graphHolonomy_map_overlapArrow L, C.labelledTransition_of_lt L e.property.1
    (C.edgePoint_mem e), C.edgeAt_edgePoint]

omit [LocallyPathConnectedSpace X] in
/-- The functor choosing a chart for each point and transporting arrows to the corresponding
distinguished points. -/
noncomputable def preferredChartFunctor : FundamentalGroupoid X ⥤ C.ChartGroupoid where
  obj x := C.index x.as
  map {x y} f := InducedCategory.homMk
    (C.spoke (C.index x.as) (C.mem_chart_index x.as) ≫ f ≫
      Groupoid.inv (C.spoke (C.index y.as) (C.mem_chart_index y.as)))
  map_id x := by
    apply InducedCategory.hom_ext
    let p := C.spoke (C.index x.as) (C.mem_chart_index x.as)
    change p ≫ 𝟙 _ ≫ Groupoid.inv p = 𝟙 _
    rw [Category.id_comp, Groupoid.comp_inv]
  map_comp {x y z} f g := by
    apply InducedCategory.hom_ext
    change C.spoke (C.index x.as) _ ≫ (f ≫ g) ≫ Groupoid.inv (C.spoke (C.index z.as) _) =
      (C.spoke (C.index x.as) _ ≫ f ≫ Groupoid.inv (C.spoke (C.index y.as) _)) ≫
        (C.spoke (C.index y.as) _ ≫ g ≫ Groupoid.inv (C.spoke (C.index z.as) _))
    simp [Category.assoc, Groupoid.inv_eq_inv]

omit [LinearOrder ι] [LocallyPathConnectedSpace X] in
theorem preferredChartFunctor_map_of_range_subset (i : C.ChartGroupoid) {x y : X}
    (γ : Path x y) (hγ : range γ ⊆ C.chart i) :
    C.preferredChartFunctor.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) =
      InducedCategory.homMk (C.overlapArrow (C.index x) i
        ⟨C.mem_chart_index x, hγ ⟨0, γ.source⟩⟩) ≫
      InducedCategory.homMk (C.overlapArrow i (C.index y)
        ⟨hγ ⟨1, γ.target⟩, C.mem_chart_index y⟩) := by
  apply InducedCategory.hom_ext
  have hspoke := C.spoke_comp_of_range_subset i (hγ ⟨0, γ.source⟩) (hγ ⟨1, γ.target⟩) γ hγ
  change C.spoke (C.index x) _ ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)
      ≫ Groupoid.inv (C.spoke (C.index y) _) =
    C.overlapArrow (C.index x) i ⟨C.mem_chart_index x, hγ ⟨0, γ.source⟩⟩ ≫
      C.overlapArrow i (C.index y) ⟨hγ ⟨1, γ.target⟩, C.mem_chart_index y⟩
  simp [overlapArrow, ← hspoke, Category.assoc, Groupoid.inv_eq_inv]

omit [LocallyPathConnectedSpace X] in
theorem overlapArrow_eq_edgeArrow (i j : C.ChartGroupoid) (hij : LT.lt (α := ι) i j) {x : X}
    (hx : x ∈ C.chart i ∩ C.chart j) :
    InducedCategory.homMk (C.overlapArrow i j hx) = C.edgeArrow (C.edgeAt hij x hx) := by
  let e := C.edgeAt hij x hx
  have he : pathComponentIn (C.chart i ∩ C.chart j) (C.edgePoint e) =
      pathComponentIn (C.chart i ∩ C.chart j) x := e.property.2.choose_spec.2
  have hjoin : JoinedIn (C.chart i ∩ C.chart j) x (C.edgePoint e) := by
    change C.edgePoint e ∈ pathComponentIn (C.chart i ∩ C.chart j) x
    rw [← he]
    exact mem_pathComponentIn_self (C.edgePoint_mem e)
  apply InducedCategory.hom_ext
  exact C.overlapArrow_eq_of_joinedIn i j hjoin

omit [LinearOrder ι] [LocallyPathConnectedSpace X] in
theorem spoke_chartPoint (i : C.ChartGroupoid) :
    C.spoke i (C.chartPoint i).property = 𝟙 (C.obj i) := by
  let _ := C.simplyConnected_chart i
  let F := FundamentalGroupoid.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(C.chart i, X))
  let c : FundamentalGroupoid (C.chart i) := ⟨C.chartPoint i⟩
  let p : c ⟶ c := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
    (PathConnectedSpace.somePath (C.chartPoint i) (C.chartPoint i)))
  have he : p = 𝟙 c :=
    Subsingleton.elim (α := Path.Homotopic.Quotient (C.chartPoint i) (C.chartPoint i)) _ _
  have h := congrArg F.map he
  rw [F.map_id] at h
  exact h

omit [LinearOrder ι] [LocallyPathConnectedSpace X] in
theorem chartArrow_eq_comp (i j : C.ChartGroupoid) (f : i ⟶ j) :
    f = InducedCategory.homMk (C.overlapArrow i (C.index (C.obj i).as)
      ⟨(C.chartPoint i).property, C.mem_chart_index _⟩) ≫
      C.preferredChartFunctor.map (C.chartFunctor.map f) ≫
      InducedCategory.homMk (C.overlapArrow (C.index (C.obj j).as) j
        ⟨C.mem_chart_index _, (C.chartPoint j).property⟩) := by
  apply InducedCategory.hom_ext
  change C.chartFunctor.map f =
    C.overlapArrow i (C.index (C.obj i).as) ⟨(C.chartPoint i).property, C.mem_chart_index _⟩ ≫
      (C.spoke (C.index (C.obj i).as) _ ≫ C.chartFunctor.map f ≫
        Groupoid.inv (C.spoke (C.index (C.obj j).as) _)) ≫
      C.overlapArrow (C.index (C.obj j).as) j ⟨C.mem_chart_index _, (C.chartPoint j).property⟩
  unfold overlapArrow
  rw [C.spoke_chartPoint, C.spoke_chartPoint]
  simp only [Category.id_comp, Category.assoc, Groupoid.inv_eq_inv,
    IsIso.inv_id, Category.comp_id, IsIso.inv_hom_id_assoc]
  let h : C.obj i ⟶ C.obj j := C.chartFunctor.map f
  let p := C.spoke (C.index (C.obj j).as) (C.mem_chart_index (C.obj j).as)
  change h = (h ≫ Groupoid.inv p) ≫ p
  rw [Category.assoc, Groupoid.inv_comp, Category.comp_id]

omit [LocallyPathConnectedSpace X] [TopologicalSpace G] [DiscreteTopology G] in
/-- The overlap arrows generate the chart groupoid. -/
theorem chartGroupoid_functor_ext (F H : C.ChartGroupoid ⥤ SingleObj G)
    (h : ∀ (i j : C.ChartGroupoid) (e : C.Edge i j),
      F.map (C.edgeArrow e) = H.map (C.edgeArrow e)) :
    F = H := by
  have hComp {i j k : C.ChartGroupoid} {a : i ⟶ j} {b : j ⟶ k}
      (ha : F.map a = H.map a) (hb : F.map b = H.map b) :
      F.map (a ≫ b) = H.map (a ≫ b) :=
    (F.map_comp a b).trans ((congrArg₂ (fun c d : G ↦ d * c) ha hb).trans (H.map_comp a b).symm)
  have ho (i j : C.ChartGroupoid) {x : X} (hx : x ∈ C.chart i ∩ C.chart j) :
      F.map (InducedCategory.homMk (C.overlapArrow i j hx)) =
        H.map (InducedCategory.homMk (C.overlapArrow i j hx)) := by
    rcases @lt_trichotomy ι _ i j with hij | he | hji
    · rw [C.overlapArrow_eq_edgeArrow i j hij hx, h]
    · change i = j at he
      subst j
      rw [C.overlapArrow_self i hx.1]
      change (F.map (𝟙 i) : G) = H.map (𝟙 i)
      rw [F.map_id, H.map_id]
      rfl
    · let e := C.edgeAt hji x ⟨hx.2, hx.1⟩
      have he : InducedCategory.homMk (C.overlapArrow i j hx) =
          CategoryTheory.inv (C.edgeArrow e) := by
        rw [← C.overlapArrow_eq_edgeArrow j i hji ⟨hx.2, hx.1⟩]
        apply InducedCategory.hom_ext
        rw [← Groupoid.inv_eq_inv]
        change C.overlapArrow i j hx = CategoryTheory.inv (C.overlapArrow j i ⟨hx.2, hx.1⟩)
        rw [← Groupoid.inv_eq_inv]
        exact C.overlapArrow_swap j i ⟨hx.2, hx.1⟩
      rw [he, F.map_inv, H.map_inv, SingleObj.inv_as_inv, SingleObj.inv_as_inv]
      exact congrArg Inv.inv (h j i e)
  have hU : (⋃ i, C.chart i) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨C.index x, C.mem_chart_index x⟩
  have hglobal : C.preferredChartFunctor ⋙ F = C.preferredChartFunctor ⋙ H := by
    apply fundamentalGroupoid_functor_ext_of_openCover C.chart C.open_chart hU
    intro i x y γ hγ
    change (F.map (C.preferredChartFunctor.map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) : G) =
      H.map (C.preferredChartFunctor.map
        (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))
    rw [C.preferredChartFunctor_map_of_range_subset i γ hγ]
    exact hComp (ho (C.index x) i ⟨C.mem_chart_index x, hγ ⟨0, γ.source⟩⟩)
      (ho i (C.index y) ⟨hγ ⟨1, γ.target⟩, C.mem_chart_index y⟩)
  apply Functor.hext (fun _ ↦ Subsingleton.elim _ _)
  intro i j f
  apply heq_of_eq
  have hm : (F.map (C.preferredChartFunctor.map (C.chartFunctor.map f)) : G) =
      H.map (C.preferredChartFunctor.map (C.chartFunctor.map f)) :=
    congrArg (fun K : FundamentalGroupoid X ⥤ SingleObj G ↦ (K.map (C.chartFunctor.map f) : G))
      hglobal
  conv_lhs => rw [C.chartArrow_eq_comp i j f]
  conv_rhs => rw [C.chartArrow_eq_comp i j f]
  exact hComp (ho i (C.index (C.obj i).as) ⟨(C.chartPoint i).property, C.mem_chart_index _⟩)
    (hComp hm (ho (C.index (C.obj j).as) j ⟨C.mem_chart_index _, (C.chartPoint j).property⟩))

/-- The chart groupoid is free on the oriented graph of overlap components. -/
@[instance_reducible]
noncomputable def chartGroupoidIsFree : IsFreeGroupoid C.ChartGroupoid where
  quiverGenerators := ⟨C.Edge⟩
  of := C.edgeArrow
  unique_lift := by
    intro D _ labels
    let _ : TopologicalSpace D := ⊥
    let _ : DiscreteTopology D := ⟨rfl⟩
    refine ⟨C.graphHolonomy (fun i j e ↦ @labels i j e), ?_, ?_⟩
    · exact C.graphHolonomy_map_edgeArrow (fun i j e ↦ @labels i j e)
    · intro F hF
      apply C.chartGroupoid_functor_ext
      intro i j e
      exact (hF i j e).trans (C.graphHolonomy_map_edgeArrow (fun i j e ↦ @labels i j e) i j e).symm

end UniversalProperty

include C in
/-- A path-connected, locally path-connected space admitting the stated double-overlap
cover has free fundamental groups. -/
theorem isFreeGroup_fundamentalGroup [PathConnectedSpace X] (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  let _ : Nonempty C.ChartGroupoid := ⟨C.index x⟩
  let _ : IsConnected C.ChartGroupoid := zigzag_isConnected fun i j ↦
    Zigzag.of_hom (InducedCategory.homMk (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
      (PathConnectedSpace.somePath (C.obj i).as (C.obj j).as))) : i ⟶ j)
  let _ := C.chartGroupoidIsFree
  let i : C.ChartGroupoid := C.index x
  let e : End i ≃* End (C.obj i) := InducedCategory.endEquiv
  exact IsFreeGroup.ofMulEquiv (e.trans
    (FundamentalGroup.fundamentalGroupMulEquivOfPath (C.spokePath i (C.mem_chart_index x))))

end DoubleOverlapCover

end TopologyByExample.FinitePoset
