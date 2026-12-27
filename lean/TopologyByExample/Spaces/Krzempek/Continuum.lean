/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.SpaceFine
public import TopologyByExample.Spaces.Krzempek.Connected
import Mathlib.Tactic.Linarith

/-!
# Indecomposability of the tripled space

Of two intervals covering the unit interval, one contains an entire outer
branch interval of the three-fold tent. Thus one of two subcontinua covering
the space must map onto the interval under each diagonal chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

private def mid : I := ⟨1 / 2, by constructor <;> norm_num⟩

private theorem left_branch {A : Set I} (hA : IsPreconnected A) (h₀ : 0 ∈ A) (hm : mid ∈ A) :
    tent '' A = univ := by
  apply eq_univ_of_forall
  intro s
  refine ⟨branch 0 s, hA.Icc_subset h₀ hm ⟨bot_le, ?_⟩, tent_branch _ _⟩
  change s.val / 3 ≤ 1 / 2
  linarith [s.property.2]

private theorem right_branch {A : Set I} (hA : IsPreconnected A) (hm : mid ∈ A) (h₁ : 1 ∈ A) :
    tent '' A = univ := by
  apply eq_univ_of_forall
  intro s
  refine ⟨branch 2 s, hA.Icc_subset hm h₁ ⟨?_, le_top⟩, tent_branch _ _⟩
  change 1 / 2 ≤ (2 + s.val) / 3
  linarith [s.property.1]

private theorem tent_cover_aux {A B : Set I} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hab : A ∪ B = univ) (hm : mid ∈ A) : tent '' A = univ ∨ tent '' B = univ := by
  by_cases h₀ : 0 ∈ A
  · exact .inl (left_branch hA h₀ hm)
  by_cases h₁ : 1 ∈ A
  · exact .inl (right_branch hA hm h₁)
  have h₀' : 0 ∈ B := (show 0 ∈ A ∪ B by rw [hab]; trivial).resolve_left h₀
  have h₁' : 1 ∈ B := (show 1 ∈ A ∪ B by rw [hab]; trivial).resolve_left h₁
  exact .inr (left_branch hB h₀' (hB.Icc_subset h₀' h₁' ⟨bot_le, le_top⟩))

theorem tent_cover {A B : Set I} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hab : A ∪ B = univ) : tent '' A = univ ∨ tent '' B = univ := by
  rcases (show mid ∈ A ∪ B by rw [hab]; trivial) with h | h
  · exact tent_cover_aux hA hB hab h
  · exact (tent_cover_aux hB hA ((union_comm _ _).trans hab) h).symm

instance : Nontrivial Space := (diagonal_surjective 0).nontrivial

instance : ConnectedSpace Space := by
  let := spaceMetric
  exact Fine.connected diagonal_fine diagonal_surjective

theorem diagonal_cover {A B : Set Space} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hab : A ∪ B = univ) (n : ℕ) : diagonal n '' A = univ ∨ diagonal n '' B = univ := by
  let f := stage (fixed_avg n) (n + 1)
  have hs : Surjective f := stage_surjective _ (avg_surjective _) _
  have he : tent ∘ f = diagonal n := funext fun x ↦ tent_stage _ _ x
  have hcov : f '' A ∪ f '' B = univ := by
    rw [← image_union, hab, image_univ, hs.range_eq]
  have h := tent_cover (hA.image _ f.continuous.continuousOn)
    (hB.image _ f.continuous.continuousOn) hcov
  rwa [image_image, image_image, ← Function.comp_def (⇑tent) f, he] at h

/-- The tripled space is indecomposable. -/
theorem indecomposable {A B : Set Space} (hcA : IsCompact A) (hA : IsPreconnected A)
    (hcB : IsCompact B) (hB : IsPreconnected B) (h : A ∪ B = univ) :
    A = univ ∨ B = univ := by
  let := spaceMetric
  by_contra! hn
  obtain ⟨m, hm⟩ := Fine.eventually_proper diagonal_fine hcA.isClosed hn.1
  obtain ⟨n, hN⟩ := Fine.eventually_proper diagonal_fine hcB.isClosed hn.2
  exact (diagonal_cover hA hB h (max m n)).elim
    (hm _ (le_max_left _ _)) (hN _ (le_max_right _ _))

end TopologyByExample.Krzempek
