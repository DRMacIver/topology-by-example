/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.PiWeight
public import TopologyByExample.Theorems.CoreCube.RowPattern
public import TopologyByExample.Theorems.CoreCube.Pointwise
public import TopologyByExample.Theorems.CoreCube.SiteExtension
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Convergence tests that force uniform cutoffs

In the presence of both arrangements of active sites, three convergence
properties force the uniform choice and hence a countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CoreCube.RowPattern

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]
  (h : RowPattern A)

include h

/-- Any one of the three tests excludes the pointwise choice of cutoffs. -/
theorem uniform_of_convergence (hc : Alpha.Space .four (Space A S T) ∨
    FanTightness .fin (Space A S T) ∨ RadialSpace (Space A S T)) : A.uniform = true := by
  by_contra hn
  have hu := Bool.eq_false_iff.mpr hn
  obtain ⟨_, _, hi, ha, hb⟩ := h.predecessors
  rcases hc with hα | hf | hr
  · exact Space.not_alpha_four hu hi ha hb hα
  · exact Space.not_fanTightness hu hi ha hb hf
  · obtain ⟨_, _, hD, hd, hs⟩ := h.accumulation
    exact Space.not_radial hu hD hd hs hr

/-- For a second countable base all three tests force countable π-character. -/
theorem pi_character_of_convergence [SecondCountableTopology A.B]
    (hc : Alpha.Space .four (Space A S T) ∨ FanTightness .fin (Space A S T) ∨
      RadialSpace (Space A S T)) : CountablePiCharacter (Space A S T) :=
  Space.pi_weight_iff_character.mp (Space.pi_weight (h.uniform_of_convergence hc))

end TopologyByExample.CoreCube.RowPattern

namespace TopologyByExample.CoreCube.SiteExtension

open Set Topology

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

include L

/-- The images of the original π-basic sets are still a π-base. -/
theorem pi_weight (h : CountablePiWeight (Bare A)) : CountablePiWeight Y := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.image L.i)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨L.emb.isOpenMap _ (hb b hbb).1, (hb b hbb).2.image L.i⟩
  · rintro U hu ⟨y, hy⟩
    obtain ⟨b, hbb, hbu⟩ := hr _ (hu.preimage L.emb.continuous) ⟨_, (L.gen y).mem_open hu hy⟩
    exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hbu⟩

/-- All three tests restrict to the open row space. -/
theorem pi_character_of_convergence [SecondCountableTopology A.B] (h : RowPattern A)
    (hc : Alpha.Space .four Y ∨ FanTightness .fin Y ∨ RadialSpace Y) :
    CountablePiCharacter Y := by
  have hu : A.uniform = true := by
    apply h.uniform_of_convergence (S := Empty) (T := Empty)
    rcases hc with hα | hf | hr
    · exact Or.inl (Alpha.of_embedding L.emb.isEmbedding)
    · exact Or.inr (Or.inl (FanTightness.of_isEmbedding L.emb.isEmbedding hf))
    · exact Or.inr (Or.inr (CompactHausdorff.radialSpace_of_embedding L.emb.isEmbedding))
  have := L.pi_weight (Space.pi_weight hu)
  exact CountablePiWeight.character

end TopologyByExample.CoreCube.SiteExtension
