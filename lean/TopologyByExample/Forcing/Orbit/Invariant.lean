/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Saturate
public import TopologyByExample.Forcing.Boolean.Reading.NiceName

/-!
# Reading invariant subsets in the smaller extension

Use the same antichain for each membership test. A positive decision met
in any one of the translated filters gives membership in the common set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I A C X g : ZFSet.{u}}
  {G : Set ZFSet.{u}}

namespace Action

theorem sat_move (a : Action P I A) (hg : g ∈ finSubsetsIn M.carrier I) (hs : g ⊆ C) :
    saturation P I A C (move P A g G) = saturation P I A C G := by
  refine Set.ext fun p ↦ ?_
  constructor
  · rintro ⟨h, hh, hhc, hp⟩
    exact ⟨_, add_fin a.indices hh hg, add_sub hhc hs, by rwa [← a.move_mul hh hg]⟩
  rintro ⟨h, hh, hhc, hp⟩
  have hf := add_fin a.indices hh hg
  exact ⟨_, hf, add_sub hhc hs, by rwa [a.move_mul hf hg, add_right_cancel]⟩

/-- Any invariant reading of a subset of a ground set belongs to the orbit extension. -/
theorem invariant (a : Action P I A) (hc : C ∈ M.carrier) (hG : IsGeneric P G)
    (τ : P.Name) (hx : X ∈ M.carrier) (hs : τ.eval hG ⊆ X)
    (he : ∀ g, ∀ hg : g ∈ finSubsetsIn M.carrier I, g ⊆ C →
      τ.eval (a.generic hg hG) = τ.eval hG) :
    τ.eval hG ∈ (M.extend _ (a.sat_generic hc hG)).carrier := by
  obtain ⟨b, hb⟩ := τ.exists_nice hx
  let L := genericSet (a.preorder hc) (saturation P I A C G)
  let V := M.extend _ (a.sat_generic hc hG)
  have hmv : M.carrier ⊆ V.carrier := subset_genericExtension _ (a.sat_generic hc hG).one_mem
  have hL : L ∈ V.carrier := genericSet_mem_genericExtension _ (a.sat_generic hc hG).toIsFilter
  have hbm := hmv b.mem
  let Y := ZFSet.sep (fun x ↦ ∃ p ∈ L, p ∈ apply b.table x) X
  have hy : Y ∈ V.carrier := sep_mem_of_definable (by zfdef) (hmv hx)
  have eq : τ.eval hG = Y := by
    refine ZFSet.ext fun x ↦ ?_
    constructor
    · intro h
      have h' : x ∈ b.asName.eval hG := by rw [hb]; exact ZFSet.mem_inter.mpr ⟨hs h, h⟩
      obtain ⟨hx', p, hp, hp'⟩ := (b.mem_eval hG).mp h'
      exact ZFSet.mem_sep.mpr ⟨hx', p, (mem_genericSet (a.sat_generic hc hG).subset).mpr
        (a.sub_sat hG hp), hp'⟩
    intro h
    obtain ⟨hx', p, hp, hp'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨g, hg, hgc, hp⟩ := (mem_genericSet (a.sat_generic hc hG).subset).mp hp
    have h' := (b.mem_eval (a.generic hg hG)).mpr ⟨hx', p, hp, hp'⟩
    rw [hb, he g hg hgc] at h'
    exact (ZFSet.mem_inter.mp h').2
  exact eq.symm ▸ hy

end Action

end TopologyByExample.Forcing.Orbit
