/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Test
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Local minimality as a test for embeddings

An injective continuous homomorphism that retains a prescribed identity
neighbourhood induces a compatible Hausdorff group topology. Minimality
at that neighbourhood forces equality with the original topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

/-- Embedding form of local minimality. -/
def Rigid (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ V ∈ 𝓝 (1 : G), ∀ {B : Type} [Group B] [TopologicalSpace B]
    [IsTopologicalGroup B] [T2Space B] (f : G →* B), Continuous f → Injective f →
    (∃ W ∈ 𝓝 (1 : B), f ⁻¹' W ⊆ V) → IsEmbedding f

variable {G : Type} [Group G] [t : TopologicalSpace G]

/-- The local minimality condition implies the embedding criterion. -/
theorem rigid_of_minimal (hm : ∃ V : Set G, V ∈ 𝓝 (1 : G) ∧
    ∀ t' : TopologicalSpace G, @IsTopologicalGroup G t' _ → @T2Space G t' →
      t ≤ t' → V ∈ @nhds G t' 1 → t' = t) : Rigid G := by
  obtain ⟨V, hv, hm⟩ := hm
  refine ⟨V, hv, ?_⟩
  intro B _ tB _ _ f hf hi he
  let t' := TopologicalSpace.induced f tB
  have h' : @IsEmbedding G B t' tB f := ⟨⟨rfl⟩, hi⟩
  obtain ⟨W, hw, he⟩ := he
  have ht : t' = t := hm t' (isTopologicalGroup_induced f) h'.t2Space
    (continuous_iff_le_induced.mp hf)
    ((mem_nhds_induced _ _ _).mpr ⟨W, by rwa [map_one], he⟩)
  rw [ht] at h'
  exact h'

/-- The criterion transfers along a topological group isomorphism. -/
theorem Rigid.of_equiv {A : Type} [Group A] [TopologicalSpace A] (h : Rigid G)
    (e : A ≃* G) (he : IsEmbedding e) : Rigid A := by
  obtain ⟨V, hv, hm⟩ := h
  refine ⟨e ⁻¹' V, he.continuous.continuousAt.preimage_mem_nhds (by rwa [map_one]), ?_⟩
  intro B _ _ _ _ f hf hi hh
  obtain ⟨W, hw, hs⟩ := hh
  have hc : Continuous e.symm := he.continuous_iff.mpr (by
    rw [show e ∘ e.symm = id from funext e.apply_symm_apply]
    exact continuous_id)
  have h' : IsEmbedding (f.comp e.symm.toMonoidHom) :=
    hm _ (hf.comp hc) (hi.comp e.symm.injective) ⟨W, hw, fun x hx ↦ by
      simpa using (show e (e.symm x) ∈ V from hs hx)⟩
  have h'' := h'.comp he
  have heq : (f.comp e.symm.toMonoidHom) ∘ e = f := by
    ext x
    exact congrArg f (e.symm_apply_apply x)
  rw [heq] at h''
  exact h''

end TopologyByExample.HereditaryNss
