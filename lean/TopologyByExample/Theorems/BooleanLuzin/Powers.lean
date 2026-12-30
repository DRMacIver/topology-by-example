/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanLuzin.Basic
public import TopologyByExample.Theorems.BooleanLuzin.Selection
public import TopologyByExample.Theorems.BooleanTrace.Rothberger
public import TopologyByExample.Spaces.MichaelSelection

/-!
# Finite powers and countable powers of clopen refinements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

open BooleanTrace MichaelModification CoverGames

variable {A : Type} [TopologicalSpace A] (q : Direction A) {S : Set A}

/-- Every refined neighbourhood contains the trace of an ordinary
open set whose closure contains the original point. -/
theorem hasOpenShadows (S : Set A) : HasOpenShadows (project (q := q) (S := S)) := by
  intro U hu x hx
  obtain ⟨V, hv, hm, hs⟩ := (model q S).isOpen_iff.mp hu _ hx
  exact ⟨V, hv, mem_closure hm, fun _ hy ↦ hs (mem_trace hv hy)⟩

/-- Projecting a point onto the original set is a continuous surjection. -/
theorem projection [RegularSpace A] (S : Set A) :
    Continuous (fun x : Space q S ↦ x.val) ∧ Surjective (fun x : Space q S ↦ x.val) :=
  ⟨continuous_project.subtype_mk _, fun x ↦ ⟨⟨x⟩, rfl⟩⟩

/-- A countable dense subset of the ambient space which lies in the
chosen set stays dense for the refinement. -/
theorem dense_preimage {D : Set A} (hd : Dense D) (hs : D ⊆ S) :
    Dense ((project (q := q) (S := S)) ⁻¹' D) := by
  intro x
  refine (model q S).mem_closure_iff.mpr fun V hv hx ↦ ?_
  obtain ⟨a, ha, hm⟩ := hd.inter_open_nonempty V hv (nonempty_of_mem hx)
  exact ⟨⟨⟨a, hs hm⟩⟩, mem_trace hv ha, hm⟩

/-- Separability is retained when the chosen set contains a countable
dense subset of the original space. -/
theorem separable {D : Set A} (hc : D.Countable) (hd : Dense D) (hs : D ⊆ S) :
    SeparableSpace (Space q S) :=
  ⟨⟨_, hc.preimage project_injective, dense_preimage q hd hs⟩⟩

variable [SecondCountableTopology A]

/-- For a set generic in finite powers, each finite power of the
refinement has hereditary Rothberger selection. -/
theorem single (hg : Generic S) (n : ℕ) : Single (Fin n → Space q S) := by
  obtain ⟨x, hx, rfl⟩ := hg
  exact single_of_generic hx project_injective
    (by rintro _ ⟨y, rfl⟩; exact y.val.property) (hasOpenShadows q _) n

/-- Every subspace of every finite power is Rothberger. -/
theorem rothberger_subspace (hg : Generic S) (n : ℕ) (T : Set (Fin n → Space q S)) :
    Wins .point .one .sequence T :=
  Single.subspace (single q hg n) T

/-- The refinement is ω-Rothberger. -/
theorem omegaRothberger (hg : Generic S) : Wins .omega .one .sequence (Space q S) :=
  Single.omega (single q hg)

/-- The refinement is hereditarily Lindelöf. -/
theorem hereditarilyLindelof (hg : Generic S) : HereditarilyLindelofSpace (Space q S) :=
  Single.hereditarilyLindelof (Single.of_power (single q hg))

/-- Even the countable power is hereditarily Lindelöf. -/
theorem countablePower (hg : Generic S) : HereditarilyLindelofSpace (ℕ → Space q S) :=
  Single.countablePower (single q hg)

/-- An injection into the range of a generic sequence whose neighbourhoods admit
ordinary open sets makes every subspace of every finite power Rothberger. -/
theorem rothberger_of_generic {Y : Type} [TopologicalSpace Y] {e : Y → A}
    {x : OmegaOne → A} (hx : LuzinPair.TailGeneric x) (he : Injective e)
    (hs : range e ⊆ range x) (h : HasOpenShadows e) (n : ℕ) (T : Set (Fin n → Y)) :
    Wins .point .one .sequence T :=
  Single.subspace (single_of_generic hx he hs h n) T

end TopologyByExample.BooleanLuzin
