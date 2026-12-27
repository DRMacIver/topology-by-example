/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Choices
public import TopologyByExample.Theorems.FibreInterpolation.Step
public import TopologyByExample.Theorems.FibreInterpolation.Pieces

/-!
# Gluing narrow relations over a closed chain of pieces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X B : Type*} [MetricSpace X] [MetricSpace B] [CompactSpace X] [ConnectedSpace X]
  {d e : Projection X B} {H R : Set (X × X)} {ε : ℝ}

/-- Choose an ordered cover, with one local relation on each piece and a common
transition over each adjacent intersection. -/
theorem choose_chain [CompactSpace B] (hH : Prescribed d e H) (hp : H ⊆ R)
    (hf : FineChains X)
    (hr : IsOpen R) (ha : ∀ b, Admits (d.part b) (e.part b) R) (hε : 0 < ε) :
    ∃ (A : ℕ → Set B) (m : ℕ) (T : ℕ → Set (X × X)),
      (∀ i, IsClosed (A i)) ∧ (∀ b, ∃ i ≤ m, b ∈ A i) ∧
      (∀ i j, i + 1 < j → Disjoint (A i) (A j)) ∧
      (∀ i, Thin H R ε (T i)) ∧ (∀ i, ∀ b ∈ A i, Admits (d.part b) (e.part b) (T i)) ∧
      ∀ i, ∃ W O, IsOpen W ∧ IsOpen O ∧ A i ∩ A (i + 1) ⊆ W ∧
        ∀ b ∈ W, Switchable (d.part b) (e.part b) O (T i) (T (i + 1)) := by
  have : Nonempty B := Nonempty.map d.q inferInstance
  obtain ⟨s, V, T, ht⟩ := finite_choices hH hp hr ha hε
  choose j U ho hu hs hh using ht.prepare
  obtain ⟨A, m, hc, ha, hd, hsub⟩ := d.closed_chain hf U ho hu
  choose b hb using hsub
  have hv (i) : A i ⊆ V (j (b i)) := (hb i).trans (hs _)
  refine ⟨A, m, fun i ↦ T (j (b i)), hc, ha, hd, fun i ↦ ht.thin _,
    fun i _ hx ↦ ht.valid _ _ (hv i hx), fun i ↦ ?_⟩
  rcases (A i ∩ A (i + 1)).eq_empty_or_nonempty with e | ⟨x, hx, hx'⟩
  · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, e.le, fun _ h ↦ h.elim⟩
  obtain ⟨O, hO, hsw⟩ := hh (b i) (j (b i)) (j (b (i + 1)))
    ⟨x, hb i hx, hv i hx, hv _ hx'⟩
  exact ⟨U (b i), O, ho _, hO, fun _ h ↦ hb i h.1, hsw⟩

/-- Refine on all fibres, with a prescribed bound on vertical width. -/
theorem narrow_refinement [CompactSpace B] (hH : Prescribed d e H) (hp : H ⊆ R)
    (hf : FineChains X)
    (hr : IsOpen R) (ha : ∀ b, Admits (d.part b) (e.part b) R) (hε : 0 < ε) :
    ∃ U, Thin H R ε U ∧ ∀ b, Admits (d.part b) (e.part b) U := by
  obtain ⟨A, m, T, hc, ha, hd, ht, hv, hs⟩ := choose_chain hH hp hf hr ha hε
  let P (i : ℕ) := ⋃ j ≤ i, A j
  have extend (i : ℕ) : ∃ U, Thin H R ε U ∧ (∀ b ∈ P i, Admits (d.part b) (e.part b) U) ∧
      Ahead d U (T i) (A (i + 1)) := by
    induction i with
    | zero =>
      have he : P 0 = A 0 := by simp [P]
      rw [he]
      exact ⟨T 0, ht 0, hv 0, univ, isOpen_univ, subset_univ _, fun _ _ _ _ _ h ↦ h⟩
    | succ i ih =>
      obtain ⟨U, hu, hv', hf'⟩ := ih
      have he : P (i + 1) = P i ∪ A (i + 1) := by
        ext b
        constructor
        · intro h
          obtain ⟨j, hj, hb⟩ := mem_iUnion₂.mp h
          rcases hj.eq_or_lt with rfl | hlt
          · exact Or.inr hb
          · exact Or.inl (mem_iUnion₂.mpr ⟨j, Nat.le_of_lt_succ hlt, hb⟩)
        · rintro (h | h)
          · obtain ⟨j, hj, hb⟩ := mem_iUnion₂.mp h
            exact mem_iUnion₂.mpr ⟨j, by omega, hb⟩
          · exact mem_iUnion₂.mpr ⟨_, le_rfl, h⟩
      have hp : IsClosed (P i) := (finite_le_nat i).isClosed_biUnion fun j _ ↦ hc j
      have hdis : Disjoint (P i) (A (i + 2)) := by
        refine disjoint_left.mpr fun b hb hb' ↦ ?_
        obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hb
        exact disjoint_left.mp (hd j (i + 2) (by omega)) hx hb'
      rw [he]
      refine extend_one hp (hc _) (hc _) hdis hu hv' hf' (ht _) (hv _) ?_
      obtain ⟨W, O, hw, ho, hsub, hsw⟩ := hs i
      refine ⟨W, O, hw, ho, ?_, hsw⟩
      rintro b ⟨hb, hb'⟩
      obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hb
      rcases hj.eq_or_lt with rfl | hlt
      · exact hsub ⟨hx, hb'⟩
      · exact (disjoint_left.mp (hd j (i + 1) (by omega)) hx hb').elim
  obtain ⟨U, hu, hv', -⟩ := extend m
  refine ⟨U, hu, fun b ↦ hv' b ?_⟩
  obtain ⟨i, hi, hb⟩ := ha b
  exact mem_iUnion₂.mpr ⟨i, hi, hb⟩

end TopologyByExample.FibreInterpolation
