/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Transport
public import TopologyByExample.Forcing.FreeHechler.Submodel
import TopologyByExample.Forcing.Boolean.Elementary.Relations
import TopologyByExample.Forcing.FilledTowers.Orbit.Common
import TopologyByExample.Forcing.FilledTowers.Hechler.Fixed

/-!
# Conditions in the submodel are fixed

At a coding stage in the submodel the selected factors do not move.
Every promise in a code of the submodel also has a label below the
first block outside it. The translated code is therefore equivalent to
the original one, though its finite sets of entries may differ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book

section

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α θ g K R X : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Changes confined to the first block outside the submodel fix all its conditions. -/
def Config.Fixed (c : Config.{u}) (B : Book M) (K : ZFSet.{u}) {α : ZFSet.{u}} (hi : B.Index α) :=
  ∀ g ∈ c.C, Only (aleph1In M.carrier) (K ∩ aleph1In M.carrier) g ∅ →
    ∀ {G H}, IsGeneric (B.poset hi) G → IsGeneric (B.poset hi) H →
    c.Paired B g α G H → ∀ p ∈ K, p ∈ G ↔ p ∈ H

theorem Follows.same_factor (h : Follows c B) (k : B.Submodel c.A θ K)
    (hn : c.raw ∈ K) (hk : α ∈ K) (hi : B.Index α) (hf : c.Fixed B K hi)
    (hg : IsGeneric (B.poset hi) G)
    (hr : c.Tables (B.ext α G) (aleph1In M.carrier) α (B.gset α G) R X)
    (ho : Only (aleph1In M.carrier) (K ∩ aleph1In M.carrier) g ∅) :
    Together (aleph1In M.carrier) c.C R g ∅ := by
  have hc := h.table.blocks
  refine hc.of_block k.inter_aleph1_isOrdinal.2 ho fun a ha b hb e i hv ↦ ?_
  obtain ⟨hki, hui⟩ := ZFSet.mem_inter.mp hv
  have ha' := h.carries α a ha
  have hb' := h.carries α b hb
  obtain ⟨L, hl, h₁⟩ := h.exists_image ha ha' hi hg
  obtain ⟨T, ht, h₂⟩ := h.exists_image hb hb' hi hg
  have hm : Only (aleph1In M.carrier) (K ∩ aleph1In M.carrier) (mix a b) ∅ := by
    intro j hj hj' n hn
    simp only [mem_mix, e j hj hj' n hn, iff_self, not_true_eq_false, ZFSet.notMem_empty]
  have eq := hf _ (hc.add ha hb) hm hl ht (h.difference ha hi hg hl h₁ h₂)
  have hu := k.lookup (k.lookup hn (k.sUnion_mem hk)) (k.pair k.empty hki)
  have he := k.hits hk hi hl ht eq hu
  rw [hr.2.2.1 _ ha _ hui, hr.2.2.1 _ hb _ hui, h.voted_iff ha' hi hg hl h₁ ha,
    h.voted_iff hb' hi hg ht h₂ hb]
  simpa only [Value, Config.proposal, mem_gset hi hl, mem_gset hi ht, and_comm] using he

end

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α β θ K g i j : ZFSet.{u}}
  {H : Set ZFSet.{u}} (h : Follows c B) (k : B.Submodel c.A θ K)
  (hn : c.raw ∈ K) (hc : c.E ∈ K)
include h k hn hc

private theorem same_code (hi : B.Index α) (hh : IsGeneric (B.poset hi) H) (hβ : β ∈ α)
    (hk : β ∈ K) (hf : c.Fixed B K (B.index_of_mem hi hβ))
    (hq : c.Coding (aleph1In M.carrier) β) (h0 : g ∈ c.C)
    (ho : Only (aleph1In M.carrier) (K ∩ aleph1In M.carrier) g ∅)
    (hu : i ∈ K ∩ aleph1In M.carrier) (hj : j ∈ aleph1In M.carrier)
    (he : Match (aleph1In M.carrier) c.C c.E g i j) : i ∈ B.coord H β ↔ j ∈ B.coord H β := by
  have hβ' := B.index_subset hi hβ
  have hu' := B.index_of_mem hi hβ
  have hh' := res_generic hi hu' (B.subset_of_mem hi hβ) hh
  obtain ⟨S, -, X, -, hs, hw⟩ := h.coding _ hβ' hq _ hh'
  have hf' := h.same_factor k hn hk hu' hf hh' hs ho
  obtain ⟨hki, hv⟩ := ZFSet.mem_inter.mp hu
  have ha := k.lookup hc hki
  rw [h.table.pair i hv] at ha
  have hb := (k.unpair ha).2
  have ht := k.countable_sub hb (isCountableIn_of_isFiniteIn (k.inside hb)
    (isFiniteIn_of_finite (k.inside hb) (h.table.right i hv).2))
  have hr := (h.layout.gives_iff.mp hs.2.2.2).reads
  obtain ⟨h₁, h₂⟩ := Le.fixed h.table.blocks h0 hf' k.inter_aleph1_isOrdinal.2 ho he.1 he.2 hr
    fun _ _ _ hi hx ↦ ZFSet.mem_inter.mpr ⟨(k.unpair (ht hx)).2, hi⟩
  have hu := coord_generic hi hh hβ (h.good hβ')
  exact ⟨fun hx ↦ hu.up _ hx _ ((hw _ hv _ hj).mpr h₁),
    fun hx ↦ hu.up _ hx _ ((hw _ hj _ hv).mpr h₂)⟩

theorem fixed (ha : c.A ∈ K) (he : c.D.E ∈ K) (hx : ZFSet.sUnion c.D.X ∈ K)
    (hout : ∀ n ∈ ZFSet.omega, apply c.L.stage (ZFSet.pair (K ∩ aleph1In M.carrier) n) ∉ K)
    (hi : B.Index α) : c.Fixed B K hi := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro g h0 ho G H hg hh hp
  have hj : ∀ β ∈ K, β ∉ changes (aleph1In M.carrier) c.L.stage g := by
    intro β hk he
    obtain ⟨-, i, hu, n, hn, rfl, ht⟩ := ZFSet.mem_sep.mp he
    by_cases e : i = K ∩ aleph1In M.carrier
    · exact hout _ hn (e ▸ hk)
    exact toggle_empty (((ho _ hu e).toggle hn).mp ht)
  have eq (β) (hβ : β ∈ α) (hk : β ∈ K) (i) (hu : i ∈ K ∩ aleph1In M.carrier) :
      i ∈ B.coord G β ↔ i ∈ B.coord H β := by
    have hi' := B.index_of_mem hi hβ
    have hs := B.subset_of_mem hi hβ
    have hg' := res_generic hi hi' hs hg
    have hh' := res_generic hi hi' hs hh
    have hf := ih β hβ hi'
    obtain ⟨hki, hv⟩ := ZFSet.mem_inter.mp hu
    by_cases hq : c.Coding (aleph1In M.carrier) β
    · obtain ⟨j, hν, he⟩ := h.table.total h0 hv
      have e := h.same_code k hn hc hi hh hβ hk hf hq h0 ho hu hν he
      exact (hp β hβ _ hv _ hν (by rwa [Config.Pair, ite_eq_left hq])).trans e.symm
    have heq := hf g h0 ho hg' hh' (hp.res hi hi' hs hg hh)
    refine hp β hβ i hv i hv ?_
    rw [Config.Pair, ite_eq_right hq]
    exact WithHechler.fixed k ha he hx hj h.ok h.list (B.index_subset hi hβ)
      hk hki hv hg' hh' heq
  exact fun p hk ↦ ⟨k.transfer hi hg hh (fun _ hβ hk i hi ↦ (eq _ hβ hk i hi).mp) p hk,
    k.transfer hi hh hg (fun _ hβ hk i hi ↦ (eq _ hβ hk i hi).mpr) p hk⟩

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
