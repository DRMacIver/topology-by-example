/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Pair
import TopologyByExample.Forcing.Boolean.Expressions
import TopologyByExample.Forcing.FilledTowers.Orbit.Good
import TopologyByExample.Forcing.FilledTowers.Orbit.Test
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.HechlerSplitting.Joint

/-!
# Paired filters give the same extension

Suppose the change transports all the orders before a stage. For two
matched generic filters at this stage the raw recovery test is correct,
so evaluation of a name at the image is just ordinary evaluation using
the second filter.

The forcing theorem upgrades pairing through arbitrary conditions to pairing
with a prescribed generic filter. The same recovery test gives the unique
candidate meeting each ground dense set, so it meets all of them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α g i : ZFSet.{u}}
  {G H : Set ZFSet.{u}} (h : Follows c B) (hm : c.Carries B g α) (hi : B.Index α)
  (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H) (hp : c.Paired B g α G H)
include h hm hg hh hp

private theorem ext_sub (h0 : g ∈ c.C)
    (he : ∀ β ∈ α, B.ext β (B.res G β) = B.ext β (B.res H β)) :
    B.ext α H ⊆ B.ext α G := by
  have := ext_model hi hg
  have hr := subset_ext hi hg h.pack_mem
  have ho := subset_ext hi hg (aleph1In_mem (M := M.carrier))
  have hG := gset_mem_ext hi hg
  have hv := subset_ext hi hg (trans h.group h0)
  have hd : Definable3 (B.ext α G) fun S β j ↦
      HasImage (B.ext α G) c.pack (aleph1In M.carrier) g β (B.gset α G) S j := by
    unfold Definable3
    zfparams [hr, ho, hv, hG] using [uniform_image]
  simp only [HasImage, Config.unpack_pack] at hd
  exact hp.ext_sub hi hg hh he (fun _ hb _ hj ↦ hm.reverse hi hg hh hp hb hj)
    hd (fun _ hb _ hj _ hs ↦ h.toValid.image_iff hi hg hb hj hs)

/-- Matching simultaneously recovers the filters and preserves the tower. -/
theorem recover (h0 : g ∈ c.C) :
    B.ext α G = B.ext α H ∧ Related c.D B α G H := by
  refine WithHechler.recover_of_match h.ok h.full h.tower hi hg hh hp hm.symm ?_ ?_
  · intro β ht G H i j he
    simpa only [Config.Pair, Config.Coding, WithHechler.Pair, ht, ↓reduceIte,
      not_true_eq_false, false_and]
  intro β hs hj K L hk hl ht he _
  exact ext_sub h (hm.mono hs) hj hk hl ht h0 he

theorem read :
    c.Read (B.ext α G) (aleph1In M.carrier) g α (B.gset α G) (B.gset α H) := by
  refine ⟨fun _ hx ↦ ((h.domain_iff hi).mp (hh.subset ((mem_gset hi hh).mp hx))).1,
    fun p hv ↦ ?_, fun β hβ i hu j hj ht ↦ ?_⟩
  · rw [mem_gset hi hh]
    have eq (β j) (he : ZFSet.pair β j ∈ p) (hv' : p ∈ fsDomain M.carrier α) :
        c.Image (B.ext α G) (aleph1In M.carrier) g β (B.gset α G) (B.gset α H) j ↔
          j ∈ B.coord H β := by
      obtain ⟨hβ, hj, -⟩ := pair_mem_condition hi hv' he
      exact (h.toValid.image_iff hi hg hβ hj (fun _ _ ↦ mem_gset hi hh)).trans
        (hp.mem_iff hβ hj (hm.reverse hi hg hh hp hβ hj))
    constructor
    · intro e
      have hu := hh.subset e
      exact ⟨((h.domain_iff hi).mp hu).2, fun β j he ↦ (eq β j he hu).mpr
        ((mem_iff_coord hi hh hu).mp e β j he)⟩
    rintro ⟨hs, he⟩
    have hu := (h.domain_iff hi).mpr ⟨hv, hs⟩
    exact (mem_iff_coord hi hh hu).mpr fun β j hx ↦ (eq β j hx hu).mp (he β j hx)
  rw [seen_iff hi hg hu, seen_iff hi hh hj]
  exact hp β hβ i hu j hj ((h.toValid.test_iff (B.index_subset hi hβ) (subset_ext hi hg) hu hj
    (fun _ _ ↦ mem_gset hi hg) (fun _ _ ↦ mem_gset hi hh)).mp ht)

theorem voted_iff (h0 : g ∈ c.C) :
    c.Voted (B.ext α G) (aleph1In M.carrier) α (B.gset α G) g i ↔
      Value (c.proposal α) (B.gset α H) i := by
  have hr := h.read hm hi hg hh hp
  constructor
  · rintro ⟨Y, -, he, hu⟩
    rwa [h.toValid.unique hi (subset_ext hi hg) he hr] at hu
  have hv := gset_mem_ext hi hh
  rw [← (h.recover hm hi hg hh hp h0).1] at hv
  exact fun hu ↦ ⟨_, hv, hr, hu⟩

end Follows

/-! ### Pairing with a prescribed generic filter -/

private def FilterFor (Y R H : ZFSet.{u}) :=
  H ⊆ Y ∧ (∅ : ZFSet.{u}) ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Y, ZFSet.pair p q ∈ R → q ∈ H) ∧
    ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α g : ZFSet.{u}}
  {G : Set ZFSet.{u}} (h : Follows c B) (h0 : g ∈ c.C) (hm : c.Carries B g α) (hi : B.Index α)
  (hg : IsGeneric (B.poset hi) G)
