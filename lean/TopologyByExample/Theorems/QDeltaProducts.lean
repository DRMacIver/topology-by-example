/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversUnions
import Mathlib.Tactic.TypeStar

/-!
# Q-spaces and Δ-spaces times σ-closed-discrete spaces

Cut the product into countably many closed subspaces. Each is a sum
of copies of one factor, indexed by one discrete layer of the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem discrete_product_injection (X : Type*) [TopologicalSpace X]
    {D : Set Y} (hd : IsDiscrete D) :
    ∃ f : (Prod.snd ⁻¹' D : Set (X × Y)) → (Σ _ : D, X), Continuous f ∧
      Function.Injective f := by
  let _ : DiscreteTopology D := hd.to_subtype
  let S : Set (X × Y) := Prod.snd ⁻¹' D
  let p : S → X := fun z ↦ z.val.1
  let q : S → D := fun z ↦ ⟨z.val.2, z.property⟩
  have hp : Continuous p := continuous_subtypeVal.fst
  have hq : Continuous q := continuous_subtypeVal.snd.subtype_mk _
  refine ⟨fun z ↦ ⟨q z, p z⟩, ?_, fun _ _ he ↦ Subtype.ext
    (congrArg (fun w : (Σ _ : D, X) ↦ (w.snd, w.fst.val)) he)⟩
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  have ho := (isOpen_sigma_iff.mp hu (q z)).preimage hp
  have he := (isOpen_discrete ({q z} : Set D)).preimage hq
  refine mem_of_superset (inter_mem (ho.mem_nhds hz) (he.mem_nhds (x := z) rfl)) ?_
  rintro w ⟨hw, hw'⟩
  change (⟨q w, p w⟩ : Σ _ : D, X) ∈ U
  rw [show q w = q z from hw']
  exact hw

/-- The product of a Q-space and a σ-closed-discrete space is a Q-space. -/
theorem EverySubsetGDelta.prod_of_sigmaClosedDiscrete (h : EverySubsetGDelta X)
    [SigmaClosedDiscreteSpace Y] : EverySubsetGDelta (X × Y) := by
  obtain ⟨D, he, hd⟩ := SigmaClosedDiscreteSpace.out (X := Y)
  refine of_closed_iUnion (fun n ↦ Prod.snd ⁻¹' D n)
    (fun n ↦ (hd n).1.preimage continuous_snd) (fun n ↦ ?_) ?_
  · obtain ⟨f, hf, hi⟩ := discrete_product_injection X (hd n).2
    exact of_injective hf hi (sigma fun _ : D n ↦ h)
  rw [← preimage_iUnion, he, preimage_univ]

/-- The product of a Δ-space and a σ-closed-discrete space is a Δ-space. -/
theorem DeltaSetSpace.prod_of_sigmaClosedDiscrete (h : DeltaSetSpace X)
    [SigmaClosedDiscreteSpace Y] : DeltaSetSpace (X × Y) := by
  obtain ⟨D, he, hd⟩ := SigmaClosedDiscreteSpace.out (X := Y)
  refine of_closed_iUnion (fun n ↦ Prod.snd ⁻¹' D n)
    (fun n ↦ (hd n).1.preimage continuous_snd) (fun n ↦ ?_) ?_
  · obtain ⟨f, hf, hi⟩ := discrete_product_injection X (hd n).2
    exact of_injective hf hi (sigma fun _ : D n ↦ h)
  rw [← preimage_iUnion, he, preimage_univ]

/-- A slice of a Q-space product is a Q-space. -/
theorem EverySubsetGDelta.of_prod [Nonempty Y] (h : EverySubsetGDelta (X × Y)) :
    EverySubsetGDelta X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact of_injective (continuous_id.prodMk (continuous_const (y := y)))
    (fun _ _ he ↦ congrArg Prod.fst he) h

/-- A slice of a Δ-space product is a Δ-space. -/
theorem DeltaSetSpace.of_prod [Nonempty Y] (h : DeltaSetSpace (X × Y)) :
    DeltaSetSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact of_injective (continuous_id.prodMk (continuous_const (y := y)))
    (fun _ _ he ↦ congrArg Prod.fst he) h

end TopologyByExample
