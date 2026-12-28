/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Separation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Sequences which hit the large sets of a model

Let `E` be a family of subsets of a set `I`. A subset of `I` is large if it meets each member of
`E`. Let `T` be a relation between the members of an ordinal `O` and subsets of `I`. A model keeps
`T` if for each large set `D` of the model there is `ξ ∈ O` such that `D` meets each set `a` with
`(η, a) ∈ T` for `η > ξ` (`EventuallyHits`). Splitting families, unbounded families of functions and
towers are examples: for a splitting family `(S_η)` the large sets are the infinite sets, and the
sets which belong to `η` are the final segments of `S_η` and of its complement.

`HitsBelow` is the condition on an order which ensures that a generic filter keeps `T`. It is about
the tables which are names for large sets: a table gives to each condition the elements of `I` which
the condition forces into the named set.

* `HitsBelow.eventuallyHits`: a filter which meets the dense sets of the model gives only large sets
  which are hit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Each set of `N` which meets the members of `E` meets the sets which `T` relates to the members
of `O` from some point on. -/
def EventuallyHits (N : Set ZFSet.{u}) (I E T O : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, D ⊆ I → (∀ e ∈ E, ∃ i ∈ e, i ∈ D) →
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∀ a, ZFSet.pair η a ∈ T → ∃ i ∈ a, i ∈ D

/-- Let `Y` be a table in `N` which is decreasing for the order `R` on `W`. If the rows of `Y` meet
the members of `E` densely, then they meet densely the sets which `T` relates to the members of `O`
from some point on. -/
def HitsBelow (N : Set ZFSet.{u}) (W R I E T O : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ ZFSet.prod W I →
    (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ Y → ZFSet.pair ζ' i ∈ Y) →
    (∀ ζ ∈ W, ∀ e ∈ E, ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧ ∃ i ∈ e, ZFSet.pair ζ' i ∈ Y) →
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∀ a, ZFSet.pair η a ∈ T →
      ∀ ζ ∈ W, ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧ ∃ i ∈ a, ZFSet.pair ζ' i ∈ Y

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W R I E T O : ZFSet.{u}}

/-- **Generic filters keep a sequence.** Let `H` be a directed set which meets the dense sets of
`N`, and let `D` be the union of the rows with index in `H` of a decreasing table of `N`. If `D` is
large, then it is hit from some point on. -/
theorem HitsBelow.eventuallyHits (h : HitsBelow N W R I E T O) (hW : W ∈ N) (hR : R ∈ N)
    (hRW : R ⊆ ZFSet.prod W W) (hI : I ∈ N) (hE : E ∈ N) (hT : T ∈ N)
    (hrefl : ∀ ζ ∈ W, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ζ ζ' ζ'', ZFSet.pair ζ ζ' ∈ R → ZFSet.pair ζ' ζ'' ∈ R → ZFSet.pair ζ ζ'' ∈ R)
    {H : ZFSet.{u}} (hHW : H ⊆ W)
    (hdir : ∀ ζ ∈ H, ∀ ζ' ∈ H, ∃ θ ∈ H, ZFSet.pair θ ζ ∈ R ∧ ZFSet.pair θ ζ' ∈ R)
    (hgen : ∀ D ∈ N, (∀ ζ ∈ W, ∃ ζ' ∈ D, ζ' ∈ W ∧ ZFSet.pair ζ' ζ ∈ R) → ∃ ζ ∈ H, ζ ∈ D)
    {Y : ZFSet.{u}} (hY : Y ∈ N)
    (hYd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ Y → ZFSet.pair ζ' i ∈ Y)
    {D : ZFSet.{u}} (hDI : D ⊆ I) (hD : ∀ i ∈ I, i ∈ D ↔ ∃ ζ ∈ H, ZFSet.pair ζ i ∈ Y)
    (hl : ∀ e ∈ E, ∃ i ∈ e, i ∈ D) :
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∀ a, ZFSet.pair η a ∈ T → ∃ i ∈ a, i ∈ D := by
  have hRl {ζ ζ' : ZFSet.{u}} (h : ZFSet.pair ζ ζ' ∈ R) : ζ ∈ W :=
    (ZFSet.pair_mem_prod.mp (hRW h)).1
  -- Some member of the filter forces the set to be large.
  obtain ⟨ζ₀, hζ₀, hlarge⟩ : ∃ ζ₀ ∈ H, ∀ ζ, ZFSet.pair ζ ζ₀ ∈ R → ∀ e ∈ E,
      ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧ ∃ i ∈ e, i ∈ I ∧ ZFSet.pair ζ' i ∈ Y := by
    let B := ZFSet.sep (fun ζ ↦ ∃ e ∈ E, ∀ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ R → ∀ i ∈ I, i ∈ e →
      ZFSet.pair ζ' i ∉ Y) W
    have hB : B ∈ N := sep_mem_of_definable (by zfdef) hW
    obtain ⟨ζ₀, hζ₀, hζ₀'⟩ := hgen
      (ZFSet.sep (fun ζ ↦ ζ ∈ B ∨ ∀ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ R → ζ' ∉ B) W)
      (sep_mem_of_definable (by zfdef) hW) fun ζ hζ ↦ by
        by_cases hc : ∃ ζ' ∈ B, ZFSet.pair ζ' ζ ∈ R
        · obtain ⟨ζ', h1, h2⟩ := hc
          exact ⟨ζ', ZFSet.mem_sep.mpr ⟨hRl h2, .inl h1⟩, hRl h2, h2⟩
        · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr fun ζ' _ h h' ↦ hc ⟨ζ', h', h⟩⟩, hζ, hrefl ζ hζ⟩
    refine ⟨ζ₀, hζ₀, fun ζ hζ e he ↦ ?_⟩
    rcases (ZFSet.mem_sep.mp hζ₀').2 with h1 | h1
    · obtain ⟨-, e, he, h1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨i, hie, hiD⟩ := hl e he
      obtain ⟨ζ', hζ', hi⟩ := (hD i (hDI hiD)).mp hiD
      obtain ⟨θ, hθ, h2, h3⟩ := hdir _ hζ₀ _ hζ'
      exact (h1 θ (hHW hθ) h2 i (hDI hiD) hie (hYd _ _ _ h3 hi)).elim
    · by_contra hno
      refine h1 ζ (hRl hζ) hζ (ZFSet.mem_sep.mpr ⟨hRl hζ, e, he, fun ζ' _ h2 i hi hie h3 ↦ ?_⟩)
      exact hno ⟨ζ', h2, i, hie, hi, h3⟩
  -- Add everything to the rows of the conditions incompatible with this member.
  let Y' := ZFSet.pairSep (fun ζ i ↦ ZFSet.pair ζ i ∈ Y ∨ ∀ θ ∈ W, ZFSet.pair θ ζ ∈ R →
    ZFSet.pair θ ζ₀ ∉ R) W I
  have hζ₀N := trans hW (hHW hζ₀)
  have hY' : Y' ∈ N := by
    have hQ : Definable2 N fun ζ i ↦ ZFSet.pair ζ i ∈ Y ∨ ∀ θ ∈ W, ZFSet.pair θ ζ ∈ R →
      ZFSet.pair θ ζ₀ ∉ R := by zfdef
    exact pairSep_mem hQ hW hI
  have hYm {ζ i : ZFSet.{u}} : ZFSet.pair ζ i ∈ Y' ↔ ζ ∈ W ∧ i ∈ I ∧
      (ZFSet.pair ζ i ∈ Y ∨ ∀ θ ∈ W, ZFSet.pair θ ζ ∈ R → ZFSet.pair θ ζ₀ ∉ R) :=
    pair_mem_pairSep
  obtain ⟨ξ, hξ, hhit⟩ := h Y' hY' (fun z hz ↦ by
      obtain ⟨ζ, h1, i, h2, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩) (fun ζ ζ' i hle hi ↦ by
      obtain ⟨-, hiI, h1⟩ := hYm.mp hi
      exact hYm.mpr ⟨hRl hle, hiI, h1.imp (hYd _ _ _ hle) fun h2 θ hθ h3 ↦
        h2 θ hθ (htr _ _ _ h3 hle)⟩) fun ζ hζ e he ↦ by
      by_cases hc : ∃ θ ∈ W, ZFSet.pair θ ζ ∈ R ∧ ZFSet.pair θ ζ₀ ∈ R
      · obtain ⟨θ, -, h1, h2⟩ := hc
        obtain ⟨ζ', h3, i, hie, hi, h4⟩ := hlarge θ h2 e he
        exact ⟨ζ', htr _ _ _ h3 h1, i, hie, hYm.mpr ⟨hRl h3, hi, .inl h4⟩⟩
      · obtain ⟨i, hie, hiD⟩ := hl e he
        exact ⟨ζ, hrefl ζ hζ, i, hie, hYm.mpr ⟨hζ, hDI hiD, .inr fun θ hθ h1 h2 ↦
          hc ⟨θ, hθ, h1, h2⟩⟩⟩
  refine ⟨ξ, hξ, fun η hη hlt a ha ↦ ?_⟩
  have haN : a ∈ N := trans (ran_mem hT) (mem_ran.mpr ⟨η, ha⟩)
  obtain ⟨ζ, hζ, hζ'⟩ := hgen (ZFSet.sep (fun ζ ↦ ∃ i ∈ a, ZFSet.pair ζ i ∈ Y') W)
    (sep_mem_of_definable (by zfdef) hW) fun ζ hζ ↦ by
      obtain ⟨ζ', h1, i, hi, h2⟩ := hhit η hη hlt a ha ζ hζ
      exact ⟨ζ', ZFSet.mem_sep.mpr ⟨hRl h1, i, hi, h2⟩, hRl h1, h1⟩
  obtain ⟨-, i, hi, hiY⟩ := ZFSet.mem_sep.mp hζ'
  obtain ⟨-, hiI, h1⟩ := hYm.mp hiY
  obtain ⟨θ, hθ, h2, h3⟩ := hdir _ hζ _ hζ₀
  exact ⟨i, hi, (hD i hiI).mpr ⟨ζ, hζ, h1.resolve_right fun h4 ↦ h4 θ (hHW hθ) h2 h3⟩⟩

end TopologyByExample.Forcing
