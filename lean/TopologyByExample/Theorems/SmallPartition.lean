/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallBasis
public import Mathlib.Topology.Separation.Regular
import Mathlib.Order.Disjointed
import Mathlib.Order.Filter.Bases.Finite

/-!
# Disjoint open refinements over ultrafilters containing a small set

Partition the union of finitely many small sets into closed pieces. Separate
the pieces by open neighbourhoods in the original space. Each ultrafilter
containing the union contains one of the pieces, so the corresponding
neighbourhoods in the extension still cover the required ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter
open scoped Function

namespace TopologyByExample.SmallEnvelope

variable {X : Type}

private theorem disjoint_plus {A B V W : Set X} (hab : Disjoint A B) (hvw : Disjoint V W) :
    Disjoint (plus A V) (plus B W) := by
  apply disjoint_left.mpr
  rintro (x | u | _) hs ht
  · have hx : x ∈ V := by simpa [plus] using hs
    exact disjoint_left.mp hvw hx (by simpa [plus] using ht)
  · have h : A ∩ B ∈ u :=
      inter_mem (by simpa [plus] using hs) (by simpa [plus] using ht)
    obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem (f := u.toFilter) h
    exact disjoint_left.mp hab hx hy
  · simp [plus] at hs

private theorem plus_mono {A B V W : Set X} (hab : A ⊆ B) (hvw : V ⊆ W) :
    plus A V ⊆ plus B W := by
  refine union_subset_union (image_mono hvw) ?_
  rintro _ ⟨u, hu, rfl⟩
  exact added_mem_hat.mpr (mem_of_superset (f := u.toFilter) hu hab)

variable [TopologicalSpace X]

private theorem open_patch {A V K : Set X} (ha : Small A) (hv : IsOpen V) (hs : A ⊆ V)
    (hk : IsCompact K) (hc : K.Countable) : IsOpen (plus A V \ (old '' K)) :=
  (subbasic_open (.pos A ha V hv hs)).inter (subbasic_open (.avoid K hk hc))

private theorem shrink [NormalSpace X] {ι : Type} [Finite ι] {D : Set X}
    (A V K : ι → Set X) (ha : ∀ i, Small (A i)) (hv : ∀ i, IsOpen (V i))
    (hs : ∀ i, A i ⊆ V i) (hk : ∀ i, IsCompact (K i)) (hc : ∀ i, (K i).Countable)
    (hu : ∀ u : Ultrafilter X, D ∈ u → ∃ i, A i ∈ u) :
    ∃ W : ι → Set (SmallEnvelope X), (∀ i, IsOpen (W i)) ∧
      (∀ i, W i ⊆ plus (A i) (V i) \ (old '' K i)) ∧
      (∀ x ∈ hat D, ∃ i, x ∈ W i) ∧ Pairwise (Disjoint on W) := by
  let := Fintype.ofFinite ι
  obtain ⟨E, he, heq, hd⟩ := Fintype.exists_disjointed_le A
  have hsE (i) := (ha i).subset (he i)
  have hsep : Pairwise (Disjoint on fun i ↦ 𝓝ˢ (E i)) :=
    fun i j hij ↦ disjoint_nhdsSet_nhdsSet (hsE i).closed (hsE j).closed (hd hij)
  obtain ⟨O, ho, hdo⟩ :=
    hsep.exists_mem_filter_basis_of_disjoint (fun i ↦ hasBasis_nhdsSet (E i))
  refine ⟨fun i ↦ plus (E i) (O i ∩ V i) \ (old '' K i), fun i ↦ ?_, fun i ↦ ?_, ?_, ?_⟩
  · exact open_patch (hsE i) ((ho i).1.inter (hv i))
      (subset_inter (ho i).2 ((he i).trans (hs i))) (hk i) (hc i)
  · exact sdiff_subset_sdiff_left (plus_mono (he i) inter_subset_right)
  · rintro _ ⟨u, huD, rfl⟩
    obtain ⟨i, hi⟩ := hu u huD
    have hUnion : (⋃ j, E j) = ⋃ j, A j := by
      simpa only [Finset.sup_eq_iSup, Finset.mem_univ, iSup_pos] using! heq
    have hmem : (⋃ j, E j) ∈ u := by
      rw [hUnion]
      exact mem_of_superset (f := u.toFilter) hi (subset_iUnion A i)
    have hm : ∀ᶠ x in u, ∃ j, x ∈ E j :=
      Filter.eventually_of_mem hmem fun _ h ↦ mem_iUnion.mp h
    obtain ⟨j, hj⟩ := Ultrafilter.eventually_exists_iff.mp hm
    exact ⟨j, by simpa [plus] using (show E j ∈ u from hj)⟩
  · intro i j hij
    exact (disjoint_plus (hd hij) ((hdo hij).mono inter_subset_left inter_subset_left)).mono
      sdiff_subset sdiff_subset

