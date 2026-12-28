/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionPatches
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Small deletions in a Polish square

Punctured rectangles give both a local base of connected
sets below the continuum and a global obstruction to dispersion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PerfectSpace X] [PolishSpace X]
  {κ : Cardinal.{0}}

theorem no_dispersion [ConnectedSpace X] :
    ¬HasCountableDispersionSet (Space (X × X) κ) := by
  intro hd
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  let p := toBase (J := ideal (X × X) κ)
  have he : #(p '' D) < 𝔠 :=
    (le_aleph0_iff_set_countable.mpr (hc.image p)).trans_lt aleph0_lt_continuum
  have hh : IsPreconnected Dᶜ := by
    simpa only [p, univ_prod_univ, ← compl_eq_univ_sdiff, preimage_compl,
      preimage_image_eq _ p.injective] using
        (punctured_patch (κ := κ) isOpen_univ isOpen_univ isConnected_univ
          isConnected_univ he)
  have hs := hc.union (ht Dᶜ Subset.rfl hh).countable
  rw [union_compl_self] at hs
  have hi : Function.Injective (fun x : X ↦ p.symm (x, x)) :=
    fun x y h ↦ congrArg Prod.fst (p.symm.injective h)
  have hu : (Set.univ : Set X).Countable :=
    (hs.preimage hi).mono fun _ _ ↦ mem_univ _
  exact aleph0_lt_continuum.not_ge ((big_open isOpen_univ (univ_nonempty (α := X))).ge.trans
    (le_aleph0_iff_set_countable.mpr hu))

theorem local_small [LocallyConnectedSpace X] (hk : κ < 𝔠) :
    LocallyConnectedSpace (Space (X × X) κ) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x W hw ↦ ?_
  obtain ⟨P, hp, hx, E, he, hx', hs⟩ := IdealRefinement.mem_nhds_iff.mp hw
  obtain ⟨A, ha, B, hb, ht⟩ := mem_nhds_prod_iff.mp (hp.mem_nhds hx)
  have hc := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace X)
  obtain ⟨U, hu, ho, hxu, huc⟩ := hc _ _ ha
  obtain ⟨V, hv, ho', hxv, hvc⟩ := hc _ _ hb
  have hn : toBase x ∈ U ×ˢ V \ E := ⟨⟨hxu, hxv⟩, hx'⟩
  exact ⟨_, (preimage_mono (sdiff_subset_sdiff_left ((prod_mono hu hv).trans ht))).trans hs,
    isOpen_diff (ho.prod ho') he, hn, ⟨x, hn⟩, punctured_patch ho ho' huc hvc
      ((mem_ideal.mp he).2.trans_lt (max_lt aleph0_lt_continuum hk))⟩

end TopologyByExample.ThinDeletion
