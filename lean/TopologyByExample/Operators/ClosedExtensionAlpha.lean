/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OpenExtensionAlpha
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Amalgamating convergent sets in a closed extension

At an old point, both one-point extensions have the same converging sets.
The new point of the closed extension is isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem converges_trace {f : X → Y} (hf : IsEmbedding f) (h : (range f)ᶜ.Finite)
    (x : X) (s : Set Y) : Converges (f x) s ↔ Converges x (f ⁻¹' s) := by
  constructor
  · intro hs U hU
    rw [hf.isInducing.nhds_eq_comap] at hU
    obtain ⟨V, hv, hsub⟩ := Filter.mem_comap.mp hU
    exact ((hs V hv).preimage hf.injective.injOn).subset fun _ hz ↦
      ⟨hz.1, fun hmem ↦ hz.2 (hsub hmem)⟩
  intro hs U hU
  have ht := hs _ (hf.continuous.continuousAt.preimage_mem_nhds hU)
  refine ((ht.image f).union h).subset fun z hz ↦ ?_
  by_cases hm : z ∈ range f
  · obtain ⟨a, rfl⟩ := hm
    exact Or.inl ⟨a, hz, rfl⟩
  exact Or.inr hm

private theorem converges_extensions (x : X) (s : Set (Option X)) :
    Converges (ClosedExtension.some x) s ↔ Converges (OpenExtension.some x) s :=
  (converges_trace ClosedExtension.isEmbedding_some (by
    rw [ClosedExtension.range_some, compl_compl]
    exact finite_singleton _) x s).trans
    (converges_trace OpenExtension.isEmbedding_some (by
      rw [OpenExtension.range_some, compl_compl]
      exact finite_singleton _) x s).symm

/-- Each sequence amalgamation property is invariant under closed extension. -/
public theorem closedExtension_iff {k : Kind} :
    Space k (ClosedExtension X) ↔ Space k X := by
  refine ⟨fun _ ↦ of_embedding ClosedExtension.isEmbedding_some, fun h ↦ ⟨?_⟩⟩
  intro x s hs hd
  cases x with
  | coe x =>
    obtain ⟨A, ha, hc, hi, ht, hk⟩ :=
      (openExtension_iff.mpr h).out (OpenExtension.some x) s
        (fun n ↦ ⟨(hs n).1, (hs n).2.1, (converges_extensions x _).mp (hs n).2.2⟩) hd
    exact ⟨A, ha, hc, hi, (converges_extensions x A).mpr ht, hk⟩
  | point =>
    have hf := (hs 0).2.2 _ (ClosedExtension.isOpen_singleton_point.mem_nhds rfl)
    exact ((hs 0).2.1 (hf.of_sdiff (finite_singleton _))).elim

end TopologyByExample.Alpha
