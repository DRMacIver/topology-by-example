/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomotopyExamples
import all TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Spaces.RigidBouquetPlane
import all TopologyByExample.Spaces.RigidBouquetPlane
public import TopologyByExample.Theorems.BinaryHomotopy
public import TopologyByExample.Theorems.BinaryHomology
import all TopologyByExample.Theorems.BinaryHomology
import all TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Rigid extensions and fundamental groups of shrinking bouquets

Several separable Hausdorff spaces with prescribed homotopy obstructions are
simultaneously retracts of a rigid space. In the shrinking bouquet of finite
circles we detect non-finite generation by characters of order two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Function
noncomputable section

namespace TopologyByExample

/-- Fundamental groups of a retract are quotients of corresponding fundamental groups. -/
theorem fgFundamentalGroup_of_retract {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (i : C(X, Y)) (r : C(Y, X))
    (h : LeftInverse r i) [hY : FinitelyGeneratedFundamentalGroupSpace Y] :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := hY.out (i x)
  exact Group.fg_of_surjective (fundamental_leftInverse i r h x).surjective

section Homology

universe w

variable {X Y : Type w} [TopologicalSpace X] [TopologicalSpace Y] (i : C(X, Y)) (r : C(Y, X))
  (h : LeftInverse r i)

include h

/-- Retractions induce split surjections on integral homology groups in every degree. -/
theorem fgHomology_of_retract (hf : FinitelyGeneratedHomologySpace Y) :
    FinitelyGeneratedHomologySpace X := CWComplexes.retract_fg i r h hf

/-- Torsion-freeness of integral homology passes to retracts. -/
theorem torsionFreeHomology_of_retract (ht : TorsionFreeHomologySpace Y) :
    TorsionFreeHomologySpace X := CWComplexes.retract_tf i r h ht

/-- Vanishing of the first integral homology group passes to retracts. -/
theorem trivialFirstHomology_of_retract (ht : TrivialFirstHomologySpace Y) :
    TrivialFirstHomologySpace X := CWComplexes.retract_trivial i r h ht

end Homology

namespace RigidHomotopyExtension

/-- The four summands providing the sequence and homotopy obstructions. -/
abbrev Base := SequentialFan ⊕ HawaiianEarring ⊕ IntegerPuncturedPlane.Space ⊕ RealProjectivePlane

private theorem separable : SeparableSpace Base := by
  have : SecondCountableTopology RealProjectivePlane :=
    RealProjectivePlane.isClosedEmbedding_proj.isEmbedding.secondCountableTopology
  infer_instance

private theorem hausdorff : T2Space Base := by
  have := RealProjectivePlane.t2Space
  infer_instance

attribute [local instance] separable hausdorff

/-- The rigid extension of the sum of the fan, earring, punctured plane and projective plane. -/
def Space := RigidRetraction.Space Base

instance : TopologicalSpace Space := by
  letI : SecondCountableTopology RealProjectivePlane :=
    RealProjectivePlane.isClosedEmbedding_proj.isEmbedding.secondCountableTopology
  exact RigidRetraction.instTopologicalSpaceSpace (X := Base)

instance : Nonempty Space := inferInstanceAs (Nonempty (RigidRetraction.Space Base))

private def includeSum : C(Base, Space) :=
  ⟨RigidRetraction.includeBase, RigidRetraction.continuous_includeBase⟩

private def retractSum : C(Space, Base) :=
  ⟨RigidRetraction.retract, RigidRetraction.continuous_retract⟩

private theorem split : LeftInverse retractSum includeSum := RigidRetraction.leftInverse

/-- The chain lengths and the density of their attachment points force rigidity. -/
theorem rigid : RigidSpace Space := RigidRetraction.rigid (X := Base)

/-- The maxima of the added chains give a countable π-base. -/
theorem countablePiWeight : CountablePiWeight Space :=
  RigidRetraction.countablePiWeight (X := Base)

/-- Each chain point specialises to the attachment point. -/
theorem not_t1 : ¬T1Space Space := RigidRetraction.not_t1Space (X := Base)

/-- An embedded sequential fan precludes α₄. -/
theorem not_alphaFour : ¬Alpha.Space .four Space := by
  intro h
  have hi : IsEmbedding includeSum :=
    (RigidRetraction.isClosedEmbedding_includeBase (X := Base)).isEmbedding
  exact Alpha.sequentialFan (Alpha.of_embedding (hi.comp IsEmbedding.inl))

/-- The Hawaiian earring is a retract. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Space := by
  intro h
  have hs := h.of_retract includeSum retractSum split
  exact HomotopyMore.earring (LocalHomotopy.sum_semiSimple_iff.mp
    (LocalHomotopy.sum_semiSimple_iff.mp hs).2).1

open CWComplexes

/-- A fundamental group of the integer-punctured plane is a quotient of one here. -/
theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have hs := fgFundamentalGroup_of_retract includeSum retractSum split
  exact IntegerPuncturedPlane.not_fg (sum_finitelyGeneratedFundamentalGroup_iff.mp
    (sum_finitelyGeneratedFundamentalGroup_iff.mp
      (sum_finitelyGeneratedFundamentalGroup_iff.mp hs).2).2).1

/-- The punctured plane supplies infinitely generated first homology. -/
theorem not_fgHomology : ¬FinitelyGeneratedHomologySpace Space := by
  intro h
  have hs := fgHomology_of_retract includeSum retractSum split h
  exact IntegerPuncturedPlane.not_fgHomology (sum_finitelyGeneratedHomology_iff.mp
    (sum_finitelyGeneratedHomology_iff.mp (sum_finitelyGeneratedHomology_iff.mp hs).2).2).1

/-- The projective plane supplies torsion in integral homology. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space := by
  intro h
  have hs := torsionFreeHomology_of_retract includeSum retractSum split h
  exact CWManifolds.realProjectivePlane_not_torsionFreeHomology (sum_torsionFreeHomology_iff.mp
    (sum_torsionFreeHomology_iff.mp (sum_torsionFreeHomology_iff.mp hs).2).2).2

/-- The projective plane supplies nonzero first homology. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space := by
  intro h
  have hs := trivialFirstHomology_of_retract includeSum retractSum split h
  exact CWManifolds.realProjectivePlane_not_trivialFirstHomology (sum_trivialFirstHomology_iff.mp
    (sum_trivialFirstHomology_iff.mp (sum_trivialFirstHomology_iff.mp hs).2).2).2

end RigidHomotopyExtension


namespace FiniteCircleEarring

open Space TwoTops

private theorem finite_homs {M H : Type*} [Group M] [Group H] [Finite H] [Group.FG M] :
    Finite (M →* H) := by
  obtain ⟨S, hs, hf⟩ := Group.fg_iff.mp (inferInstance : Group.FG M)
  have := hf.to_subtype
  exact Finite.of_injective (fun f : M →* H ↦ fun x : S ↦ f x)
    (fun _ _ h ↦ MonoidHom.eq_of_eqOn_dense hs fun x hx ↦ congrFun h ⟨x, hx⟩)

private abbrev base : TwoTops G := TwoTops.lower 1

private def insertCircle (n : ℕ) : C(TwoTops G, Space) := ⟨branch n, continuous_branch n⟩

private def projectCircle (n : ℕ) : C(Space, TwoTops G) := ⟨collapse n, continuous_collapse n⟩

private theorem at_base (n : ℕ) : insertCircle n base = hub := by
  simp [insertCircle, branch, base]

private def push (n : ℕ) : FundamentalGroup (TwoTops G) base →* FundamentalGroup Space hub :=
  FundamentalGroup.mapOfEq (insertCircle n) (at_base n)

private theorem collapse_hub (n : ℕ) : projectCircle n hub = base := rfl

private def pull (n : ℕ) : FundamentalGroup Space hub →* FundamentalGroup (TwoTops G) base :=
  FundamentalGroup.mapOfEq (projectCircle n) (collapse_hub n)

private theorem pull_push (n : ℕ) (x : FundamentalGroup (TwoTops G) base) :
    pull n (push n x) = x := by
  unfold pull push
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases x with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (retract n (γ t)).symm) rfl⟩

