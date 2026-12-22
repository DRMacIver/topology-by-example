/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteWings
public import TopologyByExample.Spaces.DoubleRay.Coherent
public import TopologyByExample.Spaces.DoubleRay.Homotopy
public import TopologyByExample.Spaces.DoubleRay.Sober

/-!
# A fan with paired tips

Every arm has an endpoint, an inner pair joining it to the hub, and
an outer pair adjacent just to that endpoint. The two points of the
hub are also indistinguishable. Only endpoints are closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PairedFan

/-- A pair at the hub, one endpoint and two pairs per arm. -/
inductive Space
  | hub (i : Bool)
  | endpoint (x : ℝ)
  | tip (x : ℝ) (outer i : Bool)

open Space

instance : Nonempty Space := ⟨hub false⟩

/-- The least open neighbourhood of each point. -/
def near : Space → Set Space
  | hub _ => range hub ∪ {z | ∃ x i, tip x false i = z}
  | endpoint x => insert (endpoint x) {z | ∃ b i, tip x b i = z}
  | tip x b _ => range (tip x b)

variable {x y : ℝ} {i j b c : Bool}

@[simp] theorem near_hub (z : Space) :
    hub i ∈ near z ↔ ∃ j, z = hub j := by cases z <;> simp [near]

@[simp] theorem near_endpoint (z : Space) :
    endpoint x ∈ near z ↔ z = endpoint x := by cases z <;> simp [near, eq_comm]

@[simp] theorem tip_hub : tip x b i ∈ near (hub j) ↔ b = false := by
  cases i <;> simp [near, eq_comm]

@[simp] theorem tip_endpoint : tip x b i ∈ near (endpoint y) ↔ x = y := by
  cases i <;> cases b <;> simp [near, eq_comm]

@[simp] theorem tip_tip : tip x b i ∈ near (tip y c j) ↔ x = y ∧ b = c := by
  cases i <;> simp [near]

@[simp] theorem mem_near (z : Space) : z ∈ near z := by cases z <;> simp

instance : TopologicalSpace Space where
  IsOpen U := ∀ z ∈ U, near z ⊆ U
  isOpen_univ := fun _ _ ↦ subset_univ _
  isOpen_inter _ _ hu hv := fun z h ↦ subset_inter (hu z h.1) (hv z h.2)
  isOpen_sUnion _ hs := by
    rintro z ⟨U, hu, hz⟩
    exact (hs U hu z hz).trans (subset_sUnion_of_mem hu)

instance : AlexandrovDiscrete Space :=
  ⟨fun _ hs z hz _ hy ↦ mem_sInter.mpr fun U hu ↦ hs U hu z (mem_sInter.mp hz _ hu) hy⟩

theorem near_open (z : Space) : IsOpen (near z) := by
  intro w hw u hu
  cases z <;> cases w <;> cases u <;> simp_all

theorem near_sub {z : Space} {U : Set Space} (ho : IsOpen U) (hz : z ∈ U) : near z ⊆ U :=
  ho z hz

theorem spec {z w : Space} : z ⤳ w ↔ z ∈ near w :=
  ⟨fun h ↦ h.mem_open (near_open w) (mem_near w),
    fun h ↦ specializes_iff_forall_open.mpr fun _ ho hw ↦ near_sub ho hw h⟩

/-- Two open wings with paired poles over this fan. -/
abbrev Wings := DoubleRay.Space (DoubleRay.Link.refl Space)

end TopologyByExample.PairedFan
