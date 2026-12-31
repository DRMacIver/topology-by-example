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
import TopologyByExample.Forcing.Sequence.Binary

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

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {β : ZFSet.{u}}
  {G : Set ZFSet.{u}} (h : Follows c B)

include h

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
theorem qSet (hlists : c.Lists M) (hsw : c.switch ≠ ∅ → c.switch = insert ∅ ∅)
    (hg : IsGeneric (B.poset B.index_top) G) :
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
  obtain ⟨β, hβ, hγβ, ht, ho, hf', hq⟩ := hlists _ hf _ ZFSet.omega_zero _ hγ
  have hj := B.index_lt hβ
  have hu := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hj hu hg
  have := ext_model hj hk
  have ht' : c.Task β := fun e ↦ empty_ne_zfNat_one (hq.symm.trans e)
  obtain ⟨Y, hy, X, hx', hx, hw⟩ := h.coding _ hβ ⟨ht, ho, ht'⟩ _ hk
  have hsp : ¬ c.Special β := fun h ↦ h.2.elim (· hq) (· (hsw h.1))
  let R := zeroth (aleph1In M.carrier) c.C Y
  have hk' := subset_ext hj hk
  have hr : R ∈ B.ext β (B.res G β) := zeroth_mem (hk' aleph1In_mem) (hk' h.group) hy
  have hX := h.layout.gives_iff.mp hx.2.2.2
  have hH := coord_generic B.index_top hg hβ (h.good hβ)
  refine ⟨_, selected_mem (hm aleph1In_mem) (hm h.group) (hm h.codes)
    (ext_res_subset B.index_top hj hu hg hr) (coord_mem_ext B.index_top hg hβ), fun i hi ↦ ?_⟩
  have hi' : i ∈ aleph1In M.carrier := e1 ▸ hi
  have e : ZFSet.pair ∅ i ∈ S ↔ Sign R ∅ i := by
    rw [show Sign R ∅ i ↔ _ from sign_zeroth h.table.blocks.empty hi',
      h.identity hβ hk hx (ZFSet.pair_mem_prod.mpr ⟨h.table.zero, hi'⟩), hf', ← hn β hβ hγβ]
    rfl
  rw [e, (hw.separate hsp).separates h.table (ccc_aleph1In_eq M _ (B.hasCCC hj) hk).symm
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
