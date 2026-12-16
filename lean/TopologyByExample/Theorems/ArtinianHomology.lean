/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianLoops
public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.SpecializationContractions
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Finite generation of integral homology in Artinian spaces

Induct on open sets and use Mayer–Vietoris. The indecomposable case reduces to
contracting maps from compact domains into ultraconnected Alexandrov spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace LocalHomotopy

/-- Every map from a compact space to a nonempty ultraconnected Alexandrov space
is nullhomotopic. -/
theorem nullhomotopic_ultraconnected [Nonempty X] [AlexandrovDiscrete X]
    [h : UltraconnectedSpace X] {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    (f : C(Y, X)) : f.Nullhomotopic := by
  classical
  let U (x : X) := {y | y ⤳ x}
  have ho (x : X) : IsOpen (U x) :=
    isOpen_iff_forall_specializes.mpr fun _ _ h h' ↦ h.trans h'
  obtain ⟨s, hs⟩ := (isCompact_range f.continuous).elim_finite_subcover U ho
    fun y _ ↦ mem_iUnion.mpr ⟨y, specializes_rfl⟩
  have hl (t : Finset X) : ∃ p : X, ∀ x ∈ t, x ⤳ p := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Classical.arbitrary X, by simp⟩
    | @insert x t _ ih =>
      obtain ⟨q, hq⟩ := ih
      obtain ⟨p, hp, hp'⟩ := h.closure_inter_closure_nonempty x q
      refine ⟨p, fun y hy ↦ ?_⟩
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact specializes_iff_mem_closure.mpr hp
      exact (hq y hy).trans (specializes_iff_mem_closure.mpr hp')
  obtain ⟨p, hp⟩ := hl s
  refine ⟨p, SpecializationContractions.homotopic_of_specializes fun y ↦ ?_⟩
  obtain ⟨x, hx, hf⟩ := mem_iUnion₂.mp (hs (mem_range_self y))
  exact (show f y ⤳ x from hf).trans (hp x hx)

/-- Nonempty ultraconnected Alexandrov spaces are weakly contractible. -/
theorem weak_of_ultraconnected [Nonempty X] [AlexandrovDiscrete X]
    [UltraconnectedSpace X] : WeakContractible X :=
  ⟨inferInstance, fun _ f ↦ nullhomotopic_ultraconnected f⟩

end LocalHomotopy

namespace ArtinianSpace

private theorem fg_open [h : ArtinianSpace X] (A : Opens X) :
    FinitelyGeneratedHomologySpace A := by
  classical
  have := alexandrov (X := X)
  induction A using h.induction with
  | ind A ih =>
    cases isEmpty_or_nonempty A with
    | inl he => exact TotallyPathDisconnectedSpace.finitelyGeneratedHomologySpace
    | inr hn =>
      by_cases ha : UltraconnectedSpace A
      · have : AcyclicSpace A :=
          LocalHomotopy.acyclic_of_weak LocalHomotopy.weak_of_ultraconnected
        exact CWComplexes.acyclic_finitelyGeneratedHomology
      have helper (U : Set A) (hu : IsOpen U) (hne : U ≠ univ) :
          FinitelyGeneratedHomologySpace U := by
        let B : Opens X := ⟨Subtype.val '' U, A.isOpen.isOpenMap_subtypeVal _ hu⟩
        have hb : B < A := by
          refine lt_of_le_not_ge ?_ ?_
          · rintro _ ⟨x, _, rfl⟩
            exact x.property
          intro h
          apply hne
          apply eq_univ_of_forall
          intro x
          obtain ⟨y, hy, he⟩ := h x.property
          exact (Subtype.ext he : y = x) ▸ hy
        exact (Homeomorph.finitelyGeneratedHomologySpace_iff
          (IsEmbedding.subtypeVal.homeomorphImage U)).mpr (ih B hb)
      obtain ⟨x, y, hxy⟩ : ∃ x y : A, ¬(closure ({x} : Set A) ∩ closure {y}).Nonempty := by
        by_contra! hh
        exact ha ⟨hh⟩
      let U := (closure ({x} : Set A))ᶜ
      let V := (closure ({y} : Set A))ᶜ
      have hu : IsOpen U := isClosed_closure.isOpen_compl
      have hv : IsOpen V := isClosed_closure.isOpen_compl
      have hU : x ∉ U := fun h ↦ h (subset_closure rfl)
      have hV : y ∉ V := fun h ↦ h (subset_closure rfl)
      have he : U ∪ V = univ := by
        refine eq_univ_of_forall fun z ↦ ?_
        by_cases hz : z ∈ U
        · exact Or.inl hz
        exact Or.inr fun hy ↦ hxy ⟨z, not_not.mp hz, hy⟩
      exact FiniteOpens.fgHomology_union hu hv he
        (helper U hu ((ne_univ_iff_exists_notMem _).mpr ⟨x, hU⟩))
        (helper V hv ((ne_univ_iff_exists_notMem _).mpr ⟨y, hV⟩))
        (helper _ (hu.inter hv) ((ne_univ_iff_exists_notMem _).mpr ⟨x, fun h ↦ hU h.1⟩))

/-- Every Artinian space has finitely generated total integral homology. -/
theorem fgHomology [ArtinianSpace X] : FinitelyGeneratedHomologySpace X :=
  (Homeomorph.finitelyGeneratedHomologySpace_iff (Homeomorph.Set.univ X)).mp
    (fg_open (⊤ : Opens X))

end ArtinianSpace

end TopologyByExample
