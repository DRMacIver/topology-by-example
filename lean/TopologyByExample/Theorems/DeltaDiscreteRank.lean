/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscreteRank
public import TopologyByExample.Theorems.WeaklySigmaDiscreteSum
public import TopologyByExample.Theorems.DeltaSetSpace
import Mathlib.Data.Set.Card
import Mathlib.Tactic.TypeStar

/-!
# Discrete covers of Δ-spaces

A T₀ space covered by finitely many discrete pieces has finite rank. In
a σ-discrete Δ-space the closed cover criterion reduces to that case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T0Space X]

private theorem avoid_specializations {D : Set X} (hd : IsDiscrete D) (x : X) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∈ D → y ∈ closure {x} → y = x := by
  by_cases h : ∃ y ∈ D, y ∈ closure {x} ∧ y ≠ x
  · obtain ⟨y, hy, hc, hne⟩ := h
    obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
    have hyu : y ∈ U := (he.symm.subset (mem_singleton y)).1
    obtain ⟨z, hz, rfl⟩ := mem_closure_iff.mp hc U ho hyu
    have hn := ((t0Space_iff_or_notMem_closure X).mp inferInstance hne).resolve_left
      (not_not.mpr hc)
    refine ⟨U \ closure {y}, ho.sdiff isClosed_closure, ⟨hz, hn⟩, fun a ha hA _ ↦ ?_⟩
    exact (ha.2 (subset_closure (he.subset ⟨ha.1, hA⟩))).elim
  exact ⟨univ, isOpen_univ, mem_univ _, fun y _ hy hc ↦
    by_contra fun hne ↦ h ⟨y, hy, hc, hne⟩⟩

/-- A finite union of discrete subspaces of a T₀ space has finite
Cantor–Bendixson rank. -/
theorem finiteRank_of_finite_discrete_cover {ι : Type*} [Finite ι] (D : ι → Set X)
    (hd : ∀ i, IsDiscrete (D i)) (he : (⋃ i, D i) = univ) :
    FiniteCantorBendixsonRankSpace X := by
  let S (x : X) := {i | x ∈ closure (D i)}
  have hlocal (x : X) : ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ≠ x → S y ⊂ S x := by
    choose O ho hx ha using fun i ↦ avoid_specializations (hd i) x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    obtain ⟨U, hu, huD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd i) x hi
    let W := ⋂ j ∈ (S x)ᶜ, (closure (D j))ᶜ
    have hw : IsOpen W := (toFinite _).isOpen_biInter fun j _ ↦ isClosed_closure.isOpen_compl
    refine ⟨U ∩ (⋂ j, O j) ∩ W, (hu.inter (isOpen_iInter_of_finite ho)).inter hw,
      ⟨⟨(huD.symm.subset (mem_singleton x)).1, mem_iInter.mpr hx⟩,
        mem_iInter₂.mpr fun _ h ↦ h⟩, fun y hy hne ↦ ⟨?_, ?_⟩⟩
    · exact fun j hj ↦ by_contra fun h ↦ mem_iInter₂.mp hy.2 j h hj
    intro h
    have hmem : y ∈ closure (U ∩ D i) :=
      hu.inter_closure ⟨hy.1.1, h (show i ∈ S x from subset_closure hi)⟩
    rw [huD] at hmem
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm.subset (mem_univ y))
    exact hne (ha j y (mem_iInter.mp hy.1.2 j) hj hmem)
  have hb (k : ℕ) (x : X) (hx : x ∈ cbDerivedSetIter k univ) : k ≤ (S x).ncard := by
    induction k generalizing x with
    | zero => exact Nat.zero_le _
    | succ k ih =>
      obtain ⟨V, ho, hv, hsub⟩ := hlocal x
      obtain ⟨y, hy, hk, hne⟩ := mem_closure_iff.mp hx.2 V ho hv
      exact (ih y hk).trans_lt (ncard_lt_ncard (hsub y hy hne))
  refine ⟨Nat.card ι + 1, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  exact (Nat.not_succ_le_self _) ((hb _ x hx).trans (ncard_le_card _))

/-- A σ-discrete T₀ Δ-space is weakly σ-discrete. -/
theorem DeltaSetSpace.weaklySigmaDiscrete [SigmaDiscreteSpace X] (h : DeltaSetSpace X) :
    WeaklySigmaDiscreteSpace X := by
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  let H (n : ℕ) := ⋃ i < n, D i
  have hm : Monotone H := fun _ _ h ↦ iUnion₂_subset fun i hi ↦
    subset_iUnion₂_of_subset i (hi.trans_le h) Subset.rfl
  have hu : (⋃ n, H n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    exact mem_iUnion.mpr ⟨i + 1, mem_iUnion₂.mpr ⟨i, Nat.lt_succ_self _, hi⟩⟩
  obtain ⟨F, hf, hc⟩ := DeltaSetSpace.iff_closed_covers.mp h H hm hu
  refine WeaklySigmaDiscreteSpace.of_closed_iUnion F (fun n ↦ (hf n).1) (fun n ↦ ?_) hc
  let E (i : Fin n) := (Subtype.val : F n → X) ⁻¹' D i
  have : FiniteCantorBendixsonRankSpace (F n) := by
    refine finiteRank_of_finite_discrete_cover E (fun i ↦
      (hd i).preimage continuous_subtypeVal.continuousOn Subtype.val_injective)
        (eq_univ_of_forall fun x ↦ ?_)
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp ((hf n).2 x.property)
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, hx⟩
  exact WeaklySigmaDiscreteSpace.of_finiteRank

end TopologyByExample
