/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Triple
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly

/-!
# Integral eigenvalues of a coroot

In any finite-dimensional complex representation, raise an eigenvector
until it is killed by the raising operator. Its final eigenvalue is
natural, and each step adds two. The opposite triple likewise tests
the sign of weights killed by lowering.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

open LieModule

theorem integral_weight {L M : Type} [LieRing L] [LieAlgebra ℂ L]
    [AddCommGroup M] [Module ℂ M] [LieRingModule L M] [LieModule ℂ L M]
    [FiniteDimensional ℂ M] {h e f : L} (t : IsSl2Triple h e f)
    {x : M} {μ : ℂ} (hx : x ≠ 0) (hv : ⁅h, x⁆ = μ • x) :
    ∃ n : ℤ, μ = n := by
  let slope (k : ℕ) := μ + 2 * (k : ℂ)
  let v (k : ℕ) := (toEnd ℂ L M e ^ k) x
  have stop : ∃ k, v k = 0 := by
    by_contra! hn
    have hi : Injective slope := fun a b h ↦ by simpa [slope] using h
    refine infinite_range_of_injective hi ((toEnd ℂ L M h).finite_hasEigenvalue.subset ?_)
    rintro _ ⟨k, rfl⟩
    exact Module.End.hasEigenvalue_of_hasEigenvector
      ⟨Module.End.mem_eigenspace_iff.mpr (t.lie_h_pow_toEnd_e hv k), hn k⟩
  have h0 : v 0 ≠ 0 := by simpa [v] using hx
  obtain ⟨k, hk, hk'⟩ := Nat.exists_not_and_succ_of_not_zero_of_exists h0 stop
  have hp : t.HasPrimitiveVectorWith (v k) (slope k) := by
    refine ⟨hk, t.lie_h_pow_toEnd_e hv k,?_⟩
    change ⁅e, (toEnd ℂ L M e ^ k) x⁆ = 0
    rw [IsSl2Triple.lie_e_pow_toEnd_e k]
    exact hk'
  obtain ⟨n, hn⟩ := hp.exists_nat
  refine ⟨n - 2 * (k : ℤ), ?_⟩
  push_cast
  exact eq_sub_of_add_eq hn

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

namespace Triple

variable {α β : T.Weight} (p : Triple α)

theorem integral {E : Mat ι} (h : T.HasWeight β E) (he : E ≠ 0) :
    ∃ n : ℤ, β p.h = n := by
  obtain ⟨n, hn⟩ := integral_weight p.sl he (h.bracket p.h)
  exact ⟨n, Complex.ofReal_injective (by rw [Complex.ofReal_intCast, hn])⟩

theorem nonpos {E : Mat ι} (h : T.HasWeight β E) (he : E ≠ 0)
    (hz : ⁅p.eᴴ, E⁆ = (0 : Mat ι)) : β p.h ≤ 0 := by
  have hp : p.sl.symm.HasPrimitiveVectorWith E (-(β p.h : ℂ)) :=
    ⟨he, by rw [neg_lie, h.bracket, neg_smul], hz⟩
  obtain ⟨n, hn⟩ := hp.exists_nat
  have hn' : -β p.h = (n : ℝ) := by
    apply Complex.ofReal_injective
    rw [Complex.ofReal_neg, Complex.ofReal_natCast, hn]
  exact neg_nonneg.mp (hn'.symm ▸ Nat.cast_nonneg n)

end Triple

end Cartan

end TopologyByExample.MaltsevCompact.Lie
