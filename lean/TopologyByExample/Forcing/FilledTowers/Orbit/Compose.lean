/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Pair

/-!
# Composition of changes

Given a match for a sum of two changes, factor it through a code in the
intermediate model. For single bits one must choose that middle code with
care. A change that does nothing requires equality even of inactive codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {α β g a i j k : ZFSet.{u}}
  {G H K : Set ZFSet.{u}}

private theorem cover_trans {L T U : ZFSet.{u}} (h : Covered G H L T) (h' : Covered H K T U) :
    Covered G K L U := by
  intro ζ ν hν
  obtain ⟨μ, hμ, e⟩ := h _ _ hν
  obtain ⟨σ, hσ, f⟩ := h' _ _ hμ
  exact ⟨σ, hσ, e.trans f⟩

private theorem coin_factor {x y z : Prop} (he : z ↔ ¬ (x ↔ y))
    (hi : i ∈ aleph1In M.carrier) (hk : k ∈ aleph1In M.carrier) (h : Coin.Match z i k) :
    ∃ j ∈ aleph1In M.carrier, Coin.Match x i j ∧ Coin.Match y j k := by
  by_cases hx : x
  · by_cases hy : y
    · obtain rfl := h.2 (fun hz ↦ he.mp hz (iff_of_true hx hy))
      obtain ⟨j, hj, hm⟩ := Coin.total omega_subset_aleph1In x hi
      exact ⟨j, hj, hm, (propext (iff_of_true hx hy)) ▸ hm.symm⟩
    exact ⟨k, hk, by simpa only [he, hx, hy, iff_false, not_true_eq_false, not_false_eq_true]
      using h, Coin.Match.refl hy _⟩
  refine ⟨i, hi, Coin.Match.refl hx _, ?_⟩
  simpa only [he, hx, false_iff, not_not] using h

namespace Config

theorem Valid.factor (h : c.Valid M) (hg : g ∈ c.C)
    (hi : i ∈ aleph1In M.carrier) (hk : k ∈ aleph1In M.carrier)
    (hm : ∃ j ∈ aleph1In M.carrier, c.Pair B g β G H i j)
    (he : c.Pair B (mix g a) β G K i k) :
    ∃ j ∈ aleph1In M.carrier, c.Pair B g β G H i j ∧ c.Pair B a β H K j k := by
  obtain ⟨j, hj, hu⟩ := hm
  have hv := h.swap hg hu
  unfold Pair WithHechler.Pair at *
  split_ifs at * with hq ht ho
  · have e := hv.comp h.table hg he
    rw [mix_comm g (mix g a), mix_comm g a, mix_cancel] at e
    exact ⟨j, hj, hu, e⟩
  · exact ⟨j, hj, hu, hv.stem.trans he.stem, cover_trans hv.forth he.forth,
      cover_trans he.back hv.back⟩
  · exact coin_factor h.layout.change_mix hi hk he
  exact ⟨j, hj, hu, hv.1.trans he.1, hv.2.trans he.2⟩

/-- The identity change matches every code to itself. -/
theorem pair_self (c : Config.{u}) (B : Book M) (β : ZFSet.{u}) (G : Set ZFSet.{u})
    (i : ZFSet.{u}) : c.Pair B ∅ β G G i i := by
  unfold Pair WithHechler.Pair
  split_ifs
  · exact Match.zero _ _ _ _
  · exact ⟨rfl, fun _ _ e ↦ ⟨_, e, rfl⟩, fun _ _ e ↦ ⟨_, e, rfl⟩⟩
  · exact Coin.Match.refl notMem_changes_empty _
  exact ⟨rfl, rfl⟩

theorem eq_of_zero (hi : B.Index α) (hg : IsGeneric (B.poset hi) G)
    (hh : IsGeneric (B.poset hi) H) (hp : c.Paired B ∅ α G H) : G = H := by
  induction α using ZFSet.inductionOn generalizing G H with
  | _ α ih =>
  refine Set.ext fun p ↦ ?_
  by_cases hm : p ∈ fsDomain M.carrier α
  · rw [mem_iff_coord hi hg hm, mem_iff_coord hi hh hm]
    refine forall_congr' fun β ↦ forall_congr' fun i ↦ imp_congr_right fun e ↦ ?_
    obtain ⟨hβ, hv, -⟩ := pair_mem_condition hi hm e
    have hj := B.index_of_mem hi hβ
    have hs := B.subset_of_mem hi hβ
    have h' := ih β hβ hj (res_generic hi hj hs hg) (res_generic hi hj hs hh)
      (hp.res hi hj hs hg hh)
    exact hp β hβ _ hv _ hv (h' ▸ c.pair_self _ _ _ _)
  exact iff_of_false (fun h ↦ hm (hg.subset h)) (fun h ↦ hm (hh.subset h))

theorem Valid.compose (h : c.Valid M) (h0 : g ∈ c.C) (hm : c.Carries B g α) (hi : B.Index α)
    (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H)
    (hu : c.Paired B g α G H) (hv : c.Paired B a α H K) : c.Paired B (mix g a) α G K := by
  intro β hβ i hi' k hk he
  obtain ⟨j, hj, h₁, h₂⟩ := h.factor h0 hi' hk (hm.total hi hg hh hu hβ hi') he
  exact (hu β hβ i hi' j hj h₁).trans (hv β hβ j hj k hk h₂)

end Config

end TopologyByExample.Forcing.MixedTower.Orbit
