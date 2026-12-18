/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParityTreeLimits
public import TopologyByExample.Spaces.ParityTreeLocal
public import TopologyByExample.Spaces.ParityPath
public import TopologyByExample.Theorems.PrivateLimits
public import TopologyByExample.Theorems.GenericPoints

/-!
# The focal point and countable local bases in the parity tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ParityTree

open Space

instance : HasFocalPoint Space :=
  ⟨q [], fun x ↦ specializes_iff_forall_open.mpr fun _ hu h ↦
    (rules hu).focal [] h (show x ∈ cone [] by simp)⟩

private def basic : Space → ℕ → Set Space
  | p w => Bp w
  | q w => fun _ ↦ Bq w
  | r w b => Br w b
  | e w j => fun _ ↦ {e w j}

private theorem basis (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    cases x with
    | q w => exact ⟨0, trivial, (Bq_subset ho hx).trans hv⟩
    | e w j => exact ⟨0, trivial, singleton_subset_iff.mpr (hv hx)⟩
    | p w =>
      obtain ⟨N,hn⟩ := Bp_subset ho hx
      exact ⟨N, trivial, hn.trans hv⟩
    | r w b =>
      obtain ⟨N,hn⟩ := Br_subset ho hx
      exact ⟨N, trivial, hn.trans hv⟩
  rintro ⟨N, _, h⟩
  apply mem_of_superset _ h
  cases x with
  | q w => exact (open_Bq w).mem_nhds (mem_insert _ _)
  | p w => exact (open_Bp w N).mem_nhds (mem_insert _ _)
  | r w b => exact (open_Br w b N).mem_nhds (mem_insert _ _)
  | e w j => exact (open_edge w j).mem_nhds rfl

instance : FirstCountableTopology Space where
  nhds_generated_countable x := (basis x).isCountablyGenerated

instance : CoherentSpace Space := coherentSpace_of_directed_limits directed_limits

theorem private_coherent : CoherentSpace (PrivateExtension Space) :=
  coherentSpace_of_directed_limits (PrivateExtension.directed_limits directed_limits)

theorem product_coherent : CoherentSpace (PrivateExtension Space × BinaryPrefix) :=
  coherentSpace_prod_of_directed_limits (PrivateExtension.directed_limits directed_limits)

end TopologyByExample.ParityTree
