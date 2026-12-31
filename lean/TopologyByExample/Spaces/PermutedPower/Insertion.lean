/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Base
public import TopologyByExample.Spaces.PermutedPower.Marked
public import TopologyByExample.Theorems.FlatBundle.Projection
public import TopologyByExample.Theorems.FlatBundle.Product

/-!
# Inserting a single coordinate of the fibre

Keep a common value in all but the marked coordinate. Its stabilizer
preserves the insertion, so the product of the intermediate cover with
one copy of the manifold maps to the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

/-- Project the first factor to the intermediate cover. -/
def markedProduct : C(U × M, Marked × M) :=
  ⟨Prod.map mark id, mark_cover.continuous.prodMap continuous_id⟩

theorem markedProduct_cover :
    let := FlatBundle.firstAction M K U
    IsQuotientCoveringMap markedProduct K := FlatBundle.productCover M mark_cover

/-- Place the given value in coordinate one, using a common default
in every other coordinate. -/
def insertAtOne (m x : M) : Fibre := fun i ↦ if i = 1 then x else m

theorem insert_fixed (m x : M) (g : K) : g.val • insertAtOne m x = insertAtOne m x := by
  funext i
  simp only [fibreAction_apply, insertAtOne, Equiv.Perm.inv_eq_iff_eq, (mem_K _).mp g.property]

/-- The insertion on the covering space. -/
def insertMap (m : M) : C(U × M, U × Fibre) :=
  ⟨fun z ↦ (z.1, insertAtOne m z.2), continuous_fst.prodMk (continuous_pi fun i ↦ by
    by_cases hi : i = 1
    · subst i
      exact continuous_snd
    simp only [insertAtOne, ite_eq_right hi]
    exact continuous_const)⟩

section

/-- The stabilizer acts on the covering space, fixing the other factor. -/
local instance markedAction : MulAction K (U × M) := FlatBundle.firstAction M K U

theorem insert_invariant (m : M) (g : K) (z : U × M) :
    bundle (insertMap m (g • z)) = bundle (insertMap m z) := by
  exact bundle_cover.apply_eq_iff_mem_orbit.mpr ⟨g.val, Prod.ext rfl (insert_fixed m z.2 g)⟩

/-- Insertion in the marked coordinate, parametrized by the
intermediate cover. -/
def insertion (m : M) : C(Marked × M, Space) :=
  FlatBundle.descend (p := markedProduct) markedProduct_cover
    (bundle.comp (insertMap m)) (insert_invariant m)

theorem insertion_comp (m : M) :
    (insertion m).comp markedProduct = bundle.comp (insertMap m) :=
  ContinuousMap.ext fun z ↦ FlatBundle.descend_apply (p := markedProduct)
    markedProduct_cover _ _ z

end

end TopologyByExample.TriangleGroups.PermutedPower
