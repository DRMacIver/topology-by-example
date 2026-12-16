/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.FixedPointProduct
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Closed-point wedge sums with an ultraconnected summand

Let `Y` be ultraconnected and `y₀` a closed point of `Y`. Then `y₀` lies in every nonempty
closed set of `Y`, so every open set of the wedge `X ∨ Y` that contains the glued point contains
the whole of `Y`. Consequently collapsing `Y` to the glued point is homotopic to the identity,
and `X` is homotopy equivalent to `X ∨ Y`. This transfers contractibility and simple connectedness.

Other facts about wedges proved here: a nontrivial ultraconnected summand with an isolated point
gives an isolated point of the wedge; wedges reflect acyclicity and asphericity (the summands are
retracts); and a closed-point wedge reflects the Baire property to a summand without isolated
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology ContinuousMap

universe u v

namespace TopologyByExample.SatX2

namespace Wedge

open TopologyByExample.WedgeAt

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

/-- In an ultraconnected space, a closed point lies in the closure of every point. -/
theorem mem_closure_of_closed [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) (y : Y) :
    y₀ ∈ closure ({y} : Set Y) := by
  obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y y₀
  rw [hy₀.closure_eq, mem_singleton_iff] at hz'
  exact hz' ▸ hz

/-- In an ultraconnected space, an open set containing a closed point is everything. -/
theorem eq_univ_of_mem [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) {U : Set Y}
    (hU : IsOpen U) (h : y₀ ∈ U) : U = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨z, hz, hzy⟩ := mem_closure_iff.mp (mem_closure_of_closed hy₀ y) U hU h
  rw [mem_singleton_iff] at hzy
  exact hzy ▸ hz