private theorem pull_other {m n : ℕ} (hmn : m ≠ n) (x : FundamentalGroup (TwoTops G) base) :
    pull m (push n x) = 1 := by
  have he (v : TwoTops G) : collapse m (branch n v) = base := by
    cases v with
    | a | b => simp [branch, collapse, hmn.symm, base]
    | lower i =>
      simp only [branch]
      split <;> simp [collapse, hmn.symm, base]
  unfold pull push
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases x with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  change _ = (CategoryTheory.End.of ⟦Path.refl base⟧ : FundamentalGroup (TwoTops G) base)
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl (Path.refl base)).cast (by ext t; exact (he (γ t)).symm) rfl⟩

/-- The retractions give infinitely many characters to the group of order two. -/
theorem infinite_characters : Infinite (FundamentalGroup Space hub →* Multiplicative (ZMod 2)) := by
  have : PathPreconnectedSpace (TwoTops G) := TwoTops.pathConnected
  have : PathConnectedSpace (TwoTops G) := PathPreconnectedSpace.pathConnectedSpace
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected
    (X := TwoTops G) (x₀ := base) (x₁ := a)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := G)
  let χ := f.comp e.toMonoidHom
  obtain ⟨x, hx⟩ := (show Surjective χ from hf.comp e.surjective) other
  refine Infinite.of_injective (fun n : ℕ ↦ χ.comp (pull n)) fun n m h ↦ ?_
  by_contra hne
  have he : χ (pull n (push n x)) = χ (pull m (push n x)) :=
    DFunLike.congr_fun h (push n x)
  rw [pull_push, pull_other (Ne.symm hne), map_one, hx] at he
  exact other_ne he

