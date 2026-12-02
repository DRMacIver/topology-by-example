/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorSet
public import Mathlib.Topology.Instances.Nat

/-!
# An explicit real embedding of Baire space

Each natural number is encoded by the binary sequence with exactly that
coordinate true. This embeds the discrete naturals in Cantor space. Applying
the encoding coordinatewise and using the canonical countable-power Cantor
homeomorphism embeds Baire space into the real Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

/-- A natural number encoded by its singleton characteristic sequence. -/
def singletonCode (n k : ℕ) : Bool := decide (n = k)

/-- The singleton characteristic sequences embed the discrete naturals. -/
theorem isEmbedding_singletonCode : IsEmbedding singletonCode := by
  have hi : Function.Injective singletonCode := by
    intro n m h
    have he := congrFun h n
    have hmn : m = n := by simpa [singletonCode] using he.symm
    exact hmn.symm
  refine ⟨isInducing_iff_nhds.mpr (fun n ↦ ?_), hi⟩
  apply le_antisymm
  · have hc : Continuous singletonCode := continuous_of_discreteTopology
    exact (hc.tendsto n).le_comap
  · rw [nhds_discrete ℕ]
    apply le_pure_iff.mpr
    apply mem_comap.mpr
    refine ⟨{u : ℕ → Bool | u n = true}, ?_, ?_⟩
    · have ho : IsOpen {u : ℕ → Bool | u n = true} :=
        (isOpen_discrete ({true} : Set Bool)).preimage
          (show Continuous (fun u : ℕ → Bool ↦ u n) from continuous_apply n)
      exact ho.mem_nhds (by simp [singletonCode])
    · intro m hm
      simpa only [singletonCode, mem_preimage, mem_ofPred_eq, decide_eq_true_eq,
        mem_singleton_iff] using hm

/-- The concrete map of Baire space into the real Cantor set. -/
def baireReal (f : ℕ → ℕ) : ℝ :=
  (cantorSetHomeomorphNatToBool.symm
    (cantorSpaceHomeomorphNatToCantorSpace.symm (fun n ↦ singletonCode (f n)))).val

/-- The concrete Baire-space code is a topological embedding into the reals. -/
theorem isEmbedding_baireReal : IsEmbedding baireReal := by
  exact IsEmbedding.subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp
    (cantorSpaceHomeomorphNatToCantorSpace.symm.isEmbedding.comp
      (IsEmbedding.piMap (fun _ : ℕ ↦ isEmbedding_singletonCode))))

end TopologyByExample.SelectionPrinciples
