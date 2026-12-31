/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarReserve
public import TopologyByExample.Spaces.AlphaTwoPolarZfc
public import TopologyByExample.Spaces.AlphaTwoPolarSpace
import TopologyByExample.Axioms.RothbergerTower

/-!
# The first alpha property above the smallest tower number

A set orthogonal to the entire first polar then lies almost inside
one layer. Together with the bounding argument on the other side,
this strengthens both selection tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

open Cardinal CardinalCharacteristics

theorem first_one (G : Data) (hp : ℵ₁ < pseudoIntersectionNumber) :
    Amalgam (dual (orth G)) .one := by
  refine one_by_layers G false _ (first G) ?_
  intro S hs
  by_contra he
  have hi (a) : (S \ G.layer false a).Infinite := fun hf ↦ he ⟨a,hf⟩
  have hw : #OmegaOne < pseudoIntersectionNumber := by simpa [OmegaOne] using hp
  obtain ⟨P,hP,hf,hq⟩ := reserve hw (G.layer false) (fun _ _ h ↦ G.mono _ h)
    ((hi ⊥).mono sdiff_subset) hi
  exact hf ((hs P hq).subset fun _ hx ↦ ⟨hP hx,hx⟩)

theorem large (G : Data) (ht : ℵ₁ < towerNumber) : Space .one (Carrier G) := by
  have hp : ℵ₁ < pseudoIntersectionNumber := by
    rcases aleph_one_le_pseudoIntersectionNumber.eq_or_lt with h | h
    · exact (ht.ne' (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp h.symm)).elim
    · exact h
  exact alpha G (second_one G (ht.trans_le towerNumber_le_boundingNumber)) (first_one G hp)

end TopologyByExample.Alpha.PolarGap
