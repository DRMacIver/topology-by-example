/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Rules
public import TopologyByExample.Forcing.Constructible.Axioms
public import TopologyByExample.Forcing.Iteration.PowerBounds

/-!
# The internal table of canonical names

The transfinite recursion runs entirely in the original model.
Use a default off the valid inputs, so that no stage of the construction
presupposes a preservation theorem for later stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- The selection for one step exists even for malformed inputs. -/
theorem exists_step (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V) (hi : i ∈ V) (hf : f ∈ V) :
    ∃ a ∈ V, Select V (Rule Φ V E T i f) a :=
  CaptureCanonical.select (((((definable (rule Φ)).spec he).spec ht).spec hi).spec hf)

/-- The operation on arbitrary arguments used in the recursion. -/
def step (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V) (i f : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if h : i ∈ V ∧ f ∈ V then (exists_step Φ he ht h.1 h.2).choose else ∅

/-- The operation selects a canonical solution in the model. -/
theorem step_spec (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V) (hi : i ∈ V) (hf : f ∈ V) :
    step Φ he ht i f ∈ V ∧ Select V (Rule Φ V E T i f) (step Φ he ht i f) := by
  unfold step
  rw [dite_eq_left (show i ∈ V ∧ f ∈ V from ⟨hi, hf⟩)]
  exact (exists_step Φ he ht hi hf).choose_spec

/-- The operation is internal. -/
theorem step_mem (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V) :
    ∀ i ∈ V, ∀ f ∈ V, step Φ he ht i f ∈ V := fun _ hi _ hf ↦ (step_spec Φ he ht hi hf).1

/-- Definability of the operation. -/
theorem step_def (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V) :
    Definable3 V fun i f a ↦ a = step Φ he ht i f := by
  have h : Uniform.{u} fun V _ ρ ↦ Select V (Rule Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) (ρ 4) := by
    refine (selection (S := fun V _ ρ ↦ Rule Φ V (ρ 1) (ρ 2) (ρ 3) (ρ 4)) ?_).reindex
      (fun | 0 => 4 | n + 1 => n)
    exact (rule Φ).reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 0)
  refine (((definable h).spec he).spec ht).of_iff fun ρ hρ ↦ ?_
  have hv := step_spec Φ he ht (hρ 0) (hρ 1)
  change Select V (Rule Φ V E T (ρ 0) (ρ 1)) (ρ 2) ↔ ρ 2 = step Φ he ht (ρ 0) (ρ 1)
  exact ⟨fun hw ↦ Select.unique (hρ 2) hv.1 hw hv.2, fun hw ↦ hw.symm ▸ hv.2⟩

/-- The name at the given cut. -/
def atCut (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V) := wfRec (step Φ he ht)

/-- The table of all names strictly before a cut. -/
def table (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V) := wfRecGraph (step Φ he ht)

variable (Φ : Recipe.{u}) (he : E ∈ V) (ht : T ∈ V)

/-- Each entry belongs to the original model. -/
theorem atCut_mem (hi : i ∈ V) : atCut Φ he ht i ∈ V :=
  wfRec_mem (step_mem Φ he ht) (step_def Φ he ht) hi

/-- The table belongs to the original model. -/
theorem table_mem (hi : i ∈ V) : table Φ he ht i ∈ V :=
  wfRecGraph_mem (step_mem Φ he ht) (step_def Φ he ht) hi

/-- The entry at each earlier cut. -/
theorem table_apply (hj : j ∈ i) : apply (table Φ he ht i) j = atCut Φ he ht j :=
  apply_eq_of_mem (csIter_isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨_, hj, rfl⟩)

/-- Each step with a unique answer in the model has that answer as its name. -/
theorem apply_step (hi : i ∈ V)
    (hu : ∃! a, a ∈ V ∧ Rule Φ V E T i (table Φ he ht i) a) :
    Rule Φ V E T i (table Φ he ht i) (atCut Φ he ht i) := by
  obtain ⟨a, ha, hu⟩ := hu
  have hol := step_spec Φ he ht hi (table_mem Φ he ht hi)
  have hv : Select V (Rule Φ V E T i (table Φ he ht i)) a := by
    intro z hz
    constructor
    · exact fun h ↦ ⟨a, ha.1, ha.2, h, fun y hy hy' ↦ by rw [hu _ ⟨hy, hy'⟩]; exact lt_irrefl _⟩
    rintro ⟨x, hx, hx', h, -⟩
    rwa [hu _ ⟨hx, hx'⟩] at h
  have heq := Select.unique hol.1 ha.1 hol.2 hv
  unfold atCut
  rw [wfRec_eq, show step Φ he ht i (wfRecGraph (step Φ he ht) i) = a from heq]
  exact ha.2

end TopologyByExample.Forcing.CaptureStages
