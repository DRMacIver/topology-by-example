/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Isolated points and finite exceptional sets

Only the sets chosen to cover exceptional points need overlap. In the
opposite direction, splitting an injective sequence of isolated points
into two subsequences obstructs the F-space property.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A cover can be shrunk to multiplicity at most the number of exceptional
points, or one if there are none. -/
public theorem coveringDimLe_of_isolated_off {n : ℕ} (E : Set X) (he : E.Finite)
    (hb : E.ncard ≤ n + 1) (ho : ∀ x ∉ E, IsOpen ({x} : Set X)) : CoveringDimLe X n := by
  classical
  intro m U hU hc
  choose f hf using fun x : X ↦ mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, U i)
  let J := f '' E
  let V (i : Fin m) := if i ∈ J then U i else
    {x | f x = i ∧ ∀ j ∈ J, x ∉ U j}
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro i
    unfold V
    split
    · exact hU i
    · rename_i hi
      refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
        ⟨{x}, singleton_subset_iff.mpr hx, ho x ?_, rfl⟩
      exact fun h ↦ hi ⟨x, h, hx.1⟩
  · intro i
    unfold V
    split
    · exact Subset.rfl
    · exact fun x hx ↦ hx.1 ▸ hf x
  · apply eq_univ_of_forall
    intro x
    by_cases hg : ∃ j ∈ J, x ∈ U j
    · obtain ⟨j,hj,hx⟩ := hg
      exact mem_iUnion.mpr ⟨j,by simpa only [V, ite_eq_left hj] using hx⟩
    · have h : f x ∉ J := fun hj ↦ hg ⟨f x,hj,hf x⟩
      refine mem_iUnion.mpr ⟨f x, ?_⟩
      unfold V
      rw [ite_eq_right h]
      exact ⟨rfl,fun j hj hx ↦ hg ⟨j,hj,hx⟩⟩
  · intro x
    by_cases hg : ∃ j ∈ J, x ∈ U j
    · obtain ⟨j,hj,hx⟩ := hg
      refine (ncard_le_ncard (t := J) ?_).trans ((ncard_image_le he).trans hb)
      intro i hi
      by_contra h
      rw [mem_ofPred_eq, show V i = _ from ite_eq_right h] at hi
      exact hi.2 j hj hx
    · refine (ncard_le_ncard (t := {f x}) ?_).trans (by simp)
      intro i hi
      by_cases h : i ∈ J
      · exact (hg ⟨i,h,by simpa only [mem_ofPred_eq, V, ite_eq_left h] using hi⟩).elim
      · change x ∈ V i at hi
        unfold V at hi
        rw [ite_eq_right h] at hi
        exact hi.1.symm

/-- In a T1 F-space no injective sequence of isolated points converges. -/
public theorem not_fSpace_of_isolated_sequence [T1Space X] {u : ℕ → X} {x : X}
    (hu : Function.Injective u) (ho : ∀ n, IsOpen ({u n} : Set X))
    (hx : Tendsto u atTop (𝓝 x)) : ¬ FSpace X := by
  intro h
  have cz (v : ℕ → ℕ) : IsCozero (range (u ∘ v)) := by
    apply CozeroMore.isolated (countable_range _)
    rintro _ ⟨n,rfl⟩
    exact ho _
  obtain ⟨f,hf⟩ := cozero_repr (cz fun n ↦ 2*n)
  obtain ⟨g,hg⟩ := cozero_repr (cz fun n ↦ 2*n+1)
  have hd := h.out f g
  rw [hf,hg] at hd
  have hd' := hd (by
    apply disjoint_left.mpr
    rintro _ ⟨i,rfl⟩ ⟨j,hj⟩
    have : 2*j+1 = 2*i := hu hj
    omega)
  have mem (v : ℕ → ℕ) (hv : StrictMono v) : x ∈ closure (range (u ∘ v)) :=
    mem_closure_of_tendsto (hx.comp hv.tendsto_atTop) (Eventually.of_forall fun i ↦ ⟨i,rfl⟩)
  exact disjoint_left.mp hd' (mem _ (by intro a b hab; dsimp; omega))
    (mem _ (by intro a b hab; dsimp; omega))

namespace TwoLimitLattice

private theorem isolated_off (x : TwoLimitLattice) (h : x ∉ range lim) :
    IsOpen ({x} : Set TwoLimitLattice) := by
  cases x with
  | pt m n => exact isOpen_singleton_pt m n
  | lim i => exact (h ⟨i,rfl⟩).elim

/-- The two limits are the only exceptions. -/
public theorem dimension : DimAtMostOneSpace TwoLimitLattice :=
  ⟨coveringDimLe_of_isolated_off _ (finite_range lim)
    (by rw [← image_univ]; exact (ncard_image_le (toFinite _)).trans (by simp)) isolated_off⟩

/-- The finite exceptional set also controls every subspace. -/
public theorem hereditary : HereditarilyParacompactSpace TwoLimitLattice :=
  CoverMore.almostDiscrete _ (finite_range lim) isolated_off

/-- The diagonal converges to the column limit. -/
public theorem not_fSpace : ¬ FSpace TwoLimitLattice :=
  not_fSpace_of_isolated_sequence (fun _ _ h ↦ by simpa using h)
    (fun n ↦ isOpen_singleton_pt n n) (tendsto_diag false)

end TwoLimitLattice
end TopologyByExample
