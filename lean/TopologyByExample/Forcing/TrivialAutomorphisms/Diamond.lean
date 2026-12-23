/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat

/-!
# The diamond principle on a stationary set

In a transitive model of `V = L`, Fleissner's diamond principle for stationary systems holds at
every regular uncountable cardinal. For a constant system it is the diamond principle on a
stationary set `S`: one sequence guesses every function from `κ` to `κ` at stationarily many
members of `S`. For `κ = ω₂` and the set of the ordinals of cofinality `ω₁` this is the form needed
to guess names in an iteration of length `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The diamond principle at `κ` on the set `S`: a sequence in `M` guesses the restrictions of each
function from `κ` to `κ` at stationarily many members of `S`. -/
@[expose] def DiamondOnIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ S : ZFSet.{u}) : Prop :=
  ∃ g ∈ M, ZFSet.IsFunc κ (powersetIn M (ZFSet.prod κ κ)) g ∧
    (∀ α ∈ κ, ZFSet.IsFunc α κ (apply g α)) ∧
    ∀ f ∈ funsIn M κ κ,
      IsStationaryInAt M κ (ZFSet.sep (fun α ↦ α ∈ S ∧ restrict f α = apply g α) κ)

/-- Diamond for stationary systems gives diamond on each stationary set of a regular uncountable
cardinal. -/
theorem DiamondStatIn.on (h : DiamondStatIn M) {κ S : ZFSet.{u}} (hκ : κ ∈ M)
    (hr : IsRegularUncountableIn M κ) (hS : S ∈ M) (hs : IsStationaryInAt M κ S) :
    DiamondOnIn M κ S := by
  have hF := funsIn_mem hκ hκ
  have hc : ZFSet.IsFunc (funsIn M κ κ) (powersetIn M κ) (ZFSet.prod (funsIn M κ κ) {S}) := by
    refine ⟨fun p hp ↦ ?_, fun f hf ↦ ⟨S, ZFSet.pair_mem_prod.mpr ⟨hf,
      ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨f, hf, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain rfl := ZFSet.mem_singleton.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hf, (mem_powersetIn hκ).mpr ⟨hS, hs.1⟩⟩
  have ha {f : ZFSet.{u}} (hf : f ∈ funsIn M κ κ) :
      apply (ZFSet.prod (funsIn M κ κ) {S}) f = S :=
    apply_eq_of_mem (isFunction_of_isFunc hc)
      (ZFSet.pair_mem_prod.mpr ⟨hf, ZFSet.mem_singleton.mpr rfl⟩)
  obtain ⟨g, hg, h1, h2, h3⟩ := h κ hκ hr _ (prod_mem hF (singleton_mem hS)) ⟨hc,
    fun f hf ↦ (ha hf).symm ▸ hs, fun f hf f' hf' α _ _ ↦ by rw [ha hf, ha hf']⟩
  refine ⟨g, hg, h1, h2, fun f hf ↦ ?_⟩
  simpa only [ha hf] using h3 f hf

/-- Some countable transitive model of `V = L` satisfies the diamond principle on every stationary
set of every regular uncountable cardinal. -/
theorem exists_ctm_diamondOnIn : ∃ M : CTM.{u}, Satisfies M.carrier axL.{u} ∧
    ∀ κ ∈ M.carrier, IsRegularUncountableIn M.carrier κ → ∀ S ∈ M.carrier,
      IsStationaryInAt M.carrier κ S → DiamondOnIn M.carrier κ S :=
  let ⟨M, h1, h2, _⟩ := exists_ctm_diamondStat.{u}
  ⟨M, h1, fun _ hκ hr _ hS hs ↦ h2.on hκ hr hS hs⟩

end TopologyByExample.Forcing
