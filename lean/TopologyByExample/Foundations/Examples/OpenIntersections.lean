/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations

/-!
# Adding a property using only public imports

The transfer theorem works at any specified index set. Supplying the model's
natural numbers specialises it to ω-indexed intersections. Existence of ω
and of the subspace topology is separate from the transfer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations.Examples.Intersections

open MembershipModel.Topology

/-- Closure under intersections of internal sequences of opens, indexed by w.
The carrier is included explicitly so that the convention also works for empty indices. -/
def OpenIntersections (M : MembershipModel.{u}) (w X τ : M.Domain) : Prop :=
  ∀ f, M.Maps w τ f → ∃ U ∈ τ, ∀ x, x ∈ U ↔ x ∈ X ∧
    ∀ i ∈ w, ∀ V, M.Edge f i V → x ∈ V

derive_membership OpenIntersections
derive_forcing OpenIntersections

variable {M : MembershipModel.{u}} {w X τ Y σ : M.Domain}

/-- An open set in an open subspace is already open in the ambient space. -/
theorem ambient [M.Has .extensionality] (ht : IsTopology M X τ)
    (hy : Y ∈ τ) (hs : Subspace M τ Y σ) : σ ⊆ τ := by
  intro V hv
  obtain ⟨U, hu, trace⟩ := (hs V).mp hv
  obtain ⟨W, hw, inter⟩ := ht.2.2.1 U hu Y hy
  have e : W = V := MembershipModel.ext fun x => (inter x).trans (trace x).symm
  exact e ▸ hw

/-- Retain the same sequence. No choice of ambient representatives is required. -/
theorem open_subspace [M.Has .extensionality] [M.Has .pairing]
    (ht : IsTopology M X τ) (hy : Y ∈ τ) (hs : Subspace M τ Y σ)
    (h : OpenIntersections M w X τ) : OpenIntersections M w Y σ := by
  intro f hf
  have seq : M.Maps w τ f := hf.retarget fun _ _ e => ambient ht hy hs _ (hf.target e)
  obtain ⟨U, hu, e⟩ := h f seq
  obtain ⟨V, _, trace⟩ := ht.2.2.1 U hu Y hy
  refine ⟨V, (hs V).mpr ⟨U, hu, trace⟩, fun x => ?_⟩
  rw [trace, e]
  exact ⟨fun p => ⟨p.2, p.1.2⟩, fun p => ⟨⟨ht.1 _ hy _ p.1, p.2⟩, p.1⟩⟩

derive_law open_subspace
derive_forcing_law open_subspace as forced_open_subspace
register_requirements openSubspace.formula from [openSubspace.proof]

example : openSubspace.assumptions = [.extensionality, .pairing] := rfl

/-- Specialise the arbitrary index set to the model's own ω. -/
theorem omega_intersections [M.Has .extensionality] [M.Has .pairing]
    (ht : IsTopology M X τ) (hy : Y ∈ τ) (hs : Subspace M τ Y σ)
    (h : ∀ n, M.Naturals n → OpenIntersections M n X τ) :
    ∀ n, M.Naturals n → OpenIntersections M n Y σ :=
  fun n hn => open_subspace ht hy hs (h n hn)

derive_law omega_intersections
derive_forcing_law omega_intersections as forced_omega_intersections

end TopologyByExample.Foundations.Examples.Intersections
