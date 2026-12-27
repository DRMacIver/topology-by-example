/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsLocal
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Factoring countably many functions through a single homomorphism

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Factor

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PSpace G]

omit [IsTopologicalGroup G] [PSpace G] in
theorem simultaneous {I : Type} [Countable I] (f : I → G → ℝ)
    (hf : ∀ i, Continuous (f i)) (h : RFactorizableGroup G) :
    ∃ (A : Type) (_ : Group A) (_ : TopologicalSpace A) (p : G →* A) (g : I → A → ℝ),
      IsTopologicalGroup A ∧ T2Space A ∧ SecondCountableTopology A ∧
        Continuous p ∧ Function.Surjective p ∧ (∀ i, Continuous (g i)) ∧
        ∀ i x, f i x = g i (p x) := by
  choose H gH tH q u ht h₂ hc hq _ hu he using fun i ↦ h _ (hf i)
  let p : G →* (∀ i, H i) := {
    toFun := fun x i ↦ q i x
    map_one' := funext fun i ↦ (q i).map_one
    map_mul' := fun x y ↦ funext fun i ↦ (q i).map_mul x y }
  have hp : Continuous p := continuous_pi hq
  let g (i : I) (a : p.range) := u i (a.val i)
  refine ⟨p.range, inferInstance, inferInstance, p.rangeRestrict, g, inferInstance,
    inferInstance, secondCountableTopology_induced p.range (∀ i, H i) Subtype.val,
    hp.subtype_mk _, p.rangeRestrict_surjective, ?_, ?_⟩
  · exact fun i ↦ (hu i).comp ((continuous_apply i).comp continuous_subtypeVal)
  exact he

end Factor

end TopologyByExample.TaggedRows