/-- Characters of a finitely generated fundamental group into a finite group would be finite. -/
theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := h.out hub
  have := infinite_characters
  exact (not_finite_iff_infinite.mpr this) finite_homs

private theorem abelianization_infinite :
    Infinite (Group.Abelianization (FundamentalGroup Space hub) →* G) := by
  have := infinite_characters
  refine Infinite.of_injective (fun f : FundamentalGroup Space hub →* G ↦
    Group.Abelianization.lift f) fun f g h ↦ ?_
  apply MonoidHom.ext
  intro x
  simpa only [Group.Abelianization.lift_apply_of] using
    DFunLike.congr_fun h (Group.Abelianization.of x)

/-- The first integral homology group cannot be finitely generated. -/
theorem not_fgHomology : ¬FinitelyGeneratedHomologySpace Space := by
  intro h
  have hfg := h.fg 1
  have heq : (SingularHomology ℤ Space 1).isModule =
      AddCommGroup.toIntModule _ := Subsingleton.elim _ _
  rw [heq] at hfg
  have := AddGroup.fg_iff_mul_fg.mp (Module.Finite.iff_addGroup_fg.mp hfg)
  have : PathPreconnectedSpace Space := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  have : Group.FG (Group.Abelianization (FundamentalGroup Space hub)) :=
    Group.fg_of_surjective (f := (hurewiczH1 hub).symm.toMonoidHom)
      (hurewiczH1 hub).symm.surjective
  exact (not_finite_iff_infinite.mpr abelianization_infinite) finite_homs

/-- A nonzero character factors through first integral homology. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space := by
  intro h
  have : PathPreconnectedSpace Space := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  have := h.out
  have : Subsingleton (Group.Abelianization (FundamentalGroup Space hub)) :=
    (hurewiczH1 hub).injective.subsingleton
  exact (not_finite_iff_infinite.mpr abelianization_infinite) finite_homs

end FiniteCircleEarring

end TopologyByExample
