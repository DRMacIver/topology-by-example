/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Spaces.TinyBundle013
import TopologyByExample.Theorems.TinyBundle043

/-!
# Filaments in the square of the dyadic solenoid

The second alternative of TBE-OP-0343 requires a single filament continuum
through each pair of points. Baire category rules this out, and the first
alternative fails for the two axes of the solenoid square. This example
allows any pair to be joined by a connected finite union of filaments, as
in the original definition of filament connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Topology
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Resolved.Filaments

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A filament composant is meagre in the ambient space. -/
public theorem meagre [SecondCountableTopology X] (x : X) : IsMeagre (FilamentComposant x) := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  let D (s : Set (Set X)) := connectedComponentIn (closure (⋃₀ s)) x
  let S := {s : Set (Set X) | s.Finite ∧ s ⊆ B ∧ interior (D s) = ∅}
  have hs : S.Countable := by
    refine (countable_ofPred_finite_subset hc).mono ?_
    intro s h
    exact ⟨h.1, h.2.1⟩
  have hd (s : Set (Set X)) (h : s ∈ S) : IsMeagre (D s) := by
    have hdc : IsClosed (D s) := by
      by_cases hx : x ∈ closure (⋃₀ s)
      · unfold D
        rw [connectedComponentIn_eq_image hx]
        exact isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _
          isClosed_connectedComponent
      · unfold D
        rw [connectedComponentIn_eq_empty hx]
        exact isClosed_empty
    exact IsNowhereDense.isMeagre (by rw [IsNowhereDense, hdc.closure_eq, h.2.2])
  apply (isMeagre_biUnion hs hd).mono
  rintro y ⟨F, ⟨hf, hfc, -, U, hu, hfu, hem⟩, hx, hy⟩
  obtain ⟨V, hv, hfv, hvu⟩ := normal_exists_closure_subset hf.isClosed hu hfu
  obtain ⟨s, hs, hfin, hfs⟩ := hf.elim_finite_subcover_image
    (b := {O ∈ B | O ⊆ V}) (c := id) (fun _ h => hb.isOpen h.1) (by
      intro z hz
      obtain ⟨O, ho, hzO, hOV⟩ := hb.mem_nhds_iff.mp (hv.mem_nhds (hfv hz))
      exact mem_biUnion ⟨ho, hOV⟩ hzO)
  have hsub : F ⊆ closure (⋃₀ s) := by
    intro z hz
    obtain ⟨O, ho, hzo⟩ := mem_iUnion₂.mp (hfs hz)
    exact subset_closure (mem_sUnion.mpr ⟨O, ho, hzo⟩)
  refine mem_iUnion₂.mpr ⟨s, ⟨hfin, fun _ h => (hs h).1, ?_⟩,
    hfc.isPreconnected.subset_connectedComponentIn hx hsub hy⟩
  have hsv := (closure_mono (sUnion_subset fun _ h => (hs h).2)).trans hvu
  exact eq_empty_of_subset_empty ((interior_mono (connectedComponentIn_mono x hsv)).trans
    (hem x hx).subset)

variable [ConnectedSpace X]

