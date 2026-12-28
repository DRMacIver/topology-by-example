/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.TuningBoundary
public import TopologyByExample.Spaces.MandelbrotSet
import Mathlib.Topology.Compactness.Compact
import MLC.Frontier

/-!
# Cantor subsets of the parameter boundary

Each finite prefix gives a closed copy of a sequence space on the
boundary. Its points have the prescribed prefix and are infinitely
renormalisable. Thus there is such a copy in every neighbourhood
of every infinitely renormalisable point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Metric Topology MLC Function

namespace TopologyByExample.Tuning

variable {T : TuningData}

/-- Prefixing an itinerary by a word gives an itinerary in that copy. -/
theorem infRen_comp {x : M} (hx : T.InfRen x) (w : List T.P) : T.InfRen (T.comp w x) := by
  have ha : {u | x ∈ T.copy u}.Infinite := hx
  apply (ha.image (List.append_right_injective w).injOn).mono
  rintro _ ⟨v, ⟨y, hy⟩, rfl⟩
  exact ⟨y, by rw [T.comp_append, comp_apply, hy]⟩

/-- For every finite prefix, a finite alphabet gives a closed sequence space
inside the intersection of the copy and the parameter boundary. -/
theorem exists_embedding_in_copy (hS : Near.Schottky)
    (h : ∀ i, MapsTo (T.τ i) (Subtype.val ⁻¹' quadraticCentres)
      (Subtype.val ⁻¹' quadraticCentres))
    (hd : ∀ l, Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    {A : Type*} [TopologicalSpace A] [DiscreteTopology A] [CompactSpace A]
    {ι : A → T.P} (hi : Injective ι) (w : List T.P) :
    ∃ F : (ℕ → A) → MandelbrotBoundary, IsClosedEmbedding F ∧
      ∀ x, ∃ z ∈ T.copy w, T.InfRen z ∧ (z : ℂ) = F x := by
  obtain ⟨f, hf, hin, _, _⟩ := exists_closedEmbedding_of_shrinking hd hi
  let g := T.comp w ∘ f
  have hg : Continuous g := (T.continuous_comp w).comp hf.continuous
  have hi' : Injective g := (T.comp_injective w).comp hf.injective
  have hr (x) : T.InfRen (g x) := infRen_comp (hin x) w
  have hb (x) := mem_frontier_of_infRen hS h hd (hr x)
  let F : (ℕ → A) → MandelbrotBoundary := fun x ↦ ⟨g x, hb x⟩
  have hF : Continuous F := (continuous_subtypeVal.comp hg).subtype_mk hb
  refine ⟨F, hF.isClosedEmbedding ?_, fun x ↦ ⟨g x, mem_range_self (f x), hr x, rfl⟩⟩
  exact fun _ _ he ↦ hi' (Subtype.ext (congrArg (Subtype.val : MandelbrotBoundary → ℂ) he))

/-- If there are two letters, each neighbourhood of an infinitely
renormalisable point contains such a Cantor set. -/
theorem exists_embedding_in_nhds (hS : Near.Schottky)
    (h : ∀ i, MapsTo (T.τ i) (Subtype.val ⁻¹' quadraticCentres)
      (Subtype.val ⁻¹' quadraticCentres))
    (hd : ∀ l, Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    {i j : T.P} (hij : i ≠ j) {c : M} (hc : T.InfRen c) {U : Set ℂ} (hU : U ∈ 𝓝 (c : ℂ)) :
    ∃ F : (ℕ → Bool) → MandelbrotBoundary, IsClosedEmbedding F ∧
      ∀ x, (F x : ℂ) ∈ U ∧ ∃ z : M, T.InfRen z ∧ (z : ℂ) = F x := by
  let ι : Bool → T.P := fun b ↦ if b then i else j
  have hi : Injective ι := Bool.injective_iff.mpr hij.symm
  obtain ⟨l, hl⟩ := hc.exists_itin T
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨n, hn⟩ := ((hd l).eventually (gt_mem_nhds hr)).exists
  obtain ⟨F, hF, h'⟩ := exists_embedding_in_copy hS h hd hi (T.pre l n)
  refine ⟨F, hF, fun x ↦ ?_⟩
  obtain ⟨z, hz, hi, he⟩ := h' x
  refine ⟨hsub ?_, z, hi, he⟩
  rw [← he]
  exact lt_of_le_of_lt (dist_le_diam_of_mem (isCompact_levels T l n).isBounded hz (hl n)) hn

end TopologyByExample.Tuning
