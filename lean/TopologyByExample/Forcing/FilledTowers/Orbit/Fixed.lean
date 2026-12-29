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
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Common

/-!
# Conditions in the submodel are fixed

Take a countable submodel with height κ. At each task in the submodel
the translated relations agree on pairs below κ when only block δ
outside the submodel is changed. For specialisation all marks have
height below κ, so these changes are discarded. For a `Q`-set task we
also assume δ = κ, using agreement on the zeroth rows and the fact
that the promised branches have indices below κ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book

section

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α θ K R X : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Changes confined to block δ fix all conditions in K. -/
def Config.FixedAt (c : Config.{u}) (B : Book M) (K δ : ZFSet.{u}) {α : ZFSet.{u}}
    (hi : B.Index α) : Prop :=
  ∀ g ∈ c.C, Only (aleph1In M.carrier) δ g ∅ →
    ∀ {G H}, IsGeneric (B.poset hi) G → IsGeneric (B.poset hi) H →
    c.Paired B g α G H → ∀ p ∈ K, p ∈ G ↔ p ∈ H

/-- Changes confined to the first block outside the submodel fix all its conditions. -/
def Config.Fixed (c : Config.{u}) (B : Book M) (K : ZFSet.{u}) {α : ZFSet.{u}} (hi : B.Index α) :=
  c.FixedAt B K (K ∩ aleph1In M.carrier) hi

