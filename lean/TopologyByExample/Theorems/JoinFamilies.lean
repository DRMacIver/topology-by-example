/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JoinSquare
public import TopologyByExample.Theorems.JoinSize
public import TopologyByExample.Theorems.JoinConjugacy
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Conjugate Fréchet group topologies with nonsequential joins

For each uncountable cardinal κ, construct 2^κ topologies. Their joins
embed the whole power set, and the obstruction persists on topology
intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.FrechetJoin

open OpenProblems.Solutions.OkunevProduct

open Cardinal
open scoped Cardinal
open OpenProblems.Solutions.TbeOp0326 OpenProblems.Solutions.TbeOp0473

variable {I X : Type}

/-- Singletons in the join order correspond to individual topologies. -/
theorem joinOn_singleton (τ : Set I → TopologicalSpace X) (A : Set I) :
    joinOn τ {A} = τ A := by
  simp [joinOn]

/-- Recovering the subfamily from the join forces incomparability. -/
theorem antichain {τ : Set I → TopologicalSpace X}
    (h : ∀ S T, joinOn τ S ≤ joinOn τ T ↔ T ⊆ S) (A B : Set I) :
    τ A ≤ τ B ↔ A = B := by
  simpa only [joinOn_singleton, singleton_subset_iff, mem_singleton_iff, eq_comm (a := B)]
    using h {A} {B}

/-- Cardinalities of the family and all its joins. -/
theorem join_sizes {τ : Set I → TopologicalSpace X}
    (h : ∀ S T, joinOn τ S ≤ joinOn τ T ↔ T ⊆ S) :
    #(range τ) = 2 ^ #I ∧ #(range (joinOn τ)) = 2 ^ ((2 : Cardinal) ^ #I) := by
  have hi : Injective τ := fun A B e ↦ (antichain h A B).mp e.le
  have hj : Injective (joinOn τ) := fun S T e ↦
    Subset.antisymm ((h T S).mp e.ge) ((h S T).mp e.le)
  rw [mk_range_eq _ hi, mk_range_eq _ hj, mk_set, mk_set, mk_set]
  exact ⟨rfl, rfl⟩

/-- Encoding by the collection of opens bounds even arbitrary topologies. -/
theorem topology_bound (X : Type) :
    #(TopologicalSpace X) ≤ 2 ^ ((2 : Cardinal) ^ #X) := by
  let f (t : TopologicalSpace X) : Set (Set X) := {U | IsOpen[t] U}
  have hi : Injective f := fun _ _ e ↦
    TopologicalSpace.ext_iff.mpr fun U ↦ Set.ext_iff.mp e U
  simpa only [mk_set] using mk_le_of_injective hi

/-- All three failures from the open-family obstruction. -/
theorem failures [TopologicalSpace X] (h : ¬CountablyOTight X) :
    ¬CountablyTightSpace X ∧ ¬SequentialSpace X ∧ ¬FrechetUrysohnSpace X := by
  have ht : ¬CountablyTightSpace X := fun t ↦ h (oTight_of_tight t)
  have hs : ¬SequentialSpace X := fun _ ↦ ht CompactHausdorff.sequential_countablyTight
  exact ⟨ht, hs, fun _ ↦ hs inferInstance⟩

