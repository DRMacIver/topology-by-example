/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RealChartPunctures.Replace
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.MetrizableLiftGroups
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Relative homotopy after deleting a discrete family of points

Apply relative replacement to the parameter cylinder. In particular all
homotopy groups of the complement inject, and semilocal simple connectivity
passes to the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Punctures

variable {X : Type*} [TopologicalSpace X] {U : Set X}

open scoped unitInterval

variable {Y : Type*} [TopologicalSpace Y] [PathConnectedSpace Y] {j : C(Y, X)}
  (hj : IsOpenEmbedding j) (hd : IsDiscrete (range j)ᶜ)
  (he : ∀ x ∉ range j, LocalModels.At x ℝ)

include hj hd he

/-- A homotopy on a compact Hausdorff domain can be taken inside
the complement while preserving both ends and a closed relative set. -/
theorem reflect {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {A : Set K} (ha : IsClosed A) {f g : C(K, Y)}
    (h : (j.comp f).HomotopicRel (j.comp g) A) : f.HomotopicRel g A := by
  obtain ⟨H⟩ := h
  let S := Prod.fst ⁻¹' ({0, 1} : Set I) ∪ Prod.snd ⁻¹' A
  have hs : IsClosed S :=
    ((toFinite _).isClosed.preimage continuous_fst).union (ha.preimage continuous_snd)
  have hm : MapsTo H S (range j) := by
    rintro ⟨t, z⟩ ((h₀ | h₁) | hA)
    · rw [show t = 0 from h₀, H.apply_zero]
      exact mem_range_self (f z)
    · rw [show t = 1 from h₁, H.apply_one]
      exact mem_range_self (g z)
    rw [H.eq_fst t hA]
    exact mem_range_self (f z)
  obtain ⟨u, hu, hfix, hU⟩ := replace (isPathConnected_range j.continuous) hj.isOpen_range
    hd he hs H.continuous hm
  let e := hj.isEmbedding.toHomeomorph
  let v : C(I × K, Y) := ⟨fun z ↦ e.symm ⟨u z, hU z⟩, e.symm.continuous.comp (hu.subtype_mk _)⟩
  have hv (z : I × K) (hz : z ∈ S) : j (v z) = H z :=
    (congrArg Subtype.val (e.apply_symm_apply ⟨u z, hU z⟩)).trans (hfix hz)
  exact ⟨{
    toContinuousMap := v
    map_zero_left := fun z ↦ hj.injective
      ((hv (0, z) (.inl (.inl rfl))).trans (H.apply_zero z))
    map_one_left := fun z ↦ hj.injective
      ((hv (1, z) (.inl (.inr rfl))).trans (H.apply_one z))
    prop' := fun t z hz ↦ hj.injective ((hv (t, z) (.inr hz)).trans (H.eq_fst t hz)) }⟩

/-- All induced maps on homotopy groups are injective. -/
theorem injective (N : Type) [Finite N] (y : Y) :
    Injective (homotopyGroupMap (N := N) j y) := by
  intro a b
  refine Quotient.inductionOn₂ a b fun p q hpq ↦ Quotient.sound ?_
  have hh : GenLoop.Homotopic (genLoopMap j y p) (genLoopMap j y q) := Quotient.exact hpq
  exact reflect hj hd he (LiftsMetrizablePairs.cube_closed N) hh

/-- Small loops contract in the complement if they do so in the ambient space. -/
theorem semi_simple (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.SemiSimple Y := by
  intro y
  obtain ⟨s, hs, hc⟩ := h (j y)
  refine ⟨_, j.continuous.continuousAt.preimage_mem_nhds hs, fun p hp ↦ ?_⟩
  exact reflect hj hd he (A := ({0, 1} : Set I)) (toFinite _).isClosed
    (f := p.toContinuousMap) (g := (Path.refl y).toContinuousMap) (hc (p.map j.continuous) hp)

end Punctures

end TopologyByExample.LineBridges
