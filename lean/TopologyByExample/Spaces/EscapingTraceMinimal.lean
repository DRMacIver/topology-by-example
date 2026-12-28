/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactnessVariants
public import Mathlib.Topology.Sequences

/-!
# Dense pseudocompact subspaces and isolated points

An omitted limit of isolated points leads to an infinite closed set of
isolated points in the proposed dense subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology Filter

variable {Y : Type} [TopologicalSpace Y] {D : Set Y}

/-- A dense pseudocompact subspace contains every point approachable by a sequence
of isolated points, in a Hausdorff space. -/
theorem isolated_limit [T2Space Y] (hd : Dense D) (hp : PseudocompactSpace D)
    {f : ℕ → Y} {y : Y} (ho : ∀ n, IsOpen {f n}) (ht : Tendsto f atTop (𝓝 y)) :
    y ∈ D := by
  by_contra hy
  have hf : range f ⊆ D := range_subset_iff.mpr fun n ↦ hd.mem_of_isOpen_singleton (ho n)
  have hi : (range f).Infinite := by
    intro h
    exact hy (hf (h.isClosed.mem_of_tendsto ht (Eventually.of_forall mem_range_self)))
  let T : Set D := Subtype.val ⁻¹' insert y (range f)
  have hc : IsClosed T := ht.isCompact_insert_range.isClosed.preimage continuous_subtypeVal
  have hT : T.Infinite := by
    intro h
    refine hi ((h.image Subtype.val).subset fun x hx ↦ ?_)
    exact ⟨⟨x, hf hx⟩, mem_insert_of_mem _ hx, rfl⟩
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton hT hc ?_ hp
  intro x hx
  have hx' : x.val ∈ range f := (mem_insert_iff.mp hx).resolve_left
    (fun he ↦ hy (he ▸ x.property))
  obtain ⟨n, hn⟩ := hx'
  have h := (ho n).preimage (continuous_subtypeVal (p := (· ∈ D)))
  have he : (Subtype.val ⁻¹' {f n} : Set D) = {x} := by
    ext z
    simp [hn, Subtype.ext_iff]
  rwa [he] at h

theorem dense_minimal [T2Space Y] [FrechetUrysohnSpace Y]
    (h : Dense {y : Y | IsOpen {y}}) (hd : Dense D) (hp : PseudocompactSpace D) : D = univ := by
  apply eq_univ_of_forall
  intro y
  obtain ⟨f, ho, ht⟩ := mem_closure_iff_seq_limit.mp (h y)
  exact isolated_limit hd hp ho ht

end TopologyByExample.EscapingTraces