include h h0 hm hg

private theorem hits {D : ZFSet.{u}} (hd : D ∈ M.carrier) (hd' : (B.poset hi).IsDense D) :
    ∃ H ∈ B.ext α G, c.Read (B.ext α G) (aleph1In M.carrier) g α (B.gset α G) H ∧
      FilterFor (B.poset hi).P (B.poset hi).le H ∧ ∃ p ∈ H, p ∈ D := by
  let P := B.poset hi
  have hc := P.on_cone (ForcingPoset.Name.env [P.checkName h.pack_mem, P.checkName aleph1In_mem,
    P.checkName (trans h.group h0), P.checkName (B.index_mem hi), P.genericName,
    P.checkName P.P_mem, P.checkName P.le_mem, P.checkName hd]) (fun V _ ρ ↦
      ¬ ∃ H ∈ V, Recovers V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) H ∧ FilterFor (ρ 5) (ρ 6) H ∧
        ∃ p ∈ H, p ∈ ρ 7) (by unfold FilterFor; uform_auto [uniform_recovers]) hg
  simp only [forcing_simps, Recovers, Config.unpack_pack] at hc
  by_contra hn
  obtain ⟨p, hp, he⟩ := hc hn
  obtain ⟨L, R, hl, hr, hpl, ht⟩ := hm.through hi (fun _ hβ ↦ h.good (B.index_subset hi hβ))
    (hg.subset hp)
  have hr' := gset_mem_ext hi hr
  rw [← (h.recover hm hi hl hr ht h0).1] at hr'
  obtain ⟨q, hq, hqd⟩ := hr.meets_dense D hd hd'
  apply he L hl hpl
  refine ⟨_, hr', h.read hm hi hl hr ht, ?_, q, (mem_gset hi hr).mpr hq, hqd⟩
  simp only [FilterFor, mem_gset hi hr]
  exact ⟨ZFSet.sep_subset, hr.one_mem, fun _ hp _ hq ↦ hr.upward hp hq,
    fun _ hp _ hq ↦ hr.directed hp hq⟩

theorem exists_image : ∃ H, IsGeneric (B.poset hi) H ∧ c.Paired B g α G H := by
  let P := B.poset hi
  obtain ⟨Y, -, hy, hf, -⟩ := h.hits h0 hm hi hg P.P_mem fun p hp ↦ ⟨p, hp, P.le_refl _ hp⟩
  let H : Set ZFSet.{u} := {p | p ∈ Y}
  have hh : IsGeneric P H := by
    obtain ⟨hs, he, hup, hd⟩ := hf
    refine ⟨⟨fun _ hp ↦ hs hp, he, fun _ _ hp hq ↦ hup _ hp _ hq,
      fun _ _ hp hq ↦ hd _ hp _ hq⟩, fun D hm' hd' ↦ ?_⟩
    obtain ⟨Z, -, hz, -, hD⟩ := h.hits h0 hm hi hg hm' hd'
    rwa [h.toValid.unique hi (subset_ext hi hg) hz hy] at hD
  refine ⟨H, hh, fun β hβ i hv j hj hpair ↦ ?_⟩
  have ht := (h.toValid.test_iff (B := B) (G := G) (H := H) (g := g) (Y := B.gset α G)
    (Z := Y) (B.index_subset hi hβ) (subset_ext hi hg) hv hj
    (fun _ _ ↦ mem_gset hi hg) (fun _ _ ↦ Iff.rfl)).mpr hpair
  rw [← seen_iff hi hg hv, mem_coord, and_iff_right hj]
  exact hy.2.2 β hβ i hv j hj ht

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