/-- An open set of the wedge containing the glued point contains the right summand. -/
theorem inr_mem_of_glue_mem [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y))
    {U : Set (WedgeAt X Y x₀ y₀)} (hU : IsOpen U) (h : (glue : WedgeAt X Y x₀ y₀) ∈ U)
    (y : Y) :
    inr y ∈ U := by
  have h1 : IsOpen (inr ⁻¹' U : Set Y) := hU.2
  have h2 : y₀ ∈ (inr ⁻¹' U : Set Y) := by simpa using h
  have := eq_univ_of_mem hy₀ h1 h2
  have h3 : y ∈ (inr ⁻¹' U : Set Y) := this ▸ mem_univ y
  exact h3

/-- Collapsing the right summand is the end of a homotopy from the identity. -/
def contraction [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) :
    Homotopy (ContinuousMap.id (WedgeAt X Y x₀ y₀))
      ((⟨inl, continuous_inl⟩ : C(X, WedgeAt X Y x₀ y₀)).comp
        ⟨retractLeft, continuous_retractLeft⟩) where
  toFun p := if p.1 = 1 then inl (retractLeft p.2) else p.2
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    have hV : IsOpen ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U) :=
      hU.preimage ((TopologyByExample.WedgeAt.continuous_inl (X := X) (Y := Y) (x₀ := x₀)
        (y₀ := y₀)).comp continuous_retractLeft)
    have hVU : ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U) ⊆ U := by
      intro w hw
      have hw' : inl (retractLeft w) ∈ U := hw
      have hs := range_inl_union_range_inr (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
      have hw2 : w ∈ range (inl : X → WedgeAt X Y x₀ y₀) ∪ range inr := by
        rw [hs]; trivial
      rcases hw2 with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · simpa using hw'
      · rw [retractLeft_inr, inl_base] at hw'
        exact inr_mem_of_glue_mem hy₀ hU hw' y
    have : (fun p : unitInterval × WedgeAt X Y x₀ y₀ ↦
        if p.1 = 1 then inl (retractLeft p.2) else p.2) ⁻¹' U =
        ({1}ᶜ ×ˢ U) ∪
          (univ ×ˢ ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U)) := by
      ext ⟨t, w⟩
      by_cases ht : t = 1
      · simp [ht]
      · simp only [ht, ite_false, mem_preimage, mem_union, mem_prod, mem_compl_iff,
          mem_singleton_iff, not_false_eq_true, true_and, mem_univ]
        constructor
        · exact Or.inl
        · rintro (h | h)
          · exact h
          · exact hVU h
    rw [this]
    exact (isOpen_compl_singleton.prod hU).union (isOpen_univ.prod hV)
  map_zero_left w := by simp
  map_one_left w := by simp

/-- Collapsing an ultraconnected summand is a homotopy equivalence. -/
def homotopyEquivLeft [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) :
    X ≃ₕ WedgeAt X Y x₀ y₀ where
  toFun := ⟨inl, continuous_inl⟩
  invFun := ⟨retractLeft, continuous_retractLeft⟩
  left_inv := by
    have : (⟨retractLeft, continuous_retractLeft⟩ : C(WedgeAt X Y x₀ y₀, X)).comp
        ⟨inl, continuous_inl⟩ = ContinuousMap.id X :=
      ContinuousMap.ext fun x ↦ retractLeft_inl x
    rw [this]
  right_inv := ⟨(contraction hy₀).symm⟩

/-! ### Retracts and acyclicity -/

open CategoryTheory TopologyByExample.CWComplexes in
/-- A retract of an acyclic space is acyclic. -/
theorem acyclic_of_retract {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (i : C(A, B)) (r : C(B, A)) (h : Function.LeftInverse r i) (ht : AcyclicSpace B) :
    AcyclicSpace A := by
  have := ht.pathConnected
  refine ⟨h.surjective.pathConnectedSpace r.continuous, fun n hn ↦ ?_⟩
  have hs := ht.vanish n hn
  have hsplit : Function.LeftInverse (singularHomologyMap ℤ r n).hom
      (singularHomologyMap ℤ i n).hom := by
    intro x
    have he : r.comp i = ContinuousMap.id A := ContinuousMap.ext h
    have hf := singularHomologyMap_comp ℤ r i n
    rw [he, singularHomologyMap_id] at hf
    change (singularHomologyMap ℤ i n ≫ singularHomologyMap ℤ r n) x = x
    rw [← hf]
    rfl
  exact hsplit.injective.subsingleton

/-! ### Closed-point wedges -/

section ClosedPoint

open TopologyByExample.ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- If the right summand is ultraconnected, the left summand is homotopy equivalent to the
closed-point wedge. -/
def closedPointHomotopyEquiv [UltraconnectedSpace Y] : X ≃ₕ ClosedPointWedge X Y :=
  (homotopyEquivLeft (X := X) (x₀ := canonicalBasepoint hX)
    (isClosed_canonicalBasepoint hY)).trans (equivWedgeAt (X := X) (Y := Y)).symm.toHomotopyEquiv

/-- A closed-point wedge with an ultraconnected right summand is contractible if the left summand
is. -/
theorem contractible_wedge_of_ultraconnected [UltraconnectedSpace Y] [ContractibleSpace X] :
    ContractibleSpace (ClosedPointWedge X Y) :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).contractibleSpace_iff.mp inferInstance

/-- A closed-point wedge with an ultraconnected right summand is simply connected if the left
summand is. -/
theorem simplyConnected_wedge_of_ultraconnected [UltraconnectedSpace Y] [SimplyConnectedSpace X] :
    SimplyConnectedSpace (ClosedPointWedge X Y) :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).simplyConnectedSpace_iff.mp inferInstance

/-- A closed-point wedge with an ultraconnected right summand is simply connected only if the left
summand is. -/
theorem simplyConnected_left_of_wedge [UltraconnectedSpace Y]
    [SimplyConnectedSpace (ClosedPointWedge X Y)] : SimplyConnectedSpace X :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).simplyConnectedSpace_iff.mpr inferInstance

/-- The left summand is a retract of the closed-point wedge. -/
theorem exists_retract_left :
    ∃ (i : C(X, ClosedPointWedge X Y)) (r : C(ClosedPointWedge X Y, X)), ∀ x, r (i x) = x := by
  refine ⟨(equivWedgeAt (X := X) (Y := Y)).symm.toContinuousMap.comp
      (⟨WedgeAt.inl, WedgeAt.continuous_inl⟩ : C(X, WedgeAt X Y (canonicalBasepoint hX)
        (canonicalBasepoint hY))),
    (⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩ :
      C(WedgeAt X Y (canonicalBasepoint hX) (canonicalBasepoint hY), X)).comp
      (equivWedgeAt (X := X) (Y := Y)).toContinuousMap,
    fun x ↦ ?_⟩
  simp

