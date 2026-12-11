/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Construction
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Dichotomy
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Open
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Properties
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Split

/-!
# A perfectly normal countably compact noncompact space under diamond

Construct compact clopen neighbourhoods on the model's first uncountable ordinal.
The splitting requirement keeps every large prediction large. Diamond then
makes each open set either countable or the complement of a compact set.
The family of the designated neighbourhoods covers the space and has no finite
subcover. This gives an internal form of Ostaszewski's example.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- The ordinal construction yields a witness to the noncompactness sentence in M. -/
theorem witness_of_splitting {D : ZFSet.{0}} (hd : D ∈ M)
    (hsub : ∀ i ∈ aleph1In M, apply D i ⊆ i)
    (hguess : ∀ A ∈ powersetIn M (aleph1In M), IsStationaryIn M
      (ZFSet.sep (fun a ↦ apply D a = A ∩ a) (aleph1In M))) (hsplit : CanSplit M D) :
    Satisfies M sentence4864 := by
  obtain ⟨K, hk, hf, hs⟩ := build_blocks hd hsub hsplit
  have hx := fun x h ↦ (hs x h).1
  have hle := fun x h ↦ (hs x h).2.1
  obtain ⟨T, ht, htop, ho, hcl⟩ := basic_topology hk hf hx hle (fun x h ↦ (hs x h).2.2.1)
  refine satisfies4864.mpr ⟨aleph1In M, aleph1In_mem, T, ht, ?_⟩
  exact ostaszewski_properties hk hf ht htop hx hle ho hcl (fun U hu ↦
    open_dichotomy hguess hs (large_trace hs) (trans ht hu) ((ho U (trans ht hu)).mp hu))

/-- The implication from diamond holds inside each transitive model. -/
theorem diamond_witness (h : DiamondIn M) : Satisfies M sentence4864 := by
  obtain ⟨D, hd, hf, hsub, hguess⟩ := h
  refine witness_of_splitting hd hsub hguess ?_
  exact fun _ ha _ hr hrf hc hs ↦ split_blocks ha hr hrf hc hs hd hf hsub

/-- The diamond model supplies the positive half of the independence proof. -/
theorem model_of_4864 : ∃ N : CTM.{0}, Satisfies N.carrier sentence4864 := by
  obtain ⟨N, hd⟩ := exists_ctm_diamond.{0}
  exact ⟨N, diamond_witness hd⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