/-- A family on a group of any uncountable size. Every pair of tests is
conjugate. The displayed interval includes every join containing that pair. -/
theorem exists_family (I : Type) [Uncountable I] :
    ∃ (K : Type) (_ : AddCommGroup K) (σ : TopologicalSpace K) (τ : Set I → TopologicalSpace K),
      #K = #I ∧
      (letI := σ
       IsTopologicalAddGroup K ∧ T2Space K ∧ FirstCountableTopology K) ∧
      (∀ A, τ A ≤ σ ∧
        (letI := τ A
         IsTopologicalAddGroup K ∧ T2Space K ∧ FrechetUrysohnSpace K ∧ Alpha.Space .one K)) ∧
      (∀ A B, ∃ e : K ≃+ K, Continuous[τ A, τ B] e ∧ Continuous[τ B, τ A] e.symm) ∧
      (∀ S T, joinOn τ S ≤ joinOn τ T ↔ T ⊆ S) ∧
      (∀ A B, A ≠ B → ∀ t : TopologicalSpace K, joinOn τ univ ≤ t → t ≤ τ A → t ≤ τ B →
        ¬@CountablyOTight K t) ∧
      (∀ S : Set (Set I), S.Nontrivial → ¬@CountablyOTight K (joinOn τ S)) := by
  obtain ⟨d, c, hp, hc⟩ := exists_coloring
  let := (kernelBasis d c).topology
  have : IsTopologicalAddGroup Rows := (kernelBasis d c).isTopologicalAddGroup
  have : T2Space Rows := kernelBasis_t2 d c
  have : FrechetUrysohnSpace Rows := frechet_kernel hp hc
  have hn := not_countablyOTight_square hp
  have hr : #Rows ≤ #I := mk_rows.le.trans (aleph_one_le_iff.mpr aleph0_lt_mk)
  refine ⟨Carrier I Rows, inferInstance, coarse (Letters I Rows), family Rows, mk_carrier I Rows hr,
    coarse_properties _, ?_, conjugate Rows, fun _ _ ↦ joined_iff, ?_, fun _ ↦ joined_failure hn⟩
  · intro A
    let f : Letters I Rows →+ Rows := test A
    obtain ⟨hg, ht, hf⟩ := tested_frechet f
    exact ⟨(tested_continuous f).2.2, hg, ht, hf, tested_alpha f (countable_neighborhoods d hc)⟩
  exact fun _ _ hab _ ht ha hb ↦ interval_failure hn hab ht ha hb

/-- If all subfamily joins are distinct, each constituent has a private open
set, absent even from the join of all the others. -/
theorem distinguishing_opens {J : Type} (τ : J → TopologicalSpace X)
    (h : Injective (fun S : Set J ↦ ⨅ i ∈ S, τ i)) :
    ∃ U : J → Set X, ∀ i, IsOpen[τ i] (U i) ∧
      ¬IsOpen[⨅ j ∈ ({i}ᶜ : Set J), τ j] (U i) := by
  classical
  apply Classical.axiomOfChoice (r := fun (i : J) (U : Set X) ↦ IsOpen[τ i] U ∧
    ¬IsOpen[⨅ j ∈ ({i}ᶜ : Set J), τ j] U)
  intro i
  by_contra! hn
  have he : (⨅ j ∈ ({i}ᶜ : Set J), τ j) ≤ τ i := hn
  have heq : (⨅ j ∈ ({i}ᶜ : Set J), τ j) = ⨅ j ∈ (univ : Set J), τ j := by
    apply le_antisymm
    · refine le_iInf₂ fun j _ ↦ ?_
      rcases eq_or_ne j i with rfl | hj
      · exact he
      exact iInf₂_le j (show j ∈ ({i}ᶜ : Set J) from hj)
    exact le_iInf₂ fun j _ ↦ iInf₂_le j (mem_univ j)
  have hsets : ({i}ᶜ : Set J) = Set.univ := h heq
  exact (show i ∈ ({i}ᶜ : Set J) by rw [hsets]; exact mem_univ i) rfl

/-- Sharp upper bound without cardinal arithmetic or sequentiality assumptions. -/
theorem independent_bound {J : Type} (τ : J → TopologicalSpace X)
    (h : Injective (fun S : Set J ↦ ⨅ i ∈ S, τ i)) :
    #J ≤ 2 ^ #X := by
  obtain ⟨U, hu⟩ := distinguishing_opens τ h
  rw [← mk_set]
  apply mk_le_of_injective (f := U)
  intro i j he
  by_contra hij
  have ht : (⨅ k ∈ ({i}ᶜ : Set J), τ k) ≤ τ j :=
    iInf₂_le j (show j ∈ ({i}ᶜ : Set J) from Ne.symm hij)
  apply (hu i).2
  rw [he]
  exact ht _ (hu j).1

/-- When κ^ℵ₀ = κ, no injective family of sequential topologies can be larger. -/
theorem upper_bound [Infinite X] (hx : #X ^ ℵ₀ = #X) {J : Type}
    {τ : J → TopologicalSpace X} (hi : Injective τ) (hs : ∀ j, @SequentialSpace X (τ j)) :
    #J ≤ 2 ^ #X := by
  let f (j : J) : {t : TopologicalSpace X // @SequentialSpace X t} := ⟨τ j, hs j⟩
  have hf : Injective f := fun _ _ h ↦ hi (congrArg Subtype.val h)
  exact (mk_le_of_injective hf).trans (by simpa only [hx] using sequential_bound X)

end TopologyByExample.FrechetJoin
