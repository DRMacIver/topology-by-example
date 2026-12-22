/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFreePoles
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
public import TopologyByExample.Theorems.ArtinianMarkedSupportDouble
public import TopologyByExample.Theorems.ArtinianMarkedMotion
import TopologyByExample.Theorems.ArtinianGenericModels
import TopologyByExample.Theorems.ArtinianFiniteUnit
import TopologyByExample.Theorems.ArtinianConstructions
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Marks on an equator with two interchangeable arms

A finite rigid equator is the fixed set of the exchange. Multiple fibres at
its points allow the action to move every point of the enlarged space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ArtinianEnds.End.FreePoles

universe u

open MarkedFibres.Moving ContinuousMap

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]

/-- Only the points of the two upper summands are marked. -/
@[expose] def marks : FreePoles X T → Prop := fun z ↦ z ∈ range high

/-- An upper point is never isolated in the presence of an equator. -/
theorem high_not_open [Nonempty X] (t : T) : ¬IsOpen ({high t} : Set (End X T)) := by
  intro h
  have h' := (across (Classical.arbitrary X) t).mem_open h (mem_singleton _)
  cases (show low _ = high _ from h')

variable [Finite X] [RigidSpace X] [ArtinianSpace T] [Infinite T]
  [PreconnectedSpace T] [RigidSpace T]

/-- With at least two points on the equator the exchange moves the
marked set and no point cuts the space. -/
theorem motion (ht : ¬HasClosedPoint T) {x y : X} (hx : IsOpen ({x} : Set X)) (hne : x ≠ y) :
    FiniteHomeomorphismGroup (FreePoles X T) ∧
    Marks (marks (X := X) (T := T)) False False True True False ∧
    MarkedFibres.Controlled (marks (X := X) (T := T)) ∧
    {z : FreePoles X T | ¬marks z}.Finite := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : ArtinianSpace (T ⊕ T) := ArtinianSpace.sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have : Nonempty X := ⟨x⟩
  obtain ⟨hf, ha, -, hn, -⟩ := doubled ht
  obtain ⟨e, hl, hh⟩ := GenericRoot.actions (Z := X) (T := T ⊕ T)
  have hnc : ¬HasClosedPoint (FreePoles X T) := mt closedPoint_iff.mp hn
  have ha' := HomeoGroups.abelian_of_iso e ha
  have hl' (z : X) : ¬marks (low z : FreePoles X T) := by rintro ⟨_, h⟩; cases h
  have hh' (t : T ⊕ T) : marks (high t : FreePoles X T) := mem_range_self _
  have : PreconnectedSpace (FreePoles X T) := GenericRoot.preconnected
  refine ⟨?_, ?_, ?_, ?_⟩
  · have := hf.out
    exact ⟨Finite.of_surjective _ e.surjective⟩
  · refine ⟨⟨low x, hl' x⟩, ?_, ⟨low x, ?_, fun h ↦ hnc ⟨_, h⟩, False.elim⟩, ?_,
      iff_false_intro ?_, iff_true_intro ?_, iff_true_intro ?_, iff_false_intro ?_⟩
    · let g := Homeomorph.sumComm T T
      have hm (z : FreePoles X T) (hz : marks z) : e g z ≠ z := by
        obtain ⟨t, rfl⟩ := hz
        rw [hh]
        intro h
        cases t <;> cases high.inj h
      refine ⟨e g, fun h ↦ hm _ (hh' (Sum.inl (Classical.arbitrary T))) (by rw [h]; rfl), ?_, hm⟩
      rintro (z | t)
      · rw [hl]
      rw [hh]
      exact iff_of_true (hh' _) (hh' _)
    · rw [← image_singleton]
      exact low_open.isOpenMap _ hx
    · rintro _ h ⟨t, rfl⟩
      exact high_not_open t h
    · rintro ⟨z, h, _⟩
      exact hnc ⟨z, h⟩
    · exact fun _ _ _ _ _ h _ _ _ ↦ (hnc ⟨_, h⟩).elim
    · exact fun _ h ↦ (hnc ⟨_, h⟩).elim
    rintro ⟨_, z, hz, _⟩
    exact hne (((GenericRoot.cut_iff (U := T) (V := T)).mp ⟨z, hz⟩).elim _ _)
  · refine ⟨fun f g _ _ ↦ ha'.out f g, ?_⟩
    intro f _ z hz
    obtain ⟨g, rfl⟩ := e.surjective f
    cases z with
    | low z => exact hl g z
    | high t => exact (hz (hh' t)).elim
  exact (finite_range low).subset (by
    rintro (z | t) h
    · exact mem_range_self _
    exact (h (hh' t)).elim)

/-- Algebraic tests come from the two poles. Covering and size tests
come from the disjoint sum of the two arms. -/
structure Body (X T E : Type u) [TopologicalSpace X] [TopologicalSpace T]
    [TopologicalSpace E] : Prop where
  /-- The extension is Artinian. -/
  artinian : ArtinianSpace E
  /-- The extension is T₀. -/
  t0 : T0Space E
  /-- The extension is preconnected. -/
  connected : PreconnectedSpace E
  /-- Cardinality. -/
  size : #E = #T
  /-- Local finiteness. -/
  localFinite : LocallyFiniteSpace E ↔ LocallyFiniteSpace (T ⊕ T)
  /-- Local countability. -/
  localCountable : LocallyCountableSpace E ↔ LocallyCountableSpace (T ⊕ T)
  /-- Coherence. -/
  coherent : CoherentSpace E ↔ CoherentSpace (T ⊕ T)
  /-- Compactness. -/
  compact : CompactSpace E ↔ CompactSpace (T ⊕ T)
  /-- Countable compactness. -/
  countablyCompact : CountablyCompactSpace E ↔ CountablyCompactSpace (T ⊕ T)
  /-- Lindelöfness. -/
  lindelof : LindelofSpace E ↔ LindelofSpace (T ⊕ T)
  /-- Homotopy groups and homology. -/
  algebraic : AlgebraicAgreement E (TwoPoleExtension X)
  /-- Contractibility. -/
  contractible : ContractibleSpace E ↔ ContractibleSpace (TwoPoleExtension X)
  /-- Contractions fixing every chosen point when the equator has a focal point. -/
  pointed : (∃ x : X, ∀ y, y ⤳ x) → ∀ z : E,
    HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}
  /-- A necessary condition for the pointed contractions. -/
  retract : (∀ z : E, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}) →
    ∀ z : TwoPoleExtension X, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}
  /-- Homotopy units. -/
  unit : AdmitsHSpaceStructure E ↔ AdmitsHSpaceStructure (TwoPoleExtension X)
  /-- The dimension bound. -/
  dimension : DimAtMostOneSpace E
  /-- Nonempty closed sets are uncountable. -/
  large : ∀ S : Set E, IsClosed S → S.Nonempty → ¬S.Countable
  /-- Failure of extremal disconnectedness. -/
  separation : ¬ExtremallyDisconnected E
  /-- Only finitely many homeomorphisms. -/
  finite : FiniteHomeomorphismGroup E

/-- The two arms give a marked model with all isolated points omitted. -/
theorem body [T0Space X] [T0Space T] [UltraconnectedSpace T]
    {b : T} (hb : ∀ t, b ⤳ t) (ht : ∀ S : Set T, IsClosed S → S.Nonempty → ¬S.Countable)
    {x y : X} (hx : IsOpen ({x} : Set X)) (hy : IsOpen ({y} : Set X)) (hne : x ≠ y) :
    Body X T (FreePoles X T) ∧
    Marks (marks (X := X) (T := T)) False False True True False ∧
    MarkedFibres.Controlled (marks (X := X) (T := T)) ∧
    {z : FreePoles X T | ¬marks z}.Finite := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : ArtinianSpace (TwoPoleExtension X) := ArtinianSpace.twoPoleExtension_iff.mpr ‹_›
  have : ArtinianSpace (T ⊕ T) := ArtinianSpace.sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have : Nonempty X := ⟨x⟩
  have hco : CoherentSpace X := ⟨fun _ _ _ _ _ _ ↦ (toFinite _).isCompact⟩
  have hc : CompactSpace X := ⟨(toFinite _).isCompact⟩
  have hn : ¬HasClosedPoint T := by
    intro h
    obtain ⟨z, hz⟩ := h.exists_isClosed
    exact ht _ hz (singleton_nonempty _) (countable_singleton _)
  obtain ⟨hf, hm⟩ := motion hn hx hne
  obtain ⟨r, i, hr, h⟩ := pole_retraction (X := X) hb
  let e : FreePoles X T ≃ₕ TwoPoleExtension X := ⟨r, i, h.symm,
    by rw [show r.comp i = ContinuousMap.id _ from ContinuousMap.ext hr]⟩
  refine ⟨⟨inferInstance, inferInstance, GenericRoot.preconnected, ?_,
    locallyFinite_iff.trans (and_iff_right inferInstance),
    locallyCountable_iff.trans (and_iff_right inferInstance),
    coherent_iff.trans ⟨fun k ↦ k.2.1, fun k ↦ ⟨hco, k, Or.inl hc⟩⟩,
    compact_iff, countablyCompact_iff, lindelof_iff,
    AlgebraicAgreement.of_deformation r i hr h, e.contractibleSpace_iff, ?_,
    PointedContractions.all_of_retract i r hr, ArtinianSpace.unit_iff_of_equiv e,
    split_dimension, uncountableClosed_iff.mpr ((doubled hn).2.2.2.2.mpr ht), ?_, hf⟩, hm⟩
  · rw [mk_congr (equivSum (Z := X) (T := T ⊕ T)), mk_sum, mk_sum, lift_id, lift_id,
      lift_id, add_eq_left (aleph0_le_mk T) le_rfl]
    exact add_eq_right (aleph0_le_mk T) ((mk_le_aleph0 (α := X)).trans (aleph0_le_mk T))
  · rintro ⟨z, hz⟩
    exact pointed_of_focal hz
  intro hd
  have ho (z : X) (hz : IsOpen ({z} : Set X)) : IsOpen ({low z} : Set (FreePoles X T)) := by
    rw [← image_singleton]
    exact low_open.isOpenMap _ hz
  have hl := hd.open_closure _ (ho x hx)
  have hs : (low x : FreePoles X T) ⤳ low y := specializes_iff_mem_closure.mpr
    ((across y (Sum.inl b)).mem_open hl (specializes_iff_mem_closure.mp (across _ _)))
  exact hne (low.inj (hs.mem_open (ho y hy) (mem_singleton _)))

end TopologyByExample.ArtinianEnds.End.FreePoles
