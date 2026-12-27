/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProjectivePairs
public import TopologyByExample.OpenProblems.Resolved.ContactFusedColor
public import TopologyByExample.OpenProblems.Resolved.FinitaryWords
import TopologyByExample.OpenProblems.Resolved.ProjectiveEscape

/-!
# Identifying two letters while tracking a projective coordinate

Pair two points when their projective coordinates coincide and their words
agree after identifying the lowest two letters. The relation is invariant.
A graph through the separating family of words meets each class in at most
one point. To move a finite configuration away from finitely many classes
it suffices to move its projection to the projective line.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.FinitaryWords

open ProjectiveAction ProjectiveMixed
attribute [local instance] coord

variable {K : Type} [Field K]

/-- Equivalence after forgetting the distinction between letters zero and one. -/
@[expose] public def link (x y : Word × Option K) : Prop :=
  paired x.1 y.1 ∧ x.2 = y.2

omit [Field K] in
public theorem link_equivalence : Equivalence (link (K := K)) where
  refl _ := ⟨fun _ ↦ rfl, rfl⟩
  symm h := ⟨fun s ↦ (h.1 s).symm, h.2.symm⟩
  trans h k := ⟨fun s ↦ (h.1 s).trans (k.1 s), h.2.trans k.2⟩

public theorem invariant (g : G × projective K) (x y : Word × Option K)
    (h : link x y) : link (g • x) (g • y) :=
  ⟨fun s ↦ h.1 ((g.1⁻¹).val s), congrArg (fun p ↦ g.2 • p) h.2⟩

omit [Field K] in
public theorem linked : ∃ x y : Word × Option K, x ≠ y ∧ link x y := by
  obtain ⟨u, v, h, e⟩ := paired_ne
  exact ⟨(u, none), (v, none), fun he ↦ h (congrArg Prod.fst he), e, rfl⟩

variable [IsAlgClosed K] [NeZero (2 : K)]

/-- Sparse coincidences for both the equivalence classes and the action. -/
public theorem linked_graph : ∃ E : Set (Word × Option K), E.Infinite ∧
    (∀ x, {y ∈ E | link y x}.Finite) ∧
    ∀ g : G × projective K, g ≠ 1 → {x ∈ E | link (g • x) x}.Finite := by
  obtain ⟨D, hd, hf⟩ := sparse_paired
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Word
  let j := _root_.Infinite.natEmbedding (Option K)
  let f (x : Word) := (x, j (e x))
  have inj : InjOn Prod.snd (f '' D) := by
    rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ h
    exact congrArg f (he (j.injective h))
  refine ⟨f '' D, ?_, ?_, fun g hg ↦ ?_⟩
  · intro h
    exact hd ((h.image Prod.fst).subset fun x hx ↦ ⟨f x, mem_image_of_mem f hx, rfl⟩)
  · intro x
    exact (finite_singleton x.2).of_injOn (f := Prod.snd) (fun _ h ↦ h.2.2)
      (inj.mono fun _ h ↦ h.1)
  by_cases h : g.1 = 1
  · have h' : g.2 ≠ 1 := fun h' ↦ hg (Prod.ext h h')
    exact (finite_fixed g.2 h').of_injOn (f := Prod.snd) (fun _ hz ↦ hz.2.2)
      (inj.mono fun _ hz ↦ hz.1)
  refine ((hf g.1 h).image f).subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, h⟩
  exact ⟨x, ⟨hx, h.1⟩, rfl⟩

/-- Moving only the projective coordinate creates no new coincidences of letters. -/
public theorem linked_escape (z : Word) :
    ContactRigid.EscapeRel (G × projective K) link (z, (none : Option K)) := by
  classical
  intro A E F hf
  obtain ⟨g, hz, hav, hdet⟩ := move (A.image Prod.snd) (E.image Prod.snd)
    (Prod.snd '' F) (hf.image _)
  refine ⟨(1, g), fun y hy he ↦ hz ⟨y, hy, he.2.symm⟩, ?_, ?_⟩
  · intro a ha x hx
    obtain ⟨h, h'⟩ := hav a.2 (Finset.mem_image_of_mem _ ha) x.2 (Finset.mem_image_of_mem _ hx)
    exact ⟨fun y hy he ↦ h ⟨y, hy, he.2.symm⟩, fun he ↦ h' he.2⟩
  intro a ha b hb x hx y hy
  have hd := hdet a.2 (Finset.mem_image_of_mem _ ha) b.2 (Finset.mem_image_of_mem _ hb)
    x.2 (Finset.mem_image_of_mem _ hx) y.2 (Finset.mem_image_of_mem _ hy)
  constructor
  · intro he
    have h : a.1 • ((1 : G) • x.1) = b.1 • ((1 : G) • y.1) := congrArg Prod.fst he
    rw [one_smul, one_smul] at h
    exact Prod.ext h (hd (congrArg Prod.snd he))
  · intro he
    have h : paired (a.1 • ((1 : G) • x.1)) (b.1 • ((1 : G) • y.1)) := he.1
    rw [one_smul, one_smul] at h
    exact ⟨h, hd he.2⟩

end TopologyByExample.OpenProblems.Resolved.FinitaryWords
