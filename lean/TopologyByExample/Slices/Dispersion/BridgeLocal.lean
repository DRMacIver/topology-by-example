/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.BridgeCollars
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Semilocal contractibility of a bridge

On an arm, retract the interval to the attached endpoint. In a neighbourhood of the
midpoint, move the two interval coordinates towards their free tips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

open ContinuousMap LocalHomotopy Filter

private def SemiAt (x : X) : Prop :=
  ∃ s ∈ 𝓝 x, (⟨Subtype.val, continuous_subtypeVal⟩ : C(↥s, X)).Nullhomotopic

private theorem pull (h : SemiContractible X) (i : C(X, Y)) (r : C(Y, X)) (z : Y)
    (F : Y → C(I, Y)) (hF : Continuous F) (h₀ : ∀ᶠ y in 𝓝 z, F y 0 = y)
    (h₁ : ∀ y, F y 1 = i (r y)) : SemiAt z := by
  obtain ⟨s, hs, hn⟩ := h (r z)
  let t : Set Y := r ⁻¹' s ∩ {y | F y 0 = y}
  have ht : t ∈ 𝓝 z := inter_mem (r.continuous.continuousAt.preimage_mem_nhds hs) h₀
  let g : C(t, s) := ⟨fun y ↦ ⟨r y.val, y.property.1⟩,
    (r.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨p, hp⟩ := (hn.comp_right i).comp_left g
  refine ⟨t, ht, p, Homotopic.trans ?_ hp⟩
  exact ⟨{ toFun := fun q ↦ F q.2.val q.1
           continuous_toFun :=
             (hF.comp (continuous_subtypeVal.comp continuous_snd)).eval continuous_fst
           map_zero_left := fun y ↦ y.property.2
           map_one_left := fun y ↦ h₁ y.val }⟩

private theorem pull_id (h : SemiContractible X) (i : X → Y) (r : Y → X)
    (hi : Continuous i) (hr : Continuous r) (z : Y)
    (hz : ∀ᶠ y in 𝓝 z, i (r y) = y) : SemiAt z := by
  exact pull h ⟨i, hi⟩ ⟨r, hr⟩ z (fun y ↦ .const I (i (r y)))
    (continuous_const'.comp (hi.comp hr)) hz (fun _ ↦ rfl)

/-- Semilocal contractibility passes to retracts. -/
theorem semiContractible_retract {i : X → Y} {r : Y → X} (hi : Continuous i)
    (hr : Continuous r) (hri : Function.LeftInverse r i) (h : SemiContractible Y) :
    SemiContractible X :=
  fun x ↦ pull_id h r i hr hi x (Eventually.of_forall hri)

/-- Extending a semilocally contractible space by an arm preserves semilocal contractibility. -/
theorem arm_semi (a : X) (h : SemiContractible X) : SemiContractible (Arm a) := by
  obtain ⟨F, hF, h₀, h₁⟩ := arm_paths a
  exact fun z ↦ pull h ⟨inl, WedgeAt.continuous_inl⟩ ⟨retractLeft, continuous_retractLeft⟩
    z F hF (Eventually.of_forall h₀) h₁

private theorem semi_midpoint (a : X) (b : Y) : SemiAt (glue : Space a b) := by
  have := overlap_contractible a b
  exact ⟨_, (open_left a b |>.inter (open_right a b)).mem_nhds (midpoint_mem a b),
    (id_nullhomotopic _).comp_right ⟨Subtype.val, continuous_subtypeVal⟩⟩

/-- Semilocal contractibility of the bridge is equivalent to that of both factors. -/
theorem semiContractible_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    SemiContractible (Space a b) ↔ SemiContractible X ∧ SemiContractible Y := by
  constructor
  · intro h
    have hl := semiContractible_retract WedgeAt.continuous_inl continuous_retractLeft
      retractLeft_inl h
    have hr := semiContractible_retract WedgeAt.continuous_inr continuous_retractRight
      retractRight_inr h
    exact ⟨semiContractible_retract WedgeAt.continuous_inl continuous_retractLeft
      retractLeft_inl hl, semiContractible_retract WedgeAt.continuous_inl continuous_retractLeft
        retractLeft_inl hr⟩
  rintro ⟨hl, hr⟩ z
  by_cases hx : z ∈ range inl
  · by_cases hy : z ∈ range inr
    · have hz : z = glue := range_inl_inter_range_inr.subset ⟨hx, hy⟩
      exact hz.symm ▸ semi_midpoint a b
    refine pull_id (arm_semi a hl) inl retractLeft WedgeAt.continuous_inl
      continuous_retractLeft z ?_
    have ho := (isClosedEmbedding_inr (y₀ := tip b) (closed_tip ha)).isClosed_range
    filter_upwards [ho.isOpen_compl.mem_nhds hy] with w hw
    obtain ⟨x, rfl⟩ := (WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ w)).resolve_right hw
    rw [retractLeft_inl]
  refine pull_id (arm_semi b hr) inr retractRight WedgeAt.continuous_inr
    continuous_retractRight z ?_
  have ho := (isClosedEmbedding_inl (x₀ := tip a) (closed_tip hb)).isClosed_range
  filter_upwards [ho.isOpen_compl.mem_nhds hx] with w hw
  obtain ⟨y, rfl⟩ := (WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ w)).resolve_left hw
  rw [retractRight_inr]

end TopologyByExample.PilotBridge
