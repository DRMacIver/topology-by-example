/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Stages
public import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.FilledTowers.Orbit.Separation
import TopologyByExample.Forcing.FilledTowers.Orbit.Transport
import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.Preservation.CCC

/-!
# The early points form an uncountable `Q`-set

A late name for each subfamily is used at a coding stage. At the identity,
the signs are exactly membership in that subfamily. The initial segments of
the points have been fixed since the end of the early stages, so the
separating code at that stage also works in the final extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book Hechler

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {β R X : ZFSet.{u}}
  {G : Set ZFSet.{u}} (h : Follows c B)

include h

private theorem identity (hβ : β ∈ aleph2In M.carrier)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G)
    (ht : c.Tables (B.ext β G) (aleph1In M.carrier) β (B.gset β G) R X)
    {i : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) :
    Sign R ∅ i ↔ ZFSet.pair ∅ i ∈ fsEvalRel M.carrier (c.proposal β) (B.gset β G) := by
  have h0 := h.table.blocks.empty
  have hm := h.carries β ∅ h0
  obtain ⟨H, hh, hp⟩ := h.exists_image h0 hm (B.index_lt hβ) hg
  obtain rfl := Config.eq_of_zero (B.index_lt hβ) hg hh hp
  rw [ht.2.2.1 _ h0 _ hi, h.voted_iff hm (B.index_lt hβ) hg hg hp h0, mem_fsEvalRel,
    and_iff_right (omega_subset_aleph1In ZFSet.omega_zero), and_iff_right hi]
  rfl

private theorem stable (hg : IsGeneric (B.poset B.index_top) G)
    (hβ : β ∈ aleph2In M.carrier) (ho : β ∉ aleph1In M.carrier)
    {i : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) :
    c.L.point (B.gset β (B.res G β)) ∅ i =
      c.L.point (B.gset (aleph2In M.carrier) G) ∅ i := by
  have hj := B.index_lt hβ
  have hs := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hj hs hg
  have hu := ((B.index_ordinal hj).notMem_iff_subset isOrdinal_aleph1In).mp ho
  have he : c.L.Acts (aleph1In M.carrier) ∅ (B.gset β (B.res G β))
      (B.gset (aleph2In M.carrier) G) := by
    intro j hj' n hn
    have hm := hu (apply_mem_codomain h.layout.stage.1 (ZFSet.pair_mem_prod.mpr ⟨hj', hn⟩))
    have h1 := omega_subset_aleph1In (M := M.carrier) (zfNat_mem_omega 1)
    simp only [Layout.Value, toggle_empty, iff_false, not_not]
    change Seen _ _ (zfNat 1) ↔ Seen _ _ (zfNat 1)
    rw [seen_iff hj hk h1, seen_iff B.index_top hg h1, coord_res B.index_top hj hs hg hm]
  simpa only [mix_empty] using he.point_eq h.table.blocks hi ∅

/-- The final extension has an uncountable `Q`-set. -/
theorem qSet (hg : IsGeneric (B.poset B.index_top) G) :
    ExistsQSetIn (M.extend _ hg).carrier := by
  have := ext_model B.index_top hg
  have hm := subset_ext B.index_top hg
  have e1 : aleph1In (B.ext (aleph2In M.carrier) G) = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (B.hasCCC B.index_top) hg
  obtain ⟨x, A, ha, he⟩ := Layout.exists_codes (h.inside.up hm)
    (e1.symm ▸ h.layout) (gset_mem_ext B.index_top hg) (e1.symm ▸ h.table.blocks)
  refine ha.existsQSetIn_of_separating (fun _ h ↦ h) rfl fun S hS _ hs ↦ ?_
  rw [e1] at hs
  obtain ⟨F, hf, γ, hγ, hn⟩ := Avoid.exists_row_name M B.mem B.func hg hS hs
  obtain ⟨β, hβ, hγβ, ht, ho, hf', hq⟩ := h.late _ hf _ ZFSet.omega_zero _ hγ
  have hj := B.index_lt hβ
  have hu := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hj hu hg
  have := ext_model hj hk
  obtain ⟨R, hr, X, hx', hx, hw⟩ := h.coding _ hβ ⟨ht, ho, hq⟩ _ hk
  have hX := h.layout.gives_iff.mp hx.2.2.2
  have hH := coord_generic B.index_top hg hβ (h.good hβ)
  refine ⟨_, selected_mem (hm aleph1In_mem) (hm h.group) (hm h.codes)
    (ext_res_subset B.index_top hj hu hg hr) (coord_mem_ext B.index_top hg hβ), fun i hi ↦ ?_⟩
  have hi' : i ∈ aleph1In M.carrier := e1 ▸ hi
  have e : ZFSet.pair ∅ i ∈ S ↔ Sign R ∅ i := by
    rw [h.identity hβ hk hx hi', hf', ← hn β hβ hγβ]
    rfl
  have hk' := subset_ext hj hk
  rw [e, hw.separates h.table (ccc_aleph1In_eq M _ (B.hasCCC hj) hk).symm
    (hk' h.group) (hk' h.codes) hr hx'
    h.layout (h.inside.up hk') (gset_mem_ext hj hk) hX hH hi']
  refine not_congr ⟨fun ht ↦ ht.mono fun k hk' e ↦ ⟨e.1, ?_⟩,
    fun ht ↦ ht.mono fun k hk' e ↦ ⟨e.1, ?_⟩⟩
  · rw [ha.mem_iff _ hi, he _ hi, ← h.stable hg hβ ho hi']
    exact (hX _ h.table.blocks.empty _ hi' _ hk').mp e.2
  rw [hX _ h.table.blocks.empty _ hi' _ hk', h.stable hg hβ ho hi', ← he _ hi]
  exact (ha.mem_iff _ hi _).mp e.2

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
