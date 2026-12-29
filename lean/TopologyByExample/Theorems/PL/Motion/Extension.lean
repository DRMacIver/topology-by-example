/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Inverse
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Extension by the identity on a closed cover

Extend the forward and reverse families separately. The construction
works for an arbitrary space and in particular for compact pieces of
a noncompact triangulation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {s u : Set X}

private theorem extend_maps (hs : IsClosed s) (hu : IsClosed u) (h : s ∪ u = univ)
    (g : I → s → s) (hg : Continuous fun p : I × s ↦ g p.1 p.2)
    (hf : ∀ t x, x.val ∈ u → g t x = x) :
    ∃ f : I → X → X, (Continuous fun p : I × X ↦ f p.1 p.2) ∧
      (∀ t (x : s), f t x.val = (g t x).val) ∧ ∀ t x, x ∈ u → f t x = x := by
  classical
  let f (t : I) (x : X) := if hx : x ∈ s then (g t ⟨x, hx⟩).val else x
  have fs (t : I) (x : s) : f t x.val = (g t x).val := dite_eq_left x.property
  have fu (t : I) (x : X) (hx : x ∈ u) : f t x = x := by
    dsimp only [f]
    split
    · rw [hf t _ hx]
    · rfl
  refine ⟨f, ?_, fs, fu⟩
  have he : (Prod.snd : I × X → X) ⁻¹' s ∪ Prod.snd ⁻¹' u = univ := by
    rw [← preimage_union, h, preimage_univ]
  rw [← continuousOn_univ, ← he]
  refine ContinuousOn.union_of_isClosed ?_ ?_ (hs.preimage continuous_snd)
    (hu.preimage continuous_snd)
  · rw [continuousOn_iff_continuous_domRestrict]
    let b : (Prod.snd : I × X → X) ⁻¹' s → I × s := fun p ↦ (p.val.1, ⟨p.val.2, p.property⟩)
    have hb : Continuous b := continuous_subtypeVal.fst.prodMk
      (continuous_subtypeVal.snd.subtype_mk _)
    exact (continuous_subtypeVal.comp (hg.comp hb)).congr fun p ↦
      (fs p.val.1 ⟨p.val.2, p.property⟩).symm
  · exact continuous_snd.continuousOn.congr fun p hp ↦ fu p.1 p.2 hp

/-- An isotopy of one member of a closed cover by two sets extends by
the identity if it fixes the overlap throughout. -/
theorem extend_closed (hs : IsClosed s) (hu : IsClosed u) (h : s ∪ u = univ)
    (H : Isotopy s) (hf : ∀ t x, x.val ∈ u → H.map t x = x) :
    ∃ F : Isotopy X, (∀ t (x : s), F.map t x.val = (H.map t x).val) ∧
      ∀ t x, x ∈ u → F.map t x = x := by
  obtain ⟨f, hc, fs, fu⟩ := extend_maps hs hu h (fun t ↦ H.map t) H.continuous hf
  obtain ⟨g, hd, gs, gu⟩ := extend_maps hs hu h (fun t ↦ (H.map t).symm) H.continuous_symm
    (fun t x hx ↦ (H.map t).symm_apply_eq.mpr (hf t x hx).symm)
  have hx (x : X) : x ∈ s ∪ u := h.symm ▸ mem_univ x
  refine ⟨ofMutual f g hc hd ?_ ?_ ?_, fs, fu⟩
  · intro t x
    rcases hx x with hxs | hxu
    · rw [fs t ⟨x, hxs⟩, gs, Homeomorph.symm_apply_apply]
    · rw [fu t _ hxu, gu t _ hxu]
  · intro t x
    rcases hx x with hxs | hxu
    · rw [gs t ⟨x, hxs⟩, fs, Homeomorph.apply_symm_apply]
    · rw [gu t _ hxu, fu t _ hxu]
  · intro x
    rcases hx x with hxs | hxu
    · rw [fs 0 ⟨x, hxs⟩, H.start]
    · exact fu 0 _ hxu

/-- Extend an isotopy along a closed embedding which covers its open
region of motion in the ambient space. -/
theorem extend_embedding {e : Y → X} (he : IsClosedEmbedding e)
    (ho : IsOpen u) (hu : u ⊆ range e) (H : Isotopy Y)
    (hf : ∀ t y, e y ∉ u → H.map t y = y) :
    ∃ F : Isotopy X, (∀ t y, F.map t (e y) = e (H.map t y)) ∧
      ∀ t x, x ∉ u → F.map t x = x := by
  let b := he.isEmbedding.toHomeomorph
  have hh : range e ∪ uᶜ = univ :=
    eq_univ_of_forall fun x ↦ (em (x ∈ u)).imp_left (fun h ↦ hu h)
  have hs (t : I) (x : range e) (hx : x.val ∈ uᶜ) : (H.conjugate b).map t x = x := by
    obtain ⟨y, rfl⟩ := b.surjective x
    change b (H.map t (b.symm (b y))) = _
    rw [b.symm_apply_apply, hf _ _ hx]
  obtain ⟨F, fs, fo⟩ := extend_closed he.isClosed_range ho.isClosed_compl hh _ hs
  refine ⟨F, fun t y ↦ (fs t (b y)).trans ?_, fo⟩
  change e (H.map t (b.symm (b y))) = _
  rw [b.symm_apply_apply]

end TopologyByExample.FixedPointIndex.Isotopy
