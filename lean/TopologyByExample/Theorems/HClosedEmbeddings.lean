/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCoverImages
import Mathlib.Tactic.TypeStar

/-!
# H-closed spaces and closed embeddings

A Hausdorff space which is not H-closed admits a proper Hausdorff
one-point extension as a dense open subspace. An ultrafilter without
a θ-limit supplies the neighbourhoods of the new point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.HClosedSpace

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Adjoin a point whose open neighbourhoods have traces in `F`. -/
private abbrev extension (F : Ultrafilter X) : TopologicalSpace (Option X) where
  IsOpen U := IsOpen (some ⁻¹' U) ∧ (none ∈ U → some ⁻¹' U ∈ F)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, fun h ↦ inter_mem (hu.2 h.1) (hv.2 h.2)⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · rintro ⟨U, hU, hn⟩
      exact mem_of_superset ((h U hU).2 hn) (preimage_mono (subset_sUnion_of_mem hU))

/-- A Hausdorff space is H-closed if and only if every embedding into a
Hausdorff space of the same universe has closed image. -/
theorem iff_isClosed_range [T2Space X] :
    HClosedSpace X ↔ ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y] (f : X → Y),
      IsEmbedding f → IsClosed (range f) := by
  refine ⟨fun h _ _ _ _ hf ↦ h.quasiHClosed.isClosed_range hf.continuous, fun h ↦ ?_⟩
  refine of_quasiHClosed (QuasiHClosedSpace.iff_ultrafilter.mpr fun F ↦ ?_)
  by_contra! hn
  let := extension F
  have hinj : Function.Injective (some : X → Option X) := fun _ _ ↦ Option.some.inj
  have hop : IsOpenMap (some : X → Option X) := by
    intro U hu
    refine ⟨?_, ?_⟩
    · rw [hinj.preimage_image]
      exact hu
    · rintro ⟨_, _, he⟩
      cases he
  have sep (x : X) : ∃ U V : Set (Option X), IsOpen U ∧ IsOpen V ∧
      some x ∈ U ∧ none ∈ V ∧ Disjoint U V := by
    obtain ⟨U, hu, hx, hf⟩ := hn x
    have hc : IsOpen (some '' closure U)ᶜ := by
      refine ⟨?_, fun _ ↦ ?_⟩
      · rw [preimage_compl, hinj.preimage_image]
        exact isClosed_closure.isOpen_compl
      · rw [preimage_compl, hinj.preimage_image]
        exact Ultrafilter.compl_mem_iff_notMem.mpr hf
    refine ⟨_, _, hop _ hu, hc, mem_image_of_mem _ hx, ?_,
      disjoint_left.mpr fun z hz hzc ↦ hzc (image_mono subset_closure hz)⟩
    rintro ⟨_, _, he⟩
    cases he
  have : T2Space (Option X) := by
    constructor
    rintro (_ | x) (_ | y) hne
    · exact (hne rfl).elim
    · obtain ⟨U, V, hu, hv, hy, hn, hd⟩ := sep y
      exact ⟨V, U, hv, hu, hn, hy, hd.symm⟩
    · exact sep x
    · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (show x ≠ y from
        fun he ↦ hne (congrArg some he))
      exact ⟨_, _, hop _ hu, hop _ hv, mem_image_of_mem _ hx, mem_image_of_mem _ hy,
        disjoint_image_of_injective hinj hd⟩
  have he : IsOpenEmbedding (some : X → Option X) :=
    .of_continuous_injective_isOpenMap ⟨fun _ ho ↦ ho.1⟩ hinj hop
  have hc := h _ _ he.isEmbedding
  have hp : (none : Option X) ∈ closure (range some) := by
    refine mem_closure_iff.mpr fun U hu hU ↦ ?_
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (show some ⁻¹' U ∈ (F : Filter X) from hu.2 hU)
    exact ⟨some x, hx, mem_range_self _⟩
  rw [hc.closure_eq] at hp
  obtain ⟨_, he⟩ := hp
  cases he

end TopologyByExample.HClosedSpace
