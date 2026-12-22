/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinNormal
public import TopologyByExample.Theorems.ArtinianEndModels
public import TopologyByExample.Theorems.ArtinianMinSums
public import TopologyByExample.Theorems.ArtinianAttachmentActions
public import TopologyByExample.Theorems.ArtinianAttachmentCuts
public import TopologyByExample.Theorems.ArtinianChains
public import Mathlib.Topology.ExtremallyDisconnected
import TopologyByExample.Theorems.ArtinianMarkedInfinite
import all TopologyByExample.Theorems.ArtinianEndActions
import Mathlib.Tactic.TypeStar

/-!
# Finite initial sections followed by an infinite chain

A chain above every point preserves complete normality. When it is
rigid, each point of it is fixed and the lower summand determines
the group action. Nontrivial summands prevent any cut point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.ArtinianEnds.End

open ChainAttachment (Stabilizers preconnected_of_links)

variable {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]

/-- Deleting one point of a sum with nontrivial parts always leaves
a connected space. -/
theorem no_cut [Nontrivial Z] [Nontrivial T] : ¬HasCutPoint (End Z T) := by
  rintro ⟨p, hd⟩
  have hl : ∃ z, low z ≠ p := by
    cases p with
    | low z =>
      obtain ⟨y, hy⟩ := exists_ne z
      exact ⟨y, fun h ↦ hy (low.inj h)⟩
    | high _ => exact ⟨Classical.arbitrary _, by simp⟩
  have hh : ∃ t, high t ≠ p := by
    cases p with
    | low _ => exact ⟨Classical.arbitrary _, by simp⟩
    | high t =>
      obtain ⟨u, hu⟩ := exists_ne t
      exact ⟨u, fun h ↦ hu (high.inj h)⟩
  obtain ⟨z, hz⟩ := hl
  obtain ⟨t, ht⟩ := hh
  refine hd (preconnected_of_links (singleton_subset_iff.mpr ht) isPreconnected_singleton ?_)
  rintro (y | u) hy
  · exact ⟨_, hy, _, mem_singleton _, specializes_rfl, across _ _⟩
  exact ⟨_, hz, _, mem_singleton _, across _ _, across _ _⟩

/-- Complete normality is unchanged on adjoining a totally preordered upper part. -/
theorem completelyNormal_iff [ArtinianSpace Z] [ArtinianSpace T] [HereditarilyConnectedSpace T] :
    CompletelyNormalSpace (End Z T) ↔ CompletelyNormalSpace Z := by
  have : AlexandrovDiscrete Z := ArtinianSpace.alexandrov
  have : AlexandrovDiscrete (End Z T) := ArtinianSpace.alexandrov
  rw [completelyNormal_iff_specializes, completelyNormal_iff_specializes]
  constructor
  · intro h x y z hy hz
    exact (h (low x) (low y) (low z) (low_spec.mpr hy) (low_spec.mpr hz)).imp
      low_spec.mp low_spec.mp
  rintro h x (y | y) (z | z) hy hz
  · cases x with
    | low x => exact (h x y z (low_spec.mp hy) (low_spec.mp hz)).imp low_spec.mpr low_spec.mpr
    | high x => exact (no_reverse _ _ hy).elim
  · exact Or.inl (across _ _)
  · exact Or.inr (across _ _)
  exact (HereditarilyConnectedSpace.specializes_or_specializes y z).imp
    high_spec.mpr high_spec.mpr

/-- Extremal disconnectedness is determined by a generic point of the lower summand. -/
theorem extremal_iff [ArtinianSpace Z] [T0Space Z] [Nonempty Z] [Nonempty T] :
    ExtremallyDisconnected (End Z T) ↔ HasGenericPoint Z := by
  constructor
  · intro h
    obtain ⟨z, hz, -⟩ := MarkedFibres.InfiniteBase.isolated (Classical.arbitrary Z)
    have ho : IsOpen ({low z} : Set (End Z T)) := by
      simpa using (low_open (T := T)).isOpenMap _ hz
    refine ⟨z, fun y ↦ (low_spec (T := T)).mp (specializes_iff_mem_closure.mpr ?_)⟩
    exact (across y (Classical.arbitrary T)).mem_open (h.open_closure _ ho)
      (specializes_iff_mem_closure.mp (across _ _))
  intro h
  obtain ⟨z, hz⟩ := h.out
  have ha (x : End Z T) : low z ⤳ x := by
    cases x with
    | low y => exact low_spec.mpr (hz y)
    | high t => exact across _ _
  refine ⟨fun U hu ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · simp
  have he : closure U = univ := eq_univ_of_forall fun y ↦
    (ha y).mem_closed isClosed_closure (subset_closure ((ha x).mem_open hu hx))
  rw [he]
  exact isOpen_univ

