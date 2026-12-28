/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Tactic.Choose

/-!
# Countable tests for pseudocharacter in a pointwise function space

A countable intersection of open sets around a given point in a product subspace
can be tested there using countably many coordinates. Applied first to a singleton
in a dense family and then to values of its test functions, this gives countably
many columns of the original cube for each countable list of rows.

This file was written by Codex (OpenAI’s GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PsiDouble

private theorem singleton {X : Type} [TopologicalSpace X] [T1Space X]
    (h : topPseudocharacter X ≤ ℵ₀) (x : X) : IsGδ ({x} : Set X) := by
  let S := {κ : Cardinal.{0} | ∃ F : Set (Set X),
    (∀ U ∈ F, IsOpen U) ∧ ⋂₀ F = {x} ∧ #F = κ}
  have hs : S.Nonempty := by
    refine ⟨_, {U | IsOpen U ∧ x ∈ U}, fun _ hU ↦ hU.1, ?_, rfl⟩
    apply Subset.antisymm
    · intro y hy
      by_contra hne
      exact mem_sInter.mp hy {y}ᶜ ⟨isOpen_compl_singleton,
        mem_compl_singleton_iff.mpr (Ne.symm hne)⟩ rfl
    exact singleton_subset_iff.mpr (mem_sInter.mpr fun _ hU ↦ hU.2)
  have ht : sInf S ≤ ℵ₀ := (le_ciSup Cardinal.bddAbove_of_small x).trans h
  obtain ⟨F, ho, he, hc⟩ := csInf_mem hs
  exact ⟨F, ho, le_aleph0_iff_set_countable.mp (hc.trans_le ht), he.symm⟩

private theorem coords {A X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → A → Y} (he : IsInducing e) {U : Set X} (hu : IsGδ U) {x : X} (hx : x ∈ U) :
    ∃ S : Set A, S.Countable ∧ ∀ y : X, EqOn (e y) (e x) S → y ∈ U := by
  obtain ⟨W, ho, rfl⟩ := hu.eq_iInter_nat
  have aux (n : ℕ) : ∃ F : Finset A, ∀ y : X, EqOn (e y) (e x) F → y ∈ W n := by
    obtain ⟨V, hv, heq⟩ := he.isOpen_iff.mp (ho n)
    have h : x ∈ e ⁻¹' V := heq.symm ▸ mem_iInter.mp hx n
    obtain ⟨F, v, hV, hs⟩ := isOpen_pi_iff.mp hv (e x) h
    rw [← heq]
    refine ⟨F, fun y hy ↦ hs (mem_pi.mpr fun a ha ↦ ?_)⟩
    rw [hy ha]
    exact (hV a ha).2
  choose F hF using aux
  exact ⟨⋃ n, (F n : Set A), countable_iUnion fun n ↦ (F n).countable_toSet,
    fun y hy ↦ mem_iInter.mpr fun n ↦
      hF n y (hy.mono (subset_iUnion (fun k ↦ (F k : Set A)) n))⟩

private theorem enumerate {A : Type} [Nonempty A] {U : Set A} (hu : U.Countable) :
    ∃ p : ℕ → A, U ⊆ range p := by
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨p, hp⟩ := (hu.insert a).exists_eq_range (insert_nonempty _ _)
  refine ⟨p, ?_⟩
  rw [← hp]
  exact subset_insert _ _

/-- A countable list of arguments recognizes a function in any family of
countable pseudocharacter. -/
public theorem tests {X : Type} [TopologicalSpace X] [Nonempty X]
    {D : Set (CpSpace X)} (h : topPseudocharacter D ≤ ℵ₀) (f : D) :
    ∃ p : ℕ → X, ∀ g : D, (∀ n, g.val.val (p n) = f.val.val (p n)) → g = f := by
  have : T1Space (CpSpace X) := by unfold CpSpace; infer_instance
  have hi : IsInducing (fun g : CpSpace X ↦ g.val) := ⟨rfl⟩
  have he : IsInducing (fun g : D ↦ g.val.val) := hi.comp IsInducing.subtypeVal
  obtain ⟨S, hs, ht⟩ := coords he (singleton h f) (mem_singleton _)
  obtain ⟨p, hp⟩ := enumerate hs
  refine ⟨p, fun g hg ↦ ht g (fun x hx ↦ ?_)⟩
  obtain ⟨n, rfl⟩ := hp hx
  exact hg n

/-- The values of countably many continuous functions at countably many points
can be fixed by matching each point on one countable list of coordinates. -/
public theorem columns {A Y : Type} [Nonempty A] [TopologicalSpace Y]
    {X : Set (A → Y)} (u : ℕ → X) (g : ℕ → CpSpace X) :
    ∃ p : ℕ → A, ∀ (n m : ℕ) (y : X),
      (∀ k, y.val (p k) = (u n).val (p k)) → (g m).val y = (g m).val (u n) := by
  have aux (n m : ℕ) := coords (e := fun y : X ↦ y.val) IsInducing.subtypeVal
    (isClosed_singleton.isGδ.preimage (g m).property) (x := u n)
    (mem_singleton ((g m).val (u n)))
  choose S hs ht using aux
  obtain ⟨p, hp⟩ := enumerate (countable_iUnion fun n ↦ countable_iUnion (hs n))
  refine ⟨p, fun n m y hy ↦ ht n m y fun a ha ↦ ?_⟩
  obtain ⟨k, rfl⟩ := hp (mem_iUnion₂.mpr ⟨n, m, ha⟩)
  exact hy k

end TopologyByExample.OpenProblems.Resolved.PsiDouble
