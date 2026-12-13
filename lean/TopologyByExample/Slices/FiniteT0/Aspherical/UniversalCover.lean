/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.DimensionGroup
public import TopologyByExample.Slices.FiniteT0.Aspherical.CoveringAspherical
public import TopologyByExample.Slices.FiniteT0.Aspherical.CoveringRegular

/-!
# Universal covering from an open cover by simply connected charts

A chart identifies each fiber with the fundamental group at a fixed basepoint:
choose a path to the chart and then a path in the chart to the point of the fiber.
The coordinate changes are locally constant and give a covering. Its monodromy
is composition of path classes, which establishes connectedness and trivial
fundamental groups upstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Filter Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u v

/-- An open cover by simply connected sets with a choice of chart at each point. -/
structure SimplyConnectedAtlas (X : Type u) [TopologicalSpace X] (ι : Type v) where
  /-- The open sets of the cover. -/
  chart : ι → Set X
  open_chart : ∀ i, IsOpen (chart i)
  simplyConnected_chart : ∀ i, SimplyConnectedSpace (chart i)
  /-- An index of an open set containing the point. -/
  index : X → ι
  mem_chart_index : ∀ x, x ∈ chart (index x)

namespace SimplyConnectedAtlas

variable {X : Type u} [TopologicalSpace X] {ι : Type v} (A : SimplyConnectedAtlas X ι)
  [PathConnectedSpace X] (b : X)

/-- The topology of the discrete fiber of the covering. -/
local instance : TopologicalSpace (FundamentalGroup X b) := ⊥
/-- The covering fiber carries the discrete topology. -/
local instance : DiscreteTopology (FundamentalGroup X b) := ⟨rfl⟩

/-- A chosen point in each chart. -/
noncomputable def center (i : ι) : A.chart i :=
  letI := A.simplyConnected_chart i
  Classical.arbitrary (A.chart i)

/-- The class of the path from the basepoint to the chart center, followed by a path
inside the chart to the given point. -/
noncomputable def chartRoute (i : ι) {x : X} (hx : x ∈ A.chart i) :
    FundamentalGroupoid.mk b ⟶ FundamentalGroupoid.mk x :=
  letI := A.simplyConnected_chart i
  FundamentalGroupoid.fromPath (.mk (PathConnectedSpace.somePath b (A.center i).val)) ≫
    FundamentalGroupoid.fromPath (.mk
      ((PathConnectedSpace.somePath (A.center i) ⟨x, hx⟩).map continuous_subtypeVal))

omit [PathConnectedSpace X] in
theorem cover_eq_univ : (⋃ i, A.chart i) = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨A.index x, A.mem_chart_index x⟩

