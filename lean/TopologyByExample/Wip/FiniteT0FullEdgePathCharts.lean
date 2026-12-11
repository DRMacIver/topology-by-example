/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.DimensionGroup
public import TopologyByExample.Slices.FiniteT0.VanKampenLocalSystem

/-!
# Chart arrows and edge holonomy in finite spaces

Let `X` be a partial order with the upper set topology, as for a finite T₀ space with its
specialization order. Its minimal open sets are the principal upper sets `Ici i`, which are
contractible. Any two paths in `Ici i` with the same endpoints are therefore homotopic in `X`,
and this file names the common class `chartArrow i`.

An *edge labelling* assigns to each strictly comparable pair `a < b` an element of a group `G`,
so that `a < b < c` gives `L(a, b) * L(b, c) = L(a, c)`. Such a labelling gives transition
functions `z ↦ ε(j, z) ε(i, z)⁻¹` on `Ici i ∩ Ici j`, where `ε(i, z)` is the label of `i ≤ z`
(trivial when `i = z`). They are locally constant, so they define a covering space with fibre
`G` (`TopologyByExample.FinitePoset.DiscreteTransitionSystem`), and its holonomy is a functor
from the fundamental groupoid to `G`. A path inside `Ici i` from `x` to `y` has holonomy
`ε(i, y)⁻¹ ε(i, x)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology

namespace TopologyByExample.FinitePoset.EdgePath

universe u v

variable (X : Type u) [PartialOrder X]

/-- The edges of the order complex: strictly comparable pairs, oriented upwards. -/
abbrev Edge : Type u := {p : X × X // p.1 < p.2}

variable {X}

section Label

variable {G : Type v} [Group G] (L : Edge X → G)

/-- The triangle condition `L(a, b) * L(b, c) = L(a, c)` for every chain `a < b < c`. -/
def IsCocycle : Prop :=
  ∀ (a b c : X) (hab : a < b) (hbc : b < c),
    L ⟨(a, b), hab⟩ * L ⟨(b, c), hbc⟩ = L ⟨(a, c), hab.trans hbc⟩

open scoped Classical in
/-- The label of a comparable pair `i ≤ z`, trivial when `i = z` (and, by convention, when
the pair is not comparable). -/
noncomputable def eps (i z : X) : G :=
  if h : i < z then L ⟨(i, z), h⟩ else 1

@[simp]
theorem eps_self (i : X) : eps L i i = 1 := by
  simp [eps]

theorem eps_of_lt {i z : X} (h : i < z) : eps L i z = L ⟨(i, z), h⟩ := by
  simp [eps, h]

theorem map_eps {H : Type*} [Group H] (f : G →* H) (i z : X) :
    f (eps L i z) = eps (fun e ↦ f (L e)) i z := by
  unfold eps
  split_ifs <;> simp

variable {L}

theorem eps_mul (hL : IsCocycle L) {i w z : X} (hiw : i ≤ w) (hwz : w ≤ z) :
    eps L i w * eps L w z = eps L i z := by
  rcases hiw.eq_or_lt with rfl | hiw
  · simp
  rcases hwz.eq_or_lt with rfl | hwz
  · simp
  rw [eps_of_lt L hiw, eps_of_lt L hwz, eps_of_lt L (hiw.trans hwz)]
  exact hL _ _ _ hiw hwz

end Label

theorem iUnion_Ici : (⋃ i : X, Ici i) = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, le_refl x⟩

variable [TopologicalSpace X]

/-- A path in `X` lying in `Ici i`, as a path in the subspace. -/
def liftPath (i : X) {x y : X} (γ : Path x y) (hγ : range γ ⊆ Ici i) :
    Path (⟨x, hγ ⟨0, γ.source⟩⟩ : Ici i) ⟨y, hγ ⟨1, γ.target⟩⟩ where
  toFun t := ⟨γ t, hγ (mem_range_self t)⟩
  continuous_toFun := γ.continuous.subtype_mk _
  source' := Subtype.ext γ.source
  target' := Subtype.ext γ.target

theorem liftPath_map (i : X) {x y : X} (γ : Path x y) (hγ : range γ ⊆ Ici i) :
    (liftPath i γ hγ).map continuous_subtypeVal = γ :=
  Path.ext (funext fun _ ↦ rfl)

variable [Topology.IsUpperSet X]

theorem isOpen_Ici' (i : X) : IsOpen (Ici i) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici i)

instance simplyConnectedSpace_Ici (i : X) : SimplyConnectedSpace (Ici i) := by
  have := contractibleSpace_Ici i
  infer_instance

section Chart

/-- Two paths in a principal upper set with the same endpoints are homotopic. -/
theorem homotopic_of_range_subset_Ici (i : X) {x y : X} (γ₁ γ₂ : Path x y)
    (h₁ : range γ₁ ⊆ Ici i) (h₂ : range γ₂ ⊆ Ici i) : γ₁.Homotopic γ₂ := by
  have h := (SimplyConnectedSpace.paths_homotopic (liftPath i γ₁ h₁)
    (liftPath i γ₂ h₂)).map ⟨Subtype.val, continuous_subtypeVal⟩
  rwa [liftPath_map, liftPath_map] at h

/-- The canonical path in `Ici i` between two of its points. -/
noncomputable def chartPath (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) : Path x y :=
  (PathConnectedSpace.somePath (⟨x, hx⟩ : Ici i) ⟨y, hy⟩).map continuous_subtypeVal

theorem range_chartPath_subset (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) :
    range (chartPath i hx hy) ⊆ Ici i := by
  rintro _ ⟨t, rfl⟩
  exact Subtype.prop (PathConnectedSpace.somePath (⟨x, hx⟩ : Ici i) ⟨y, hy⟩ t)

/-- The common homotopy class of the paths in `Ici i` from `x` to `y`. -/
noncomputable def chartArrow (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) :
    FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
  FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (chartPath i hx hy))

theorem fromPath_eq_chartArrow (i : X) {x y : X} (γ : Path x y) (hγ : range γ ⊆ Ici i) :
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) =
      chartArrow i (hγ ⟨0, γ.source⟩) (hγ ⟨1, γ.target⟩) :=
  (FundamentalGroupoid.fromPath_eq_iff_homotopic _ _).mpr
    (homotopic_of_range_subset_Ici i _ _ hγ (range_chartPath_subset i _ _))

theorem chartArrow_self (i : X) {x : X} (hx : i ≤ x) : chartArrow i hx hx = 𝟙 _ := by
  have h : range (Path.refl x) ⊆ Ici i := by
    rintro _ ⟨t, rfl⟩
    exact hx
  exact (fromPath_eq_chartArrow i (Path.refl x) h).symm

@[reassoc]
theorem chartArrow_comp (i : X) {x y z : X} (hx : i ≤ x) (hy : i ≤ y) (hz : i ≤ z) :
    chartArrow i hx hy ≫ chartArrow i hy hz = chartArrow i hx hz := by
  have h : range ((chartPath i hx hy).trans (chartPath i hy hz)) ⊆ Ici i := by
    rw [Path.trans_range]
    exact union_subset (range_chartPath_subset i _ _) (range_chartPath_subset i _ _)
  exact fromPath_eq_chartArrow i _ h

theorem chartArrow_of_le {i j : X} (hij : i ≤ j) {x y : X} (hx : j ≤ x) (hy : j ≤ y) :
    chartArrow j hx hy = chartArrow i (hij.trans hx) (hij.trans hy) :=
  fromPath_eq_chartArrow i _ ((range_chartPath_subset j hx hy).trans (Ici_subset_Ici.mpr hij))

theorem chartArrow_comp_chartArrow_swap (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) :
    chartArrow i hx hy ≫ chartArrow i hy hx = 𝟙 _ := by
  rw [chartArrow_comp, chartArrow_self]

theorem inv_chartArrow (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) :
    inv (chartArrow i hx hy) = chartArrow i hy hx :=
  IsIso.inv_eq_of_hom_inv_id (chartArrow_comp_chartArrow_swap i hx hy)

end Chart

section Holonomy

variable {G : Type v} [Group G] {L : Edge X → G}

/-- The transition functions of an edge labelling, for the cover by principal upper sets. -/
noncomputable def transitionSystem [TopologicalSpace G] [DiscreteTopology G]
    (hL : IsCocycle L) : DiscreteTransitionSystem X X G where
  chart := Ici
  open_chart := isOpen_Ici'
  index := id
  mem_chart_index x := le_refl x
  transition i j z := eps L j z * (eps L i z)⁻¹
  transition_self _ _ _ := mul_inv_cancel _
  transition_comp _ _ _ _ _ := by group
  continuousOn_transition i j z hz := by
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := eps L j z * (eps L i z)⁻¹)).congr_of_eventuallyEq ?_
    filter_upwards [(isOpen_Ici' z).mem_nhds (le_refl z)] with w hw
    rw [← eps_mul hL hz.2 hw, ← eps_mul hL hz.1 hw]
    group

/-- The holonomy functor of an edge labelling. -/
noncomputable def holonomy (hL : IsCocycle L) : FundamentalGroupoid X ⥤ SingleObj G :=
  letI : TopologicalSpace G := ⊥
  haveI : DiscreteTopology G := ⟨rfl⟩
  (transitionSystem hL).holonomy

theorem holonomy_map_fromPath (hL : IsCocycle L) {x y : X} (γ : Path x y) (i : X)
    (hγ : range γ ⊆ Ici i) :
    ((holonomy hL).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) : G) =
      (eps L i y)⁻¹ * eps L i x := by
  let : TopologicalSpace G := ⊥
  have : DiscreteTopology G := ⟨rfl⟩
  rw [holonomy, DiscreteTransitionSystem.holonomy_of_range_subset_chart _ γ i hγ]
  change (eps L y y * (eps L i y)⁻¹) * (eps L i x * (eps L x x)⁻¹) = _
  simp

theorem holonomy_map_chartArrow (hL : IsCocycle L) (i : X) {x y : X} (hx : i ≤ x)
    (hy : i ≤ y) :
    ((holonomy hL).map (chartArrow i hx hy) : G) = (eps L i y)⁻¹ * eps L i x :=
  holonomy_map_fromPath hL _ i (range_chartPath_subset i hx hy)

end Holonomy

end TopologyByExample.FinitePoset.EdgePath
