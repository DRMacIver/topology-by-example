/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Theorems.CWComplexOperators

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart04`

Consolidated from 1 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenCertificates
section _Consolidated_001

/-!
# Weak elimination certificates for cover contractions

A weak elimination sequence reduces a poset to a point by deleting vertices with
contractible strict lower or upper sets. Such sequences certify the hypotheses
of the fibre theorem for the changing inverse ideals of a cover contraction.
Principal ideals need no sequence, since they have a greatest vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap
open TopologyByExample.McCord.Realization

namespace TopologyByExample.FinitePoset

universe u

variable {α : Type u} [PartialOrder α] [Finite α]

/-- The order realization is unchanged by passing to the opposite order. -/
def finiteRealizationDual (α : Type*) [PartialOrder α] [Finite α] :
    OfFinite α ≃ₜ OfFinite αᵒᵈ := by
  let : Fintype α := Fintype.ofFinite α
  let : Fintype αᵒᵈ := Fintype.ofFinite αᵒᵈ
  exact congr (Equiv.refl _) fun _ _ ↦ or_comm

/-- The realization of a principal lower ideal is contractible. -/
theorem contractibleSpace_Iic_realization (a : α) : ContractibleSpace (OfFinite (Iic a)) := by
  let : Fintype ↑(Iic a) := Fintype.ofFinite ↑(Iic a)
  have hc : ContractibleSpace (WithUpperSet ↑(Iic a)) := by
    let b : WithUpperSet ↑(Iic a) := WithUpperSet.toUpperSet ⟨a, le_rfl⟩
    apply (contractible_iff_id_nullhomotopic _).2
    refine ⟨b, (homotopicRel_of_le (f := ContinuousMap.id _) (g := ContinuousMap.const _ b)
      fun x ↦ ?_).homotopic.symm⟩
    exact (WithUpperSet.ofUpperSet x).property
  exact contractibleSpace_of_upperSet

/-- The realization of a principal upper filter is contractible. -/
theorem contractibleSpace_Ici_realization (a : α) : ContractibleSpace (OfFinite (Ici a)) := by
  let : Fintype ↑(Ici a) := Fintype.ofFinite ↑(Ici a)
  have hc : ContractibleSpace (WithUpperSet ↑(Ici a)) :=
    contractibleSpace_of_forall_specializes (WithUpperSet.toUpperSet ⟨a, le_rfl⟩) fun x ↦
      Topology.IsUpperSet.specializes_iff_le.mpr (WithUpperSet.ofUpperSet x).property
  exact contractibleSpace_of_upperSet

/-- Deleting a point with contractible strict upper realization preserves the homotopy type. -/
def homotopyEquivDeleteOfContractibleUpper (a : α)
    (h : ContractibleSpace (OfFinite (Ioi a))) :
    OfFinite α ≃ₕ OfFinite ↑(({a} : Set α)ᶜ) := by
  let b := OrderDual.toDual a
  let : Fintype αᵒᵈ := Fintype.ofFinite αᵒᵈ
  let : Fintype ↑(Iio b) := Fintype.ofFinite ↑(Iio b)
  let : Fintype ↑(({b} : Set αᵒᵈ)ᶜ) := Fintype.ofFinite ↑(({b} : Set αᵒᵈ)ᶜ)
  have hi : ContractibleSpace (OfFinite (Iio b)) := by
    change ContractibleSpace (OfFinite (↑(Ioi a))ᵒᵈ)
    exact (Homeomorph.contractibleSpace_iff (finiteRealizationDual ↑(Ioi a))).mp h
  let d : OfFinite αᵒᵈ ≃ₕ OfFinite ↑(({b} : Set αᵒᵈ)ᶜ) :=
    homotopyEquivDeleteOfContractibleLower b hi
  let e : OfFinite ↑(({a} : Set α)ᶜ) ≃ₜ OfFinite ↑(({b} : Set αᵒᵈ)ᶜ) :=
    finiteRealizationDual ↑(({a} : Set α)ᶜ)
  exact ((finiteRealizationDual α).toHomotopyEquiv.trans d).trans e.symm.toHomotopyEquiv

/-- The complement of a point in an induced poset, flattened to a subset of the
original poset. -/
def deleteFlatten (s : Set α) (x : s) :
    ↑(({x} : Set s)ᶜ) ≃o ↑(s \ {x.val}) where
  toFun a := ⟨a.val.val, a.val.property, fun h ↦ a.property (Subtype.ext h)⟩
  invFun a := ⟨⟨a.val, a.property.1⟩, fun h ↦ a.property.2 (congrArg Subtype.val h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

/-- Elimination of an induced subposet down to a point by weak vertices. Each
removed vertex has a contractible strict lower or upper finite space. -/
inductive WeaklyDismantlesToPoint : Set α → Prop
  | singleton (a : α) : WeaklyDismantlesToPoint {a}
  | erase {s : Set α} (x : s) (h : ContractibleSpace (WithUpperSet ↑(Iio x)) ∨
      ContractibleSpace (WithUpperSet ↑(Ioi x)))
      (rest : WeaklyDismantlesToPoint (s \ {x.val})) : WeaklyDismantlesToPoint s

theorem WeaklyDismantlesToPoint.contractibleSpace_realization {s : Set α}
    (h : WeaklyDismantlesToPoint s) : ContractibleSpace (OfFinite s) := by
  classical
  induction h with
  | singleton a =>
    let : Fintype ↑({a} : Set α) := Fintype.ofFinite ↑({a} : Set α)
    have : Unique ↑({a} : Set α) :=
      ⟨⟨⟨a, rfl⟩⟩, fun x ↦ Subtype.ext x.property⟩
    have : Unique (WithUpperSet ↑({a} : Set α)) := inferInstanceAs (Unique ↑({a} : Set α))
    have : ContractibleSpace (WithUpperSet ↑({a} : Set α)) := by infer_instance
    exact contractibleSpace_of_upperSet
  | @erase s x hx _ ih =>
    let e := ofFiniteCongr (deleteFlatten s x)
    have hrest : ContractibleSpace (OfFinite ↑(({x} : Set s)ᶜ)) :=
      (Homeomorph.contractibleSpace_iff e).mpr ih
    let : Fintype s := Fintype.ofFinite s
    let : Fintype ↑(Iio x) := Fintype.ofFinite ↑(Iio x)
    let : Fintype ↑(Ioi x) := Fintype.ofFinite ↑(Ioi x)
    let : Fintype ↑(({x} : Set s)ᶜ) := Fintype.ofFinite ↑(({x} : Set s)ᶜ)
    have hd : Nonempty (OfFinite s ≃ₕ OfFinite ↑(({x} : Set s)ᶜ)) := by
      rcases hx with hl | hu
      · exact ⟨homotopyEquivDeleteOfContractibleLower x contractibleSpace_of_upperSet⟩
      · exact ⟨homotopyEquivDeleteOfContractibleUpper x contractibleSpace_of_upperSet⟩
    exact (CWComplexes.contractibleSpace_iff_of_homotopyEquiv hd.some).mpr hrest

variable {β : Type u} [PartialOrder β] [Finite β]

/-- The dual fibre criterion, using inverse principal upper filters. -/
def homotopyEquivOfContractibleUpperFilters (f : α →o β)
    (hf : ∀ b : β, ContractibleSpace (OfFinite (f ⁻¹' Ici b))) :
    OfFinite α ≃ₕ OfFinite β := by
  let f' : αᵒᵈ →o βᵒᵈ := OrderHom.dual f
  have hd (b : βᵒᵈ) : ContractibleSpace (OfFinite (f' ⁻¹' Iic b)) := by
    change ContractibleSpace (OfFinite (↑(f ⁻¹' Ici (OrderDual.ofDual b)))ᵒᵈ)
    exact (Homeomorph.contractibleSpace_iff (finiteRealizationDual _)).mp (hf _)
  exact ((finiteRealizationDual α).toHomotopyEquiv.trans
    (FibreTheorem.homotopyEquiv f' hd)).trans (finiteRealizationDual β).symm.toHomotopyEquiv

namespace CoverContraction

variable {a b : α} (h : a ⋖ b)

instance : Finite (CoverContraction h) := inferInstanceAs (Finite {x : α // x ≠ b})

/-- Only unions of principal ideals at vertices strictly above the lower
endpoint and outside the upper endpoint's filter need certificates. -/
def homotopyEquivOfContractibleChangedLower
    (hc : ∀ y, a < y → ¬ b ≤ y → ContractibleSpace (OfFinite ↑(Iic y ∪ Iic b))) :
    OfFinite α ≃ₕ OfFinite (CoverContraction h) := by
  let p : α →o CoverContraction h := ⟨project h, monotone_project h⟩
  apply FibreTheorem.homotopyEquiv p
  intro y
  change ContractibleSpace (OfFinite (project h ⁻¹' Iic y))
  by_cases hy : a ≤ y.vertex
  · by_cases hb : b ≤ y.vertex
    · rw [preimage_Iic_of_upper_le h hb]
      exact contractibleSpace_Iic_realization y.vertex
    · by_cases he : y.vertex = a
      · have heq : y = project h b := vertex_injective h (he.trans (vertex_project_upper h).symm)
        rw [heq, preimage_Iic_project_upper]
        exact contractibleSpace_Iic_realization b
      · rw [preimage_Iic_of_le h hy]
        exact hc _ (lt_of_le_of_ne hy (Ne.symm he)) hb
  · rw [preimage_Iic_of_not_le h hy]
    exact contractibleSpace_Iic_realization y.vertex

/-- Weak elimination certificates of all changed lower ideals give the required
contractible realizations. -/
def homotopyEquivOfWeaklyDismantles
    (hc : ∀ y, a < y → ¬ b ≤ y → WeaklyDismantlesToPoint (Iic y ∪ Iic b)) :
    OfFinite α ≃ₕ OfFinite (CoverContraction h) :=
  homotopyEquivOfContractibleChangedLower h
    (fun y hy hb ↦ (hc y hy hb).contractibleSpace_realization)

/-- The dual certificate rule for a cover contraction, checking only the
changed unions of principal upper filters. -/
def homotopyEquivOfWeaklyDismantlesUpper
    (hc : ∀ y, y < b → ¬ y ≤ a → WeaklyDismantlesToPoint (Ici y ∪ Ici a)) :
    OfFinite α ≃ₕ OfFinite (CoverContraction h) := by
  let p : α →o CoverContraction h := ⟨project h, monotone_project h⟩
  apply homotopyEquivOfContractibleUpperFilters p
  intro y
  change ContractibleSpace (OfFinite (project h ⁻¹' Ici y))
  by_cases hy : y.vertex ≤ b
  · by_cases ha : y.vertex ≤ a
    · rw [preimage_Ici_of_le_lower h ha]
      exact contractibleSpace_Ici_realization y.vertex
    · rw [preimage_Ici_of_le h hy]
      exact (hc _ (lt_of_le_of_ne hy (vertex_ne h y)) ha).contractibleSpace_realization
  · rw [preimage_Ici_of_not_le h hy]
    exact contractibleSpace_Ici_realization y.vertex

assert_standard_axioms WeaklyDismantlesToPoint.contractibleSpace_realization
assert_standard_axioms homotopyEquivOfWeaklyDismantles
assert_standard_axioms homotopyEquivOfWeaklyDismantlesUpper

end CoverContraction

private theorem pathPreconnected_of_preconnected_realization
    (h : PreconnectedSpace (OfFinite α)) : PathPreconnectedSpace (OfFinite α) := by
  let : Fintype α := Fintype.ofFinite α
  let : PartialOrder (WithUpperSet α) := ‹PartialOrder α›
  have := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr (preconnectedSpace_iff.mp h)
  exact ⟨fun x y ↦ (joined_iff_comparison_joined x y).mpr (PathPreconnectedSpace.joined _ _)⟩

private theorem pathPreconnected_of_homotopyEquiv {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₕ Y) (h : PathPreconnectedSpace Y) :
    PathPreconnectedSpace X := by
  obtain ⟨H⟩ := e.left_inv
  let p (x : X) : Path (e.invFun (e x)) x := {
    toFun := fun t ↦ H (t, x)
    continuous_toFun := H.continuous.comp (continuous_id.prodMk continuous_const)
    source' := H.apply_zero x
    target' := H.apply_one x }
  refine ⟨fun x y ↦ ?_⟩
  have hx : Joined x (e.invFun (e x)) := ⟨(p x).symm⟩
  have hy : Joined (e.invFun (e y)) y := ⟨p y⟩
  exact hx.trans (((h.joined (e x) (e y)).map e.invFun.continuous).trans hy)

/-- A homotopy equivalence of finite order realizations preserves every
weak homotopy coordinate of the corresponding finite spaces. -/
theorem sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations
    (e : OfFinite α ≃ₕ OfFinite β) :
    SameWeakHomotopyCoordinates (WithUpperSet α) (WithUpperSet β) := by
  let : Fintype α := Fintype.ofFinite α
  let : Fintype β := Fintype.ofFinite β
  have hα := (SameWeakHomotopyCoordinates.of_weakComparison (weakComparison (α := α))).symm
  have hβ := SameWeakHomotopyCoordinates.of_weakComparison (weakComparison (α := β))
  refine hα.trans (SameWeakHomotopyCoordinates.trans ?_ hβ)
  intro p hp
  cases p <;> first
    | exact absurd hp (by decide)
    | exact ⟨fun h ↦ (pathPreconnected_of_homotopyEquiv e.symm
        (pathPreconnected_of_preconnected_realization h)).preconnectedSpace,
      fun h ↦ (pathPreconnected_of_homotopyEquiv e
        (pathPreconnected_of_preconnected_realization h)).preconnectedSpace⟩
    | exact e.simplyConnectedSpace_iff
    | exact CWComplexes.asphericalSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.abelianFundamentalGroupSpace_iff_of_homotopyEquiv e
    | exact FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.acyclicSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e
    | exact CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e
    | exact CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv e
    | exact CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e

namespace CoverContraction

/-- The reducer's lower-fibre certificate preserves all weak homotopy coordinates. -/
theorem sameWeakHomotopyCoordinates_of_weaklyDismantles {a b : α} (h : a ⋖ b)
    (hc : ∀ y, a < y → ¬ b ≤ y → WeaklyDismantlesToPoint (Iic y ∪ Iic b)) :
    SameWeakHomotopyCoordinates (WithUpperSet α) (WithUpperSet (CoverContraction h)) :=
  sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations (homotopyEquivOfWeaklyDismantles h hc)

/-- The reducer's upper-fibre certificate preserves all weak homotopy coordinates. -/
theorem sameWeakHomotopyCoordinates_of_weaklyDismantles_upper {a b : α} (h : a ⋖ b)
    (hc : ∀ y, y < b → ¬ y ≤ a → WeaklyDismantlesToPoint (Ici y ∪ Ici a)) :
    SameWeakHomotopyCoordinates (WithUpperSet α) (WithUpperSet (CoverContraction h)) :=
  sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations
    (homotopyEquivOfWeaklyDismantlesUpper h hc)

assert_standard_axioms sameWeakHomotopyCoordinates_of_weaklyDismantles
assert_standard_axioms sameWeakHomotopyCoordinates_of_weaklyDismantles_upper

end CoverContraction

end TopologyByExample.FinitePoset

end

end _Consolidated_001
