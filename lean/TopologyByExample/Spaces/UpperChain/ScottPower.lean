/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperChain.Preservation
public import TopologyByExample.Spaces.UpperChain.Order
public import TopologyByExample.Spaces.UpperChain.Local
public import TopologyByExample.Spaces.UpperChain.Alpha
public import TopologyByExample.Theorems.ScottPairs
import TopologyByExample.Theorems.DomainProducts
import TopologyByExample.Spaces.LeafBundle013

/-!
# The continuum power of the Sierpiński space below a Scott chain

The discrete two-point cube supplies compact Hausdorff tests for the
Sierpiński power. A set passing these tests is upward closed, and the
finite restrictions of each point converge to that point in the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample

universe u

/-- Every Sierpiński power is compactly generated. -/
theorem SierpinskiPower.generated (J : Type u) : CompactlyGeneratedSpace (J → Prop) := by
  classical
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  let q (z : J → Bool) : J → Prop := fun i ↦ z i = true
  have hq : Continuous q := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ b = true)).comp (continuous_apply i)
  rw [isOpen_iff_mem_nhds]
  intro x hx
  let d : J → Bool := fun i ↦ decide (x i)
  have hd : d ∈ q ⁻¹' U := by
    have he : q d = x := by ext; simp [q, d]
    change q d ∈ U
    exact he.symm ▸ hx
  let r (F : Finset J) (i : J) := decide (i ∈ F ∧ x i)
  have ht : Tendsto r atTop (𝓝 d) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset J)] with F hF
    simp [d, r, hF (Finset.mem_singleton_self _)]
  obtain ⟨F, hf⟩ := (ht.eventually ((hu _ _ hq).eventually_mem hd)).exists
  let V := ⋂ i ∈ F.filter x, {y : J → Prop | y i}
  have ho : IsOpen V := isOpen_biInter_finset fun i _ ↦ continuous_Prop.mp (continuous_apply i)
  have hv : x ∈ V := mem_iInter₂.mpr fun _ hi ↦ (Finset.mem_filter.mp hi).2
  refine mem_of_superset (ho.mem_nhds hv) ?_
  intro y hy
  refine generalization_of_compact_tests hu (y := q (r F)) (specializes_pi.mpr ?_) hf
  intro i
  by_cases hp : q (r F) i
  · have hyi : y i := mem_iInter₂.mp hy i (Finset.mem_filter.mpr (of_decide_eq_true hp))
    simp [hp, hyi, Specializes]
  · simp [hp, Specializes]

namespace ScottPowerChain

/-- A Scott chain above the continuum power. -/
abbrev Point := UpperChain.Point SierpinskiPower.Space

theorem compact : CompactSpace Point := by
  have := SierpinskiPower.compact
  exact UpperChain.compact

theorem generated : CompactlyGeneratedSpace Point :=
  UpperChain.generated_of_lower (SierpinskiPower.generated _)

theorem coherent : CoherentSpace Point :=
  UpperChain.coherent_of_lower SierpinskiPower.coherent

theorem quasiSober : QuasiSober Point := by
  have : SoberSpace Prop := soberSpace_of_finite_of_t0Space
  have : SoberSpace SierpinskiPower.Space := soberSpace_pi
  exact UpperChain.quasiSober

theorem containsBeta : ContainsBetaNat Point := by
  obtain ⟨f, hf⟩ := SierpinskiPower.containsBeta.out
  exact ⟨_, UpperChain.lowerEmbedding.isEmbedding.comp hf⟩

theorem pseudoradial : RadialMore.Pseudo Point :=
  UpperChain.pseudoradial SierpinskiPower.pseudoradial

theorem not_alphaFour : ¬Alpha.Space .four Point :=
  fun _ ↦ SierpinskiPower.not_alphaFour (Alpha.of_embedding
    (UpperChain.lowerEmbedding (K := SierpinskiPower.Space)).isEmbedding)

theorem cardinal : #Point ≤ 2 ^ continuum := by
  apply UpperChain.cardinal
  unfold SierpinskiPower.Space
  rw [mk_arrow, mk_congr Equiv.propEquivBool, mk_bool, mk_set, mk_nat, two_power_aleph0,
    lift_id, lift_id]

end ScottPowerChain

end TopologyByExample
