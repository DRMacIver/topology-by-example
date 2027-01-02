/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ContactRigid.Escape
public import TopologyByExample.Spaces.ContactRigid.Groups.AffineProfile
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Filter.Cofinite
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/-!
# Escape for affine permutations

Over an infinite field use the maps `x ↦ s * x + r`. First choose the slope `s` outside a finite
set, then the translation part `r` outside a finite set depending on `s`. Every condition to be
met says that a nonzero polynomial of degree at most one in the chosen parameter does not vanish.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.AffineProfile

variable {K : Type} [Field K]

/-- A nonconstant linear polynomial is nonzero at all but finitely many places. -/
private theorem linear {u : K} (hu : u ≠ 0) (v : K) : ∀ᶠ r : K in cofinite, u * r + v ≠ 0 := by
  filter_upwards [(finite_singleton (-v / u)).compl_mem_cofinite] with r hr h
  apply hr
  rw [mem_singleton_iff, eq_div_iff hu]
  linear_combination h

/-- The escape condition holds at zero for the affine group of an infinite field. -/
public theorem escape [Infinite K] : ContactRigid.Escape (affine K) (0 : K) := by
  intro A E F hF
  have coeff (g : affine K) : ∃ p : K × K, p.1 ≠ 0 ∧ ∀ x : K, g • x = p.1 * x + p.2 := by
    obtain ⟨a, b, ha, hg⟩ := g.property
    exact ⟨(a, b), ha, hg⟩
  choose p hp act using coeff
  have h1 : ∀ᶠ s : K in cofinite, s ≠ 0 := (finite_singleton (0 : K)).compl_mem_cofinite
  have h2 : ∀ᶠ s : K in cofinite, ∀ a ∈ A, (p a).1 * s + 1 ≠ 0 :=
    (eventually_all_finset A).mpr fun a _ ↦ linear (hp a) 1
  have h3 : ∀ᶠ s : K in cofinite, ∀ a ∈ A, ∀ b ∈ A, ∀ x ∈ E, ∀ y ∈ E, x ≠ y →
      (p a).1 * (x - y) * s + ((p a).2 - (p b).2) ≠ 0 := by
    simp only [eventually_all_finset]
    intro a _ b _ x _ y _
    by_cases h : x = y
    · exact Eventually.of_forall fun _ hn ↦ (hn h).elim
    · filter_upwards [linear (mul_ne_zero (hp a) (sub_ne_zero.mpr h)) ((p a).2 - (p b).2)]
        with s hs _ using hs
  obtain ⟨s, hs, hs', hd⟩ := (h1.and (h2.and h3)).exists
  have r1 : ∀ᶠ r : K in cofinite, ∀ f ∈ F, 1 * r + s * f ≠ 0 :=
    (eventually_all_finite hF).mpr fun f _ ↦ linear one_ne_zero _
  have r2 : ∀ᶠ r : K in cofinite, ∀ a ∈ A, ∀ x ∈ E, ∀ f ∈ F,
      (p a).1 * r + ((p a).1 * (s * x) + (p a).2 - f) ≠ 0 := by
    simp only [eventually_all_finset, eventually_all_finite hF]
    exact fun a _ x _ f _ ↦ linear (hp a) _
  have r3 : ∀ᶠ r : K in cofinite, ∀ a ∈ A, ∀ x ∈ E,
      ((p a).1 * s + 1) * r + s * ((p a).1 * (s * x) + (p a).2) ≠ 0 := by
    simp only [eventually_all_finset]
    exact fun a ha x _ ↦ linear (hs' a ha) _
  have r4 : ∀ᶠ r : K in cofinite, ∀ a ∈ A, ∀ b ∈ A, ∀ x ∈ E, ∀ y ∈ E, (p a).1 ≠ (p b).1 →
      ((p a).1 - (p b).1) * r +
        ((p a).1 * (s * x) + (p a).2 - (p b).1 * (s * y) - (p b).2) ≠ 0 := by
    simp only [eventually_all_finset]
    intro a _ b _ x _ y _
    by_cases h : (p a).1 = (p b).1
    · exact Eventually.of_forall fun _ hn ↦ (hn h).elim
    · filter_upwards [linear (sub_ne_zero.mpr h)
        ((p a).1 * (s * x) + (p a).2 - (p b).1 * (s * y) - (p b).2)] with r hr _ using hr
  obtain ⟨r, hr1, hr2, hr3, hr4⟩ := (r1.and (r2.and (r3.and r4))).exists
  have hg (x : K) : motion s r hs • x = s * x + r := rfl
  have hinv : (motion s r hs)⁻¹ • (0 : K) = -r / s := by
    rw [inv_smul_eq_iff, hg]
    field_simp
    ring
  refine ⟨motion s r hs, ?_, fun a ha x hx ↦ ⟨fun hf ↦ ?_, fun he ↦ ?_⟩,
    fun a ha b hb x hx y hy he ↦ ?_⟩
  · intro hf
    apply hr1 _ hf
    rw [hinv]
    field_simp
    ring
  · apply hr2 a ha x hx _ hf
    rw [hg, act]
    ring
  · apply hr3 a ha x hx
    rw [hinv, hg, act, eq_div_iff hs] at he
    linear_combination he
  · rw [hg, hg, act, act] at he
    have hab : (p a).1 = (p b).1 := by
      by_contra h
      exact hr4 a ha b hb x hx y hy h (by linear_combination he)
    have hxy : x = y := by
      by_contra h
      apply hd a ha b hb x hx y hy h
      rw [← hab] at he
      linear_combination he
    subst y
    rw [act, act]
    rw [← hab] at he ⊢
    linear_combination he

end TopologyByExample.AffineProfile
