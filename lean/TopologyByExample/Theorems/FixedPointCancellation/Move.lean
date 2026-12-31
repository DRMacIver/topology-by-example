/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartTarget
import Mathlib.Tactic.Linarith

/-!
# Compactly supported changes of a homeomorphism

A small change made in one set of coordinates is small in another,
provided all changes take place in a fixed compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X : Type*} [MetricSpace X] {O U : Set X} {f g : X ≃ₜ X}

/-- A homeomorphism equal to the identity off a compact subset of an open region. -/
def Inside (g : X ≃ₜ X) (O : Set X) : Prop :=
  ∃ K ⊆ O, IsCompact K ∧ ∀ x ∉ K, g x = x

theorem Inside.refl (O : Set X) : Inside (Homeomorph.refl X) O :=
  ⟨∅, empty_subset _, isCompact_empty, fun _ _ ↦ rfl⟩

theorem Inside.mono (h : Inside g O) (ho : O ⊆ U) : Inside g U := by
  obtain ⟨K, hk, hc, hg⟩ := h
  exact ⟨K, hk.trans ho, hc, hg⟩

theorem Inside.global (h : Inside g O) : Inside g univ := h.mono (subset_univ _)

theorem Inside.fix (h : Inside g O) {x} (hx : x ∉ O) : g x = x := by
  obtain ⟨K, hk, -, hg⟩ := h
  exact hg x (hx ∘ @hk x)

theorem Inside.germ (h : Inside g O) {x} (hx : x ∉ O) : ∀ᶠ y in 𝓝 x, g y = y := by
  obtain ⟨K, hk, hc, hg⟩ := h
  exact (hc.isClosed.isOpen_compl.eventually_mem (show x ∈ Kᶜ from hx ∘ @hk x)).mono hg

theorem Inside.trans (hf : Inside f O) (hg : Inside g O) : Inside (f.trans g) O := by
  obtain ⟨K, hk, hc, hf⟩ := hf
  obtain ⟨L, hl, hd, hg⟩ := hg
  refine ⟨K ∪ L, union_subset hk hl, hc.union hd, fun x hx ↦ ?_⟩
  rw [Homeomorph.trans_apply, hf x (fun h ↦ hx (.inl h)), hg x (fun h ↦ hx (.inr h))]

theorem Inside.symm (h : Inside g O) : Inside g.symm O := by
  obtain ⟨K, hk, hc, hg⟩ := h
  exact ⟨K, hk, hc, fun x hx ↦ g.symm_apply_eq.mpr (hg x hx).symm⟩

theorem Inside.maps (h : Inside g O) : MapsTo g O O := by
  intro x hx
  by_contra hc
  exact hc ((g.injective (h.fix hc)).symm ▸ hx)

theorem Inside.conjugate (f : X ≃ₜ X) (h : Inside g (f ⁻¹' O)) :
    Inside ((f.symm.trans g).trans f) O := by
  obtain ⟨K, hk, hc, hg⟩ := h
  refine ⟨f '' K, image_subset_iff.mpr hk, hc.image f.continuous, fun x hx ↦ ?_⟩
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply,
    hg _ (fun h ↦ hx ⟨_, h, f.apply_symm_apply x⟩), f.apply_symm_apply]

theorem Inside.uniform (h : Inside g univ) : UniformContinuous g := by
  obtain ⟨K, -, hc, hg⟩ := h
  refine Metric.uniformContinuous_iff.mpr fun ε hε ↦ ?_
  obtain ⟨δ, hd, hu⟩ := uniform_near_compact hc g.continuous hε
  refine ⟨min δ ε, lt_min hd hε, fun {x y} hxy ↦ ?_⟩
  rcases lt_min_iff.mp hxy with ⟨hxy, he⟩
  by_cases hy : y ∈ K
  · exact hu y hy x hxy
  by_cases hx : x ∈ K
  · rw [dist_comm] at hxy ⊢
    exact hu x hx y hxy
  rwa [hg x hx, hg y hy]

end TopologyByExample.FixedPointIndex.Cancellation
