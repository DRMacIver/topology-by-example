/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Space
public import TopologyByExample.Theorems.Transversal.Paths.Intersection
import TopologyByExample.Theorems.Transversal.Coordinates
import all TopologyByExample.Theorems.Transversal.Paths.Basic
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.TinyBundle002

/-!
# The full index set detects every obstruction on one grid

Interleave each coordinate's code with the same word. The
exceptional tests seen by this diagonal reconstruct exactly the
pair of tests for the product of the two path spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

namespace Model

variable {I : Type} (M : Model I)

/-- The copy at coordinate `i`. -/
def branch (i : I) (x : D) : M.X := strand (M.b i) x

/-- The diagonal testing all the coordinates. -/
def diag (x : D) (i : I) := M.branch i x

private theorem along {A : Set D} :
    (∀ i, M.Good (M.branch i '' A)) ↔
      ∀ z, ∃ n, ∀ d ∈ A, d ∈ cone z n → ∃ i, code M.even i = z ∧ d.2 ≤ M.even i d.1.1 := by
  constructor
  · intro h z
    obtain ⟨n, hn⟩ := h (M.a z) (M.target z)
    refine ⟨n, fun d hd he ↦ (M.accepts_target z (M.branch (M.a z) d)).mp ?_⟩
    exact hn _ (mem_image_of_mem _ hd) (cone_anti _ (by omega : n ≤ 2 * n)
      ((strand_cone (M.b (M.a z)) z d n).mpr he))
  intro h j w
  by_cases hw : w ∈ M.safe
  · exact ⟨0, fun d _ _ ↦ M.accepts_safe hw d⟩
  obtain ⟨z, rfl⟩ := not_not.mp hw
  by_cases hj : j = M.a z
  · subst j
    obtain ⟨n, hn⟩ := h z
    refine ⟨2 * n, ?_⟩
    rintro _ ⟨d, hd, rfl⟩ he
    exact (M.accepts_target _ _).mpr (hn d hd ((strand_cone _ _ _ _).mp he))
  obtain ⟨n, hn⟩ := strand_avoids (M.b.injective.ne hj) z
  refine ⟨n, ?_⟩
  rintro _ ⟨d, -, rfl⟩ he
  exact (hn d he).elim

/-- On the diagonal the exceptional paths implement exactly both
conditions of the grid obstruction. -/
theorem diagonal_converges (A : Set D) :
    Converges (fun _ : I ↦ M.apex) (M.diag '' A) ↔ Confined A ∧ Bounded M.even A := by
  refine (converges_coordinates (fun _ : I ↦ M.apex) (e := M.branch)
    (fun j ↦ strand_injective (M.b j)) A).trans ?_
  refine (forall_congr' (fun _ ↦ M.converges_iff)).trans (M.along.trans ?_)
  constructor
  · intro h
    have avoid (z) (hz : z ∉ range (code M.even)) : ∃ n, Disjoint A (cone z n) := by
      obtain ⟨n, hn⟩ := h z
      refine ⟨n, disjoint_left.mpr fun d hd he ↦ ?_⟩
      obtain ⟨i, hi, -⟩ := hn d hd he
      exact hz ⟨i, hi⟩
    refine ⟨fun z hz ↦ avoid z ?_, fun z hz ↦ avoid z (fun hu ↦ hz (.inr hu)), fun i ↦ ?_⟩
    · rintro ⟨i, rfl⟩
      exact M.scale_even.infinite i hz
    obtain ⟨n, hn⟩ := h (code M.even i)
    refine ⟨n, fun d hd he ↦ ?_⟩
    obtain ⟨j, hj, hle⟩ := hn d hd he
    exact M.scale_even.injective hj ▸ hle
  rintro ⟨hc, hb, ht⟩ z
  by_cases hz : z ∈ range (code M.even)
  · obtain ⟨i, rfl⟩ := hz
    obtain ⟨n, hn⟩ := ht i
    exact ⟨n, fun d hd he ↦ ⟨i, rfl, hn d hd he⟩⟩
  have hav : ∃ n, Disjoint A (cone z n) := by
    by_cases hf : z ∈ ScaleSets.finiteSupport
    · exact hc z hf
    exact hb z (fun h ↦ h.elim hf hz)
  obtain ⟨n, hn⟩ := hav
  exact ⟨n, fun _ hd he ↦ (disjoint_left.mp hn hd he).elim⟩

theorem not_partial_at : ¬PartialAt (fun _ : I ↦ M.apex) :=
  Paths.obstruction M.scale_even (p := M.diag)
    (fun _ _ h ↦ strand_injective _ (congrFun h (M.a (fun _ ↦ false)))) M.diagonal_converges

/-- One forbidden path at the original point already defeats α₄. -/
theorem not_four : ¬Space .four M.X := by
  intro h
  let z : Path := fun _ ↦ false
  have hz : z ∈ ScaleSets.finiteSupport := by simp [ScaleSets.finiteSupport, ScaleSets.support, z]
  let s (n) : Set M.X := fibre (word (M.target z) n)
  obtain ⟨A, -, -, -, ha, hh⟩ := h.out M.apex s (fun n ↦ ⟨to_countable _,
    fibre_infinite _, M.converges_iff.mpr (M.good_fibre _)⟩) (by simp)
  obtain ⟨l, hl⟩ := M.converges_iff.mp ha (M.target z)
  obtain ⟨n, hy, hn⟩ := (show {n | (s n ∩ A).Nonempty}.Infinite from hh).exists_gt l
  obtain ⟨⟨q, m⟩, he : q = word (M.target z) n, hx⟩ := hy
  subst q
  obtain ⟨i, hi, -⟩ := (M.accepts_target _ _).mp (hl _ hx (word_mem _ l n m hn.le))
  exact M.scale_even.infinite i (hi ▸ hz)

end Model

end TopologyByExample.Alpha.Transversal.UncountableCutoff
