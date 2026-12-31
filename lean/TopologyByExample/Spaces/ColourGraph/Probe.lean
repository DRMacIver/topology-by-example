/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanLists
public import Mathlib.Topology.UnitInterval
public import Mathlib.Analysis.Real.Cardinality

/-!
# Countably many Boolean tests on a family of real sets

A countable probe separates any countable family of distinct subsets
of the reals. Thus to prescribe the answers on such a family one need
only record a probe together with its positive traces. There are at
most continuum many such records.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open Cardinal hiding univ

/-- Countable subsets of a type. -/
abbrev Thin (X : Type) := {s : Set X // s.Countable}

/-- Probe, positive traces and a freely prescribed colour. -/
abbrev Code := unitInterval × Thin ℝ × Thin (Thin ℝ)

/-- The trace of a set on a countable probe. -/
def trace (T : Thin ℝ) (S : Set ℝ) : Thin ℝ :=
  ⟨T.val ∩ S, T.property.mono inter_subset_left⟩

open scoped Classical in
/-- The Boolean answer for a query. -/
def read (c : Code) (S : Set ℝ) : Bool :=
  decide (trace c.2.1 S ∈ c.2.2.val)

/-- The collection of possible codes has cardinality at most the continuum. -/
theorem code_small : #Code ≤ 𝔠 := by
  have hr : #ℝ ≤ 𝔠 := mk_real.le
  have hu : #unitInterval ≤ 𝔠 := (mk_set_le _).trans hr
  have ht : #(Thin ℝ) ≤ 𝔠 := CompactTraceTests.countable_sets_le hr
  have hp : #(Thin (Thin ℝ)) ≤ 𝔠 := CompactTraceTests.countable_sets_le ht
  simp only [Code, mk_prod, lift_id]
  exact (mul_le_mul' hu ((mul_le_mul' ht hp).trans_eq continuum_mul_self)).trans_eq
    continuum_mul_self

/-- A countable probe suffices to distinguish the members of a countable
family of real sets. -/
theorem separating_probe {F : Set (Set ℝ)} (h : F.Countable) :
    ∃ T : Thin ℝ, InjOn (trace T) F := by
  have aux (A B : Set ℝ) : ∃ x : ℝ, (x ∈ A ↔ x ∈ B) → A = B := by
    by_cases he : A = B
    · exact ⟨0,fun _ ↦ he⟩
    obtain ⟨x,hx⟩ := not_forall.mp (mt Set.ext he)
    exact ⟨x,fun h ↦ (hx h).elim⟩
  choose r hr using aux
  let T : Thin ℝ := ⟨⋃ A ∈ F, (r A) '' F, h.biUnion fun A _ ↦ h.image (r A)⟩
  refine ⟨T,fun A ha B hb he ↦ hr A B ?_⟩
  have hx : r A B ∈ T.val := mem_iUnion₂.mpr ⟨A,ha,B,hb,rfl⟩
  have h' : T.val ∩ A = T.val ∩ B := congrArg Subtype.val he
  simpa only [mem_inter_iff,hx,true_and] using Set.ext_iff.mp h' (r A B)

/-- Every countable prescription on a family of distinct queries is realized
with any given colour. -/
theorem code_exists {J : Type} (s : J ↪ Set ℝ) {F : Set J} (h : F.Countable)
    (b : J → Bool) (t : unitInterval) : ∃ c : Code, c.1 = t ∧ ∀ j ∈ F, read c (s j) = b j := by
  obtain ⟨T,ht⟩ := separating_probe (h.image s)
  let A : Thin (Thin ℝ) := ⟨(trace T ∘ s) '' {j ∈ F | b j = true},
    (h.mono (show {j ∈ F | b j = true} ⊆ F from fun _ h ↦ h.1)).image _⟩
  refine ⟨(t,T,A),rfl,fun j hj ↦ ?_⟩
  have he : trace T (s j) ∈ A.val ↔ b j = true := by
    constructor
    · rintro ⟨k,⟨hk,hk'⟩,hkj⟩
      exact s.injective (ht (mem_image_of_mem s hk) (mem_image_of_mem s hj) hkj) ▸ hk'
    exact fun h ↦ ⟨j,⟨hj,h⟩,rfl⟩
  simp [read, he]

end TopologyByExample.ColourGraph
