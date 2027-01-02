/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Strict
public import TopologyByExample.Theorems.AlphaCp.Measure
public import TopologyByExample.Theorems.AlphaHitting
import TopologyByExample.Theorems.UniversalSpaces
import all TopologyByExample.Axioms.CichonDiagram

/-!
# All six profiles with the same number of labels

Under CH each monotone pattern of the five tests occurs on a set of
continuum many paths. The Laver principles identify all five tests,
so that only simultaneous truth and simultaneous failure can occur.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open SelectionPrinciples PointwiseFunctionSpace Ellentuck PsiPartitions
open CardinalCharacteristics SetTheory

variable {T : Set Bits}

/-- A Sierpiński set supplies uncountably many labels at the very
top of the chain. -/
theorem large_qn (h : ExistsSierpinskiSet) :
    ∃ T : Set Bits, aleph 1 ≤ #T ∧ QN T := by
  obtain ⟨S, hs⟩ := h
  have hq := qn_of_sierpinski hs
  have := hq.weak.stronglyZero
  have : ZeroDimensionalSpace S := zeroDimensional_of_completelyRegular_strong
  obtain ⟨f, hf⟩ := UniversalSpaces.exists_isEmbedding_cantorSet (X := S)
  refine ⟨range f, ?_, hq.image hf.continuous.rangeFactorization rangeFactorization_surjective⟩
  rw [mk_range_eq f hf.injective, aleph_one_le_iff]
  exact lt_of_not_ge fun hn ↦ hs.1 (Set.countable_coe_iff.mp (mk_le_aleph0_iff.mp hn))

private theorem size (h : continuum.{0} = aleph 1) (ht : aleph 1 ≤ #T) : #T = continuum := by
  have he : #Bits = continuum := by
    change #(ℕ → Bool) = continuum
    simp
  exact le_antisymm ((mk_set_le T).trans_eq he) (h.trans_le ht)

private theorem size_of_not_qn (h : continuum.{0} = aleph 1) (ht : ¬QN T) : #T = continuum :=
  size h (aleph_one_le_boundingNumber.trans (le_of_not_gt fun hs ↦
    ht (one_iff_qn_labels.mp (one_of_small hs))))

/-- Exact classification, with a fixed label cardinal, of the two
branch properties and the three intermediate selection tests. -/
theorem spectrum (h : continuum.{0} = aleph 1) (P Q R S U : Prop) :
    (∃ T : Set Bits, #T = continuum ∧
      (QN T ↔ P) ∧ (SOne (gammaCovers T) (gammaCovers T) ↔ Q) ∧
      (wQN T ↔ R) ∧ (ImageTwo T ↔ S) ∧ (Space .two (branches T).compactum ↔ U)) ↔
      (P → Q) ∧ (Q → R) ∧ (R → S) ∧ (S → U) := by
  constructor
  · rintro ⟨T, -, hp, hq, hr, hs, hu⟩
    rw [← hp, ← hq, ← hr, ← hs, ← hu]
    exact chain T
  rintro ⟨hp, hq, hr, hs⟩
  by_cases a : P
  · obtain ⟨T, ht, h₁⟩ := large_qn (existsSierpinskiSet_of_ch h)
    obtain ⟨p, q, r, s⟩ := chain T
    exact ⟨T, size h ht, iff_of_true h₁ a, iff_of_true (p h₁) (hp a),
      iff_of_true (q (p h₁)) (hq (hp a)), iff_of_true (r (q (p h₁))) (hr (hq (hp a))),
      iff_of_true (s (r (q (p h₁)))) (hs (hr (hq (hp a))))⟩
  by_cases b : Q
  · obtain ⟨T, hT, hn⟩ := hereditary_single_not_qn h
    have h₂ := hT T Subset.rfl
    obtain ⟨-, q, r, s⟩ := chain T
    exact ⟨T, size_of_not_qn h hn, iff_of_false hn a, iff_of_true h₂ b,
      iff_of_true (q h₂) (hq b), iff_of_true (r (q h₂)) (hr (hq b)),
      iff_of_true (s (r (q h₂))) (hs (hr (hq b)))⟩
  by_cases c : R
  · obtain ⟨T, h₃, hn⟩ := wqn_not_single h
    obtain ⟨p, -, r, s⟩ := chain T
    exact ⟨T, size_of_not_qn h (mt p hn), iff_of_false (mt p hn) a, iff_of_false hn b,
      iff_of_true h₃ c, iff_of_true (r h₃) (hr c), iff_of_true (s (r h₃)) (hs (hr c))⟩
  by_cases d : S
  · obtain ⟨T, hT, hn⟩ := hereditary_imageTwo_not_wqn h
    have h₄ := hT T Subset.rfl
    obtain ⟨p, q, -, s⟩ := chain T
    have hn' := mt p (mt q hn)
    exact ⟨T, size_of_not_qn h hn', iff_of_false hn' a, iff_of_false (mt q hn) b,
      iff_of_false hn c, iff_of_true h₄ d, iff_of_true (s h₄) (hs d)⟩
  by_cases e : U
  · have hb := le_antisymm (boundingNumber_le_continuum.trans_eq h) aleph_one_le_boundingNumber
    obtain ⟨T, -, h₅, hn, -⟩ := two_not_imageTwo hb
    obtain ⟨p, q, r, -⟩ := chain T
    have hn' := mt q (mt r hn)
    exact ⟨T, size_of_not_qn h (mt p hn'), iff_of_false (mt p hn') a, iff_of_false hn' b,
      iff_of_false (mt r hn) c, iff_of_false hn d, iff_of_true h₅ e⟩
  obtain ⟨T, -, -, -, -, hn⟩ := pseudonormal_third
  obtain ⟨p, q, r, s⟩ := chain T
  have hn' := mt q (mt r (mt s hn))
  exact ⟨T, size_of_not_qn h (mt p hn'), iff_of_false (mt p hn') a, iff_of_false hn' b,
    iff_of_false (mt r (mt s hn)) c, iff_of_false (mt s hn) d, iff_of_false hn e⟩

/-- A simultaneous collapse in the opposite direction. -/
theorem laver (h : LaverPrinciples) (T : Set Bits) :
    List.TFAE [QN T, SOne (gammaCovers T) (gammaCovers T), wQN T, ImageTwo T,
      Space .two (branches T).compactum] := by
  obtain ⟨p, q, r, s⟩ := chain T
  tfae_have 1 → 2 := p
  tfae_have 2 → 3 := q
  tfae_have 3 → 4 := r
  tfae_have 4 → 5 := s
  tfae_have 5 → 1 := fun h₂ ↦ one_iff_qn_labels.mp (one_of_two_of_laver h h₂)
  tfae_finish

end TopologyByExample.Alpha.Branch
