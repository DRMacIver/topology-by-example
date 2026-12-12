/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Components
public import Mathlib.Topology.Algebra.PontryaginDual
public import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Character orbits under locally compact groups

Suppose `M` acts continuously by automorphisms on a locally compact group `A` and the identity
component acts trivially. For a fixed character `χ` and element `x` the function `m ↦ χ (m • x)`
is locally constant. We prove a uniform statement on compact neighborhoods by using the
expansion of squaring near the identity in the circle. Compact generation is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

private noncomputable def size (z : Circle) : ℝ := ‖(z : ℂ) - 1‖

private theorem size_sq (z : Circle) (hz : size z < 1 / 4) :
    7 / 4 * size z ≤ size (z ^ 2) := by
  have h := norm_sub_norm_le (2 : ℂ) ((z : ℂ) + 1)
  rw [Complex.norm_two, show (2 : ℂ) - ((z : ℂ) + 1) = -((z : ℂ) - 1) by ring,
    norm_neg] at h
  unfold size at hz ⊢
  rw [Circle.coe_pow, show (z : ℂ) ^ 2 - 1 = ((z : ℂ) + 1) * ((z : ℂ) - 1) by ring,
    norm_mul]
  exact mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _)

private theorem size_le (z w : Circle) : size z ≤ size (w * z) + size w := by
  unfold size
  rw [Circle.coe_mul, ← one_mul ‖(z : ℂ) - 1‖, ← Circle.norm_coe w, ← norm_mul, mul_sub,
    mul_one, ← sub_sub_sub_cancel_right ((w : ℂ) * z) (w : ℂ) 1]
  exact norm_sub_le _ _

variable {M A : Type*} [Group M] [Group A] (α : M →* MulAut A)

private def diff (m : M) (x : A) := α m x / x

private theorem diff_sq (m : M) (x : A) :
    diff α (m ^ 2) x = diff α m (diff α m x) * diff α m x ^ 2 := by
  simp only [diff, sq, map_mul, MulAut.mul_apply, map_div]
  rw [← mul_assoc, div_mul_cancel, div_mul_div_cancel]