/-- The right summand is a retract of the closed-point wedge. -/
theorem exists_retract_right :
    ∃ (i : C(Y, ClosedPointWedge X Y)) (r : C(ClosedPointWedge X Y, Y)), ∀ y, r (i y) = y := by
  refine ⟨(equivWedgeAt (X := X) (Y := Y)).symm.toContinuousMap.comp
      (⟨WedgeAt.inr, WedgeAt.continuous_inr⟩ : C(Y, WedgeAt X Y (canonicalBasepoint hX)
        (canonicalBasepoint hY))),
    (⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩ :
      C(WedgeAt X Y (canonicalBasepoint hX) (canonicalBasepoint hY), Y)).comp
      (equivWedgeAt (X := X) (Y := Y)).toContinuousMap,
    fun y ↦ ?_⟩
  simp

/-- A closed-point wedge with an ultraconnected nontrivial right summand that has an isolated point
has an isolated point. -/
theorem hasIsolatedPoint_wedge_of_ultraconnected [UltraconnectedSpace Y] [Nontrivial Y]
    (h : HasIsolatedPoint Y) : HasIsolatedPoint (ClosedPointWedge X Y) := by
  obtain ⟨y, hy⟩ := h.exists_isOpen_singleton
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hy₀ : IsClosed ({y₀} : Set Y) := isClosed_canonicalBasepoint hY
  have hne : y ≠ y₀ := by
    intro hyy
    obtain ⟨y', hy'⟩ := exists_ne y₀
    have hmem := Wedge.mem_closure_of_closed hy₀ y'
    have := mem_closure_iff.mp hmem {y} hy (by rw [hyy]; rfl)
    obtain ⟨z, hz, hz'⟩ := this
    rw [mem_singleton_iff] at hz hz'
    exact hy' (hz'.symm.trans (hz.trans hyy))
  have hopen : IsOpen (WedgeAt.inr '' ({y} : Set Y) : Set (WedgeAt X Y x₀ y₀)) :=
    WedgeAt.isOpen_image_inr_of_notMem hy (by simpa using hne.symm)
  refine (Homeomorph.hasIsolatedPoint_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    ⟨⟨WedgeAt.inr y, ?_⟩⟩
  simpa [image_singleton] using hopen

/-- A closed-point wedge with an ultraconnected nontrivial left summand that has an isolated point
has an isolated point. -/
theorem hasIsolatedPoint_wedge_of_ultraconnected_left [UltraconnectedSpace X] [Nontrivial X]
    (h : HasIsolatedPoint X) : HasIsolatedPoint (ClosedPointWedge X Y) := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := isClosed_canonicalBasepoint hX
  have hne : x ≠ x₀ := by
    intro hxx
    obtain ⟨x', hx'⟩ := exists_ne x₀
    have hmem := Wedge.mem_closure_of_closed hx₀ x'
    have := mem_closure_iff.mp hmem {x} hx (by rw [hxx]; rfl)
    obtain ⟨z, hz, hz'⟩ := this
    rw [mem_singleton_iff] at hz hz'
    exact hx' (hz'.symm.trans (hz.trans hxx))
  have hopen : IsOpen (WedgeAt.inl '' ({x} : Set X) : Set (WedgeAt X Y x₀ y₀)) :=
    WedgeAt.isOpen_image_inl_of_notMem hx (by simpa using hne.symm)
  refine (Homeomorph.hasIsolatedPoint_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    ⟨⟨WedgeAt.inl x, ?_⟩⟩
  simpa [image_singleton] using hopen

/-- A closed-point wedge whose left summand has no isolated point is Baire only if the left summand
is Baire. -/
theorem baireSpace_left_of_wedge (hi : ¬ HasIsolatedPoint X)
    (h : BaireSpace (ClosedPointWedge X Y)) : BaireSpace X := by
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := isClosed_canonicalBasepoint hX
  have hy₀ : IsClosed ({y₀} : Set Y) := isClosed_canonicalBasepoint hY
  have hW : BaireSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.baireSpace_iff (equivWedgeAt (X := X) (Y := Y))).mp h
  let A : Set X := {x₀}ᶜ
  have hAo : IsOpen A := hx₀.isOpen_compl
  have hAd : Dense A := by
    rw [dense_iff_inter_open]
    intro U hU ⟨u, hu⟩
    by_contra hcon
    have hsub : U ⊆ {x₀} := by
      intro z hz
      by_contra hz'
      exact hcon ⟨z, hz, hz'⟩
    have hU1 : U = {x₀} := by
      refine Subset.antisymm hsub ?_
      have : u = x₀ := hsub hu
      subst this
      simpa using hu
    exact hi ⟨⟨x₀, hU1 ▸ hU⟩⟩
  have hemb : Topology.IsOpenEmbedding
      (fun a : A ↦ (WedgeAt.inl a.val : WedgeAt X Y x₀ y₀)) := by
    refine ⟨(WedgeAt.isClosedEmbedding_inl hy₀).isEmbedding.comp
      Topology.IsEmbedding.subtypeVal, ?_⟩
    have : range (fun a : A ↦ (WedgeAt.inl a.val : WedgeAt X Y x₀ y₀)) =
        WedgeAt.inl '' A := by
      ext z
      constructor
      · rintro ⟨a, rfl⟩; exact ⟨a.val, a.property, rfl⟩
      · rintro ⟨a, ha, rfl⟩; exact ⟨⟨a, ha⟩, rfl⟩
    rw [this]
    exact WedgeAt.isOpen_image_inl_of_notMem hAo (by simp [A])
  have hBA : BaireSpace A := hemb.baireSpace
  refine ⟨fun D hDo hDd ↦ ?_⟩
  have hg : ∀ n, Dense ((Subtype.val : A → X) ⁻¹' D n) := fun n ↦
    (hDd n).preimage hAo.isOpenMap_subtypeVal
  have hd := dense_iInter_of_isOpen_nat (fun n ↦ (hDo n).preimage continuous_subtypeVal) hg
  have hd' : Dense ((Subtype.val : A → X) '' ⋂ n, (Subtype.val : A → X) ⁻¹' D n) :=
    hAd.denseRange_subtypeVal.dense_image continuous_subtypeVal hd
  refine hd'.mono ?_
  rintro _ ⟨a, ha, rfl⟩
  exact mem_iInter.mpr fun n ↦ mem_iInter.mp ha n

