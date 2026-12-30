/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.GoodHat

/-!
# Reserving one row of an independent matrix for a regularizing family

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

open scoped Filter
open Order

variable {κ : Cardinal.{0}} {I X L C : Type} {H : Hat L C}
  {A : WeakPPoints.Matrix (Option I) X L C}

/-- Keep all rows except the one reserved for the finite lists. -/
def rows (A : WeakPPoints.Matrix (Option I) X L C) : WeakPPoints.Matrix I X L C :=
  ⟨fun i ↦ A.tag (some i), fun i ↦ A.entry (some i)⟩

theorem reserve_row (h : A.Independent κ H) (s : Finset C)
    (d : Finset I) (g : I → Test H) :
    κ ≤ #({x | s ⊆ A.tag none x} ∩ (rows A).box d g : Set X) := by
  classical
  let t : Option I → Test H := fun i ↦ i.elim ⟨∅, s, allowed_empty H s⟩ g
  apply (h.large (insert none (d.image some)) t).trans
  apply mk_le_mk_of_subset
  intro x hx
  have he : A.tag none x = s := (hx none (Finset.mem_insert_self ..)).1
  exact ⟨he.ge, fun i hi ↦ hx (some i) (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hi))⟩

theorem rows_independent (h : A.Independent κ H) : (rows A).Independent κ H := by
  constructor
  · exact fun d g ↦ (reserve_row h ∅ d g).trans (mk_le_mk_of_subset inter_subset_right)
  · exact fun i ↦ h.small (some i)

/-- Demand that every colour be seen in the reserved row. The remaining
rows are still independent over the resulting filter. -/
theorem regular_start (h : A.Independent κ H) (hr : κ.IsRegular) :
    ∃ F : Filter X, F ≤ cocardinal X hr ∧ (rows A).Active H F Set.univ ∧
      ∀ i, {x | i ∈ A.tag none x} ∈ F := by
  classical
  let T (s : Finset C) := {x | s ⊆ A.tag none x}
  let G (s : Finset C) := cocardinal X hr ⊓ 𝓟 (T s)
  have ha (s) : (rows A).Active H (G s) Set.univ := by
    intro d _ g
    unfold G
    rw [inf_assoc, inf_principal]
    exact cocardinal_inf_principal_neBot_iff.mpr (reserve_row h s d g)
  have hd : Antitone G := fun _ _ hs ↦ inf_le_inf_left _ (principal_mono.mpr fun _ h ↦ hs.trans h)
  refine ⟨⨅ s, G s, (iInf_le _ ∅).trans inf_le_left, Matrix.Active.directed ha hd.directed_ge,
    fun i ↦ ?_⟩
  apply ((iInf_le G {i}).trans (show G {i} ≤ 𝓟 (T {i}) from inf_le_right))
  exact fun x hx ↦ hx (Finset.mem_singleton_self i)

end

end TopologyByExample.StarUltrafilters
