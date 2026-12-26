/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.CpInterpolation

/-!
# Finite supports from a closure-preserving open local base

Choose a base neighbourhood of zero inside each prescribed one-coordinate
half-space. For any f, the union of the chosen neighbourhoods whose
half-spaces f strictly exceeds has closure missing f. A finite set F of
coordinates witnesses this. For each of those neighbourhoods, its basic
support and F therefore share a coordinate on which f is nonzero, by
finite interpolation.

The lemma `finite_test` follows `cp_cyl` in Deklan Webster's solution of TBE-OP-0831.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpJapanese

variable {X I : Type} [TopologicalSpace X]

private theorem finite_test (f : CpSpace X) (U : Set (CpSpace X)) (ho : IsOpen U)
    (hf : f ∈ U) :
    ∃ F : Finset X, ∀ g : CpSpace X, (∀ x ∈ F, g.val x = f.val x) → g ∈ U := by
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨F, T, ht, hF⟩ := isOpen_pi_iff.mp hv f.val hf
  refine ⟨F, fun g hg ↦ hF fun x hx ↦ ?_⟩
  rw [hg x hx]
  exact (ht x hx).2

/-- A finite set of nonzero coordinates detects all strictly exceeded tests
by meeting their prescribed finite supports. -/
public theorem supports [T35Space X] (h : QagtPartQ2.IsJapaneseSpace (CpSpace X))
    (p : I → X) (t : I → ℝ) (ht : ∀ i, 0 < t i) :
    ∃ S : I → Finset X, ∀ f : CpSpace X, ∃ F : Finset X,
      ∀ i, t i < f.val (p i) → ∃ y ∈ F, y ∈ S i ∧ f.val y ≠ 0 := by
  classical
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  obtain ⟨K, B, hc, hb, hh⟩ := h z
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  have ev (i : I) : Continuous (fun f : CpSpace X ↦ f.val (p i)) :=
    (continuous_apply _).comp hi.continuous
  choose k hk using fun i ↦ hh _ (isOpen_lt (ev i) (continuous_const (y := t i))) (ht i)
  choose S hS using fun i ↦ finite_test z _ (hb (k i)).1 (hb (k i)).2
  refine ⟨S, fun f ↦ ?_⟩
  let J := k '' {i | t i < f.val (p i)}
  have hu : f ∈ (closure (⋃ j ∈ J, B j))ᶜ := by
    rw [hc J]
    intro hm
    obtain ⟨j, ⟨i, hi, rfl⟩, hj⟩ := mem_iUnion₂.mp hm
    exact (show t i < f.val (p i) from hi).not_ge
      (closure_minimal (fun g hg ↦ (show g.val (p i) < t i from hk i hg).le)
        (isClosed_le (ev i) continuous_const) hj)
  obtain ⟨F, hF⟩ := finite_test f _ isClosed_closure.isOpen_compl hu
  refine ⟨F, fun i hgt ↦ ?_⟩
  by_contra bad
  let v (x : X) := if x ∈ F then f.val x else 0
  obtain ⟨w, hw⟩ := PointwiseFunctionSpace.exists_interpolant
    (F.finite_toSet.union (S i).finite_toSet) v
  let g : CpSpace X := ⟨w.toFun, w.toContinuousMap.continuous⟩
  have mg : g ∈ B (k i) := by
    refine hS i g fun x hx ↦ (hw x (Or.inr hx)).trans ?_
    change v x = 0
    by_cases h : x ∈ F
    · exact (ite_eq_left h).trans (by_contra fun hn ↦ bad ⟨x, h, hx, hn⟩)
    exact ite_eq_right h
  exact hF g (fun x hx ↦ (hw x (Or.inl hx)).trans (ite_eq_left hx))
    (subset_closure (mem_iUnion₂.mpr ⟨k i, ⟨i, hgt, rfl⟩, mg⟩))

end TopologyByExample.OpenProblems.Resolved.CpJapanese
