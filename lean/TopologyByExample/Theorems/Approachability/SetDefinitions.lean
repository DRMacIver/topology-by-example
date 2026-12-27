/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Instructions
public import TopologyByExample.Forcing.Constructible.Hierarchy

/-!
# The parameter lists for constructible sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Forcing

/-- The subset defined by a formula with a finite parameter list. -/
def subsetBy (A : ZFSet.{0}) (φ : ZFFormula) (p : List ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.sep (fun x ↦ Realize {z | z ∈ A} φ (envCons x (envOfList p))) A

theorem mem_subsetBy {A x : ZFSet.{0}} (h : x ∈ A) {φ : ZFFormula} {p : List ZFSet.{0}} :
    x ∈ subsetBy A φ p ↔ Realize {z | z ∈ A} φ (envCons x (envOfList p)) := by
  rw [subsetBy, ZFSet.mem_sep, and_iff_right h]

theorem subsetBy_mem (A : ZFSet.{0}) (φ : ZFFormula) (p : List ZFSet.{0})
    (h : ∀ x ∈ p, x ∈ A) : subsetBy A φ p ∈ defPowerset A :=
  mem_defPowerset_of_list (fun _ hx ↦ (ZFSet.mem_sep.mp hx).1) φ p h
    (fun _ hx ↦ mem_subsetBy hx)

theorem finSequence_list {A s : ZFSet.{0}} (hs : s ∈ finSeqs A) :
    ∃ p, (∀ x ∈ p, x ∈ A) ∧ envOfFinSeq s = envOfList p := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨List.ofFn (fun i : Fin k ↦ Forcing.apply s (zfNat i)), ?_, ?_⟩
  · intro x hx
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
    exact apply_mem_codomain hf (zfNat_mem_iff.mpr i.isLt)
  · funext i
    simp only [envOfFinSeq, dom_eq_of_isFunc hf, zfNat_mem_iff, envOfList,
      List.getD_eq_getElem?_getD]
    by_cases hi : i < k <;> simp [hi]

theorem defPowerset_range {A x : ZFSet.{0}} (h : x ∈ defPowerset A) :
    ∃ φ p, (∀ y ∈ p, y ∈ A) ∧ x = subsetBy A φ p := by
  obtain ⟨hs, φ, s, hseq, he⟩ := mem_defPowerset.mp h
  obtain ⟨p, hp, heq⟩ := finSequence_list hseq
  refine ⟨φ, p, hp, ?_⟩
  ext y
  by_cases hy : y ∈ A
  · rw [he y hy, heq, mem_subsetBy hy]
  simp [subsetBy, hy, show y ∉ x from fun hx ↦ hy (hs hx)]

end TopologyByExample.Approachability
