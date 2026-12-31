/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Order.Compact

/-!
# Covering the part of an interval away from a closed set

For a closed set containing the endpoints, the points outside any
neighbourhood are covered by finitely many complementary intervals.
The endpoints of each gap belong to the closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.FixedPointIndex.Surface

/-- Endpoint pairs bounding open intervals complementary to a subset of the line. -/
def gaps (C : Set ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ C ∧ p.2 ∈ C ∧ p.1 < p.2 ∧ Disjoint C (Ioo p.1 p.2)}

/-- What remains of a closed interval after removing a family of open intervals. -/
def remainder (a b : ℝ) (F : Set (ℝ × ℝ)) := Icc a b \ ⋃ p ∈ F, Ioo p.1 p.2

variable {a b : ℝ} {C V : Set ℝ}

theorem compact_remainder (a b : ℝ) (F : Set (ℝ × ℝ)) : IsCompact (remainder a b F) :=
  isCompact_Icc.inter_right
    (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo).isClosed_compl

theorem remainder_step (a b : ℝ) (F : Set (ℝ × ℝ)) (p : ℝ × ℝ) :
    remainder a b F ⊆ remainder a b (insert p F) ∪ Icc p.1 p.2 := by
  intro x hx
  by_cases h : x ∈ Ioo p.1 p.2
  · exact Or.inr (Ioo_subset_Icc_self h)
  refine Or.inl ⟨hx.1, ?_⟩
  intro he
  obtain ⟨q, hq, h'⟩ := mem_iUnion₂.mp he
  rcases mem_insert_iff.mp hq with rfl | hq
  · exact h h'
  exact hx.2 (mem_biUnion hq h')

theorem finite_gaps (hc : IsCompact C) (ha : a ∈ C) (hb : b ∈ C)
    (ho : IsOpen V) (hv : C ⊆ V) :
    ∃ F ⊆ gaps C, F.Finite ∧ remainder a b F ⊆ V := by
  have h : Icc a b ∩ Vᶜ ⊆ ⋃ p ∈ gaps C, Ioo p.1 p.2 := by
    rintro x ⟨⟨hx, hx'⟩, hn⟩
    have hn' : x ∉ C := fun e ↦ hn (hv e)
    obtain ⟨u, ⟨hu, hu'⟩, hmax⟩ :=
      (hc.inter_right (isClosed_Iic (a := x))).exists_isGreatest ⟨a, ha, hx⟩
    obtain ⟨v, ⟨hv, hv'⟩, hmin⟩ :=
      (hc.inter_right (isClosed_Ici (a := x))).exists_isLeast ⟨b, hb, hx'⟩
    have hu₀ : u < x := lt_of_le_of_ne hu' fun he ↦ hn' (he ▸ hu)
    have hv₀ : x < v := lt_of_le_of_ne hv' fun he ↦ hn' (he.symm ▸ hv)
    refine mem_iUnion₂.mpr ⟨(u, v), ⟨hu, hv, hu₀.trans hv₀, ?_⟩, hu₀, hv₀⟩
    refine disjoint_left.mpr ?_
    intro t ht ht'
    rcases le_total t x with htx | hxt
    · exact ht'.1.not_ge (hmax ⟨ht, htx⟩)
    exact ht'.2.not_ge (hmin ⟨ht, hxt⟩)
  obtain ⟨F, hs, hf, hF⟩ :=
    (isCompact_Icc.inter_right ho.isClosed_compl).elim_finite_subcover_image
      (fun _ _ ↦ isOpen_Ioo) h
  exact ⟨F, hs, hf, fun x hx ↦ by_contra fun hn ↦ hx.2 (hF ⟨hx.1, hn⟩)⟩

end TopologyByExample.FixedPointIndex.Surface
