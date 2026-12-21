/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StepCover
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Intermediate quotients of the finite step functions

For a subgroup of the label group, the same balls give covering charts.
The map to the full quotient is injective on fundamental groups since
a loop and its image lift to the same path in the contractible cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.StepOrbits

open Set

section

variable {E X Y H : Type} [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace Y]
  [Group H] [MulAction H E] {q : E → Y}

private theorem endpoint (hq : IsCoveringMap q) (f : C(Y, X)) (hf : IsCoveringMap (f ∘ q))
    {y : Y} (e : q ⁻¹' {y}) (p : Path.Homotopic.Quotient y y) :
    (hf.monodromy (p.map f) ⟨e.val, congrArg f e.property⟩).val = (hq.monodromy p e).val := by
  obtain ⟨p⟩ := p
  let l := hq.liftPath p.toContinuousMap e (p.source.trans e.property.symm)
  refine hf.monodromy_eq_apply_one (γ := p.map f.continuous) (Γ := l) ?_ (hq.liftPath_zero ..)
  exact congrArg (fun g ↦ f ∘ g) (hq.liftPath_lifts ..)

/-- If the quotient map and the composite are coverings with the same simply
connected total space, the intervening map is injective on fundamental groups. -/
theorem intermediate_injective [SimplyConnectedSpace E] (hq : IsQuotientCoveringMap q H)
    (f : C(Y, X)) (hf : IsCoveringMap (f ∘ q)) (y : Y) :
    Function.Injective (FundamentalGroup.map f y) := by
  intro a b h
  obtain ⟨v, hv⟩ := hq.surjective y
  let e : q ⁻¹' {y} := ⟨v, hv⟩
  apply hq.monodromyPerm_injective
  refine DFunLike.ext' (hq.monodromy_ext e (Subtype.ext ?_))
  rw [← endpoint hq.isCoveringMap f hf e, ← endpoint hq.isCoveringMap f hf e]
  exact congrArg (fun z : FundamentalGroup X (f y) ↦
    (hf.monodromy z.asHom ⟨e.val, congrArg f e.property⟩).val) h

end

variable {G : Type} [Group G] (S : Subgroup G)

/-- Orbits under a subgroup of the constant translations. -/
abbrev Intermediate := Quotient (MulAction.orbitRel S (Total G))

/-- The projection to the intermediate quotient. -/
def stage : Total G → Intermediate S := Quotient.mk _

/-- A neighbourhood with disjoint translates for the full group works for the subgroup. -/
theorem stage_covering : IsQuotientCoveringMap (stage S) S where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := continuous_const_smul (g : G)
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨U, hu, h⟩ := quotient_covering.disjoint x
    exact ⟨U, hu, fun g hg ↦ Subtype.ext (h (g : G) hg)⟩

/-- Forget the distinction between subgroup orbits inside a single group orbit. -/
def forgetStage : C(Intermediate S, Space G) where
  toFun := Quotient.lift project (by
    intro x y h
    obtain ⟨g, rfl⟩ := h
    exact quotient_covering.map_smul (g : G))
  continuous_toFun := (stage_covering S).toIsQuotientMap.continuous_iff.mpr
    quotient_covering.continuous

/-- The intermediate quotient maps injectively on fundamental groups. -/
theorem forgetStage_injective [SimplyConnectedSpace (Total G)] (y : Intermediate S) :
    Function.Injective (FundamentalGroup.map (forgetStage S) y) :=
  intermediate_injective (stage_covering S) (forgetStage S) quotient_covering.isCoveringMap y

end TopologyByExample.StepOrbits
