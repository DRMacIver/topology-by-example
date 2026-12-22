/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianGenericActions
public import TopologyByExample.Theorems.ArtinianGenericDimension
public import TopologyByExample.Theorems.ArtinianActionEquiv
import TopologyByExample.Theorems.ArtinianEndSplit
import TopologyByExample.Theorems.HomeomorphismGroupSums
import TopologyByExample.Theorems.ProjectionGroupCrossing

/-!
# Finite arms whose moving closed points share a generisation after adjoining a stem

Two copies of a rigid space have commuting homeomorphisms. To keep
some closed points fixed, use a two-point chain and two discrete
points. The only possible exchange then moves the discrete pair.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedFibres.Fan

open ArtinianEnds End IndependentProjection HomeoGroups

/-- A chain with exactly two points. -/
abbrev Stem := End Unit Unit

/-- The two-point chain is rigid. -/
theorem stem_rigid : RigidSpace Stem := by
  have : ArtinianSpace Unit := inferInstanceAs (WellFoundedLT (Opens Unit))
  have : RigidSpace Unit := ⟨fun _ ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩
  exact End.rigid

/-- Moving and fixed points in the upper part of the fan. -/
structure Upper {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    (g : U ⊕ V ≃ₜ U ⊕ V) (L D : Prop) : Prop where
  /-- This tests dimension once the stem is attached. -/
  dimension : (UltraconnectedSpace U ∧ UltraconnectedSpace V) ↔ L
  /-- Commutativity already holds on the whole group. -/
  abelian : AbelianHomeomorphismGroup (U ⊕ V)
  /-- At least one closed point is moved. -/
  moved : ∃ x, IsClosed ({x} : Set (U ⊕ V)) ∧ g x ≠ x
  /-- All fixed points are fixed by every homeomorphism. -/
  fixed : ∀ e : U ⊕ V ≃ₜ U ⊕ V, ∀ x, g x = x → e x = x
  /-- Test whether every closed point is moved. -/
  closed : (∀ x, IsClosed ({x} : Set (U ⊕ V)) → g x ≠ x) ↔ D

private theorem sum_not_ultra {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    [Nonempty U] [Nonempty V] : ¬UltraconnectedSpace (U ⊕ V) := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro h
  obtain ⟨u⟩ := ‹Nonempty U›
  obtain ⟨v⟩ := ‹Nonempty V›
  obtain ⟨z, hz, hw⟩ := h (.inl u) (.inr v)
  obtain ⟨_, rfl⟩ := hz.mem_closed isClopen_range_inl.isClosed (mem_range_self _)
  obtain ⟨_, he⟩ := hw.mem_closed isClopen_range_inr.isClosed (mem_range_self _)
  contradiction

private theorem paired {U : Type} [TopologicalSpace U] [RigidSpace U] {L : Prop}
    (hu : UltraconnectedSpace U ↔ L) (x : U) (hx : IsClosed ({x} : Set U)) :
    Upper (Homeomorph.sumComm U U) L True := by
  have hm (x : U ⊕ U) : Homeomorph.sumComm U U x ≠ x := by cases x <;> simp
  refine ⟨?_, abelianHomeomorphismGroup_sum_of_rigid, ⟨.inl x, ?_, hm _⟩,
    fun _ _ h ↦ (hm _ h).elim, iff_true_intro fun y _ ↦ hm y⟩
  · rwa [and_self]
  rw [← image_singleton]
  exact IsClosedEmbedding.inl.isClosedMap _ hx

private theorem partial_pair :
    Upper ((Homeomorph.refl Stem).sumCongr (Homeomorph.sumComm Unit Unit)) False False := by
  have : RigidSpace Unit := ⟨fun _ ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩
  have : RigidSpace Stem := stem_rigid
  have : PreconnectedSpace Stem := GenericRoot.preconnected
  have hn : ¬T1Space Stem := by
    intro h
    have := (across () ()).eq
    contradiction
  have hi := sum_preserves_inl_of_t1_left (Y := Unit ⊕ Unit) hn
  have : AbelianHomeomorphismGroup Stem := rigid_abelianHomeomorphismGroup
  have : AbelianHomeomorphismGroup (Unit ⊕ Unit) := abelianHomeomorphismGroup_sum_of_rigid
  refine ⟨iff_false_intro fun h ↦ sum_not_ultra h.2, sum_abelian_of_inv hi,
    ⟨.inr (.inl ()), ?_, ?_⟩, ?_, iff_false_intro ?_⟩
  · rw [← image_singleton]
    exact IsClosedEmbedding.inr.isClosedMap _ isClosed_singleton
  · change (Sum.inr (Sum.inr ()) : Stem ⊕ (Unit ⊕ Unit)) ≠ .inr (.inl ())
    simp
  · intro e x hx
    obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv hi e
    rw [RigidSpace.out f]
    rcases x with (z | a | a)
    · rfl
    · cases Sum.inr.inj hx
    cases Sum.inr.inj hx
  intro h
  refine h (.inl (high ())) ?_ rfl
  rw [← image_singleton]
  apply IsClosedEmbedding.inl.isClosedMap
  rw [← image_singleton]
  exact high_closed.isClosedMap _ isClosed_singleton

/-- Choose a finite upper part with the prescribed motion and arm tests. -/
theorem upper (L D : Prop) (hl : L → D) :
    ∃ (U V : Type) (_ : TopologicalSpace U) (_ : TopologicalSpace V)
      (g : U ⊕ V ≃ₜ U ⊕ V), Finite U ∧ Finite V ∧ Nonempty U ∧ Nonempty V ∧
        T0Space U ∧ T0Space V ∧ Upper g L D := by
  have : Finite Stem := Finite.of_equiv _ equivSum.symm
  have : PreconnectedSpace Stem := GenericRoot.preconnected
  have : Nontrivial Stem := ⟨low (), high (), by simp⟩
  have : RigidSpace Stem := stem_rigid
  have : RigidSpace Unit := ⟨fun _ ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩
  by_cases h : L
  · have hu : UltraconnectedSpace Unit := by
      rw [ultraconnectedSpace_iff_exists_specializes]
      rintro ⟨⟩ ⟨⟩
      exact ⟨_, specializes_rfl, specializes_rfl⟩
    rw [propext (iff_true_intro (hl h))]
    exact ⟨Unit, Unit, inferInstance, inferInstance, _, inferInstance, inferInstance,
      inferInstance, inferInstance, inferInstance, inferInstance,
      paired (iff_of_true hu h) () isClosed_singleton⟩
  by_cases d : D
  · rw [propext (iff_true_intro d)]
    have : RigidSpace (Stem ⊕ Unit) := sum_rigid_of_nontrivial
    refine ⟨Stem ⊕ Unit, Stem ⊕ Unit, inferInstance, inferInstance, _, inferInstance,
      inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
      paired (iff_of_false sum_not_ultra h) (.inr ()) ?_⟩
    rw [← image_singleton]
    exact IsClosedEmbedding.inr.isClosedMap _ isClosed_singleton
  rw [propext (iff_false_intro h), propext (iff_false_intro d)]
  exact ⟨Stem, Unit ⊕ Unit, inferInstance, inferInstance, _, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, partial_pair⟩

end TopologyByExample.MarkedFibres.Fan