/-- A closed-point wedge reflects acyclicity to its left summand. -/
theorem acyclic_left_of_wedge {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [HasClosedPoint X] [HasClosedPoint Y] (h : AcyclicSpace (ClosedPointWedge X Y)) :
    AcyclicSpace X := by
  obtain ⟨i, r, hr⟩ := exists_retract_left (X := X) (Y := Y)
  exact acyclic_of_retract i r hr h

/-- A closed-point wedge reflects acyclicity to its right summand. -/
theorem acyclic_right_of_wedge {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [HasClosedPoint X] [HasClosedPoint Y] (h : AcyclicSpace (ClosedPointWedge X Y)) :
    AcyclicSpace Y := by
  obtain ⟨i, r, hr⟩ := exists_retract_right (X := X) (Y := Y)
  exact acyclic_of_retract i r hr h

/-- A closed-point wedge reflects asphericity to its left summand. -/
theorem aspherical_left_of_wedge [AsphericalSpace (ClosedPointWedge X Y)] :
    AsphericalSpace X := by
  obtain ⟨i, r, hr⟩ := exists_retract_left (X := X) (Y := Y)
  exact asphericalSpace_of_retract i r hr

/-- A closed-point wedge reflects asphericity to its right summand. -/
theorem aspherical_right_of_wedge [AsphericalSpace (ClosedPointWedge X Y)] :
    AsphericalSpace Y := by
  obtain ⟨i, r, hr⟩ := exists_retract_right (X := X) (Y := Y)
  exact asphericalSpace_of_retract i r hr

end ClosedPoint

end Wedge

end TopologyByExample.SatX2
