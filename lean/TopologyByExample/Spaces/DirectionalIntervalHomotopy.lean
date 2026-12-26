/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalPush
public import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Spaces.DirectionalIntervalStrips

/-!
# Maps to a directional block contract

First move into the ordinary part, then use a straight-line homotopy.
The source needs only to be second countable and metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point ContinuousMap

namespace Block

variable (B : Block)

/-- Any choice of a real point strictly between the endpoints. -/
def center := (exists_between B.lt).choose

theorem center_mem : B.center ∈ Ioo B.a B.b := (exists_between B.lt).choose_spec

/-- An ordinary base point in the block. -/
def base : B.carrier := ⟨ordinary B.center, B.inner B.center B.center_mem⟩

variable {X : Type*} [TopologicalSpace X]

/-- Straight interpolation contracts a map taking only ordinary interior values. -/
theorem ordinary_contract {u : X → ℝ} (hu : Continuous u)
    (hm : ∀ x, u x ∈ Ioo B.a B.b) :
    Homotopic (⟨fun x ↦ ⟨ordinary (u x), B.inner _ (hm x)⟩,
      (embedding_ordinary.continuous.comp hu).subtype_mk _⟩ : C(X, B.carrier))
        (ContinuousMap.const X B.base) := by
  let v : I × X → ℝ := fun z ↦ Path.segment (u z.2) B.center z.1
  have hv : Continuous v := by
    have ht : Continuous (fun z : I × X ↦ z.1.val) := continuous_subtypeVal.comp continuous_fst
    simp only [v, segment_value]
    exact ((continuous_const.sub ht).mul (hu.comp continuous_snd)).add (ht.mul continuous_const)
  have hs (z : I × X) : ordinary (v z) ∈ B.carrier :=
    B.inner _ (segment_mem_convex (convex_Ioo _ _) (hm z.2) B.center_mem z.1)
  refine ⟨⟨⟨fun z ↦ ⟨_, hs z⟩, (embedding_ordinary.continuous.comp hv).subtype_mk _⟩,
    fun x ↦ Subtype.ext ?_, fun x ↦ Subtype.ext ?_⟩⟩
  · exact congrArg ordinary (Path.segment (u x) B.center).source
  exact congrArg ordinary (Path.segment (u x) B.center).target

/-- Every map from a second countable metrizable space contracts in the block. -/
theorem contract [MetrizableSpace X] [SecondCountableTopology X] (F : C(X, B.carrier)) :
    Homotopic F (ContinuousMap.const X B.base) := by
  let f : X → Point := fun x ↦ (F x).val
  have hf : Continuous f := continuous_subtypeVal.comp F.continuous
  have hm : ∀ x, f x ∈ B.carrier := fun x ↦ (F x).property
  obtain ⟨g, hg⟩ := select_levels hf hm
  let u (x : X) := g (⟨1, zero_lt_one⟩, x)
  have hu : Continuous u := g.continuous.comp (continuous_const.prodMk continuous_id)
  have hi (x : X) : u x ∈ Ioo B.a B.b := (hg _).1.1
  refine Homotopic.trans ?_ (B.ordinary_contract hu hi)
  refine ⟨⟨⟨fun z ↦ ⟨_, push_mem hg hm z⟩, (continuous_push hf hg).subtype_mk _⟩,
    fun x ↦ Subtype.ext (push_zero f g x), fun x ↦ Subtype.ext ?_⟩⟩
  exact dite_eq_left (show 0 < ((1 : I) : ℝ) from zero_lt_one)

end Block

end TopologyByExample.DirectionalInterval
