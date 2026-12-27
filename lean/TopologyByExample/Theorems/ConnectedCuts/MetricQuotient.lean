/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.QuotientDimension
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# The connected metrizable quotient obstruction

In a nontrivial connected Tychonoff space every co-countable set is
dense. For a countable family of exceptional fibers, this supplies the
density hypothesis in the zero-dimensionality theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace SmallFibers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem dense_of_countable_compl [T35Space Y] [PreconnectedSpace Y]
    [Nontrivial Y] {D : Set Y} (hd : Dᶜ.Countable) : Dense D := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  by_contra hn
  obtain ⟨z, hz⟩ := exists_ne x
  have ho := hu.sdiff (isClosed_singleton (x := z))
  obtain ⟨f, hf, hx', hout⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x _ ho ⟨hx, hz.symm⟩
  have hz' : f z = 1 := hout (show z ∉ U \ {z} from fun h ↦ h.2 rfl)
  have hc : (range f).Countable := by
    refine ((hd.image f).insert 1).mono ?_
    rintro _ ⟨w, rfl⟩
    by_cases hw : w ∈ U \ {z}
    · exact .inr ⟨w, fun h ↦ hn ⟨w, hw.1, h⟩, rfl⟩
    · exact .inl (hout hw)
  have := hc.zeroDimensionalSpace
  have := isPreconnected_iff_preconnectedSpace.mp (isPreconnected_range hf)
  have : Subsingleton (range f) := subsingleton_of_preconnected_totallyDisconnected
  have he : f x = f z :=
    congrArg Subtype.val (Subsingleton.elim (Set.rangeFactorization f x)
      (Set.rangeFactorization f z))
  rw [hx', hz'] at he
  exact zero_ne_one he

variable [ZeroDimensionalSpace X] [Nontrivial Y] {q : X → Y}

theorem obstruction [T35Space Y] [FrechetUrysohnSpace Y] (hq : IsQuotientMap q)
    (hf : ∀ y, IsCompact (q ⁻¹' {y})) (he : {y | (q ⁻¹' {y}).Nontrivial}.Countable)
    (hc : IsClosed (pairs q)) (hd : IsDiscrete (pairs q)) : ¬ PreconnectedSpace Y := by
  intro h
  have hs : (simple q)ᶜ.Countable := he.mono fun _ hy ↦ Set.not_subsingleton_iff.mp hy
  exact not_preconnected hq hf (dense_of_countable_compl hs) hc hd h

theorem not_metrizable [PreconnectedSpace Y] (hq : IsQuotientMap q)
    (hf : ∀ y, (q ⁻¹' {y}).Finite) (he : {y | (q ⁻¹' {y}).Nontrivial}.Countable)
    (hc : IsClosed (pairs q)) (hd : IsDiscrete (pairs q)) : ¬ MetrizableSpace Y := by
  intro h
  exact obstruction hq (fun y ↦ (hf y).isCompact) he hc hd inferInstance

end SmallFibers

end TopologyByExample.ConnectedCuts
