/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfPrimitive

/-!
# The cap product and multiplication by a primitive class

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

namespace Split

variable {X : Type u} [TopologicalSpace X] (s : Split X) {m : ℕ}
  {u : V (SX X) →ₗ[𝕜] 𝕜}

/-- Cap product on representatives using the projected diagonal. -/
def lower (u : V (SX X) →ₗ[𝕜] 𝕜) : Module.End 𝕜 (V (SX X)) :=
  (cap u).comp s.com.app

theorem lower_fixed (u : V (SX X) →ₗ[𝕜] 𝕜) (x) :
    s.P (s.lower u x) = s.lower u x := by
  suffices he : ∀ w, s.P (cap u (s.PP.app w)) = cap u (s.PP.app w) from he ((δ X).app x)
  intro w
  induction w using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis p =>
    obtain ⟨i, j⟩ := p
    rw [← tens_e, s.PP_tens, cap_tens, map_smul, s.idempotent]

theorem lower_mem (hu : ∀ p, p ≠ m → ∀ x ∈ G (sing X).g p, u x = 0)
    {n : ℕ} {x} (hx : x ∈ G (sing X).g n) :
    s.lower u x ∈ G (sing X).g (n - m) ∧ (n < m → s.lower u x = 0) := by
  suffices he : ∀ w ∈ G (tensor (sing X) (sing X)).g n,
      cap u w ∈ G (sing X).g (n - m) ∧ (n < m → cap u w = 0) from he _ (s.com.g hx)
  intro w hw
  refine glin hw (by simp) (fun _ _ ha hb ↦ ?_) (fun r _ ha ↦ ?_) (fun z h ↦ ?_)
  · rw [map_add]
    exact ⟨Submodule.add_mem _ ha.1 hb.1, fun h ↦ by rw [ha.2 h, hb.2 h, add_zero]⟩
  · rw [map_smul]
    exact ⟨Submodule.smul_mem _ _ ha.1, fun h ↦ by rw [ha.2 h, smul_zero]⟩
  obtain ⟨i, j⟩ := z
  change (sing X).g i + (sing X).g j = n at h
  rw [← tens_e, cap_tens]
  by_cases hi : (sing X).g i = m
  · exact ⟨Submodule.smul_mem _ _ (by rw [show n - m = (sing X).g j by omega]; exact e_mem _ _),
      fun _ ↦ by omega⟩
  · rw [hu _ hi _ (e_mem _ i), zero_smul]
    simp

variable [HSpace X] {z : V (SX X)}

/-- Left multiplication by a representative. -/
def raise (z : V (SX X)) : Module.End 𝕜 (V (SX X)) :=
  s.mul.app.comp (tens z)

theorem raise_fixed (z x) : s.P (s.raise z x) = s.raise z x :=
  s.idempotent _

theorem raise_mem (hz : z ∈ G (sing X).g m) {n : ℕ} {x} (hx : x ∈ G (sing X).g n) :
    s.raise z x ∈ G (sing X).g (m + n) := s.mul.g (tens_mem _ _ hz hx)

omit [HSpace X] in
private theorem sign_move {n : ℕ} {x} (hx : x ∈ G (sing X).g n)
    (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (y : V (SX X)) :
    (-1 : 𝕜) ^ (m * n) • (u x • y) = (-1 : 𝕜) ^ m • (u x • y) := by
  by_cases h : n = m
  · subst n
    rw [pow_mul]
    rcases Nat.even_or_odd m with hm | hm
    · rw [hm.neg_one_pow, one_pow]
    · rw [hm.neg_one_pow, hm.neg_one_pow]
  · rw [hu n h _ hx, zero_smul, smul_zero, smul_zero]

variable [PathConnectedSpace X]

private theorem eval_raise (hz : z ∈ G (sing X).g m) (hp : s.P z = z)
    (huz : u z = 1) (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (i : SX X) :
    u (s.mul.app (tens z (s.P (e i)))) = aug (sing X).g (s.P (e i)) := by
  rw [s.aug_P, aug_e]
  by_cases hi : (sing X).g i = 0
  · rw [ite_eq_left hi, s.vertex_eq i hi, s.mul_U_right z hp, huz]
  · rw [ite_eq_right hi]
    exact hu (m + (sing X).g i) (by omega) _ (s.raise_mem hz (s.P_mem (e_mem _ i)))

private theorem cap_mul (hz : z ∈ G (sing X).g m) (hp : s.P z = z)
    (huz : u z = 1) (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0) (w) :
    cap u ((tmap s.mul s.mul).app ((braid (sing X) (sing X)).app
      (tens (tens z s.U + tens s.U z) (s.PP.app w)))) =
      cap (aug (sing X).g) (s.PP.app w) +
        (-1 : 𝕜) ^ m • s.raise z (cap u (s.PP.app w)) := by
  induction w using lin with
  | zero => simp
  | add _ _ ha hb =>
    generalize tens z s.U + tens s.U z = t at ha hb ⊢
    simp only [map_add, ha, hb, smul_add]
    abel
  | smul r _ ha => simp only [map_smul, ha, smul_add]; rw [smul_comm r]
  | basis p =>
    obtain ⟨i, j⟩ := p
    have hi := s.P_mem (e_mem (sing X).g i)
    rw [← tens_e, s.PP_tens, LinearMap.map_add, LinearMap.add_apply,
      map_add, braid_tens _ _ s.U_mem hi, braid_tens _ _ hz hi, zero_mul, pow_zero, one_smul,
      map_add, map_smul, tmap_tens, tmap_tens, s.mul_U_left _ (s.idempotent _),
      s.mul_U_left _ (s.idempotent _), map_add, map_smul, cap_tens, cap_tens,
      cap_tens, cap_tens, s.eval_raise hz hp huz hu, sign_move hi hu, map_smul]
    rfl

/-- The cap product and left multiplication have graded commutator equal to the
identity on homology. The two terms in the coproduct of the primitive class give
the correction term and the identity respectively. -/
theorem commutator (hm : 0 < m)
    (hl : ∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0)
    (hz : z ∈ G (sing X).g m) (hp : s.P z = z) (huz : u z = 1)
    (hu : ∀ p, p ≠ m → ∀ y ∈ G (sing X).g p, u y = 0)
    (x) (hx : s.P x = x) :
    s.lower u (s.raise z x) = x + (-1 : 𝕜) ^ m • s.raise z (s.lower u x) := by
  change cap u (s.com.app (s.mul.app (tens z x))) = _
  rw [s.compatible hp hx, s.primitive hm hl hz hp]
  exact (s.cap_mul hz hp huz hu ((δ X).app x)).trans
    (congrArg (· + (-1 : 𝕜) ^ m • s.raise z (s.lower u x)) (s.second_com hx))

end Split

end TopologyByExample.CWComplexes.Hopf
