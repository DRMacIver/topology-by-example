/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailAlternating

/-!
# A locally constant two-colouring at cofinality ω₁

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

namespace Alternating

variable {I : Type} [LinearOrder I] (e : Alternating I)

/-- All cuts through the given stage and the endpoint. -/
def through (i : OmegaOne) : Set (WithTop I) :=
  insert ⊤ (((fun j ↦ (e.a j : WithTop I)) '' Iic i) ∪
    (fun j ↦ (e.b j : WithTop I)) '' Iic i)

theorem countable_through (i : OmegaOne) : (e.through i).Countable := by
  have hc := OmegaOne.countable_Iic i
  exact ((hc.image _).union (hc.image _)).insert _

theorem second_mem (i : OmegaOne) : (e.b i : WithTop I) ∈ e.through i :=
  Or.inr (Or.inr (mem_image_of_mem _ self_mem_Iic))

theorem transfer {i : OmegaOne} {x y : Space I} (h : Agree x.val y.val (e.through i))
    (hi : (e.b i : WithTop I) ∈ x.val) (hx : x ∈ e.paint) : y ∈ e.paint := by
  obtain ⟨ht, j, hj, hn⟩ := hx
  have hji : j ≤ i := le_of_not_gt fun hij ↦ hn i hij hi
  refine ⟨(h _ (Or.inl rfl)).mp ht, j, ?_, fun k hk hky ↦ ?_⟩
  · exact (h _ (Or.inr (Or.inl (mem_image_of_mem _ (mem_Iic.mpr hji))))).mp hj
  exact hn k hk ((h _ (Or.inr (Or.inr
    (mem_image_of_mem _ (mem_Iic.mpr (hk.le.trans hji)))))).mpr hky)

theorem neighbourhood [Nonempty I] (x : Space I) :
    ∃ K : Set (WithTop I), K.Countable ∧ ∀ y ∈ box x K, (y ∈ e.paint ↔ x ∈ e.paint) := by
  by_cases h : ⊤ ∈ x.val
  · obtain ⟨c, hc⟩ := settled x
    obtain ⟨i, hi⟩ := e.cofinal c
    have hb := (hc (e.b i) (hi.trans (e.same i).le)).mpr h
    refine ⟨_, e.countable_through i, fun y (hy : Agree _ _ _) ↦ ?_⟩
    exact ⟨e.transfer hy ((hy _ (e.second_mem i)).mpr hb), e.transfer hy.symm hb⟩
  refine ⟨_, countable_singleton ⊤, fun y hy ↦ ?_⟩
  exact iff_of_false (fun hn ↦ h ((hy _ rfl).mp hn.1)) (fun hn ↦ h hn.1)

open Classical in
/-- The real indicator of the first colour. -/
def colour (x : Space I) : ℝ := if x ∈ e.paint then 1 else 0

theorem continuous_colour [Nonempty I] : Continuous e.colour := by
  apply continuous_def.mpr
  intro U _
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨K, hk, he⟩ := e.neighbourhood x
  refine ⟨K, hk, fun y hy ↦ ?_⟩
  change e.colour y ∈ U
  have hh : e.colour y = e.colour x := by
    by_cases h : x ∈ e.paint
    · simp [colour, h, (he y hy).mpr h]
    simp [colour, h, mt (he y hy).mp h]
  rw [hh]
  exact hx

end Alternating

end TopologyByExample.OrdinalTail
