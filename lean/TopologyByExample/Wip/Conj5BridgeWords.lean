/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgePresentation

/-!
# Infinite words in one fiber of an open map

The words whose letters lie in a common fiber form a closed subspace of the
countable power. Each coordinate projection is open, since a basic open set
imposes only finitely many open conditions on the chosen letter and its image.
This transfers nowhere local compactness from the alphabet to the word space.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Conj5Bridge

open PolishSpaces

variable {Z Y : Type} [TopologicalSpace Z] [TopologicalSpace Y] {p : Z → Y}

/-- Each letter can be varied openly among words whose letters project to the same point. -/
theorem isOpenMap_letter (hp : Continuous p) (ho : IsOpenMap p) (i : ℕ) :
    IsOpenMap (fun x : {x : ℕ → Z // ∀ j, p (x j) = p (x 0)} ↦ x.val i) := by
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.mp hU
  have hxV : x.val ∈ V := by
    change x ∈ Subtype.val ⁻¹' V
    rwa [hVU]
  obtain ⟨I, A, hA, hAV⟩ := isOpen_pi_iff.mp hV x.val hxV
  let B (j : ℕ) := if j = i then A j else p ⁻¹' (p '' A j)
  have hB (j : ℕ) (hj : j ∈ I) : IsOpen (B j) ∧ x.val i ∈ B j := by
    obtain ⟨hAo, hxA⟩ := hA j hj
    by_cases he : j = i
    · subst j
      simpa only [B, ite_eq_left rfl] using And.intro hAo hxA
    rw [show B j = p ⁻¹' (p '' A j) from ite_eq_right he]
    exact ⟨(ho _ hAo).preimage hp, x.val j, hxA, (x.property j).trans (x.property i).symm⟩
  have hW : IsOpen (⋂ j ∈ I, B j) :=
    I.finite_toSet.isOpen_biInter fun j hj ↦ (hB j hj).1
  refine Filter.mem_of_superset (hW.mem_nhds (mem_iInter₂.mpr fun j hj ↦ (hB j hj).2)) ?_
  intro z hz
  have hchoose (j : ℕ) : ∃ w : Z, (j ∈ I → w ∈ A j) ∧ p w = p z ∧ (j = i → w = z) := by
    by_cases he : j = i
    · refine ⟨z, fun hj ↦ ?_, rfl, fun _ ↦ rfl⟩
      simpa only [B, ite_eq_left he] using mem_iInter₂.mp hz j hj
    by_cases hj : j ∈ I
    · have hz' : z ∈ p ⁻¹' (p '' A j) := by
        simpa only [B, ite_eq_right he] using mem_iInter₂.mp hz j hj
      obtain ⟨w, hw, hwz⟩ := hz'
      exact ⟨w, fun _ ↦ hw, hwz, fun h ↦ (he h).elim⟩
    exact ⟨z, fun h ↦ (hj h).elim, rfl, fun _ ↦ rfl⟩
  choose w hwA hw hwi using hchoose
  refine ⟨⟨w, fun j ↦ (hw j).trans (hw 0).symm⟩, ?_, hwi i rfl⟩
  rw [← hVU]
  exact hAV hwA

/-- Infinite words in common fibers give another open presentation of the same space. -/
theorem word_space [PolishSpace Z] [ZeroDimensionalSpace Z] [NowhereLocallyCompactSpace Z]
    [PolishSpace Y] (hp : Continuous p) (ho : IsOpenMap p) (hs : Function.Surjective p) :
    let R := {x : ℕ → Z // ∀ i, p (x i) = p (x 0)}
    let q : R → Y := fun x ↦ p (x.val 0)
    PolishSpace R ∧ ZeroDimensionalSpace R ∧ NowhereLocallyCompactSpace R ∧
      Continuous q ∧ IsOpenMap q ∧ Function.Surjective q := by
  intro R q
  let a : R → Z := fun x ↦ x.val 0
  have ha : Continuous a := (continuous_apply 0).comp continuous_subtypeVal
  have hao : IsOpenMap a := isOpenMap_letter hp ho 0
  have hclosed : IsClosed {x : ℕ → Z | ∀ i, p (x i) = p (x 0)} := by
    rw [ofPred_forall]
    exact isClosed_iInter fun i ↦
      isClosed_eq (hp.comp (continuous_apply i)) (hp.comp (continuous_apply 0))
  have hzero : ZeroDimensionalSpace R :=
    zeroDimensionalSpace_of_isInducing (f := (Subtype.val : R → ℕ → Z)) ⟨rfl⟩
  refine ⟨hclosed.polishSpace, hzero, ?_, hp.comp ha, ho.comp hao, ?_⟩
  · refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
    have hx' : a x ∈ interior (a '' K) :=
      interior_maximal (image_mono interior_subset) (hao _ isOpen_interior)
        (mem_image_of_mem a hx)
    rw [NowhereLocallyCompactSpace.out _ (hK.image ha)] at hx'
    exact hx'
  · intro y
    obtain ⟨z, rfl⟩ := hs y
    exact ⟨⟨fun _ ↦ z, fun _ ↦ rfl⟩, rfl⟩

end TopologyByExample.Conj5Bridge
