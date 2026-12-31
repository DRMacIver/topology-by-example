/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorUltrafilter.Motions

/-!
# Commuting involutions on an ultrafilter closed extension

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

open UltrafilterClosedExtension

variable {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ}

/-- On the closed piece use the same map each time. On the natural
numbers exchange the two elements of the nth pair. -/
def flip (f : R → R) (n : ℕ) :
    UltrafilterClosedExtension R u → UltrafilterClosedExtension R u
  | inl r => inl (f r)
  | inr k => inr (Equiv.swap (2 * n) (2 * n + 1) k)

theorem flip_continuous (hu : (u : Filter ℕ) ≤ cofinite) {f : R → R}
    (hf : Continuous f) (n : ℕ) : Continuous (flip (u := u) f n) := by
  apply continuous_of_fixed (isClosedEmbedding_inl.continuous.comp hf)
  apply hu
  apply mem_cofinite.mpr
  refine ((finite_singleton (2 * n + 1)).insert (2 * n)).subset ?_
  intro k hk
  exact by_contra fun h ↦ hk (congrArg inr (Equiv.swap_apply_of_ne_of_ne
    (fun e ↦ h (.inl e)) (fun e ↦ h (.inr e))))

omit [TopologicalSpace R] in
theorem flip_involutive {f : R → R} (hi : Involutive f) (n : ℕ) :
    Involutive (flip (u := u) f n) := by
  rintro (r | k)
  · exact congrArg inl (hi r)
  exact congrArg inr (Equiv.swap_apply_self _ _ _)

omit [TopologicalSpace R] in
theorem flip_commute (f : R → R) (m n : ℕ) :
    Function.Commute (flip (u := u) f m) (flip f n) := by
  rintro (r | k)
  · rfl
  simp only [flip]
  congr 1
  simp only [Equiv.swap_apply_def]
  split_ifs <;> omega

/-- A fixed-point-free involution on the closed piece gives a countable
commuting family of involutions without a common fixed point. -/
theorem no_common (hu : (u : Filter ℕ) ≤ cofinite) {f : R → R}
    (hf : Continuous f) (hi : Involutive f) (hn : ∀ r, f r ≠ r) :
    ∃ e : ℕ → UltrafilterClosedExtension R u ≃ₜ UltrafilterClosedExtension R u,
      (∀ n, Involutive (e n)) ∧ (∀ m n, Function.Commute (e m) (e n)) ∧
      ¬ ∃ x, ∀ n, e n x = x := by
  let e (n : ℕ) : UltrafilterClosedExtension R u ≃ₜ UltrafilterClosedExtension R u :=
    { toFun := flip f n
      invFun := flip f n
      left_inv := flip_involutive hi n
      right_inv := flip_involutive hi n
      continuous_toFun := flip_continuous hu hf n
      continuous_invFun := flip_continuous hu hf n }
  refine ⟨e, flip_involutive hi, flip_commute f, ?_⟩
  rintro ⟨(r | k), h⟩
  · exact hn r (inl_injective (h 0))
  have hm : Equiv.swap (2 * (k / 2)) (2 * (k / 2) + 1) k ≠ k :=
    Equiv.swap_apply_ne_self_iff.mpr (by omega)
  exact hm (inr_injective (h (k / 2)))

end TopologyByExample.CantorUltrafilter