theorem chartRoute_comp (i : ι) {x y : X} (hx : x ∈ A.chart i) (hy : y ∈ A.chart i)
    (γ : Path x y) (hγ : range γ ⊆ A.chart i) :
    A.chartRoute b i hx ≫ FundamentalGroupoid.fromPath (.mk γ) = A.chartRoute b i hy := by
  let _ := A.simplyConnected_chart i
  let p : Path (⟨x, hx⟩ : A.chart i) ⟨y, hy⟩ :=
    { toFun := fun t ↦ ⟨γ t, hγ (mem_range_self t)⟩
      continuous_toFun := γ.continuous.subtype_mk _
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  have hp : p.map continuous_subtypeVal = γ := Path.ext (funext (fun _ ↦ rfl))
  let F := FundamentalGroupoid.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(A.chart i, X))
  let s (z : A.chart i) : FundamentalGroupoid.mk (A.center i) ⟶ FundamentalGroupoid.mk z :=
    FundamentalGroupoid.fromPath (.mk (PathConnectedSpace.somePath (A.center i) z))
  let f := FundamentalGroupoid.fromPath (.mk p)
  have he : s ⟨x, hx⟩ ≫ f = s ⟨y, hy⟩ :=
    Subsingleton.elim (α := Path.Homotopic.Quotient (A.center i) ⟨y, hy⟩) _ _
  have h := congrArg F.map he
  rw [F.map_comp] at h
  have hmap : F.map f = FundamentalGroupoid.fromPath (.mk γ) :=
    congrArg (fun p' ↦ FundamentalGroupoid.fromPath (.mk p')) hp
  rw [hmap] at h
  unfold chartRoute
  rw [Category.assoc]
  exact congrArg (fun f' ↦
    FundamentalGroupoid.fromPath (.mk (PathConnectedSpace.somePath b (A.center i).val)) ≫ f') h

/-- Difference of the two paths specifying the chart coordinates on an overlap. -/
noncomputable def transitionAt (i j : ι) {x : X} (hx : x ∈ A.chart i ∩ A.chart j) :
    FundamentalGroup X b :=
  End.of (A.chartRoute b i hx.1 ≫ Groupoid.inv (A.chartRoute b j hx.2))

/-- Transition between charts, extended by the identity off the overlap. -/
noncomputable def transition (i j : ι) (x : X) : FundamentalGroup X b := by
  classical
  exact if h : x ∈ A.chart i ∩ A.chart j then A.transitionAt b i j h else 1

theorem transition_of_mem (i j : ι) {x : X} (hx : x ∈ A.chart i ∩ A.chart j) :
    A.transition b i j x = A.transitionAt b i j hx := by
  simp [transition, hx]

theorem transitionAt_eq_of_joinedIn (i j : ι) {x y : X}
    (h : JoinedIn (A.chart i ∩ A.chart j) x y) :
    A.transitionAt b i j h.source_mem = A.transitionAt b i j h.target_mem := by
  obtain ⟨γ, hγ⟩ := h
  have hi := A.chartRoute_comp b i
    (show x ∈ A.chart i from γ.source ▸ (hγ 0).1)
    (show y ∈ A.chart i from γ.target ▸ (hγ 1).1) γ
    (fun _ ⟨t, ht⟩ ↦ ht ▸ (hγ t).1)
  have hj := A.chartRoute_comp b j
    (show x ∈ A.chart j from γ.source ▸ (hγ 0).2)
    (show y ∈ A.chart j from γ.target ▸ (hγ 1).2) γ
    (fun _ ⟨t, ht⟩ ↦ ht ▸ (hγ t).2)
  unfold transitionAt
  rw [← hi, ← hj]
  simp [Groupoid.inv_eq_inv, IsIso.inv_comp]

/-- Chart coordinates for the universal cover are discrete transition data with fiber the
fundamental group. -/
noncomputable def transitionSystem [LocallyPathConnectedSpace X] :
    DiscreteTransitionSystem X ι (FundamentalGroup X b) where
  chart := A.chart
  open_chart := A.open_chart
  index := A.index
  mem_chart_index := A.mem_chart_index
  transition := A.transition b
  transition_self i x hx := by
    rw [A.transition_of_mem b i i ⟨hx, hx⟩]
    change End.of (A.chartRoute b i hx ≫ Groupoid.inv (A.chartRoute b i hx)) = _
    rw [Groupoid.comp_inv]
    rfl
  continuousOn_transition i j x hx := by
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := A.transition b i j x)).congr_of_eventuallyEq ?_
    filter_upwards [((A.open_chart i).inter (A.open_chart j)).pathComponentIn x
      |>.mem_nhds (mem_pathComponentIn_self hx)] with y hy
    rw [A.transition_of_mem b i j hy.target_mem, A.transition_of_mem b i j hx]
    exact (A.transitionAt_eq_of_joinedIn b i j hy).symm
  transition_comp i j k x hx := by
    rw [A.transition_of_mem b j k ⟨hx.1.2, hx.2⟩, A.transition_of_mem b i j hx.1,
      A.transition_of_mem b i k ⟨hx.1.1, hx.2⟩]
    apply End.ext
    change (A.chartRoute b i hx.1.1 ≫ Groupoid.inv (A.chartRoute b j hx.1.2)) ≫
      A.chartRoute b j hx.1.2 ≫ Groupoid.inv (A.chartRoute b k hx.2) =
      A.chartRoute b i hx.1.1 ≫ Groupoid.inv (A.chartRoute b k hx.2)
    simp [Category.assoc, Groupoid.inv_eq_inv]

