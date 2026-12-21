/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Ultrafilter
import Mathlib.Tactic.TypeStar

/-!
# Inverse evaluation via stable compact subsets

Suppose each convergent ultrafilter contains a compact set with open
stabilizer, and any limit in that set specializes to every other limit.
In a locally compact space this suffices for continuity of inverse evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- Give the group the topology induced by its inclusion into the continuous maps. -/
local instance homeoTopology {X : Type*} [TopologicalSpace X] :
    TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

/-- A compact set stabilized near the identity can control inverse evaluation
even at limits outside the set. -/
theorem compactOpen_of_stable_compacts {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    (h : ∀ (u : Ultrafilter X) (x : X), ↑u ≤ 𝓝 x →
      ∃ P : Set X, P ∈ u ∧ IsCompact P ∧
        (∀ᶠ g : X ≃ₜ X in @nhds _ (compactOpenHomeoTopology X) (Homeomorph.refl X), g '' P = P) ∧
        ∀ y ∈ P, ↑u ≤ 𝓝 y → y ⤳ x) :
    CompactOpenHomeoGroup X := by
  have coe : Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
    continuous_induced_dom
  have ev : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) :=
    (coe.comp continuous_fst).eval continuous_snd
  have inv : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2) := by
    apply continuous_iff_ultrafilter.mpr
    rintro ⟨f, x⟩ u hu
    have ht : Tendsto Prod.snd u.toFilter (𝓝 x) := (continuous_snd.tendsto (f, x)).mono_left hu
    obtain ⟨P, hp, hc, hs, href⟩ := h (u.map Prod.snd) x ht
    let k : (X ≃ₜ X) × X → X ≃ₜ X := fun p ↦ f.symm.trans p.1
    have hk : Continuous k := by
      rw [continuous_induced_rng]
      exact (ContinuousMap.continuous_precomp f.symm.toContinuousMap).comp (coe.comp continuous_fst)
    have hk' : Tendsto k u (𝓝 (Homeomorph.refl X)) := by
      rw [← f.symm_trans_self]
      exact (hk.tendsto (f, x)).mono_left hu
    let r : (X ≃ₜ X) × X → X := fun p ↦ (k p).symm p.2
    have hr : P ∈ u.map r := by
      have hm : ∀ᶠ p in u.toFilter, p.2 ∈ P := hp
      change ∀ᶠ p in u.toFilter, r p ∈ P
      filter_upwards [hm, hk'.eventually hs] with p hmem heq
      obtain ⟨a, ha, he⟩ := (show p.2 ∈ k p '' P by rwa [heq])
      change (k p).symm p.2 ∈ P
      rwa [← he, Homeomorph.symm_apply_apply]
    obtain ⟨z, hz, hrz⟩ := hc.ultrafilter_le_nhds (u.map r) (le_principal_iff.mpr hr)
    have hr' : Tendsto r u (𝓝 z) := hrz
    have htz : Tendsto Prod.snd u.toFilter (𝓝 z) := by
      have he := (ev.tendsto (Homeomorph.refl X, z)).comp (hk'.prodMk_nhds hr')
      simpa only [Function.comp_def, r, Homeomorph.apply_symm_apply,
        Homeomorph.refl_apply, id_eq] using he
    have hrx := hr'.mono_right (href z hz htz).nhds_le_nhds
    have he := (f.symm.continuous.tendsto x).comp hrx
    simpa only [Function.comp_def, r, k, Homeomorph.symm_trans_apply,
      Homeomorph.symm_symm, Homeomorph.symm_apply_apply] using he
  constructor
  · rw [continuous_induced_rng]
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact ev.comp (continuous_fst.snd.prodMk (ev.comp (continuous_fst.fst.prodMk continuous_snd)))
  · rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ inv

end TopologyByExample
