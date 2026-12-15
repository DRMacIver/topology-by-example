/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.OpenProblems.Solutions.Projective.Raikov
import TopologyByExample.OpenProblems.Solutions.Projective.Open
import TopologyByExample.OpenProblems.Solutions.Projective.Free

/-!
# A projectively universal Polish group

This is the positive solution to TBE-OP-0117 due to Longyun Ding,
*On surjectively universal Polish groups*, Adv. Math. 231 (2012),
2557–2572, [arXiv:1109.2283](https://arxiv.org/abs/1109.2283).
We give a variant of the countable-group construction in Vladimir G. Pestov
and Vladimir V. Uspenskij, *Projectively universal countable metrizable
groups*, [arXiv:1409.4108v2](https://arxiv.org/pdf/1409.4108), §§2–3.

We take a countably generated free group with neighbourhoods controlled by
all homomorphisms satisfying fixed algebraic estimates. For each Polish
group there is such a homomorphism with the images of the identity
neighbourhoods dense in corresponding neighbourhoods of the target.
It extends to the two-sided completion. By the nested open sets argument
in the companion module, this extension is an open surjection.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology Function
namespace TopologyByExample.OpenProblems.Solutions.Projective

/-- Every Polish topological group is a quotient of a single Polish group. -/
public theorem op0117 : TopologicalGroups.PestovProjectivelyUniversalPolishGroup := by
  obtain ⟨G, _, _, _, _, _, hG⟩ := free_model
  obtain ⟨K, _, _, j, ht, hT, hP, hj, hK⟩ := completion G
  refine ⟨K, inferInstance, inferInstance, ht, hT, hP, ?_⟩
  intro H _ _ _ _ _
  obtain ⟨φ, hφ, hden, hcl⟩ := hG H
  obtain ⟨ψ, hψ, he⟩ := hK H φ hφ
  have hd : DenseRange ψ := by
    intro y
    exact closure_mono (show range φ ⊆ range ψ from by
      rintro _ ⟨g, rfl⟩; exact ⟨j g, he g⟩) (hden y)
  refine ⟨ψ, hψ, quotient ψ hψ hd ?_⟩
  intro U hU
  have h : j ⁻¹' U ∈ 𝓝 (1 : G) :=
    hj.continuous.continuousAt.preimage_mem_nhds (by simpa)
  refine mem_of_superset (hcl _ h) (closure_mono ?_)
  rintro _ ⟨g, hg, rfl⟩
  exact ⟨j g, hg, he g⟩

end TopologyByExample.OpenProblems.Solutions.Projective
