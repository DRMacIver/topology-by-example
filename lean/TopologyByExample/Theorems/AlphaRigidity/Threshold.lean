/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Markers
public import TopologyByExample.Theorems.AlphaRigidity.Growth
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Theorems.AlphaThreeBounds

/-!
# Two sharp bounds for open maps onto an ordinary convergent sequence

In ZFC prescribe arbitrary positive finite fibre sizes over the isolated
points. If they tend to infinity there is a separable compact Hausdorff
strongly Fréchet space in the third α-gap over this sequence. The limit
fibre is exactly the first derivative, has α₁ and has both size and
pseudocharacter 𝔟. There are sections through all its points.

Nondivergent sizes force α₁ on the whole space. So does reducing the
pseudocharacter of the non-isolated part of the limit fibre below 𝔟.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Cardinals CardinalCharacteristics PsiPartitions Ellentuck

private theorem exact_psi {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hc : #(cbDerivedSet (univ : Set X)) = boundingNumber) (hn : ¬Space .two X) :
    pseudocharacter ↥(cbDerivedSet (univ : Set X)) = boundingNumber := by
  apply le_antisymm
  · apply (pseudocharacter_le_card _).trans
    exact max_le aleph0_lt_boundingNumber.le hc.le
  exact le_of_not_gt fun hp ↦ hn (one_two (one_of_derived_psi (by simpa using hp)))

/-- The ordinary sizes can diverge as slowly as desired. Even an open
projection admitting sections through every point of its unique infinite
fibre can have α₁ on every fibre and only α₃ on the whole compact space.
The pseudocharacter and size of the infinite fibre attain the lower bound. -/
theorem sharp_open_sequence (r : ℕ → ℕ) :
    Tendsto r atTop atTop ↔
      ∃ (X : Type) (_ : TopologicalSpace X) (g : X → OnePoint ℕ),
        CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧ HereditarilyRealcompactSpace X ∧
        (∃ z, cbDerivedSetIter 2 (univ : Set X) = {z}) ∧
        StronglyFrechetUrysohn X ∧ Space .three X ∧ ¬Space .two X ∧
        Continuous g ∧ IsOpenMap g ∧ Surjective g ∧
        (∀ n, Nonempty (Fin (r n + 1) ≃ ↥(g ⁻¹' {↑n}))) ∧
        (∀ y, Space .one ↥(g ⁻¹' {y})) ∧
        g ⁻¹' {∞} = cbDerivedSet univ ∧
        #(cbDerivedSet (univ : Set X)) = boundingNumber ∧
        pseudocharacter ↥(cbDerivedSet (univ : Set X)) = boundingNumber ∧
        ∀ z, g z = ∞ → ∃ s : OnePoint ℕ → X, Continuous s ∧ RightInverse s g ∧ s ∞ = z := by
  constructor
  · intro hr
    obtain ⟨f, -, -, hu⟩ := exists_bounding_scale
    obtain ⟨e⟩ : Nonempty (BoundingIndex ↪ (univ : Set Bits)) :=
      cardinal_boundingIndex.le.trans
        (boundingNumber_le_continuum.trans_eq cardinality_fullTree.symm)
    have : Infinite BoundingIndex := aleph0_le_mk_iff.mp
      (aleph0_lt_boundingNumber.le.trans_eq cardinal_boundingIndex.symm)
    let A := PrefixIntervals.family e f (r := fun _ ↦ 0) Nat.zero_le
    let p := Copies.weighted r
    obtain ⟨q, hsec⟩ := PrefixIntervals.exists_sections e f hr
    let B := q.expand A
    let g := p.toSequence B
    have hsize (n) : Nonempty (Fin (r n + 1) ≃ ↥(g ⁻¹' {↑n})) :=
      ⟨(Copies.slots r n).some.trans (p.blocks_equiv B n).some⟩
    have hsurj : Surjective g := by
      intro y
      cases y using OnePoint.rec with
      | infty => exact ⟨∞, rfl⟩
      | coe n => exact ⟨((hsize n).some 0).val, ((hsize n).some 0).property⟩
    have hopen : IsOpenMap g := by
      apply openMap_of_sections _ hsec
      intro y hy
      apply (OnePoint.isOpen_iff_of_notMem _).mpr (isOpen_discrete _)
      exact Ne.symm hy
    obtain ⟨hc, hT, hs, hR, -, hF, h3⟩ := profile_of_injection B
      (PrefixIntervals.expanded_injection e f q (r := fun _ ↦ 0) Nat.zero_le)
    have hn : ¬Space .two B.compactum := fun h ↦
      PrefixIntervals.not_two e f (r := fun _ ↦ 0) Nat.zero_le hu ⟨0, by simp⟩ (q.descend A h)
    have hcard := B.first_cardinality.trans cardinal_boundingIndex
    refine ⟨B.compactum, _, g, hc, hT, hs, hR, ⟨∞, B.second_derivative⟩,
      hF, h3, hn, p.continuous_toSequence B, hopen, hsurj, hsize, ?_, p.toSequence_infty B,
      hcard, exact_psi hcard hn, hsec⟩
    intro y
    cases y using OnePoint.rec with
    | infty =>
      rw [show g ⁻¹' {∞} = B.collapse ⁻¹' {∞} from
        (p.toSequence_infty B).trans B.collapse_infty.symm]
      exact B.one_on_collapse ∞
    | coe n =>
      have hfin : (g ⁻¹' {↑n}).Finite := Finite.of_equiv _ (hsize n).some
      exact one_of_compact_small_derived hfin.isCompact
        (small_of_countable (hfin.countable.mono inter_subset_left))
  rintro ⟨X, t, g, hc, hT, -, -, -, -, -, hn, hf, ho, -, hs, -⟩
  exact by_contra fun hr ↦ hn (one_two (one_of_nondivergent hf ho hs hr))

end TopologyByExample.Alpha
