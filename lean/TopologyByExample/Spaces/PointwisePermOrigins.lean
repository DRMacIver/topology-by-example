/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermCoding

/-!
# Recovering the integer origins from two permutations

An endomorphism commuting with both the shift and the marker
preserves origins. It then preserves codes and hence fixes
every point when the codes are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Coding

variable {I : Type} (f : I × ℤ → I × ℤ)

theorem preserves_block (i j : I) (he : f (i, 0) = (j, 0))
    (hs : ∀ p, f (shift I p) = shift I (f p)) (z : ℤ) : f (i, z) = (j, z) := by
  induction z using Int.inductionOn' (b := 0) with
  | zero => exact he
  | succ k _ ih =>
    change f (shift I (i, k)) = shift I (j, k)
    rw [hs, ih]
  | pred k _ ih =>
    apply (shift I).injective
    rw [← hs]
    simpa [shift] using ih

theorem fixed (c : I → Set ℕ) (hc : Function.Injective c)
    (hs : ∀ p, f (shift I p) = shift I (f p)) (hm : ∀ p, f (marker c p) = marker c (f p))
    (p : I × ℤ) : f p = p := by
  obtain ⟨i, z⟩ := p
  obtain ⟨⟨j, y⟩, he⟩ := (show ∃ q, f (i, 0) = q from ⟨_, rfl⟩)
  have ho : marker c (i, 0) = shift I (i, 0) := by simp [marker, mark, shift]
  have h := (hm (i, 0)).symm.trans ((congrArg f ho).trans (hs (i, 0)))
  rw [he] at h
  have hy := (mark_succ (c j) y).mp (congrArg Prod.snd h)
  subst y
  have ht := preserves_block f i j he hs
  have hij : i = j := by
    apply hc
    apply mark_injective
    funext n
    have hh := hm (i, n)
    rw [ht] at hh
    exact congrArg Prod.snd ((ht (mark (c i) n)).symm.trans hh)
  rw [ht, hij]

end Coding

end TopologyByExample.PointwisePerm
