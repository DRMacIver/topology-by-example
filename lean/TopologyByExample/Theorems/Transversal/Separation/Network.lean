/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.FiniteCover
import all TopologyByExample.Theorems.Transversal.Network

/-!
# Countable separation and countable cs*-networks

On a countable support all finite deletions of the separators still
form a countable family. Deleting the points outside a prescribed open
neighbourhood turns an almost separator into a network member.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- Finite deletions of separators give a countable family covering almost
all of any prescribed converging set inside a specified neighbourhood. -/
theorem cover_of_separated (hd : D.Countable)
    (hs : CountablySeparated (converging x D) (avoiding x D)) :
    ∃ L : Set (Set X), L.Countable ∧ ∀ U : Set X, IsOpen U → x ∈ U →
      ∀ A ⊆ D, Converges x A → ∃ W ∈ L, W ⊆ U ∧ (A \ W).Finite := by
  let f : D → X := Subtype.val
  have : Countable D := hd.to_subtype
  obtain ⟨L, hl, hw⟩ := hs
  let trims (W : Set D) := (fun C ↦ f '' (W \ C)) '' {C : Set D | C.Finite}
  have ht (W) : (trims W).Countable := Countable.ofPred_finite.image _
  refine ⟨⋃ W ∈ L, trims W, hl.biUnion (fun W _ ↦ ht W), ?_⟩
  intro U hu hx A ha hc
  have hA : f ⁻¹' A ∈ converging x D := by
    change Converges x (f '' (f ⁻¹' A))
    rwa [image_preimage_eq_of_subset (show A ⊆ range f from fun z hz ↦ ⟨⟨z, ha hz⟩, rfl⟩)]
  have hB : f ⁻¹' Uᶜ ∈ avoiding x D := ⟨U, hu, hx, fun _ hz ↦ hz⟩
  obtain ⟨W, hm, hf, hg⟩ := hw _ hA _ hB
  let C := f ⁻¹' Uᶜ ∩ W
  refine ⟨f '' (W \ C), mem_iUnion₂.mpr ⟨W, hm, C, hg, rfl⟩, ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact by_contra fun hn ↦ hz.2 ⟨hn, hz.1⟩
  refine ((hf.image f).union (hg.image f)).subset ?_
  intro z hz
  let y : D := ⟨z, ha hz.1⟩
  by_cases hy : y ∈ W
  · exact .inr ⟨y, by_contra fun hn ↦ hz.2 ⟨y, ⟨hy, hn⟩, rfl⟩, rfl⟩
  exact .inl ⟨y, ⟨hz.1, hy⟩, rfl⟩

/-- Trim the finite excess of each separator to obtain a countable network. -/
theorem network_of_separated (hd : D.Countable)
    (hs : CountablySeparated (converging x D) (avoiding x D)) :
    ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L := by
  obtain ⟨L, hl, hw⟩ := cover_of_separated hd hs
  refine ⟨L, hl, fun U hu hx A ha hi hc ↦ ?_⟩
  obtain ⟨W, hm, hU, hf⟩ := hw U hu hx A ha hc
  exact ⟨W, hm, hU, (hi.sdiff hf).mono fun _ (hz : _ ∈ A \ (A \ W)) ↦
    ⟨by_contra fun hn ↦ hz.2 ⟨hz.1, hn⟩, hz.1⟩⟩

/-- On a countable support, separating the converging sets from the sets
missing a neighbourhood is equivalent to a countable cs*-network there. -/
theorem separated_iff_network (hd : D.Countable) :
    CountablySeparated (converging x D) (avoiding x D) ↔
      ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L :=
  ⟨network_of_separated hd, fun ⟨_, hl, hw⟩ ↦ separated_of_network hl hw⟩

/-- Separating from the full orthogonal is always sufficient. -/
theorem network_of_separated_orth (hd : D.Countable)
    (hs : CountablySeparated (converging x D) (orth (converging x D))) :
    ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L :=
  network_of_separated hd (hs.mono_right (avoiding_subset_orth x D))

end TopologyByExample.Alpha.Transversal.Separation
