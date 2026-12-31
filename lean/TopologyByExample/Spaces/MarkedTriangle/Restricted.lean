/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Complex
public import TopologyByExample.Spaces.TrianglePair.Cover

/-!
# Restricting the action on the two planes

If a subgroup still has finitely many orbits on pairs of chambers,
the images of the corresponding blocks give a finite gluing for
its quotient. The same argument applies to successive restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PairedPlanes

open Set McCord CellGluing

variable {P : Type} [Group P] [MulAction P Cover] (ι : P →* Letters.Gamma)
  (hi : Function.Injective ι) (ha : ∀ (g : P) (x : Cover), g • x = ι g • x)

/-- Quotient by a subgroup acting through the two projections. -/
abbrev Restricted (P : Type) [Group P] [MulAction P Cover] :=
  Quotient (MulAction.orbitRel P Cover)

include ι hi ha

theorem restricted :
    IsQuotientCoveringMap (Quotient.mk (MulAction.orbitRel P Cover)) P ∧
      T2Space (Restricted P) := by
  have := locallyCompact
  have : ContinuousConstSMul P Cover := ⟨fun g ↦ by
    simp only [ha]
    exact continuous_const_smul (ι g)⟩
  have : IsCancelSMul P Cover := by
    rw [isCancelSMul_iff_eq_one_of_smul_eq]
    intro g x h
    rw [ha] at h
    exact hi (((isCancelSMul_iff_eq_one_of_smul_eq.mp free) _ _ h).trans (map_one ι).symm)
  have : ProperlyDiscontinuousSMul P Cover := by
    constructor
    intro K L hK hL
    have h := proper.finite_disjoint_inter_image hK hL
    refine (h.preimage hi.injOn).subset ?_
    rintro g ⟨_, ⟨x, hx, rfl⟩, hy⟩
    change g • x ∈ L at hy
    rw [ha] at hy
    exact ⟨_, ⟨x, hx, rfl⟩, hy⟩
  exact ⟨isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul, inferInstance⟩

theorem restricted_cw (h : ∃ S : Set Words, S.Finite ∧
    ∀ w, ∃ r ∈ S, ∃ g : P, (Letters.one (ι g), Letters.two (ι g)) * r = w) :
    CompactSpace (Restricted P) ∧ CWComplexSpace (Restricted P) := by
  obtain ⟨hp, ht⟩ := restricted ι hi ha
  obtain ⟨S, hS, hs⟩ := h
  have := hS.to_subtype
  have : CompactSpace Block := compactSpace_realization
  let p : Cover → Restricted P := Quotient.mk _
  have eq (x y) : p y = p x ↔ ∃ g : P, g • x = y := Quotient.eq
  let tile (r : S) : C(Block, Restricted P) :=
    ⟨p ∘ block r.val, hp.continuous.comp (block r.val).continuous⟩
  have onto (z : Restricted P) : ∃ r : S, ∃ x, tile r x = z := by
    obtain ⟨y, rfl⟩ := hp.surjective z
    obtain ⟨w, x, rfl⟩ := block_onto y
    obtain ⟨r, hr, g, rfl⟩ := hs w
    refine ⟨⟨r, hr⟩, x, ((eq _ _).mpr ⟨g, ?_⟩).symm⟩
    rw [ha, block_smul]
  refine ⟨CellGluing.compact tile onto, order_complex tile ?_ ?_ onto⟩
  · intro a b x y he
    obtain ⟨g, hg⟩ := (eq _ _).mp he.symm
    rw [ha] at hg
    exact block_rigid ((block_smul _ _ _).trans hg)
  · intro a b x y hxy he
    obtain ⟨g, hg⟩ := (eq _ _).mp he.symm
    rw [ha] at hg
    have hb := block_along hxy ((block_smul (ι g) a.val x).trans hg)
    refine ((eq _ _).mpr ⟨g, ?_⟩).symm
    rw [ha]
    exact (block_smul _ _ _).symm.trans hb

end TopologyByExample.TriangleGroups.PairedPlanes
