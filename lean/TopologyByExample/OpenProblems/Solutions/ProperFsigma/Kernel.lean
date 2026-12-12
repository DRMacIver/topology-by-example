/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A countable certificate for a proper Fσ set

In a Polish space, delete every open set on which a given set is Gδ. On the closed
remainder the set and its complement are both dense. Countable sequences with that
common closure certify that a given Fσ set cannot also be Gδ, by the Baire theorem.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

variable {X : Type} [TopologicalSpace X] [PolishSpace X]

/-- A set that fails to be Gδ has a nonempty closed subspace on which both sides are dense. -/
theorem kernel {A : Set X} (hbad : ¬ IsGδ A) :
    ∃ P : Set X, P.Nonempty ∧ IsClosed P ∧ P ⊆ closure (P ∩ A) ∧ P ⊆ closure (P ∩ Aᶜ) := by
  classical
  let S := {V : Set X | IsOpen V ∧ IsGδ (A ∪ Vᶜ)}
  let U := ⋃₀ S
  let P := Uᶜ
  have hU : IsOpen U := isOpen_sUnion fun V hV ↦ hV.1
  have hG : IsGδ (A ∪ P) := by
    obtain ⟨T,hTc,hTS,hTU⟩ := isOpen_sUnion_countable S fun V hV ↦ hV.1
    have hEq : A ∪ P = ⋂ V ∈ T, (A ∪ Vᶜ) := by
      simp only [P,U,← hTU]
      ext x
      simp only [mem_union, mem_compl_iff, mem_sUnion, mem_iInter]
      grind
    exact hEq ▸ IsGδ.biInter hTc fun V hV ↦ (hTS hV).2
  have hn : P.Nonempty := by
    by_contra! he
    exact hbad (by simpa [he] using hG)
  refine ⟨P,hn,hU.isClosed_compl,?_,?_⟩
  · intro x hx
    apply mem_closure_iff.mpr
    intro V hV hxV
    by_contra! h
    have he : A ∪ Vᶜ = ((A ∪ P) ∩ U) ∪ Vᶜ := by
      ext z
      change (z ∈ A ∨ z ∉ V) ↔ ((z ∈ A ∨ z ∉ U) ∧ z ∈ U) ∨ z ∉ V
      have hh : ¬ (z ∈ V ∧ z ∈ P ∧ z ∈ A) := fun hz ↦ not_nonempty_iff_eq_empty.mpr h ⟨z,hz⟩
      dsimp only [P, mem_compl_iff] at hh
      grind
    exact hx (mem_sUnion.mpr ⟨V, ⟨hV, he ▸ (hG.inter hU.isGδ).union hV.isClosed_compl.isGδ⟩, hxV⟩)
  · intro x hx
    apply mem_closure_iff.mpr
    intro V hV hxV
    by_contra! h
    have he : A ∪ Vᶜ = (A ∪ P) ∪ Vᶜ := by
      ext z
      change (z ∈ A ∨ z ∉ V) ↔ (z ∈ A ∨ z ∈ P) ∨ z ∉ V
      have hh : ¬ (z ∈ V ∧ z ∈ P ∧ z ∉ A) := fun hz ↦ not_nonempty_iff_eq_empty.mpr h ⟨z,hz⟩
      grind
    exact hx (mem_sUnion.mpr ⟨V, ⟨hV, he ▸ hG.union hV.isClosed_compl.isGδ⟩, hxV⟩)

private theorem sequence_for {P Z : Set X} (hn : P.Nonempty) (hc : IsClosed P)
    (hd : P ⊆ closure (P ∩ Z)) : ∃ s : ℕ → X, range s ⊆ Z ∧ closure (range s) = P := by
  obtain ⟨T,hTc,hT,hC⟩ := exists_countable_dense_subset (P ∩ Z)
  have eqn : closure T = P := subset_antisymm
    (hc.closure_subset_iff.mpr (hT.trans inter_subset_left))
    (hd.trans (by simpa using closure_mono hC))
  have hne : T.Nonempty := by
    by_contra! h
    exact hn.ne_empty (by simpa [h] using eqn.symm)
  obtain ⟨s,hs⟩ := hTc.exists_eq_range hne
  exact ⟨s, hs ▸ hT.trans inter_subset_right, hs ▸ eqn⟩

/-- Two sequences on opposite sides of A with the same closed support. -/
def Cert (A : Set X) (p q : ℕ → X) : Prop :=
  range p ⊆ A ∧ range q ⊆ Aᶜ ∧ closure (range p) = closure (range q)

/-- Every non-Gδ set admits a pair of certifying sequences. -/
theorem exists_cert {A : Set X} (h : ¬ IsGδ A) : ∃ p q, Cert A p q := by
  obtain ⟨P, hn, hc, h1, h2⟩ := kernel h
  obtain ⟨p, hp, ep⟩ := sequence_for hn hc h1
  obtain ⟨q, hq, eq⟩ := sequence_for hn hc h2
  exact ⟨p, q, hp, hq, ep.trans eq.symm⟩

/-- A pair of certifying sequences prevents an Fσ set from being Gδ. -/
theorem Cert.not_gdelta {A : Set X} {p q : ℕ → X} (h : Cert A p q) (hF : IsGδ Aᶜ) :
    ¬ IsGδ A := by
  intro hG
  let P := closure (range p)
  have : PolishSpace P := isClosed_closure.polishSpace
  have : Nonempty P := ⟨p 0, subset_closure (mem_range_self _)⟩
  have dense_side (Z : Set X) (r : ℕ → X) (hs : range r ⊆ Z) (he : closure (range r) = P) :
      Dense (Subtype.val ⁻¹' Z : Set P) := by
    intro x
    apply closure_subtype.mpr
    refine closure_mono ?_ (he.symm ▸ x.property : x.val ∈ closure (range r))
    rintro z hz
    exact ⟨⟨z, he ▸ subset_closure hz⟩, hs hz, rfl⟩
  have r1 : (Subtype.val ⁻¹' A : Set P) ∈ residual P := mem_residual.mpr
    ⟨_, Subset.rfl, hG.preimage continuous_subtypeVal,
    dense_side A p h.1 rfl⟩
  have r2 : (Subtype.val ⁻¹' Aᶜ : Set P) ∈ residual P := mem_residual.mpr
    ⟨_, Subset.rfl, hF.preimage continuous_subtypeVal,
    dense_side Aᶜ q h.2.1 h.2.2.symm⟩
  obtain ⟨x,hx,hxc⟩ := (dense_of_mem_residual (inter_mem r1 r2)).nonempty
  exact hxc hx

end TopologyByExample.OpenProblems.Solutions.ProperFsigma
