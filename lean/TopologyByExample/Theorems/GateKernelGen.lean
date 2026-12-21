/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InducedBase
import all TopologyByExample.Theorems.ShiftGroup

/-!
# Generating the kernel of the shift exponent

The permutation coordinate detects equality in the kernel. Under this
projection the translates of the two gates at zero give both gates at
each integer position, hence generate every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Equiv

namespace TopologyByExample.Copies.Gates

open Induced (N twist twist_val)

/-- The conditional row interchange at zero, as an element of the kernel. -/
def gateA : N := ⟨extension.a 0, (extension.exhaust _).mpr ⟨1, extension.ha 0⟩⟩

/-- The conditional row increment at zero, as an element of the kernel. -/
def gateB : N := ⟨extension.b 0, (extension.exhaust _).mpr ⟨1, extension.hb 0⟩⟩

private def perm : G →* Perm Ω := (MonoidHom.fst _ _).comp G.subtype

private def kernelPerm : N →* Perm Ω := perm.comp extension.p.ker.subtype

private theorem kernelPerm_injective : Function.Injective kernelPerm := by
  intro x y h
  exact Subtype.ext (Subtype.ext (Prod.ext h
    ((show x.val.val.2 = 1 from x.property).trans (show y.val.val.2 = 1 from y.property).symm)))

private theorem kernelPerm_twist (i : ℤ) (x : N) :
    kernelPerm (twist i x) = s ^ i * kernelPerm x * (s ^ i)⁻¹ := by
  change perm (twist i x).val = _
  rw [twist_val, map_mul, map_mul, map_inv, map_zpow]
  rfl

/-- The conditional row interchange is nontrivial. -/
theorem gateA_ne : gateA ≠ 1 := by
  intro h
  exact a_ne ((congrArg kernelPerm h).trans (map_one kernelPerm))

/-- The conditional row interchange is an involution in the kernel. -/
theorem gateA_sq : gateA * gateA = 1 := by
  apply kernelPerm_injective
  rw [map_mul, map_one]
  exact a_sq

/-- A subgroup containing every translate of the two gates is the entire kernel. -/
theorem kernel_gen (H : Subgroup N) (hA : ∀ i : ℤ, twist i gateA ∈ H)
    (hB : ∀ i : ℤ, twist i gateB ∈ H) : H = ⊤ := by
  have stages (i : ℤ) : L i ≤ H.map kernelPerm := by
    apply (Subgroup.closure_le _).mpr
    rintro _ ⟨j, _, rfl | rfl⟩
    · exact ⟨_, hA j, (kernelPerm_twist j gateA).trans (conjugate_shift shift_a j)⟩
    · exact ⟨_, hB j, (kernelPerm_twist j gateB).trans (conjugate_shift shift_b j)⟩
  refine eq_top_iff.mpr fun x _ ↦ ?_
  obtain ⟨i, hi⟩ := (extension.exhaust _).mp x.property
  have hx : kernelPerm x ∈ L i := hi.1
  obtain ⟨y, hy, he⟩ := stages i hx
  exact kernelPerm_injective he ▸ hy

end TopologyByExample.Copies.Gates
