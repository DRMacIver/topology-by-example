/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaFactorization
public import TopologyByExample.Spaces.HomogeneousSigmaDensity
public import TopologyByExample.Theorems.SparseTwin085

/-!
# Realcompactness and extension of real functions

A closed embedding into a power of the reals would extend to the
ambient product with the same image. This would give a retraction
onto a proper dense subspace of a Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} [TopologicalSpace X] [SecondCountableTopology X] [T2Space X]
  {b : A → X}

/-- If realcompact, the subspace would equal the whole product. -/
theorem full_of_realcompact (h : RealcompactSpace (sigmaSet b)) :
    ∀ u : A → X, u ∈ sigmaSet b := by
  obtain ⟨J, e, he⟩ := realcompactSpace_iff_exists_closedEmbedding.mp h
  choose g hg hge using fun j : J ↦ extend (fun x ↦ e x j)
    ((continuous_apply j).comp he.continuous)
  let G (u : A → X) (j : J) := g j u
  have hc : Continuous G := continuous_pi hg
  have hx (x : sigmaSet b) : G x.val = e x := funext fun j ↦ hge j x
  have hG (u : A → X) : G u ∈ range e := by
    exact closure_minimal (show sigmaSet b ⊆ G ⁻¹' range e from
      fun y hy ↦ ⟨⟨y, hy⟩, (hx ⟨y, hy⟩).symm⟩)
      (he.isClosed_range.preimage hc) (dense b u)
  choose r hr using hG
  have hcr : Continuous r := he.isEmbedding.continuous_iff.mpr
    (show Continuous (e ∘ r) from hc.congr fun u ↦ (hr u).symm)
  have hsub : sigmaSet b ⊆ {u | (r u).val = u} := by
    intro u hu
    have heq : r u = ⟨u, hu⟩ := he.injective ((hr u).trans (hx ⟨u, hu⟩))
    exact congrArg Subtype.val heq
  intro u
  have hu : (r u).val = u := closure_minimal hsub
    (isClosed_eq (continuous_subtypeVal.comp hcr) continuous_id) (dense b u)
  exact hu ▸ (r u).property

theorem not_realcompact [Nontrivial X] [Uncountable A] :
    ¬RealcompactSpace (sigmaSet b) := by
  choose u hu using fun i ↦ exists_ne (b i)
  intro h
  have hs : (support b u).Countable := full_of_realcompact h u
  exact not_countable_univ (hs.mono fun i _ ↦ hu i)

end TopologyByExample.HomogeneousSigma
