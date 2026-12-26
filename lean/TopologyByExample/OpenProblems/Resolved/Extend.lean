/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.PolishSpacesDimDecomp
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# Extending maps into a cube so that they miss the centre

In a normal space of covering dimension at most `n`, a map from a closed subset into the cube
`[0, 1]^(n + 1)` that stays away from the centre extends to a map on the whole space that misses the
centre. Extend the map by Tietze's theorem, take a close map missing the centre, and interpolate
between the two, keeping the first map wherever it is far from the centre.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.DimBasic

open PolishSpaces

universe u

/-- Extension of a map into the cube that stays away from the centre, over a normal space of small
covering dimension, with values different from the centre. -/
theorem exists_extension_avoiding {X : Type u} [TopologicalSpace X] [NormalSpace X] {n : ℕ}
    (hdim : TopologyByExample.CoveringDimLe X n) {F : Set X} (hF : IsClosed F)
    {f : F → Fin (n + 1) → ℝ} (hf : Continuous f) (h01 : ∀ x i, f x i ∈ Icc (0 : ℝ) 1)
    (hfar : ∀ x, ∃ i, 1 / 4 ≤ |f x i - 1 / 2|) :
    ∃ h : X → Fin (n + 1) → ℝ, Continuous h ∧ (∀ x : F, h x = f x) ∧ ∀ x, ∃ i, h x i ≠ 1 / 2 := by
  classical
  have hext : ∀ i, ∃ G : C(X, ℝ), (∀ x, G x ∈ Icc (0 : ℝ) 1) ∧
      G.restrict F = ⟨fun x ↦ f x i, (continuous_apply i).comp hf⟩ := fun i ↦
    ContinuousMap.exists_restrict_eq_forall_mem_of_closed _ (fun x ↦ h01 x i) ⟨0, by simp⟩ hF
  choose G hG01 hGf using hext
  have hGf' : ∀ i (x : F), G i x = f x i := fun i x ↦ congrArg (fun k ↦ k x) (hGf i)
  let G' : ℕ → C(X, ℝ) := fun m ↦ if hm : m < n + 1 then G ⟨m, hm⟩ else 0
  have hG'01 : ∀ m x, 0 ≤ G' m x ∧ G' m x ≤ 1 := by
    intro m x
    by_cases hm : m < n + 1
    · simp only [G', hm, ↓reduceDIte]
      exact hG01 _ x
    · simp only [G', hm, ↓reduceDIte]
      simp
  let g : ℕ → (X →ᵇ ℝ) := fun m ↦ mkOfBound (G' m) 1 fun x y ↦ by
    rw [Real.dist_eq, abs_le]
    constructor <;> linarith [(hG'01 m x).1, (hG'01 m x).2, (hG'01 m y).1, (hG'01 m y).2]
  have hg : g ∈ SepSeq (fun _ ↦ (∅ : Set X)) fun _ ↦ ∅ := fun m ↦
    ⟨fun x ↦ hG'01 m x, fun x hx ↦ hx.elim, fun x hx ↦ hx.elim⟩
  have hdense := dense_avoidCenter hdim (fun _ ↦ (∅ : Set X)) (fun _ ↦ ∅) (Finset.range (n + 1))
    (Finset.card_range _)
  let W : Set (SepSeq (fun _ ↦ (∅ : Set X)) fun _ ↦ ∅) :=
    {k | ∀ m ∈ Finset.range (n + 1), dist (k.val m) (g m) < 1 / 16}
  have hW : IsOpen W := by
    have : W = ⋂ m ∈ Finset.range (n + 1), {k | dist (k.val m) (g m) < 1 / 16} := by
      ext k
      simp [W]
    rw [this]
    exact isOpen_biInter_finset fun m _ ↦ isOpen_lt
      (((continuous_apply m).comp continuous_subtypeVal).dist continuous_const) continuous_const
  obtain ⟨k, hkW, δ, hδ, hk⟩ := hdense.inter_open_nonempty W hW
    ⟨⟨g, hg⟩, fun m _ ↦ by simp⟩
  have hclose : ∀ (i : Fin (n + 1)) x, |k.val i x - G i x| < 1 / 16 := by
    intro i x
    have h1 := (dist_coe_le_dist (f := k.val i) (g := g i) x).trans_lt
      (hkW i (Finset.mem_range.2 i.isLt))
    rw [Real.dist_eq] at h1
    have h2 : g i x = G i x := by
      change G' i x = _
      simp only [G', i.isLt, ↓reduceDIte]
    rwa [h2] at h1
  let D : X → ℝ := fun x ↦ dist (fun i ↦ G i x) fun _ : Fin (n + 1) ↦ (1 / 2 : ℝ)
  have hGc : Continuous fun x i ↦ G i x := continuous_pi fun i ↦ (G i).continuous
  have hD : Continuous D := hGc.dist continuous_const
  let l : X → ℝ := fun x ↦ max 0 (min 1 (2 - 8 * D x))
  have hl : Continuous l := by fun_prop
  have hl0 : ∀ x, 0 ≤ l x := fun x ↦ le_max_left _ _
  have hl1 : ∀ x, l x ≤ 1 := fun x ↦ max_le zero_le_one (min_le_left _ _)
  refine ⟨fun x i ↦ G i x + l x * (k.val i x - G i x), ?_, ?_, ?_⟩
  · exact continuous_pi fun i ↦ (G i).continuous.add
      (hl.mul ((k.val i).continuous.sub (G i).continuous))
  · intro x
    obtain ⟨i, hi⟩ := hfar x
    have hDx : 1 / 4 ≤ D x := by
      refine hi.trans ?_
      have := dist_le_pi_dist (fun i ↦ G i x.val) (fun _ : Fin (n + 1) ↦ (1 / 2 : ℝ)) i
      rwa [Real.dist_eq, hGf'] at this
    have : l x = 0 := max_eq_left ((min_le_right _ _).trans (by linarith))
    funext j
    change G j x + l x * (k.val j x - G j x) = f x j
    rw [this, zero_mul, add_zero, hGf']
  · intro x
    by_cases hDx : D x ≤ 1 / 8
    · have : l x = 1 := by
        change max 0 (min 1 (2 - 8 * D x)) = 1
        rw [min_eq_left (by linarith), max_eq_right zero_le_one]
      obtain ⟨m, hm, hmδ⟩ := hk x
      refine ⟨⟨m, Finset.mem_range.1 hm⟩, fun h ↦ ?_⟩
      simp only [this, one_mul, add_sub_cancel] at h
      rw [h, sub_self, abs_zero] at hmδ
      exact absurd hδ (not_lt.2 hmδ)
    · have hnot : ¬ D x < 1 / 8 := fun h ↦ hDx h.le
      rw [dist_pi_lt_iff (by norm_num)] at hnot
      push Not at hnot
      obtain ⟨i, hi⟩ := hnot
      refine ⟨i, fun h ↦ ?_⟩
      rw [Real.dist_eq] at hi
      have h1 := hclose i x
      have h2 : G i x - 1 / 2 = -(l x * (k.val i x - G i x)) := by linarith
      rw [h2, abs_neg, abs_mul, abs_of_nonneg (hl0 x)] at hi
      have : l x * |k.val i x - G i x| ≤ 1 * |k.val i x - G i x| :=
        mul_le_mul_of_nonneg_right (hl1 x) (abs_nonneg _)
      linarith

end TopologyByExample.OpenProblems.Resolved.DimBasic
