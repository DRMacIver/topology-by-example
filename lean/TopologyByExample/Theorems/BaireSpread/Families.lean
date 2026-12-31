/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.Regions
public import TopologyByExample.Theorems.SpreadClosures
import Mathlib.Tactic.TypeStar

/-!
# Families of nonempty open sets

We shall select open sets together with points lying in them. For each
family of possible open sets we want a countable sample such that the
sample still offers choices after we require finitely many suitably
chosen points to lie outside the closure of the chosen open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BaireSpread

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A possible open set. -/
abbrev Label (X : Type u) [TopologicalSpace X] :=
  {U : Set X // IsOpen U ∧ U.Nonempty}

/-- The open exterior of a label. -/
def ext (a : Label X) : Set X := (closure a.val)ᶜ

theorem open_ext (a : Label X) : IsOpen (ext a) := isClosed_closure.isOpen_compl

/-- The labels whose exteriors contain a given point. -/
def side (x : X) : Set (Label X) := {a | x ∈ ext a}

/-- A countable cover by families satisfying a predicate. -/
def Covered (P : Set (Label X) → Prop) : Prop :=
  ∃ C : Set (Set (Label X)), C.Countable ∧ (∀ F ∈ C, P F) ∧
    ∀ a, ∃ F ∈ C, a ∈ F

/-- Countably many nonempty opens refining the closures of a given family. -/
def Bounded (F : Set (Label X)) : Prop :=
  ∃ C : Set (Label X), C.Countable ∧ ∀ a ∈ F, ∃ W ∈ C, W.val ⊆ closure a.val

theorem bounded_of_cover (h : Covered (Bounded (X := X))) :
    ChoquetSpread.Small (univ : Set X) := by
  obtain ⟨C, hc, hC, hu⟩ := h
  have : Countable C := hc.to_subtype
  choose D hd he using fun F : C ↦ hC F F.property
  let T := ⋃ F, D F
  refine ⟨Subtype.val '' T, (countable_iUnion hd).image _, ?_, ?_⟩
  · rintro _ ⟨a, _, rfl⟩
    exact a.property
  intro U ho hn _
  obtain ⟨F, hf, hfu⟩ := hu ⟨U, ho, hn⟩
  obtain ⟨W, hw, hs⟩ := he ⟨F, hf⟩ _ hfu
  exact ⟨W, mem_image_of_mem _ (mem_iUnion.mpr ⟨⟨F, hf⟩, hw⟩), hs⟩

/-- Conditions on a class of families used in the forcing argument. -/
structure Selection (X : Type u) [TopologicalSpace X] where
  /-- A property preserved when restricting the choices to avoid a generic point. -/
  good : Set (Label X) → Prop
  /-- One available choice does not suffice. -/
  one : ∀ u, ¬ good {u}
  /-- Avoid every named family lacking this property. -/
  noCover : ¬ Covered fun F ↦ ¬ good F
  /-- A choice is available. -/
  nonempty : ∀ F, good F → F.Nonempty
  /-- A countable sample suffices. -/
  sample : ∀ F, good F → ∃ S ⊆ F, S.Countable ∧ good S
  /-- Restricting the sample to avoid a generic point preserves its property. -/
  restrict : ∀ F, good F → ∃ D : Set (Set X), D.Countable ∧
    (∀ W ∈ D, IsOpen W ∧ Dense W) ∧ ∀ x ∈ ⋂₀ D, good (F ∩ side x)

/-- A countable dense subunion, using the covering property for open closures. -/
theorem countable_dense [CountableSpread X] (hp : SetTheory.PFA) {ι : Type*}
    (V : ι → Set X) (ho : ∀ i, IsOpen (V i)) (hd : Dense (⋃ i, V i)) :
    ∃ S : Set ι, S.Countable ∧ Dense (⋃ i ∈ S, V i) := by
  obtain ⟨S, hs, h⟩ := NoS.pfa_closures hp V ho
  have hi : (⋃ i, V i) ⊆ closure (⋃ i ∈ S, V i) := by
    refine h.trans (iUnion₂_subset fun i hi ↦ closure_mono ?_)
    exact subset_iUnion₂_of_subset i hi Subset.rfl
  exact ⟨S, hs, fun x ↦ closure_minimal hi isClosed_closure (hd x)⟩

end TopologyByExample.BaireSpread
