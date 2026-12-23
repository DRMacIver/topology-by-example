/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Extension
import all TopologyByExample.Forcing.SplittingCompacta.Extension

/-!
# Sets read off from names

A subset of `ω₁ × ω₁` in a generic extension is read off by the filter from a name, a relation
between pairs of countable ordinals and conditions. A set supported by `S` is read off from a name
using only conditions with support contained in `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

/-- The set of pairs of members of `o` which the filter `g` reads from the name `F`. -/
@[expose] def reading (o g F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ p ∈ g, ZFSet.pair e p ∈ F) (ZFSet.prod o o)

namespace Supports

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {P κ s g : ZFSet.{u}}

private theorem eq_reading {S S' E : ZFSet.{u}}
    (hE : E ⊆ ZFSet.prod (aleph1In M) (aleph1In M)) (h : SupportedBy M P κ s g S E)
    (hS : S ⊆ S') :
    ∃ F ∈ powersetIn M (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) P),
      (∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ p ∈ P, ZFSet.pair e p ∈ F →
        ∀ c ∈ cntSubsetsIn M κ, ZFSet.pair p c ∈ s → c ⊆ S') ∧
      reading (aleph1In M) g F = E := by
  obtain ⟨F, hF, hFs, hFE⟩ := h
  refine ⟨F, hF, fun e he p hp h c hc hpc ↦ (hFs e he p hp h c hc hpc).trans hS, ?_⟩
  ext e
  rw [reading, ZFSet.mem_sep]
  exact ⟨fun ⟨h, h'⟩ ↦ (hFE e h).mpr h', fun h ↦ ⟨hE h, (hFE e (hE h)).mp h⟩⟩

end Supports

end TopologyByExample.Forcing.SplittingCompacta
