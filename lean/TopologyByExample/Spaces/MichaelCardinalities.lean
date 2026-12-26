/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelCovers
public import TopologyByExample.Theorems.GridProperties

/-!
# Cardinalities of Michael modifications

A continuum of isolated points gives the exact size of a modification
of a second-countable T₀ space, as well as several obstructions to
covering and countability properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open Cardinal

variable {X : Type} {D L : Set X}

/-- Continuum many points of the second set lie outside the first. -/
def Large (D L : Set X) : Prop := #↥(L \ D) = 𝔠

/-- Such a modification has uncountably many isolated points. -/
theorem Large.uncountable (h : Large D L) : ¬(isolated D L).Countable := by
  intro hc
  have he := hc.image out
  rw [image_isolated] at he
  exact aleph0_lt_continuum.not_ge ((show #↥(L \ D) = 𝔠 from h).ge.trans he.le_aleph0)

variable [TopologicalSpace X]

/-- The CH size calculation for a Luzin set survives deleting a countable subset. -/
theorem large_of_luzin [SecondCountableTopology X] [T0Space X] (hc : D.Countable)
    (hl : IsLuzinSet L) (hCH : continuum.{0} = aleph 1) : Large D L := by
  have hs : ¬(L \ D).Countable := by
    intro hu
    exact hl.not_countable ((hu.union hc).mono
      (fun _ hy ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hy, hn⟩))
  exact (hl.mono sdiff_subset hs).cardinalityContinuum_of_ch hCH

/-- The injection into the ambient space gives the matching upper bound. -/
theorem cardinality [SecondCountableTopology X] [T0Space X] (h : Large D L) :
    #(Space D L) = 𝔠 := by
  apply le_antisymm ((mk_le_of_injective injective_out).trans
    cardinal_mk_le_continuum_of_secondCountable_t0)
  rw [← show #↥(L \ D) = 𝔠 from h]
  exact mk_le_mk_of_subset (show L \ D ⊆ D ∪ L from
    sdiff_subset.trans subset_union_right)

omit [TopologicalSpace X] in
/-- The carrier contains the isolated part. -/
theorem Large.not_countable (h : Large D L) : ¬Countable (Space D L) :=
  fun _ ↦ h.uncountable (to_countable _)

/-- There is at least one isolated point. -/
theorem Large.hasIsolatedPoint (h : Large D L) : HasIsolatedPoint (Space D L) := by
  have hi : (isolated D L).Nonempty :=
    Set.ne_empty_iff_nonempty.mp fun he ↦ h.uncountable (by rw [he]; exact countable_empty)
  obtain ⟨p, hp⟩ := hi
  exact ⟨p, open_singleton hp⟩

/-- The isolated subspace does not have a countable subcover by singletons. -/
theorem Large.not_hereditarilyLindelof (h : Large D L) :
    ¬HereditarilyLindelofSpace (Space D L) := by
  intro _
  exact h.uncountable ((HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete
    (discrete_of_subset Subset.rfl))

/-- The retained closed subspace cannot be Gδ in this case. -/
theorem Large.not_gdeltaSpace (h : Large D L) (hc : Concentrated D L) :
    ¬GDeltaSpace (Space D L) :=
  MichaelModification.not_gdeltaSpace h.uncountable hc

/-- The uncountably many open singletons all have to meet any dense set. -/
theorem Large.not_separable (h : Large D L) : ¬SeparableSpace (Space D L) := by
  intro _
  obtain ⟨S, hs, hd⟩ := exists_countable_dense (Space D L)
  refine h.uncountable (hs.mono fun p hp ↦ ?_)
  obtain ⟨q, hq, h⟩ := hd.inter_open_nonempty {p} (open_singleton hp) ⟨p, rfl⟩
  exact mem_singleton_iff.mp hq ▸ h

end TopologyByExample.MichaelModification
