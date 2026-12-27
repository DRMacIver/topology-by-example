/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Bond

/-!
# One resolution step with arbitrarily small star images

Given an essential map to a simplicial sphere, the next finite
stage admits a pair of bonding maps with the prescribed mesh
control. Precomposition by the monotone approximation keeps
the sphere map essential.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

namespace Poly.Bond

variable {P : Type} [PartialOrder P] [Fintype P] {m : ℕ} {T : Adams.Tower m}
  {f : Flags P ⟶ Sphere m}

theorem exists_small (hm : 2 ≤ m) (hf : T.Essential f) {d : ℝ} (hd : 0 < d) :
    ∃ (Q : Type) (_ : PartialOrder Q) (_ : Fintype Q) (B : Bond Q P),
      B.Small d ∧ T.Essential (Flags.map B.order ≫ f) := by
  obtain ⟨s, D, hD⟩ := TriangleStep.exists_step hm hf
  have : Nonempty s := hD.nonempty
  obtain ⟨Q, _, _, E, he⟩ := Refinement.fine s hd
  obtain ⟨g, hg⟩ := D.build_carried
  exact ⟨Q, inferInstance, inferInstance, make hg E, small_make hg E he, E.test hm hD⟩

end Poly.Bond

end TopologyByExample.CellLike
