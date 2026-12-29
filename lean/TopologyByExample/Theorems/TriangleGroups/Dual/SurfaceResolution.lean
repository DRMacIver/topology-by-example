/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.ProductLabels
public import TopologyByExample.Theorems.TriangleGroups.Dual.FirstTwist
public import TopologyByExample.Theorems.OrbitLefschetz.Resolution

/-!
# The free resolution for a product of closed surfaces

A subgroup of each triangle group meeting every vertex group
trivially acts freely on the cells of its tiling. Use the product
action and choose representatives with the two factors independent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Product

open OrbitLefschetz

variable {t u : Signature} (K : Subgroup t.D) (J : Subgroup u.D)
  (hk : ∀ a ∈ K, AtCorner a → a = 1) (hj : ∀ b ∈ J, AtCorner b → b = 1)

/-- The diagram of the two projections. -/
def independent : Diagram t u (K × J) where
  a := K.subtype.comp (MonoidHom.fst _ _)
  b := J.subtype.comp (MonoidHom.snd _ _)
  free g h k := Prod.ext (Subtype.ext (hk _ g.1.property h)) (Subtype.ext (hj _ g.2.property k))

variable [K.FiniteIndex] [J.FiniteIndex] [Infinite t.W] [Infinite u.W]

/-- The augmented product complex with independent cell orbits. -/
def resolution : Resolution (K × J) where
  B := Cells t u
  act := (independent K J hk hj).act
  free := (independent K J hk hj).free_action
  base := (origin t, origin u)
  d := boundary t u
  dd := boundary_squared t u
  equiv n g z := by
    let _ : ∀ n, MulAction (K × J) (Cells t u n) := (independent K J hk hj).act
    rw [translate_eq_push, translate_eq_push]
    exact equivariant g.1.val g.2.val n z
  exact₀ := by
    rw [augmentation_eq]
    exact boundary_zero t u
  exactS := boundary_exact t u
  C n := (productLabels K J n).I
  π n :=
    letI := (independent K J hk hj).act n
    Labels.projection (G := K × J) (S := Cells t u n) (productLabels K J n)

theorem finite (n : ℕ) : Finite ((resolution K J hk hj).C n) :=
  (productLabels K J n).finite

theorem empty (n : ℕ) (h : 4 < n) : IsEmpty ((resolution K J hk hj).C n) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' (show 5 ≤ n from h)
  exact inferInstanceAs (IsEmpty Empty)

end TopologyByExample.TriangleGroups.Dual.Product
