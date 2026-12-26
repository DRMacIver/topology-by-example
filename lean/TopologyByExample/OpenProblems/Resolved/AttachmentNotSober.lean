/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.UniformAttachmentFans
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A biconnected space which is neither pseudocompact nor sober

Attach a free ultrafilter on the natural numbers to a family of punctured Knaster–Kuratowski fans
along their upper bands. The library shows that the resulting space is biconnected and has an
unbounded continuous real function. The points carrying the ultrafilter form an irreducible set,
and the closure of this set has no generic point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.AttachmentNotSober

open UltrafilterAttachment

/-- The attachment of a free ultrafilter is not sober. -/
theorem not_soberSpace {A D : Type} [Nonempty A] [TopologicalSpace D] {F : Ultrafilter A}
    (hF : ∀ a, {a}ᶜ ∈ F) (K : Set D) : ¬ SoberSpace (UltrafilterAttachment F K) := by
  intro _
  have hopen {B : Set A} (hB : B ∈ F) : IsOpen (core (F := F) (K := K) '' B) := by
    refine isOpen_iff.mpr ⟨?_, fun x hx _ ↦ mem_of_superset hB (subset_preimage_image _ _)⟩
    convert isOpen_empty
    refine eq_empty_of_forall_notMem ?_
    rintro d ⟨a, -, h⟩
    exact Sum.inl_ne_inr h
  have hirr : IsIrreducible (range (core (F := F) (K := K))) := by
    refine ⟨range_nonempty _, ?_⟩
    rintro U V hU hV ⟨_, ⟨a, rfl⟩, ha⟩ ⟨_, ⟨b, rfl⟩, hb⟩
    obtain ⟨c, hcU, hcV⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem ((isOpen_iff.mp hU).2 _ ha trivial) ((isOpen_iff.mp hV).2 _ hb trivial))
    exact ⟨core c, mem_range_self c, hcU, hcV⟩
  obtain ⟨g, hg⟩ := QuasiSober.sober hirr.closure isClosed_closure
  have hspec (b : A) : g ⤳ core b :=
    specializes_iff_mem_closure.mpr (hg.symm ▸ subset_closure (mem_range_self b))
  rcases g with a | d
  · obtain ⟨b, hb⟩ := Ultrafilter.nonempty_of_mem (hF a)
    obtain ⟨c, hc, h⟩ := (hspec b).mem_open (hopen (hF a)) (mem_image_of_mem _ hb)
    exact hc (Sum.inl.inj h)
  · obtain ⟨a⟩ := ‹Nonempty A›
    obtain ⟨c, -, h⟩ := (hspec a).mem_open (hopen univ_mem) (mem_image_of_mem _ (mem_univ a))
    exact Sum.inl_ne_inr h

/-- There is a biconnected space with an unbounded continuous real function which is not sober. -/
public theorem op10425 : FrontierMined.Curated100Frontier10425 :=
  ⟨UltrafilterAttachment (hyperfilter ℕ) bands, inferInstance, bands_biconnected,
    bands_not_pseudocompact, not_soberSpace
      (fun a ↦ hyperfilter_le_cofinite (finite_singleton a).compl_mem_cofinite) _⟩

end TopologyByExample.OpenProblems.Resolved.AttachmentNotSober
