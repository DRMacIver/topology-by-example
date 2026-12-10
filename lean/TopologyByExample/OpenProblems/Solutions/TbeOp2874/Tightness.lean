/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Data.Fintype.Order

/-!
# Countable tightness of countably supported products of countable spaces

A countable set of points can represent every finite pattern on the coordinates in its
own support. The remaining coordinates impose no further restrictions on these points.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2874

private theorem finite_patterns {I X : Type*} {E : I → Type*} [∀ i, Countable (E i)]
    (e : X → ∀ i, E i) (A : Set X) (F : Finset I) :
    ∃ R ⊆ A, R.Countable ∧ ∀ a ∈ A, ∃ b ∈ R, ∀ i ∈ F, e a i = e b i := by
  classical
  let view (x : A) (i : F) := e x.val i.val
  choose rep hrep using fun y : range view ↦ y.property
  refine ⟨range (fun y ↦ (rep y).val), ?_, countable_range _, ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact (rep y).property
  · intro a ha
    let y : range view := ⟨view ⟨a, ha⟩, mem_range_self _⟩
    exact ⟨(rep y).val, mem_range_self y, fun i hi ↦ (congrFun (hrep y) ⟨i, hi⟩).symm⟩

/-- An induced subspace of a product of countable spaces has countable tightness if every
point differs from a fixed base point in only countably many coordinates. -/
theorem countable_tightness {I X : Type*} {E : I → Type*} [∀ i, TopologicalSpace (E i)]
    [∀ i, Countable (E i)] [TopologicalSpace X] {e : X → ∀ i, E i}
    (he : IsInducing e) (o : ∀ i, E i) (hsupp : ∀ x, {i | e x i ≠ o i}.Countable) :
    CountablyTightSpace X := by
  classical
  constructor
  intro A x hx
  choose R hRA hcR hR using finite_patterns e A
  let points (S : Set I) := ⋃ F ∈ {F : Finset I | (F : Set I) ⊆ S}, R F
  have hpts {S : Set I} (hS : S.Countable) : (points S).Countable := by
    have h := (countable_ofPred_finite_subset hS).preimage (Finset.coe_injective (α := I))
    have hidx : {F : Finset I | (F : Set I) ⊆ S}.Countable :=
      h.mono fun F hF ↦ show (F : Set I).Finite ∧ (F : Set I) ⊆ S from
        ⟨F.finite_toSet, hF⟩
    exact hidx.biUnion fun F _ ↦ hcR F
  let step (S : Set I) := S ∪ ⋃ b ∈ points S, {i | e b i ≠ o i}
  let S : ℕ → Set I := fun n ↦ step^[n] {i | e x i ≠ o i}
  have hsucc n : S (n + 1) = step (S n) := Function.iterate_succ_apply' _ _ _
  have hmono : Monotone S :=
    monotone_nat_of_le_succ fun n ↦ (hsucc n) ▸ subset_union_left
  have hcS n : (S n).Countable := by
    induction n with
    | zero => exact hsupp x
    | succ n ih => exact (hsucc n) ▸ ih.union ((hpts ih).biUnion fun b _ ↦ hsupp b)
  let C := ⋃ n, points (S n)
  let J := ⋃ n, S n
  have hCA : C ⊆ A := by
    intro b hb
    obtain ⟨n, hb⟩ := mem_iUnion.mp hb
    obtain ⟨F, _, hb⟩ := mem_iUnion₂.mp hb
    exact hRA F hb
  have outside {b : X} (hb : b ∈ C) {i : I} (hi : i ∉ J) : e b i = o i := by
    by_contra! hn
    obtain ⟨n, hb⟩ := mem_iUnion.mp hb
    apply hi
    exact mem_iUnion.mpr ⟨n + 1, (hsucc n) ▸ Or.inr (mem_iUnion₂.mpr ⟨b, hb, hn⟩)⟩
  refine ⟨C, hCA, countable_iUnion fun n ↦ hpts (hcS n), ?_⟩
  rw [he.closure_eq_preimage_closure_image, mem_preimage, mem_closure_iff] at hx ⊢
  intro U hU hxU
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp hU (e x) hxU
  obtain ⟨_, haU, a, ha, rfl⟩ := hx ((F : Set I).pi V) (isOpen_set_pi F.finite_toSet fun i hi ↦
    (hV i hi).1) (fun i hi ↦ (hV i hi).2)
  let K := F.filter (· ∈ J)
  have hs (i : K) : ∃ n, i.val ∈ S n :=
    mem_iUnion.mp (Finset.mem_filter.mp i.property).2
  choose stage hstage using hs
  obtain ⟨n, hn⟩ := Finite.exists_le stage
  have hK : (K : Set I) ⊆ S n := fun i hi ↦ hmono (hn ⟨i, hi⟩) (hstage ⟨i, hi⟩)
  obtain ⟨b, hb, heq⟩ := hR K a ha
  have hbC : b ∈ C := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨K, hK, hb⟩⟩
  refine ⟨e b, hsub ?_, b, hbC, rfl⟩
  intro i hi
  by_cases hiJ : i ∈ J
  · rw [← heq i (Finset.mem_filter.mpr ⟨hi, hiJ⟩)]
    exact haU i hi
  · have hxi : e x i = o i := by
      by_contra! h
      exact hiJ (mem_iUnion.mpr ⟨0, h⟩)
    rw [outside hbC hiJ, ← hxi]
    exact (hV i hi).2

end TopologyByExample.OpenProblems.Solutions.TbeOp2874
