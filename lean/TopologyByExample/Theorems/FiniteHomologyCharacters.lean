/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThreeColourGraph
public import TopologyByExample.Spaces.EventualSigns
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Spaces.LeafBundle013
import TopologyByExample.Theorems.WedgePathComponents
import all TopologyByExample.Theorems.HighLeverageImplications

/-!
# Characters and first homology

Infinitely many characters with values in a fixed finite abelian group obstruct finite
generation of first homology, even if the ambient space has other path components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If the first homology of a space is finitely generated, each fundamental
group admits only finitely many characters in any fixed finite abelian group. -/
theorem finite_characters_of_fg_firstHomology (x : X) (A : Type*) [CommGroup A] [Finite A]
    [Module.Finite ℤ (SingularHomology ℤ X 1)] : Finite (FundamentalGroup X x →* A) := by
  let H := SingularHomology ℤ (pathComponent x) 1
  have hf : Module.Finite ℤ H := Module.Finite.of_injective
    (singularHomologyMap ℤ (HighLeverage.pathComponentIncl x) 1).hom
    (injective_component_homology x 1)
  rw [Subsingleton.elim H.isModule (AddCommGroup.toIntModule H)] at hf
  have hg : Group.FG (Multiplicative H) :=
    AddGroup.fg_iff_mul_fg.mp (Module.Finite.iff_addGroup_fg.mp hf)
  obtain ⟨I, hi, p, hp⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp hg
  let e := HighLeverage.hurewiczH1At x
  let q := e.symm.toMonoidHom.comp p
  refine Finite.of_injective (fun χ : FundamentalGroup X x →* A ↦
    fun i ↦ Group.Abelianization.lift χ (q (FreeGroup.of i))) ?_
  intro χ ψ h
  have he : (Group.Abelianization.lift χ).comp q = (Group.Abelianization.lift ψ).comp q :=
    FreeGroup.ext_hom _ _ (congrFun h)
  ext g
  obtain ⟨w, hw⟩ := (e.symm.surjective.comp hp) (Group.Abelianization.of g)
  change q w = _ at hw
  simpa only [MonoidHom.comp_apply, hw, Group.Abelianization.lift_apply_of] using
    DFunLike.congr_fun he w

namespace ThreeColourGraph

/-- The mod-two characters at the common limit obstruct finite generation in degree one. -/
theorem not_fg_firstHomology : ¬Module.Finite ℤ (SingularHomology ℤ Space 1) := by
  intro h
  have := characters
  have := finite_characters_of_fg_firstHomology Space.limit (Multiplicative (ZMod 2))
  exact not_finite (FundamentalGroup Space Space.limit →* Multiplicative (ZMod 2))

/-- The three-colour graph does not have finitely generated total homology. -/
theorem not_finitelyGeneratedHomology : ¬FinitelyGeneratedHomologySpace Space :=
  fun h ↦ not_fg_firstHomology (h.fg 1)

/-- Its first homology is nonzero. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space := by
  intro h
  have := h.out
  exact not_fg_firstHomology inferInstance

end ThreeColourGraph

namespace EventualSigns

/-- The sign group is abelian. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.1

/-- The sign character survives in first homology. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.1

end EventualSigns

end TopologyByExample
