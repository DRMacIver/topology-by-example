/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ShownQueries

/-!
# Transferring a missing relation through a covering family of computations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr

variable {T A B : Type} [LinearOrder T] {M : Frame T} {D : ℕ → Query}
    {p : List T} {b : T} {u v w : List (A → T)} {x : A → T}

theorem Covers.show_params (hc : Covers M D p b) (A : Type) {r : List T}
    (hr : Inside M.carrier r) :
    ∃ t, Inside (Iio b) t ∧ Shows M D p (constants A t) (constants A r) := by
  induction r with
  | nil => exact ⟨[], inside_nil _, fun _ h ↦ by cases h⟩
  | cons x r ih =>
    obtain ⟨hx, hr⟩ := inside_cons.mp hr
    obtain ⟨t, ht, he⟩ := ih hr
    obtain ⟨a, z, hz, h⟩ := hc.onto hx
    refine ⟨z ++ t, inside_append.mpr ⟨hz, ht⟩, ?_⟩
    rw [constants, List.map_append, constants, List.map_cons]
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact ⟨a, constants A z, List.subset_append_left _ _,
        fun i ↦ by rw [values_constants]; exact h⟩
    · exact he.mono (List.subset_append_right _ _) _ hy

theorem Covers.gap {R : Ground T} (hc : Covers M D p b) (hl : ∀ c, M.label c < b)
    (h : Gap R M) : Gap R (chart M D p b) := by
  by_contra hn
  obtain ⟨q, hq⟩ := h
  apply hq
  intro A v w r hv hr hw
  obtain ⟨t, ht, he⟩ := hc.show_params A hr
  have hg : Shows M D p (v ++ constants A t) w := by
    intro x hx
    rcases List.mem_append.mp (hw hx) with hm | hm
    · exact Shown.direct (List.mem_append_left _ hm)
    · exact he.mono (List.subset_append_right _ _) _ hm
  obtain ⟨e, he⟩ := hg.query hc hl q
  have ht' : Trace R (chart M D p b) R.bound (e.eval (chart M D p b)) := by
    by_contra h'
    exact hn ⟨e, h'⟩
  exact (ht' v _ t hv ht (List.Subset.refl _)).congr he

end TopologyByExample.Approachability
