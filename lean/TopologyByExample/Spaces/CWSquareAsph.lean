/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareRealization
import TopologyByExample.Spaces.CWSurfaceAsphCover
import TopologyByExample.Theorems.TinyBundle013

/-!
# Asphericity after identifying the two axes

Pass to the double cover which changes sheet between the right target and
the second component of the overlap. Retract to the first lift of the
left cylinder by swapping the axes on the other sheet. For the right
cylinder use the two coordinate projections. These retractions also detect
loops in each component of the overlap, giving all three injections in
Whitehead's union theorem.

The argument with lifts adapts the double-cover method of `CWSurfaceAsph`.
The proof of injectivity for the retract adapts `CWSeam`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWSquare

open FinitePoset FinitePoset.DoubleCylinder FinitePoset.Pi1Cert.Examples
open FinitePoset.HigmanAspherical.FreeSeam AsphericalUnion CWComplexes CWSurface

namespace Detection

private def branch : E → Bool
  | .inl _ => false
  | .inr _ => true

private theorem branch_eq {x y : E} (h : x ≤ y) : branch x = branch y := by
  cases x <;> cases y
  · rfl
  · exact (Sum.not_inl_le_inr h).elim
  · exact (Sum.not_inr_le_inl h).elim
  · rfl

private def change : T → T → Bool
  | right _, mid a => branch a
  | _, _ => false

private def bits : Transition T where
  bit := change
  refl := by rintro (_ | _ | _) <;> rfl
  comp := by
    rintro (x | x | x) (y | y | y) (z | z | z) h k <;>
      try first | exact False.elim h | exact False.elim k | rfl
    · exact Bool.false_xor _
    · exact (Bool.xor_false _).trans (branch_eq k)

private def rightSheet : T → Bool
  | mid a => branch a
  | _ => false

private def toLeft : T → Bool → U f g
  | left x, false => ⟨left x, trivial⟩
  | left x, true => ⟨left x.swap, trivial⟩
  | right x, false => ⟨left (x, b), trivial⟩
  | right x, true => ⟨left (b, x), trivial⟩
  | mid a, false => ⟨mid a, trivial⟩
  | mid a, true => ⟨left (f a).swap, trivial⟩

private def toRight : T → Bool → V f g
  | left x, false => ⟨right x.1, trivial⟩
  | left x, true => ⟨right x.2, trivial⟩
  | right x, false => ⟨right x, trivial⟩
  | right _, true => ⟨right b, trivial⟩
  | mid a, s => if s = branch a then ⟨mid a, trivial⟩ else ⟨right b, trivial⟩

private theorem left_mono (x y : T) (s : Bool) (h : x ≤ y) :
    toLeft x s ≤ toLeft y (Bool.xor s (change x y)) := by
  cases x <;> cases y <;> try exact False.elim h
  · cases s
    · exact h
    · exact And.intro h.2 h.1
  · cases s
    · exact h
    · exact And.intro h.2 h.1
  · cases s
    · exact And.intro h (le_refl b)
    · exact And.intro (le_refl b) h
  · rename_i y
    cases y <;> cases s
    · exact And.intro h (le_refl b)
    · exact And.intro (le_refl b) h
    · exact And.intro h (le_refl b)
    · exact And.intro (le_refl b) h
  · cases s
    · exact h
    · exact And.intro (f.monotone h).2 (f.monotone h).1

private theorem right_mono (x y : T) (s : Bool) (h : x ≤ y) :
    toRight x s ≤ toRight y (Bool.xor s (change x y)) := by
  cases x <;> cases y <;> try exact False.elim h
  · cases s
    · exact h.1
    · exact h.2
  · rename_i y
    cases y <;> cases s
    · exact h.1
    · exact h.2
    · exact h.1
    · exact h.2
  · cases s
    · exact h
    · exact le_refl b
  · rename_i y
    cases y <;> cases s
    · exact h
    · exact le_refl b
    · exact h
    · exact le_refl b
  · rename_i x y
    change toRight (mid x) s ≤ toRight (mid y) (Bool.xor s false)
    simp only [toRight, Bool.xor_false, branch_eq (show x ≤ y from h)]
    split
    · exact h
    · exact le_rfl

private def projectU : C(bits.Cover, U f g) :=
  ⟨fun z ↦ toLeft z.val z.sheet, Topology.IsUpperSet.monotone_iff_continuous.mp (by
    intro x y h
    change toLeft x.val x.sheet ≤ toLeft y.val y.sheet
    rw [← h.2]
    exact left_mono _ _ _ h.1)⟩

private def projectV : C(bits.Cover, V f g) :=
  ⟨fun z ↦ toRight z.val z.sheet, Topology.IsUpperSet.monotone_iff_continuous.mp (by
    intro x y h
    change toRight x.val x.sheet ≤ toRight y.val y.sheet
    rw [← h.2]
    exact right_mono _ _ _ h.1)⟩

private theorem lift_left : Monotone fun x : U f g ↦
    (⟨x.val, false⟩ : bits.Cover) := by
  rintro ⟨x | x | x, hx⟩ ⟨y | y | y, hy⟩ h <;>
    first | exact False.elim hx | exact False.elim hy | exact ⟨h, rfl⟩

