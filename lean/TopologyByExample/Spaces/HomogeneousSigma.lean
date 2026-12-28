/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Data.Set.Countable

/-!
# Σ-products based at a projection

The coordinates are indexed by X × I, and the base tuple is the first
projection. Several arguments work for any base in a power of X.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*}

/-- Coordinates at which a tuple differs from its base. -/
def support (b x : A → X) : Set A := {i | x i ≠ b i}

/-- The subspace of tuples differing from b on a countable set. -/
def sigmaSet (b : A → X) : Set (A → X) := {x | (support b x).Countable}

/-- The Σ-product with each point of the factor repeated on a full fibre. -/
abbrev Space (X I : Type*) := ↥(sigmaSet (Prod.fst : X × I → X))

/-- The base tuple of the Σ-product. -/
def base (b : A → X) : sigmaSet b :=
  ⟨b, countable_empty.mono (fun _ h ↦ (h rfl).elim)⟩

instance (b : A → X) : Nonempty (sigmaSet b) := ⟨base b⟩

variable {b : A → X}

/-- Changing countably many coordinates preserves membership. -/
theorem modify (x : sigmaSet b) {y : A → X} {D : Set A} (hD : D.Countable)
    (h : ∀ i ∉ D, y i = x.val i) : y ∈ sigmaSet b := by
  have hx : (support b x.val).Countable := x.property
  apply (hD.union hx).mono
  intro i hi
  exact or_iff_not_imp_left.mpr fun hn he ↦ hi ((h i hn).trans he)

/-- Evaluation on a coordinate of the Σ-product. -/
def project (i : A) (x : sigmaSet b) := x.val i

open Classical in
/-- Vary one coordinate through the entire factor. -/
def line (x : sigmaSet b) (i : A) (a : X) : sigmaSet b :=
  ⟨Function.update x.val i a, modify x (countable_singleton i)
    fun _ hi ↦ Function.update_of_ne hi _ _⟩

open Classical in
theorem project_line (x : sigmaSet b) (i : A) (a : X) : project i (line x i a) = a :=
  Function.update_self ..

open Classical in
theorem line_project (x : sigmaSet b) (i : A) : line x i (project i x) = x :=
  Subtype.ext (Function.update_eq_self ..)

theorem surjective_project (i : A) : Function.Surjective (project (b := b) i) :=
  fun a ↦ ⟨line (base b) i a, project_line ..⟩

variable [TopologicalSpace X]

theorem continuous_project (i : A) : Continuous (project (b := b) i) :=
  (continuous_apply i).comp continuous_subtypeVal

open Classical in
theorem continuous_line (x : sigmaSet b) (i : A) : Continuous (line x i) :=
  ((continuous_update (A := fun _ ↦ X) i).comp
    ((continuous_const (y := x.val)).prodMk continuous_id)).subtype_mk _

theorem embedding_line (x : sigmaSet b) (i : A) : IsEmbedding (line x i) :=
  Function.LeftInverse.isEmbedding (project_line x i) (continuous_project i) (continuous_line x i)

end TopologyByExample.HomogeneousSigma
