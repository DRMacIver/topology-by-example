/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Basic
public import Mathlib.InformationTheory.Hamming
public import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Data.Fintype.Pi

/-!
# Isometries from words of permutations of a finite subspace

A finite power with the mean metric embeds into the Urysohn sphere. Applying arbitrary
isometries to the coordinates of its diagonal gives many copies of the original finite
subspace. Homogeneity provides an ambient isometry for each copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Finset
open scoped BigOperators

namespace TopologyByExample.Urysohn

variable {U : Type} [MetricSpace U]

private theorem exists_mean_embedding (h : Sphere U) (B : Finset U) {n : ℕ} (hn : 0 < n) :
    ∃ e : (Fin n → B) → U, ∀ v w, dist (e v) (e w) = 𝔼 i, dist (v i) (w i) := by
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  let m : MetricSpace (Fin n → B) :=
    { dist := fun v w ↦ 𝔼 i, dist (v i) (w i)
      dist_self := fun v ↦ by simp only [dist_self, Fintype.expect_const]
      dist_comm := fun v w ↦ expect_congr rfl fun _ _ ↦ dist_comm _ _
      dist_triangle := by
        intro v w u
        rw [← expect_add_distrib]
        exact expect_le_expect fun i _ ↦ dist_triangle (v i) (w i) (u i)
      eq_of_dist_eq_zero := by
        intro v w heq
        funext i
        exact eq_of_dist_eq_zero
          ((expect_eq_zero_iff_of_nonneg (fun _ _ ↦ dist_nonneg)).mp heq i (mem_univ _)) }
  have hb (v w : Fin n → B) : (𝔼 i, dist (v i) (w i)) ≤ 1 :=
    expect_le univ_nonempty fun i _ ↦ h.2.2.1 (v i) (w i)
  obtain ⟨e, he⟩ := @h.2.2.2.2 (Fin n → B) m inferInstance hb
  exact ⟨e, @Isometry.dist_eq _ _ m.toPseudoMetricSpace _ e he⟩

/-- Realise words of isometries of a finite set by ambient isometries. Changing a small
fraction of the letters moves each image point only a little. Multiplying every letter on
the right by the same permutation precomposes the realised map by that permutation on the
finite set. No homomorphism property is required of the extensions. -/
public theorem exists_twisted_diagonals (h : Sphere U) (B : Finset U)
    [DecidableEq (B ≃ᵢ B)] {n : ℕ} (hn : 0 < n) :
    ∃ k : (Fin n → (B ≃ᵢ B)) → (U ≃ᵢ U),
      (∀ w v, ∀ x : B, dist (k w x) (k v x) ≤ (hammingDist w v : ℝ) / n) ∧
      ∀ w (p : B ≃ᵢ B) (x : B), k (w * fun _ ↦ p) x = k w (p x) := by
  obtain ⟨e, he⟩ := exists_mean_embedding h B hn
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have hext (w : Fin n → (B ≃ᵢ B)) :
      ∃ g : U ≃ᵢ U, ∀ x : B, g x = e (fun i ↦ w i x) := by
    obtain ⟨f, hbij, hiso, hf⟩ := h.2.2.2.1 B (fun x ↦ e (fun i ↦ w i x)) (by
      intro x y
      rw [he]
      simp only [IsometryEquiv.dist_eq, Fintype.expect_const]
      rfl)
    exact ⟨⟨Equiv.ofBijective f hbij, hiso⟩, hf⟩
  choose k hk using hext
  refine ⟨k, ?_, ?_⟩
  · intro w v x
    rw [hk, hk, he, Fintype.expect_eq_sum_div_card, Fintype.card_fin,
      hammingDist, natCast_card_filter]
    apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
    apply sum_le_sum
    intro i _
    by_cases hi : w i = v i
    · rw [ite_eq_right (not_not.mpr hi), hi, dist_self]
    · rw [ite_eq_left hi]
      exact h.2.2.1 _ _
  · intro w p x
    rw [hk, hk]
    rfl

end TopologyByExample.Urysohn
