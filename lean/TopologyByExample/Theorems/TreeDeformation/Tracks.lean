/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Motion
public import TopologyByExample.Theorems.TreeDeformation.Split
public import TopologyByExample.Theorems.TreeDeformation.Components
import Mathlib.Tactic.Linarith

/-!
# Directed steps and closed confinement

Two uses of hereditary unicoherence are central to the fixed-point argument.
A closed connected set containing the endpoints of a track contains the track.
Moreover, if a short step stops and we start a fresh track at its endpoint,
the two meet only at that endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

namespace Motion

variable {X : Type*} [MetricSpace X] {M : Motion X} {x : X} {t : I}

/-- A track whose endpoints belong to a closed connected set stays there. -/
lemma arc_subset (M : Motion X) (h : Split X) {A : Set X} (ha : IsClosed A)
    (hc : IsPreconnected A) (hx : x ∈ A) (hf : M.f x ∈ A) : M.arc x ⊆ A := by
  rintro _ ⟨u, rfl⟩
  exact h.arc ha hc (M.continuous x) (M.injective x)
    (a := 0) (b := 1) (by rwa [M.start]) (by rwa [M.finish]) u.property.1 u.property.2

/-- A short step is disjoint from its image. -/
lemma Short.disjoint (ht : M.Short x t) :
    Disjoint (M.before x t) (M.f '' M.before x t) := by
  rw [Set.disjoint_left]
  rintro _ hq ⟨p, hp, rfl⟩
  linarith [M.apart p, ht.dist_le hp hq, M.pos]

/-- After a short step the new track cannot turn back along that step. -/
lemma Short.directed (ht : M.Short x t) (h : Split X) :
    M.before x t ∩ M.arc (M.γ x t) ⊆ {M.γ x t} := by
  have hsub : M.arc (M.γ x t) ⊆ M.after x t ∪ M.f '' M.before x t := by
    apply M.arc_subset h
    · exact (M.after_compact _ _).isClosed.union
        ((M.before_compact _ _).image M.cont).isClosed
    · exact IsPreconnected.union (M.f x) (M.end_after _ _)
        (mem_image_of_mem _ (M.start_before _ _)) (M.after_preconnected _ _)
        ((M.before_preconnected _ _).image _ M.cont.continuousOn)
    · exact Or.inl (M.mem_after _ _)
    · exact Or.inr (mem_image_of_mem _ (M.mem_before _ _))
  rintro y ⟨hy, hy'⟩
  obtain ⟨u, hu, hue⟩ := (hsub hy').resolve_right (Set.disjoint_left.mp ht.disjoint hy)
  obtain ⟨v, hv, hve⟩ := hy
  have huv := M.injective x (hue.trans hve.symm)
  have hut : u = t := le_antisymm (huv ▸ hv) hu
  exact hue.symm.trans (congrArg (M.γ x) hut)

/-- If one point p of a step has its whole track in L, and L contains the
image of the step, then the endpoint also has its whole track in L. -/
lemma propagate (M : Motion X) (h : Split X) {L : Set X}
    (hp : ∃ p ∈ M.before x t, M.arc p ⊆ L) (hf : M.f '' M.before x t ⊆ L) :
    M.arc (M.γ x t) ⊆ L := by
  obtain ⟨_, ⟨u, hu, rfl⟩, hL⟩ := hp
  let p := M.γ x u
  let A := M.arc p ∪ M.f '' M.before x t
  have ha : IsClosed A :=
    (M.arc_closed p).union ((M.before_compact _ _).image M.cont).isClosed
  have hc : IsPreconnected A :=
    IsPreconnected.union (M.f p) (M.end_mem p) (mem_image_of_mem _ ⟨u, hu, rfl⟩)
      (M.arc_preconnected p) ((M.before_preconnected _ _).image _ M.cont.continuousOn)
  have h₁ : M.γ x u ∈ A := Or.inl (M.start_mem p)
  have h₂ : M.γ x 1 ∈ A := by
    rw [M.finish]
    exact Or.inr (mem_image_of_mem _ (M.start_before _ _))
  have hend := h.arc ha hc (M.continuous x) (M.injective x) h₁ h₂ hu t.property.2
  exact (M.arc_subset h ha hc hend (Or.inr (mem_image_of_mem _ (M.mem_before _ _)))).trans
    (union_subset hL hf)

variable [CompactSpace X]

/-- The set of starting points whose tracks stay in a prescribed closed set is
closed, even though the track parametrizations need not vary continuously. -/
lemma closed_tracks (M : Motion X) (h : Split X) {L : Set X} (hl : IsClosed L) :
    IsClosed {x | M.arc x ⊆ L} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  by_cases hxl : x ∈ L
  · have hno (A : Set X) (ha : IsClosed A) (hc : IsPreconnected A) (hx' : x ∈ A)
        (hsub : A ⊆ L) : Disjoint A {M.f x} := by
      rw [Set.disjoint_singleton_right]
      intro hf
      exact hx ((M.arc_subset h ha hc hx' hf).trans hsub)
    obtain ⟨U, hu, hxu, hd, hb⟩ := open_cut hl isClosed_singleton hxl hno
    have hfx : M.f x ∈ (closure U)ᶜ := Set.disjoint_singleton_right.mp hd
    filter_upwards [hu.mem_nhds hxu,
      (isClosed_closure.isOpen_compl.preimage M.cont).mem_nhds hfx] with y hy hy'
    intro hs
    obtain ⟨z, hz, hz'⟩ := cross (M.arc_preconnected y) hu (M.start_mem y)
      (M.end_mem y) hy (fun he => hy' (subset_closure he))
    exact hb hz' (hs hz)
  · filter_upwards [hl.isOpen_compl.mem_nhds hxl] with y hy
    exact fun hs => hy (hs (M.start_mem y))

end Motion

end TopologyByExample.TreeDeformation
