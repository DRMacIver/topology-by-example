/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Stable

/-!
# Bounds for indexed families of open sets

Intersections of closed sets over tails give the recurrence of all sufficiently late members
of an open cover, point by point. Intersections over initial segments show that a bounded
subfamily suffices for each tail. Both bounds are preserved on pullback and countable unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

/-- Two ordinal bounds for a family of subsets of `X` indexed by `J`. -/
structure CoverBounds (V : Set ZFSet.{u}) [TransitiveModel V] (J X : ZFSet.{u})
    (U : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Every point in a sufficiently late member belongs to arbitrarily late members. -/
  recurrent : ∃ γ ∈ aleph1In V, ∀ i ∈ J, γ ∈ i → ∀ x ∈ X, U i x →
    ∀ α ∈ aleph1In V, ∃ j ∈ J, α ∈ j ∧ U j x
  /-- Every tail has a bounded initial segment covering all its points. -/
  initial : ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, ∀ i ∈ J, α ∈ i →
    ∀ x ∈ X, U i x → ∃ j ∈ J, α ∈ j ∧ j ∈ β ∧ U j x

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B H n J X Y : ZFSet.{u}}
  {K U T : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A definable family of complements of closed sets has the two bounds. -/
theorem Dense.coverBounds (h : Dense V B H n) (hX : funsIn V n B ∈ V) (hJ : J ∈ V)
    (hs : J ⊆ aleph1In V) (hd : Definable2 V K)
    (hk : ∀ i ∈ J, Closed V B H n (K i)) :
    CoverBounds V J (funsIn V n B) (fun i b ↦ ¬ K i b) := by
  constructor
  · obtain ⟨γ, hγ, htail⟩ := h.increasing hX
      (K := fun ξ b ↦ ∀ i ∈ J, ξ ∈ i → K i b) (by zfdef [hd])
      (fun _ _ I hI hu f hf hff b hb hc ha i hi hlt ↦
        hk i hi I hI hu f hf hff b hb (fun _ hj ↦ hc _ hj i hi hlt) ha)
      fun _ _ _ _ hlt _ _ he i hi hit ↦ he i hi (mem_aleph1In_trans (hs hi) hlt hit)
    refine ⟨γ, hγ, fun i hi hγi x hx hix α hα ↦ ?_⟩
    by_contra! hn
    exact hix (htail x hx α hα hn i hi hγi)
  intro α hα
  have hαV := trans aleph1In_mem hα
  obtain ⟨β, hβ, hinit⟩ := h.decreasing hX
    (K := fun ξ b ↦ ∀ i ∈ J, α ∈ i → i ∈ ξ → K i b) (by zfdef [hd])
    (fun _ _ I hI hu f hf hff b hb hc ha i hi hai hlt ↦
      hk i hi I hI hu f hf hff b hb (fun _ hj ↦ hc _ hj i hi hai hlt) ha)
    fun _ _ _ hβ hlt _ _ he i hi hai hit ↦ he i hi hai (mem_aleph1In_trans hβ hit hlt)
  refine ⟨β, hβ, fun i hi hai x hx hix ↦ ?_⟩
  by_contra! hn
  exact hix (hinit x hx hn _ (succ_mem_aleph1 (hs hi)) i hi hai (ZFSet.mem_insert _ _))

/-- Pull back a family with cover bounds along any pointwise representation. -/
theorem CoverBounds.pullback (h : CoverBounds V J X U)
    (he : ∀ y ∈ Y, ∃ x ∈ X, ∀ i ∈ J, T i y ↔ U i x) : CoverBounds V J Y T := by
  constructor
  · obtain ⟨γ, hγ, ht⟩ := h.recurrent
    refine ⟨γ, hγ, fun i hi hei y hy hiy α hα ↦ ?_⟩
    obtain ⟨x, hx, he⟩ := he y hy
    obtain ⟨j, hj, ha, hu⟩ := ht i hi hei x hx ((he i hi).mp hiy) α hα
    exact ⟨j, hj, ha, (he j hj).mpr hu⟩
  intro α hα
  obtain ⟨β, hβ, hi⟩ := h.initial α hα
  refine ⟨β, hβ, fun i hii hei y hy hiy ↦ ?_⟩
  obtain ⟨x, hx, he⟩ := he y hy
  obtain ⟨j, hj, ha, hb, hu⟩ := hi i hii hei x hx ((he i hii).mp hiy)
  exact ⟨j, hj, ha, hb, (he j hj).mpr hu⟩

/-- Combine the bounds on countably many pieces of the domain. -/
theorem coverBounds_of_countable (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hX : X ∈ V) (hd : Definable2 V U) (hk : Definable2 V K)
    (he : ∀ x ∈ X, ∃ l ∈ ZFSet.omega, K l x)
    (h : ∀ l ∈ ZFSet.omega, CoverBounds V J (ZFSet.sep (K l) X) U) :
    CoverBounds V J X U := by
  constructor
  · obtain ⟨γ, hγ, hw⟩ := exists_countable_bound (M := V) omega_mem isCountableIn_omega
      (R := fun l γ ↦ ∀ i ∈ J, γ ∈ i → ∀ x ∈ X, K l x → U i x →
        ∀ α ∈ aleph1In V, ∃ j ∈ J, α ∈ j ∧ U j x)
      (by zfdef [hd, hk]) fun l hl ↦ by
        obtain ⟨γ, hγ, ht⟩ := (h l hl).recurrent
        exact ⟨γ, hγ, fun i hi hg x hx hxl ↦ ht i hi hg x (ZFSet.mem_sep.mpr ⟨hx, hxl⟩)⟩
    refine ⟨γ, hγ, fun i hi hγi x hx hix ↦ ?_⟩
    obtain ⟨l, hl, hxl⟩ := he x hx
    obtain ⟨δ, hδ, hh⟩ := hw l hl
    exact hh i hi (mem_aleph1In_trans (hs hi) hδ hγi) x hx hxl hix
  intro α hα
  have hαV := trans aleph1In_mem hα
  obtain ⟨β, hβ, hw⟩ := exists_countable_bound (M := V) omega_mem isCountableIn_omega
    (R := fun l β ↦ ∀ i ∈ J, α ∈ i → ∀ x ∈ X, K l x → U i x →
      ∃ j ∈ J, α ∈ j ∧ j ∈ β ∧ U j x)
    (by zfdef [hd, hk]) fun l hl ↦ by
      obtain ⟨β, hβ, hb⟩ := (h l hl).initial α hα
      exact ⟨β, hβ, fun i hi ha x hx hxl ↦ hb i hi ha x (ZFSet.mem_sep.mpr ⟨hx, hxl⟩)⟩
  refine ⟨β, hβ, fun i hi hαi x hx hix ↦ ?_⟩
  obtain ⟨l, hl, hxl⟩ := he x hx
  obtain ⟨δ, hδ, hh⟩ := hw l hl
  obtain ⟨j, hj, ha, he, hu⟩ := hh i hi hαi x hx hxl hix
  exact ⟨j, hj, ha, mem_aleph1In_trans hβ he hδ, hu⟩

end TopologyByExample.Forcing.LabelCovers
