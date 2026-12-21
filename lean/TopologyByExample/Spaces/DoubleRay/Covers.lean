/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.Refinements
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Dense unions and open covers in the space with two wings

The two wings together are dense when the base is nonempty. One can
cover them by choosing at most two members of any open cover. The closed
base can obstruct the existence of a point-countable open refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space

variable {X : Type} [TopologicalSpace X]

private theorem dense_of_wings [Nonempty X] {S : Set (Space X)}
    (hd : ∀ b, Dense (wing b ⁻¹' S)) : Dense S := by
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  have hw : ∃ b, (wing b ⁻¹' U).Nonempty := by
    obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨(x | ⟨b, x⟩ | ⟨b, i⟩), hx⟩ := hu
    · exact ⟨false, x, (wing_base false x).mem_open ho hx⟩
    · exact ⟨b, x, hx⟩
    · exact ⟨b, x₀, cap_sub ho hx (wing_mem_cap.mpr rfl)⟩
  obtain ⟨b, hb⟩ := hw
  obtain ⟨x, hx, hs⟩ := (hd b).inter_open_nonempty _ (ho.preimage (wing_cont b)) hb
  exact ⟨wing b x, hx, hs⟩

/-- Choosing one member containing a pole on each side gives dense union. -/
theorem weaklyLindelof [Nonempty X] : WeaklyLindelofSpace (Space X) := by
  constructor
  intro U ho hc
  have hp (b : Bool) : ∃ V ∈ U, pole b false ∈ V :=
    mem_sUnion.mp (by rw [hc]; trivial)
  choose V hv hm using hp
  refine ⟨range V, forall_mem_range.mpr hv, countable_range _, dense_of_wings fun b ↦ ?_⟩
  exact dense_univ.mono fun x _ ↦
    mem_sUnion.mpr ⟨V b, mem_range_self _, cap_sub (ho _ (hv b)) (hm b) (wing_mem_cap.mpr rfl)⟩

/-- Open dense sets restrict to open dense sets on each wing. -/
theorem baire [Nonempty X] [BaireSpace X] : BaireSpace (Space X) := by
  constructor
  intro U ho hd
  refine dense_of_wings fun b ↦ ?_
  rw [preimage_iInter]
  exact dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage (wing_cont b))
    (fun n ↦ (hd n).preimage (wing_open b))

/-- A noncompact countably compact closed base precludes meta-Lindelöfness. -/
theorem not_metaLindelof [CountablyCompactSpace X] [NoncompactSpace X] :
    ¬MetaLindelofSpace (Space X) := by
  intro h
  apply NoncompactSpace.noncompact_univ (X := X)
  apply base_emb.isEmbedding.isCompact_iff.mpr
  exact compact_of_meta (by rw [image_univ]; exact base_emb.isClosed_range)
    (CountablyCompactSpace.isCountablyCompact_univ.image base_cont)

end TopologyByExample.DoubleRay
