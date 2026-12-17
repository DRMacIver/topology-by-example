/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedSeparators
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable

/-!
# Countable dispersion sets under CH

A second-countable biconnected space has a countable dispersion set under CH.
In the absence of such a set, every countable deletion leaves a unique
nondegenerate component. Choose one of least closure. Every further countable
deletion preserves a connected dense subset of that component. A Bernstein
argument then produces disjoint nondegenerate connected sets. The argument
uses no separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [BiconnectedSpace X]

/-- The unique nontrivial component after a deletion, when it exists. -/
private theorem exists_large_component {A : Set X} (h : ¬IsTotallyDisconnected Aᶜ) :
    ∃ C : Set X, C ⊆ Aᶜ ∧ IsPreconnected C ∧ C.Nontrivial ∧
      ∀ B : Set X, B ⊆ Aᶜ → IsPreconnected B → B.Nontrivial → B ⊆ C := by
  rw [IsTotallyDisconnected] at h
  push Not at h
  obtain ⟨B, hBA, hBc, hBn⟩ := h
  obtain ⟨x, hx⟩ := hBn.nonempty
  let C := connectedComponentIn Aᶜ x
  have hCn : C.Nontrivial := hBn.mono (hBc.subset_connectedComponentIn hx hBA)
  have hCc : IsPreconnected C := isPreconnected_connectedComponentIn
  refine ⟨C, connectedComponentIn_subset _ _, hCc, hCn, ?_⟩
  intro E hEA hEc hEn
  have hEC : (E ∩ C).Nonempty := by
    by_contra hempty
    have hd := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hempty)
    exact (BiconnectedSpace.subsingleton_or_subsingleton hEc hCc hd).elim
      hEn.not_subsingleton hCn.not_subsingleton
  obtain ⟨z, hzE, hzC⟩ := hEC
  have heq : connectedComponentIn Aᶜ z = C := (connectedComponentIn_eq hzC).symm
  rw [← heq]
  exact hEc.subset_connectedComponentIn hzE hEA

variable [SecondCountableTopology X]

