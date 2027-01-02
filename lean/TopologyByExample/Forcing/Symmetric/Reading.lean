/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Values

/-!
# Localizing two enumerations in a symmetric extension

One condition controls two descriptions of a point at ground arguments.
Over any two translates of that condition, agreement of either pair
of functions gives agreement of the points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} {S : System P}
  {G : Set ZFSet.{u}}
  {f g x y D i j : ZFSet.{u}}

/-- Localize coverage by a partial function on a ground set. No
well-orderability or totality assumptions on the domain are needed. -/
theorem HS.cover (hf : S.HS f) (hG : IsGeneric P G) (hx : S.HS x) (hd : D ∈ M)
    (hfn : IsFunction (val G f))
    (he : ∀ z ∈ val G x, ∃ i ∈ D, ZFSet.pair i z ∈ val G f) :
    ∃ p ∈ G, ∀ π : PosetAutomorphism P, S.Preserves π → apply π.fn p ∈ G →
      IsFunction (val G (π.autName f)) ∧ ∀ z ∈ val G (π.autName x),
        ∃ i ∈ D, ZFSet.pair i z ∈ val G (π.autName f) := by
  let ρ := envCons f (envCons x fun _ ↦ check P.one D)
  have hρ : ∀ i, S.HS (ρ i) := fun | 0 => hf | 1 => hx | _+2 => S.hs_check hd
  have hr : ∀ z ∈ val G x, ∃ i ∈ val G (check P.one D), ZFSet.pair i z ∈ val G f := by
    rwa [val_check hG.one_mem]
  have ht := (pureDelta0_isFunction.{u} 0).and
    (PureDelta0.ball 1 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 2)))
  obtain ⟨p, hp, h⟩ := move_bounded hG ht hρ ⟨hfn, hr⟩
  refine ⟨p, hp, fun π hπ hp' ↦ ?_⟩
  have hm := h π hπ G hG hp'
  change IsFunction (val G (π.autName f)) ∧ ∀ z ∈ val G (π.autName x),
    ∃ i ∈ val G (π.autName (check P.one D)), ZFSet.pair i z ∈ val G (π.autName f) at hm
  rwa [π.autName_check, val_check hG.one_mem] at hm

/-- A value read from two enumerations can be compared using either. -/
theorem HS.two_reads (hx : S.HS x) (hG : IsGeneric P G) (hf : S.HS f) (hg : S.HS g)
    (hi : i ∈ M) (hj : j ∈ M) (hf₀ : IsFunction (val G f)) (hg₀ : IsFunction (val G g))
    (hf₁ : ZFSet.pair i (val G x) ∈ val G f) (hg₁ : ZFSet.pair j (val G x) ∈ val G g) :
    ∃ p ∈ G, ∀ π σ : PosetAutomorphism P, S.Preserves π → S.Preserves σ →
      ∀ K, IsGeneric P K → apply π.fn p ∈ K → apply σ.fn p ∈ K →
      π.autName f = σ.autName f ∨ π.autName g = σ.autName g →
      val K (π.autName x) = val K (σ.autName x) := by
  obtain ⟨r, hr, h⟩ := hf.read hG hi hx hf₀ hf₁
  obtain ⟨s, hs, k⟩ := hg.read hG hj hx hg₀ hg₁
  obtain ⟨p, hp, hpr, hps⟩ := hG.directed hr hs
  refine ⟨p, hp, fun π σ hπ hσ K hk h₀ h₁ he ↦ ?_⟩
  have hm (α : PosetAutomorphism P) (ha : apply α.fn p ∈ K) {t : ZFSet.{u}}
      (hl : P.Le p t) : apply α.fn t ∈ K :=
    hk.upward ha (α.apply_mem_P hl.mem_right) ((α.le_iff _ hl.mem_left _ hl.mem_right).mp hl)
  rcases he with e | e
  · obtain ⟨h₁', h₂'⟩ := h π hπ K hk (hm π h₀ hpr)
    rw [e] at h₁' h₂'
    exact h₁'.2 _ _ _ h₂' (h σ hσ K hk (hm σ h₁ hpr)).2
  obtain ⟨h₁', h₂'⟩ := k π hπ K hk (hm π h₀ hps)
  rw [e] at h₁' h₂'
  exact h₁'.2 _ _ _ h₂' (k σ hσ K hk (hm σ h₁ hps)).2

end TopologyByExample.Forcing.Symmetric.System
