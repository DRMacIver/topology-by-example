/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditarilyParacompactSober

/-!
# Quasi-sobriety from compact open traces

If the open traces on an irreducible closed set are compact, their
nonempty saturations form a filtered family of compact saturated sets.
Well-filteredness gives a point of the closed set common to all those
saturations, hence a generic point. Hereditary paracompactness makes
the open traces compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [WellFilteredSpace X]

/-- In a well-filtered space an irreducible closed set whose relatively
open subsets are compact has a generic point. -/
theorem generic_of_compact_open_traces {S : Set X} (hi : IsIrreducible S) (hc : IsClosed S)
    (hk : ∀ U : Set X, IsOpen U → IsCompact (S ∩ U)) : ∃ x, IsGenericPoint x S := by
  let F := {K : Set X | ∃ U : Set X, IsOpen U ∧ (S ∩ U).Nonempty ∧ saturation (S ∩ U) = K}
  have hne : F.Nonempty := ⟨_, univ, isOpen_univ, by simpa using hi.nonempty, rfl⟩
  have hdir : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨U, hu, hsu, rfl⟩ _ ⟨V, hv, hsv, rfl⟩
    refine ⟨_, ⟨U ∩ V, hu.inter hv, hi.2 U V hu hv hsu hsv, rfl⟩, ?_, ?_⟩
    · exact fun _ hx W hw ↦ hx W ⟨hw.1, fun _ h ↦ hw.2 ⟨h.1, h.2.1⟩⟩
    · exact fun _ hx W hw ↦ hx W ⟨hw.1, fun _ h ↦ hw.2 ⟨h.1, h.2.2⟩⟩
  have hcs : ∀ K ∈ F, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨U, hu, -, rfl⟩
    exact ⟨IsCompact.saturation (hk U hu), isSaturated_saturation _⟩
  have hmeet : ¬ ⋂₀ F ⊆ Sᶜ := by
    intro hn
    obtain ⟨_, ⟨_, -, ⟨x, hx, hu⟩, rfl⟩, hsub⟩ :=
      WellFilteredSpace.exists_subset_of_sInter_subset F hne hdir hcs _ hc.isOpen_compl hn
    exact hsub (subset_saturation _ ⟨hx, hu⟩) hx
  obtain ⟨x, hx, hs⟩ := not_subset.mp hmeet
  refine ⟨x, isGenericPoint_def.mpr (Subset.antisymm
    (hc.closure_subset_iff.mpr (singleton_subset_iff.mpr (not_not.mp hs))) ?_)⟩
  intro y hy
  refine mem_closure_iff.mpr fun U hu hyu ↦ ⟨x, ?_, rfl⟩
  exact hx _ ⟨U, hu, ⟨y, hy, hyu⟩, rfl⟩ U ⟨hu, inter_subset_right⟩

/-- Every hereditarily paracompact well-filtered space is quasi-sober. -/
theorem quasiSober_of_hereditarilyParacompact_wellFiltered [HereditarilyParacompactSpace X] :
    QuasiSober X := by
  refine ⟨fun {S} hi hc ↦ generic_of_compact_open_traces hi hc fun U hu ↦ ?_⟩
  have : ParacompactSpace (S ∩ U : Set X) := HereditarilyParacompactSpace.out _
  have : PreirreducibleSpace (S ∩ U : Set X) := Subtype.preirreducibleSpace
    (HereditarilyParacompactSober.isPreirreducible_inter_isOpen hi.2 hu)
  exact isCompact_iff_compactSpace.mpr
    HereditarilyParacompactSober.compactSpace_of_paracompact_preirreducible

end TopologyByExample
