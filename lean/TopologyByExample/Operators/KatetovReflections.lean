/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovSequences
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.Subspaces.Traces
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Reflection along the open inclusion in the Katětov extension

An original open set approaching an added point belongs to its trace.
In particular an added common closure point of a finite family of
original open sets already witnesses a nonempty intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

private theorem mem_trace {p : KatetovTrace X} {U : Set X} (ho : IsOpen U)
    (h : added p ∈ closure (base '' U)) : U ∈ p.representative := by
  by_contra hn
  have hw := open_insert (p.exterior ho fun hm ↦ hn (p.mem_iff.mp hm).2)
  obtain ⟨_, h, x, hx, rfl⟩ := mem_closure_iff.mp h _ hw (mem_insert _ _)
  exact embedding.injective.mem_set_image.mp (h.resolve_left (by simp)) (subset_closure hx)

/-- Any finite collection with a common closure point has one in the original space. -/
theorem reflect_superconnected [SuperconnectedSpace (KatetovExtension X)] :
    SuperconnectedSpace X := by
  constructor
  intro S hf hn ho
  have := hf.to_subtype
  have := hn.to_subtype
  obtain ⟨x | p, hx⟩ := SuperconnectedSpace.elim (fun i : S ↦ base '' i.val)
    (fun i ↦ embedding.isOpenMap _ (ho _ i.property).1) (fun i ↦ (ho _ i.property).2.image _)
  · refine ⟨x, fun U hu ↦ ?_⟩
    rw [embedding.isInducing.closure_eq_preimage_closure_image]
    exact hx ⟨U, hu⟩
  have hm : (⋂ U ∈ S, U) ∈ p.representative :=
    (biInter_mem hf).mpr fun U hu ↦ mem_trace (ho _ hu).1 (hx ⟨U, hu⟩)
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hm
  exact ⟨x, fun U hu ↦ subset_closure (mem_iInter₂.mp hx U hu)⟩

/-- Two open sets with disjoint closures retain disjoint closures. -/
theorem reflect_antiUrysohn [AntiUrysohnSpace (KatetovExtension X)] : AntiUrysohnSpace X := by
  constructor
  intro U V hu hn hv hm
  obtain ⟨x | p, h₁, h₂⟩ := AntiUrysohnSpace.meet _ _ (embedding.isOpenMap _ hu)
    (hn.image _) (embedding.isOpenMap _ hv) (hm.image _)
  · rw [embedding.isInducing.closure_eq_preimage_closure_image U,
      embedding.isInducing.closure_eq_preimage_closure_image V]
    exact ⟨x, h₁, h₂⟩
  obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem (inter_mem (mem_trace hu h₁) (mem_trace hv h₂))
  exact ⟨x, subset_closure hx, subset_closure hy⟩

/-- Countable π-character passes to open subspaces. -/
theorem reflect_piCharacter [CountablePiCharacter (KatetovExtension X)] : CountablePiCharacter X :=
  Subspaces.piCharacter_open embedding

/-- Countable tightness passes to subspaces. -/
theorem reflect_countablyTight [CountablyTightSpace (KatetovExtension X)] : CountablyTightSpace X :=
  CompactHausdorff.countablyTight_of_isEmbedding embedding.isEmbedding

/-- A small diagonal passes to continuously injected spaces. -/
theorem reflect_smallDiagonal (h : SmallDiagonal (KatetovExtension X)) : SmallDiagonal X :=
  SmallDiagonal.of_injective embedding.continuous embedding.injective h

/-- Convergent selections pass to a dense extension. -/
theorem selectivelySequential (h : SelectivelySequentiallyPseudocompactSpace X) :
    SelectivelySequentiallyPseudocompactSpace (KatetovExtension X) :=
  h.dense_image embedding.continuous dense

/-- A convergent subsequence of original points cannot approach an added point. -/
theorem reflect_selectivelySequential [T1Space X]
    (h : SelectivelySequentiallyPseudocompactSpace (KatetovExtension X)) :
    SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨u, hu, z, f, hf, ht⟩ := h (fun n ↦ base '' U n)
    (fun n ↦ embedding.isOpenMap _ (ho n)) (fun n ↦ (hn n).image _)
  choose v hv he using hu
  rw [show u = base ∘ v from (funext he).symm] at ht
  obtain ⟨x, rfl⟩ := range_seqClosed_of_t1 (x := base ∘ (v ∘ f)) (fun _ ↦ mem_range_self _) ht
  exact ⟨v, hv, x, f, hf, embedding.isEmbedding.tendsto_nhds_iff.mpr ht⟩

end TopologyByExample.KatetovExtension
