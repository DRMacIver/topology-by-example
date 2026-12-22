/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSupport
public import TopologyByExample.Theorems.ArtinianTwinMotion
public import TopologyByExample.Theorems.ArtinianNormalEnds
public import TopologyByExample.Theorems.ArtinianEndModels
public import TopologyByExample.Theorems.ArtinianGenericRoot
import TopologyByExample.Theorems.ArtinianMinSums
import TopologyByExample.Theorems.LeafBundle025

/-!
# Moving marks on an ordinal sum

Move points in either summand and retain the moved points as marks.
No marked point is a cut if closed points of the upper summand stay
fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

universe u

open ArtinianEnds End Branches

variable {Z T : Type u} [TopologicalSpace Z] [TopologicalSpace T]
  [ArtinianSpace Z] [ArtinianSpace T] [Nonempty Z] [Nonempty T]

omit [ArtinianSpace Z] [ArtinianSpace T] [Nonempty Z] in
private theorem low_connected {z w : Z} (h : w ≠ z) :
    IsPreconnected ({low z}ᶜ : Set (End Z T)) := by
  let t := Classical.arbitrary T
  have ht : high t ∈ ({low z}ᶜ : Set (End Z T)) := by simp
  have hw : low w ∈ ({low z}ᶜ : Set (End Z T)) := fun h' ↦ h (low.inj h')
  refine ChainAttachment.preconnected_of_links (singleton_subset_iff.mpr ht)
    isPreconnected_singleton ?_
  rintro (y | u) hy
  · exact ⟨_, hy, _, mem_singleton _, specializes_rfl, across _ _⟩
  exact ⟨_, hw, _, mem_singleton _, across _ _, across _ _⟩

