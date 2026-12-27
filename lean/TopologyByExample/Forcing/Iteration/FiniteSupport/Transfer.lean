/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Extension.Model
import TopologyByExample.Forcing.Cardinals.SmallSubsets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Posets as preorders on a fixed set

A poset `Q` which injects into a set `W` is given by a preorder on `W` and a map `π` of `W` onto
`Q`.

* `exists_surjection_map_empty`: there is a map `π` which sends `∅` to the largest condition.
* `pullback_le_mem`: the preorder belongs to the model.
* `exists_filter_of_pullback`: a directed set for the preorder gives a filter on `Q`.
* `exists_dense_relation`: a small family of dense sets is given by one relation on `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W : ZFSet.{u}} (Q : ForcingPoset N)

/-- A poset which injects into `W` is the image of `W` under a map which sends `∅` to the largest
condition. -/
theorem exists_surjection_map_empty (hW : W ∈ N) (h0 : ∅ ∈ W) (hQ : HasInjectionIn N Q.P W) :
    ∃ π ∈ N, ZFSet.IsFunc W Q.P π ∧ apply π ∅ = Q.one ∧ ∀ p ∈ Q.P, ∃ ξ ∈ W, apply π ξ = p := by
  obtain ⟨π, hπ, hs, h1⟩ := exists_surjection_apply_empty hW h0 Q.P_mem Q.one_mem_P hQ
  exact ⟨π, hπ, hs.1, h1, fun p hp ↦ have ⟨ξ, hξ, h⟩ := hs.2 p hp
    ⟨ξ, hξ, apply_eq_of_mem (isFunction_of_isFunc hs.1) h⟩⟩

/-- The preorder on `W` induced by a map into a poset belongs to the model. -/
theorem pullback_le_mem (hW : W ∈ N) {π : ZFSet.{u}} (hπ : π ∈ N) :
    ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) W W ∈ N := by
  have h := Q.le_mem
  have hR : Definable2 N fun ξ η ↦ ZFSet.pair (apply π ξ) (apply π η) ∈ Q.le := by zfdef
  exact pairSep_mem hR hW hW

/-- The image of a directed set for the induced preorder generates a filter. -/
theorem exists_filter_of_pullback {π l H' : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc W Q.P π)
    (hl : ∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair ξ η ∈ l → Q.Le (apply π ξ) (apply π η)) (hH' : H' ∈ N)
    (hHW : H' ⊆ W) (hne : ∃ ξ, ξ ∈ H')
    (hdir : ∀ ξ ∈ H', ∀ η ∈ H', ∃ ζ ∈ H', ZFSet.pair ζ ξ ∈ l ∧ ZFSet.pair ζ η ∈ l) :
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ ξ ∈ H', apply π ξ ∈ H := by
  have hle := Q.le_mem
  have hπP {ξ : ZFSet.{u}} (hξ : ξ ∈ H') : apply π ξ ∈ Q.P := apply_mem_codomain hπf (hHW hξ)
  have hS : Definable1 N fun q ↦ ∃ ξ ∈ H', ZFSet.pair (apply π ξ) q ∈ Q.le := by zfdef
  have hm (q : ZFSet.{u}) : q ∈ ZFSet.sep (fun q ↦ ∃ ξ ∈ H', ZFSet.pair (apply π ξ) q ∈ Q.le) Q.P ↔
      ∃ ξ ∈ H', Q.Le (apply π ξ) q :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨_, _, h⟩ ↦ ForcingPoset.Le.mem_right h)
  refine ⟨_, sep_mem_of_definable hS Q.P_mem, ZFSet.sep_subset, (hm _).mpr
    (hne.imp fun ξ hξ ↦ ⟨hξ, Q.le_one _ (hπP hξ)⟩), fun p hp q _ hpq ↦ ?_, fun p hp q hq ↦ ?_,
    fun ξ hξ ↦ (hm _).mpr ⟨ξ, hξ, Q.le_refl _ (hπP hξ)⟩⟩
  · obtain ⟨ξ, hξ, h⟩ := (hm p).mp hp
    exact (hm q).mpr ⟨ξ, hξ, Q.le_trans h hpq⟩
  · obtain ⟨ξ, hξ, h⟩ := (hm p).mp hp
    obtain ⟨η, hη, h'⟩ := (hm q).mp hq
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    exact ⟨_, (hm _).mpr ⟨ζ, hζ, Q.le_refl _ (hπP hζ)⟩, Q.le_trans (hl _ (hHW hζ) _ (hHW hξ) h1) h,
      Q.le_trans (hl _ (hHW hζ) _ (hHW hη) h2) h'⟩

/-- A family of dense sets which injects into `W` is given by a relation on `W`. -/
theorem exists_dense_relation (hW : W ∈ N) {π 𝒟 : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc W Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ W, apply π ξ = p) (h𝒟 : 𝒟 ∈ N)
    (h𝒟i : HasInjectionIn N 𝒟 W) (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ E ∈ N, E ⊆ ZFSet.prod W W ∧ (∀ γ ∈ W, ∀ ξ ∈ W, ∃ η ∈ W, ZFSet.pair γ η ∈ E ∧
      Q.Le (apply π η) (apply π ξ)) ∧
      ∀ D ∈ 𝒟, ∃ γ ∈ W, ∀ ξ, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D := by
  obtain ⟨i, hi, hif, hii⟩ := h𝒟i
  have hR : Definable2 N fun γ ξ ↦ ∀ D ∈ 𝒟, ZFSet.pair D γ ∈ i → apply π ξ ∈ D := by zfdef
  have hE {γ ξ : ZFSet.{u}} : ZFSet.pair γ ξ ∈ ZFSet.pairSep (fun γ ξ ↦ ∀ D ∈ 𝒟,
      ZFSet.pair D γ ∈ i → apply π ξ ∈ D) W W ↔ γ ∈ W ∧ ξ ∈ W ∧ ∀ D ∈ 𝒟, ZFSet.pair D γ ∈ i →
        apply π ξ ∈ D := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨γ, ha, ξ, hb, rfl, h⟩⟩
  refine ⟨_, pairSep_mem hR hW hW, fun z hz ↦ ?_, fun γ hγ ξ hξ ↦ ?_, fun D hD ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · have hξP := apply_mem_codomain hπf hξ
    by_cases h : ∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i
    · obtain ⟨D, hD, hDγ⟩ := h
      obtain ⟨q, hq, hqξ⟩ := h𝒟d D hD _ hξP
      obtain ⟨η, hη, rfl⟩ := hπs q hqξ.mem_left
      exact ⟨η, hη, hE.mpr ⟨hγ, hη, fun D' hD' h' ↦ hii D' hD' D hD γ hγ h' hDγ ▸ hq⟩, hqξ⟩
    · exact ⟨ξ, hξ, hE.mpr ⟨hγ, hξ, fun D hD h' ↦ (h ⟨D, hD, h'⟩).elim⟩, Q.le_refl _ hξP⟩
  · obtain ⟨γ, hγ, -⟩ := hif.2 D hD
    exact ⟨γ, (ZFSet.pair_mem_prod.mp (hif.1 hγ)).2, fun ξ h ↦ (hE.mp h).2.2 D hD hγ⟩

end TopologyByExample.Forcing
