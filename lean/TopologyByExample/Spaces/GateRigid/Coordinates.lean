/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Space
public import Mathlib.Topology.UnitInterval
public import Mathlib.Order.Filter.Cofinite

/-!
# Changing one coordinate of the parameter section

A neighbourhood of a section point and time still contains every
allowed modification of a single sufficiently late coordinate, uniformly
for all nearby parameters and times. Each coordinate supports the same
test circle, and in an unrestricted coordinate the circle deforms to a
map identifying every antipodal pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval

namespace TopologyByExample.GateRigid

open Gate

/-- Change the indicated coordinate of the section to any allowed value. -/
noncomputable def changeOne (x : Parameters) (j : Index) (m : Cell) (h : Allowed j x m) : B :=
  ⟨(x, update (fun _ ↦ rim 1) j m), by
    intro i
    rcases eq_or_ne i j with rfl | he
    · simpa using h
    simp only [update_of_ne he]
    exact allowed_rim _ _ _⟩

@[simp] theorem coordinate_changeOne {j : Index} {x : Parameters} {m : Cell}
    (h : Allowed j x m) : coordinate j (changeOne x j m h) = m := by
  change update (fun _ ↦ rim 1) j m j = m
  simp

/-- A continuous choice of one allowed coordinate gives a continuous map
to the thickened space. -/
theorem continuous_changeOne {Z : Type*} [TopologicalSpace Z] {p : Z → Parameters}
    {m : Z → Cell} {j : Index} (hp : Continuous p) (hm : Continuous m)
    (h : ∀ z, Allowed j (p z) (m z)) :
    Continuous (fun z ↦ changeOne (p z) j (m z) (h z)) :=
  (hp.prodMk (continuous_const.update j hm)).subtype_mk _

/-- The canonical section, leaving the time parameter unchanged. -/
noncomputable def base (w : Parameters × I) : B × I := (sectionMap w.1, w.2)

theorem continuous_base : Continuous base :=
  (sectionMap.continuous.comp continuous_fst).prodMk continuous_snd

/-- A basic neighbourhood controls only finitely many of the additional
coordinates, uniformly in parameters and time. -/
theorem neighbourhood {w : Parameters × I} {U : Set (B × I)} (hu : U ∈ 𝓝 (base w)) :
    ∃ V ∈ 𝓝 w, ∀ᶠ j in cofinite, ∀ z ∈ V, ∀ (m : Cell) (h : Allowed j z.1 m),
      (changeOne z.1 j m h, z.2) ∈ U := by
  rw [nhds_prod_eq] at hu
  obtain ⟨A, ha, T, ht, hs⟩ := Filter.mem_prod_iff.mp hu
  rw [isEmbedding_val.isInducing.nhds_eq_comap, mem_comap] at ha
  obtain ⟨W, hw, hw'⟩ := ha
  rw [nhds_prod_eq] at hw
  obtain ⟨P, hp, Q, hq, hw⟩ := Filter.mem_prod_iff.mp hw
  rw [nhds_pi, Filter.mem_pi'] at hq
  obtain ⟨s, D, hd, hd'⟩ := hq
  refine ⟨P ×ˢ T, prod_mem_nhds hp ht, ?_⟩
  filter_upwards [s.eventually_cofinite_notMem] with j hj z hz m h
  refine hs ⟨hw' (hw ⟨hz.1, hd' ?_⟩), hz.2⟩
  intro i hi
  have he : i ≠ j := fun e ↦ hj (e ▸ Finset.mem_coe.mp hi)
  change update (fun _ ↦ rim 1) j m i ∈ D i
  rw [update_of_ne he]
  exact mem_of_mem_nhds (hd i)

/-- The test circle at the chosen parameter and time. -/
noncomputable def probe (j : Index) (w : Parameters × I) (z : Circle) : B × I :=
  (changeOne w.1 j (rim z) (allowed_rim j w.1 z), w.2)

theorem continuous_rim : Continuous rim :=
  (continuous_id.pow 2).prodMk continuous_subtypeVal

theorem continuous_probe (j : Index) :
    Continuous (fun p : (Parameters × I) × Circle ↦ probe j p.1 p.2) :=
  (continuous_changeOne (continuous_fst.comp continuous_fst)
    (continuous_rim.comp continuous_snd) (fun p ↦ allowed_rim j p.1.1 p.2)).prodMk
    (continuous_snd.comp continuous_fst)

theorem continuous_probe_at (j : Index) (w : Parameters × I) : Continuous (probe j w) :=
  (continuous_probe j).comp (continuous_const.prodMk continuous_id)

/-- Shrink the second coordinate of the rim to zero. -/
noncomputable def shrink (p : I × Circle) : Cell :=
  (p.2 ^ 2, (1 - p.1.val) • (p.2 : ℂ))

theorem continuous_shrink : Continuous shrink :=
  (continuous_snd.pow 2).prodMk
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).smul
      (continuous_subtypeVal.comp continuous_snd))

@[simp] theorem shrink_zero (z : Circle) : shrink (0, z) = rim z := by simp [shrink, rim]

/-- At the end of this deformation the two antipodes agree. -/
theorem shrink_one_neg (z : Circle) : shrink (1, -z) = shrink (1, z) := by
  simp [shrink]

end TopologyByExample.GateRigid
