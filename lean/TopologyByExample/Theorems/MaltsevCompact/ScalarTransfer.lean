/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Reachability

/-!
# Transferring scalar actions without a homomorphism

A continuous map from a special unitary group intertwining translation by a
scalar with translation by a central element suffices for reachability.
For scalars of arbitrary order first extract the seven-primary component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {n : ℕ} {z : Circle} {H : Type} [TopologicalSpace H] [Group H]

theorem SU.scalar_center (hz : z ^ n = 1) (U : SU n) :
    SU.scalar z hz * U = U * SU.scalar z hz := by
  apply Subtype.ext
  rw [SU.scalar_apply]
  change _ = U.val * ((z : ℂ) • (1 : Matrix (Fin n) (Fin n) ℂ))
  rw [mul_smul_comm, mul_one]

/-- Compatibility with the action of one scalar. -/
def Intertwines (z : Circle) (c : H) (b : SU n → H) : Prop :=
  ∀ U V : SU n, V.val = (z : ℂ) • U.val → b V = c * b U

namespace Intertwines

variable {c : H} {b : SU n → H}

omit [TopologicalSpace H] in
theorem pow (h : Intertwines z c b) (hz : z ^ n = 1) (k : ℕ) :
    Intertwines (z ^ k) (c ^ k) b := by
  induction k with
  | zero =>
    intro U V e
    rw [pow_zero, Circle.coe_one, one_smul] at e
    rw [Subtype.ext e, pow_zero, one_mul]
  | succ k ih =>
    intro U V e
    have he : V.val = ((z ^ k : Circle) : ℂ) • (SU.scalar z hz * U).val := by
      rw [e, pow_succ, Circle.coe_mul, mul_smul, SU.scalar_apply]
    rw [ih _ _ he, h _ _ (SU.scalar_apply z hz U), pow_succ, mul_assoc]

variable [IsTopologicalGroup H]

theorem reachable (h : Intertwines z c b) (hn : 0 < n) (hz : z ^ n = 1)
    (hb : Continuous b) (hc : ∀ g, c * g = g * c) {r : ℕ} (hr : z ^ (7 ^ r) = 1) :
    c ∈ K.reachable H := by
  refine (eventually_ge_atTop r).mono fun m hm ↦ ⟨hc, fun T X ↦ ?_⟩
  obtain ⟨l, hl⟩ := pow_dvd_pow 7 hm
  have hz' : z ^ (7 ^ m) = 1 := by rw [hl, pow_mul, hr, one_pow]
  have hs := Reaches.special hn hz (MonoidHom.id _) continuous_id (SU.scalar_center hz) rfl hz'
  obtain ⟨Y, f, hf, p, hp, ep⟩ := hs.2 T X
  refine ⟨Y, f, hf, b ∘ p, hb.comp hp, fun y ↦ ?_⟩
  rw [comp_apply, ep, comp_apply]
  exact h _ _ (SU.scalar_apply z hz _)

theorem power_reachable (h : Intertwines z c b) (hn : 0 < n) (hz : z ^ n = 1)
    (hb : Continuous b) (hc : ∀ g, c * g = g * c) :
    ∃ k : ℕ, ¬ 7 ∣ k ∧ c ^ k ∈ K.reachable H := by
  obtain ⟨r, k, hk, he⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn.ne' 7 (by decide)
  have hk' : (z ^ k) ^ n = 1 := by rw [← pow_mul, mul_comm, pow_mul, hz, one_pow]
  have hr : (z ^ k) ^ (7 ^ r) = 1 := by rw [← pow_mul, mul_comm, ← he, hz]
  refine ⟨k, hk, (h.pow hz k).reachable hn hk' hb (fun g ↦ ?_) hr⟩
  exact (show Commute c g from hc g).pow_left k

end Intertwines

end TopologyByExample.MaltsevCompact.K
