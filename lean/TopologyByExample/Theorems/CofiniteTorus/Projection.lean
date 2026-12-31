/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Constructions.SumProd

/-!
# Projection from a subspace with dense vertical sections

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v w

variable {X : Type u} {Z : Type v} {Y : Type w}
  [TopologicalSpace X] [TopologicalSpace Z] [TopologicalSpace Y]
  {S : Set (X × Z)}

/-- If a set has dense vertical sections, the first projection restricted to it
is an open map. -/
theorem open_fst (hs : ∀ x, Dense {t | (x, t) ∈ S}) :
    IsOpenMap (fun p : S ↦ p.val.1) := by
  intro U hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  suffices he : (fun p : S ↦ p.val.1) '' (Subtype.val ⁻¹' V) = Prod.fst '' V from
    he.symm ▸ isOpenMap_fst _ hv
  ext x
  constructor
  · rintro ⟨p, hp, rfl⟩
    exact ⟨p.val, hp, rfl⟩
  · rintro ⟨⟨x, t⟩, hx, rfl⟩
    obtain ⟨z, hz, hm⟩ := (hs x).exists_mem_open
      (hv.preimage (continuous_const.prodMk continuous_id)) ⟨t, hx⟩
    exact ⟨⟨(x, z), hz⟩, hm, rfl⟩

/-- Such a set is dense in the product. -/
theorem dense_prod (hs : ∀ x, Dense {t | (x, t) ∈ S}) : Dense S := by
  refine dense_iff_inter_open.mpr fun U hu h ↦ ?_
  obtain ⟨⟨x, t⟩, ht⟩ := h
  obtain ⟨z, hz, hm⟩ := (hs x).exists_mem_open
    (hu.preimage (continuous_const.prodMk continuous_id)) ⟨t, ht⟩
  exact ⟨(x, z), hm, hz⟩

/-- For hyperconnected vertical factors, every continuous Hausdorff-valued
map on a set with dense vertical sections factors uniquely through the first
projection. -/
theorem factor_fst [IrreducibleSpace Z] [T2Space Y]
    (hs : ∀ x, Dense {t | (x, t) ∈ S}) {F : S → Y} (hf : Continuous F) :
    ∃! f : X → Y, Continuous f ∧ ∀ p : S, F p = f p.val.1 := by
  choose t ht using fun x ↦ (hs x).nonempty
  let j (x : X) : S := ⟨(x, t x), ht x⟩
  let f := F ∘ j
  have he (p : S) : F p = f p.val.1 := by
    obtain ⟨⟨x, z⟩, hz⟩ := p
    let A := {u | (x, u) ∈ S}
    have ha : IsPreirreducible A := isPreirreducible_iff_closure.mp (by
      rw [show closure A = univ from (hs x).closure_eq]
      exact PreirreducibleSpace.isPreirreducible_univ)
    have : PreirreducibleSpace A := isPreirreducible_iff_preirreducibleSpace.mp ha
    let e (u : A) : S := ⟨(x, u.val), u.property⟩
    have hc : Continuous (F ∘ e) :=
      hf.comp ((continuous_const.prodMk continuous_subtypeVal).subtype_mk _)
    have hb := (PreirreducibleSpace.isPreirreducible_univ.image _ hc.continuousOn).subsingleton
    exact hb (mem_image_of_mem _ (mem_univ (⟨z, hz⟩ : A)))
      (mem_image_of_mem _ (mem_univ (⟨t x, ht x⟩ : A)))
  have hq : IsQuotientMap (fun p : S ↦ p.val.1) :=
    (open_fst hs).isQuotientMap (continuous_fst.comp continuous_subtypeVal)
      fun x ↦ ⟨j x, rfl⟩
  refine ⟨f, ⟨hq.continuous_iff.mpr ?_, he⟩, fun g hg ↦ ?_⟩
  · rwa [show f ∘ (fun p : S ↦ p.val.1) = F from (funext he).symm]
  · exact funext fun x ↦ (hg.2 (j x)).symm

/-- A set with dense vertical sections over a hyperconnected factor is dense,
projects openly onto the base, and its Hausdorff-valued maps factor through
the projection. -/
theorem vertical_sections [IrreducibleSpace Z] (hs : ∀ x, Dense {t | (x, t) ∈ S}) :
    Dense S ∧ IsOpenMap (fun p : S ↦ p.val.1) ∧ Surjective (fun p : S ↦ p.val.1) ∧
      ∀ (W : Type w) [TopologicalSpace W] [T2Space W] (F : S → W), Continuous F →
        ∃! f : X → W, Continuous f ∧ ∀ p : S, F p = f p.val.1 := by
  refine ⟨dense_prod hs, open_fst hs, fun x ↦ ?_, fun W _ _ F hF ↦ factor_fst hs hF⟩
  obtain ⟨t, ht⟩ := (hs x).nonempty
  exact ⟨⟨(x, t), ht⟩, rfl⟩

end TopologyByExample.CofiniteTorus
