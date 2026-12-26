/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MayerVietorisComparison

/-!
# Homology of a map which is a homeomorphism over an open set

For a map which is a homeomorphism over part of the target, injectivity
or bijectivity in homology can be checked on the remaining member of
a two-set open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The restriction from the full inverse image is a homeomorphism. -/
def HomeomorphicOver (p : C(X, Y)) (U : Set Y) : Prop :=
  ∃ e : (p ⁻¹' U) ≃ₜ U, ∀ x, (e x).val = p x.val

namespace HomeomorphicOver

/-- The restriction to the inverse image of a set. -/
abbrev restrict (p : C(X, Y)) (U : Set Y) : C((p ⁻¹' U), U) :=
  mvRestriction p (show MapsTo p (p ⁻¹' U) U from fun _ hx ↦ hx)

variable {p : C(X, Y)} {U V : Set Y}

/-- The property passes to smaller sets. -/
theorem mono (h : HomeomorphicOver p U) (i : V ⊆ U) : HomeomorphicOver p V := by
  obtain ⟨e, he⟩ := h
  have back (y : U) : p (e.symm y).val = y.val := by rw [← he, e.apply_symm_apply]
  have hin (v : V) : (e.symm (inclusion i v)).val ∈ p ⁻¹' V := by
    rw [mem_preimage, back]
    exact v.property
  let g : C(V, (p ⁻¹' V)) :=
    ⟨fun v ↦ ⟨(e.symm (inclusion i v)).val, hin v⟩,
      (continuous_subtypeVal.comp (e.symm.continuous.comp (continuous_inclusion i))).subtype_mk hin⟩
  have left (x : (p ⁻¹' V)) : g (restrict p V x) = x := by
    let z : (p ⁻¹' U) := ⟨x.val, i x.property⟩
    have hx : inclusion i (restrict p V x) = e z := Subtype.ext (he z).symm
    have he' := congrArg Subtype.val (e.symm_apply_eq.mpr hx)
    exact Subtype.ext he'
  have right (v : V) : restrict p V (g v) = v := Subtype.ext (back _)
  exact ⟨⟨⟨restrict p V, g, left, right⟩, (restrict p V).continuous, g.continuous⟩, fun _ ↦ rfl⟩

/-- Every fiber over the specified set is a singleton. -/
theorem fiber (h : HomeomorphicOver p U) {y : Y} (hy : y ∈ U) : ∃ x, p ⁻¹' {y} = {x} := by
  obtain ⟨e, he⟩ := h
  refine ⟨(e.symm ⟨y, hy⟩).val, ?_⟩
  ext x
  constructor
  · intro hx
    change p x = y at hx
    let z : (p ⁻¹' U) := ⟨x, show p x ∈ U by rwa [hx]⟩
    have hz : e z = ⟨y, hy⟩ := Subtype.ext ((he z).trans hx)
    exact congrArg Subtype.val (e.eq_symm_apply.mpr hz)
  · intro hx
    rw [mem_singleton_iff] at hx
    rw [mem_preimage, hx, ← he, e.apply_symm_apply]
    exact mem_singleton y

/-- The restriction induces isomorphisms in all degrees. -/
theorem homology (h : HomeomorphicOver p U) (R : Type) [CommRing R] (n : ℕ) :
    Bijective (singularHomologyMap R (restrict p U) n) := by
  obtain ⟨e, he⟩ := h
  have eq : restrict p U = e.toContinuousMap :=
    ContinuousMap.ext (fun x ↦ Subtype.ext (he x).symm)
  rw [eq]
  exact (homotopyEquivSingularHomologyEquiv R e.toHomotopyEquiv n).bijective

variable (h : HomeomorphicOver p U) (R : Type) [CommRing R]
  (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
include h hu hv hc

/-- It suffices to prove injectivity on the second set in the given degree. -/
theorem injective (n : ℕ) (hn : Injective (singularHomologyMap R (restrict p V) (n + 1))) :
    Injective (singularHomologyMap R p (n + 1)) := by
  have hi := h.mono (inter_subset_left (t := V))
  have cp : p ⁻¹' U ∪ p ⁻¹' V = univ := by rw [← preimage_union, hc, preimage_univ]
  exact mayerVietoris_injective R p (fun _ e ↦ e) (fun _ e ↦ e)
    (hu.preimage p.continuous) (hv.preimage p.continuous) cp hu hv hc n
    (h.homology R _).injective hn (hi.homology R n).injective (hi.homology R _).surjective

/-- Surjectivity on the second set and injectivity one degree below suffice. -/
theorem surjective (n : ℕ) (hn : Surjective (singularHomologyMap R (restrict p V) (n + 1)))
    (hi : Injective (singularHomologyMap R (restrict p V) n)) :
    Surjective (singularHomologyMap R p (n + 1)) := by
  have cp : p ⁻¹' U ∪ p ⁻¹' V = univ := by rw [← preimage_union, hc, preimage_univ]
  exact mayerVietoris_surjective R p (fun _ e ↦ e) (fun _ e ↦ e)
    (hu.preimage p.continuous) (hv.preimage p.continuous) cp hu hv hc n
    (h.homology R _).surjective hn (h.homology R n).injective hi
    ((h.mono inter_subset_left).homology R n).surjective

end HomeomorphicOver
end TopologyByExample
