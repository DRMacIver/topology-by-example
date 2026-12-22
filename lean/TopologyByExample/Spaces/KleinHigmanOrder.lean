/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWAcyclicCollapse
public import TopologyByExample.Spaces.KleinOrder
public import TopologyByExample.Spaces.KleinCone
public import TopologyByExample.Spaces.CWSeam

/-!
# An aspherical rationally acyclic space with nonzero first homology

Attach the Higman model along the vertical circle of the Klein bottle.
Projection onto this circle splits the inclusion. Collapsing the Higman
model gives a small mapping cone whose integral and rational homology
are certified separately.

Adapted from `FiniteT0FastKleinAttachment` and `FiniteT0FastKleinLoops`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.KleinAttachment

open CategoryTheory Pi1Cert.Examples HigmanAspherical HomologyCert.KleinCone CWComplexes

/-- The section of the projection of the Klein bottle onto its base circle. -/
@[expose] def axis : circle4Code.Space →o KleinOrder.code.Space :=
  let idx (i : circle4Code.Space) := [0, 2, 8, 10].getD i.val 0
  let p (i : circle4Code.Space) : KleinOrder.code.Space :=
    ⟨idx i, (show ∀ j, idx j < KleinOrder.code.n by decide +kernel) i⟩
  ⟨p, by unfold Monotone; decide +kernel⟩

private abbrev K := Cone axis

private def number : K → code.Space
  | left x => ⟨x.val, Nat.lt_trans x.lt (by decide : KleinOrder.code.n < code.n)⟩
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
abbrev Model := DoubleCylinder axis FreeSeam.attachment

/-- The cone comparison detects torsion in degree one and no positive rational homology. -/
theorem homology : RationallyAcyclicSpace Model ∧ ¬ TrivialFirstHomologySpace Model := by
  have := hop_acyclic
  have := KleinOrder.pathConnected
  have := circle4_pathConnectedSpace
  have := connected axis FreeSeam.attachment
  have eq := homeomorphOfOrderIso order
  have hc : RationallyAcyclicSpace K :=
    (Homeomorph.rationallyAcyclicSpace_iff eq).mpr (agrees.rationallyAcyclic.mpr rfl)
  have hq : RationallyAcyclicSpace hopCode.Space := acyclic_rationallyAcyclic
  let f := collapse axis FreeSeam.attachment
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
    Function.Injective (FundamentalGroup.map (continuousMap axis) x) := by
  let idx (i : KleinOrder.code.Space) := i.val / 2 % 2 + 2 * (i.val / 8)
  let r (i : KleinOrder.code.Space) : circle4Code.Space :=
    ⟨idx i, (show ∀ j, idx j < circle4Code.n by decide +kernel) i⟩
  let p : KleinOrder.code.Space →o circle4Code.Space :=
    ⟨r, by unfold Monotone; decide +kernel⟩
  let i := continuousMap axis
  have hi : (continuousMap p).comp i = ContinuousMap.id _ :=
    ContinuousMap.ext (show ∀ a, p (axis a) = a by decide +kernel)
  have hc : FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map (continuousMap p) =
      𝟭 (FundamentalGroupoid circle4Code.Space) := by
    rw [← FundamentalGroupoid.map_comp, hi, FundamentalGroupoid.map_id]
  have hf : (FundamentalGroupoid.map i ⋙ FundamentalGroupoid.map (continuousMap p)).Faithful :=
    hc.symm ▸ inferInstanceAs (𝟭 (FundamentalGroupoid circle4Code.Space)).Faithful
  intro u v huv
  have he := congrArg (FundamentalGroup.map (continuousMap p) (i x)) huv
  exact CategoryTheory.End.ext (hf.map_injective (congrArg CategoryTheory.End.asHom he))

/-- The two path connected targets are joined by the common circle. -/
theorem model_connected : PathConnectedSpace Model := by
  have := KleinOrder.pathConnected
  have := circle4_pathConnectedSpace
  exact connected _ _

/-- The two circle maps inject on the fundamental group. -/
theorem model_aspherical : AsphericalSpace Model := by
  have := circle4_pathConnectedSpace
  have := KleinOrder.pathConnected
  have := KleinOrder.asph
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  let x := Classical.arbitrary circle4Code.Space
  exact aspherical _ _ x (axis_injective x) (FreeSeam.attachment_injective x)


end TopologyByExample.FinitePoset.DoubleCylinder.KleinAttachment