private theorem fixed (χ : A →* Circle) (P : Subgroup M) (F : Set A) (hF : 1 ∈ F)
    (h : ∀ m ∈ P, ∀ x ∈ F, size (χ (diff α m x)) < 1 / 4 ∧
      diff α m x ∈ F ∧ diff α m x ^ 2 ∈ F) :
    ∀ m ∈ P, ∀ x ∈ F, χ (α m x) = χ x := by
  let S := {d : ℝ | ∃ m ∈ P, ∃ x ∈ F, size (χ (diff α m x)) = d}
  have hb : BddAbove S := by
    refine ⟨1 / 4, ?_⟩
    rintro _ ⟨m, hm, x, hx, rfl⟩
    exact (h m hm x hx).1.le
  have hd (m : M) (hm : m ∈ P) (x : A) (hx : x ∈ F) :
      size (χ (diff α m x)) ≤ sSup S :=
    le_csSup hb ⟨m, hm, x, hx, rfl⟩
  have hbound : sSup S ≤ 44 / 49 * sSup S := by
    refine csSup_le ⟨_, 1, P.one_mem, 1, hF, rfl⟩ ?_
    rintro _ ⟨m, hm, x, hx, rfl⟩
    obtain ⟨he, hx', hx''⟩ := h m hm x hx
    have h₁ := hd (m ^ 2) (P.pow_mem hm _) x hx
    rw [diff_sq, map_mul, map_pow] at h₁
    have h₂ := hd m hm _ hx''
    have heq : χ (diff α m (diff α m x ^ 2)) = χ (diff α m (diff α m x)) ^ 2 := by
      simp only [diff, map_div, map_pow, div_pow]
    rw [heq] at h₂
    have h₃ := size_sq _ (h m hm _ hx').1
    have h₄ := size_sq _ he
    have h₅ := size_le (χ (diff α m x) ^ 2) (χ (diff α m (diff α m x)))
    linarith
  intro m hm x hx
  have hz : ‖(χ (diff α m x) : ℂ) - 1‖ = 0 :=
    le_antisymm ((hd m hm x hx).trans (by linarith)) (norm_nonneg _)
  have hχ : χ (diff α m x) = 1 := Circle.ext (sub_eq_zero.mp (norm_eq_zero.mp hz))
  rw [diff, map_div] at hχ
  exact div_eq_one.mp hχ

variable [TopologicalSpace M] [IsTopologicalGroup M] [LocallyCompactSpace M]
    [TopologicalSpace A] [IsTopologicalGroup A]

/-- A small open subgroup fixes the given character on all elements of any specified
compact identity neighborhood. -/
theorem fixed_on_compact
    (hα : Continuous fun p : M × A => α p.1 p.2)
    (h₀ : ∀ m ∈ connectedComponent (1 : M), ∀ a : A, α m a = a)
    (χ : ContinuousMonoidHom A Circle) (F : Set A) (hc : IsCompact F) (hn : F ∈ 𝓝 1) :
    ∃ P : Subgroup M, (P : Set M) ∈ 𝓝 (1 : M) ∧
      ∀ m ∈ P, ∀ x ∈ F, χ (α m x) = χ x := by
  let W := {x : A | size (χ x) < 1 / 4 ∧ x ∈ interior F ∧ x ^ 2 ∈ interior F}
  have hW : IsOpen W := by
    have hs : Continuous fun x => size (χ x) :=
      ((continuous_subtypeVal.comp χ.continuous).sub continuous_const).norm
    exact (isOpen_lt hs continuous_const).inter (isOpen_interior.inter
      (isOpen_interior.preimage (continuous_id.pow 2)))
  have h1 : 1 ∈ W := by
    have hi := mem_interior_iff_mem_nhds.mpr hn
    simp [W, size, hi]
  have hd : Continuous (fun p : M × A => diff α p.1 p.2) := hα.div' continuous_snd
  obtain ⟨U, V, hU, -, h1U, hFV, huv⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (1 : M))) hc (hW.preimage hd) (by
      rintro ⟨m, x⟩ ⟨hm, -⟩
      change diff α m x ∈ W
      simpa [diff, show m = 1 from hm] using h1)
  obtain ⟨P, hP, hp⟩ := exists_subgroup_mod_component (hU.mem_nhds (h1U (mem_singleton 1)))
  refine ⟨P, hP, fixed α χ.toMonoidHom P F (mem_of_mem_nhds hn) ?_⟩
  intro m hm x hx
  obtain ⟨u, hu, he⟩ := hp m hm
  have hm' : α m x = α u x := by
    calc
      _ = α (u * (u⁻¹ * m)) x := by rw [mul_inv_cancel_left]
      _ = _ := by rw [map_mul, MulAut.mul_apply, h₀ _ he x]
  have hmem : diff α m x ∈ W := by
    rw [diff, hm']
    exact huv (mk_mem_prod hu (hFV hx))
  exact ⟨hmem.1, interior_subset hmem.2.1, interior_subset hmem.2.2⟩

/-- The value of a character on a fixed orbit is locally constant as a function of
the acting group element. -/
theorem locallyConstant_orbit [LocallyCompactSpace A]
    (hα : Continuous fun p : M × A => α p.1 p.2)
    (h₀ : ∀ m ∈ connectedComponent (1 : M), ∀ a : A, α m a = a)
    (χ : ContinuousMonoidHom A Circle) (x : A) :
    IsLocallyConstant fun m => χ (α m x) := by
  apply (IsLocallyConstant.iff_eventually_eq _).mpr
  intro m
  obtain ⟨F, hc, hn⟩ := exists_compact_mem_nhds (1 : A)
  obtain ⟨P, hP, hp⟩ := fixed_on_compact α hα h₀ χ (insert (α m x) F)
    (hc.insert _) (mem_of_superset hn (subset_insert _ _))
  have hm : Tendsto (fun u => u * m⁻¹) (𝓝 m) (𝓝 1) := by
    simpa using (continuous_mul_const m⁻¹).tendsto m
  filter_upwards [hm hP] with u hu
  simpa [← MulAut.mul_apply, ← map_mul] using hp (u * m⁻¹) hu (α m x) (mem_insert _ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
