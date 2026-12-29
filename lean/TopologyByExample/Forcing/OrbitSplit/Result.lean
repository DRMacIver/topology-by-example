/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Forcing.OrbitGap.Basic
public import TopologyByExample.Forcing.OrbitSplit.Order
import TopologyByExample.Forcing.Poset.Inclusion

/-!
# Separation by generic filters on guarded orders

The separator is the union of the positive commitments in a generic filter.
It includes a tail of every set in the first family. On the designated set it
misses all negative commitments, by directedness, and so meets each set in the
second family only finitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitSplit

open TransitiveModel

variable {M₀ M N : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M]
  [TransitiveModel N] {X Y W a c g R : ZFSet.{u}}

private theorem meets (hg : Hechler.IsGenericSet M W R g) (hw : W ∈ M)
    (hx : X ∈ M) (hy : Y ∈ M) (hc : c ∈ M) (ha : a ∈ M)
    (hd : ∀ q ∈ W, ∃ p ∈ W, Covers X Y c a p ∧ ZFSet.pair p q ∈ R) :
    ∃ p ∈ g, Covers X Y c a p := by
  have hD : ZFSet.sep (Covers X Y c a) W ∈ M :=
    sep_mem_of_definable (by unfold Covers Claims Valid; zfdef) hw
  obtain ⟨p, hp, he⟩ := hg.meets _ hD (by
    intro q hq
    obtain ⟨p, hp, he, hr⟩ := hd q hq
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, he⟩, hr⟩)
  exact ⟨p, hp, (ZFSet.mem_sep.mp he).2⟩

private theorem separator_mem (hx : X ∈ N) (hy : Y ∈ N) (hc : c ∈ N) (hg : g ∈ N) :
    ZFSet.sep (fun m ↦ ∃ p ∈ g, Claims X Y c p m) ZFSet.omega ∈ N :=
  sep_mem_of_definable (by unfold Claims Valid; zfdef) omega_mem

/-- A larger model supplying filters for the guarded orders has separators for
all orthogonal ground families restricted to the designated set. -/
theorem separates (h₀ : M₀ ⊆ M) (h : M ⊆ N) (ho : aleph1In M = aleph1In M₀)
    (hCH : CHIn M₀) (hc : c ∈ M)
    (supplies : ∀ Q : ForcingPoset M, Q.P = aleph1In M → Q.one = ∅ →
      OrbitShield.Shield M₀ c Q → ∃ g ∈ N, Hechler.IsGenericSet M (aleph1In M) Q.le g) :
    OrbitGap.Separates M₀ N c := by
  intro A ha has D hd hds he
  obtain ⟨U, T, hu, ht, hau, hdt, hap⟩ := exists_ideals ha has hd hds he
  obtain ⟨X, Y, hl⟩ := exists_labels hCH hu ht hap
  obtain ⟨P, hp, hz, hr, hs⟩ := hl.exists_order h₀ hc
  obtain ⟨g, hg, hf⟩ := supplies P (hp.trans ho.symm) hz hs
  rw [ho, hr] at hf
  have hw := h₀ aleph1In_mem
  have hx := h₀ hl.x_mem
  have hy := h₀ hl.y_mem
  refine ⟨_, separator_mem (h hx) (h hy) (h hc) hg, fun _ hm ↦ (ZFSet.mem_sep.mp hm).1, ?_, ?_⟩
  · intro a h₁
    obtain ⟨p, hpg, k, hk, hk'⟩ := meets hf hw hx hy hc (h₀ (trans ha h₁)) (by
      intro q hq
      obtain ⟨p, hp, he, hl'⟩ := hl.dense (hau h₁) hq
      exact ⟨p, hp, he, ForcingPoset.mem_relation.mpr ⟨hp, hq, hl'⟩⟩)
    refine ⟨k, hk, ?_⟩
    intro m hm hkm
    have hma := (ZFSet.mem_inter.mp hm).1
    exact ZFSet.mem_sep.mpr ⟨has _ h₁ hma, p, hpg, hk' m hma hkm⟩
  · intro d h₂
    obtain ⟨q, hqg, k, hk, hk'⟩ := meets hf hw hy hx hc (h₀ (trans hd h₂)) (by
      intro p hp
      obtain ⟨q, hq, he, hl'⟩ := hl.flip.dense (hdt h₂) hp
      exact ⟨q, hq, he, ForcingPoset.mem_relation.mpr ⟨hq, hp, hl'.flip⟩⟩)
    refine ⟨k, hk, ?_⟩
    intro m hm hkm
    obtain ⟨hdc, hms⟩ := ZFSet.mem_inter.mp hm
    obtain ⟨hmd, hmc⟩ := ZFSet.mem_inter.mp hdc
    obtain ⟨hmω, p, hpg, hpm⟩ := ZFSet.mem_sep.mp hms
    obtain ⟨r, _, hrp, hrq⟩ := hf.dir p hpg q hqg
    have hpos := (ForcingPoset.mem_relation.mp hrp).2.2.1 m hmω hpm
    have hneg := (ForcingPoset.mem_relation.mp hrq).2.2.2 m hmω (hk' m hmd hkm)
    exact (hpos.1 m hmc hpos.2 hneg.2).elim

end TopologyByExample.Forcing.OrbitSplit
