/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePointEscape

/-!
# Compact-open reflection for double cofinite-point extensions

After the first extension of a T₁ space, prescribing one point image is
open in the compact-open topology on the homeomorphism group. This makes
the next extension homomorphism a topological embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint.Double

attribute [local instance] compactOpenHomeoTopology

variable {X : Type*} [TopologicalSpace X]

local notation "E" X:max => CofinitePoint X
local notation "D" X:max => CofinitePoint (CofinitePoint X)

private theorem continuous_restrict {Y : Type*} [TopologicalSpace Y] {f : Y → X ≃ₜ X}
    (h : Continuous (extendHomeo ∘ f)) : Continuous f := by
  rw [continuous_induced_rng]
  refine ContinuousMap.continuous_compactOpen.mpr fun K hk U hu ↦ ?_
  have he : {y | MapsTo ((Homeomorph.toContinuousMap ∘ f) y) K U} =
      (extendHomeo ∘ f) ⁻¹' {g | MapsTo g (base '' K) (base '' U)} :=
    Set.ext fun y ↦ (mapsTo_extendHomeo_image_iff (f y) K U).symm
  rw [he]
  exact (isOpen_setOf_mapsTo (hk.image openEmbedding.continuous)
    (openEmbedding.isOpenMap _ hu)).preimage h

/-- In the compact-open topology after one extension each point image
can be prescribed by an open condition. -/
theorem open_image [T1Space X] (a b : E X) :
    IsOpen {g : E X ≃ₜ E X | g a = b} := by
  have : T1Space (E X) := t1Space_iff.mpr inferInstance
  by_cases h : IsCompact ({a}ᶜ : Set (E X))
  · convert isOpen_setOf_mapsTo h (isOpen_compl_singleton (x := b)) using 1
    ext g
    constructor
    · intro hg z hz he
      exact hz (g.injective (he.trans hg.symm))
    intro hm
    by_contra hn
    exact hm (show g.symm b ∈ ({a}ᶜ : Set (E X)) from fun he ↦
      hn (g.symm_apply_eq.mp he).symm) (g.apply_symm_apply b)
  have ha : a = point := by_contra fun hn ↦ h (compact_of_mem (Ne.symm hn))
  have hf (g : E X ≃ₜ E X) : g a = a := by
    by_contra hn
    have hc : IsCompact ({g a}ᶜ : Set (E X)) :=
      compact_of_mem (by rw [← ha]; exact Ne.symm hn)
    apply h
    simpa [g.symm.image_compl] using hc.image g.symm.continuous
  simp_rw [hf]
  by_cases he : a = b <;> simp [he]

/-- Extending homeomorphisms of the first extension by fixing the
second added point is continuous in the compact-open topology. -/
theorem continuous_extend [T1Space X] : Continuous (extendHomeo (X := E X)) := by
  rw [continuous_induced_rng]
  refine ContinuousMap.continuous_compactOpen.mpr fun K hk U hu ↦ ?_
  by_cases hp : point ∈ K
  · by_cases hq : point ∈ U
    · have he : {g : E X ≃ₜ E X | MapsTo ((Homeomorph.toContinuousMap ∘ extendHomeo) g) K U} =
          ⋂ b ∈ (base ⁻¹' Uᶜ : Set (E X)), ⋃ a ∈ (base ⁻¹' Kᶜ : Set (E X)),
            {g : E X ≃ₜ E X | g a = b} := by
        ext g
        change MapsTo (extendHomeo g) K U ↔ _
        rw [mapsTo_iff_of_point_mem _ (extendHomeo_point g) hq]
        simp only [mem_iInter, mem_iUnion, mem_preimage, mem_compl_iff, mem_ofPred_eq,
          exists_prop, extendHomeo_base, base.injEq]
      rw [he]
      exact Set.Finite.isOpen_biInter (((isOpen_iff'.mp hu).2 hq).preimage base_injective.injOn)
        fun b _ ↦ isOpen_biUnion fun a _ ↦ open_image a b
    convert isOpen_empty using 1
    exact eq_empty_of_forall_notMem fun _ hg ↦ hq (hg hp)
  convert isOpen_setOf_mapsTo (isCompact_preimage_base hk hp) (isOpen_iff'.mp hu).1 using 1
  exact Set.ext fun g ↦ mapsTo_extendHomeo_iff_of_point_notMem g hp

/-- The compact-open topological group property reflects from the
double extension to the first extension of a T₁ space. -/
theorem reflect [T1Space X] (h : CompactOpenHomeoGroup (D X)) :
    CompactOpenHomeoGroup (E X) := by
  have he := continuous_extend (X := X)
  constructor
  · apply continuous_restrict
    have hc : Continuous fun p : (D X ≃ₜ D X) × (D X ≃ₜ D X) ↦
        p.1.trans p.2 := h.continuous_comp
    simpa only [comp_def, extendHomeo_trans, Prod.map_fst, Prod.map_snd] using
      hc.comp (he.prodMap he)
  apply continuous_restrict
  have hi : Continuous fun g : D X ≃ₜ D X ↦ g.symm := h.continuous_symm
  simpa only [comp_def, extendHomeo_symm] using hi.comp he

/-- A compact-open obstruction for the double extension of a homogeneous
zero-dimensional Hausdorff space. -/
theorem obstruction [T2Space X] [HomogeneousSpace X] [ZeroDimensionalSpace X]
    (h : CompactOpenHomeoGroup (D X)) :
    WeaklyLocallyCompactSpace X ∨ AnticompactSpace X :=
  compactOpen_alternatives (reflect h)

end TopologyByExample.CofinitePoint.Double
