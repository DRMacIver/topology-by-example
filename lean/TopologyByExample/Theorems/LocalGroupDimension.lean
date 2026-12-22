/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupFibres
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.MonotoneLight
import TopologyByExample.Theorems.LightDimension
import TopologyByExample.Theorems.CWComplexExclusions
import Mathlib.Analysis.SpecialFunctions.Sigmoid

/-!
# Finite dimension without small subgroups

For each cover, map the compact set to a fixed finite cube so that connected
subsets of fibres lie in members of the cover. The monotone–light factorization
of this map reduces shrinking the given cover to shrinking a cover of an
intermediate space with the same dimension bound as the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.MonotoneLight

/-- The covering dimension of a compact Hausdorff space is bounded by that of a
Hausdorff target if, for every finite open cover, some map to the target has each
connected component of each fibre inside a cover member. -/
public theorem coveringDimLe_of_small_fibres {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X] [T2Space Y]
    {d : ℕ} (hd : CoveringDimLe Y d)
    (h : ∀ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ →
      ∃ f : C(X, Y), ∀ (x : X) (S : Set X), IsPreconnected S → x ∈ S →
        (∀ y ∈ S, f y = f x) → ∃ i, S ⊆ U i) : CoveringDimLe X d := by
  intro m U ho hc
  obtain ⟨f, hf⟩ := h m U ho hc
  obtain ⟨Z, _, _, p, q, hp, hconn, hlight, he⟩ := factorization f
  have : CompactSpace Z := hp.compactSpace p.continuous
  have hZ := coveringDimLe_of_light q hlight hd
  let V (i : Fin m) := (p '' (U i)ᶜ)ᶜ
  have hVo (i : Fin m) : IsOpen (V i) :=
    (((ho i).isClosed_compl.isCompact.image p.continuous).isClosed).isOpen_compl
  have hVc : (⋃ i, V i) = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨x, rfl⟩ := hp z
    obtain ⟨i, hi⟩ := hf x _ (hconn (p x)) rfl fun y hy ↦ by
      rw [← he]
      exact congrArg q (show p y = p x from hy)
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rintro ⟨y, hy, he⟩
    exact hy (hi he)
  obtain ⟨W, hWo, hWV, hWc, hWn⟩ := hZ m V hVo hVc
  refine ⟨fun i ↦ p ⁻¹' W i, fun i ↦ (hWo i).preimage p.continuous,
    fun i x hx ↦ Classical.byContradiction fun h ↦ hWV i hx ⟨x, h, rfl⟩, ?_, fun x ↦ hWn (p x)⟩
  rw [← preimage_iUnion, hWc, preimage_univ]

end TopologyByExample.MonotoneLight

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [LocallyCompactSpace G] [T2Space G]

/-- Compact subsets of a locally compact Hausdorff group without
small subgroups have finite covering dimension. -/
public theorem NoSmallPowers.finiteDimensional {X : Set G} (h : NoSmallPowers G)
    (hX : IsCompact X) : FiniteDimensionalSpace X := by
  have : CompactSpace X := isCompact_iff_compactSpace.mp hX
  obtain ⟨s, hs⟩ := h.exists_small_fibres hX
  let e := (Fintype.equivFin ↥s).symm
  obtain ⟨d, hd⟩ := (CWComplexes.finiteDimensional_fin_unitInterval (Fintype.card ↥s)).out
  refine ⟨d, MonotoneLight.coveringDimLe_of_small_fibres hd ?_⟩
  intro m U ho hc
  obtain ⟨W, hw, hW⟩ := exists_cover_neighbourhood hX U ho hc
  obtain ⟨φ, hφ⟩ := hs W hw
  let f : C(X, Fin (Fintype.card ↥s) → unitInterval) :=
    ⟨fun x i ↦ unitInterval.sigmoid (φ ((e i).val * x.val)), continuous_pi fun i ↦
      unitInterval.continuous_sigmoid.comp
        (φ.continuous.comp (continuous_const.mul continuous_subtypeVal))⟩
  refine ⟨f, fun x S hconn hx he ↦ ?_⟩
  let g (y : X) := x.val⁻¹ * y.val
  have hg : Continuous g := continuous_const.mul continuous_subtypeVal
  have hsub : g '' S ⊆ W := by
    apply hφ x.val x.property _ (hconn.image _ hg.continuousOn)
    · exact ⟨x, hx, inv_mul_cancel _⟩
    rintro _ ⟨y, hy, rfl⟩ t ht
    have hval := unitInterval.sigmoid_injective (congrFun (he y hy).symm (e.symm ⟨t, ht⟩))
    change φ ((e (e.symm ⟨t, ht⟩)).val * x.val) =
      φ ((e (e.symm ⟨t, ht⟩)).val * y.val) at hval
    simpa only [g, mul_inv_cancel_left, e.apply_symm_apply] using hval
  obtain ⟨i, hi⟩ := hW x
  exact ⟨i, fun y hy ↦ hi y (hsub (mem_image_of_mem g hy))⟩

end TopologyByExample.LocalGroup