private theorem axis {t : X} (hi : IndecomposableSpace X) (U : Set X) (ho : IsOpen U)
    (ht : t ∈ U) (hu : closure U ≠ univ) (e : X × X ≃ₜ X × X) :
    IsFilamentSubcontinuum (e ⁻¹' (univ ×ˢ {t})) := by
  let f (z : X × X) := (e z).2
  have hf : Continuous f := continuous_snd.comp e.continuous
  have hfo : IsOpenMap f := isOpenMap_snd.comp e.isOpenMap
  have hc : IsConnected (e ⁻¹' (univ ×ˢ {t})) := by
    rw [← e.image_symm]
    exact (isConnected_univ.prod isConnected_singleton).image _ e.symm.continuous.continuousOn
  refine ⟨((isClosed_univ.prod isClosed_singleton).preimage e.continuous).isCompact,
    hc, hc.nonempty, f ⁻¹' U, ho.preimage hf, ?_, ?_⟩
  · intro z hz
    change (e z).2 ∈ U
    rwa [show (e z).2 = t from hz.2]
  intro z _
  let C := connectedComponentIn (f ⁻¹' U) z
  have hne : f '' closure C ≠ univ := by
    have hsub : closure C ⊆ f ⁻¹' closure U :=
      closure_minimal ((connectedComponentIn_subset _ _).trans (preimage_mono subset_closure))
        (isClosed_closure.preimage hf)
    exact fun h => hu (eq_univ_of_univ_subset (h.symm.subset.trans (image_subset_iff.mpr hsub)))
  have hem := hi.interior_eq_empty (isClosed_closure.isCompact.image hf)
    (isPreconnected_connectedComponentIn.closure.image f hf.continuousOn) hne
  have hsub := interior_maximal
    (image_mono (show interior C ⊆ closure C from interior_subset.trans subset_closure))
    (hfo _ isOpen_interior)
  exact eq_empty_iff_forall_notMem.mpr fun x hx =>
    (hem.subset (hsub (mem_image_of_mem f hx)) : f x ∈ (∅ : Set X))

omit [T2Space X] in
private theorem cross (t : X) : ¬ IsFilamentSubcontinuum
    ((univ : Set X) ×ˢ {t} ∪ ({t} : Set X) ×ˢ univ) := by
  rintro ⟨-, hcon, -, U, hu, hU, hem⟩
  let z := (t, t)
  have hz : z ∈ ((univ : Set X) ×ˢ {t} ∪ ({t} : Set X) ×ˢ univ) :=
    .inl ⟨trivial, rfl⟩
  have hc := hcon.isPreconnected.subset_connectedComponentIn hz hU
  obtain ⟨P, Q, hp, hq, hP, hQ, hs⟩ := generalized_tube_lemma
    isCompact_univ isCompact_singleton hu (fun x h => hU (.inl h))
  have hsub : P ×ˢ Q ⊆ connectedComponentIn U z := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    have hy' : (t, y) ∈ connectedComponentIn U z := hc (.inr ⟨rfl, trivial⟩)
    rw [connectedComponentIn_eq hy']
    refine (isConnected_univ.prod (isConnected_singleton (x := y))).isPreconnected
      |>.subset_connectedComponentIn (show (t, y) ∈ (univ : Set X) ×ˢ {y} from ⟨trivial, rfl⟩)
        ?_ (show (x, y) ∈ (univ : Set X) ×ˢ {y} from ⟨trivial, rfl⟩)
    rintro ⟨w, u⟩ ⟨hw, h⟩
    exact hs ⟨hP hw, (show u = y from h).symm ▸ hy⟩
  exact (hem z hz).subset (interior_maximal hsub (hp.prod hq)
    (show z ∈ P ×ˢ Q from ⟨hP trivial, hQ rfl⟩))

private theorem axes [Nontrivial X] (hi : IndecomposableSpace X) (t : X) :
    IsFilamentSubcontinuum ((univ : Set X) ×ˢ {t}) ∧
    IsFilamentSubcontinuum ({t} ×ˢ (univ : Set X)) := by
  obtain ⟨r, hr⟩ := exists_ne t
  obtain ⟨U, hu, ht, hU⟩ := normal_exists_closure_subset isClosed_singleton
    isClosed_singleton.isOpen_compl
    (show ({t} : Set X) ⊆ {r}ᶜ from singleton_subset_iff.mpr hr.symm)
  have hu' : closure U ≠ univ := fun h ↦ hU (h.symm.subset (mem_univ r)) rfl
  refine ⟨axis hi U hu (ht rfl) hu' (Homeomorph.refl _), ?_⟩
  rw [← preimage_swap_prod]
  exact axis hi U hu (ht rfl) hu' (Homeomorph.prodComm _ _)

/-- The solenoid square does satisfy the finite-union alternative.
Use a horizontal and a vertical axis through the respective endpoints. -/
public theorem two_axes (x y : DyadicSolenoid.Space × DyadicSolenoid.Space) :
    ∃ F : Fin 2 → Set (DyadicSolenoid.Space × DyadicSolenoid.Space),
      (∀ i, IsFilamentSubcontinuum (F i)) ∧ IsConnected (⋃ i, F i) ∧
        x ∈ ⋃ i, F i ∧ y ∈ ⋃ i, F i := by
  let A := (univ : Set DyadicSolenoid.Space) ×ˢ {x.2}
  let B := {y.1} ×ˢ (univ : Set DyadicSolenoid.Space)
  have ha : IsFilamentSubcontinuum A := (axes DyadicSolenoid.indecomposable x.2).1
  have hb : IsFilamentSubcontinuum B := (axes DyadicSolenoid.indecomposable y.1).2
  let F (i : Fin 2) := if i = 0 then A else B
  have e : ⋃ i, F i = A ∪ B := by
    refine Subset.antisymm (iUnion_subset fun i ↦ ?_) (union_subset ?_ ?_)
    · unfold F
      split
      exacts [subset_union_left, subset_union_right]
    · exact subset_iUnion F 0
    · simpa [F] using subset_iUnion F 1
  refine ⟨F, fun i ↦ ?_, ?_⟩
  · unfold F
    split
    exacts [ha, hb]
  · rw [e]
    exact ⟨IsConnected.union ⟨(y.1, x.2), ⟨trivial, rfl⟩, ⟨rfl, trivial⟩⟩ ha.2.1 hb.2.1,
      Or.inl ⟨trivial, rfl⟩, Or.inr ⟨rfl, trivial⟩⟩

/-- TBE-OP-0343 is false with the single-filament quantifier. -/
public theorem op0343 : ¬ PrajsHomogeneousFilamentAdditiveOrFilamentConnected := by
  let S := DyadicSolenoid.Space
  let t : S := 1
  have hhom : IsHomogeneousSpace (S × S) :=
    fun x y => ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩
  intro h
  rcases h (S × S) ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
      hhom with hadd | hp
  · obtain ⟨a, hb⟩ := axes DyadicSolenoid.indecomposable t
    exact cross t (hadd _ _ a hb ⟨(t, t), ⟨trivial, rfl⟩, ⟨rfl, trivial⟩⟩)
  · apply not_isMeagre_of_isOpen isOpen_univ (univ_nonempty (α := S × S))
    exact (meagre (t, t)).mono fun y _ => hp _ y

end TopologyByExample.OpenProblems.Resolved.Filaments
