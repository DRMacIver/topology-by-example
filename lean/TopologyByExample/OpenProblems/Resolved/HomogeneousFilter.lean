/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.JournalFollowUps
import TopologyByExample.OpenProblems.Resolved.PathCuts
import TopologyByExample.OpenProblems.Resolved.TranslationCuts

/-!
# A homogeneous countable Urysohn connected-set filter space

We answer the Urysohn and homogeneity questions from TBE-J-00054. The cuts defining the
topology on the integers are closed under translation, so every integer
translation is a homeomorphism. The longer path in each cut permits
disjoint closed neighbourhoods.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.HomogeneousFilter

/-- The same space answers both questions. -/
public theorem exists_homogeneous_urysohn_filter :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Infinite X ∧ Countable X ∧ T25Space X ∧ ConnectedSpace X ∧ IsHomogeneousSpace X ∧
      (∀ A B : Set X, IsConnected A → A.Nontrivial → IsConnected B → B.Nontrivial →
        IsConnected (A ∩ B) ∧ (A ∩ B).Nontrivial) ∧
      ∀ A B : Set X, IsConnected A → A.Nontrivial → A ⊆ B → IsConnected B := by
  obtain ⟨I, c, r, F, large, realize, skip, sep, shift⟩ := FilterCuts.Translation.exists_cuts
  obtain ⟨t, haus, sets, pull⟩ :=
    FilterCuts.Path.topology_of_cuts c r F large realize skip sep
  refine ⟨ℤ, t, inferInstance, inferInstance, haus, connectedSpace_iff_univ.mpr
    ((sets _).mp univ_mem).1, ?_, ?_, ?_⟩
  · intro x y
    refine ⟨{
      toFun := fun z ↦ z + (y - x)
      invFun := fun z ↦ z + (x - y)
      left_inv := fun z ↦ by dsimp; omega
      right_inv := fun z ↦ by dsimp; omega
      continuous_toFun := pull _ (shift (y - x))
      continuous_invFun := pull _ (shift (x - y))
    }, ?_⟩
    change x + (y - x) = y
    omega
  · intro A B ha hA hb hB
    exact (sets _).mp (inter_mem ((sets A).mpr ⟨ha, hA⟩) ((sets B).mpr ⟨hb, hB⟩))
  · intro A B ha hA h
    exact ((sets B).mp (mem_of_superset ((sets A).mpr ⟨ha, hA⟩) h)).1

/-- TBE-OP-11245. A countably infinite connected Urysohn filter space exists. -/
public theorem op11245 : JournalFollowUps.CvidCountableConnectedUrysohnFilter := by
  obtain ⟨X, t, hi, hc, hu, h, -, hF⟩ := exists_homogeneous_urysohn_filter
  exact ⟨X, t, hi, hc, hu, h, hF⟩

/-- TBE-OP-11252. A countably infinite homogeneous connected Hausdorff filter space exists. -/
public theorem op11252 : JournalFollowUps.CountableConnectedHausdorffFilterHomogeneous := by
  obtain ⟨X, t, hi, hc, hu, h⟩ := exists_homogeneous_urysohn_filter
  exact ⟨X, t, hi, hc, @T25Space.t2Space X t hu, h⟩

end TopologyByExample.OpenProblems.Resolved.HomogeneousFilter
