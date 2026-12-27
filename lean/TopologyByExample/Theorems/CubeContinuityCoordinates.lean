/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductDenseSections
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Countable dependence at points of continuity in a cube

For a function from a compact cube to a Hausdorff space with a Gδ
diagonal, countably many coordinates determine its values on the
set of points where it is continuous. Use the dense sections lemma
on pairs of points, then the Baire theorem on each fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.ProductCoordinates

variable {J Z : Type*} [TopologicalSpace Z] [T2Space Z]

/-- The values of an arbitrary function at its points of continuity
in a cube are determined by countably many coordinates if the target
is Hausdorff with a Gδ diagonal. -/
theorem countable_of_continuousAt (g : (J → I) → Z)
    (hg : IsGδ (diagonal Z)) :
    ∃ M : Set J, M.Countable ∧ ∀ x y, ContinuousAt g x → ContinuousAt g y →
      EqOn x y M → g x = g y := by
  rcases isEmpty_or_nonempty J with h | h
  · exact ⟨∅, countable_empty, fun x y _ _ _ ↦ congrArg g (Subsingleton.elim x y)⟩
  obtain ⟨U, hu, hu'⟩ := hg.eq_iInter_nat
  let pair (x y : J → I) (i : J) := (x i, y i)
  let l (p : J → I × I) (i : J) := (p i).1
  let r (p : J → I × I) (i : J) := (p i).2
  let G (p : J → I × I) := (g (l p), g (r p))
  have hl : Continuous l := continuous_pi fun i ↦ (continuous_apply i).fst
  have hr : Continuous r := continuous_pi fun i ↦ (continuous_apply i).snd
  have hc (x y) (hx : ContinuousAt g x) (hy : ContinuousAt g y) :
      ContinuousAt G (pair x y) :=
    (hx.comp (f := l) (x := pair x y) hl.continuousAt).prodMk
      (hy.comp (f := r) (x := pair x y) hr.continuousAt)
  let W (n : ℕ) := interior (G ⁻¹' U n)
  have ho (n) : IsOpen (W n) := isOpen_interior
  obtain ⟨i⟩ := ‹Nonempty J›
  obtain ⟨M, hs, hm, hd⟩ :=
    exists_dense_sections (fun _ : J ↦ W) (fun _ ↦ ho) (countable_singleton i)
  refine ⟨M, hm, fun x y hx hy he ↦ ?_⟩
  let u := project M (pair x y)
  have hux : project M (pair x x) = u :=
    funext fun j ↦ Prod.ext rfl (he j.property)
  have h (n) : Dense (replace M u ⁻¹' W n) := by
    rw [← hux]
    refine hd i (hs rfl) n (pair x x) (mem_interior_iff_mem_nhds.mpr
      ((hc x x hx hx).preimage_mem_nhds ((hu n).mem_nhds ?_)))
    exact mem_iInter.mp (hu' ▸ (show G (pair x x) ∈ diagonal Z from rfl)) n
  have hd' := dense_iInter_of_isOpen_nat
    (fun n ↦ (ho n).preimage (continuous_replace M u)) h
  by_contra hn
  have hv : G (pair x y) ∈ (diagonal Z)ᶜ := hn
  have hh := (hc x y hx hy).preimage_mem_nhds (isClosed_diagonal.isOpen_compl.mem_nhds hv)
  obtain ⟨V, hv, hvo, hp⟩ := mem_nhds_iff.mp hh
  have hp' : replace M u (pair x y) ∈ V := by unfold u; rwa [replace_project]
  obtain ⟨p, hpw, hpv⟩ := hd'.exists_mem_open (hvo.preimage (continuous_replace M u))
    ⟨pair x y, hp'⟩
  apply hv hpv
  rw [hu']
  exact mem_iInter.mpr fun n ↦ show replace M u p ∈ G ⁻¹' U n from
    interior_subset (show replace M u p ∈ W n from mem_iInter.mp hpw n)

end TopologyByExample.ProductCoordinates
