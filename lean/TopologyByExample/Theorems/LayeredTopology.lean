/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.DiscreteSubset

/-!
# Layered topologies

Let `X` be a topological space, `P` a partially ordered set and `ℓ : X → P` a function. In the
layered topology on `X` a basic neighbourhood of `x` consists of the points `y` of a neighbourhood
of `x` in `X` with `ℓ x ≤ ℓ y`. The *layers* are the fibres of `ℓ`.

We assume that `ℓ` is *spread*: every infinite set has an accumulation point in every layer. Then
the layers are dense, every compact set of the layered topology is finite, and most properties of
the layered topology depend only on the order of `P`.

## Main definitions

* `TopologyByExample.Layered`: the layered topology.
* `TopologyByExample.Spread`: every infinite set has an accumulation point in every layer.

## Main statements

* `TopologyByExample.Layered.continuous_base_iff`: if any two elements of `P` are connected by a
  chain of comparabilities, the layered topology and that of `X` have the same continuous maps to
  regular spaces.
* `TopologyByExample.Layered.anticompact`: compact sets are finite.
* `TopologyByExample.Layered.countablyCompact`: the layered topology is countably compact if `P`
  has a least element.
* `TopologyByExample.Layered.secondCategory`, `TopologyByExample.Layered.meagre`: the category is
  decided by the existence of a maximal element.
* `TopologyByExample.Layered.semiregular`, `TopologyByExample.Layered.not_semiregular`:
  semiregularity is decided by separativity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X P : Type*}

/-- The points of the layered topology given by a function `ℓ` to an ordered set. -/
@[ext]
structure Layered (ℓ : X → P) where
  /-- The underlying point. -/
  base : X

/-- Every infinite set has an accumulation point in every fibre of `ℓ`. -/
@[mk_iff]
class Spread [TopologicalSpace X] (ℓ : X → P) : Prop where
  /-- An accumulation point in a given fibre. -/
  exists_accPt : ∀ s : Set X, s.Infinite → ∀ p, ∃ x, ℓ x = p ∧ AccPt x (𝓟 s)

namespace Layered

variable [TopologicalSpace X] {ℓ : X → P}

/-- The original points and those of the layered topology. -/
@[expose, simps]
def equiv (ℓ : X → P) : Layered ℓ ≃ X := ⟨base, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

omit [TopologicalSpace X] in
theorem base_injective : Injective (base (ℓ := ℓ)) := (equiv ℓ).injective

section Dense

variable [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]

/-- Every nonempty open set contains infinitely many points of each layer. -/
theorem infinite_layer {U : Set X} (hU : IsOpen U) (hn : U.Nonempty) (p : P) :
    {y ∈ U | ℓ y = p}.Infinite := by
  intro hf
  obtain ⟨x, hx⟩ := hn
  have hi : (U \ {y ∈ U | ℓ y = p}).Infinite :=
    (infinite_of_mem_nhds x (hU.mem_nhds hx)).sdiff hf
  obtain ⟨z, hz⟩ := hi.nonempty
  obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset
    ((hU.sdiff hf.isClosed).mem_nhds hz)
  obtain ⟨y, hy, hac⟩ := Spread.exists_accPt (ℓ := ℓ) V (infinite_of_mem_nhds z hV) p
  have hyV : y ∈ V := hVc.closure_eq ▸ hac.clusterPt.mem_closure
  exact (hVU hyV).2 ⟨(hVU hyV).1, hy⟩

theorem exists_mem_layer {U : Set X} (hU : IsOpen U) (hn : U.Nonempty) (p : P) :
    ∃ y ∈ U, ℓ y = p :=
  (infinite_layer hU hn p).nonempty

end Dense

section Preorder

variable [Preorder P]

/-- A set is open if with each point `x` it contains all points of higher layers in some
neighbourhood of `x`. -/
instance : TopologicalSpace (Layered ℓ) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x.base ∈ V ∧
    ∀ y : Layered ℓ, y.base ∈ V → ℓ x.base ≤ ℓ y.base → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter := fun _ _ hs ht x hx ↦ by
    obtain ⟨V, hV, hxV, h⟩ := hs x hx.1
    obtain ⟨W, hW, hxW, h'⟩ := ht x hx.2
    exact ⟨V ∩ W, hV.inter hW, ⟨hxV, hxW⟩, fun y hy hl ↦ ⟨h y hy.1 hl, h' y hy.2 hl⟩⟩
  isOpen_sUnion := fun _ hS x ⟨s, hs, hx⟩ ↦ by
    obtain ⟨V, hV, hxV, h⟩ := hS s hs x hx
    exact ⟨V, hV, hxV, fun y hy hl ↦ ⟨s, hs, h y hy hl⟩⟩