/-- A component in which a dense connected subset survives every countable deletion. -/
private theorem exists_persistent_component (h : ¬HasCountableDispersionSet X) :
    ∃ C : Set X, C.Nontrivial ∧ ∀ D : Set X, D.Countable →
      ∃ E : Set X, E ⊆ C ∧ E ⊆ Dᶜ ∧ E.Nontrivial ∧ IsPreconnected E ∧ C ⊆ closure E := by
  let I := {A : Set X // A.Countable}
  choose C hCA hCc hCn hCmax using fun A : I ↦
    exists_large_component (A := A.val) (fun ht ↦ h ⟨A.val, A.property, ht⟩)
  have hmono : ∀ A B : I, A.val ⊆ B.val → C B ⊆ C A := by
    intro A B hAB
    exact hCmax A (C B) ((hCA B).trans (compl_subset_compl.mpr hAB)) (hCc B) (hCn B)
  obtain ⟨J, hJc, hJ⟩ := isOpen_iUnion_countable
    (fun A : I ↦ (closure (C A))ᶜ) fun _ ↦ isClosed_closure.isOpen_compl
  let A : I := ⟨⋃ B ∈ J, B.val, hJc.biUnion fun B _ ↦ B.property⟩
  refine ⟨C A, hCn A, fun D hD ↦ ?_⟩
  let B : I := ⟨A.val ∪ D, A.property.union hD⟩
  refine ⟨C B, hmono A B subset_union_left,
    (hCA B).trans (compl_subset_compl.mpr subset_union_right), hCn B, hCc B, ?_⟩
  intro x hx
  by_contra hxB
  have hxU : x ∈ ⋃ T : I, (closure (C T))ᶜ := mem_iUnion.mpr ⟨B, hxB⟩
  rw [← hJ] at hxU
  obtain ⟨T, hT, hxT⟩ := mem_iUnion₂.mp hxU
  exact hxT (subset_closure (hmono T A (fun y hy ↦ mem_iUnion₂.mpr ⟨T, hT, hy⟩) hx))

/-- Under CH every second-countable biconnected space has a countable dispersion set. -/
theorem hasCountableDispersionSet_of_secondCountable_biconnected_ch
    (hCH : continuum.{0} = aleph 1) : HasCountableDispersionSet X := by
  by_contra h
  obtain ⟨C, hC, hsurvive⟩ := exists_persistent_component h
  let obstacle (U V : Set X) := C ∩ ((U ∩ V) ∪ (U ∪ V)ᶜ)
  let G := {S : Set X | ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧
    (C ∩ U).Nonempty ∧ (C ∩ V).Nonempty ∧ S = obstacle U V}
  have hsize : ∀ S ∈ G, continuum ≤ #S := by
    rintro S ⟨U, V, hU, hV, ⟨u, hu, huU⟩, ⟨v, hv, hvV⟩, rfl⟩
    have hc' : continuum.{u} = aleph 1 := by
      simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using
        congrArg Cardinal.lift.{u} hCH
    rw [hc', aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    intro hc
    obtain ⟨E, hEC, hES, -, hE, hCE⟩ := hsurvive _ hc
    have hcov : E ⊆ U ∪ V := by
      intro x hx
      by_contra hn
      exact hES hx ⟨hEC hx, Or.inr hn⟩
    obtain ⟨x, hx, hxU, hxV⟩ := hE U V hU hV hcov
      (by rw [inter_comm]; exact mem_closure_iff.mp (hCE hu) U hU huU)
      (by rw [inter_comm]; exact mem_closure_iff.mp (hCE hv) V hV hvV)
    exact hES hx ⟨hEC hx, Or.inl ⟨hxU, hxV⟩⟩
  have hcard : #G ≤ continuum := by
    obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis X
    have : CountableNetwork X := ⟨⟨b, hbc, fun _ _ ho hx ↦ hb.exists_subset_of_mem_open hx ho⟩⟩
    let O := {U : Set X | IsOpen U}
    have hO : #O ≤ continuum := CountableNetwork.mk_isOpen_le_continuum
    let f : O × O → Set X := fun p ↦ obstacle p.1.val p.2.val
    have hsub : G ⊆ range f := by
      rintro S ⟨U, V, hU, hV, -, -, rfl⟩
      exact ⟨(⟨U, hU⟩, ⟨V, hV⟩), rfl⟩
    refine (mk_le_mk_of_subset hsub).trans (mk_range_le.trans ?_)
    rw [mk_prod, lift_id]
    exact (mul_le_mul' hO hO).trans_eq continuum_mul_self
  obtain ⟨a, b, hab, habC⟩ := hC.pair_subset
  have hcount : ({a, b} : Set X).Countable := (countable_singleton b).insert a
  obtain ⟨E, hEC, hEab, hEn, -⟩ := hsurvive _ hcount
  obtain ⟨c, d, hcd, hcdE⟩ := hEn.pair_subset
  have hd : Disjoint ({a, b} : Set X) {c, d} :=
    disjoint_left.mpr fun _ hx hy ↦ hEab (hcdE hy) hx
  obtain ⟨A, B, ha, hb, hdisj, hit⟩ := exists_disjoint_transversals_of_continuum_family
    hd hcount ((countable_singleton d).insert c) hcard hsize
  have conn (T : Set X) (ht : ∀ S ∈ G, (T ∩ S).Nonempty) : IsPreconnected (T ∩ C) := by
    rintro U V hU hV hcov ⟨u, hu, huU⟩ ⟨v, hv, hvV⟩
    obtain ⟨x, hx, hxC, hxUV⟩ :=
      ht _ ⟨U, V, hU, hV, ⟨u, hu.2, huU⟩, ⟨v, hv.2, hvV⟩, rfl⟩
    exact ⟨x, ⟨hx, hxC⟩, hxUV.resolve_right (fun hn ↦ hn (hcov ⟨hx, hxC⟩))⟩
  have hA := conn A fun S hS ↦ (hit S hS).1
  have hB := conn B fun S hS ↦ (hit S hS).2
  exact (BiconnectedSpace.subsingleton_or_subsingleton hA hB
    (hdisj.mono inter_subset_left inter_subset_left)).elim
      ((nontrivial_of_pair_subset hab (subset_inter ha habC)).not_subsingleton)
      ((nontrivial_of_pair_subset hcd (subset_inter hb (hcdE.trans hEC))).not_subsingleton)

end TopologyByExample
