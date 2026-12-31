/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Actions

/-!
# The homeomorphism group has no nontrivial torsion

The displacement of an iterate is the corresponding multiple
of the displacement of the original homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type} [Nonempty I] (P : Pattern I)

theorem iterate (e : P.Space ≃ₜ P.Space) (n : ℕ) :
    (e : P.Space → P.Space)^[n] (P.rows.base 0) = P.rows.base (n * P.amount e) := by
  induction n with
  | zero => rw [iterate_zero_apply, Nat.cast_zero, zero_mul]
  | succ n ih =>
    rw [iterate_succ_apply', ih, P.acts, Nat.cast_succ, add_mul, one_mul, add_comm]

theorem torsion_free (e : P.Space ≃ₜ P.Space) {n : ℕ} (hn : 0 < n)
    (he : (e : P.Space → P.Space)^[n] = id) : e = Homeomorph.refl P.Space := by
  have h := P.iterate e n
  rw [he, id_eq] at h
  refine P.amount_injective ?_
  rw [P.zero]
  exact (mul_eq_zero.mp (P.rows.base_injective h).symm).resolve_left
    (Nat.cast_ne_zero.mpr hn.ne')

theorem not_torsion {t : ℝ} (ht : Period (range P.offset) t) (hn : t ≠ 0) :
    ¬ TorsionHomeomorphismGroup P.Space := by
  intro h
  obtain ⟨e, he⟩ := P.realizes ht
  obtain ⟨n, hn', hh⟩ := h.out e
  exact hn (he.symm.trans ((congrArg P.amount (P.torsion_free e hn' hh)).trans P.zero))

theorem not_homeo_fixed {t : ℝ} (ht : Period (range P.offset) t) (hn : t ≠ 0) :
    ¬ HomeomorphismFixedPointProperty P.Space := by
  intro h
  obtain ⟨e, he⟩ := P.moves_all ht hn
  obtain ⟨x, hx⟩ := h.out e
  exact he x hx

end Pattern

end TopologyByExample.LineBridges