/-- When the upper summand is rigid, nontriviality of every stabiliser
is equivalent to that condition on the lower summand. -/
theorem stabilizers_iff [ArtinianSpace Z] [ArtinianSpace T] [Nonempty Z] [RigidSpace T] :
    Stabilizers (End Z T) ↔ Stabilizers Z := by
  have hn (e : Z ≃ₜ Z) (h : e ≠ Homeomorph.refl _) :
      combine e (Homeomorph.refl T) ≠ Homeomorph.refl _ := by
    intro he
    exact h (Homeomorph.ext fun x ↦ low.inj
      (congrArg (fun f : End Z T ≃ₜ End Z T ↦ f (low x)) he))
  constructor
  · intro h z
    obtain ⟨e, he, hh⟩ := h (low z)
    obtain ⟨f, g, rfl⟩ := split e
    refine ⟨f, low.inj he, fun hf ↦ hh ?_⟩
    rw [hf, RigidSpace.out g]
    apply Homeomorph.ext
    rintro (x | x) <;> rfl
  rintro h (x | t)
  · obtain ⟨e, he, hh⟩ := h x
    exact ⟨_, congrArg low he, hn e hh⟩
  obtain ⟨e, -, hh⟩ := h (Classical.arbitrary Z)
  exact ⟨_, rfl, hn e hh⟩

/-- With a rigid upper summand the lower group acts on the whole sum. -/
theorem actions_of_rigid [ArtinianSpace Z] [ArtinianSpace T] [RigidSpace T] :
    ∃ e : (Z ≃ₜ Z) ≃* (End Z T ≃ₜ End Z T),
      (∀ f z, e f (low z) = low (f z)) ∧ ∀ f t, e f (high t) = high t := by
  let E := actionEquiv (Z := Z) (T := T)
  let L := E.toMonoidHom.comp (MonoidHom.inl (Z ≃ₜ Z) (T ≃ₜ T))
  have hb : Function.Bijective L := by
    refine ⟨fun a b h ↦ congrArg Prod.fst (E.injective h), fun e ↦ ?_⟩
    obtain ⟨f, g, rfl⟩ := split e
    rw [RigidSpace.out g]
    exact ⟨f, rfl⟩
  exact ⟨MulEquiv.ofBijective L hb, fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩

universe u

/-- The finite lower summand determines the group, including stabilisers,
and the infinite chain determines the covering properties. -/
theorem finite_chain {F Y : Type u} [TopologicalSpace F] [Finite F] [T0Space F] [Nontrivial F]
    [TopologicalSpace Y] [Infinite Y] [ArtinianSpace Y] [T0Space Y] [HereditarilyConnectedSpace Y] :
    ArtinianSpace (End F Y) ∧ T0Space (End F Y) ∧ #(End F Y) = #Y ∧
    UltraconnectedSpace (End F Y) ∧ ¬HasCutPoint (End F Y) ∧
    (CompletelyNormalSpace (End F Y) ↔ CompletelyNormalSpace F) ∧
    (ExtremallyDisconnected (End F Y) ↔ HasGenericPoint F) ∧
    (LocallyFiniteSpace (End F Y) ↔ LocallyFiniteSpace Y) ∧
    (LocallyCountableSpace (End F Y) ↔ LocallyCountableSpace Y) ∧
    (CompactSpace (End F Y) ↔ CompactSpace Y) ∧
    (CountablyCompactSpace (End F Y) ↔ CountablyCompactSpace Y) ∧
    (LindelofSpace (End F Y) ↔ LindelofSpace Y) ∧
    (CoherentSpace (End F Y) ↔ CoherentSpace Y) ∧
    (HasClosedPoint (End F Y) ↔ HasClosedPoint Y) ∧
    HomeomorphismFixedPointProperty (End F Y) ∧
    (Stabilizers (End F Y) ↔ Stabilizers F) ∧
    ∃ e : (F ≃ₜ F) ≃* (End F Y ≃ₜ End F Y),
      (∀ f z, e f (low z) = low (f z)) ∧ ∀ f t, e f (high t) = high t := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : RigidSpace Y := ArtinianSpace.rigid
  have hco : CoherentSpace F := ⟨fun _ _ _ _ _ _ ↦ (toFinite _).isCompact⟩
  have hc : CompactSpace F := ⟨(toFinite _).isCompact⟩
  refine ⟨inferInstance, inferInstance, ?_, ultra_iff.mpr inferInstance, no_cut,
    completelyNormal_iff, extremal_iff,
    locallyFinite_iff.trans (and_iff_right inferInstance),
    locallyCountable_iff.trans (and_iff_right inferInstance),
    compact_iff, countablyCompact_iff, lindelof_iff,
    coherent_iff.trans ⟨fun h ↦ h.2.1, fun h ↦ ⟨hco, h, Or.inl hc⟩⟩, closedPoint_iff,
    homeoFixed_iff.mpr (Or.inr ⟨fun e ↦ ⟨Classical.arbitrary _, by rw [RigidSpace.out e]; rfl⟩⟩),
    stabilizers_iff, actions_of_rigid⟩
  rw [Cardinal.mk_congr (equivSum (Z := F) (T := Y)), mk_sum, lift_id, lift_id]
  exact add_eq_right (aleph0_le_mk Y)
    ((mk_lt_aleph0_iff.mpr inferInstance).le.trans (aleph0_le_mk Y))

end TopologyByExample.ArtinianEnds.End
