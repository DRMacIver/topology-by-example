/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceArms.Features
public import TopologyByExample.Slices.FiniteT0.UpperBoundMaps
public import TopologyByExample.Theorems.CutPoints

/-!
# Connected fixed-point spaces of every infinite cardinality

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

local notation "X" => Space I 𝒰
local notation "pt" => @node I 𝒰
local notation "p" => @tip I 𝒰

open Cardinal

theorem preconnected (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) : PreconnectedSpace X := by
  have : FixedPointProperty X := fixed h𝒰
  exact FinitePoset.UpperBound.preconnectedSpace_of_fixedPointProperty _

/-- Any union of entire arms is open. -/
theorem open_arms (S : Set I) : IsOpen (pt '' (Prod.fst ⁻¹' S)) := by
  apply (op _).mpr
  constructor
  · rintro a b ⟨c, hc, hca⟩ hab
    have e : c = a := Option.some.inj hca
    have ha : a.1 ∈ S := e ▸ hc
    exact ⟨b, (show b.1 ∈ S from (nearR hab).1 ▸ ha), rfl⟩
  · rintro ⟨c, -, he⟩
    exact (Option.some_ne_none c he).elim

/-- Deleting the common point separates every arm from the others. -/
theorem cut [Nontrivial I] (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) : HasCutPoint X := by
  have : PreconnectedSpace X := preconnected h𝒰
  refine ⟨p, fun hc ↦ ?_⟩
  obtain ⟨i, j, hne⟩ := exists_pair_ne I
  have sub : ({p} : Set X)ᶜ ⊆ pt '' (Prod.fst ⁻¹' {i}) ∪ pt '' (Prod.fst ⁻¹' {i}ᶜ) := by
    intro y hy
    cases y with
    | none => exact (hy rfl).elim
    | some a =>
      by_cases h : a.1 = i
      · exact .inl ⟨a, h, rfl⟩
      exact .inr ⟨a, h, rfl⟩
  obtain ⟨y, -, ⟨a, ha, rfl⟩, b, hb, he⟩ :=
    hc _ _ (open_arms _) (open_arms _) sub
      ⟨pt (i, 0), Option.some_ne_none _, _, rfl, rfl⟩
      ⟨pt (j, 0), Option.some_ne_none _, _, hne.symm, rfl⟩
  exact hb (show b ∈ Prod.fst ⁻¹' {i} from (Option.some.inj he : b = a).symm ▸ ha)

/-- No upper cardinal bound follows even with T₀ separation. -/
theorem spectrum (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), #Y = κ ∧ T0Space Y ∧ ¬T1Space Y ∧
      PreconnectedSpace Y ∧ HasCutPoint Y ∧ AnticompactSpace Y ∧ FixedPointProperty Y ∧
      StronglyParacompactSpace Y := by
  have : Infinite κ.out := aleph0_le_mk_iff.mp ((mk_out κ).symm ▸ hκ)
  let Y := Space κ.out (hyperfilter ℕ)
  have hf : (hyperfilter ℕ : Filter ℕ) ≤ cofinite := hyperfilter_le_cofinite
  exact ⟨Y, inferInstance, cardinality.trans (mk_out κ), inferInstance, not_t1,
    preconnected hf, cut hf, anticompact hf, fixed hf, stronglyParacompact hf⟩

end

end TopologyByExample.FenceArms
