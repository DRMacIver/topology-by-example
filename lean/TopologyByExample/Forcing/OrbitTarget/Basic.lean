/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Flips
public import TopologyByExample.Forcing.OrbitTree.Basic
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# A shared set of promises

Take the union of the positive requests along the permitted finite changes
of the branch. A change of reference branch together with the corresponding
reindexing of the requests preserves this set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTarget

open TransitiveModel Orbit OrbitTree

/-- The labels of the successor nodes requested by the diagonal of the respective relation. -/
@[expose] def target (V : Set ZFSet.{u}) [TransitiveModel V] (b C z S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ g ∈ finSubsetsIn V (aleph1In V), g ⊆ C ∧ ∃ ξ ∈ aleph1In V,
    x = apply z (node (add b g) ξ) ∧ ZFSet.pair ξ ξ ∈ apply S g) (ran z)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b C z S S' h : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

theorem target_mem (hb : b ∈ V) (hc : C ∈ V) (hz : z ∈ V) (hs : S ∈ V) :
    target V b C z S ∈ V := by
  have hw := aleph1In_mem (M := V)
  have hf := finSubsetsIn_mem hw
  refine sep_mem_of_definable ?_ (ran_mem hz)
  unfold node add
  zfdef [LabelCovers.def_sdiff (V := V)] <;> exact LabelCovers.closed_sdiff

theorem target_subset : target V b C z S ⊆ ran z := ZFSet.sep_subset

/-- Shifting by a permitted change reindexes the witnesses by a bijection. -/
theorem target_translate (hh : h ∈ Γ) (hc : h ⊆ C)
    (he : ∀ g ∈ Γ, g ⊆ C → apply S' g = apply S (add g h)) :
    target V (add b h) C z S' = target V b C z S := by
  refine ZFSet.ext fun x ↦ ?_
  rw [target, target, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨g, hg, hgc, ξ, hξ, rfl, hξg⟩
    exact ⟨_, add_fin aleph1In_mem hg hh, add_sub hgc hc, ξ, hξ,
      by rw [add_assoc, add_comm h g], by rwa [← he g hg hgc]⟩
  rintro ⟨g, hg, hgc, ξ, hξ, rfl, hξg⟩
  have hgh := add_fin aleph1In_mem hg hh
  have hs := add_sub hgc hc
  exact ⟨_, hgh, hs, ξ, hξ, by rw [add_assoc, add_comm g h, add_left_cancel],
    by rwa [he _ hgh hs, add_right_cancel]⟩

end TopologyByExample.Forcing.OrbitTarget
