/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsClassification
public import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Data.Fintype.EquivFin

/-!
# Recognizing the evaluations of the finite-range function space

For infinitely many labels the principal evaluations are exactly the
points with no countable family of neighbourhoods distinguishing them.
This also describes the homotopy relation on homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A B : Type*}

/-- No countable family of tubes can isolate an evaluation. -/
theorem not_isGδ_point [Infinite A] (a : A) : ¬ IsGδ ({point a} : Set (Space A)) := by
  classical
  intro h
  obtain ⟨U, ho, hu⟩ := h.eq_iInter_nat
  have hp (n : ℕ) : point a ∈ U n := mem_iInter.mp (hu ▸ mem_singleton _) n
  choose F ε he hf using fun n => exists_tube ((ho n).mem_nhds (hp n))
  let S := ⋃ n, (F n : Set (Set A))
  have hS : S.Countable := countable_iUnion fun n => (F n).finite_toSet.countable
  obtain ⟨s, hs⟩ : ∃ s, s ∉ S := by
    by_contra! hall
    have : Countable (Set A) :=
      countable_univ_iff.mp (hS.mono fun x _ => hall x)
    obtain ⟨f, h⟩ := exists_injective_nat (Set A)
    exact Function.cantor_injective _ ((Infinite.natEmbedding A).injective.comp h)
  let y := binary {t : Set A | ¬ (a ∈ t ↔ t = s)}
  have hy : y ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n => hf n ?_
    intro t ht
    have hts : t ≠ s := fun e => hs (e ▸ mem_iUnion.mpr ⟨n, ht⟩)
    simpa [y, hts] using he n
  have eq : y = point a := mem_singleton_iff.mp (hu.symm ▸ hy)
  have hh := congrArg (fun x => coord x s) eq
  by_cases ha : a ∈ s <;> simp [y, ha] at hh

/-- Precisely the evaluations fail to be Gδ points. -/
theorem isGδ_singleton_iff [Infinite A] (x : Space A) :
    IsGδ ({x} : Set (Space A)) ↔ x ∉ range point := by
  refine ⟨fun h ⟨a, ha⟩ => not_isGδ_point a (ha.symm ▸ h), fun hx => ?_⟩
  obtain ⟨U, ho, hu⟩ := (isClosed_singleton (x := x.val)).isGδ.eq_iInter_nat
  let D := range (fun a : A => (point a).val)
  have hD : IsClosed D := isClosed_range_val
  have hxD : x.val ∉ D := by
    rintro ⟨a, ha⟩
    exact hx ⟨a, Space.ext ha⟩
  have he : ({x} : Set (Space A)) = ⋂ n, Space.val ⁻¹' (U n ∩ Dᶜ) := by
    ext y
    constructor
    · rintro (rfl : y = x)
      exact mem_iInter.mpr fun n => ⟨mem_iInter.mp (hu ▸ mem_singleton _) n, hxD⟩
    intro h
    have hy : y.val ∈ ⋂ n, U n := mem_iInter.mpr fun n => (mem_iInter.mp h n).1
    exact Space.ext (mem_singleton_iff.mp (hu.symm ▸ hy))
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n => isOpen_preimage ((ho n).inter hD.isOpen_compl)
    fun a h => h.2 ⟨a, rfl⟩

/-- The principal evaluations are intrinsic to the topological space. -/
theorem preserves_points [Infinite A] [Infinite B] (e : Space A ≃ₜ Space B) :
    MapsTo e (range point) (range point) := by
  intro x hx
  by_contra hn
  have hg := ((isGδ_singleton_iff (e x)).mpr hn).preimage e.continuous
  have eq : e ⁻¹' {e x} = {x} := by ext; simp
  rw [eq] at hg
  exact (isGδ_singleton_iff x).mp hg hx

/-- Every homeomorphism carries the closed discrete family onto its counterpart. -/
theorem image_points [Infinite A] [Infinite B] (e : Space A ≃ₜ Space B) :
    e '' range point = range point := by
  refine Subset.antisymm (image_subset_iff.mpr (preserves_points e)) ?_
  exact fun y hy => ⟨e.symm y, preserves_points e.symm hy, e.apply_symm_apply y⟩

private theorem lost_countable_iff [Infinite A] [Infinite B] (e d : Space A ≃ₜ Space B) :
    (lost e.toContinuousMap d.toContinuousMap).Countable ↔
      {a | e (point a) ≠ d (point a)}.Countable := by
  constructor
  · intro h
    apply (((h.image point).preimage e.injective).preimage point_injective).mono
    intro a ha
    obtain ⟨b, hb⟩ := preserves_points e (mem_range_self a)
    exact ⟨b, ⟨a, hb.symm, fun hh => ha (hb.symm.trans hh.symm)⟩, hb⟩
  intro h
  apply ((h.image (fun a => e (point a))).preimage point_injective).mono
  rintro b ⟨a, he, hd⟩
  exact ⟨a, fun eq => hd (eq.symm.trans he), he⟩

/-- Homeomorphisms are homotopic precisely when their restrictions to
the evaluations disagree in at most countably many places. -/
theorem homeomorph_homotopic_iff [Infinite A] [Infinite B] (e d : Space A ≃ₜ Space B) :
    e.toContinuousMap.Homotopic d.toContinuousMap ↔
      {a | e (point a) ≠ d (point a)}.Countable := by
  have he : {a | d (point a) ≠ e (point a)} = {a | e (point a) ≠ d (point a)} := by
    ext
    exact ne_comm
  rw [homotopic_iff, lost_countable_iff, lost_countable_iff, he, and_self]

end TopologyByExample.BingFunctions
