/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Cantor
public import TopologyByExample.Forcing.Logic.FiniteChoice

/-!
# Implications of the Fréchet–Urysohn property

The range of a sequence injects into ω by first occurrence. A
sequentially closed set in a Fréchet–Urysohn space contains every
adherent point. Neither argument takes a family of choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w X τ A : M.Domain}

theorem FrechetUrysohn.countablyTight (h : FrechetUrysohn M w X τ) (hw : M.Naturals w) :
    CountablyTight M w X τ := by
  intro A hs x hx ha
  obtain ⟨f, hf, he⟩ := h A hs x hx ha
  let B := M.cut A fun y => ∃ i ∈ w, M.Edge f i y
  have eb (y) : y ∈ B ↔ y ∈ A ∧ ∃ i ∈ w, M.Edge f i y := mem_cut
  refine ⟨B, fun _ hb => (mem_cut.mp hb).1, hf.countable_image hw
    (BoundedBy.of_subset (subset_refl _)) (fun y hy => ((eb y).mp hy).2), ?_⟩
  intro U hu hxu
  obtain ⟨i, hi, y, hy, hey⟩ :=
    OnTail.exists (P := fun i => ValueIn M f i U) (he U hu hxu) (cofinal_self hw)
  exact ⟨y, (eb y).mpr ⟨hf.target hey, i, hi, hey⟩, hy⟩

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .powerset] [M.Has .union] in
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

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .powerset] [M.Has .union] in
theorem FrechetUrysohn.sequential (h : FrechetUrysohn M w X τ) (ht : IsTopology M X τ) :
    Sequential M w X τ := by
  intro A ha hc
  apply closed_of_adherent ht
  intro x hx he
  obtain ⟨f, hf, hconv⟩ := h A ha x hx he
  exact hc f hf x hx hconv

end Topology

end TopologyByExample.Forcing.MembershipModel
