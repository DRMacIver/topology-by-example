/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Space
public import TopologyByExample.Theorems.Transversal.Product.AllRows
import all TopologyByExample.Theorems.Transversal.FiniteCutoffs.Full
import all TopologyByExample.Theorems.Transversal.Paths.Full
import all TopologyByExample.Theorems.Transversal.Paths.Basic
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Full selection with the uncountable family of exceptions

The exceptional tests are still drawn from a single scale. At each
prefix select the first height bound whose excess is finite on all
rows, unless the whole cone already meets all rows finitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

namespace Model

variable {I : Type} (M : Model I)

/-- Full hits after all thinnings force cofinite capture for arbitrary rows. -/
theorem all_rows (x : M.X) : AllRowsAt x := by
  intro s hs ht
  by_cases hx : x = M.apex
  swap
  · have ho := M.isolated x hx
    exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton _))).elim
  subst x
  let R : ℕ → Set D := s
  choose T hT hU hE using fun p ↦ Paths.select_test M.scale R (Paths.region p)
  obtain ⟨A, ha, hr⟩ := Paths.diagonal R T hT
  refine ⟨A, M.converges_iff.mpr (fun w ↦ ?_), hr⟩
  by_cases hw : w ∈ M.safe
  · exact ⟨0, fun d _ _ ↦ M.accepts_safe hw d⟩
  obtain ⟨z, rfl⟩ := not_not.mp hw
  let w := M.target z
  let E (n) := {d ∈ cone w n | d ∉ M.accept w}
  have anti : Antitone E := fun _ _ h _ hd ↦ ⟨cone_anti _ h hd.1, hd.2⟩
  obtain ⟨n, hn⟩ := FiniteCutoffs.common_depth hs ht (p := fun d : D ↦ (d : M.X))
    (fun _ _ h ↦ h) E anti fun B hb ↦ by
      obtain ⟨n, hn⟩ := M.converges_iff.mp hb w
      exact ⟨n, disjoint_left.mpr fun d hd he ↦ he.2 (hn _ hd he.1)⟩
  have select : ∃ N, ∀ d ∈ E n, N ≤ d.1.1 → d ∈ T (word w n) := by
    by_cases hz : z ∈ range (code M.even)
    · obtain ⟨i, hi⟩ := hz
      have he : Paths.excess (M.f i) (Paths.region (word w n)) = E n := by
        rw [Paths.region_word]
        ext d
        change d ∈ cone w n ∧ M.f i d.1.1 < d.2 ↔ d ∈ cone w n ∧ d ∉ M.accept (M.target z)
        refine and_congr_right fun _ ↦ lt_iff_not_ge.trans (not_congr
          (Iff.trans ?_ (M.accepts_target z d).symm))
        refine ⟨fun h ↦ ⟨i, hi, h⟩, ?_⟩
        rintro ⟨j, hj, h⟩
        exact M.scale_even.injective (hj.trans hi.symm) ▸ h
      have hv := hE (word w n) i (by rw [he]; exact hn)
      rwa [he] at hv
    have fin (r) : (R r ∩ Paths.region (word w n)).Finite := by
      rw [Paths.region_word]
      refine (hn r).subset fun d hd ↦ ⟨hd.1, hd.2, fun h ↦ ?_⟩
      obtain ⟨i, hi, -⟩ := (M.accepts_target z d).mp h
      exact hz ⟨i, hi⟩
    have h := hU (word w n) fin
    rw [Paths.region_word] at h
    exact ⟨0, fun _ hd _ ↦ h hd.1⟩
  obtain ⟨N, hN⟩ := select
  obtain ⟨l, hl⟩ := Paths.finite_misses_cone (ha (word w n)) w
  refine ⟨max n (max N l), fun d hd he ↦ ?_⟩
  have he' := cone_anti w (le_max_right n (max N l)) he
  by_contra h
  exact disjoint_left.mp hl ⟨hd, hN _ ⟨cone_anti w (le_max_left n _) he, h⟩
    ((le_max_left N l).trans he'.1)⟩ (cone_anti w (le_max_right N l) he')

end Model

end TopologyByExample.Alpha.Transversal.UncountableCutoff
