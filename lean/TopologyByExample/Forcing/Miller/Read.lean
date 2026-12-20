/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReadRelation
import TopologyByExample.Forcing.Miller.Code

/-!
# Reading all approximation codes at a cut of the Miller iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox.Site

open TransitiveModel

variable (a : Site.{u}) {G : Set ZFSet.{u}} {x q d : ZFSet.{u}}

/-- A node with a successful refinement has a code in the initial extension. -/
theorem has_code (hG : IsGeneric a.R G) {s : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega)
    (h : ∃ r ∈ a.cut G, a.P.Le r (restrict q a.α) ∧ a.Success x s (csIterConcat r a.α q)) :
    let N := (a.M.extend _ (a.cut_generic hG)).carrier
    ∃ u ∈ N, ∃ v ∈ N, ∃ l ∈ ZFSet.omega, l ≠ ∅ ∧ a.ReadCode G x q s u v l := by
  obtain ⟨r, hr, he, U, hu, V, hv, l, hl, hne, hq⟩ := h
  have hval (W) (hW : W ∈ a.pool) :
      val (a.cut G) W ∈ (a.M.extend _ (a.cut_generic hG)).carrier :=
    ⟨W, trans a.pool_mem hW,
      isName_of_mem_subCheckPool a.P (prod_mem omega_mem omega_mem) hW, rfl⟩
  exact ⟨_, hval U hu, _, hval V hv, l, hl, hne, r, hr, U, hu, V, hv, hs, hl,
    ⟨he, hq⟩, rfl, rfl⟩

/-- Read the finite families and thresholds for all nodes at once in the
initial extension. The final real and the branch d may be external to it. -/
theorem read_codes (hG : IsGeneric a.R G) (hq : q ∈ G)
    (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)
    (hsuccess : ∀ s ∈ finSeqs ZFSet.omega, ∃ r ∈ a.cut G,
      a.P.Le r (restrict q a.α) ∧ a.Success x s (csIterConcat r a.α q))
    (hsound : ∀ s ∈ finSeqs ZFSet.omega, ∀ r ∈ a.cut G, a.P.Le r (restrict q a.α) →
      ∀ U ∈ a.pool, ∀ V ∈ a.pool, ∀ l ∈ ZFSet.omega, l ≠ ∅ →
      a.Quiet x s U V l (csIterConcat r a.α q) → ∀ i ∈ ZFSet.omega, snoc s i ⊆ d →
      ∀ k ∈ ZFSet.omega, ∀ z ∈ powersetIn a.M.carrier k, Match k z (val G x) →
        ¬ Fault (val (a.cut G) U) (val (a.cut G) V) l i k z) :
    let N := (a.M.extend _ (a.cut_generic hG)).carrier
    ∃ B ∈ N, ZFSet.IsFunc (finSeqs ZFSet.omega) (powersetIn N (powersetIn N ZFSet.omega)) B ∧
      (∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn N (apply B s)) ∧
      ∃ m ∈ N, ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn N) m ∧
        ∀ s ∈ finSeqs ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
          snoc s i ⊆ d → apply (apply m s) k ∈ i →
            ∃ y ∈ apply B s, ∀ j ∈ k, (j ∈ val G x ↔ j ∈ y) := by
  obtain ⟨B, hb, hB, hf, m, hm, hF, hall⟩ := decode_all (R := a.ReadCode G x q)
    (a.readCode_def hG hq hxm hxn) (fun s hs ↦ a.has_code hG hs (hsuccess s hs))
  refine ⟨B, hb, hB, hf, m, hm, hF, fun s hs k hk i hi hd hki ↦ ?_⟩
  obtain ⟨u, _, v, _, l, hl, hne, hc, happ⟩ := hall s hs
  obtain ⟨r, hr, U, hu, V, hv, _, _, ⟨hle, hquiet⟩, rfl, rfl⟩ := hc
  obtain ⟨z, hz, hmatch⟩ := exists_match a.M hk (val G x)
  have h := hsound s hs r hr hle U hu V hv l hl hne hquiet i hi hd k hk z hz hmatch
  obtain ⟨y, hy, he⟩ := happ i hi k hk z hki h
  exact ⟨y, hy, fun j hj ↦ (hmatch j hj).trans (he j hj)⟩

end TopologyByExample.Forcing.MillerApprox.Site
