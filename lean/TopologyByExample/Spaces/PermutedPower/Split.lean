/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Insertion
public import TopologyByExample.Spaces.PermutedPower.Selection
public import TopologyByExample.Theorems.SingularDescent.Transfer
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A splitting for insertion in one marked coordinate

Sum the seventeen coordinate maps on a lift, then subtract the map
that resets the fibre coordinate to the default value. On the image
of insertion, the sixteen other coordinates then contribute zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

open CategoryTheory

/-- Replace the last coordinate by the common default value. -/
def erase (m : M) : C(Marked × M, Marked × M) :=
  (⟨fun x ↦ (x, m), continuous_id.prodMk continuous_const⟩ : C(Marked, Marked × M)).comp
    ContinuousMap.fst

private theorem read_one (m : M) :
    (readCoordinate 1).comp (insertMap m) = markedProduct :=
  ContinuousMap.ext fun z ↦ Prod.ext (mark_one z.1) rfl

private theorem read_other (m : M) (i : Fin 17) (hi : i ≠ 1) :
    (erase m).comp ((readCoordinate i).comp (insertMap m)) =
      (readCoordinate i).comp (insertMap m) := by
  refine ContinuousMap.ext fun z ↦ Prod.ext rfl ?_
  change m = if i = 1 then z.2 else m
  rw [ite_eq_right hi]

variable (R : Type) [CommRing R]

/-- The corrected transfer composed with insertion equals the
identity minus resetting the last coordinate. -/
theorem split (m : M) (n : ℕ) :
    ∃ t : SingularHomology R Space n ⟶ SingularHomology R (Marked × M) n,
      singularHomologyMap R (insertion m) n ≫ t = 𝟙 _ - singularHomologyMap R (erase m) n := by
  let := FlatBundle.firstAction M K U
  exact SingularDescent.split R bundle_cover readCoordinate read_permuted
    (r := markedProduct) markedProduct_cover (insertMap m) (insertion m) (insertion_comp m)
    1 (read_one m) (erase m) (read_other m) n

theorem insertion_ne_zero (m : M) {n : ℕ} {z : SingularHomology R (Marked × M) n}
    (hz : z ≠ 0) (hk : singularHomologyMap R ContinuousMap.fst n z = 0) :
    singularHomologyMap R (insertion m) n z ≠ 0 := by
  obtain ⟨t, ht⟩ := split R m n
  have he : singularHomologyMap R (erase m) n z = 0 := by
    rw [erase, singularHomologyMap_comp, ConcreteCategory.comp_apply, hk, map_zero]
  intro hj
  have h := congrArg (fun f ↦ f z) ht
  change t (singularHomologyMap R (insertion m) n z) =
    z - singularHomologyMap R (erase m) n z at h
  rw [hj, map_zero, he, sub_zero] at h
  exact hz h.symm

assert_standard_axioms split
assert_standard_axioms insertion_ne_zero

end TopologyByExample.TriangleGroups.PermutedPower
