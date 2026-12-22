/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftGates
public import TopologyByExample.Theorems.ShiftKernel
public import TopologyByExample.Theorems.ShiftStages

/-!
# A finitely generated shift extension with torsion

Generate a group by the shift and the two conditional permutations at
position zero, recording the exponent of the shift separately. Conjugating
by powers of the shift supplies the permutations at each integer position.
The kernel is exhausted by subgroups generated below successive positions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Equiv

namespace TopologyByExample.Copies.Gates

/-- The second coordinate records the total exponent of the shift. -/
@[expose] def G : Subgroup (Perm Ω × Multiplicative ℤ) :=
  Subgroup.closure {(s, Multiplicative.ofAdd 1), (a 0, 1), (b 0, 1)}

/-- Three elements generate this group. -/
theorem fg : Group.FG G := by
  apply (Group.fg_iff_subgroup_fg _).mpr
  exact (Subgroup.fg_iff _).mpr ⟨_, rfl, by simp⟩

private def step : G :=
  ⟨(s, Multiplicative.ofAdd 1), Subgroup.subset_closure (by simp)⟩

private theorem shifted {c : ℤ → Perm Ω} (h : ∀ i, s * c i * s⁻¹ = c (i + 1))
    (h0 : (c 0, (1 : Multiplicative ℤ)) ∈ G) (i : ℤ) : (c i, (1 : Multiplicative ℤ)) ∈ G := by
  have hs (j : ℤ) : step.val * (c j, 1) * step.val⁻¹ = (c (j + 1), 1) :=
    Prod.ext (h j) (by simp [step])
  have he := conjugate_shift (a := fun j ↦ (c j, 1)) hs i
  have hm := G.zpow_mem step.property i
  exact he ▸ G.mul_mem (G.mul_mem hm h0) (G.inv_mem hm)

private def left (i : ℕ) : G :=
  ⟨(a i, 1), shifted shift_a (Subgroup.subset_closure (by simp)) i⟩

private def right (i : ℕ) : G :=
  ⟨(b i, 1), shifted shift_b (Subgroup.subset_closure (by simp)) i⟩

/-- The conditional interchange at zero is a nontrivial involution. -/
theorem torsion : ∃ g : G, g ≠ 1 ∧ g * g = 1 :=
  ⟨left 0, fun e ↦ a_ne (congrArg (fun x : G ↦ x.val.1) e),
    Subtype.ext (Prod.ext a_sq (one_mul _))⟩

private theorem stages_mono : Monotone L := by
  intro i j hij
  apply Subgroup.closure_mono
  rintro x ⟨k, hk, h⟩
  exact ⟨k, hk.trans_le hij, h⟩

private theorem left_stage (i : ℤ) : a i ∈ L (i + 1) :=
  Subgroup.subset_closure ⟨i, by omega, Or.inl rfl⟩

private theorem right_stage (i : ℤ) : b i ∈ L (i + 1) :=
  Subgroup.subset_closure ⟨i, by omega, Or.inr rfl⟩

private def H (i : ℕ) : Subgroup G :=
  ((L i).prod (⊥ : Subgroup (Multiplicative ℤ))).comap G.subtype

private def projection : G →* Multiplicative ℤ :=
  (MonoidHom.snd _ _).comp G.subtype

private theorem exhaust (g : G) : g ∈ projection.ker ↔ ∃ i, g ∈ H i := by
  constructor
  · intro hk
    obtain ⟨i, hi⟩ := shift_kernel shift_a shift_b stages_mono left_stage right_stage g.property hk
    exact ⟨i, hi, hk⟩
  · rintro ⟨i, hi⟩
    exact hi.2

/-- Projection onto the shift exponent exhibits the group as a cyclic
extension with disjoint commuting copies in its successive kernel stages. -/
def extension : ShiftExtension G where
  H := H
  mono i j hij _ hx := ⟨stages_mono (Int.ofNat_le.mpr hij) hx.1, hx.2⟩
  a := left
  b := right
  ha i := ⟨by simpa [left] using left_stage i, rfl⟩
  hb i := ⟨by simpa [right] using right_stage i, rfl⟩
  comm i x hx y hy := by
    apply Subtype.ext
    apply Prod.ext
    · exact comm i x.val.1 hx.1 y.val.1 hy.1
    · exact mul_comm x.val.2 ((left i * y * (left i)⁻¹).val.2)
  disj i x hx hy := Subtype.ext (Prod.ext (disj i x.val.1 hx.1 hy.1) hx.2)
  diag i x hx := by
    apply Subtype.ext
    apply Prod.ext
    · exact diag i x.val.1 hx.1
    · change 1 * x.val.2 * 1⁻¹ = x.val.2 * (1 * x.val.2 * 1⁻¹)
      simp [show x.val.2 = 1 from hx.2]
  p := projection
  s := step
  step := rfl
  exhaust := exhaust

end TopologyByExample.Copies.Gates
