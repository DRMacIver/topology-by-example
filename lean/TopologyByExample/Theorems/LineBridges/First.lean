/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Splitting
public import TopologyByExample.Theorems.FreeProductAbelianization
public import TopologyByExample.Theorems.SingularHomologyHurewicz
public import TopologyByExample.Spaces.BouquetCore

/-!
# First homology with a free factor

The free product formula for the fundamental group gives a
direct sum formula in degree one, preserving the old summand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open scoped Monoid.Coprod

/-- Abelianise a fundamental group splitting with a free factor. -/
def first {X Y ι : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] {x : X} {y : Y}
    (e : FundamentalGroup X x ≃* (FundamentalGroup Y y ∗ FreeGroup ι)) :
    SingularHomology ℤ X 1 ≃ₗ[ℤ] (SingularHomology ℤ Y 1 × (ι →₀ ℤ)) :=
  let f := (hurewiczH1 x).symm.trans e.abelianizationCongr
  let g := (GroupTheory.coprodAbelianization _ _).trans
    (((hurewiczH1 y).prodCongr (freeGroupAbelianizationEquiv ι)).trans
      (MulEquiv.prodMultiplicative _ _).symm)
  (AddEquiv.toMultiplicative.symm (f.trans g)).toIntLinearEquiv

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)
  [PathConnectedSpace Y]

theorem first_homology : Nonempty (SingularHomology ℤ D.Space 1 ≃ₗ[ℤ]
    (SingularHomology ℤ Y 1 × ((I × ℕ) →₀ ℤ))) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  have := D.path_connected
  obtain ⟨e⟩ := D.splitting (D.base y) y
  exact ⟨first e⟩

/-- Killing the old factor gives a split epimorphism to the free group. -/
theorem free_quotient (x : D.Space) :
    ∃ q : FundamentalGroup D.Space x →* FreeGroup (I × ℕ),
      ∃ s : FreeGroup (I × ℕ) →* FundamentalGroup D.Space x, LeftInverse q s := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨e⟩ := D.splitting x y
  refine ⟨Monoid.Coprod.snd.comp e.toMonoidHom,
    e.symm.toMonoidHom.comp Monoid.Coprod.inr, fun a ↦ ?_⟩
  simp

end Rows

end TopologyByExample.LineBridges
