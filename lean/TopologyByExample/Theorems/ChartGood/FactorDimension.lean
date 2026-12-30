/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UrysohnsLemma

/-!
# Dimension bounds by exact factorizations

A finite open cover of a normal space can be refined by the
nonzero loci of finitely many continuous functions. An exact
factorization which preserves their joint range lets us pull back
an open shrinking without increasing its order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

universe v

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] {n : ℕ}

/-- If every continuous map to finite-dimensional real space factors
through a space of dimension at most n without enlarging its range,
the normal domain has covering dimension at most n. -/
theorem dimension_of_factor
    (h : ∀ (m : ℕ) (f : X → Fin m → ℝ), Continuous f →
      ∃ (Y : Type v) (_ : TopologicalSpace Y), CoveringDimLe Y n ∧
      ∃ (q : X → Y) (g : Y → Fin m → ℝ),
        Continuous q ∧ Continuous g ∧ g ∘ q = f ∧ range g ⊆ range f) :
    CoveringDimLe X n := by
  intro m U ho hc
  obtain ⟨V, hv, -, hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ toFinite _) hc
  choose u hu h1 _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (ho i).isClosed_compl (isClosed_closure (s := V i))
    (disjoint_compl_left.mono_right (hs i))
  let f (x : X) (i : Fin m) := u i x
  have hf : Continuous f := continuous_pi fun i ↦ (u i).continuous
  obtain ⟨Y, t, hy, q, g, hq, hg, he, hr⟩ := h m f hf
  let W (i : Fin m) := {y | g y i ≠ 0}
  have hw (i : Fin m) : IsOpen (W i) :=
    isOpen_ne_fun ((continuous_apply i).comp hg) continuous_const
  have ht : (⋃ i, W i) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, hx⟩ := hr (mem_range_self y)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hv.symm.subset (mem_univ x))
    refine mem_iUnion.mpr ⟨i, ?_⟩
    change g y i ≠ 0
    rw [← hx]
    exact (h1 i (subset_closure hi)).trans_ne one_ne_zero
  obtain ⟨A, ha, hl, he', hd⟩ := hy m W hw ht
  refine ⟨fun i ↦ q ⁻¹' A i, fun i ↦ (ha i).preimage hq, ?_,
    by rw [← preimage_iUnion, he', preimage_univ], fun x ↦ hd (q x)⟩
  intro i x hx
  by_contra hn
  exact hl i hx ((congrFun (congrFun he x) i).trans (hu i hn))

end TopologyByExample.ChartGood