private theorem collect {Y ι J : Type} [TopologicalSpace Y] {U : J → Set Y}
    {F : Set Y} (p : ι → J) (R : ι → Set Y) (ho : ∀ i, IsOpen (R i))
    (hs : ∀ i, R i ⊆ U (p i)) (hc : ∀ x ∈ F, ∃ i, x ∈ R i) (hd : Pairwise (Disjoint on R)) :
    ∃ W : J → Set Y, (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧
      (∀ x ∈ F, ∃ i, x ∈ W i) ∧ Pairwise (Disjoint on W) := by
  refine ⟨fun i ↦ ⋃ j, ⋃ _ : p j = i, R j, fun _ ↦ isOpen_iUnion fun j ↦
    isOpen_iUnion fun _ ↦ ho j, ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hx
    exact hs j hj
  · intro x hx
    obtain ⟨j, hj⟩ := hc x hx
    exact ⟨p j, mem_iUnion₂.mpr ⟨j, rfl, hj⟩⟩
  · intro i j hij
    refine disjoint_left.mpr fun x hi hj ↦ ?_
    obtain ⟨a, rfl, ha⟩ := mem_iUnion₂.mp hi
    obtain ⟨b, rfl, hb⟩ := mem_iUnion₂.mp hj
    exact disjoint_left.mp (hd (fun he ↦ hij (congrArg p he))) ha hb

/-- Over the ultrafilters containing a small set, an open cover admits a
pairwise disjoint open refinement indexed by the same set. -/
theorem hat_shrinking [T4Space X] {n : ℕ} {U : Fin n → Set (SmallEnvelope X)}
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) {D : Set X} (hd : Small D) :
    ∃ W : Fin n → Set (SmallEnvelope X), (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧
      (∀ x ∈ hat D, ∃ i, x ∈ W i) ∧ Pairwise (Disjoint on W) := by
  classical
  let I := {u : Ultrafilter X // D ∈ u}
  choose p hp using fun u : I ↦ hc (added u.val)
  choose A V K ha _ hmem hv hs hk hkc href using
    fun u : I ↦ added_basis (ho (p u)) hd u.property (hp u)
  let B (u : I) := plus (A u) (V u) \ (old '' K u)
  have hbo (u : I) : IsOpen (B u) := open_patch (ha u) (hv u) (hs u) (hk u) (hkc u)
  have hbc : hat D ⊆ ⋃ u, B u := by
    rintro _ ⟨u, hu, rfl⟩
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, by simpa [B, plus] using hmem ⟨u, hu⟩⟩
  obtain ⟨s, hsub⟩ := (compact_hat D).elim_finite_subcover B hbo hbc
  have hu (u : Ultrafilter X) (h : D ∈ u) : ∃ i : s, A i.val ∈ u := by
    obtain ⟨i, hi, hbi⟩ := mem_iUnion₂.mp (hsub (added_mem_hat.mpr h))
    exact ⟨⟨i, hi⟩, by simpa [B, plus] using hbi⟩
  obtain ⟨R, hR, hRU, hRc, hRd⟩ := shrink (fun i : s ↦ A i.val) (fun i ↦ V i.val)
    (fun i ↦ K i.val) (fun i ↦ ha i.val) (fun i ↦ hv i.val) (fun i ↦ hs i.val)
    (fun i ↦ hk i.val) (fun i ↦ hkc i.val) hu
  exact collect (fun i : s ↦ p i.val) R hR (fun i ↦ (hRU i).trans (href i.val)) hRc hRd

end TopologyByExample.SmallEnvelope
