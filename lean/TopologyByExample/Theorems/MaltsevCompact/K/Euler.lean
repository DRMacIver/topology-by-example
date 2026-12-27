/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.FrameRestriction
public import TopologyByExample.Theorems.MaltsevCompact.K.Fourier
public import TopologyByExample.Theorems.MaltsevCompact.K.Seven

/-!
# Recovering the vanishing Euler factor

An auxiliary cyclic action detects the coefficient of the first power
of the difference operator that can occur on restriction of a Thom
class. If the ambient character has seven-power order dividing the
dimension, the invariant sum vanishes on classes killed by seven.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

/-- The scalar character is killed by a power of seven dividing the dimension. -/
def ScalarOrder (χ : G →* Circle) (n : ℕ) : Prop :=
  ∃ k : ℕ, 7 ^ k ∣ n ∧ χ ^ (7 ^ k) = 1

variable {n j r : ℕ} {χ ψ : G →* Circle}

theorem ScalarOrder.comp {B : Type} [Group B] (h : ScalarOrder χ n) (s : B →* G) :
    ScalarOrder (χ.comp s) n := by
  obtain ⟨k,hk,h⟩ := h
  refine ⟨k,hk,?_⟩
  exact MonoidHom.ext fun g ↦ DFunLike.congr_fun h (s g)

theorem ScalarOrder.euler (h : ScalarOrder χ n) (X : Base G) (ψ : G →* Circle) :
    Seven.Agree ((1 - twistEnd (χ * ψ) X) ^ n) ((1 - twistEnd ψ X) ^ n) := by
  obtain ⟨k,⟨m,rfl⟩,h⟩ := h
  rw [pow_mul, pow_mul]
  apply Seven.Agree.pow
  have e : twistEnd (χ * ψ) X ^ (7 ^ k) = twistEnd ψ X ^ (7 ^ k) := by
    rw [twist_pow, twist_pow, mul_pow, h, one_mul]
  apply (Seven.freshman_pow _ _).trans
  rw [e]
  exact (Seven.freshman_pow _ _).symm

theorem vanishing_power {A : Type*} [AddCommGroup A] (T : AddMonoid.End A) {a b : A}
    (hj : j < n) (hn : n < 7 ^ r) (e : (T ^ j) b = (T ^ n) a) (h : (T ^ (7 ^ r)) a = 0) :
    (T ^ (7 ^ r - 1)) b = 0 := by
  let i := 7 ^ r - 1 - j
  have hi : 7 ^ r - 1 = i + j := by unfold i; omega
  rw [hi, pow_add]
  change (T ^ i) ((T ^ j) b) = 0
  rw [e]
  change (T ^ i * T ^ n) a = 0
  have he : i + n = (n - j - 1) + 7 ^ r := by unfold i; omega
  rw [← pow_add, he, pow_add]
  change (T ^ (n - j - 1)) ((T ^ (7 ^ r)) a) = 0
  rw [h, map_zero]

theorem Frame.Restricts.forget {D H : Type} [Group D] [Group H] [Fintype D]
    {F : Frame X χ j n} {a b : K₀ X} (h : F.Restricts ψ a b)
    {u : D →* G} {s : H →* G} (A : FibreAction X u s)
    (T : FibreAction.Spectrum u s ψ (7 ^ r)) (hp : ψ ^ (7 ^ r) = 1)
    (hχ : ScalarOrder χ n) (hj : j < n) (hn : n < 7 ^ r)
    (ha : 7 • a = 0) (hb : 7 • b = 0) : K.change s b = 0 := by
  have he := h.origin.trans (hχ.euler X ψ a ha)
  have hz : ((1 - twistEnd ψ X) ^ ((7 : ℕ) ^ r)) a = 0 := by
    rw [Seven.freshman_pow (twistEnd ψ X) r a ha, twist_pow, hp]
    change a - twist 1 a = 0
    rw [twist_one, sub_self]
  rw [A.restriction T, ← Seven.geometric _ _ b hb,
    vanishing_power _ hj hn he hz, map_zero]

end TopologyByExample.MaltsevCompact.K
