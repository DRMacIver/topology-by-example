/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Refinements
public import Mathlib.Topology.Baire.Lemmas

/-!
# Double coverage in countable-deletion refinements

When every open neighbourhood of a cofinite part of a countable set
is dense, every open cover refining its pointwise separation has a
dense open set of points covered at least twice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type*} [TopologicalSpace X]

/-- The points covered at least twice form an open set. -/
theorem open_multiple {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u) :
    IsOpen {p : X | ¬{u ∈ U | p ∈ u}.Subsingleton} := by
  apply isOpen_iff_forall_mem_open.mpr
  intro p hp
  obtain ⟨u, hu, v, hv, he⟩ := not_subsingleton_iff.mp hp
  exact ⟨u ∩ v, fun _ h ↦ fun hs ↦ he (hs ⟨hu.1, h.1⟩ ⟨hv.1, h.2⟩),
    (ho _ hu.1).inter (ho _ hv.1), hu.2, hv.2⟩

/-- The complement cover of a countable set, with one point restored
in each member, witnesses failure of subparacompactness. -/
theorem not_subparacompact_of_cofinite [CountableSetsClosed X] [Nonempty X] [BaireSpace X]
    {D : Set X} (hd : D.Countable) (ht : ∀ U : Set X, IsOpen U → (D \ U).Finite → Dense U) :
    ¬SubparacompactSpace X := by
  intro h
  let U (p : X) := (D \ {p})ᶜ
  have ho (p : X) : IsOpen (U p) := (CountableSetsClosed.out _ (hd.mono sdiff_subset)).isOpen_compl
  have he : ⋃₀ range U = univ := eq_univ_of_forall fun p ↦
    mem_sUnion.mpr ⟨U p, mem_range_self p, fun hp ↦ hp.2 rfl⟩
  obtain ⟨V, hv, hsub⟩ := h.refineCover (range U) (forall_mem_range.mpr ho) he
  let A (n : ℕ) := {p : X | ¬{u ∈ V n | p ∈ u}.Subsingleton}
  have ha (n : ℕ) : IsOpen (A n) := open_multiple (hv n).isOpen
  have hd (n : ℕ) : Dense (A n) := by
    refine dense_iff_inter_open.mpr fun W hw ⟨x, hx⟩ ↦ ?_
    obtain ⟨u, hu, hxu⟩ := Refinements.member (hv n).cover x
    obtain ⟨_, ⟨p, rfl⟩, hup⟩ := (hv n).refines u hu
    have hd' : Dense (⋃₀ (V n \ {u})) := by
      refine ht _ (isOpen_sUnion fun v hv' ↦ (hv n).isOpen v hv'.1) ((finite_singleton p).subset ?_)
      intro y hy
      obtain ⟨v, hv', hyv⟩ := Refinements.member (hv n).cover y
      by_cases he : v = u
      · subst v
        exact by_contra fun e ↦ hup hyv ⟨hy.1, e⟩
      exact (hy.2 (mem_sUnion.mpr ⟨v, ⟨hv', he⟩, hyv⟩)).elim
    obtain ⟨y, ⟨hy, hyu⟩, hys⟩ :=
      hd'.inter_open_nonempty _ (hw.inter ((hv n).isOpen u hu)) ⟨x, hx, hxu⟩
    obtain ⟨v, ⟨hv', he⟩, hyv⟩ := mem_sUnion.mp hys
    exact ⟨y, hy, fun hs ↦ he (hs ⟨hv', hyv⟩ ⟨hu, hyu⟩)⟩
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen_nat ha hd).nonempty
  obtain ⟨n, hn⟩ := hsub p
  exact mem_iInter.mp hp n hn

end TopologyByExample.CountableDeletion
