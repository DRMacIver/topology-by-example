/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Reliable

/-!
# The product chain condition through the rest of the iteration

The first three tags work in any extension preserving the first uncountable
ordinal. At a reliable stage the free product remains ccc in each extension
by the entire iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

namespace Plan

open OrbitList

variable {p : Plan M} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

variable (hG : IsGeneric (B.poset (B.index_lt hα)) G)

local notation "V" => CTM.carrier (CTM.extend M _ hG)
local notation "H" => genericSet P G

/-- The order before any additional product test. -/
abbrev proposed (p : Plan M) (U : Set ZFSet.{u}) [TransitiveModel U] (α X : ZFSet.{u}) :=
  OrbitProduct.order W Γ p.e (p.orders U α X)

theorem proposed_up (p : Plan M) (a : Action P W p.A) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hs : V ⊆ N) (hw : aleph1In N = W)
    (ht : ∀ g ∈ Γ, apply p.k α = zfNat 3 →
      FreePoset.Thin N (p.parameter V α (genericSet P (move P p.A g G)))) :
    StageRule.IsCountablePreorder N (p.proposed V α H) := by
  have hv : M.carrier ⊆ V := B.subset_ext _ hG
  have h₁ := B.aleph1_stage _ hG
  have hc := p.layout.codes.up (hv.trans hs) hw
  have hp : ∀ d ∈ Γ, Hechler.IsPre W (apply (p.orders V α H) d) := by
    have h : ∀ d ∈ finSubsetsIn V (aleph1In V),
        Hechler.IsPre (aleph1In V) (apply (p.orders V α H) d) := factors_pre
    rwa [flips_eq hv h₁, h₁] at h
  have hu : ∀ d ∈ Γ, OrbitProduct.Test N (apply (p.orders V α H) d) := by
    intro g hg
    rw [at_orders a hv h₁ hg hG]
    exact OrbitProduct.select_up hs (hw.trans h₁.symm) _ _ _ _ (ht g hg)
  have h := hc.ccc_of_test (A := p.orders V α H)
  rw [flips_eq (hv.trans hs) hw, hw] at h
  exact h hp hu

theorem Core.through (s : p.Core B) (hn : α ≠ ∅) (ha : Reliable B p.F p.U p.c hα)
    {L : Set ZFSet.{u}} (hl : IsGeneric (B.poset B.index_top) L) (hr : B.res L α = G) :
    StageRule.IsCountablePreorder (M.extend _ hl).carrier (p.proposed V α H) := by
  have hi := B.index_lt hα
  have hu : V ⊆ (M.extend _ hl).carrier := by
    subst G
    exact Book.extend_mono B.index_top hi (B.index_subset hi) hl hG
  refine proposed_up (hα := hα) hG p (s.action hi) hu (B.aleph1_stage B.index_top hl) ?_
  intro g hg hk
  have a := s.action hi
  have b := s.action B.index_top
  have hr' : B.res (move (B.poset B.index_top) p.A g L) α = move P p.A g G := by
    rw [s.res_move hα hg, hr]
  have h := s.remains (a.generic hg hG) hn hk ha (b.generic hg hl) hr'
  simp only [a.extension_eq hg hG, b.extension_eq hg hl] at h
  exact h

end Plan

end TopologyByExample.Forcing.Orbit
