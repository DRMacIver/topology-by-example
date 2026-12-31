/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Topology
public import TopologyByExample.Theorems.SplitLuzin.Fibre
public import TopologyByExample.Theorems.CountableDeletionGames

/-!
# The closed projection of the split refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

open CountableDeletion CoverGames

variable {S : Set ℝ}

/-- Forget the side, retaining the countable deletions on the labels. -/
def project (x : Twin S) : CountableDeletion S := mk x.label

theorem continuous_project : Continuous (project (S := S)) := by
  refine continuous_def.mpr fun U ho ↦ open_iff.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hxv, C, hc, hs⟩ := isOpenIff.mp ho _ hx
  refine ⟨V, C, hv, hxv, hc, ?_⟩
  rintro _ (rfl | ⟨hy, -, hy'⟩)
  · exact hx
  exact hs _ hy hy'

theorem continuous_label : Continuous (Twin.label (S := S)) :=
  continuousOut.comp continuous_project

theorem closed_project : IsClosedMap (project (S := S)) := by
  refine closed_iff.mpr fun U ho ↦ isOpenIff.mpr fun a ha ↦ ?_
  have h (b : Bool) : (⟨out a, b⟩ : Twin S) ∈ U := ha _ rfl
  obtain ⟨V, C, hv, hxv, hc, hs⟩ := open_iff.mp ho _ (h false)
  obtain ⟨W, D, hw, hxw, hd, ht⟩ := open_iff.mp ho _ (h true)
  refine ⟨V ∩ W, hv.inter hw, ⟨hxv, hxw⟩, C ∪ D, hc.union hd, ?_⟩
  rintro y ⟨hyv, hyw⟩ hn z rfl
  rcases lt_trichotomy z.label.val (out a).val with hlt | he | hgt
  · exact hs (.inr ⟨hyv, hlt, fun h ↦ hn (.inl h)⟩)
  · have he' : project z = a := congrArg (mk (X := S)) (Subtype.ext he)
    exact ha _ he'
  exact ht (.inr ⟨hyw, hgt, fun h ↦ hn (.inr h)⟩)

theorem fibre_finite (a : CountableDeletion S) : (project ⁻¹' {a}).Finite := by
  refine (finite_range (fun b ↦ (⟨out a, b⟩ : Twin S))).subset ?_
  rintro ⟨y, b⟩ (h : project _ = a)
  exact ⟨b, h ▸ rfl⟩

theorem fibres (E : Set S) (he : E.Countable) :
    (Twin.label ⁻¹' E : Set (Twin S)).Countable := by
  refine (he.biUnion fun a _ ↦ (fibre_finite (mk a)).countable).mono ?_
  exact fun x hx ↦ mem_iUnion₂.mpr ⟨x.label, hx, rfl⟩

/-- For second countable label spaces, ω-selection passes to the split
countable-deletion refinement. -/
theorem selection {r : Size} (h : Wins .omega r .sequence S) :
    Wins .omega r .sequence (Twin S) :=
  transfer closed_project fibre_finite (omega_selection h)

end TopologyByExample.SplitLuzin
