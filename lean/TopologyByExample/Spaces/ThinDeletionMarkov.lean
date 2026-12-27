/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionPerfect
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A Markov strategy would miss a point

Each relatively compact subset of the refinement meets an old
nowhere dense set in only finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal CoverGames IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem relative_finite {A : Set (Space X κ)} {F : Set X}
    (ha : ∀ U : Set (Set (Space X κ)), Legal .point U →
      ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) (hn : IsNowhereDense F) :
    (toBase '' A ∩ F).Finite := by
  classical
  by_contra hi
  obtain ⟨D, hs, hc, hd⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨p, -⟩ := hd.nonempty
  have : Nonempty X := ⟨p⟩
  let V (x : X) := (toBase (J := ideal X κ) ⁻¹' (D \ {x}))ᶜ
  have hl : Legal .point (range V) := by
    refine ⟨range_nonempty _, ?_, fun he ↦ (he rfl).elim, ?_⟩
    · exact forall_mem_range.mpr fun _ ↦ (isClosed_of_mem
        (countable_mem (hn.mono (sdiff_subset.trans (hs.trans inter_subset_right)))
          (hc.mono sdiff_subset))).isOpen_compl
    · rintro _ ⟨x, rfl⟩
      exact ⟨_, ⟨toBase x, rfl⟩, singleton_subset_iff.mpr fun h ↦ h.2 rfl⟩
  obtain ⟨U, hu, hf, hcov⟩ := ha _ hl
  choose! g hg using fun u (h : u ∈ U) ↦ hu h
  refine hd ((hf.image g).subset fun y hy ↦ ?_)
  obtain ⟨x, hx, rfl⟩ := (hs hy).1
  obtain ⟨u, hm, hxu⟩ := hcov hx
  rw [← hg _ hm] at hxu
  exact ⟨_, hm, (show toBase x = g u from by_contra fun h ↦ hxu ⟨hy, h⟩).symm⟩

theorem no_markov [PolishSpace X] [Uncountable X] :
    ¬Wins .point .fin .current (Space X κ) := by
  intro h
  obtain ⟨F, hn, he, -⟩ := large_set X
  obtain ⟨S, hS, hs⟩ := (sigmaRelative_of_markov h).out
  have hc := countable_iUnion fun n ↦ (relative_finite (hs n) hn).countable
  rw [← iUnion_inter, ← image_iUnion, hS, image_univ, toBase.surjective.range_eq,
    univ_inter] at hc
  exact aleph0_lt_continuum.not_ge (he.ge.trans (le_aleph0_iff_set_countable.mpr hc))

end TopologyByExample.ThinDeletion
