/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OpenCovers

/-!
# Working with the trace of an internal topology

The subspace family consists of traces of open sets of the model.
A set already contained in the subspace is its own trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

open scoped SetNotation

variable {M : MembershipModel.{u}} {X Y τ σ U V : M.Domain}

theorem Subspace.family (h : Subspace M τ Y σ) : Family M Y σ := by
  intro V hv
  obtain ⟨_, _, e⟩ := (h V).mp hv
  exact fun _ hx => ((e _).mp hx).2

theorem Subspace.of_open (h : Subspace M τ Y σ) (hu : U ∈ τ) (hs : U ⊆ Y) :
    U ∈ σ :=
  (h U).mpr ⟨U, hu, fun _ => ⟨fun hx => ⟨hx, hs _ hx⟩, And.left⟩⟩

variable [M.Has .separation]

theorem Subspace.trace (h : Subspace M τ Y σ) (hu : U ∈ τ) :
    U ∩ Y ∈ σ :=
  (h _).mpr ⟨U, hu, fun _ => mem_meet⟩

variable [M.Has .extensionality]

theorem Subspace.source (h : Subspace M τ Y σ) (hv : V ∈ σ) :
    ∃ U ∈ τ, V = U ∩ Y := by
  obtain ⟨U, hu, e⟩ := (h V).mp hv
  exact ⟨U, hu, ext fun x => (e x).trans mem_meet.symm⟩

omit [M.Has .separation] in
theorem Subspace.unique {σ' : M.Domain} (h : Subspace M τ Y σ) (k : Subspace M τ Y σ') :
    σ = σ' :=
  ext fun _ => (h _).trans (k _).symm

theorem IsTopology.inter (ht : IsTopology M X τ) (hu : U ∈ τ) (hv : V ∈ τ) : U ∩ V ∈ τ := by
  obtain ⟨W, hw, e⟩ := ht.2.2.1 _ hu _ hv
  have he : W = U ∩ V := ext fun _ => (e _).trans mem_meet.symm
  exact he ▸ hw

variable [M.Has .powerset]

/-- All intersections of opens in τ with the subset Y. -/
def traces (τ Y : M.Domain) : M.Domain :=
  M.cut (M.power Y) fun V => ∃ U ∈ τ, Intersection M U Y V

omit [M.Has .extensionality] in
theorem traces_spec (τ Y : M.Domain) : Subspace M τ Y (traces τ Y) := by
  intro V
  refine mem_cut.trans ⟨And.right, fun h => ⟨mem_power.mpr ?_, h⟩⟩
  obtain ⟨_, _, e⟩ := h
  exact fun _ hx => ((e _).mp hx).2

omit [M.Has .powerset] in
theorem Subspace.isTopology (h : Subspace M τ Y σ) (ht : IsTopology M X τ) (hs : Y ⊆ X) :
    IsTopology M Y σ := by
  refine ⟨h.family, (h _).mpr ⟨X, ht.2.1, fun x =>
    ⟨fun hx => ⟨hs _ hx, hx⟩, And.right⟩⟩, ?_, ?_⟩
  · intro A ha B hb
    obtain ⟨U, hu, rfl⟩ := h.source ha
    obtain ⟨V, hv, rfl⟩ := h.source hb
    refine ⟨_, h.trace (ht.inter hu hv), ?_⟩
    intro x
    simp only [SetNotation.mem_inter]
    exact ⟨fun ⟨⟨a, b⟩, c⟩ => ⟨⟨a, c⟩, b, c⟩, fun ⟨⟨a, c⟩, b, _⟩ => ⟨⟨a, b⟩, c⟩⟩
  · intro D hd
    let C := M.cut τ fun U => ∃ V ∈ D, Intersection M U Y V
    have e (U) : U ∈ C ↔ U ∈ τ ∧ ∃ V ∈ D, Intersection M U Y V := mem_cut
    obtain ⟨U, hu, k⟩ := ht.2.2.2 C fun _ hc => ((e _).mp hc).1
    refine ⟨_, h.trace hu, fun x => mem_meet.trans ?_⟩
    constructor
    · rintro ⟨hx, hy⟩
      obtain ⟨W, hw, hxw⟩ := (k _).mp hx
      obtain ⟨_, V, hv, he⟩ := (e W).mp hw
      exact ⟨V, hv, (he _).mpr ⟨hxw, hy⟩⟩
    · rintro ⟨V, hv, hx⟩
      obtain ⟨W, hw, he⟩ := (h V).mp (hd _ hv)
      obtain ⟨hxw, hy⟩ := (he _).mp hx
      exact ⟨(k _).mpr ⟨W, (e W).mpr ⟨hw, V, hv, he⟩, hxw⟩, hy⟩

end Topology

end TopologyByExample.Forcing.MembershipModel
