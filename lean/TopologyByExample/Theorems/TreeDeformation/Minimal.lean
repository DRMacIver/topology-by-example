/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Motion
public import TopologyByExample.Theorems.TreeDeformation.Components
import Mathlib.Order.Zorn

/-!
# Minimal closed sets preserved by short steps

The short-step relation need not be closed. Compactness still gives a minimal
nonempty closed set preserved by all steps. Every open patch of this set admits
a step entering from the component of any chosen outside point in its complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

namespace Motion

variable {X : Type*} [MetricSpace X] [CompactSpace X] {M : Motion X}

/-- A minimal nonempty closed set preserved by every step. -/
theorem exists_minimal [Nonempty X] (M : Motion X) : ∃ s, Minimal M.Stable s := by
  let F := {s | M.Stable s}
  have hu : univ ∈ F := ⟨isClosed_univ, univ_nonempty, fun _ _ _ _ => subset_univ _⟩
  suffices ∃ s, s ⊆ univ ∧ Minimal (· ∈ F) s from
    this.imp fun _ hs => hs.2
  refine zorn_superset_nonempty F ?_ _ hu
  intro c hc ht he
  have : Nonempty c := he.to_subtype
  have hd : DirectedOn (· ⊇ ·) c := by
    intro s hs t ht'
    rcases ht.total hs ht' with h | h
    · exact ⟨s, hs, subset_rfl, h⟩
    · exact ⟨t, ht', h, subset_rfl⟩
  have hs : ∀ s ∈ c, IsClosed s := fun s h => (hc h).1
  have hne := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed hd
    (fun s h => (hc h).2.1) (fun s h => (hs s h).isCompact) hs
  refine ⟨⋂₀ c, ⟨isClosed_sInter hs, hne, ?_⟩, fun _ h => sInter_subset_of_mem h⟩
  intro x hx t ht'
  exact subset_sInter fun s h => (hc h).2.2 x (mem_sInter.mp hx s h) t ht'

/-- The component of an outside point in the complement of an open patch must
send a short step into the patch. -/
lemma enter {S O : Set X} (hs : Minimal M.Stable S) (ho : IsOpen O) (hne : (S ∩ O).Nonempty)
    {y : X} (hy : y ∈ S) (hyo : y ∉ O) :
    ∃ (C : Set X) (x : X) (t : I), IsClosed C ∧ IsPreconnected C ∧
      y ∈ C ∧ x ∈ C ∧ C ⊆ S \ O ∧ M.Short x t ∧ M.γ x t ∈ O := by
  let C := connectedComponentIn (S \ O) y
  have hy' : y ∈ S \ O := ⟨hy, hyo⟩
  have hyc : y ∈ C := mem_connectedComponentIn hy'
  have hc : IsClosed C := closed_component (hs.prop.1.sdiff ho) hy'
  have hp : IsPreconnected C := isPreconnected_connectedComponentIn
  have hsub : C ⊆ S \ O := connectedComponentIn_subset _ _
  by_contra h
  have hst : M.Stable C := by
    refine ⟨hc, ⟨y, hyc⟩, ?_⟩
    intro x hx t ht
    have h₁ : M.before x t ⊆ S := hs.prop.2.2 x (hsub hx).1 t ht
    have h₂ : M.before x t ⊆ S \ O := by
      rintro _ ⟨u, hu, rfl⟩
      exact ⟨h₁ ⟨u, hu, rfl⟩,
        fun he => h ⟨C, x, u, hc, hp, hyc, hx, hsub, ht.mono hu, he⟩⟩
    have hu := IsPreconnected.union x hx (M.start_before x t) hp (M.before_preconnected x t)
    exact subset_union_right.trans
      (hu.subset_connectedComponentIn (Or.inl hyc) (union_subset hsub h₂))
  have he : S ⊆ C := hs.le_of_le hst (hsub.trans sdiff_subset)
  obtain ⟨p, hp, hpo⟩ := hne
  exact (hsub (he hp)).2 hpo

end Motion

end TopologyByExample.TreeDeformation
