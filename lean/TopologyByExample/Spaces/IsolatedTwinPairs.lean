/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinBasic

/-!
# Clopen sets of ordered twin pairs

The unequal pairs with the same code lie in the discrete part of
the square. The local injectivity of the projection separates them
from the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Filter Topology TwinPatches Cardinal

variable (D : Data)

/-- Ordered pairs of different points with the same code. -/
def pairs : Set (D.Space × D.Space) := {z | D.code z.1 = D.code z.2 ∧ z.1 ≠ z.2}

theorem pair_extra {z : D.Space × D.Space} (h : z ∈ D.pairs) : D.code z.1 ∈ D.extra :=
  Classical.byContradiction fun hn ↦ h.2 (D.unique h.1 hn)

theorem isolated_pair {z : D.Space × D.Space} (h : z ∈ D.pairs) :
    IsOpen ({z} : Set (D.Space × D.Space)) := by
  have he := D.pair_extra h
  simpa only [Set.singleton_prod_singleton, Prod.mk.eta] using
    (D.isolated z.1 he).prod (D.isolated z.2 (h.1 ▸ he))

theorem closed_pairs : IsClosed D.pairs := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro ⟨x, y⟩ hn
  by_cases h : D.code x = D.code y
  · obtain rfl : x = y := Classical.byContradiction fun e ↦ hn ⟨h, e⟩
    let V := (Subtype.val : D.Space → D.system.Space) ⁻¹' D.system.sheet x.val.val
    have ho : IsOpen V := (D.system.open_sheet _).preimage continuous_subtypeVal
    have hx : x ∈ V := D.system.sheet_mem _
    exact mem_of_superset ((ho.prod ho).mem_nhds ⟨hx, hx⟩)
      fun z hz e ↦ e.2 (Subtype.ext (D.system.sheet_inj _ hz.1 hz.2 e.1))
  have hc := isClosed_eq (D.continuous_code.comp (continuous_fst (Y := D.Space)))
    (D.continuous_code.comp continuous_snd)
  exact mem_of_superset (hc.isOpen_compl.mem_nhds h) fun _ hh e ↦ hh e.1

theorem clopen_of_subset_pairs {S : Set (D.Space × D.Space)} (hs : S ⊆ D.pairs) :
    IsClopen S := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_), isOpen_iff_mem_nhds.mpr ?_⟩
  · intro z hz
    by_cases he : z ∈ D.pairs
    · exact mem_of_superset ((D.isolated_pair he).mem_nhds (mem_singleton _))
        (singleton_subset_iff.mpr hz)
    exact mem_of_superset (D.closed_pairs.isOpen_compl.mem_nhds he) (compl_subset_compl.mpr hs)
  intro z hz
  exact mem_of_superset ((D.isolated_pair (hs hz)).mem_nhds (mem_singleton _))
    (singleton_subset_iff.mpr hz)

theorem clopen_pairs : IsClopen D.pairs := D.clopen_of_subset_pairs Subset.rfl

theorem square_discrete :
    ∃ S : Set (D.Space × D.Space), IsClopen S ∧ IsDiscrete S ∧ #S = #D.extra := by
  let f (a : D.extra) := (D.lower a.val, D.upper a)
  have hi : Function.Injective f := fun _ _ e ↦ D.upper_injective (congrArg Prod.snd e)
  have hs : range f ⊆ D.pairs := by
    rintro _ ⟨a, rfl⟩
    exact ⟨rfl, D.different a⟩
  refine ⟨_, D.clopen_of_subset_pairs hs, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_,
    mk_range_eq _ hi⟩
  intro z hz
  exact ⟨_, D.isolated_pair (hs hz), inter_eq_left.mpr (singleton_subset_iff.mpr hz)⟩

end TopologyByExample.IsolatedTwins.Data
