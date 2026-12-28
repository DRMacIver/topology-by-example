/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Complement

/-!
# Independent products over a graded subspace

Taking external products of a basis with the square-free
monomials on part of an adapted basis preserves independence.
This detects the cohomology of one stage of the obstruction tower.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Block

variable {P : Generators} {X : SSet.{0}} {I : Type*} (U : P.Block)

theorem product_independent (hp : P.Starts 1) {W : Family X I}
    (hw : W.Basis) (n : ℕ) :
    ((W.pull (fst X P.space)).times (U.classes.simple.pull (snd X P.space))).Independent n := by
  let e : I × Finset U.Index ↪ I × (Finset U.other.Index × Finset U.Index) :=
    ⟨fun z ↦ (z.1, ∅, z.2), fun _ _ h ↦
      Prod.ext (Prod.mk.inj h).1 (Prod.mk.inj (Prod.mk.inj h).2).2⟩
  have hb := (joint_product X P.space).basis hw (U.adapted_basis hp)
    (U.other.classes_finite.simple.times U.classes_finite.simple)
  refine Family.map_independent e ?_ ?_ (hb.independent n)
  · intro z
    change W.deg z.1 + (U.other.classes.simple.deg ∅ + U.classes.simple.deg z.2) =
      W.deg z.1 + U.classes.simple.deg z.2
    rw [Family.simple_deg_empty, zero_add]
  · intro z
    rw [show e z = (z.1, ∅, z.2) by rfl]
    simp only [Family.pull, Family.times, Family.simple_val_empty, one_mul]

end Generators.Block

end TopologyByExample.CellLike
