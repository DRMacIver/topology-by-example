/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PrivateCocountableExtension
public import TopologyByExample.Theorems.PSpaces
import Mathlib.Tactic.TypeStar

/-!
# Normality of private cocountable extensions

Separate the traces of two closed sets on the original space. In an
added copy use the entire copy for its owner's chosen open side whenever
the copy misses the opposite closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PrivateCocountableExtension

open LadderTree (I)

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]

private theorem choose_sides [NormalSpace N] {C D : Set N}
    (hc : IsClosed C) (hd : IsClosed D) (hne : Disjoint C D)
    {p q : Prop} (hp : p → ¬ q) :
    ∃ S T, IsOpen S ∧ IsOpen T ∧ C ⊆ S ∧ D ⊆ T ∧ Disjoint S T ∧
      (p → D = ∅ → S = univ) ∧ (q → C = ∅ → T = univ) := by
  by_cases h : p ∧ D = ∅
  · exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, h.2.subset,
      disjoint_empty _, fun _ _ ↦ rfl, fun hq ↦ (hp h.1 hq).elim⟩
  by_cases h' : q ∧ C = ∅
  · exact ⟨∅, univ, isOpen_empty, isOpen_univ, h'.2.subset, subset_univ _,
      empty_disjoint _, fun h₁ ↦ (hp h₁ h'.1).elim, fun _ _ ↦ rfl⟩
  obtain ⟨S, T, ho, hp, hs, ht, hst⟩ := normal_separation hc hd hne
  exact ⟨S, T, ho, hp, hs, ht, hst, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim,
    fun h₁ h₂ ↦ (h' ⟨h₁, h₂⟩).elim⟩

private def combine (U : Set X) (S : X × I → Set N) :
    Set (PrivateCocountableExtension X N) := {z | match z with
  | base x => x ∈ U
  | copy j n => n ∈ S j}

private theorem open_combine {D : Set (PrivateCocountableExtension X N)}
    (hd : IsClosed D) {U : Set X} (hu : IsOpen U) (h : ∀ x ∈ U, base x ∉ D)
    {S : X × I → Set N} (hs : ∀ j, IsOpen (S j))
    (hc : ∀ j, j.1 ∈ U → copy j ⁻¹' D = ∅ → S j = univ) :
    IsOpen (combine U S) := by
  refine isOpen_iff.mpr ⟨hu, hs, fun x hx ↦ ?_⟩
  obtain ⟨W, hw, hxw, hf⟩ := (isOpen_iff.mp hd.isOpen_compl).2.2 x (h x hx)
  refine ⟨U ∩ W, hu.inter hw, ⟨hx, hxw⟩, hf.mono ?_⟩
  rintro j ⟨hj, n, hn⟩
  refine ⟨hj.2, ?_⟩
  by_contra! hmiss
  have he : copy j ⁻¹' D = ∅ := eq_empty_of_forall_notMem fun m ↦ hmiss m
  exact hn (show n ∈ S j from (hc j hj.1 he).symm ▸ mem_univ n)

/-- Normality is preserved by private cocountable extensions. -/
theorem normal [NormalSpace X] [NormalSpace N] :
    NormalSpace (PrivateCocountableExtension X N) := by
  refine ⟨fun C D hc hd hdis ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hcu, hdv, huv⟩ := normal_separation
    (hc.preimage continuous_base) (hd.preimage continuous_base) (hdis.preimage base)
  choose S T hs ht hcs hdt hst hfull hfull' using fun j : X × I ↦ choose_sides
    (hc.preimage (continuous_copy j)) (hd.preimage (continuous_copy j))
    (hdis.preimage (copy j)) (p := j.1 ∈ U) (q := j.1 ∈ V)
    (fun h₁ h₂ ↦ disjoint_left.mp huv h₁ h₂)
  refine ⟨combine U S, combine V T,
    open_combine hd hu (fun _ hx h ↦ disjoint_left.mp huv hx (hdv h)) hs hfull,
    open_combine hc hv (fun _ hx h ↦ disjoint_left.mp huv (hcu h) hx) ht hfull',
    ?_, ?_, disjoint_left.mpr ?_⟩
  · rintro (x | ⟨j, n⟩) hz
    · exact hcu hz
    exact hcs j hz
  · rintro (x | ⟨j, n⟩) hz
    · exact hdv hz
    exact hdt j hz
  rintro (x | ⟨j, n⟩) ha hb
  · exact disjoint_left.mp huv ha hb
  exact disjoint_left.mp (hst j) ha hb

/-- Both components are closed subspaces when the base is nonempty. -/
theorem normal_iff [Nonempty X] :
    NormalSpace (PrivateCocountableExtension X N) ↔ NormalSpace X ∧ NormalSpace N := by
  refine ⟨fun _ ↦ ?_, fun ⟨_, _⟩ ↦ normal⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨a⟩ := (inferInstance : Nonempty I)
  exact ⟨(isClosedEmbedding_base (N := N)).normalSpace, (isClosedEmbedding_copy (x, a)).normalSpace⟩

/-- Countably many exceptional sets of indices still leave only countably many exceptions. -/
theorem pSpace [PSpace X] [PSpace N] :
    PSpace (PrivateCocountableExtension X N) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
  refine isOpen_iff.mpr ⟨?_, ?_, fun x hx ↦ ?_⟩
  · rw [preimage_iInter]
    exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_iff.mp (hu n)).1
  · intro j
    rw [preimage_iInter]
    exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_iff.mp (hu n)).2.1 j
  choose W hw hxw hf using fun n ↦ (isOpen_iff.mp (hu n)).2.2 x (mem_iInter.mp hx n)
  refine ⟨⋂ n, W n, PSpace.isOpen_iInter _ hw, mem_iInter.mpr hxw, (countable_iUnion hf).mono ?_⟩
  rintro j ⟨hj, y, hy⟩
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hy)
  exact mem_iUnion.mpr ⟨n, mem_iInter.mp hj n, y, hn⟩

/-- The P-space property also passes back to both components over a nonempty base. -/
theorem pSpace_iff [Nonempty X] :
    PSpace (PrivateCocountableExtension X N) ↔ PSpace X ∧ PSpace N := by
  refine ⟨fun _ ↦ ?_, fun ⟨_, _⟩ ↦ pSpace⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨a⟩ := (inferInstance : Nonempty I)
  exact ⟨PSpace.of_isInducing (isClosedEmbedding_base (N := N)).isInducing,
    PSpace.of_isInducing (isClosedEmbedding_copy (x, a)).isInducing⟩

end TopologyByExample.PrivateCocountableExtension
