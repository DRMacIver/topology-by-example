/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0CompactPart10
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Transporting homotopy profiles along maps with dismantlable lower fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology McCord.Realization

theorem HomotopyValues.Agrees.of_sameCoordinates {v : HomotopyValues} {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (h : v.Agrees Y)
    (e : SameWeakHomotopyCoordinates X Y) : v.Agrees X where
  simplyConnected := (e .simplyConnected rfl).trans h.simplyConnected
  aspherical := (e .aspherical rfl).trans h.aspherical
  abelianFundamentalGroup := (e .abelianFundamentalGroup rfl).trans h.abelianFundamentalGroup
  finiteFundamentalGroup := (e .finiteFundamentalGroup rfl).trans h.finiteFundamentalGroup
  torsionFreeFundamentalGroup :=
    (e .torsionFreeFundamentalGroup rfl).trans h.torsionFreeFundamentalGroup
  acyclic := (e .acyclic rfl).trans h.acyclic
  rationallyAcyclic := (e .rationallyAcyclic rfl).trans h.rationallyAcyclic
  torsionFreeHomology := (e .torsionFreeHomology rfl).trans h.torsionFreeHomology
  trivialFirstHomology := (e .trivialFirstHomology rfl).trans h.trivialFirstHomology

/-- Read the preimage of each principal ideal directly from its bit mask. -/
theorem Code.fibreMasks {c d : Code} (f : c.Space →o d.Space)
    (entry : d.Space → ℕ × ℕ × List (ℕ × ℕ)) (labels : List ℕ)
    (len : labels.length = c.n) (lab : ∀ y, (f y).val = labels.getD y.val 0)
    (h : ∀ a : d.Space, allIdx (fun i j ↦
      bit (entry a).1 i == bit (d.row a.val) j) labels 0 = true) :
    ∀ a y, y ∈ c.maskSet (entry a).1 ↔ f y ≤ a := by
  intro a y
  have hy : y.val < labels.length := len.symm ▸ y.lt
  have e := beq_iff_eq.mp (allIdx_eq_true.mp (h a) y.val hy)
  rw [Nat.zero_add, bit_eq_testBit, bit_eq_testBit] at e
  rw [mem_maskSet, le_iff_testBit, lab, List.getD_eq_getElem _ _ hy, e]

/-- Check a map between two different orders by reading its labels in sequence. -/
theorem Code.monotoneLabels {c d : Code} (f : c.Space → d.Space) (labels : List ℕ)
    (len : labels.length = c.n) (lab : ∀ y, (f y).val = labels.getD y.val 0)
    (h : ∀ y : c.Space, allIdx (fun i j ↦
      !bit (c.row y.val) i || bit (d.row (f y).val) j) labels 0 = true) :
    Monotone f := by
  intro x y hxy
  have hx : x.val < labels.length := len.symm ▸ x.lt
  have e := allIdx_eq_true.mp (h y) x.val hx
  rw [Nat.zero_add, bit_eq_testBit, bit_eq_testBit, le_iff_testBit.mp hxy,
    Bool.not_true, Bool.false_or] at e
  rw [le_iff_testBit, lab x, List.getD_eq_getElem _ _ hx]
  exact e

/-- A mask, a surviving point and beat deletions for each inverse principal ideal. -/
theorem Code.same_of_fibres {c d : Code}
    (f : c.Space →o d.Space) (ups : List ℕ) (hu : c.upsOK ups = true)
    (entry : d.Space → ℕ × ℕ × List (ℕ × ℕ))
    (ht : ∀ a, (entry a).2.1 < c.n)
    (hm : ∀ a y, y ∈ c.maskSet (entry a).1 ↔ f y ≤ a)
    (hd : ∀ a, c.checkDismantle ups (entry a).1 (entry a).2.2 (2 ^ (entry a).2.1) = true) :
    SameWeakHomotopyCoordinates c.Space d.Space := by
  have fibres (a : d.Space) : ContractibleSpace (OfFinite (f ⁻¹' Iic a)) :=
    Code.contractible_mask_realization hu (hm a) ⟨_, ht a⟩ (hd a)
  apply (SameWeakHomotopyCoordinates.of_homeomorph
    (Topology.IsUpperSet.WithUpperSetHomeomorph (α := c.Space)).symm).trans
  exact (sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations
    (FibreTheorem.homotopyEquiv f fibres)).trans
      (SameWeakHomotopyCoordinates.of_homeomorph
        (Topology.IsUpperSet.WithUpperSetHomeomorph (α := d.Space)))

theorem Code.agrees_of_fibres {c d : Code} {v : HomotopyValues} (h : v.Agrees d.Space)
    (f : c.Space →o d.Space) (ups : List ℕ) (hu : c.upsOK ups = true)
    (entry : d.Space → ℕ × ℕ × List (ℕ × ℕ))
    (ht : ∀ a, (entry a).2.1 < c.n)
    (hm : ∀ a y, y ∈ c.maskSet (entry a).1 ↔ f y ≤ a)
    (hd : ∀ a, c.checkDismantle ups (entry a).1 (entry a).2.2 (2 ^ (entry a).2.1) = true) :
    v.Agrees c.Space :=
  h.of_sameCoordinates (Code.same_of_fibres f ups hu entry ht hm hd)

assert_standard_axioms Code.same_of_fibres
assert_standard_axioms Code.agrees_of_fibres

end TopologyByExample.FinitePoset
