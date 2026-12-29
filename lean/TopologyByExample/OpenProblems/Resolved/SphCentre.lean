/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SphKilling
public import TopologyByExample.OpenProblems.Resolved.WeylRelation
public import TopologyByExample.Theorems.SevenSphere.Characters

/-!
# The centre of the Lie algebra of a compact group without characters

A continuous homomorphism from a compact simply connected group to the multiplicative group of the
complex numbers lifts through the exponential function and is therefore trivial.

Let `K` be a compact connected group without nontrivial homomorphisms of this kind, and let `σ` be
a faithful unitary representation. If the centre of the Lie algebra contained `X ≠ 0`, then the
differential `B` along `X` would commute with the image of `σ`. It is skew-adjoint, so it has an
eigenvalue `μ ≠ 0`. The eigenspace is invariant, and the determinant of the action on it is a
homomorphism that takes the value `exp (k * t * μ)` at `X t`, where `k` is the dimension of the
eigenspace.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) adapted it under the direction of David R. MacIver.
-/

public section

open Set Function Filter Topology Module
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.Resolved.LieGroups
open scoped Matrix.Norms.L2Operator Matrix

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [T2Space K]
  [CompactSpace K] [ConnectedSpace K] {L : EscapeLength K} {D : Flat.Control L}
  {ι : Type} [Fintype ι] [DecidableEq ι] {σ : K →* Matrix ι ι ℂ}

/-- Central elements of the Lie algebra are fixed by the adjoint action. -/
theorem Ad_eq_of_central (hσ : Continuous σ) (hi : Injective σ) {X : Lie D}
    (hX : ∀ Y : Lie D, ⁅Y, X⁆ = 0) (g : K) : Lie.Ad D g X = X := by
  have : FiniteDimensional ℝ (Matrix ι ι ℂ) := FiniteDimensional.trans ℝ ℂ _
  let S : Subgroup K :=
    { carrier := {g | Lie.Ad D g X = X}
      one_mem' := by
        change Lie.Ad D 1 X = X
        rw [map_one]
        rfl
      mul_mem' := fun {a b} ha hb ↦ by
        change Lie.Ad D (a * b) X = X
        rw [map_mul]
        change Lie.Ad D a (Lie.Ad D b X) = X
        rw [show Lie.Ad D b X = X from hb]
        exact ha
      inv_mem' := fun {a} ha ↦ by
        change Lie.Ad D a⁻¹ X = X
        have h : Lie.Ad D a⁻¹ (Lie.Ad D a X) = X := by
          change (Lie.Ad D a⁻¹ * Lie.Ad D a) X = X
          rw [← map_mul, inv_mul_cancel, map_one]
          rfl
        rwa [show Lie.Ad D a X = X from ha] at h }
  obtain ⟨U, hU, -, f, -, hf⟩ := exists_chart D hσ hi
  have hUS : U ⊆ S := fun u hu ↦ by
    change Lie.Ad D u X = X
    have h := Lie.Ad_exp (X := f ⟨u, hu⟩) (v := X) (v₁ := 0) (v₂ := 0) (hX _)
      (by rw [lie_zero, smul_zero]) (lie_zero _) 1
    rw [hf] at h
    simpa using h
  have h1 : IsOpen (S : Set K) := S.isOpen_of_mem_nhds (mem_of_superset hU hUS)
  have h2 : (S : Set K) = univ := IsClopen.eq_univ ⟨S.isClosed_of_isOpen h1, h1⟩ ⟨1, S.one_mem⟩
  exact (h2 ▸ mem_univ g : g ∈ (S : Set K))

/-- The centre of the Lie algebra is trivial. -/
theorem central_eq_zero (hσ : Continuous σ) (hi : Injective σ) (hu : ∀ x, star (σ x) = σ x⁻¹)
    (hχ : ∀ χ : K →* ℂ, Continuous χ → ∀ g, χ g = 1) (X : Lie D)
    (hX : ∀ Y : Lie D, ⁅Y, X⁆ = 0) : X = 0 := by
  by_contra hne
  set B := Lie.diff hσ X with hB
  have hB0 : B ≠ 0 := fun h ↦ hne (diff_injective hσ hi (by
    rw [← hB, h]
    exact ((Lie.diffL (D := D) hσ).map_zero).symm))
  have hcomm (g : K) : σ g * B = B * σ g := by
    have h := Lie.diff_Ad hσ g X
    rw [Ad_eq_of_central hσ hi hX g, ← hB] at h
    nth_rewrite 2 [h]
    rw [mul_assoc, ← map_mul, inv_mul_cancel, map_one, mul_one]
  exact hB0 (TopologyByExample.SevenSphere.skew_commuting_eq_zero hσ hχ
    (star_diff hσ hu X) hcomm (fun t ↦ ⟨X t, Lie.rep_eq hσ X t⟩))

end TopologyByExample.OpenProblems.Resolved.SevenSphere
