/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Consequences
public import TopologyByExample.Spaces.GateRigid.Torus
public import TopologyByExample.Theorems.OpenLoops
import TopologyByExample.Theorems.PairLoops

/-!
# Small essential loops below the trunk

The open sector of the model retracts onto the rigid parameter space,
which has essential loops in arbitrarily small neighbourhoods of a point.
Neither the model nor its puncture is LC¹.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid LocalHomotopy UnstablePoint


/-- The lower tips split off a retract of an open subspace even after
pullback along any map admitting a continuous lift of the tips. -/
theorem not_lcOne_of_tips {Y : Type*} [TopologicalSpace Y]
    (f : C(Y, Model)) (i : C(B, Y)) (h : ∀ b, f (i b) = tip projection b) : ¬LCOne Y := by
  let U := {x : Model | x ≠ apex projection ∧ height x < 1}
  have ho : IsOpen U := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    exact inter_mem (isClosed_singleton.isOpen_compl.mem_nhds hx.1)
      ((continuousAt_height hx.1).preimage_mem_nhds (Iio_mem_nhds hx.2))
  have hi (b : B) : i b ∈ f ⁻¹' U := by
    rw [mem_preimage, h]
    exact ⟨tip_ne_apex _ _, by simp⟩
  let j : C(B, ↥(f ⁻¹' U)) := ⟨fun b ↦ ⟨i b, hi b⟩, i.continuous.subtype_mk _⟩
  let g : C(↥(f ⁻¹' U), B) :=
    ⟨fun y ↦ GateSpace.base (f y.val), continuous_iff_continuousAt.mpr fun y ↦
      ((continuousAt_base y.property.1 y.property.2).comp
        f.continuous.continuousAt).comp continuous_subtypeVal.continuousAt⟩
  intro hy
  apply GateRigid.not_semiSimple
  apply (hy.semiSimple_open (ho.preimage f.continuous)).of_retract j g
  intro b
  change GateSpace.base (f (i b)) = b
  rw [h, base_tip]

/-- The contractible gate space is not LC¹. -/
theorem model_not_lcOne : ¬LCOne Model :=
  not_lcOne_of_tips (.id Model) ⟨_, continuous_tip projection⟩ fun _ ↦ rfl

/-- The weakly contractible puncture is not LC¹. -/
theorem puncture_not_lcOne : ¬LCOne Puncture :=
  not_lcOne_of_tips (incl (apex projection))
    ⟨fun b ↦ ⟨tip projection b, tip_ne_apex _ _⟩, (continuous_tip projection).subtype_mk _⟩
    fun _ ↦ rfl

end TopologyByExample.Gate
