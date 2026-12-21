/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndFan
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.EndFanAction
import Mathlib.Tactic.TypeStar

/-!
# The compact-open homeomorphism group of the fan with an end

Each basic neighbourhood has a stabilizer containing a neighbourhood of
the identity. This gives joint continuity of evaluation and inverse
evaluation even at the end, which lacks compact neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- Use the compact-open topology on forward maps throughout. -/
local instance fanHomeoTopology {X : Type*} [TopologicalSpace X] :
    TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

/-- A basis of open sets with open stabilizers suffices for both group operations
to be continuous in the compact-open topology. -/
theorem compactOpen_of_stable_basis {X : Type*} [TopologicalSpace X]
    (h : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ B : Set X, IsOpen B ∧ x ∈ B ∧ B ⊆ U ∧
        ∀ᶠ k : X ≃ₜ X in @nhds _ (compactOpenHomeoTopology X) (Homeomorph.refl X),
          k '' B = B) :
    CompactOpenHomeoGroup X := by
  have stable (f : X ≃ₜ X) (x : X) (U : Set X) (ho : IsOpen U) (hx : x ∈ U) :
      ∃ B : Set X, IsOpen B ∧ x ∈ B ∧ B ⊆ U ∧ ∀ᶠ g : X ≃ₜ X in 𝓝 f, g '' B = f '' B := by
    obtain ⟨B, hb, hm, hs, hk⟩ := h x U ho hx
    have hc : Continuous (fun g : X ≃ₜ X ↦ g.trans f.symm) := by
      rw [continuous_induced_rng]
      exact (ContinuousMap.continuous_postcomp f.symm.toContinuousMap).comp
        (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
          continuous_induced_dom)
    refine ⟨B, hb, hm, hs, ?_⟩
    rw [← f.self_trans_symm] at hk
    filter_upwards [(hc.tendsto f).eventually hk] with g hg
    have he := congrArg (fun A ↦ f '' A) hg
    simpa only [image_image, Homeomorph.trans_apply, Homeomorph.apply_symm_apply] using he
  have ev : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) := by
    rw [continuous_def]
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨f, x⟩ hx
    obtain ⟨B, hb, hm, hs, hg⟩ := stable f x _ (hu.preimage f.continuous) hx
    apply mem_of_superset (prod_mem_nhds hg (hb.mem_nhds hm))
    rintro ⟨g, y⟩ ⟨he, hy⟩
    apply image_subset_iff.mpr hs
    rw [← show g '' B = f '' B from he]
    exact mem_image_of_mem g hy
  have inv : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2) := by
    rw [continuous_def]
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨f, x⟩ hx
    obtain ⟨B, hb, hm, hs, hg⟩ := stable f (f.symm x) U hu hx
    have hB : f '' B ∈ 𝓝 x := (f.isOpenMap _ hb).mem_nhds ⟨_, hm, f.apply_symm_apply _⟩
    apply mem_of_superset (prod_mem_nhds hg hB)
    rintro ⟨g, y⟩ ⟨he, hy⟩
    obtain ⟨z, hz, rfl⟩ := (show y ∈ g '' B by rwa [show g '' B = f '' B from he])
    change g.symm (g z) ∈ U
    rw [g.symm_apply_apply]
    exact hs hz
  constructor
  · rw [continuous_induced_rng]
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact ev.comp (continuous_fst.snd.prodMk (ev.comp (continuous_fst.fst.prodMk continuous_snd)))
  · rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ inv

namespace EndFan

open Space

private theorem fix_isolated {z : Space} (ho : IsOpen {z}) :
    ∀ᶠ f : Space ≃ₜ Space in 𝓝 (Homeomorph.refl Space), f z = z := by
  have hc : Continuous (fun f : Space ≃ₜ Space ↦ f z) :=
    (continuous_eval_const z (F := C(Space, Space))).comp
      (show Continuous (Homeomorph.toContinuousMap : (Space ≃ₜ Space) → C(Space, Space)) from
        continuous_induced_dom)
  exact (ho.preimage hc).mem_nhds rfl

private theorem stable_edge (n : ℤ) :
    ∀ᶠ f : Space ≃ₜ Space in 𝓝 (Homeomorph.refl Space), f (e n) = e n :=
  fix_isolated (near_open (z := e n) (by simp))

private theorem stable_spoke (n : ℤ) (k : ℕ) :
    ∀ᶠ f : Space ≃ₜ Space in 𝓝 (Homeomorph.refl Space), f (s n k) = s n k :=
  fix_isolated (near_open (z := s n k) (by simp))

private theorem stable_point {z : Space} (hz : z ≠ tip) :
    ∀ᶠ f : Space ≃ₜ Space in 𝓝 (Homeomorph.refl Space), f z = z := by
  cases z with
  | v n =>
    filter_upwards [stable_edge (n - 1), stable_edge n] with f h₁ h₂
    exact fix_v f n h₁ h₂
  | w n k =>
    filter_upwards [stable_spoke n k] with f h
    exact fix_w f n k h
  | e n => exact stable_edge n
  | s n k => exact stable_spoke n k
  | tip => exact (hz rfl).elim

/-- Stabilizing one or two isolated edges preserves a prescribed basic
neighbourhood, including the tails at the end. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  apply compactOpen_of_stable_basis
  intro z U ho hz
  by_cases h : z = tip
  · subst z
    obtain ⟨n, hn⟩ := ho.2 hz
    refine ⟨tail n, tail_open n, tip_tail n, hn, ?_⟩
    filter_upwards [stable_edge n, stable_edge (n + 1)] with f h₁ h₂
    exact stable_tail f n h₁ h₂
  refine ⟨near z, near_open h, mem_near z, near_sub ho hz, ?_⟩
  filter_upwards [stable_point h] with f hf
  rw [preserves_near, hf]

end EndFan

end TopologyByExample
