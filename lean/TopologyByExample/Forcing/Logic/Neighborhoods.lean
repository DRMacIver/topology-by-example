/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Separation
public import TopologyByExample.Forcing.Logic.SetOperations

/-!
# Local arguments in an internal topology

Adherence, the separation of closed sets and the local test for openness
are useful even when there is no internal set of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}} {X τ A x : M.Domain}

theorem Hausdorff.t1 (h : Hausdorff M X τ) : T1 M X τ := by
  intro x hx y hy hne
  obtain ⟨U, hu, hxu, _, _, hyv, e⟩ := h x hx y hy hne
  exact ⟨U, hu, hxu, fun h => e _ h hyv⟩

theorem Closed.mem (h : Closed M X τ A) (hx : x ∈ X) (ha : Adherent M τ A x) : x ∈ A := by
  obtain ⟨U, hu, e⟩ := h
  apply Classical.byContradiction
  intro hn
  obtain ⟨y, hy, hyu⟩ := ha U hu ((e x).mpr ⟨hx, hn⟩)
  exact ((e y).mp hyu).2 hy

theorem CompletelyNormal.normal (h : CompletelyNormal M X τ) : Normal M X τ := by
  intro S hs T ht sc tc disj
  exact h S hs T ht (fun x hx ha => disj x (sc.mem (ht x hx) ha) hx)
    (fun x hx ha => disj x hx (tc.mem (hs x hx) ha))

theorem exists_avoiding (h : ¬Adherent M τ A x) :
    ∃ U ∈ τ, x ∈ U ∧ ∀ y ∈ A, y ∉ U := by
  apply Classical.byContradiction
  intro hn
  refine h fun U hu hx => Classical.byContradiction fun he =>
    hn ⟨U, hu, hx, fun y hy h' => he ⟨y, hy, h'⟩⟩

variable [M.Has .separation]

theorem closed_of_adherent (ht : IsTopology M X τ)
    (h : ∀ x ∈ X, Adherent M τ A x → x ∈ A) : Closed M X τ A := by
  let D := M.cut τ fun U => ∀ a ∈ A, a ∉ U
  have ed (U) : U ∈ D ↔ U ∈ τ ∧ ∀ a ∈ A, a ∉ U := mem_cut
  obtain ⟨U, hu, eu⟩ := ht.2.2.2 D fun _ hd => (mem_cut.mp hd).1
  refine ⟨U, hu, fun x => ⟨fun hx => ⟨ht.1 U hu x hx, ?_⟩, ?_⟩⟩
  · obtain ⟨V, hv, hxv⟩ := (eu x).mp hx
    exact fun ha => ((ed V).mp hv).2 x ha hxv
  · rintro ⟨hx, hno⟩
    apply Classical.byContradiction
    intro hn
    apply hno
    apply h _ hx
    intro V hv hxv
    apply Classical.byContradiction
    intro he
    exact hn ((eu x).mpr ⟨V, (ed V).mpr ⟨hv, fun y hy hyv => he ⟨y, hy, hyv⟩⟩, hxv⟩)

theorem IsTopology.open_of_local [M.Has .extensionality] (ht : IsTopology M X τ)
    (h : ∀ x ∈ A, ∃ V ∈ τ, x ∈ V ∧ V ⊆ A) : A ∈ τ := by
  let D := M.cut τ fun U => U ⊆ A
  have ed (V) : V ∈ D ↔ V ∈ τ ∧ V ⊆ A := mem_cut
  obtain ⟨U, hu, e⟩ := ht.2.2.2 D fun _ hv => ((ed _).mp hv).1
  have eu : U = A := by
    apply ext
    intro x
    refine (e x).trans ⟨fun ⟨V, hv, hx⟩ => ((ed V).mp hv).2 x hx, ?_⟩
    intro hx
    obtain ⟨V, hv, hxv, hs⟩ := h _ hx
    exact ⟨V, (ed _).mpr ⟨hv, hs⟩, hxv⟩
  exact eu ▸ hu

end Topology

end TopologyByExample.Forcing.MembershipModel
