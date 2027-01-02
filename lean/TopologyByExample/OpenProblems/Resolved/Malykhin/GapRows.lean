/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Order
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Narrow

/-!
# Testing the indices of newly available numbers

At a stem t the jth small set consists of the successors making
j newly available. If their union is positive, every assignment
permits arbitrarily high new numbers in every sufficiently late
row of a narrow sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

variable {A L η : ZFSet.{u}}

/-- A definable tail property for each stem holds uniformly on a tail. -/
theorem uniform_stems {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V P)
    (h : ∀ s ∈ natSeqs, ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η → P s η) :
    ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η → ∀ s ∈ natSeqs, P s η := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hF : natSeqs.{u} ∈ V := natSeqs_mem
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_definable h1 hw
    (fun K hK ↦ Tower.exists_subset_aleph1 hK) hF isCountableIn_finSeqs_omega
    (R := fun s ξ ↦ ∀ η ∈ aleph1In V, ξ ∈ η → P s η)
    (by zfdef; exact hd.reindex (fun | 0 => 1 | _ => 0)) h
  refine ⟨β, hβ, fun η hη hlt s hs ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hb s hs
  exact h η hη ((isOrdinal_aleph1In.mem hη).isTransitive _ hlt hγ)

/-- Some number becomes newly available at the indicated successor. -/
def Fresh (Y t k : ZFSet.{u}) : Prop :=
  ∃ j ∈ ZFSet.omega, Avoid.Gap Y t k j

/-- An assignment at the stem permits arbitrarily large hits at immediate successors. -/
def Offers (I Y t A η : ZFSet.{u}) : Prop :=
  ∀ Z ∈ I, Often fun j ↦ ZFSet.pair η j ∈ A ∧
    ∃ k ∈ ZFSet.omega, k ∉ Z ∧ Avoid.Gap Y t k j

theorem fresh_rows (hT : TestedIn V I) (hy : Y ∈ V)
    (hn : Tower.Narrow V A (aleph1In V)) (ha : A ∈ V) (ht : t ∈ natSeqs)
    (hp : Positive I (Fresh Y t))
    (hg : ∀ j ∈ ZFSet.omega, ¬ Positive I fun k ↦ Avoid.Gap Y t k j) :
    ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η → Offers I Y t A η := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have htV := trans (natSeqs_mem (V := V)) ht
  let F := ZFSet.pairSep (fun j k ↦ Avoid.Gap Y t k j) ZFSet.omega ZFSet.omega
  have hf : F ∈ V := by
    refine pairSep_mem ?_ hw hw
    unfold Avoid.Gap snoc
    zfdef
  obtain ⟨E, he, -, ho, hs⟩ := hT F hf Filling.pairSep_subset (fun j hj h ↦
    hg j hj (positive_mono h fun _ _ hk ↦ (pair_mem_pairSep.mp hk).2.2))
    (positive_mono hp fun k hk ⟨j, hj, hg⟩ ↦ ⟨j, hj, pair_mem_pairSep.mpr ⟨hj, hk, hg⟩⟩)
  obtain ⟨ξ, hξ, hh⟩ := hn.sections ha hw isCountableIn_omega he
  refine ⟨ξ, hξ, fun η hη hlt Z hz ↦ ?_⟩
  obtain ⟨i, hi, hmiss⟩ := hs _ hz
  have h := hh η hη hlt i hi (ho i hi)
  by_contra hno
  have h' : Often fun j ↦ (ZFSet.pair η j ∈ A ∧
      ∃ k ∈ ZFSet.omega, k ∉ Z ∧ Avoid.Gap Y t k j) ∨
      (ZFSet.pair i j ∈ E ∧ ¬ ∃ k ∈ ZFSet.omega, k ∉ Z ∧ ZFSet.pair j k ∈ F) := by
    refine h.mono fun j _ hj ↦ ?_
    by_cases he : ∃ k ∈ ZFSet.omega, k ∉ Z ∧ ZFSet.pair j k ∈ F
    · obtain ⟨k, hk, hkz, hkf⟩ := he
      exact .inl ⟨hj.1, k, hk, hkz, (pair_mem_pairSep.mp hkf).2.2⟩
    exact .inr ⟨hj.2, he⟩
  exact (often_or h').elim hno hmiss

end TopologyByExample.Forcing.Malykhin
