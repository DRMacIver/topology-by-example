/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphSeparation
import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Realising a finite decomposition by arcs

The vertices are the finitely many endpoints of the edges. Numbering both
sets gives a finite multigraph with a continuous bijection from its realisation
to the given space. Hausdorff separation upgrades this to a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphRecognition

open CWComplexes FinGraph

variable {X : Type*} [TopologicalSpace X]

private def ends (A : Set C(I, X)) : Set X :=
  (fun e : C(I, X) ↦ e 0) '' A ∪ (fun e : C(I, X) ↦ e 1) '' A

private theorem outside {F : Set X} {A : Set C(I, X)} (d : Drawing univ F A)
    {e : C(I, X)} (he : e ∈ A) {t : I} (ht : t ≠ 0) (ht' : t ≠ 1) : e t ∉ ends A := by
  rintro (⟨f, hf, h⟩ | ⟨f, hf, h⟩)
  · obtain rfl := d.clean _ he _ ht ht' _ hf ⟨0, h⟩
    exact ht (d.inj _ he h.symm)
  · obtain rfl := d.clean _ he _ ht ht' _ hf ⟨1, h⟩
    exact ht' (d.inj _ he h.symm)

private def param (r : Ioo (0 : ℝ) 1) : I := ⟨r.val, r.property.1.le, r.property.2.le⟩

private theorem left_ne (r : Ioo (0 : ℝ) 1) : param r ≠ 0 :=
  fun h ↦ r.property.1.ne' (congrArg Subtype.val h)

private theorem right_ne (r : Ioo (0 : ℝ) 1) : param r ≠ 1 :=
  fun h ↦ r.property.2.ne (congrArg Subtype.val h)

/-- The geometric realisation of the finite graph determined by the given edges. -/
theorem Patch.realisation [T2Space X] (hs : Patch (univ : Set X)) :
    ∃ G : FinGraph, Nonempty (X ≃ₜ G.Space) := by
  classical
  obtain ⟨A, d⟩ := hs _ finite_empty
  have hV : (ends A).Finite := (d.finite.image _).union (d.finite.image _)
  let := hV.fintype
  let := d.finite.fintype
  let V := Fintype.equivFin (ends A)
  let E := Fintype.equivFin A
  let s : A → ends A := fun e ↦ ⟨e.val 0, .inl ⟨_, e.property, rfl⟩⟩
  let t : A → ends A := fun e ↦ ⟨e.val 1, .inr ⟨_, e.property, rfl⟩⟩
  let G : FinGraph := {
    V := Fin (Fintype.card (ends A))
    E := Fin (Fintype.card A)
    src := fun e ↦ V (s (E.symm e))
    tgt := fun e ↦ V (t (E.symm e)) }
  let f : G.Space → X
    | .vtx v => (V.symm v).val
    | .edgePt e r => (E.symm e).val (param r)
  have fe (j : G.E) (r : I) : f (G.edge j r) = (E.symm j).val r := by
    rcases FinGraph.unitInterval_cases r with rfl | rfl | ⟨h₀, h₁⟩
    · rw [edge_zero]
      exact congrArg Subtype.val (V.symm_apply_apply (s (E.symm j)))
    · rw [edge_one]
      exact congrArg Subtype.val (V.symm_apply_apply (t (E.symm j)))
    · rw [edge_of_mem_Ioo j h₀ h₁]
      rfl
  have hc : Continuous f := by
    rw [FinGraph.continuous_iff]
    intro j
    rw [show f ∘ G.edge j = (E.symm j).val from funext (fe j)]
    exact (E.symm j).val.continuous
  have hi : Injective f := by
    intro a b he
    cases a with
    | vtx v =>
      cases b with
      | vtx w => exact congrArg Space.vtx (V.symm.injective (Subtype.ext he))
      | edgePt j r =>
        exact (outside d (E.symm j).property (left_ne r) (right_ne r)
          (show f (.edgePt j r) ∈ ends A from he ▸ (V.symm v).property)).elim
    | edgePt j r =>
      cases b with
      | vtx w =>
        exact (outside d (E.symm j).property (left_ne r) (right_ne r)
          (show f (.edgePt j r) ∈ ends A from he.symm ▸ (V.symm w).property)).elim
      | edgePt k u =>
        have he' : (E.symm j).val (param r) = (E.symm k).val (param u) := he
        have hjk : j = k := E.symm.injective (Subtype.ext (d.clean _ (E.symm j).property _
          (left_ne r) (right_ne r) _ (E.symm k).property ⟨_, he'.symm⟩))
        subst k
        exact congrArg (Space.edgePt j) (Subtype.ext
          (congrArg (fun x : I ↦ x.val) (d.inj _ (E.symm j).property he')))
  have ho : Surjective f := by
    intro x
    obtain ⟨e, he, r, rfl⟩ := (d.cover x).mp trivial
    refine ⟨G.edge (E ⟨e, he⟩) r, ?_⟩
    rw [fe, E.symm_apply_apply]
  let b := Equiv.ofBijective f ⟨hi, ho⟩
  exact ⟨G, ⟨(hc.homeoOfEquivCompactToT2 (f := b)).symm⟩⟩

end TopologyByExample.GraphRecognition