/-- Mark the points moved by the chosen pair. This leaves a finite set
unmarked exactly when each chosen symmetry fixes finitely many points.
The marked isolated points occur precisely in the lower summand. -/
theorem lower_motion [T0Space Z] [AbelianHomeomorphismGroup Z]
    [AbelianHomeomorphismGroup T] {f : Z ≃ₜ Z} {g : T ≃ₜ T}
    (hf : FixedByAll f) (hg : FixedByAll g)
    (hn : (∃ z, f z ≠ z) ∨ ∃ t, g t ≠ t)
    (hx : (∃ z, f z = z) ∨ ∃ t, g t = t)
    (hc : ∀ t, IsClosed ({t} : Set T) → g t = t) :
    ∃ P : End Z T → Prop,
      Marks P (∃ z : Z, IsOpen ({z} : Set Z) ∧ f z ≠ z)
        False True (¬HasClosedPoint T) False ∧
      MarkedFibres.Controlled P ∧
      ({x | ¬P x}.Finite ↔ {z | f z = z}.Finite ∧ {t | g t = t}.Finite) ∧
      (¬TorsionHomeomorphismGroup (End Z T) → Nonperiodic P) := by
  have : AbelianHomeomorphismGroup (End Z T) := abelian_iff.mpr ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace (End Z T) := GenericRoot.preconnected
  obtain ⟨e, he, hl, hh, hfin⟩ := ordered_motion f g hf hg
  have hne : e ≠ Homeomorph.refl _ := by
    intro h
    rcases hn with ⟨z, hz⟩ | ⟨t, ht⟩
    · exact hz (low.inj ((hl z).symm.trans (DFunLike.congr_fun h _)))
    exact ht (high.inj ((hh t).symm.trans (DFunLike.congr_fun h _)))
  have hcl (x : End Z T) (h : IsClosed ({x} : Set (End Z T))) : e x = x := by
    cases x with
    | low z => cases (show high (Classical.arbitrary T) = low z from
        (across _ _).mem_closed h (mem_singleton _))
    | high t =>
      have ht := h.preimage high_closed.continuous
      rw [show (high : T → End Z T) ⁻¹' {high t} = {t} by ext; simp] at ht
      rw [hh, hc _ ht]
  have hu (t : T) : ¬IsOpen ({high t} : Set (End Z T)) := by
    intro h
    cases (show low (Classical.arbitrary Z) = high t from
      (across _ _).mem_open h (mem_singleton _))
  have ho (z : Z) (hz : IsOpen ({z} : Set Z)) : IsOpen ({low z} : Set (End Z T)) := by
    rw [← image_singleton]
    exact low_open.isOpenMap _ hz
  have hp (z : Z) : ¬IsClosed ({low z} : Set (End Z T)) := by
    intro h
    cases (show high (Classical.arbitrary T) = low z from
      (across _ _).mem_closed h (mem_singleton _))
  refine ⟨active e, ?_, active_controlled he, ?_, ?_⟩
  · refine ⟨?_, ⟨e, hne, active_iff he e, fun _ h ↦ h⟩, ?_, ?_, iff_false_intro ?_,
      iff_true_intro ?_, ?_, iff_false_intro ?_⟩
    · rcases hx with ⟨z, hz⟩ | ⟨t, ht⟩
      · exact ⟨low z, not_not.mpr (by rw [hl, hz])⟩
      exact ⟨high t, not_not.mpr (by rw [hh, ht])⟩
    · by_cases ha : ∃ z : Z, IsOpen ({z} : Set Z) ∧ f z ≠ z
      · obtain ⟨z, hz, hn⟩ := ha
        exact ⟨low z, ho z hz, hp z, fun _ h ↦ hn (low.inj ((hl z).symm.trans h))⟩
      obtain ⟨z, hz, -⟩ := InfiniteBase.isolated (Classical.arbitrary Z)
      exact ⟨low z, ho z hz, hp z, fun h ↦ (ha h).elim⟩
    · rintro (z | t) h ha
      · have ho' := h.preimage low_open.continuous
        rw [show (low : Z → End Z T) ⁻¹' {low z} = {z} by ext; simp] at ho'
        exact ⟨z, ho', fun he' ↦ ha (by rw [hl, he'])⟩
      exact (hu t h).elim
    · rintro ⟨x, hx, h⟩
      exact h (hcl _ hx)
    · exact fun _ _ _ _ _ hz h _ _ ↦ (h (hcl _ hz)).elim
    · rw [← closedPoint_iff (Z := Z)]
      constructor
      · intro h hc
        obtain ⟨x, hx⟩ := hc.exists_isClosed
        exact h x hx (hcl _ hx)
      exact fun hn _ h ↦ (hn ⟨_, h⟩).elim
    rintro ⟨_, (z | t), h, ha⟩
    · exact h (low_connected (w := f z) (fun he' ↦ ha (by rw [hl, he'])))
    exact (hu t ((isClosed_or_isOpen_of_cut h).resolve_left fun hc' ↦ ha (hcl _ hc')))
  · simpa [active] using hfin
  intro ht
  by_contra hn
  exact ht ⟨fun d ↦ by_contra fun h ↦ hn ⟨d, active_iff he d, h⟩⟩

end TopologyByExample.MarkedFibres.Moving

namespace TopologyByExample.ArtinianEnds.End

universe u

variable {Z T : Type u} [TopologicalSpace Z] [TopologicalSpace T]

/-- Adding a nonempty lower summand forces totality on the upper
part whenever the whole space is completely normal. -/
theorem completelyNormal_both [Nonempty Z] [ArtinianSpace Z] [ArtinianSpace T] :
    CompletelyNormalSpace (End Z T) ↔ CompletelyNormalSpace Z ∧ HereditarilyConnectedSpace T := by
  have : AlexandrovDiscrete (End Z T) := ArtinianSpace.alexandrov
  constructor
  · intro h
    have : HereditarilyConnectedSpace T := by
      apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
      intro U hu V hv _
      by_cases h' : U ⊆ V
      · exact Or.inl h'
      obtain ⟨x, hx, hn⟩ := not_subset.mp h'
      refine Or.inr fun y hy ↦ ?_
      let z := Classical.arbitrary Z
      rcases completelyNormal_iff_specializes.mp h (low z) (high x) (high y)
          (across z x) (across z y) with hs | hs
      · exact (hn ((high_spec.mp hs).mem_open hv hy)).elim
      exact (high_spec.mp hs).mem_open hu hx
    exact ⟨completelyNormal_iff.mp h, inferInstance⟩
  rintro ⟨h, ht⟩
  exact completelyNormal_iff.mpr h

/-- A nonempty finite lower summand preserves the covering tests
of an arbitrary infinite upper part. -/
theorem finite_lower [Finite Z] [T0Space Z] [Nonempty Z] [Infinite T] [ArtinianSpace T]
    [T0Space T] : ArtinianSpace (End Z T) ∧ T0Space (End Z T) ∧ #(End Z T) = #T ∧
    (UltraconnectedSpace (End Z T) ↔ UltraconnectedSpace T) ∧
    (CompletelyNormalSpace (End Z T) ↔ CompletelyNormalSpace Z ∧ HereditarilyConnectedSpace T) ∧
    (ExtremallyDisconnected (End Z T) ↔ HasGenericPoint Z) ∧
    (LocallyFiniteSpace (End Z T) ↔ LocallyFiniteSpace T) ∧
    (LocallyCountableSpace (End Z T) ↔ LocallyCountableSpace T) ∧
    (CompactSpace (End Z T) ↔ CompactSpace T) ∧
    (CountablyCompactSpace (End Z T) ↔ CountablyCompactSpace T) ∧
    (LindelofSpace (End Z T) ↔ LindelofSpace T) ∧
    (CoherentSpace (End Z T) ↔ CoherentSpace T) ∧
    (HasClosedPoint (End Z T) ↔ HasClosedPoint T) := by
  have : ArtinianSpace Z := inferInstanceAs (WellFoundedLT (Opens Z))
  have hco : CoherentSpace Z := ⟨fun _ _ _ _ _ _ ↦ (toFinite _).isCompact⟩
  have hc : CompactSpace Z := ⟨(toFinite _).isCompact⟩
  refine ⟨inferInstance, inferInstance, ?_, ultra_iff, completelyNormal_both,
    extremal_iff, locallyFinite_iff.trans (and_iff_right inferInstance),
    locallyCountable_iff.trans (and_iff_right inferInstance),
    compact_iff, countablyCompact_iff, lindelof_iff,
    coherent_iff.trans ⟨fun h ↦ h.2.1, fun h ↦ ⟨hco, h, Or.inl hc⟩⟩, closedPoint_iff⟩
  rw [Cardinal.mk_congr (equivSum (Z := Z) (T := T)), mk_sum, lift_id, lift_id]
  exact add_eq_right (aleph0_le_mk T)
    ((mk_lt_aleph0_iff.mpr inferInstance).le.trans (aleph0_le_mk T))

/-- Placing one point above an infinite Artinian space preserves
coherence and complete normality. -/
theorem singleton_upper [Infinite Z] [T0Space Z] [ArtinianSpace Z]
    [Nonempty T] [Subsingleton T] :
    ArtinianSpace (End Z T) ∧ T0Space (End Z T) ∧ #(End Z T) = #Z ∧
    CompactSpace (End Z T) ∧ UltraconnectedSpace (End Z T) ∧
    (CompletelyNormalSpace (End Z T) ↔ CompletelyNormalSpace Z) ∧
    (ExtremallyDisconnected (End Z T) ↔ HasGenericPoint Z) ∧
    (CoherentSpace (End Z T) ↔ CoherentSpace Z) ∧
    (LocallyCountableSpace (End Z T) ↔ Countable Z) ∧ ¬LocallyFiniteSpace (End Z T) := by
  have : ArtinianSpace T := inferInstanceAs (WellFoundedLT (Opens T))
  have hco : CoherentSpace T := ⟨fun _ _ _ _ _ _ ↦ (toFinite _).isCompact⟩
  have hc : CompactSpace T := ⟨(toFinite _).isCompact⟩
  have hl : LocallyCountableSpace T := ⟨fun _ ↦ ⟨univ, Filter.univ_mem, to_countable _⟩⟩
  have hu : UltraconnectedSpace T := HereditarilyConnectedSpace.ultraconnectedSpace
  refine ⟨inferInstance, inferInstance, ?_, compact_iff.mpr hc, ultra_iff.mpr hu,
    completelyNormal_iff, extremal_iff, coherent_iff.trans ?_,
    locallyCountable_iff.trans (and_iff_left hl),
    fun h ↦ have := (locallyFinite_iff.mp h).1; _root_.not_finite Z⟩
  · rw [Cardinal.mk_congr (equivSum (Z := Z) (T := T)), mk_sum, lift_id, lift_id]
    exact add_eq_left (aleph0_le_mk Z)
      ((mk_lt_aleph0_iff.mpr inferInstance).le.trans (aleph0_le_mk Z))
  refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, hco, Or.inr fun s t ↦ ?_⟩⟩
  exact ⟨s, specializes_rfl, by rw [Subsingleton.elim t s]⟩

end TopologyByExample.ArtinianEnds.End
