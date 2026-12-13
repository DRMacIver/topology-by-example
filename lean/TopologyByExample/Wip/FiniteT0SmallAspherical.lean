/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SeifertAspherical
public import TopologyByExample.Wip.FiniteT0SmallBundle
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionTorus
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Homotopy coordinates of the Seifert order and asphericity of the gluing

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders

open CWComplexes

theorem Seifert.joined_aspherical : AsphericalSpace Joined :=
  Bundle.joined_of_sphere Seifert.sphere_aspherical

theorem Seifert.homotopy (h : (⟨false, false, true, true⟩ : HomologyValues).Agrees sphere.Space) :
    (⟨false, true, false, false, true, false, false, true, true⟩ :
      HomotopyValues).Agrees sphere.Space := by
  have := Seifert.sphere_aspherical
  have ns : ¬ SimplyConnectedSpace sphere.Space :=
    fun _ ↦ Sheets.nonabelian ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩
  have nf : ¬ FiniteFundamentalGroupSpace sphere.Space := fun _ ↦
    ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true Seifert.sphere_aspherical rfl,
    iff_of_false Sheets.nonabelian Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    h.acyclic, h.rationallyAcyclic, h.torsionFreeHomology, h.trivialFirstHomology⟩

assert_standard_axioms Seifert.joined_aspherical
assert_standard_axioms Seifert.homotopy

end TopologyByExample.FinitePoset.SmallOrders