private theorem lift_right : Monotone fun x : V f g ↦
    (⟨x.val, rightSheet x.val⟩ : bits.Cover) := by
  rintro ⟨x | x | x, hx⟩ ⟨y | y | y, hy⟩ h <;>
    try first | exact False.elim hx | exact False.elim hy | exact False.elim h | exact ⟨h, rfl⟩
  · exact ⟨h, Bool.false_xor _⟩
  · exact ⟨h, (Bool.xor_false _).trans (branch_eq h)⟩

/-- The first lift of the left cylinder retracts from the double cover. -/
theorem inject_left : PiOneInjective (U f g) := by
  refine bits.detect (fun _ ↦ false) lift_left (fun _ ↦ ()) (IsLocallyConstant.const _)
    (fun _ ↦ projectU) ?_
  rintro ⟨x | x | x, h⟩ <;> first | rfl | exact False.elim h

/-- The right cylinder lifts across the two sheets using the branch index. -/
theorem inject_right : PiOneInjective (V f g) := by
  refine bits.detect (fun x ↦ rightSheet x.val) lift_right (fun _ ↦ ())
    (IsLocallyConstant.const _) (fun _ ↦ projectV) ?_
  rintro ⟨x | x | x, h⟩
  · exact False.elim h
  · rfl
  · change toRight (mid x) (branch x) = _
    simp only [toRight, ite_true]

private theorem locally_constant : IsLocallyConstant branch := by
  intro s
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  intro x y h hx
  exact show branch y ∈ s from branch_eq h ▸ (show branch x ∈ s from hx)

private def copy : Bool → B →o E
  | false => ⟨Sum.inl, Sum.inl_mono⟩
  | true => ⟨Sum.inr, Sum.inr_mono⟩

/-- Each component of the overlap maps identically to the right target. -/
theorem inject_overlap : PiOneInjective (U f g ∩ V f g) := by
  let e := homeomorphOfOrderIso (overlap f g)
  let π := (second f g).equiv.toFun.comp projectV
  refine bits.detect (fun x ↦ rightSheet x.val) ?_ (branch ∘ e.symm)
    (locally_constant.comp_continuous e.symm.continuous)
    (fun i ↦ e.toContinuousMap.comp ((continuousMap (copy i)).comp π)) ?_
  · intro x y h
    exact @lift_right ⟨x.val, x.property.2⟩ ⟨y.val, y.property.2⟩ h
  · rintro ⟨x | x | (x | x), h⟩
    · exact False.elim h.2
    · exact False.elim h.1
    · rfl
    · rfl

end Detection

/-- The cylinders and both components of their overlap are aspherical. -/
theorem asphericalT : AsphericalSpace T := by
  have h := CWHigmanDouble.modelAspherical
  have hE : AsphericalSpace E := sum_aspherical_iff.mpr ⟨h, h⟩
  have hP : AsphericalSpace (B × B) := prod_aspherical_iff.mpr ⟨h, h⟩
  have := (asphericalSpace_iff_of_homotopyEquiv (first f g).equiv).mpr hP
  have := (asphericalSpace_iff_of_homotopyEquiv (second f g).equiv).mpr h
  let e := homeomorphOfOrderIso (overlap f g)
  have := (asphericalSpace_iff_of_homotopyEquiv e.symm.toHomotopyEquiv).mpr hE
  exact asphericalSpace_finite (open_left _ _) (open_right _ _) (cover _ _)
    Detection.inject_left Detection.inject_right Detection.inject_overlap

open CategoryTheory in
/-- The stable circle induces an injection since it is a retract. -/
theorem stable_pi1_injective (x : circle4Code.Space) :
    Function.Injective (FundamentalGroup.map (continuousMap stable) x) := by
  let i := continuousMap stable
  let r := continuousMap proj
  have ri : r.comp i = ContinuousMap.id _ := ContinuousMap.ext proj_stable
  have hc : (FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map r) =
      𝟭 (FundamentalGroupoid circle4Code.Space) := by
    rw [← FundamentalGroupoid.map_comp, ri, FundamentalGroupoid.map_id]
  have hf : (FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map r).Faithful :=
    hc.symm ▸ inferInstanceAs (𝟭 (FundamentalGroupoid circle4Code.Space)).Faithful
  intro u v huv
  have he := congrArg (FundamentalGroup.map r (i x)) huv
  exact CategoryTheory.End.ext (hf.map_injective (congrArg CategoryTheory.End.asHom he))

/-- The final double cylinder is aspherical by the two attaching injections. -/
theorem modelAspherical : AsphericalSpace D := by
  have := asphericalT
  have : PathConnectedSpace circle4Code.Space := circle4_pathConnectedSpace
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  let x := Classical.arbitrary circle4Code.Space
  exact DoubleCylinder.aspherical stable attachment x (stable_pi1_injective x)
    (attachment_injective x)

/-- The order complex has the higher homotopy groups of its finite order. -/
theorem asph : AsphericalSpace Space :=
  (comparison.asphericalSpace_iff.trans upper.asphericalSpace_iff).mpr modelAspherical

end TopologyByExample.CWSquare
