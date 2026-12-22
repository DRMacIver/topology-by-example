/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastHigmanCross
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01

/-!
# An open circle with a free involution in a model of the Higman square

Include the four-point circle in one factor and its half-turn in the other.
The opposite mapping cylinder makes this circle open. The factor exchange
extends by the half-turn, and projection onto the first factor detects the
fundamental group of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.FinitePoset.HigmanAspherical.FreeSeam

open Pi1Cert.Examples OrderCylinder FastCap AsphericalUnion Wedge Wedge.IsOpenWedge

/-- Include the four-point circle in the six-point circle. -/
@[expose] def inc (x : circle4Code.Space) : circle6Code.Space :=
  ⟨if x.val < 2 then x.val else x.val + 2,
    (show ∀ i : circle4Code.Space, (if i.val < 2 then i.val else i.val + 2) < circle6Code.n
      by decide +kernel) x⟩

private def back (x : circle6Code.Space) : circle4Code.Space :=
  ⟨if x.val < 2 then x.val else x.val - 2,
    (show ∀ i : circle6Code.Space, (if i.val < 2 then i.val else i.val - 2) < circle4Code.n
      by decide +kernel) x⟩

private def flip (x : circle4Code.Space) : circle4Code.Space :=
  ⟨x.val ^^^ 1, (show ∀ i : circle4Code.Space, i.val ^^^ 1 < circle4Code.n by decide +kernel) x⟩

theorem inc_mono : Monotone inc := by unfold Monotone; decide +kernel
private theorem back_mono : Monotone back := by unfold Monotone; decide +kernel
private theorem back_inc : ∀ x, back (inc x) = x := by decide +kernel
private theorem flip_mono : Monotone flip := by unfold Monotone; decide +kernel
private theorem twice : ∀ x, flip (flip x) = x := by decide +kernel
private theorem free : ∀ x, flip x ≠ x := by decide +kernel

/-- A four-point attaching circle in the acyclic model. -/
@[expose] def attachment : circle4Code.Space →o hopCode.Space where
  toFun x := seam (inc x)
  monotone' := seam.monotone.comp inc_mono

open CategoryTheory in
theorem attachment_injective (x : circle4Code.Space) :
    Function.Injective (FundamentalGroup.map
      (⟨attachment, IsUpperSet.monotone_iff_continuous.mp attachment.monotone⟩ :
        C(circle4Code.Space, hopCode.Space)) x) := by
  let i : C(circle4Code.Space, circle6Code.Space) :=
    ⟨inc, IsUpperSet.monotone_iff_continuous.mp inc_mono⟩
  let r : C(circle6Code.Space, circle4Code.Space) :=
    ⟨back, IsUpperSet.monotone_iff_continuous.mp back_mono⟩
  have ri : r.comp i = ContinuousMap.id _ := ContinuousMap.ext back_inc
  have h : Function.Injective (FundamentalGroup.map i x) := by
    intro u v huv
    have he := congrArg (FundamentalGroup.map r (i x)) huv
    have hc : (FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map r) =
        𝟭 (FundamentalGroupoid circle4Code.Space) := by
      rw [← FundamentalGroupoid.map_comp, ri, FundamentalGroupoid.map_id]
    have hf : (FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map r).Faithful :=
      hc.symm ▸ inferInstanceAs (𝟭 (FundamentalGroupoid circle4Code.Space)).Faithful
    exact CategoryTheory.End.ext (hf.map_injective (congrArg CategoryTheory.End.asHom he))
  intro u v he
  apply h
  apply seam_map_injective (i x)
  have comp (p : FundamentalGroup circle4Code.Space x) :
      FundamentalGroup.map (embMap seam) (i x) (FundamentalGroup.map i x p) =
        FundamentalGroup.map (⟨attachment, IsUpperSet.monotone_iff_continuous.mp
          attachment.monotone⟩ : C(circle4Code.Space, hopCode.Space)) x p := by
    obtain ⟨q⟩ := p
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  rwa [comp, comp]

/-- The twisted diagonal, with the two orders reversed. -/
def diag : circle4Code.Spaceᵒᵈ →o (hopCode.Space × hopCode.Space)ᵒᵈ where
  toFun x := OrderDual.toDual (seam (inc x), seam (inc (flip x)))
  monotone' _ _ h := ⟨seam.monotone (inc_mono h), seam.monotone (inc_mono (flip_mono h))⟩

/-- The square with its extra open circle. -/
@[expose] def Model := (OrderCylinder diag)ᵒᵈ

instance : PartialOrder Model := inferInstanceAs (PartialOrder (OrderCylinder diag)ᵒᵈ)
instance : Finite Model := inferInstanceAs (Finite (OrderCylinder diag)ᵒᵈ)
instance : TopologicalSpace Model := Topology.upperSet _
instance : Topology.IsUpperSet Model := ⟨rfl⟩

/-- The added circle. -/
@[expose] def rim : circle4Code.Space ↪o Model where
  toFun x := left diag x
  inj' := fun _ _ h ↦ Sum.inl.inj h
  map_rel_iff' := Iff.rfl