/-- A change fixing conditions in K preserves the initial parts of all translated relations. -/
theorem Follows.initial {δ : ZFSet.{u}} (h : Follows c B) (k : B.Submodel c.A θ K)
    (hn : c.raw ∈ K) (hk : α ∈ K) (hi : B.Index α) (hf : c.FixedAt B K δ hi)
    (hg : IsGeneric (B.poset hi) G)
    (hr : c.Tables (B.ext α G) (aleph1In M.carrier) α (B.gset α G) R X)
    (a) (ha : a ∈ c.C) (b) (hb : b ∈ c.C)
    (e : Only (aleph1In M.carrier) δ a b)
    (i) (hi' : i ∈ K ∩ aleph1In M.carrier) (j) (hj : j ∈ K ∩ aleph1In M.carrier) :
    ZFSet.pair a (ZFSet.pair i j) ∈ R ↔ ZFSet.pair b (ZFSet.pair i j) ∈ R := by
  have hc := h.table.blocks
  obtain ⟨hki, hui⟩ := ZFSet.mem_inter.mp hi'
  obtain ⟨hkj, huj⟩ := ZFSet.mem_inter.mp hj
  have hp := ZFSet.pair_mem_prod.mpr ⟨hui, huj⟩
  have ha' := h.carries α a ha
  have hb' := h.carries α b hb
  obtain ⟨L, hl, h₁⟩ := h.exists_image ha ha' hi hg
  obtain ⟨T, ht, h₂⟩ := h.exists_image hb hb' hi hg
  have hm : Only (aleph1In M.carrier) δ (mix a b) ∅ := by
    intro j hj hj' n hn
    simp only [mem_mix, e j hj hj' n hn, iff_self, not_true_eq_false, ZFSet.notMem_empty]
  have eq := hf _ (hc.add ha hb) hm hl ht (h.difference ha hi hg hl h₁ h₂)
  have hu := k.lookup (k.lookup hn (k.sUnion_mem hk)) (k.pair hki hkj)
  have he := k.hits hk hi hl ht eq hu
  rw [hr.2.2.1 _ ha _ hp, hr.2.2.1 _ hb _ hp, h.voted_iff ha' hi hg hl h₁ ha,
    h.voted_iff hb' hi hg ht h₂ hb]
  simpa only [Value, Config.proposal, mem_gset hi hl, mem_gset hi ht, and_comm] using he

end

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α β θ K g i j : ZFSet.{u}}
  {H : Set ZFSet.{u}} (h : Follows c B) (k : B.Submodel c.A θ K)
  (hn : c.raw ∈ K) (hc : c.E ∈ K)
  (hd : invFunc (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
    (aleph1In M.carrier) c.L.stage ∈ K)
include h k hd

private theorem level_below (i) (hi : i ∈ aleph1In M.carrier) (n) (hn : n ∈ ZFSet.omega)
    (he : apply c.L.stage (ZFSet.pair i n) ∈ K ∩ aleph1In M.carrier) :
    i ∈ K ∩ aleph1In M.carrier := by
  obtain ⟨hx, hy⟩ := ZFSet.mem_inter.mp he
  have hf := h.layout.stage
  have hp := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  have e := k.lookup hd hx
  rw [apply_eq_of_mem _ (pair_mem_invFunc.mpr ⟨hp, hy, pair_apply_mem_of_isFunc hf.1 hp⟩)] at e
  · exact ZFSet.mem_inter.mpr ⟨(k.unpair e).1, hi⟩
  refine ⟨fun _ h ↦ ?_, fun a x y h₁ h₂ ↦ ?_⟩
  · obtain ⟨-, x, _, y, _, he, -⟩ := ZFSet.mem_sep.mp h
    exact ⟨y, x, he⟩
  obtain ⟨hx, ha, h₁⟩ := pair_mem_invFunc.mp h₁
  obtain ⟨hy, -, h₂⟩ := pair_mem_invFunc.mp h₂
  exact hf.2 x hx y hy a ha h₁ h₂

include hn hc

private theorem same_code {δ : ZFSet.{u}} (hi : B.Index α) (hh : IsGeneric (B.poset hi) H)
    (hβ : β ∈ α)
    (hk : β ∈ K) (hf : c.FixedAt B K δ (B.index_of_mem hi hβ))
    (heq : ¬ c.Special β → δ = K ∩ aleph1In M.carrier)
    (hq : c.Coding (aleph1In M.carrier) β) (h0 : g ∈ c.C)
    (ho : Only (aleph1In M.carrier) δ g ∅)
    (hu : i ∈ K ∩ aleph1In M.carrier) (hj : j ∈ aleph1In M.carrier)
    (he : Match (aleph1In M.carrier) c.C c.E g i j) : i ∈ B.coord H β ↔ j ∈ B.coord H β := by
  have hβ' := B.index_subset hi hβ
  have hu' := B.index_of_mem hi hβ
  have hh' := res_generic hi hu' (B.subset_of_mem hi hβ) hh
  obtain ⟨S, -, X, -, hs, hw⟩ := h.coding _ hβ' hq _ hh'
  have hf' := h.initial k hn hk hu' hf hh' hs
  have h₀ := ZFSet.mem_inter.mpr ⟨k.empty, h.table.zero⟩
  obtain ⟨hki, hv⟩ := ZFSet.mem_inter.mp hu
  have ha := k.lookup hc hki
  rw [h.table.pair i hv] at ha
  have hb := (k.unpair ha).2
  have ht := k.countable_sub hb (isCountableIn_of_isFiniteIn (k.inside hb)
    (isFiniteIn_of_finite (k.inside hb) (h.table.right i hv).2))
  have hl (a) (_ : a ∈ c.C) (x) (hx : x ∈ aleph1In M.carrier)
      (he : ZFSet.pair a x ∈ neg c.E i) : x ∈ K ∩ aleph1In M.carrier :=
    ZFSet.mem_inter.mpr ⟨(k.unpair (ht he)).2, hx⟩
  have hu := coord_generic hi hh hβ (h.good hβ')
  have he' : ZFSet.pair i j ∈ B.rel hβ' (B.res H β) ∧
      ZFSet.pair j i ∈ B.rel hβ' (B.res H β) := by
    by_cases hsp : c.Special β
    · refine (hw.special hsp).fixed h0 ho h.layout.stage.1 h.table hv hj he hl
        (h.level_below k hd) ?_
      intro l hδ hn
      obtain ⟨a, ha, b, hb, hm, y, hy, x, hx, hne⟩ := hn
      have hd' := k.inter_aleph1_isOrdinal.1
      have hy' : y ∈ K ∩ aleph1In M.carrier := (ZFSet.mem_insert_iff.mp hy).elim
        (fun e ↦ e ▸ hδ) (hd'.isTransitive _ hδ ·)
      have e := hf' a ha b hb hm
      exact hne (and_congr (e x (hd'.isTransitive _ hy' hx) y hy')
        (not_congr (e _ h₀ _ h₀)))
    have hδ := heq hsp
    subst δ
    have hr := (h.layout.gives_iff.mp hs.2.2.2).reads
    have ht' : Together (aleph1In M.carrier) c.C
        (zeroth (aleph1In M.carrier) c.C S) g ∅ := by
      refine h.table.blocks.of_block k.inter_aleph1_isOrdinal.2 ho ?_
      intro a ha b hb he l hl
      have hl' := (ZFSet.mem_inter.mp hl).2
      rw [sign_zeroth ha hl', sign_zeroth hb hl']
      exact hf' a ha b hb he _ h₀ _ hl
    obtain ⟨h₁, h₂⟩ := Le.fixed h.table.blocks h0 ht' k.inter_aleph1_isOrdinal.2 ho
      he.1 he.2 hr hl
    exact ⟨(hw.separate hsp i hv j hj).mpr h₁, (hw.separate hsp j hj i hv).mpr h₂⟩
  exact ⟨fun hx ↦ hu.up _ hx _ he'.1, fun hx ↦ hu.up _ hx _ he'.2⟩

private theorem fixedAt {δ : ZFSet.{u}}
    (heq : ∀ β, ¬ c.Special β → δ = K ∩ aleph1In M.carrier)
    (ha : c.A ∈ K) (he : c.D.E ∈ K) (hx : ZFSet.sUnion c.D.X ∈ K)
    (hout : ∀ n ∈ ZFSet.omega, apply c.L.stage (ZFSet.pair δ n) ∉ K)
    (hi : B.Index α) : c.FixedAt B K δ hi := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro g h0 ho G H hg hh hp
  have hj : ∀ β ∈ K, β ∉ changes (aleph1In M.carrier) c.L.stage g := by
    intro β hk he
    obtain ⟨-, i, hu, n, hn, rfl, ht⟩ := ZFSet.mem_sep.mp he
    by_cases e : i = δ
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
      have e := h.same_code k hn hc hd hi hh hβ hk hf (heq β) hq h0 ho hu hν he
      exact (hp β hβ _ hv _ hν (by rwa [Config.Pair, ite_eq_left hq])).trans e.symm
    have heq := hf g h0 ho hg' hh' (hp.res hi hi' hs hg hh)
    refine hp β hβ i hv i hv ?_
    rw [Config.Pair, ite_eq_right hq]
    exact WithHechler.fixed k ha he hx hj h.ok h.list (B.index_subset hi hβ)
      hk hki hv hg' hh' heq
  exact fun p hk ↦ ⟨k.transfer hi hg hh (fun _ hβ hk i hi ↦ (eq _ hβ hk i hi).mp) p hk,
    k.transfer hi hh hg (fun _ hβ hk i hi ↦ (eq _ hβ hk i hi).mpr) p hk⟩

theorem fixed (ha : c.A ∈ K) (he : c.D.E ∈ K) (hx : ZFSet.sUnion c.D.X ∈ K)
    (hout : ∀ n ∈ ZFSet.omega, apply c.L.stage (ZFSet.pair (K ∩ aleph1In M.carrier) n) ∉ K)
    (hi : B.Index α) : c.Fixed B K hi := by
  exact h.fixedAt k hn hc hd (fun _ _ ↦ rfl) ha he hx hout hi

/-- Without `Q`-set coding, changes on any one block outside K fix its conditions. -/
theorem fixedOutside (ha : c.A ∈ K) (he : c.D.E ∈ K) (hx : ZFSet.sUnion c.D.X ∈ K)
    (hs : ∀ β, c.Special β) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier)
    (hout : δ ∉ K) (hi : B.Index α) : c.FixedAt B K δ hi := by
  refine h.fixedAt k hn hc hd (fun β hb ↦ (hb (hs β)).elim) ha he hx ?_ hi
  intro n hn' hK
  have hy := apply_mem_codomain h.layout.stage.1 (ZFSet.pair_mem_prod.mpr ⟨hδ, hn'⟩)
  exact hout (ZFSet.mem_inter.mp (h.level_below k hd δ hδ n hn'
    (ZFSet.mem_inter.mpr ⟨hK, hy⟩))).1

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
