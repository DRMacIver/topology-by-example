/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceSeparator
public import TopologyByExample.Theorems.SurfaceStability
import Mathlib.Tactic.Linarith

/-!
# Separating sets by a regular level on a surface

Make the level regular on successive compact patches, using half the
remaining allowance for the change in values at each step. This gives
a separator whose level at one is regular throughout a compact region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Atlas

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} {f : X → ℝ} {K : Set X}

private theorem regularize_patches (hf : A.Smooth f) (hk : IsCompact K)
    {F : Set (Patch A)} (hF : F.Finite) {ε : ℝ} (hε : 0 < ε) :
    ∃ g, A.Smooth g ∧ (∀ x ∈ K, |g x - f x| < ε) ∧
      ∀ x ∈ ⋃ P ∈ F, P.core, A.Good g x := by
  induction F, hF using Set.Finite.induction_on generalizing ε with
  | empty => exact ⟨f, hf, by intro x _; simpa using hε, by simp⟩
  | @insert P F _ hF ih =>
    obtain ⟨g, hg, hclose, hgood⟩ := ih (half_pos hε)
    have hu := hF.isCompact_biUnion (fun Q _ ↦ Q.compact)
    have hs := P.stable hg hu hgood
    have ht := P.close hg hk (half_pos hε)
    obtain ⟨p, hp, hs', ht'⟩ := (P.dense hg).inter_nhds_nonempty (hs.and ht)
    refine ⟨_, P.smooth hg p, ?_, ?_⟩
    · intro x hx
      exact (abs_sub_le _ (g x) _).trans_lt
        ((add_lt_add (ht' x hx) (hclose x hx)).trans_eq (add_halves _))
    intro x hx
    rw [biUnion_insert] at hx
    exact hx.elim (hp x) (hs' x)

/-- Perturb the function by less than a prescribed amount on one compact
set to make the level at one regular on another compact set. -/
theorem regularize [T2Space X] (hf : A.Smooth f) (hk : IsCompact K)
    {L : Set X} (hl : IsCompact L) (ha : L ⊆ A.domain) {ε : ℝ} (hε : 0 < ε) :
    ∃ g, A.Smooth g ∧ (∀ x ∈ K, |g x - f x| < ε) ∧ ∀ x ∈ L, A.Good g x := by
  obtain ⟨F, hF, _, hL⟩ := patches hl ha A.open_domain ha
  obtain ⟨g, hg, h, h'⟩ := regularize_patches hf hk hF hε
  exact ⟨g, hg, h, fun x hx ↦ h' x (hL hx)⟩

/-- A continuous function smooth in the atlas separates a compact part of
the domain from the complement of an open neighbourhood. The separating
level is regular throughout the prescribed compact set. -/
theorem cut [T2Space X] (hk : IsCompact K) {L O : Set X} (hl : IsCompact L)
    (ha : L ⊆ A.domain) (ho : IsOpen O) (h : L ⊆ O) :
    ∃ g, A.Smooth g ∧ (∀ x ∈ K, x ∉ O → g x < 1) ∧
      (∀ x ∈ L, 1 < g x) ∧ ∀ x ∈ K, A.Good g x := by
  obtain ⟨f, hf, h0, h2⟩ := separator hl ha (ho.inter A.open_domain) (subset_inter h ha)
  let S := K ∩ f ⁻¹' Ici (1 / 2)
  have hs : IsCompact S := hk.inter_right (isClosed_Ici.preimage hf.continuous)
  have hsa : S ⊆ A.domain := by
    intro x hx
    have hx' : 1 / 2 ≤ f x := hx.2
    by_contra hn
    linarith [h0 x fun he ↦ hn he.2]
  obtain ⟨g, hg, hc, hd⟩ := regularize hf (hk.union hl) hs hsa (show (0 : ℝ) < 1 / 2 by norm_num)
  refine ⟨g, hg, ?_, ?_, ?_⟩
  · intro x hx hn
    linarith [(abs_lt.mp (hc x (Or.inl hx))).2, h0 x fun he ↦ hn he.1]
  · intro x hx
    linarith [(abs_lt.mp (hc x (Or.inr hx))).1, h2 x hx]
  intro x hx
  by_cases he : g x = 1
  · exact hd x ⟨hx, show 1 / 2 ≤ f x by linarith [(abs_lt.mp (hc x (Or.inl hx))).2]⟩
  exact .inl he

end Atlas

end TopologyByExample.FixedPointIndex.Surface
