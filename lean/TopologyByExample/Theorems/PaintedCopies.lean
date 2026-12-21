/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Data.Fin.Basic
import Mathlib.Data.Fintype.EquivFin

/-!
# Finite multiplicities that distinguish homeomorphisms

Replace each point by a positive finite number of indistinguishable copies.
Over a Kolmogorov space every homeomorphism descends to the original space
and preserves the multiplicities. If the identity is the only homeomorphism
preserving them, the compact-open topology on the homeomorphisms of the
enlarged space is indiscrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.PaintedCopies

variable {Y : Type}

/-- The fibre over each point consists of the original and the prescribed extra copies. -/
def Space (d : Y → ℕ) := Σ y : Y, Fin (d y + 1)

variable {d : Y → ℕ}

/-- Forget the copy number. -/
def project (x : Space d) : Y := x.1

/-- Choose the original copy of each point. -/
def sectionMap (d : Y → ℕ) (y : Y) : Space d := ⟨y, 0⟩

@[simp] theorem project_section (y : Y) : project (sectionMap d y) = y := rfl

theorem surjective : Function.Surjective (project (d := d)) := fun y ↦ ⟨sectionMap d y, rfl⟩

private def fibre (y : Y) : Fin (d y + 1) ≃ {z : Space d // project z = y} where
  toFun i := ⟨⟨y, i⟩, rfl⟩
  invFun z := Fin.cast (congrArg (fun x ↦ d x + 1) z.property) z.val.2
  left_inv _ := rfl
  right_inv := by
    rintro ⟨⟨x, i⟩, hx⟩
    change x = y at hx
    subst x
    rfl

variable [TopologicalSpace Y]

instance : TopologicalSpace (Space d) := .induced project inferInstance

theorem inducing : Topology.IsInducing (project (d := d)) := ⟨rfl⟩

theorem section_continuous : Continuous (sectionMap d) :=
  inducing.continuous_iff.mpr continuous_id

variable [T0Space Y]

theorem same_fibre {x y : Space d} : project x = project y ↔ Inseparable x y :=
  inseparable_iff_eq.symm.trans inducing.inseparable_iff

private theorem image_fibre (e : Space d ≃ₜ Space d) (x y : Space d) :
    project x = project y ↔ project (e x) = project (e y) :=
  same_fibre.trans (e.isInducing.inseparable_iff.symm.trans same_fibre.symm)

theorem project_symm_section (e : Space d ≃ₜ Space d) (y : Y) :
    project (e.symm (sectionMap d (project (e (sectionMap d y))))) = y := by
  refine ((image_fibre e.symm _ (e (sectionMap d y))).mp ?_).trans ?_
  · rfl
  · rw [e.symm_apply_apply, project_section]

/-- The permutation of fibres induced by a homeomorphism. -/
def descend (e : Space d ≃ₜ Space d) : Y ≃ₜ Y where
  toFun y := project (e (sectionMap d y))
  invFun y := project (e.symm (sectionMap d y))
  left_inv := project_symm_section e
  right_inv := project_symm_section e.symm
  continuous_toFun := inducing.continuous.comp (e.continuous.comp section_continuous)
  continuous_invFun := inducing.continuous.comp (e.symm.continuous.comp section_continuous)

/-- The descended homeomorphism preserves the multiplicity at each point. -/
theorem descend_preserves (e : Space d ≃ₜ Space d) (y : Y) : d (descend e y) = d y := by
  let w : {z : Space d // project z = y} ≃ {z : Space d // project z = descend e y} :=
    e.toEquiv.subtypeEquiv fun z ↦ image_fibre e z (sectionMap d y)
  exact Nat.add_right_cancel (m := 1)
    (Fin.equiv_iff_eq.mp ⟨(fibre _).trans (w.symm.trans (fibre _).symm)⟩)

theorem project_apply (h : ∀ f : Y ≃ₜ Y, (∀ y, d (f y) = d y) → ∀ y, f y = y)
    (e : Space d ≃ₜ Space d) (x : Space d) : project (e x) = project x :=
  ((image_fibre e x (sectionMap d (project x))).mp rfl).trans
    (h (descend e) (descend_preserves e) (project x))

/-- If the only multiplicity-preserving homeomorphism is the identity, then
the homeomorphisms of the enlarged space are indistinguishable. -/
theorem indiscrete (h : ∀ f : Y ≃ₜ Y, (∀ y, d (f y) = d y) → ∀ y, f y = y) :
    @IndiscreteTopology (Space d ≃ₜ Space d) (compactOpenHomeoTopology (Space d)) := by
  let : TopologicalSpace (Space d ≃ₜ Space d) := compactOpenHomeoTopology (Space d)
  have hi : Topology.IsInducing
      (Homeomorph.toContinuousMap : (Space d ≃ₜ Space d) → C(Space d, Space d)) := ⟨rfl⟩
  refine IndiscreteTopology.of_forall_inseparable fun e f ↦ hi.inseparable_iff.mp ?_
  exact ContinuousMap.inseparable_coe.mp (inseparable_pi.mpr fun x ↦
    same_fibre.mp ((project_apply h e x).trans (project_apply h f x).symm))

/-- Both group operations are continuous for the indiscrete topology. -/
theorem compactOpen (h : ∀ e : Y ≃ₜ Y, (∀ y, d (e y) = d y) → ∀ y, e y = y) :
    CompactOpenHomeoGroup (Space d) := by
  let : TopologicalSpace (Space d ≃ₜ Space d) := compactOpenHomeoTopology (Space d)
  have : IndiscreteTopology (Space d ≃ₜ Space d) := indiscrete h
  exact ⟨continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩

end TopologyByExample.PaintedCopies