/-- Route in the preferred chart, used to write the actual path transport. -/
noncomputable def route (x : X) : FundamentalGroupoid.mk b ⟶ FundamentalGroupoid.mk x :=
  A.chartRoute b (A.index x) (A.mem_chart_index x)

/-- Express composition along a path in the preferred coordinates at the two endpoints. -/
noncomputable def pathHolonomy : FundamentalGroupoid X ⥤ SingleObj (FundamentalGroup X b) where
  obj _ := SingleObj.star _
  map {x y} γ := End.of (A.route b x.as ≫ γ ≫ Groupoid.inv (A.route b y.as))
  map_id x := by
    change End.of (A.route b x.as ≫ 𝟙 x ≫ Groupoid.inv (A.route b x.as)) = _
    rw [Category.id_comp, Groupoid.comp_inv]
    rfl
  map_comp {x y z} f g := by
    apply End.ext
    change A.route b x.as ≫ (f ≫ g) ≫ Groupoid.inv (A.route b z.as) =
      (A.route b x.as ≫ f ≫ Groupoid.inv (A.route b y.as)) ≫
        A.route b y.as ≫ g ≫ Groupoid.inv (A.route b z.as)
    simp [Category.assoc, Groupoid.inv_eq_inv]

variable [LocallyPathConnectedSpace X]

theorem holonomy_eq_pathHolonomy : (A.transitionSystem b).holonomy = A.pathHolonomy b := by
  apply fundamentalGroupoid_functor_ext_of_openCover A.chart A.open_chart A.cover_eq_univ
  intro i x y γ hγ
  let T := A.transitionSystem b
  let f := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)
  change (T.holonomy.map f : FundamentalGroup X b) = _
  rw [T.holonomy_of_range_subset_chart γ i hγ]
  have hx : x ∈ A.chart i := hγ ⟨0, γ.source⟩
  have hy : y ∈ A.chart i := hγ ⟨1, γ.target⟩
  change A.transition b i (A.index y) y * A.transition b (A.index x) i x = _
  rw [A.transition_of_mem b i (A.index y) ⟨hy, A.mem_chart_index y⟩,
    A.transition_of_mem b (A.index x) i ⟨A.mem_chart_index x, hx⟩]
  have h := A.chartRoute_comp b i hx hy γ hγ
  apply End.ext
  change (A.route b x ≫ Groupoid.inv (A.chartRoute b i hx)) ≫
    A.chartRoute b i hy ≫ Groupoid.inv (A.route b y) =
    A.route b x ≫ f ≫ Groupoid.inv (A.route b y)
  rw [← h]
  simp [Category.assoc, Groupoid.inv_eq_inv, f]

/-- The total space of the cover associated to the atlas. -/
noncomputable abbrev TotalSpace := (A.transitionSystem b).bundle.TotalSpace

/-- Its covering projection. -/
noncomputable abbrev proj : A.TotalSpace b → X := (A.transitionSystem b).bundle.proj

include A in
theorem isCoveringMap_proj : IsCoveringMap (A.proj b) :=
  (A.transitionSystem b).isCoveringMap_bundle

/-- Path transport is composition in the fundamental groupoid, in endpoint coordinates. -/
theorem transport_eq_pathHolonomy_mul {x y : X} (q : Path.Homotopic.Quotient x y)
    (g : FundamentalGroup X b) :
    (A.transitionSystem b).transport q g =
      let a : FundamentalGroup X b := (A.pathHolonomy b).map (FundamentalGroupoid.fromPath q)
      a * g := by
  rw [(A.transitionSystem b).transport_eq_mul]
  have h := congrArg (fun F : FundamentalGroupoid X ⥤ SingleObj (FundamentalGroup X b) ↦
    (F.map (FundamentalGroupoid.fromPath q) : FundamentalGroup X b)) (A.holonomy_eq_pathHolonomy b)
  exact congrArg (fun k ↦ k * g) h

