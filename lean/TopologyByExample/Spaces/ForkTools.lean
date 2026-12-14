/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Anticompactness and contractions from specialisation

A P-space with only finitely many points specialising to each point is anticompact.
A continuous choice of a common specialisation with a fixed point contracts the space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space the intersection of the neighbourhoods of each point need only be
finite for every compact set to be finite. -/
theorem anticompactSpace_of_finite_specializations [PSpace X]
    (h : ∀ x : X, {y | y ⤳ x}.Finite) : AnticompactSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hi
  let f : ℕ ↪ K := Set.Infinite.natEmbedding K hi
  let u (n : ℕ) := (f n : X)
  have aux (x : X) (n : ℕ) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (u n ∈ V → u n ⤳ x) := by
    by_cases hn : u n ⤳ x
    · exact ⟨univ, isOpen_univ, trivial, fun _ ↦ hn⟩
    rw [specializes_iff_forall_open] at hn
    push Not at hn
    obtain ⟨V, ho, hx, hn⟩ := hn
    exact ⟨V, ho, hx, fun h' ↦ (hn h').elim⟩
  choose V hVo hxV hV using aux
  let U (x : X) := ⋂ n, V x n
  have hU (x : X) : IsOpen (U x) := PSpace.isOpen_iInter _ (hVo x)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U hU fun x _ ↦
    mem_iUnion.mpr ⟨x, mem_iInter.mpr (hxV x)⟩
  apply infinite_range_of_injective (show Function.Injective u from
    Subtype.val_injective.comp f.injective)
  refine (s.finite_toSet.biUnion fun x _ ↦ h x).subset ?_
  rintro _ ⟨n, rfl⟩
  obtain ⟨x, hx, hn⟩ := mem_iUnion₂.mp (hs (f n).property)
  exact mem_iUnion₂.mpr ⟨x, hx, hV x n (mem_iInter.mp hn n)⟩

/-- A continuous common specialisation of each point and a fixed point contracts a space. -/
theorem contractibleSpace_of_common_specialization (z : X) (r : X → X) (hr : Continuous r)
    (hx : ∀ x, x ⤳ r x) (hz : ∀ x, z ⤳ r x) : ContractibleSpace X := by
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨z, ?_⟩
  let g : C(X, X) := ⟨r, hr⟩
  exact (SpecializationContractions.homotopic_of_specializes (g := g) hx).trans
    (SpecializationContractions.homotopic_of_specializes (f := ContinuousMap.const X z)
      (g := g) hz).symm

/-- An uncountable family of pairwise disjoint nonempty opens violates ccc. -/
theorem not_ccc_of_disjoint_opens {ι : Type*} [Uncountable ι] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hne : ∀ i, (U i).Nonempty)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hi : Function.Injective U := by
    intro i j he
    by_contra hij
    obtain ⟨x, hx⟩ := hne i
    exact disjoint_left.mp (hd hij) hx (he ▸ hx)
  refine not_countable_univ (α := ι)
    (countable_of_injective_of_countable_image hi.injOn ?_)
  rw [image_univ]
  refine h _ ?_ ?_
  · rintro _ ⟨i, rfl⟩
    exact ⟨ho i, hne i⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
  exact hd (fun he ↦ hij (congrArg U he))

end TopologyByExample
