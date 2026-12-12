/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Continuity on lifts of a compact parameter space

Over a covering map, continuity on the inverse image of a closed cell
can be tested on all lifted characteristic maps. The lifts need not
form a finite family. Instead, use that projection along the compact
parameter is a closed map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

variable {X E D Z : Type*} [TopologicalSpace X] [TopologicalSpace E]
  [TopologicalSpace D] [TopologicalSpace Z] {p : E → X}

/-- The closed-set test for a family of lifted parameters. -/
theorem closed_on_lifts [T2Space X] [CompactSpace D] [SimplyConnectedSpace D]
    [LocallyPathConnectedSpace D] (hp : IsCoveringMap p) (a : C(D, X)) (s : Set E)
    (hs : ∀ b : C(D, E), p ∘ b = a → IsClosed (b ⁻¹' s)) :
    IsClosed (s ∩ p ⁻¹' range a) := by
  let R := {z : E × D | p z.1 = a z.2 ∧ z.1 ∈ s}
  have hc : IsClosed R := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro ⟨e, x⟩ h
    by_cases he : p e = a x
    · obtain ⟨b, ⟨hb, ha⟩, _⟩ := hp.existsUnique_continuousMap_lifts a x e he
      have hx : x ∈ (b ⁻¹' s)ᶜ := by
        change b x ∉ s
        rw [hb]
        exact fun he' ↦ h ⟨he, he'⟩
      obtain ⟨U, hUo, heU, hU⟩ := hp.isLocalHomeomorph.isLocallyInjective e
      have hu := hUo.mem_nhds heU
      have hv : ∀ᶠ z : E × D in 𝓝 (e, x), z.1 ∈ U := continuousAt_fst hu
      have hw : ∀ᶠ z : E × D in 𝓝 (e, x), b z.2 ∈ U :=
        (b.continuous.comp continuous_snd).continuousAt
          (by simpa only [Function.comp_apply, hb] using hu)
      have ht : ∀ᶠ z : E × D in 𝓝 (e, x), b z.2 ∉ s :=
        continuousAt_snd ((hs b ha).isOpen_compl.mem_nhds hx)
      filter_upwards [hv, hw, ht] with z hz hz' hn
      rintro ⟨heq, hmem⟩
      exact hn ((hU hz hz' (heq.trans (congrFun ha z.2).symm)) ▸ hmem)
    · have hne := isOpen_ne_fun (hp.continuous.comp continuous_fst)
        (a.continuous.comp continuous_snd)
      exact mem_of_superset (hne.mem_nhds (show (e, x) ∈ _ from he))
        (fun _ hn hh ↦ hn hh.1)
  have heq : Prod.fst '' R = s ∩ p ⁻¹' range a := by
    ext e
    constructor
    · rintro ⟨⟨e, x⟩, ⟨h₁, h₂⟩, rfl⟩
      exact ⟨h₂, x, h₁.symm⟩
    · rintro ⟨h₂, x, h₁⟩
      exact ⟨(e, x), ⟨h₁.symm, h₂⟩, rfl⟩
  rw [← heq]
  exact isClosedMap_fst_of_compactSpace R hc

/-- Test continuity over a closed cell on all its lifts. -/
theorem continuousOn_lifts [T2Space X] [CompactSpace D] [SimplyConnectedSpace D]
    [LocallyPathConnectedSpace D] (hp : IsCoveringMap p) (a : C(D, X)) (g : E → Z)
    (hg : ∀ b : C(D, E), p ∘ b = a → Continuous (g ∘ b)) :
    ContinuousOn g (p ⁻¹' range a) := by
  rw [continuousOn_iff_isClosed]
  intro t ht
  exact ⟨_, closed_on_lifts hp a (g ⁻¹' t) (fun b hb ↦ ht.preimage (hg b hb)),
    (inter_assoc _ _ _).trans (by rw [inter_self]) |>.symm⟩

end TopologyByExample.AsphericalCW
