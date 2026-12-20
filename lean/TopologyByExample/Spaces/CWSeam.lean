/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanAspherical
public import TopologyByExample.Spaces.HigmanDismantling
public import TopologyByExample.Spaces.CWSeamAmalgam
public import TopologyByExample.Spaces.CWSeamBase

/-!
# Double mapping cylinders with an attaching circle in the Higman order

Collapsing the cylinders restricts on the common domain to the two order maps.
Injectivity on fundamental groups therefore passes from the order maps to
the two inclusions, so gluing aspherical pieces gives an aspherical space.

For the opposite Higman order, take the six-point circle between the first
two blocks. Its holonomy factors through two injections into amalgamated
products. A four-point circle retracts from this circle, giving an attaching
map that is injective on fundamental groups.

These proofs are adapted from `FiniteT0FastCylinderGlue`,
`FiniteT0FastHigmanCross` and `FiniteT0FastFreeSeam`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open Function AsphericalUnion CWComplexes

private theorem via_homeo {A B D T : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace D] [TopologicalSpace T] (e : A ≃ₜ B) (i : C(B, D)) (p : C(D, T))
    (a : A) (h : Injective (FundamentalGroup.map (p.comp (i.comp e.toContinuousMap)) a)) :
    Injective (FundamentalGroup.map i (e a)) := by
  let m := Homeomorph.fundamentalGroupMulEquiv e a
  have comp (x : FundamentalGroup A a) :
      FundamentalGroup.map (p.comp (i.comp e.toContinuousMap)) a x =
        FundamentalGroup.map p (i (e a)) (FundamentalGroup.map i (e a) (m x)) := by
    change _ = FundamentalGroup.map p _ (FundamentalGroup.map i _
      (FundamentalGroup.mapOfEq e.toContinuousMap (rfl : e.toContinuousMap a = e a) x))
    rw [FundamentalGroup.mapOfEq_apply]
    obtain ⟨q⟩ := x
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  intro x y he
  obtain ⟨u, rfl⟩ := m.surjective x
  obtain ⟨v, rfl⟩ := m.surjective y
  exact congrArg m (h (by rw [comp, comp, he]))

variable {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace A] [Topology.IsUpperSet A]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]

variable (f : A →o X) (g : A →o Y)

/-- Asphericity of a double mapping cylinder with π₁-injective attaching maps. -/
theorem aspherical [Finite A] [Finite X] [Finite Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] [PathConnectedSpace A]
    [AsphericalSpace X] [AsphericalSpace Y] [AsphericalSpace A] (a : A)
    (hf : Injective (FundamentalGroup.map (continuousMap f) a))
    (hg : Injective (FundamentalGroup.map (continuousMap g) a)) :
    AsphericalSpace (DoubleCylinder f g) := by
  let e := homeomorphOfOrderIso (overlap f g)
  have := t0Space_of_isUpperSet (α := DoubleCylinder f g)
  have := connected f g
  have := pathConnectedSpace_of_homotopyEquiv (first f g).equiv
  have := pathConnectedSpace_of_homotopyEquiv (second f g).equiv
  have := pathConnectedSpace_of_homotopyEquiv e.symm.toHomotopyEquiv
  have := (asphericalSpace_iff_of_homotopyEquiv (first f g).equiv).mpr inferInstance
  have := (asphericalSpace_iff_of_homotopyEquiv (second f g).equiv).mpr inferInstance
  have := (asphericalSpace_iff_of_homotopyEquiv e.symm.toHomotopyEquiv).mpr inferInstance
  refine aspherical_of_overlap (open_left f g) (open_right f g) (cover f g) (e a) ?_ ?_
  · exact via_homeo e _ (first f g).equiv.toFun a hf
  · exact via_homeo e _ (second f g).equiv.toFun a hg

end TopologyByExample.FinitePoset.DoubleCylinder

open Function

namespace TopologyByExample.FinitePoset.HigmanAspherical

open AsphericalUnion EdgePath GroupTheory GroupTheory.HigmanGroup

/-- The attaching circle of the first pair of blocks, in the full model. -/
def seam : circle6Code.Space ↪o hopCode.Space := circleXAEmb.trans (xaHop false)

private theorem seam_label :
    ∃ ψ : Multiplicative ℤ →* HigmanModel, Injective ψ ∧
      pullLabel seam hopLabel = mapLabel ψ circle6Label := by
  let i := Monoid.PushoutI.of (φ := higmanφ) false
  refine ⟨i.comp xaGlue.ψ,
    (Monoid.PushoutI.of_injective higmanφ_injective false).comp xaGlue.ψ_injective, ?_⟩
  change pullLabel circleXAEmb (pullLabel (xaHop false) hopLabel) = _
  rw [pullLabel_xaHop]
  change mapLabel i (pullLabel circleXAEmb xaLabel) = _
  rw [pullLabel_circleXA]
  rfl

/-- The common circle is a π₁-injective subspace of the full model. -/
theorem seam_injective : PiOneInjective (Set.range seam) := by
  obtain ⟨ψ, hi, he⟩ := seam_label
  exact piOneInjective_range isCocycle_hopLabel seam isCocycle_circle6Label
    bijective_circle6 ψ hi he

/-- The inclusion of the common circle induces an injection on fundamental groups. -/
theorem seam_map_injective (x : circle6Code.Space) :
    Injective (FundamentalGroup.map (embMap seam) x) := by
  obtain ⟨ψ, hi, he⟩ := seam_label
  have h : Injective (loopHom (holonomy (isCocycle_pullLabel seam isCocycle_hopLabel)) x) := by
    rw [holonomy_congr he _ (isCocycle_mapLabel ψ isCocycle_circle6Label),
      loopHom_holonomy_mapLabel ψ isCocycle_circle6Label]
    exact hi.comp (bijective_circle6 x).1
  rw [loopHom_holonomy_pullLabel seam isCocycle_hopLabel] at h
  exact fun _ _ e ↦ h (congrArg (loopHom (holonomy isCocycle_hopLabel) (seam x)) e)

namespace FreeSeam

open Pi1Cert.Examples Topology

/-- Include the four-point circle in the six-point circle. -/
def inc (x : circle4Code.Space) : circle6Code.Space :=
  ⟨if x.val < 2 then x.val else x.val + 2,
    (show ∀ i : circle4Code.Space, (if i.val < 2 then i.val else i.val + 2) < circle6Code.n
      by decide +kernel) x⟩

/-- Retract the six-point circle onto its four-point suborder. -/
def back (x : circle6Code.Space) : circle4Code.Space :=
  ⟨if x.val < 2 then x.val else x.val - 2,
    (show ∀ i : circle6Code.Space, (if i.val < 2 then i.val else i.val - 2) < circle4Code.n
      by decide +kernel) x⟩

/-- The inclusion preserves the order of the four-point circle. -/
theorem inc_mono : Monotone inc := by unfold Monotone; decide +kernel

/-- The retraction preserves the order of the six-point circle. -/
theorem back_mono : Monotone back := by unfold Monotone; decide +kernel

/-- The retraction fixes the embedded four-point circle. -/
theorem back_inc : ∀ x, back (inc x) = x := by decide +kernel

/-- A four-point attaching circle in the acyclic model. -/
def attachment : circle4Code.Space →o hopCode.Space where
  toFun x := seam (inc x)
  monotone' := seam.monotone.comp inc_mono

open CategoryTheory in
/-- The attaching map induces an injection on fundamental groups at every point. -/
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

end FreeSeam

end TopologyByExample.FinitePoset.HigmanAspherical