/-- Collapse the added circle onto the twisted diagonal. -/
@[expose] def project : ComparableRetraction Model (hopCode.Space × hopCode.Space) where
  r x := retract diag x
  i y := right diag y
  mr := fun _ _ h ↦ (retract diag).monotone h
  mi := fun _ _ h ↦ h
  fix _ := rfl
  comparable := Or.inl (le_right_retract diag)

private theorem casesModel {P : Model → Prop} (a : ∀ x, P (rim x))
    (b : ∀ y, P (project.i y)) (x : Model) : P x :=
  OrderCylinder.casesOn diag (motive := fun z ↦ P z) x a b

instance : DecidableLE Model := fun x y ↦ by
  change circle4Code.Space ⊕ (hopCode.Space × hopCode.Space) at x y
  cases x with
  | inl x =>
    cases y with
    | inl y => exact inferInstanceAs (Decidable (x ≤ y))
    | inr _ => exact isFalse id
  | inr x =>
    cases y with
    | inl y =>
      let u := OrderDual.ofDual (diag (OrderDual.toDual y))
      exact inferInstanceAs (Decidable (x.1 ≤ u.1 ∧ x.2 ≤ u.2))
    | inr y => exact inferInstanceAs (Decidable (x.1 ≤ y.1 ∧ x.2 ≤ y.2))

/-- Only the left summand belongs to the added circle. -/
instance onRim : DecidablePred (· ∈ range rim) := fun x ↦ by
  change circle4Code.Space ⊕ (hopCode.Space × hopCode.Space) at x
  cases x with
  | inl x => exact isTrue ⟨x, rfl⟩
  | inr y =>
    exact isFalse (by
      rintro ⟨x, h⟩
      exact Sum.inl_ne_inr h)

theorem rim_open : IsOpen (range rim) := by
  apply IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro _ y h ⟨x, rfl⟩
  revert h
  exact casesModel (P := fun y ↦ rim x ≤ y → y ∈ range rim)
    (fun z _ ↦ mem_range_self z) (fun _ h ↦ h.elim) y

private def turn (x : Model) : Model :=
  OrderCylinder.casesOn diag (motive := fun _ ↦ Model) x (fun i ↦ rim (flip i))
    (fun z ↦ project.i (OrderDual.ofDual z).swap)

private theorem turn_twice (x : Model) : turn (turn x) = x := by
  apply casesModel (P := fun z ↦ turn (turn z) = z) _ _ x
  · exact fun i ↦ congrArg rim (twice i)
  · exact fun _ ↦ rfl

private theorem turn_mono : Monotone turn := by
  intro x y
  revert y
  apply casesModel (P := fun x ↦ ∀ y, x ≤ y → turn x ≤ turn y) _ _ x
  · intro i
    apply casesModel
    · exact fun j h ↦ flip_mono (show i ≤ j from h)
    · exact fun _ h ↦ h.elim
  · intro p
    apply casesModel
    · intro j h
      change p.2 ≤ seam (inc (flip j)) ∧ p.1 ≤ seam (inc (flip (flip j)))
      rw [twice]
      exact ⟨h.2, h.1⟩
    · exact fun _ h ↦ ⟨h.2, h.1⟩

/-- Exchange the factors and rotate the new circle. -/
def exchange : Equiv.Perm Model := ⟨turn, turn, turn_twice, turn_twice⟩

theorem exchange_order : PreservesOrder exchange := by
  intro x y
  refine ⟨fun h ↦ ?_, fun h ↦ turn_mono h⟩
  simpa only [turn_twice] using turn_mono (show turn x ≤ turn y from h)

theorem exchange_twice (x : Model) : exchange (exchange x) = x := turn_twice x

theorem exchange_rim {x : Model} (h : x ∈ range rim) :
    exchange x ∈ range rim ∧ exchange x ≠ x := by
  obtain ⟨i, rfl⟩ := h
  exact ⟨⟨flip i, rfl⟩, fun he ↦ free i (rim.injective he)⟩

theorem rim_injective : PiOneInjective (range rim) := by
  let p : C(Model, hopCode.Space) := ContinuousMap.fst.comp project.equiv.toFun
  have mem (x : range rim) : p x ∈ range seam := by
    obtain ⟨_, i, rfl⟩ := x
    exact ⟨inc i, rfl⟩
  let f : C(range rim, range seam) := ⟨fun x ↦ ⟨p x, mem x⟩,
    (p.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let g : C(range seam, range rim) := (homeomorphOfOrderIso rim.orderIso).toContinuousMap.comp
    ((⟨back, IsUpperSet.monotone_iff_continuous.mp back_mono⟩ :
      C(circle6Code.Space, circle4Code.Space)).comp
      (homeomorphOfOrderIso seam.orderIso).symm.toContinuousMap)
  have gf : ∀ t, g (f t) = t := by
    rintro ⟨_, i, rfl⟩
    change rim.orderIso (back (seam.orderIso.symm (seam.orderIso (inc i)))) = rim.orderIso i
    rw [OrderIso.symm_apply_apply, back_inc]
  intro z u v h
  apply homotopic_of_mapGenLoop_homotopic f g gf
  exact seam_injective (f z) _ _ (mapGenLoop_homotopic p h)

assert_standard_axioms rim_injective
assert_standard_axioms exchange_order

end TopologyByExample.FinitePoset.HigmanAspherical.FreeSeam