theorem isOpen_iff {U : Set (Layered ℓ)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x.base ∈ V ∧
      ∀ y : Layered ℓ, y.base ∈ V → ℓ x.base ≤ ℓ y.base → y ∈ U := Iff.rfl

theorem continuous_base : Continuous (base (ℓ := ℓ)) :=
  ⟨fun V hV _ hx ↦ ⟨V, hV, hx, fun _ hy _ ↦ hy⟩⟩

/-- The part of an open set in the layers above `p` is open. -/
theorem isOpen_above {V : Set X} (hV : IsOpen V) (p : P) :
    IsOpen {y : Layered ℓ | y.base ∈ V ∧ p ≤ ℓ y.base} :=
  fun _ hx ↦ ⟨V, hV, hx.1, fun _ hy hl ↦ ⟨hy, hx.2.trans hl⟩⟩

theorem mem_nhds_iff' {x : Layered ℓ} {s : Set (Layered ℓ)} :
    s ∈ 𝓝 x ↔ ∃ V : Set X, IsOpen V ∧ x.base ∈ V ∧
      ∀ y : Layered ℓ, y.base ∈ V → ℓ x.base ≤ ℓ y.base → y ∈ s := by
  rw [mem_nhds_iff]
  constructor
  · rintro ⟨t, hts, ht, hx⟩
    obtain ⟨V, hV, hxV, h⟩ := ht x hx
    exact ⟨V, hV, hxV, fun y hy hl ↦ hts (h y hy hl)⟩
  · rintro ⟨V, hV, hx, h⟩
    exact ⟨{y | y.base ∈ V ∧ ℓ x.base ≤ ℓ y.base}, fun y hy ↦ h y hy.1 hy.2,
      isOpen_above hV (ℓ x.base), hx, le_rfl⟩

theorem mem_closure_iff' {x : Layered ℓ} {s : Set (Layered ℓ)} :
    x ∈ closure s ↔ ∀ V : Set X, IsOpen V → x.base ∈ V →
      ∃ y ∈ s, y.base ∈ V ∧ ℓ x.base ≤ ℓ y.base := by
  rw [mem_closure_iff_nhds]
  constructor
  · intro h V hV hx
    obtain ⟨y, hy, hys⟩ := h {y | y.base ∈ V ∧ ℓ x.base ≤ ℓ y.base}
      ((isOpen_above hV (ℓ x.base)).mem_nhds ⟨hx, le_rfl⟩)
    exact ⟨y, hys, hy.1, hy.2⟩
  · intro h t ht
    obtain ⟨V, hV, hx, hVt⟩ := mem_nhds_iff'.1 ht
    obtain ⟨y, hys, hyV, hl⟩ := h V hV hx
    exact ⟨y, hVt y hyV hl, hys⟩

/-! ### Separation -/

instance [T2Space X] : T2Space (Layered ℓ) := T2Space.of_injective_continuous
  base_injective continuous_base

theorem functionallyHausdorff [FunctionallyHausdorffSpace X] :
    FunctionallyHausdorffSpace (Layered ℓ) where
  exists_continuousMap x y hxy := by
    obtain ⟨f, hx, hy⟩ := FunctionallyHausdorffSpace.exists_continuousMap x.base y.base
      (base_injective.ne hxy)
    exact ⟨f.comp ⟨base, continuous_base⟩, hx, hy⟩

theorem totallySeparated [TotallySeparatedSpace X] : TotallySeparatedSpace (Layered ℓ) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (base_injective.ne hxy)
  exact ⟨_, hU.preimage continuous_base, hx, hy⟩

/-! ### Dense layers -/

section Spread

variable [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]

/-- A layer is in the closure of every higher layer, inside any open set. -/
theorem mem_closure_layer {U : Set X} (hU : IsOpen U) {x : Layered ℓ} (hx : x.base ∈ U) {p : P}
    (hp : ℓ x.base ≤ p) : x ∈ closure {y : Layered ℓ | y.base ∈ U ∧ ℓ y.base = p} := by
  refine mem_closure_iff'.2 fun V hV hxV ↦ ?_
  obtain ⟨y, hy, hyp⟩ := exists_mem_layer (ℓ := ℓ) (hV.inter hU) ⟨x.base, hxV, hx⟩ p
  exact ⟨⟨y⟩, ⟨hy.2, hyp⟩, hy.1, hp.trans (ge_of_eq hyp)⟩

/-- A closed set containing the part of a layer in an open set contains the points of the open set
in lower layers. -/
theorem mem_of_isClosed {C : Set (Layered ℓ)} (hC : IsClosed C) {U : Set X} (hU : IsOpen U)
    {x : Layered ℓ} (hx : x.base ∈ U) {p : P} (hp : ℓ x.base ≤ p)
    (h : ∀ y : Layered ℓ, y.base ∈ U → ℓ y.base = p → y ∈ C) : x ∈ C := by
  have hs : {y : Layered ℓ | y.base ∈ U ∧ ℓ y.base = p} ⊆ C := fun y hy ↦ h y hy.1 hy.2
  exact closure_minimal hs hC (mem_closure_layer hU hx hp)

instance : PerfectSpace (Layered ℓ) := by
  refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
  rw [← mem_closure_iff_nhdsWithin_neBot]
  refine mem_closure_iff'.2 fun V hV hxV ↦ ?_
  obtain ⟨y, hy, hyx⟩ := (infinite_layer (ℓ := ℓ) hV ⟨x.base, hxV⟩
    (ℓ x.base)).exists_notMem_finite (finite_singleton x.base)
  exact ⟨⟨y⟩, fun h ↦ hyx (congrArg base h), hy.1, ge_of_eq hy.2⟩

theorem not_scattered [Nonempty X] : ¬ ScatteredSpace (Layered ℓ) := fun h ↦ by
  have : Nonempty (Layered ℓ) := ‹Nonempty X›.map mk
  exact (univ_nonempty (α := Layered ℓ)).ne_empty (h.eq_empty_of_preperfect univ
    PerfectSpace.univ_preperfect)

/-- If one layer lies strictly below another, the layered topology is not regular. -/
theorem not_regular [Nonempty X] {p q : P} (hpq : p ≤ q) (hqp : ¬ q ≤ p) :
    ¬ RegularSpace (Layered ℓ) := by
  intro _
  obtain ⟨x, -, hx⟩ := exists_mem_layer (ℓ := ℓ) isOpen_univ univ_nonempty q
  obtain ⟨N, hN, hNc, hNs⟩ := exists_mem_nhds_isClosed_subset
    ((isOpen_above (ℓ := ℓ) isOpen_univ q).mem_nhds (x := ⟨x⟩) ⟨mem_univ _, ge_of_eq hx⟩)
  obtain ⟨V, hV, hxV, h⟩ := mem_nhds_iff'.1 hN
  obtain ⟨y, hy, hyp⟩ := exists_mem_layer (ℓ := ℓ) hV ⟨x, hxV⟩ p
  have hyN : (⟨y⟩ : Layered ℓ) ∈ N := mem_of_isClosed hNc hV hy (hyp.le.trans hpq)
    fun z hz hzq ↦ h z hz (hx.le.trans (ge_of_eq hzq))
  exact hqp ((hNs hyN).2.trans hyp.le)

/-! ### Continuous functions -/

/-- If any two layers are connected by a chain of comparable layers, the layered topology has the
same continuous maps to regular spaces as the original one. -/
theorem continuous_base_iff (hP : ∀ p q : P, Relation.EqvGen (· ≤ ·) p q) {Y : Type*}
    [TopologicalSpace Y] [RegularSpace Y] {f : X → Y} :
    Continuous (fun x : Layered ℓ ↦ f x.base) ↔ Continuous f := by
  refine ⟨fun hf ↦ continuous_iff_continuousAt.2 fun x ↦ ?_, fun hf ↦ hf.comp continuous_base⟩
  refine (closed_nhds_basis (f x)).tendsto_right_iff.2 fun C hC ↦ ?_
  obtain ⟨U, hU, hxU, h⟩ := mem_nhds_iff'.1 (hf.continuousAt (x := ⟨x⟩) hC.1)
  have key {p q : P} (hpq : Relation.EqvGen (· ≤ ·) p q) :
      (∀ y ∈ U, ℓ y = p → f y ∈ C) ↔ ∀ y ∈ U, ℓ y = q → f y ∈ C := by
    induction hpq with
    | rel p q hpq =>
      constructor
      · intro hp y hy hyq
        by_contra hn
        obtain ⟨D, hD, hDC⟩ := (closed_nhds_basis (f y)).mem_iff.1 (hC.2.isOpen_compl.mem_nhds hn)
        obtain ⟨V, hV, hyV, hVD⟩ := mem_nhds_iff'.1 (hf.continuousAt (x := ⟨y⟩) hD.1)
        obtain ⟨z, hz, hzp⟩ := exists_mem_layer (ℓ := ℓ) (hV.inter hU) ⟨y, hyV, hy⟩ p
        have hzD : (⟨z⟩ : Layered ℓ) ∈ (fun x : Layered ℓ ↦ f x.base) ⁻¹' D :=
          mem_of_isClosed (hD.2.preimage hf) hV hz.1 (hzp.le.trans hpq)
            fun w hw hwq ↦ hVD w hw (hyq.le.trans (ge_of_eq hwq))
        exact hDC hzD (hp z hz.2 hzp)
      · intro hq y hy hyp
        have hyC : (⟨y⟩ : Layered ℓ) ∈ (fun x : Layered ℓ ↦ f x.base) ⁻¹' C :=
          mem_of_isClosed (hC.2.preimage hf) hU hy (hyp.le.trans hpq)
            fun w hw hwq ↦ hq w.base hw hwq
        exact hyC
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  filter_upwards [hU.mem_nhds hxU] with y hy
  exact (key (hP (ℓ x) (ℓ y))).1 (fun z hz hzx ↦ h ⟨z⟩ hz (ge_of_eq hzx)) y hy rfl

theorem preconnected [PreconnectedSpace X] (hP : ∀ p q : P, Relation.EqvGen (· ≤ ·) p q) :
    PreconnectedSpace (Layered ℓ) := by
  refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
  have h : Continuous (fun x : Layered ℓ ↦ (mk ⁻¹' s : Set X).boolIndicator x.base) :=
    (continuous_boolIndicator_iff_isClopen s).2 hs
  have h' := isClopen_iff.1 ((continuous_boolIndicator_iff_isClopen _).1
    ((continuous_base_iff hP).1 h))
  have hsurj : Surjective (mk (ℓ := ℓ)) := (equiv ℓ).symm.surjective
  exact h'.imp (fun h ↦ hsurj.preimage_injective (h.trans preimage_empty.symm))
    fun h ↦ hsurj.preimage_injective (h.trans preimage_univ.symm)

theorem pseudocompact [PseudocompactSpace X] (hP : ∀ p q : P, Relation.EqvGen (· ≤ ·) p q) :
    PseudocompactSpace (Layered ℓ) where
  bddAbove_and_bddBelow_range f := by
    have h := PseudocompactSpace.bddAbove_and_bddBelow_range
      (⟨fun x ↦ f ⟨x⟩, (continuous_base_iff (ℓ := ℓ) hP).1 f.continuous⟩ : C(X, ℝ))
    have he : range f = range fun x : X ↦ f (mk x) :=
      ((equiv ℓ).symm.surjective.range_comp f).symm
    rwa [he]

theorem hasDispersionPoint [HasDispersionPoint X]
    (hP : ∀ p q : P, Relation.EqvGen (· ≤ ·) p q) : HasDispersionPoint (Layered ℓ) := by
  have := preconnected (ℓ := ℓ) hP
  obtain ⟨v, hv⟩ := HasDispersionPoint.exists_point (X := X)
  refine ⟨⟨v⟩, fun t ht hc x hx y hy ↦ base_injective ?_⟩
  refine hv (base '' t) ?_ (hc.image base continuous_base.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  rintro _ ⟨z, hz, rfl⟩ h
  exact ht hz (base_injective h)

end Spread


/-! ### Compact and countably compact sets -/

/-- If the elements of `P` are not all equal, compact sets are finite. -/
theorem isCompact_finite [T2Space X] [RegularSpace X] [Spread ℓ] {s t : P} (h : ¬ t ≤ s)
    {E : Set (Layered ℓ)} (hE : IsCompact E) : E.Finite := by
  by_contra hi
  have hB : IsCompact (base '' E) := hE.image continuous_base
  have hBi : (base '' E).Infinite := Set.Infinite.image base_injective.injOn hi
  obtain ⟨e, het, he⟩ := Spread.exists_accPt (ℓ := ℓ) (base '' E) hBi t
  have heB : e ∈ base '' E := hB.isClosed.closure_eq ▸ he.clusterPt.mem_closure
  -- The points of `E` not above `t` have a closed image, which misses `e`.
  have hF : IsCompact (base '' (E \ {y | y.base ∈ univ ∧ t ≤ ℓ y.base})) :=
    (hE.diff (isOpen_above isOpen_univ t)).image continuous_base
  have heF : e ∉ base '' (E \ {y | y.base ∈ univ ∧ t ≤ ℓ y.base}) := by
    rintro ⟨y, hy, rfl⟩
    exact hy.2 ⟨mem_univ _, het.ge⟩
  obtain ⟨N, hN, hNc, hNF⟩ := exists_mem_nhds_isClosed_subset
    (hF.isClosed.isOpen_compl.mem_nhds heF)
  have hNi : (N ∩ base '' E).Infinite := by
    exact Set.Infinite.of_accPt (he.nhds_inter hN)
  obtain ⟨z, hzs, hz⟩ := Spread.exists_accPt (ℓ := ℓ) _ hNi s
  have hzN : z ∈ N ∩ base '' E :=
    (hNc.inter hB.isClosed).closure_eq ▸ hz.clusterPt.mem_closure
  obtain ⟨y, hy, rfl⟩ := hzN.2
  refine hNF hzN.1 ⟨y, ⟨hy, fun hy' ↦ h (hy'.2.trans hzs.le)⟩, rfl⟩

theorem anticompact [T2Space X] [RegularSpace X] [Spread ℓ] {s t : P} (h : ¬ t ≤ s) :
    AnticompactSpace (Layered ℓ) :=
  ⟨fun _ hE ↦ isCompact_finite h hE⟩

section CountablyCompact

variable [Spread ℓ] [T2Space X]

/-- The points above a given element form a countably compact set. -/
theorem isCountablyCompact_above (p : P) :
    IsCountablyCompact {y : Layered ℓ | p ≤ ℓ y.base} := by
  refine isCountablyCompact_iff_infinite_subset_has_accPt.2 fun B hB hi ↦ ?_
  obtain ⟨x, hx, hac⟩ := Spread.exists_accPt (ℓ := ℓ) (base '' B)
    (Set.Infinite.image base_injective.injOn hi) p
  refine ⟨⟨x⟩, hx.ge, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
  obtain ⟨V, hV, hxV, h⟩ := mem_nhds_iff'.1 hU
  obtain ⟨_, ⟨hyV, y, hy, rfl⟩, hne⟩ := accPt_iff_nhds.1 hac V (hV.mem_nhds hxV)
  exact ⟨y, ⟨h y hyV (hx.le.trans (hB hy)), hy⟩, fun he ↦ hne (congrArg base he)⟩

/-- Every layer is countably compact. -/
theorem isCountablyCompact_layer (p : P) :
    IsCountablyCompact {y : Layered ℓ | ℓ y.base = p} := by
  refine isCountablyCompact_iff_infinite_subset_has_accPt.2 fun B hB hi ↦ ?_
  obtain ⟨x, hx, hac⟩ := Spread.exists_accPt (ℓ := ℓ) (base '' B)
    (Set.Infinite.image base_injective.injOn hi) p
  refine ⟨⟨x⟩, hx, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
  obtain ⟨V, hV, hxV, h⟩ := mem_nhds_iff'.1 hU
  obtain ⟨_, ⟨hyV, y, hy, rfl⟩, hne⟩ := accPt_iff_nhds.1 hac V (hV.mem_nhds hxV)
  exact ⟨y, ⟨h y hyV (hx.le.trans (ge_of_eq (hB hy))), hy⟩, fun he ↦ hne (congrArg base he)⟩

theorem countablyCompact {p : P} (hp : ∀ q, p ≤ q) : CountablyCompactSpace (Layered ℓ) := by
  refine isCountablyCompact_univ_iff.1 ?_
  have he : {y : Layered ℓ | p ≤ ℓ y.base} = univ := eq_univ_of_forall fun y ↦ hp _
  exact he ▸ isCountablyCompact_above (ℓ := ℓ) p

/-- If a locally finite family of elements lies below everything, the space is countably
paracompact. -/
theorem countablyParacompact (D : Set P) (hD : ∀ q, ∃ p ∈ D, p ≤ q)
    (hf : ∀ q, {p ∈ D | ∃ r, p ≤ r ∧ q ≤ r}.Finite) : CountablyParacompactSpace (Layered ℓ) := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  have hfin (p : P) : ∃ F ⊆ U, F.Finite ∧ {y : Layered ℓ | p ≤ ℓ y.base} ⊆ ⋃₀ F := by
    obtain ⟨F, hF, hFf, hc⟩ := (isCountablyCompact_above (ℓ := ℓ) p).elim_finite_subcover_image
      (b := U) (U := id) hUc hUo (by simp [← sUnion_eq_biUnion, hU])
    exact ⟨F, hF, hFf, by simpa [sUnion_eq_biUnion] using hc⟩
  choose F hF hFf hFc using hfin
  let W (p : P) (u : Set (Layered ℓ)) : Set (Layered ℓ) :=
    {y | y.base ∈ univ ∧ p ≤ ℓ y.base} ∩ u
  refine ⟨{v | ∃ p ∈ D, ∃ u ∈ F p, v = W p u}, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, -, u, hu, rfl⟩
    exact (isOpen_above isOpen_univ p).inter (hUo u (hF p hu))
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨p, hp, hpy⟩ := hD (ℓ y.base)
    obtain ⟨u, hu, hyu⟩ := hFc p hpy
    exact ⟨W p u, ⟨p, hp, u, hu, rfl⟩, ⟨mem_univ _, hpy⟩, hyu⟩
  · intro x
    refine ⟨_, (isOpen_above isOpen_univ (ℓ x.base)).mem_nhds ⟨mem_univ _, le_rfl⟩, ?_⟩
    have hs : (⋃ p ∈ {p ∈ D | ∃ r, p ≤ r ∧ ℓ x.base ≤ r}, W p '' F p).Finite :=
      (hf (ℓ x.base)).biUnion fun p _ ↦ (hFf p).image _
    refine Set.Finite.of_finite_image (f := Subtype.val) (hs.subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨⟨v, p, hp, u, hu, rfl⟩, ⟨y, hy, hy'⟩, rfl⟩
    exact mem_biUnion (show p ∈ {p ∈ D | ∃ r, p ≤ r ∧ ℓ x.base ≤ r} from
      ⟨hp, ℓ y.base, hy.1.2, hy'.2⟩) (mem_image_of_mem _ hu)
  · rintro _ ⟨p, -, u, hu, rfl⟩
    exact ⟨u, hF p hu, inter_subset_right⟩

/-- A sequence of elements, only finitely many of which lie above any given element, prevents
countable compactness. -/
theorem not_countablyCompact [Nonempty X] [RegularSpace X] [PerfectSpace X] {p : ℕ → P}
    (hi : Injective p) (hp : ∀ q, {n | q ≤ p n}.Finite) :
    ¬ CountablyCompactSpace (Layered ℓ) := by
  intro h
  choose x hxu hx using fun n ↦ exists_mem_layer (ℓ := ℓ) (isOpen_univ (X := X)) univ_nonempty (p n)
  have hxi : Injective fun n ↦ (⟨x n⟩ : Layered ℓ) := fun m n h ↦
    hi (by rw [← hx m, ← hx n]; exact congrArg (fun y : Layered ℓ ↦ ℓ y.base) h)
  obtain ⟨a, -, ha⟩ := (isCountablyCompact_univ_iff.2 h).exists_accPt_of_infinite (subset_univ _)
    (infinite_range_of_injective hxi)
  have hfin : ({y : Layered ℓ | y.base ∈ univ ∧ ℓ a.base ≤ ℓ y.base} ∩
      range fun n ↦ (⟨x n⟩ : Layered ℓ)).Finite := by
    refine ((hp (ℓ a.base)).image fun n ↦ (⟨x n⟩ : Layered ℓ)).subset ?_
    rintro _ ⟨hy, n, rfl⟩
    exact ⟨n, hy.2.trans (hx n).le, rfl⟩
  exact Set.Infinite.of_accPt (ha.nhds_inter
    ((isOpen_above isOpen_univ (ℓ a.base)).mem_nhds ⟨mem_univ _, le_rfl⟩)) hfin

end CountablyCompact

/-! ### Chain condition and separability -/

theorem ccc [Countable P] [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]
    (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (Layered ℓ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hS hd
  choose x hx using fun s : S ↦ (hS s s.property).2
  choose V hV hxV h using fun s : S ↦ (hS s s.property).1 (x s) (hx s)
  have hinj {s t : S} (hp : ℓ (x s).base = ℓ (x t).base) (hn : (V s ∩ V t).Nonempty) :
      s = t := by
    obtain ⟨y, hy, hyp⟩ := exists_mem_layer (ℓ := ℓ) ((hV s).inter (hV t)) hn (ℓ (x s).base)
    refine Subtype.ext (hd.elim_set s.property t.property ⟨y⟩ (h s ⟨y⟩ hy.1 hyp.ge)
      (h t ⟨y⟩ hy.2 ?_))
    exact (hp.symm.trans hyp.symm).le
  have hc (p : P) : {s : S | ℓ (x s).base = p}.Countable := by
    refine countable_of_injective_of_countable_image (f := V) ?_ (hX (V '' _) ?_ ?_)
    · intro s hs t ht hst
      exact hinj (hs.trans ht.symm) ⟨(x s).base, hxV s, hst ▸ hxV s⟩
    · rintro _ ⟨s, -, rfl⟩
      exact ⟨hV s, _, hxV s⟩
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
      refine disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 fun hn ↦ hne ?_)
      exact congrArg V (hinj (hs.trans ht.symm) hn)
  have hu : (univ : Set S).Countable := by
    refine (countable_iUnion hc).mono fun s _ ↦ mem_iUnion.2 ⟨_, rfl⟩
  exact countable_coe_iff.1 (countable_univ_iff.1 hu)

theorem separable [Countable P] [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]
    [hX : CountablePiWeight X] : SeparableSpace (Layered ℓ) := by
  obtain ⟨B, hB, hc⟩ := hX.out
  have := hc.to_subtype
  choose x hxB hx using fun i : B × P ↦
    exists_mem_layer (ℓ := ℓ) (hB.1 i.1 i.1.property).1 (hB.1 i.1 i.1.property).2 i.2
  refine ⟨range fun i ↦ (⟨x i⟩ : Layered ℓ), countable_range _, fun y ↦ ?_⟩
  refine mem_closure_iff'.2 fun V hV hy ↦ ?_
  obtain ⟨W, hW, hWV⟩ := hB.2 V hV ⟨_, hy⟩
  exact ⟨_, ⟨(⟨W, hW⟩, ℓ y.base), rfl⟩, hWV (hxB (⟨W, hW⟩, ℓ y.base)), ge_of_eq (hx (⟨W, hW⟩,
    ℓ y.base))⟩

theorem not_separable (hX : ¬ SeparableSpace X) : ¬ SeparableSpace (Layered ℓ) := fun _ ↦
  hX ((equiv ℓ).surjective.denseRange.separableSpace continuous_base)

/-- If a space is not countably tight, some set that is not closed contains the closures of its
countable subsets. -/
theorem exists_countably_closed (hX : ¬ CountablyTightSpace X) :
    ∃ (H : Set X) (x : X), x ∈ closure H ∧ x ∉ H ∧ ∀ C ⊆ H, C.Countable → closure C ⊆ H := by
  by_contra hno
  refine hX ⟨fun A x hx ↦ ?_⟩
  by_contra hn
  push Not at hn
  -- The points in the closure of countable subsets of `A`.
  let H : Set X := {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hAH : A ⊆ H := fun a ha ↦
    ⟨{a}, singleton_subset_iff.2 ha, countable_singleton a, subset_closure rfl⟩
  have hH (C : Set X) (hC : C ⊆ H) (hc : C.Countable) : closure C ⊆ H := by
    have := hc.to_subtype
    choose D hDA hDc hD using fun c : C ↦ hC c.property
    intro y hy
    refine ⟨⋃ c, D c, iUnion_subset hDA, countable_iUnion hDc, ?_⟩
    refine closure_minimal (fun c hc ↦ ?_) isClosed_closure hy
    exact closure_mono (subset_iUnion D ⟨c, hc⟩) (hD ⟨c, hc⟩)
  have hxH : x ∉ H := fun ⟨C, hCA, hc, hx⟩ ↦ hn C hCA hc hx
  exact hno ⟨H, x, closure_mono hAH hx, hxH, hH⟩

/-- The layered topology inherits the failure of countable tightness. -/
theorem not_countablyTight [Spread ℓ] [T1Space X] [RegularSpace X]
    (hX : ¬ CountablyTightSpace X) : ¬ CountablyTightSpace (Layered ℓ) := by
  intro h
  obtain ⟨H, x, hx, hxH, hH⟩ := exists_countably_closed hX
  have hcl : (⟨x⟩ : Layered ℓ) ∈ closure {y : Layered ℓ | y.base ∈ H ∧ ℓ y.base = ℓ x} := by
    refine mem_closure_iff'.2 fun V hV hxV ↦ ?_
    obtain ⟨N, hN, hNc, hNV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hxV)
    have hac : AccPt x (𝓟 H) := by
      refine accPt_iff_clusterPt.2 ?_
      have : H \ {x} = H := sdiff_singleton_eq_self hxH
      rw [inf_principal, inter_comm, ← sdiff_eq, this]
      exact mem_closure_iff_clusterPt.1 hx
    have hi : (N ∩ H).Infinite := Set.Infinite.of_accPt (hac.nhds_inter hN)
    obtain ⟨C, hCs, hCi, hCc⟩ : ∃ C ⊆ N ∩ H, C.Infinite ∧ C.Countable :=
      ⟨_, by rintro _ ⟨n, rfl⟩; exact (hi.natEmbedding _ n).property,
        infinite_range_of_injective (Subtype.val_injective.comp (hi.natEmbedding _).injective),
        countable_range _⟩
    obtain ⟨y, hy, hyC⟩ := Spread.exists_accPt (ℓ := ℓ) C hCi (ℓ x)
    have hyc := hyC.clusterPt.mem_closure
    exact ⟨⟨y⟩, ⟨hH C (hCs.trans inter_subset_right) hCc hyc, hy⟩,
      hNV (closure_minimal (hCs.trans inter_subset_left) hNc hyc), hy.ge⟩
  obtain ⟨C, hC, hc, hx⟩ := h.out _ _ hcl
  refine hxH (hH (base '' C) ?_ (hc.image _) ?_)
  · rintro _ ⟨y, hy, rfl⟩
    exact (hC hy).1
  · exact image_closure_subset_closure_image continuous_base ⟨_, hx, rfl⟩

/-! ### Regular open sets -/

section RegularOpen

variable [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]

/-- The closure of the part of an open set above `p` consists of the points of its closure whose
layer is compatible with `p`. -/
theorem mem_closure_above {U : Set X} (hU : IsOpen U) {p : P} {x : Layered ℓ} :
    x ∈ closure {y : Layered ℓ | y.base ∈ U ∧ p ≤ ℓ y.base} ↔
      x.base ∈ closure U ∧ ∃ r, p ≤ r ∧ ℓ x.base ≤ r := by
  constructor
  · intro h
    refine ⟨mem_closure_iff.2 fun V hV hx ↦ ?_, ?_⟩
    · obtain ⟨y, hy, hyV, -⟩ := mem_closure_iff'.1 h V hV hx
      exact ⟨y.base, hyV, hy.1⟩
    · obtain ⟨y, hy, -, hl⟩ := mem_closure_iff'.1 h univ isOpen_univ (mem_univ _)
      exact ⟨_, hy.2, hl⟩
  · rintro ⟨hx, r, hpr, hr⟩
    refine mem_closure_iff'.2 fun V hV hxV ↦ ?_
    obtain ⟨y, hy, hyr⟩ := exists_mem_layer (ℓ := ℓ) (hV.inter hU)
      (mem_closure_iff.1 hx V hV hxV) r
    exact ⟨⟨y⟩, ⟨hy.2, hpr.trans (ge_of_eq hyr)⟩, hy.1, hr.trans (ge_of_eq hyr)⟩

theorem semiregular (hP : ∀ p q : P, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s) :
    SemiregularSpace (Layered ℓ) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun x U hx hU ↦ ?_⟩
  · rw [← show interior (closure s) = s from hs]
    exact isOpen_interior
  obtain ⟨V, hV, hxV, h⟩ := hU x hx
  obtain ⟨N, hN, hNc, hNV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hxV)
  have hcl : closure (interior N) ⊆ N := closure_minimal interior_subset hNc
  refine ⟨{y | y.base ∈ interior N ∧ ℓ x.base ≤ ℓ y.base}, ?_,
    ⟨mem_interior_iff_mem_nhds.2 hN, le_rfl⟩,
    fun y hy ↦ h y (hNV (interior_subset hy.1)) hy.2⟩
  refine Subset.antisymm (fun y hy ↦ ?_)
    ((isOpen_above isOpen_interior _).subset_interior_iff.2 subset_closure)
  obtain ⟨W, hW, hyW, hWs⟩ := mem_nhds_iff'.1 (mem_interior_iff_mem_nhds.1 hy)
  have hWc (r : P) (hr : ℓ y.base ≤ r) (z : X) (hz : z ∈ W) (hzr : ℓ z = r) :
      z ∈ N ∧ ∃ s, ℓ x.base ≤ s ∧ r ≤ s := by
    have hz' := (mem_closure_above isOpen_interior).1
      (hWs ⟨z⟩ hz (hr.trans (ge_of_eq hzr)))
    exact ⟨hcl hz'.1, hzr ▸ hz'.2⟩
  refine ⟨mem_interior.2 ⟨W, fun z hz ↦ ?_, hW, hyW⟩, ?_⟩
  · refine hNc.closure_eq ▸ mem_closure_iff.2 fun O hO hzO ↦ ?_
    obtain ⟨w, hw, hwr⟩ := exists_mem_layer (ℓ := ℓ) (hO.inter hW) ⟨z, hzO, hz⟩ (ℓ y.base)
    exact ⟨w, hw.1, (hWc _ le_rfl w hw.2 hwr).1⟩
  · by_contra hn
    obtain ⟨r, hr, hrs⟩ := hP _ _ hn
    obtain ⟨z, hz, hzr⟩ := exists_mem_layer (ℓ := ℓ) hW ⟨_, hyW⟩ r
    obtain ⟨-, s, hs, hs'⟩ := hWc r hr z hz hzr
    exact hrs s hs hs'

theorem not_semiregular [Nonempty X] {p q : P} (hpq : ¬ p ≤ q)
    (h : ∀ r, q ≤ r → ∃ s, p ≤ s ∧ r ≤ s) : ¬ SemiregularSpace (Layered ℓ) := by
  intro hs
  obtain ⟨x, -, hx⟩ := exists_mem_layer (ℓ := ℓ) isOpen_univ univ_nonempty p
  obtain ⟨R, hR, hxR, hRp⟩ := hs.isTopologicalBasis.exists_subset_of_mem_open
    (a := (⟨x⟩ : Layered ℓ)) (u := {y | y.base ∈ univ ∧ p ≤ ℓ y.base}) ⟨mem_univ _, hx.ge⟩
    (isOpen_above isOpen_univ p)
  obtain ⟨V, hV, hxV, hVR⟩ := mem_nhds_iff'.1
    ((hs.isTopologicalBasis.isOpen hR).mem_nhds hxR)
  obtain ⟨y, hy, hyq⟩ := exists_mem_layer (ℓ := ℓ) hV ⟨x, hxV⟩ q
  have hyR : (⟨y⟩ : Layered ℓ) ∈ interior (closure R) := by
    refine mem_interior_iff_mem_nhds.2 (mem_nhds_iff'.2 ⟨V, hV, hy, fun z hz hl ↦ ?_⟩)
    have hsub : {y : Layered ℓ | y.base ∈ V ∧ p ≤ ℓ y.base} ⊆ R :=
      fun w hw ↦ hVR w hw.1 (hx.le.trans hw.2)
    exact closure_mono hsub ((mem_closure_above hV).2
      ⟨subset_closure hz, h _ (hyq.ge.trans hl)⟩)
  rw [show interior (closure R) = R from hR] at hyR
  exact hpq ((hRp hyR).2.trans hyq.le)

theorem not_extremallyDisconnected [Nonempty X] {p q r : P} (hq : p ≤ q) (hr : p ≤ r)
    (h : ∀ s, q ≤ s → ¬ r ≤ s) : ¬ ExtremallyDisconnected (Layered ℓ) := by
  intro hED
  obtain ⟨x, -, hx⟩ := exists_mem_layer (ℓ := ℓ) isOpen_univ univ_nonempty p
  have ho := hED.open_closure _ (isOpen_above (ℓ := ℓ) isOpen_univ q)
  have hxc : (⟨x⟩ : Layered ℓ) ∈ closure {y | y.base ∈ univ ∧ q ≤ ℓ y.base} :=
    (mem_closure_above isOpen_univ).2 ⟨subset_closure (mem_univ _), q, le_rfl, hx.le.trans hq⟩
  obtain ⟨V, hV, hxV, hVs⟩ := ho _ hxc
  obtain ⟨y, hy, hyr⟩ := exists_mem_layer (ℓ := ℓ) hV ⟨x, hxV⟩ r
  obtain ⟨-, s, hs, hs'⟩ := (mem_closure_above isOpen_univ).1
    (hVs ⟨y⟩ hy (hx.le.trans (hr.trans hyr.ge)))
  exact h s hs (hyr.ge.trans hs')

end RegularOpen

end Preorder

section PartialOrder

variable [PartialOrder P]

/-- The layer of a minimal element is closed, countably compact and infinite, so it is not
compact. -/
theorem not_submetacompact [Nonempty X] [Spread ℓ] [T2Space X] [RegularSpace X] [PerfectSpace X]
    {p t : P} (hp : IsMin p) (h : ¬ t ≤ p) : ¬ SubmetacompactSpace (Layered ℓ) := by
  intro _
  have hc : IsClosed {y : Layered ℓ | ℓ y.base = p} := by
    refine ⟨fun x hx ↦ ⟨univ, isOpen_univ, mem_univ _, fun y _ hl hy ↦ hx ?_⟩⟩
    exact hp.eq_of_le (hl.trans (le_of_eq hy))
  have hf := isCompact_finite h (compact_of_submeta hc (isCountablyCompact_layer p))
  refine infinite_layer (ℓ := ℓ) isOpen_univ univ_nonempty p ((hf.image base).subset ?_)
  exact fun y hy ↦ ⟨⟨y⟩, hy.2, rfl⟩

theorem not_metacompact [Nonempty X] [Spread ℓ] [T2Space X] [RegularSpace X] [PerfectSpace X]
    {p t : P} (hp : IsMin p) (h : ¬ t ≤ p) : ¬ MetacompactSpace (Layered ℓ) := by
  intro _
  exact not_submetacompact (ℓ := ℓ) hp h submeta_of_metacompact

theorem not_lindelof [Nonempty X] [Spread ℓ] [T2Space X] [RegularSpace X] [PerfectSpace X]
    {p t : P} (hp : IsMin p) (h : ¬ t ≤ p) : ¬ LindelofSpace (Layered ℓ) := by
  intro _
  have hc : IsClosed {y : Layered ℓ | ℓ y.base = p} := by
    refine ⟨fun x hx ↦ ⟨univ, isOpen_univ, mem_univ _, fun y _ hl hy ↦ hx ?_⟩⟩
    exact hp.eq_of_le (hl.trans (le_of_eq hy))
  have hf := isCompact_finite h (hc.isLindelof.isCompact (isCountablyCompact_layer p))
  refine infinite_layer (ℓ := ℓ) isOpen_univ univ_nonempty p ((hf.image base).subset ?_)
  exact fun y hy ↦ ⟨⟨y⟩, hy.2, rfl⟩

/-! ### Category -/

section Category

variable [Spread ℓ] [T2Space X] [RegularSpace X] [PerfectSpace X]

/-- If countably many closed sets cover the layer of `t`, one of them contains the
part of this layer in a nonempty open set of `X`. -/
theorem exists_open_layer_subset [Nonempty X] {t : P} {C : ℕ → Set (Layered ℓ)}
    (hC : ∀ n, IsClosed (C n)) (hc : ∀ x : Layered ℓ, ℓ x.base = t → ∃ n, x ∈ C n) :
    ∃ n, ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ ∀ x ∈ V, ℓ x = t → (⟨x⟩ : Layered ℓ) ∈ C n := by
  let L := {x : Layered ℓ // ℓ x.base = t}
  have hind : IsInducing fun x : L ↦ x.val.base := by
    refine isInducing_iff_nhds.2 fun x ↦ Filter.ext fun s ↦ ?_
    rw [nhds_subtype_eq_comap, mem_comap, mem_comap]
    constructor
    · rintro ⟨u, hu, hus⟩
      obtain ⟨V, hV, hxV, h⟩ := mem_nhds_iff'.1 hu
      exact ⟨V, hV.mem_nhds hxV, fun y hy ↦ hus (h y.val hy (x.property.trans y.property.symm).le)⟩
    · rintro ⟨V, hV, hVs⟩
      exact ⟨base ⁻¹' V, continuous_base.continuousAt.preimage_mem_nhds hV, hVs⟩
  have : RegularSpace L := hind.regularSpace
  have : CountablyCompactSpace L :=
    isCountablyCompact_iff_countablyCompactSpace.1 (isCountablyCompact_layer (ℓ := ℓ) t)
  have : BaireSpace L := baireSpace_of_countablyCompactSpace_of_regularSpace
  obtain ⟨x₀, -, hx₀⟩ := exists_mem_layer (ℓ := ℓ) (isOpen_univ (X := X)) univ_nonempty t
  have : Nonempty L := ⟨⟨⟨x₀⟩, hx₀⟩⟩
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (hC n).preimage (continuous_subtypeVal (p := fun x : Layered ℓ ↦ ℓ x.base = t)))
    (eq_univ_of_forall fun x ↦ mem_iUnion.2 (hc x.val x.property))
  obtain ⟨V, hV, hVs⟩ := hind.isOpen_iff.1 (isOpen_interior (s := Subtype.val ⁻¹' C n))
  have hxV : x ∈ (fun x : L ↦ x.val.base) ⁻¹' V := hVs ▸ hx
  refine ⟨n, V, hV, ⟨_, hxV⟩, fun y hy hyt ↦ ?_⟩
  have hy' : (⟨⟨y⟩, hyt⟩ : L) ∈ (fun x : L ↦ x.val.base) ⁻¹' V := hy
  rw [hVs] at hy'
  exact (interior_subset hy' : (⟨⟨y⟩, hyt⟩ : L) ∈ Subtype.val ⁻¹' C n)

theorem secondCategory [Nonempty X] {t : P} (ht : IsMax t) :
    ¬ IsMeagre (univ : Set (Layered ℓ)) := by
  intro h
  obtain ⟨S, hS, hSc, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  have hne : (insert ∅ S).Nonempty := insert_nonempty _ _
  obtain ⟨f, hf⟩ := (hSc.insert ∅).exists_eq_range hne
  have hfn (n : ℕ) : IsNowhereDense (f n) := by
    have : f n ∈ insert ∅ S := hf ▸ mem_range_self n
    obtain h | h := this
    · rw [h]; exact isNowhereDense_empty
    · exact hS _ h
  obtain ⟨n, V, hV, ⟨x, hx⟩, h⟩ := exists_open_layer_subset (ℓ := ℓ) (t := t)
    (fun n ↦ isClosed_closure (s := f n)) fun x _ ↦ by
      obtain ⟨s, hs, hx⟩ := hcov (mem_univ x)
      obtain ⟨n, rfl⟩ : s ∈ range f := hf ▸ mem_insert_of_mem _ hs
      exact ⟨n, subset_closure hx⟩
  obtain ⟨y, hy, hyt⟩ := exists_mem_layer (ℓ := ℓ) hV ⟨x, hx⟩ t
  have hyi : (⟨y⟩ : Layered ℓ) ∈ interior (closure (f n)) := by
    refine mem_interior_iff_mem_nhds.2 (mem_nhds_iff'.2 ⟨V, hV, hy, fun z hz hl ↦ ?_⟩)
    exact h z.base hz (ht.eq_of_ge (hyt.ge.trans hl))
  rw [show interior (closure (f n)) = ∅ from hfn n] at hyi
  exact hyi

theorem meagre [Countable P] [NoMaxOrder P] : IsMeagre (univ : Set (Layered ℓ)) := by
  have h (p : P) : IsNowhereDense {y : Layered ℓ | ℓ y.base = p} := by
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨V, hV, hxV, hVs⟩ := mem_nhds_iff'.1 (mem_interior_iff_mem_nhds.1 hx)
    obtain ⟨r, hr⟩ := exists_gt (ℓ x.base)
    obtain ⟨y, hy, hyr⟩ := exists_mem_layer (ℓ := ℓ) hV ⟨_, hxV⟩ r
    have hrp : r ≤ p := by
      obtain ⟨z, hz, -, hl⟩ := mem_closure_iff'.1 (hVs ⟨y⟩ hy (hr.le.trans hyr.ge)) univ
        isOpen_univ (mem_univ _)
      exact hyr.ge.trans (hl.trans (le_of_eq hz))
    obtain ⟨z, hz, -, hl⟩ := mem_closure_iff'.1 (interior_subset hx) univ isOpen_univ (mem_univ _)
    obtain ⟨r', hr'⟩ := exists_gt p
    obtain ⟨y', hy', hyr'⟩ := exists_mem_layer (ℓ := ℓ) hV ⟨_, hxV⟩ r'
    obtain ⟨w, hw, -, hl'⟩ := mem_closure_iff'.1
      (hVs ⟨y'⟩ hy' ((hl.trans (le_of_eq hz)).trans (hr'.le.trans hyr'.ge))) univ isOpen_univ
      (mem_univ _)
    exact absurd (hyr'.ge.trans (hl'.trans (le_of_eq hw))) (not_le_of_gt hr')
  refine (isMeagre_iUnion fun p ↦ (h p).isMeagre).mono fun x _ ↦ mem_iUnion.2 ⟨_, rfl⟩

/-- An increasing sequence of upper sets covering `P`, each missing an element below a fixed
element, prevents countable metacompactness. -/
theorem not_countablyMetacompact [Nonempty X] {t : P} {Q : ℕ → Set P}
    (hu : ∀ n, IsUpperSet (Q n)) (hm : Monotone Q) (hc : ∀ p, ∃ n, p ∈ Q n)
    (hp : ∀ n, ∃ p ≤ t, p ∉ Q n) : ¬ CountablyMetacompactSpace (Layered ℓ) := by
  intro h
  let O (n : ℕ) : Set (Layered ℓ) := {y | ℓ y.base ∈ Q n}
  have hO (n : ℕ) : IsOpen (O n) := fun x hx ↦
    ⟨univ, isOpen_univ, mem_univ _, fun y _ hl ↦ hu n hl hx⟩
  obtain ⟨V, hVo, hVc, hVf, hVr⟩ := h.pointFinite_refinement (range O) (countable_range O)
    (by rintro _ ⟨n, rfl⟩; exact hO n)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨n, hn⟩ := hc (ℓ x.base)
      exact ⟨O n, ⟨n, rfl⟩, hn⟩)
  have hVr' (v : V) : ∃ n, v.val ⊆ O n := by
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := hVr v.val v.property
    exact ⟨n, h⟩
  choose N hN using hVr'
  -- The union of the members assigned to sets of index at least `n`.
  let G (n : ℕ) : Set (Layered ℓ) := ⋃ v : {v : V // n ≤ N v}, v.val.val
  have hG (n : ℕ) : IsOpen (G n) := isOpen_iUnion fun v ↦ hVo _ v.val.property
  obtain ⟨n, W, hW, hWn, hWG⟩ := exists_open_layer_subset (ℓ := ℓ) (t := t)
    (fun n ↦ (hG n).isClosed_compl) fun x _ ↦ by
      obtain ⟨m, hm⟩ := ((hVf x).image N).bddAbove
      refine ⟨m + 1, fun hx ↦ ?_⟩
      obtain ⟨v, hv⟩ := mem_iUnion.1 hx
      exact absurd (hm (mem_image_of_mem N (show v.val ∈ {v : V | x ∈ v.val} from hv)))
        (not_le_of_gt v.property)
  obtain ⟨p, hpt, hpn⟩ := hp n
  obtain ⟨y, hy, hyp⟩ := exists_mem_layer (ℓ := ℓ) hW hWn p
  obtain ⟨v, hv, hyv⟩ : ∃ v ∈ V, (⟨y⟩ : Layered ℓ) ∈ v := by
    have : (⟨y⟩ : Layered ℓ) ∈ ⋃₀ V := hVc ▸ mem_univ _
    exact this
  have hnv : n ≤ N ⟨v, hv⟩ := by
    by_contra hlt
    exact hpn (hm (not_le.1 hlt).le (hyp ▸ hN ⟨v, hv⟩ hyv))
  obtain ⟨V', hV', hyV', hs⟩ := hVo v hv ⟨y⟩ hyv
  obtain ⟨z, hz, hzt⟩ := exists_mem_layer (ℓ := ℓ) (hV'.inter hW) ⟨y, hyV', hy⟩ t
  refine hWG z hz.2 hzt (mem_iUnion.2 ⟨⟨⟨v, hv⟩, hnv⟩, hs ⟨z⟩ hz.1 ?_⟩)
  exact hyp.le.trans (hpt.trans hzt.ge)

end Category

end PartialOrder

end Layered

end TopologyByExample
