/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DispersionApex
public import TopologyByExample.Operators.DispersionSite

/-!
# Recognising a finite union of dispersion spaces

Suppose every connected set meeting infinitely many points of a piece
contains its apex. The apexes then form a finite dispersion set. Since
each piece requires its apex in any such set, this set is invariant.
A homeomorphism carrying one apex to another carries the first piece
into the second up to finitely many points. Connectedness removes the
exceptions and symmetry gives equality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.DispersionCycle

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {p : X}

/-- A connected set avoiding the apex is confined to the finitely many
sites where the piece meets the rest, unless it lies in the piece. -/
theorem finite_trace {f : X → Y} (hf : IsClosedEmbedding f)
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) {A : Set Y} (hc : range f ∪ A = univ)
    (hi : (A ∩ range f).Finite) {S : Set Y} (hs : IsPreconnected S) (hm : f p ∉ S)
    (h : (S ∩ A).Nonempty → S ⊆ A) : (S ∩ range f).Finite := by
  by_cases ha : (S ∩ A).Nonempty
  · exact hi.subset (inter_subset_inter (h ha) Subset.rfl)
  have hsub : S ⊆ f '' ({p}ᶜ : Set X) := by
    intro z hz
    have hmem := hc.symm.subset (mem_univ z)
    obtain ⟨x, rfl⟩ := hmem.resolve_right fun hza ↦ ha ⟨z, hz, hza⟩
    exact ⟨x, fun he ↦ hm ((show x = p from he) ▸ hz), rfl⟩
  exact (hf.isEmbedding.isTotallyDisconnected_image.mpr hp S hsub hs).finite.subset
    inter_subset_left

/-- Closed pieces modelled on a single space with a designated apex. -/
structure Cover {ι : Type*} (p : X) (f : ι → X → Y) : Prop where
  /-- Each piece is embedded as a closed subset. -/
  emb : ∀ i, IsClosedEmbedding (f i)
  /-- The pieces cover the space. -/
  cover : ∀ y, ∃ i, y ∈ range (f i)
  /-- An apex lies on no other piece. -/
  unique : ∀ i j, f i p ∈ range (f j) → i = j
  /-- Missing an apex allows at most finitely many points on its piece. -/
  trace : ∀ i (S : Set Y), IsPreconnected S → f i p ∉ S → (S ∩ range (f i)).Finite

namespace Cover

variable {ι : Type*} [Finite ι] {f : ι → X → Y} (h : Cover p f) [T1Space Y]

include h

omit [T1Space Y] in
private theorem finite_sdiff {S : Set Y} (hs : IsPreconnected S) {A : Set Y}
    (ha : ∀ i, f i p ∈ S → range (f i) ⊆ A) : (S \ A).Finite := by
  have ht (i : ι) : ((S \ A) ∩ range (f i)).Finite := by
    by_cases hm : f i p ∈ S
    · exact finite_empty.subset fun _ hz ↦ hz.1.2 (ha i hm hz.2)
    exact (h.trace i S hs hm).subset (inter_subset_inter sdiff_subset Subset.rfl)
  refine (finite_iUnion ht).subset fun y hy ↦ ?_
  obtain ⟨i, hi⟩ := h.cover y
  exact mem_iUnion.mpr ⟨i, hy, hi⟩

/-- The apexes together form a dispersion set. -/
theorem dispersion : IsTotallyDisconnected (range fun i ↦ f i p)ᶜ := by
  intro S hS hs
  have hi := h.finite_sdiff (A := ∅) hs fun i hi ↦ (hS hi ⟨i, rfl⟩).elim
  rw [sdiff_empty] at hi
  exact hs.isDiscrete_iff_subsingleton.mp hi.isDiscrete

variable [PreconnectedSpace X] [Nontrivial X] [T1Space X]

private theorem maps_apex (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (e : Y ≃ₜ Y) (i : ι) :
    ∃ j, f j p = e (f i p) :=
  embedding_apex_mem hp (e.isEmbedding.comp (h.emb i).isEmbedding) (finite_range _) h.dispersion

private theorem maps_piece (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (e : Y ≃ₜ Y)
    {i j : ι} (he : f j p = e (f i p)) : range (e ∘ f i) ⊆ range (f j) := by
  have hc := isPreconnected_range (e.continuous.comp (h.emb i).continuous)
  refine subset_of_finite_remainder (h.emb j).isClosed_range hc
    ⟨_, ⟨p, he.symm⟩, mem_range_self p⟩ (h.finite_sdiff hc ?_)
  rintro k ⟨x, hx⟩
  obtain ⟨l, hl⟩ := h.maps_apex hp e.symm k
  have heq : l = i := h.unique l i ⟨x, (e.eq_symm_apply.mpr hx).trans hl.symm⟩
  subst l
  have hkj : k = j := h.unique k j ⟨p, he.trans (e.eq_symm_apply.mp hl)⟩
  exact hkj ▸ Subset.rfl

/-- Rigidity of the model makes the permutation of copies preserve all labels. -/
theorem permutes [RigidSpace X] (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (e : Y ≃ₜ Y) (i : ι) : ∃ j, e ∘ f i = f j := by
  obtain ⟨j, hj⟩ := h.maps_apex hp e i
  have hr : range (e ∘ f i) = range (f j) := by
    refine Subset.antisymm (h.maps_piece hp e hj) ?_
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy⟩ := h.maps_piece hp e.symm (e.eq_symm_apply.mpr hj.symm) (mem_range_self x)
    exact ⟨y, e.eq_symm_apply.mp hy⟩
  let a := (e.isEmbedding.comp (h.emb i).isEmbedding).toHomeomorph
  let b := (h.emb j).isEmbedding.toHomeomorph
  have hrid := RigidSpace.out ((a.trans (Homeomorph.setCongr hr)).trans b.symm)
  refine ⟨j, ?_⟩
  funext x
  have hx : b.symm ((Homeomorph.setCongr hr) (a x)) = x := DFunLike.congr_fun hrid x
  exact congrArg Subtype.val (b.symm_apply_eq.mp hx)

end Cover

end TopologyByExample.DispersionCycle
