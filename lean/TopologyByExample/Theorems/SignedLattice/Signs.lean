/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignedLattice.Inversions
import Mathlib.Tactic.Abel

/-!
# The sign cocycle for permuted lattices

Regard each element as a translation followed in the multiplication
formula by a permutation acting on the next translation. The sign
records both reordering the coordinates of that next translation and
then moving them through the first one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SignedLattice

variable {ι G : Type*} [Fintype ι] [LinearOrder ι] [Group G]

/-- Sign incurred in multiplying two lifts of affine transformations
when distinct coordinate generators anticommute. -/
def sign (ρ : G →* Equiv.Perm ι) (v : G → ι → ZMod 2) (g h : G) : ZMod 2 :=
  pairs (v g) (v h ∘ (ρ g).symm) + inversions (ρ g) (v h)

theorem sign_one_right (ρ : G →* Equiv.Perm ι) (v : G → ι → ZMod 2)
    (hv : v 1 = 0) (g : G) : sign ρ v g 1 = 0 := by
  simp [sign, pairs, inversions, hv]

theorem sign_of_trivial (ρ : G →* Equiv.Perm ι) (v : G → ι → ZMod 2)
    {g : G} (hg : ρ g = 1) (h : G) : sign ρ v g h = pairs (v g) (v h) := by
  have hz (i j : ι) : ¬(i < j ∧ j < i) := fun e ↦ e.1.not_gt e.2
  simp [sign, hg, inversions, hz]
  rfl

private theorem sign_assoc (σ τ : Equiv.Perm ι) (u v w : ι → ZMod 2) :
    pairs u (v ∘ σ.symm) + inversions σ v +
        (pairs (u + v ∘ σ.symm) (w ∘ (σ * τ).symm) + inversions (σ * τ) w) =
      pairs u ((v + w ∘ τ.symm) ∘ σ.symm) + inversions σ (v + w ∘ τ.symm) +
        (pairs v (w ∘ τ.symm) + inversions τ w) := by
  rw [show w ∘ (σ * τ).symm = (w ∘ τ.symm) ∘ σ.symm from rfl,
    show (v + w ∘ τ.symm) ∘ σ.symm = v ∘ σ.symm + (w ∘ τ.symm) ∘ σ.symm from rfl,
    pairs_add_left, pairs_add_right, inversions_mul]
  have h := pairs_permute σ v (w ∘ τ.symm)
  calc
    _ = pairs u (v ∘ σ.symm) + pairs u ((w ∘ τ.symm) ∘ σ.symm) +
        (pairs (v ∘ σ.symm) ((w ∘ τ.symm) ∘ σ.symm) + inversions σ v +
          inversions σ (w ∘ τ.symm)) + inversions τ w := by abel
    _ = _ := by rw [h]; abel

/-- The permutation signs and the translation signs together satisfy
the cocycle identity for any such twisted translation law. -/
theorem sign_cocycle (ρ : G →* Equiv.Perm ι) (v : G → ι → ZMod 2)
    (hv : ∀ g h, v (g * h) = v g + v h ∘ (ρ g).symm) (g h k : G) :
    sign ρ v g h + sign ρ v (g * h) k = sign ρ v g (h * k) + sign ρ v h k := by
  simp only [sign, map_mul, hv]
  exact sign_assoc _ _ _ _ _

end TopologyByExample.SignedLattice
