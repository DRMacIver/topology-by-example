/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteBounds
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Amalgamating convergent sets in products below the bounding number

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.WideDiscrete

open Cardinal CardinalCharacteristics

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Fewer than 𝔟 first countable factors suffice for α₁. -/
theorem alpha_one [∀ i, FirstCountableTopology (Y i)] (h : #I < boundingNumber) :
    Alpha.Space .one (∀ i, Y i) := by
  classical
  constructor
  intro x s hs _
  choose B hB using fun i ↦ (𝓝 (x i)).exists_antitone_basis
  let U (z : I × ℕ) : Set (∀ i, Y i) := {y | y z.1 ∈ B z.1 z.2}
  have hu (z : I × ℕ) : U z ∈ 𝓝 x :=
    (continuous_apply z.1).continuousAt.preimage_mem_nhds ((hB z.1).mem z.2)
  have hc : #(I × ℕ) < boundingNumber := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_max_of_aleph0_le_right le_rfl).trans_lt
      (max_lt h aleph0_lt_boundingNumber)
  obtain ⟨A, ha, he, hb⟩ := thin (s := s) (fun n ↦ (hs n).1) U
    (fun z n ↦ (hs n).2.2 _ (hu z)) hc
  refine ⟨A, ha, (countable_iUnion (fun n ↦ (hs n).1)).mono ha, ?_, ?_, he⟩
  · intro hf
    apply (hs 0).2.1
    exact ((he 0).union hf).subset fun y hy ↦
      or_iff_not_imp_right.mpr fun hn ↦ ⟨hy, hn⟩
  intro V hv
  obtain ⟨F, C, hC, hF⟩ := isOpen_pi_iff.mp isOpen_interior x
    (mem_interior_iff_mem_nhds.mpr hv)
  have ht (i) (hi : i ∈ F) : (A \ {y | y i ∈ C i}).Finite := by
    obtain ⟨k, hk⟩ := (hB i).mem_iff.mp ((hC i hi).1.mem_nhds (hC i hi).2)
    exact (hb (i, k)).subset fun y hy ↦ ⟨hy.1, fun hy' ↦ hy.2 (hk hy')⟩
  refine (F.finite_toSet.biUnion (t := fun i ↦ A \ {y | y i ∈ C i}) ht).subset ?_
  intro y hy
  by_contra hn
  exact hy.2 (interior_subset (hF fun i hi ↦ by_contra fun he' ↦
    hn (mem_iUnion₂.mpr ⟨i, hi, hy.1, he'⟩)))

end TopologyByExample.WideDiscrete
