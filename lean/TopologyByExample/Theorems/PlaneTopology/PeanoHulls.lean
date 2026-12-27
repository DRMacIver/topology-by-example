/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanFilling
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractCore
import TopologyByExample.Theorems.PlaneTopology.FilledComponents
import TopologyByExample.Theorems.PlaneTopology.FrontierFilling
import TauCetiPlane.Topology.LocallyConnected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Contractible hulls of Peano continua

The filled hull of the image of a compact connected locally connected space
is an absolute retract of the same diameter. In a plane set which fills
Jordan curves this gives extensions and homotopies with image control.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti Topology
open scoped unitInterval

namespace TopologyByExample

universe u

variable {K S : Set ℂ}

/-- Filling a Peano continuum in the plane gives a monotone retract of the plane. -/
theorem exists_monotoneRetraction_filledHull (hk : IsCompact K) (hc : IsConnected K)
    [LocallyConnectedSpace K] : ∃ r : ℂ → ℂ, IsMonotoneRetraction r (filledHull K) := by
  have := locallyConnectedSpace_filledHull hk.isClosed
  exact exists_monotoneRetraction_of_isPreconnected_compl
    (isCompact_of_isClosed_isBounded hk.isClosed.isClosed_filledHull
      (isBounded_filledHull.mpr hk.isBounded)) (isConnected_filledHull hc)
    (isConnected_compl_filledHull (by simp) hk.isBounded).isPreconnected

/-- In a plane set filling its Jordan curves, any Peano continuum is
contained in a contractible continuum of the same diameter. -/
theorem FillsJordanCurves.exists_contractible_superset (h : FillsJordanCurves S)
    (hk : IsCompact K) (hc : IsConnected K) [LocallyConnectedSpace K] (hs : K ⊆ S) :
    ∃ L : Set ℂ, K ⊆ L ∧ L ⊆ S ∧ IsCompact L ∧ ContractibleSpace L ∧ diam L = diam K := by
  obtain ⟨_, hr⟩ := exists_monotoneRetraction_filledHull hk hc
  exact ⟨filledHull K, subset_filledHull, h.filledHull_subset hk hs,
    isCompact_of_isClosed_isBounded hk.isClosed.isClosed_filledHull
      (isBounded_filledHull.mpr hk.isBounded), hr.contractibleSpace, diam_filledHull⟩

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X]
  [LocallyConnectedSpace X]

/-- A continuous map into a plane set factors through a plane retract
inside the target, fixing its entire range. -/
theorem FillsJordanCurves.exists_plane_map (h : FillsJordanCurves S) (f : C(X, S)) :
    ∃ p : C(ℂ, S), (∀ x, p (f x) = f x) ∧
      ∀ z, (p z : ℂ) ∈ filledHull (range fun x ↦ (f x : ℂ)) := by
  let g := fun x ↦ (f x : ℂ)
  have hg : Continuous g := continuous_subtypeVal.comp f.continuous
  have : LocallyConnectedSpace (range g) :=
    locallyConnectedSpace_of_continuous_surjective hg.rangeFactorization
      rangeFactorization_surjective
  have hk := isCompact_range hg
  have hs := h.filledHull_subset hk (range_subset_iff.mpr fun x ↦ (f x).property)
  obtain ⟨r, hr⟩ := exists_monotoneRetraction_filledHull hk (isConnected_range hg)
  exact ⟨⟨fun z ↦ ⟨r z, hs (hr.mem z)⟩, hr.continuous.subtype_mk _⟩,
    fun x ↦ Subtype.ext (hr.fix _ (subset_filledHull (mem_range_self x))), hr.mem⟩

/-- Extension over any normal space, with values in the filled hull of
the original range. No local connectedness of the target is needed. -/
theorem FillsJordanCurves.exists_extension (h : FillsJordanCurves S) (f : C(X, S))
    {Y : Type u} [TopologicalSpace Y] [NormalSpace Y] {e : X → Y} (he : IsClosedEmbedding e) :
    ∃ F : C(Y, S), (∀ x, F (e x) = f x) ∧
      ∀ y, (F y : ℂ) ∈ filledHull (range fun x ↦ (f x : ℂ)) := by
  have : TietzeExtension.{u, 0} ℂ :=
    TietzeExtension.of_homeo Complex.equivRealProdCLM.toHomeomorph
  obtain ⟨p, hp, hs⟩ := h.exists_plane_map f
  obtain ⟨G, hG⟩ := ((ContinuousMap.subtypeVal S).comp f).exists_extension' he
  exact ⟨p.comp G, fun x ↦ (congrArg p (congrFun hG x)).trans (hp x), fun y ↦ hs (G y)⟩

/-- Contracting to a chosen value fixes its whole inverse image. -/
theorem FillsJordanCurves.homotopicRel_const (h : FillsJordanCurves S) (f : C(X, S))
    (y : S) {A : Set X} (ha : ∀ x ∈ A, f x = y) (hy : y ∈ range f) :
    f.HomotopicRel (ContinuousMap.const X y) A := by
  obtain ⟨p, hp, _⟩ := h.exists_plane_map f
  obtain ⟨a, rfl⟩ := hy
  refine ⟨{
    toFun := fun t ↦ p ((1 - t.1.val) • (f t.2 : ℂ) + t.1.val • (f a : ℂ))
    continuous_toFun := by fun_prop
    map_zero_left := fun x ↦ by simp [hp]
    map_one_left := fun x ↦ by simp [hp]
    prop' := ?_
  }⟩
  intro t x hx
  change p ((1 - t.val) • (f x : ℂ) + t.val • (f a : ℂ)) = f x
  rw [ha x hx, ← add_smul, sub_add_cancel, one_smul, hp]

end TopologyByExample
