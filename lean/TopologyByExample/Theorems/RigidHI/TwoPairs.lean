/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Perturb
public import TopologyByExample.Theorems.HyperspaceDimension.Dimension

/-!
# Dimension at most one and disjoint separators

Shrink the four corners of two pairs to multiplicity two.
Choose a separator for the first pair. Every connected set in
its zero locus belongs to a single corner on the left, and so
cannot meet both sides of the other pair.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open HyperspaceDimension

variable {X : Type*} [TopologicalSpace X]

variable [CompactSpace X] [T2Space X]

theorem separate {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ u : C(X, ℝ), Sides A B u := by
  obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  let u : C(X, ℝ) := ⟨fun x ↦ 2 * f x - 1, by fun_prop⟩
  refine ⟨u, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · change 2 * f x - 1 = -1
    rw [show f x = 0 from hf hx]
    norm_num
  · change 2 * f x - 1 = 1
    rw [show f x = 1 from hg hx]
    norm_num

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] in
private theorem no_third {V : Fin 4 → Set X} {x : X} (h : {i | x ∈ V i}.ncard ≤ 2)
    (hx : x ∈ V 0) (hy : x ∈ V 1) : x ∉ V 2 ∪ V 3 := by
  rintro (hz | hz)
  · have hs : ({0, 1, 2} : Set (Fin 4)) ⊆ {i | x ∈ V i} := by
      rintro i (rfl | rfl | rfl)
      · exact hx
      · exact hy
      · exact hz
    have := (ncard_le_ncard hs (toFinite _)).trans h
    simp at this
  · have hs : ({0, 1, 3} : Set (Fin 4)) ⊆ {i | x ∈ V i} := by
      rintro i (rfl | rfl | rfl)
      · exact hx
      · exact hy
      · exact hz
    have := (ncard_le_ncard hs (toFinite _)).trans h
    simp at this

theorem pairs (h : CoveringDimLe X 1) : PairSeparation X := by
  intro A B C D ha hb hc hd hab hcd
  let U : Fin 4 → Set X := ![Bᶜ ∩ Dᶜ, Bᶜ ∩ Cᶜ, Aᶜ ∩ Dᶜ, Aᶜ ∩ Cᶜ]
  have ho (i) : IsOpen (U i) := by
    fin_cases i
    · exact hb.isOpen_compl.inter hd.isOpen_compl
    · exact hb.isOpen_compl.inter hc.isOpen_compl
    · exact ha.isOpen_compl.inter hd.isOpen_compl
    · exact ha.isOpen_compl.inter hc.isOpen_compl
  have hu : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    rcases not_and_or.mp (show ¬(x ∈ B ∧ x ∈ A) from
      fun e ↦ disjoint_left.mp hab e.2 e.1) with h₁ | h₁ <;>
      rcases not_and_or.mp (show ¬(x ∈ D ∧ x ∈ C) from
        fun e ↦ disjoint_left.mp hcd e.2 e.1) with h₂ | h₂
    · exact ⟨0, h₁, h₂⟩
    · exact ⟨1, h₁, h₂⟩
    · exact ⟨2, h₁, h₂⟩
    · exact ⟨3, h₁, h₂⟩
  obtain ⟨V, hv, hr, he, hn⟩ := h 4 U ho hu
  let L := V 0 ∪ V 1
  let R := V 2 ∪ V 3
  have hs : Disjoint Rᶜ Lᶜ := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V i by rw [he]; trivial)
    fin_cases i
    · exact hy (.inl hi)
    · exact hy (.inr hi)
    · exact hx (.inl hi)
    · exact hx (.inr hi)
  obtain ⟨u, h₀, h₁⟩ := separate ((hv 2).union (hv 3)).isClosed_compl
    ((hv 0).union (hv 1)).isClosed_compl hs
  have ef : Safe C D (u ⁻¹' {0}) := by
    rintro K hk _ ⟨_, hp⟩ ⟨x, hx, hxc⟩ ⟨y, hy, hyd⟩
    have hl : K ⊆ V 0 ∪ V 1 := by
      intro z hz
      exact by_contra fun e ↦ one_ne_zero ((h₁ z e).symm.trans (hk hz))
    have hx' : x ∈ V 0 := (hl hx).resolve_right fun e ↦ (hr 1 e).2 hxc
    have hy' : y ∈ V 1 := (hl hy).resolve_left fun e ↦ (hr 0 e).2 hyd
    obtain ⟨z, hz, hz₀, hz₁⟩ := hp _ _ (hv 0) (hv 1) hl ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
    exact neg_ne_zero.mpr one_ne_zero ((h₀ z (no_third (hn z) hz₀ hz₁)).symm.trans (hk hz))
  obtain ⟨v, hv', hv₀⟩ := ef.separator hc hd hcd (isClosed_singleton.preimage u.continuous)
  refine ⟨u, v, ⟨?_, ?_⟩, hv', fun _ hx ↦ hv₀ _ hx⟩
  · intro x hx
    exact h₀ _ fun e ↦ e.elim (fun h ↦ (hr 2 h).1 hx) (fun h ↦ (hr 3 h).1 hx)
  · intro x hx
    exact h₁ _ fun e ↦ e.elim (fun h ↦ (hr 0 h).1 hx) (fun h ↦ (hr 1 h).1 hx)

theorem avoids_iff : AvoidsZero X ↔ CoveringDimLe X 1 :=
  ⟨AvoidsZero.dimension, fun h ↦ (pairs h).avoidsZero⟩

end TopologyByExample.RigidHI
