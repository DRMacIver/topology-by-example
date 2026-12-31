/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCondensationWeak
public import TopologyByExample.Theorems.ContactWeight
import Mathlib.Topology.Compactness.Paracompact

/-!
# Condensation points of relatively compact sets

Outside countably many potential condensation points, a locally
finite cover of the remainder gives a set of representatives that
can be counted using weak base indices at the exceptional points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X]

/-- Points every open neighbourhood of which meets A uncountably. -/
@[expose] def condensation (A : Set X) : Set X :=
  {x | ∀ U : Set X, IsOpen U → x ∈ U → ¬ (U ∩ A).Countable}

/-- Under hereditary paracompactness an uncountable relatively compact
set has uncountably many condensation points. -/
theorem countable_of_condensation [HereditarilyParacompactSpace X] [Weak X]
    (hs : ∀ x : X, (saturation {x}).Countable)
    {A : Set X} (ha : WayBelowOpen A univ) (hc : (condensation A).Countable) : A.Countable := by
  let H := condensation A
  let Y := Hᶜ
  let Z := ⋃ x ∈ H, saturation {x}
  have hz : Z.Countable := hc.biUnion fun x _ ↦ hs x
  have hh : H ⊆ Z := fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, mem_saturation_singleton _⟩
  have local_cover (x : Y) : ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ (U ∩ A).Countable := by
    by_contra! h
    exact x.property h
  choose U ho hu hcount using local_cover
  have := HereditarilyParacompactSpace.out Y
  obtain ⟨V, -, hV, hlf, hsub⟩ := precise_refinement
    (fun x : Y ↦ (Subtype.val : Y → X) ⁻¹' U x)
    (fun x ↦ (ho x).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  let I := {i : Y | ∃ z ∈ V i, z.val ∈ A \ Z}
  choose d hd had using fun i : I ↦ i.property
  have lf : LocallyFinite (fun i : I ↦ V i.val) := hlf.comp_injective Subtype.val_injective
  obtain ⟨B, hm, hb, hfinite⟩ := detection ha
  have bound (i : I) (x : H) : ∃ n, (d i).val ∉ B x.val n := by
    have hn : (d i).val ∉ saturation {x.val} := fun h ↦
      (had i).2 (mem_iUnion₂.mpr ⟨x.val, x.property, h⟩)
    by_contra! he
    apply hn
    exact mem_sInter.mpr fun W h ↦ by
      obtain ⟨n, hk⟩ := hb _ h.1 _ (h.2 rfl)
      exact hk (he n)
  choose f hf using bound
  have : Countable H := hc.to_subtype
  have hi : Countable I := by
    apply countable_of_finite_bounds f
    intro g
    let J := {i | f i ≤ g}
    have hD : (Subtype.val '' (d '' J)).Finite := by
      refine hfinite _ ?_ (fun x ↦ ?_)
      · rintro _ ⟨_, ⟨i, _, rfl⟩, rfl⟩
        exact (had i).1
      by_cases hx : x ∈ H
      · let y : H := ⟨x, hx⟩
        refine ⟨g y, finite_empty.subset ?_⟩
        rintro _ ⟨⟨_, ⟨i, hi, rfl⟩, rfl⟩, hz⟩
        exact (hf i y (hm _ (hi y) hz)).elim
      obtain ⟨T, ht, he⟩ := lf ⟨x, hx⟩
      rw [nhds_subtype_eq_comap] at ht
      obtain ⟨W, hw, ht⟩ := mem_comap.mp ht
      obtain ⟨O, hO, ho, hxO⟩ := mem_nhds_iff.mp hw
      obtain ⟨k, hk⟩ := hb _ ho x hxO
      refine ⟨k, (he.image (fun i ↦ (d i).val)).subset ?_⟩
      rintro _ ⟨⟨_, ⟨i, _, rfl⟩, rfl⟩, hz⟩
      exact ⟨i, ⟨d i, hd i, ht (hO (hk hz))⟩, rfl⟩
    have he := hD.of_finite_image Subtype.val_injective.injOn
    exact (he.biUnion (t := fun z ↦ {i : I | z ∈ V i.val})
      (fun i _ ↦ lf.point_finite i)).subset
      fun i h ↦ mem_iUnion₂.mpr ⟨d i, mem_image_of_mem d h, hd i⟩
  refine (hz.union (countable_iUnion fun i : I ↦ hcount i.val)).mono ?_
  intro x hx
  by_cases h : x ∈ Z
  · exact .inl h
  let y : Y := ⟨x, fun hy ↦ h (hh hy)⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hV.symm ▸ mem_univ y : y ∈ ⋃ i, V i)
  exact .inr (mem_iUnion.mpr ⟨⟨i, y, hi, hx, h⟩, hsub i hi, hx⟩)

end TopologyByExample.RadialMore.Weak
