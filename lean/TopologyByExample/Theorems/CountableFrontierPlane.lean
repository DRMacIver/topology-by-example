/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Clopen separation in a refinement of the plane

If the image of each closed set differs from its ordinary closure by at most countably
many points, no clopen set separates the inverse images of two parallel vertical lines.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CHScattered

/-- In a bijective planar refinement with countable closure differences, the vertical lines
at zero and one cannot be separated by a clopen set. -/
theorem no_clopen_between_lines {X : Type*} [TopologicalSpace X] (f : X → ℝ × ℝ)
    (hf : Function.Bijective f)
    (hclosed : ∀ F : Set X, IsClosed F → (closure (f '' F) \ f '' F).Countable) :
    ¬ ∃ C : Set X, IsClopen C ∧ {x | (f x).1 = 0} ⊆ C ∧ Disjoint C {x | (f x).1 = 1} := by
  rintro ⟨C, hC, h0, h1⟩
  let S := f '' C
  have hSc : (closure Sᶜ \ Sᶜ).Countable := by
    simpa only [S, image_compl_eq hf] using hclosed Cᶜ hC.compl.isClosed
  have hfront : (frontier S).Countable := by
    apply ((hclosed C hC.isClosed).union hSc).mono
    rw [frontier_eq_closure_inter_closure]
    intro x hx
    by_cases hs : x ∈ S
    · exact Or.inr ⟨hx.2, fun hn ↦ hn hs⟩
    · exact Or.inl ⟨hx.1, hs⟩
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ Prod.snd '' frontier S := by
    by_contra! h
    exact Set.not_countable_univ ((hfront.image Prod.snd).mono (fun r _ ↦ h r))
  have hoff (c : ℝ) : (c, r) ∈ (frontier S)ᶜ :=
    fun h ↦ hr ⟨(c, r), h, rfl⟩
  obtain ⟨x, hx⟩ := hf.surjective (0, r)
  have hxs : (0, r) ∈ S := ⟨x, h0 (by change (f x).1 = 0; rw [hx]), hx⟩
  have hys : (1, r) ∉ S := by
    rintro ⟨z, hz, hz'⟩
    exact disjoint_left.mp h1 hz (show (f z).1 = 1 by rw [hz'])
  have hcover := (compl_frontier_eq_union_interior (s := S)).le
  have hd : Disjoint (interior S) (interior Sᶜ) :=
    disjoint_compl_right.mono interior_subset interior_subset
  have hc := hfront.isConnected_compl_of_one_lt_rank (by
    rw [rank_prod', CommSemiring.rank_self]
    exact_mod_cast (by decide : 1 < 1 + 1))
  have hxint := (hcover (hoff 0)).resolve_right (fun h ↦ interior_subset h hxs)
  have hsub := hc.isPreconnected.subset_left_of_subset_union
    isOpen_interior isOpen_interior hd hcover ⟨_, hoff 0, hxint⟩
  exact hys (interior_subset (hsub (hoff 1)))

end TopologyByExample.CHScattered
