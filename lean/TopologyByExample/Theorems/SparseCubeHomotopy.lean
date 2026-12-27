/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeDeform
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Higher homotopy groups of intermediate countable support products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

open scoped unitInterval

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y) {x : X}

/-- The coordinate as a continuous map. -/
def coord (i : D) : C(X, Y) := ⟨_, M.eval i⟩

theorem higher [T1Space Y] [AsphericalSpace Y] (hx : M.f x = 0)
    (n : ℕ) (hn : 2 ≤ n) : Subsingleton (HomotopyGroup.Pi n X x) := by
  have trivial (p : GenLoop (Fin n) X x) : GenLoop.Homotopic p GenLoop.const := by
    apply M.contract hx
    intro i
    let q : GenLoop (Fin n) Y 0 := ⟨(M.coord i).comp p.val, fun t ht ↦ by
      change M.f (p.val t) i = 0
      rw [p.property t ht, hx]
      rfl⟩
    have h := AsphericalSpace.out (0 : Y) n hn
    exact (show GenLoop.Homotopic q GenLoop.const from
      Quotient.exact (h.elim ⟦q⟧ ⟦GenLoop.const⟧))
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

include M in
/-- For a homogeneous space, vanishing at zero suffices at every point. -/
theorem aspherical [T1Space Y] [AsphericalSpace Y] [HomogeneousSpace X] :
    AsphericalSpace X := by
  obtain ⟨z, hz⟩ := M.origin
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨e, he⟩ := HomogeneousSpace.out x z
  have := M.higher (he.symm ▸ hz : M.f (e x) = 0) n hn
  exact (Homeomorph.homotopyGroupEquiv e n x).subsingleton

end Model

end TopologyByExample.SparseCube
