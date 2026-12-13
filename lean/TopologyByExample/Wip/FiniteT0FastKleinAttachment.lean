/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastAcyclicCollapse
public import TopologyByExample.Wip.FiniteT0FastKleinCone
public import TopologyByExample.Wip.FiniteT0FastKleinLoops
public import TopologyByExample.Wip.FiniteT0FastPerfectModel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An aspherical rationally acyclic space with nonzero first homology

Attach the Higman model along the vertical circle of the Klein bottle.
Projection onto this circle splits the inclusion. Collapsing the Higman
model gives a small mapping cone whose integral and rational homology
are certified separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.KleinAttachment

open CategoryTheory Pi1Cert.Examples HigmanAspherical HomologyCert.KleinCone CWComplexes

private abbrev K := Cone (axis true)

private def number : K → code.Space
  | left x => ⟨x.val, Nat.lt_trans x.lt (by decide : kleinQuotientCode.n < code.n)⟩
  | right _ => ⟨16, by decide⟩
  | mid a => ⟨17 + a.val, Nat.add_lt_add_left a.lt 17⟩

private theorem reflects (x y : K) : number x ≤ number y ↔ x ≤ y := by
  cases x <;> cases y <;> simp only [show ∀ a b : K, a ≤ b ↔ rel a b from fun _ _ ↦ Iff.rfl, rel]
    <;> decide +revert +kernel

private def order : K ≃o code.Space := by
  have surj : Function.Surjective number := by
    intro i
    have h : ∀ j : code.Space, (∃ x, number (left x) = j) ∨
        number (right PUnit.unit) = j ∨ ∃ a, number (mid a) = j := by decide +kernel
    rcases h i with ⟨x, hx⟩ | he | ⟨a, ha⟩
    · exact ⟨_, hx⟩
    · exact ⟨_, he⟩
    · exact ⟨_, ha⟩
  have inj : Function.Injective number := fun x y e ↦
    le_antisymm ((reflects x y).mp e.le) ((reflects y x).mp e.ge)
  exact ⟨Equiv.ofBijective number ⟨inj, surj⟩, reflects _ _⟩

/-- The Klein bottle with its vertical generator identified with a Higman generator. -/
abbrev Model := DoubleCylinder (axis true) FreeSeam.attachment

theorem homology : RationallyAcyclicSpace Model ∧ ¬ TrivialFirstHomologySpace Model := by
  have := hop_acyclic
  have := kleinQuotient_pathConnectedSpace
  have := circle4_pathConnectedSpace
  have := connected (axis true) FreeSeam.attachment
  have eq := homeomorphOfOrderIso order
  have hc : RationallyAcyclicSpace K :=
    (Homeomorph.rationallyAcyclicSpace_iff eq).mpr (agrees.rationallyAcyclic.mpr rfl)
  have hq : RationallyAcyclicSpace hopCode.Space := acyclic_rationallyAcyclic
  let f := collapse (axis true) FreeSeam.attachment
  constructor
  · refine ⟨inferInstance, fun n hn ↦ ?_⟩
    have := hc.vanish n hn
    have iso := (McCord.quasiIso_concreteSingularChainMap_iff ℚ f).mp
      (collapse_iso _ _ ℚ hq.vanish) n
    exact ((ConcreteCategory.isIso_iff_bijective _).mp iso).1.subsingleton
  · intro ht
    have iso := (McCord.quasiIso_concreteSingularChainMap_iff ℤ f).mp
      (collapse_iso _ _ ℤ hop_acyclic.vanish) 1
    have := ht.out
    have hk : TrivialFirstHomologySpace K :=
      ⟨((ConcreteCategory.isIso_iff_bijective _).mp iso).2.subsingleton⟩
    exact Bool.false_ne_true (agrees.trivialFirstHomology.mp
      ((Homeomorph.trivialFirstHomologySpace_iff eq).mp hk))

private theorem axis_injective (x : circle4Code.Space) :
    Function.Injective (FundamentalGroup.map (continuousMap (axis true)) x) := by
  let idx (i : kleinQuotientCode.Space) := i.val / 2 % 2 + 2 * (i.val / 8)
  let r (i : kleinQuotientCode.Space) : circle4Code.Space :=
    ⟨idx i, (show ∀ j, idx j < circle4Code.n by decide +kernel) i⟩
  let p : kleinQuotientCode.Space →o circle4Code.Space :=
    ⟨r, by unfold Monotone; decide +kernel⟩
  let i := continuousMap (axis true)
  have hi : (continuousMap p).comp i = ContinuousMap.id _ :=
    ContinuousMap.ext (show ∀ a, p (axis true a) = a by decide +kernel)
  have hc : FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map (continuousMap p) =
      𝟭 (FundamentalGroupoid circle4Code.Space) := by
    rw [← FundamentalGroupoid.map_comp, hi, FundamentalGroupoid.map_id]
  have hf : (FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map (continuousMap p)).Faithful :=
    hc.symm ▸ inferInstanceAs (𝟭 (FundamentalGroupoid circle4Code.Space)).Faithful
  intro u v huv
  have he := congrArg (FundamentalGroup.map (continuousMap p) (i x)) huv
  exact CategoryTheory.End.ext (hf.map_injective (congrArg CategoryTheory.End.asHom he))

theorem model_aspherical : AsphericalSpace Model := by
  have := circle4_pathConnectedSpace
  have := kleinQuotient_pathConnectedSpace
  have := FastKlein.kleinQuotientData.agrees.aspherical.mpr rfl
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  let x := Classical.arbitrary circle4Code.Space
  exact aspherical _ _ x (axis_injective x) (FreeSeam.attachment_injective x)

assert_standard_axioms model_aspherical
assert_standard_axioms homology

end TopologyByExample.FinitePoset.DoubleCylinder.KleinAttachment
