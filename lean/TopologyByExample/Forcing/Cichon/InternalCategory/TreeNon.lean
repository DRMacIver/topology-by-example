/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Laws
public import TopologyByExample.Forcing.Cichon.InternalCategory.TreeCover

/-!
# Nonmeagre subsets of the two spaces

For the inverse direction choose a preimage on points with infinitely
many blocks. Every countable sequence of trees has an escaping point,
so the choice on the remaining points is immaterial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet

/-- A subset of Cantor space escaping all internal countable covers by nowhere dense trees. -/
def TreeNon (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) : Prop :=
  Y ⊆ cantorRealsIn N ∧ ∀ F ∈ N, IsCountableIn N F → (∀ T ∈ F, IsNowhereDenseTree T) →
    ∃ y ∈ Y, ∀ T ∈ F, ¬ InTreeBody y T

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K : ZFSet.{u}}

theorem Charts.uniformity (hc : Charts N) (hi : SigmaIdealIn N (omegaFunsIn N) (MeagreIn N))
    (hK : K ∈ N) :
    (∃ D ∈ N, HasInjectionIn N D K ∧ NonIn (omegaFunsIn N) (MeagreIn N) D) ↔
      ∃ Y ∈ N, HasInjectionIn N Y K ∧ TreeNon N Y := by
  have hw : omega ∈ N := TransitiveModel.omega_mem
  constructor
  · rintro ⟨D, hd, hj, hs, hn⟩
    obtain ⟨Y, hy, hy', hto, _⟩ := image hc.forward hK ⟨hd, hj⟩ hs
    refine ⟨Y, hy.1, hy.2, hy', fun F hf hf' ht => ?_⟩
    obtain ⟨U, hu, hm, he⟩ := pull_family hc.forward hc.holes hw ⟨hf, hf'⟩ ht
    by_contra h
    refine hn (hi.mono ?_ (hi.union hu.1 hu.2 hm))
    intro f hD
    obtain ⟨y, hY, hl⟩ := hto f hD
    by_contra hu'
    exact h ⟨y, hY, fun T hT hb =>
      hu' (mem_sUnion.mpr ⟨_, he T hT, mem_pull (hs hD) (hy' hY) hl hb⟩)⟩
  · rintro ⟨Y, hy, hj, hn⟩
    obtain ⟨D, hd, hs, hto, _⟩ := preimage hc.forward hK ⟨hy, hj⟩
    refine ⟨D, hd.1, hd.2, hs, ?_⟩
    rintro ⟨_, a, ha, hm⟩
    obtain ⟨c, hc', hr⟩ := inside_iff.mp ha
    have hcN := (mem_omegaFunsIn.mp hc').1
    have hsmall : Small N omega {c} :=
      ⟨TransitiveModel.singleton_mem hcN, isCountableIn_singleton hcN⟩
    obtain ⟨F, hf, ht, he⟩ := trees hc.stages hw isOrdinal_omega (fun _ h => h) hsmall
    obtain ⟨y, hY, hv⟩ := hn.2 F hf.1 hf.2 ht
    obtain ⟨f, hD, hl⟩ := hto y hY
    obtain ⟨x, _, hx⟩ := readsReal_inside (hs hD)
    have hm' := hm f hD x hx
    have hall := he c (mem_singleton.mpr rfl) a hr hm'.1
    have hu := escape_unbounded hr (y := y) fun n => hv _ (hall n)
    obtain ⟨g, hg, hgy⟩ := hu.decode hc.inverse (hn.1 hY)
    obtain rfl := hl g hg hgy
    obtain ⟨n, h⟩ := covered hr hx hm' hgy
    exact hv _ (hall n) h

end TopologyByExample.Forcing.Reflection.Cantor
