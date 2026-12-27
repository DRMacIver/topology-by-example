/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceReserve

/-!
# Adding a prescribed disjoint trace

The spare integers preserve repeats of the all-negative pattern. A fresh
point outside the enlarged family models that pattern.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Filter Function MooreTraces

variable {X I : Type} [DecidableEq I] {B : I → Set X} {A : I → Set ℕ}
  {S U : Set I} {T D : Set ℕ} {i : I} {x : X} {n : ℕ}

theorem extend_match (hu : U ⊆ insert i S) (hx : Match B A (U ∩ S) n x)
    (hn : n ∈ D ↔ x ∈ B i) : Match B (update A i D) U n x := by
  intro j hj
  by_cases he : j = i
  · subst j
    rwa [update_self]
  rw [update_of_ne he]
  exact hx j ⟨hj, (hu hj).resolve_left he⟩

namespace Reserve

variable (h : Reserve B A S T i D) (ha : Represents B A S)

include h ha

theorem models (U : Set I) (hu : U ⊆ insert i S) (hf : U.Finite) :
    ∀ᶠ n in atTop, ∃ x, Match B (update A i D) U n x := by
  have hc := hf.inter_of_left S
  filter_upwards [ha.models _ inter_subset_right hc, h.avoids inter_subset_right hc]
    with n hm hv
  by_cases hn : n ∈ D
  · obtain ⟨x, hx⟩ := h.mem
    refine ⟨x, extend_match hu ?_ (iff_of_true hn hx)⟩
    exact fun j hj ↦ iff_of_false (hv (h.subset hn) _ hj)
      (disjoint_left.mp (h.disjoint j hj.2) hx)
  obtain ⟨x, hx⟩ := hm
  by_cases he : x ∈ B i
  · obtain ⟨y, hy, hy'⟩ := h.spare
    refine ⟨y, extend_match hu ?_ (iff_of_false hn hy)⟩
    exact fun j hj ↦ (hx j hj).trans
      (iff_of_false (disjoint_left.mp (h.disjoint j hj.2) he) (hy' _ hj.2))
  exact ⟨x, extend_match hu hx (iff_of_false hn he)⟩

theorem repeats (U : Set I) (hu : U ⊆ insert i S) (hf : U.Finite) (x : X) (m : ℕ) :
    ∃ n ≥ m, Match B (update A i D) U n x := by
  have hc := hf.inter_of_left S
  obtain ⟨k, hk⟩ := eventually_atTop.mp (h.avoids inter_subset_right hc)
  by_cases hx : x ∈ B i
  · obtain ⟨n, hn, hm⟩ := h.infinite.exists_gt (max m k)
    refine ⟨n, (le_max_left _ _).trans hm.le, extend_match hu ?_ (iff_of_true hn hx)⟩
    exact fun j hj ↦ iff_of_false
      (hk n ((le_max_right _ _).trans hm.le) (h.subset hn) _ hj)
      (disjoint_left.mp (h.disjoint j hj.2) hx)
  by_cases he : ∃ j ∈ U ∩ S, x ∈ B j
  · obtain ⟨j, hj, hj'⟩ := he
    obtain ⟨n, hn, hr⟩ := ha.repeats _ inter_subset_right hc x (max m k)
    have hnd : n ∉ D := fun hd ↦ hk n ((le_max_right _ _).trans hn)
      (h.subset hd) j hj ((hr _ hj).mpr hj')
    exact ⟨n, (le_max_left _ _).trans hn, extend_match hu hr (iff_of_false hnd hx)⟩
  obtain ⟨n, hn, hm⟩ := h.rest.exists_gt (max m k)
  refine ⟨n, (le_max_left _ _).trans hm.le, extend_match hu ?_ (iff_of_false hn.2 hx)⟩
  exact fun j hj ↦ iff_of_false (hk n ((le_max_right _ _).trans hm.le) hn.1 j hj)
    (fun hx' ↦ he ⟨j, hj, hx'⟩)

theorem install : Represents B (update A i D) (insert i S) :=
  ⟨h.models ha, h.repeats ha⟩

end Reserve

end TopologyByExample.CompactTraces