include A in
/-- The covering obtained from the path coordinates is path connected. -/
theorem pathConnectedSpace_totalSpace : PathConnectedSpace (A.TotalSpace b) where
  nonempty := ⟨⟨b, (1 : FundamentalGroup X b)⟩⟩
  joined e d := by
    let T := A.transitionSystem b
    let x := A.proj b e
    let y := A.proj b d
    let e' : A.proj b ⁻¹' {x} := ⟨e, rfl⟩
    let d' : A.proj b ⁻¹' {y} := ⟨d, rfl⟩
    let g := T.fiberEquiv x e'
    let h := T.fiberEquiv y d'
    let f : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
      Groupoid.inv (A.route b x) ≫ (h * g⁻¹).asHom ≫ A.route b y
    have hF : ((A.pathHolonomy b).map f : FundamentalGroup X b) = h * g⁻¹ := by
      apply End.ext
      change A.route b x ≫
        (Groupoid.inv (A.route b x) ≫ (h * g⁻¹).asHom ≫ A.route b y) ≫
          Groupoid.inv (A.route b y) = (h * g⁻¹).asHom
      simp [Category.assoc, Groupoid.inv_eq_inv]
    have ht := A.transport_eq_pathHolonomy_mul b (show Path.Homotopic.Quotient x y from f) g
    rw [hF, mul_assoc, inv_mul_cancel, mul_one] at ht
    let hp := A.isCoveringMap_proj b
    have hm : hp.monodromy f e' = d' := by
      apply (T.fiberEquiv y).injective
      change T.fiberEquiv y (hp.monodromy f ((T.fiberEquiv x).symm (T.fiberEquiv x e'))) =
        T.fiberEquiv y d' at ht
      simpa only [Equiv.symm_apply_apply] using ht
    exact ⟨(hp.liftPathQuotient f e').out.cast rfl (congrArg Subtype.val hm).symm⟩

include A in
/-- The covering obtained by this construction is simply connected. -/
theorem simplyConnectedSpace_totalSpace : SimplyConnectedSpace (A.TotalSpace b) := by
  refine (simply_connected_iff_loops_nullhomotopic).mpr ⟨A.pathConnectedSpace_totalSpace b, ?_⟩
  intro e γ
  let T := A.transitionSystem b
  let hp := A.isCoveringMap_proj b
  let x := A.proj b e
  let γ' : Path x x := γ.map hp.continuous
  let f := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ')
  let e' : A.proj b ⁻¹' {x} := ⟨e, rfl⟩
  let g := T.fiberEquiv x e'
  have hmono : hp.monodromy (.mk γ') e' = e' := hp.monodromy_map (.mk γ)
  have ht : T.transport (.mk γ') g = g := by
    simpa only [DiscreteTransitionSystem.transport, g, Equiv.symm_apply_apply]
      using congrArg (T.fiberEquiv x) hmono
  rw [A.transport_eq_pathHolonomy_mul b] at ht
  let k : FundamentalGroup X b := (A.pathHolonomy b).map f
  change k * g = g at ht
  have hh : k = 1 := mul_right_cancel (ht.trans (one_mul g).symm)
  have hloop : A.route b x ≫ f ≫ Groupoid.inv (A.route b x) = 𝟙 _ :=
    congrArg End.asHom hh
  have heq : f = 𝟙 _ := by
    apply (cancel_epi (A.route b x)).mp
    apply (cancel_mono (Groupoid.inv (A.route b x))).mp
    rw [Category.assoc, hloop, Category.comp_id, Groupoid.comp_inv]
  have hbase : γ'.Homotopic (Path.refl x) := Quotient.exact heq
  exact (hp.homotopicRel_iff_comp (S := ({0, 1} : Set I))
    ⟨0, Or.inl rfl, γ.source⟩).mpr hbase

include A in
/-- For an aspherical base, the universal cover has trivial higher homotopy groups. -/
theorem asphericalSpace_totalSpace [AsphericalSpace X] : AsphericalSpace (A.TotalSpace b) :=
  asphericalSpace_of_isCoveringMap (A.isCoveringMap_proj b)

end SimplyConnectedAtlas

/-- A simply connected covering projection with the fundamental group of the base
acting freely and transitively on the fibers. -/
structure RegularUniversalCover {X : Type u} [TopologicalSpace X] (b : X) where
  /-- The total space of the covering. -/
  TotalSpace : Type u
  /-- The topology of the total space. -/
  [topology : TopologicalSpace TotalSpace]
  /-- The action of the original fundamental group on the fibers. -/
  [deckAction : MulAction (FundamentalGroup X b) TotalSpace]
  /-- The covering projection to the base. -/
  proj : TotalSpace → X
  isQuotientCoveringMap : IsQuotientCoveringMap proj (FundamentalGroup X b)
  simplyConnectedSpace : SimplyConnectedSpace TotalSpace

attribute [instance] RegularUniversalCover.topology RegularUniversalCover.deckAction

/-- The total space of the regular universal cover of an aspherical space is aspherical. -/
theorem RegularUniversalCover.asphericalSpace {X : Type u} [TopologicalSpace X] {b : X}
    [AsphericalSpace X] (D : RegularUniversalCover b) : AsphericalSpace D.TotalSpace :=
  asphericalSpace_of_isCoveringMap D.isQuotientCoveringMap.isCoveringMap

/-- A regular universal cover of an aspherical space has a single path component and
trivial homotopy groups in every positive degree. -/
theorem RegularUniversalCover.subsingleton_homotopyGroup {X : Type u} [TopologicalSpace X]
    {b : X} [AsphericalSpace X] (D : RegularUniversalCover b) (e : D.TotalSpace) (n : ℕ) :
    Subsingleton (HomotopyGroup.Pi n D.TotalSpace e) := by
  let _ := D.simplyConnectedSpace
  match n with
  | 0 => exact (HomotopyGroup.pi0EquivZerothHomotopy (x := e)).injective.subsingleton
  | 1 => exact (HomotopyGroup.pi1EquivFundamentalGroup (x := e)).injective.subsingleton
  | n + 2 => exact D.asphericalSpace.out e (n + 2) (by omega)

/-- Construct the regular universal cover from a simply connected atlas. -/
noncomputable def SimplyConnectedAtlas.regularUniversalCover {X ι : Type u} [TopologicalSpace X]
    [LocallyPathConnectedSpace X] [PathConnectedSpace X] (A : SimplyConnectedAtlas X ι)
    (b : X) : RegularUniversalCover b := by
  let _ : TopologicalSpace (FundamentalGroup X b) := ⊥
  let _ : DiscreteTopology (FundamentalGroup X b) := ⟨rfl⟩
  exact
    { TotalSpace := A.TotalSpace b
      topology := inferInstanceAs (TopologicalSpace (A.TotalSpace b))
      deckAction := (A.transitionSystem b).deckAction
      proj := A.proj b
      isQuotientCoveringMap := (A.transitionSystem b).isQuotientCoveringMap_bundle
      simplyConnectedSpace := A.simplyConnectedSpace_totalSpace b }

/-- The principal open sets form a simply connected atlas for a finite T₀ space. -/
noncomputable def SimplyConnectedAtlas.ofFiniteT0 (X : Type u) [TopologicalSpace X] [Finite X]
    [T0Space X] : SimplyConnectedAtlas X X := by
  let _ := specializationOrder X
  let _ := FiniteT0.isUpperSet_specializationOrder X
  exact
    { chart := Ici
      open_chart := fun i ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici i)
      simplyConnected_chart := fun i ↦ by
        let _ := contractibleSpace_Ici i
        infer_instance
      index := id
      mem_chart_index := fun x ↦ (show x ≤ x from le_rfl) }

/-- Every path-connected finite T₀ space has a regular universal cover. -/
noncomputable def regularUniversalCoverOfFiniteT0 {X : Type u} [TopologicalSpace X] [Finite X]
    [T0Space X] [PathConnectedSpace X] (b : X) : RegularUniversalCover b :=
  (SimplyConnectedAtlas.ofFiniteT0 X).regularUniversalCover b

end TopologyByExample.FinitePoset
