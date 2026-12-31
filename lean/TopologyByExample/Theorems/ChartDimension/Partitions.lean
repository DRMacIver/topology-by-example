/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Set.Card

/-!
# Covering dimension from partitions between closed pairs

To shrink a finite open cover to order at most `n + 1`, process one
tuple of `n + 2` distinct indices at a time. Separate the closed
shrinking of each noninitial member from its exterior. The first
member is needed only on the union of the exterior sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

variable {X : Type*} [TopologicalSpace X] {m n : ℕ}

/-- Any `n + 1` pairs of disjoint closed sets admit partitions with
empty common intersection. -/
def Partitions (X : Type*) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ A B : Fin (n + 1) → Set X,
    (∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) →
    ∃ P : Fin (n + 1) → Set X, (∀ i, IsPartitionBetween (P i) (A i) (B i)) ∧
      (⋂ i, P i) = ∅

variable [NormalSpace X]

private theorem shrink_tuple (h : Partitions X n) (U : Fin m → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = Set.univ) (e : Fin (n + 2) ↪ Fin m) :
    ∃ V : Fin m → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ U j) ∧
      (⋃ j, V j) = Set.univ ∧ ∀ x, ¬ ∀ i, x ∈ V (e i) := by
  obtain ⟨W, hw, -, hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ toFinite _) hc
  obtain ⟨P, hp, he⟩ := h (fun i ↦ closure (W (e i.succ))) (fun i ↦ (U (e i.succ))ᶜ)
    fun i ↦ ⟨isClosed_closure, (ho _).isClosed_compl, disjoint_compl_right.mono_left (hs _)⟩
  choose L R hl hr hd ha hb heq using fun i ↦ (hp i).2
  let V (j : Fin m) :=
    U j ∩ (⋂ _ : j = e 0, ⋃ i, R i) ∩ (⋂ i : Fin (n + 1), ⋂ _ : j = e i.succ, L i)
  have left (i : Fin (n + 1)) : L i ⊆ V (e i.succ) := by
    intro x hx
    refine ⟨⟨?_, mem_iInter.mpr fun he ↦ (Fin.succ_ne_zero i (e.injective he)).elim⟩,
      mem_iInter₂.mpr fun j hj ↦ ?_⟩
    · by_contra h'
      exact disjoint_left.mp (hd i) hx (hb i h')
    rw [← Fin.succ_injective _ (e.injective hj)]
    exact hx
  refine ⟨V, fun j ↦ ?_, fun _ ↦ inter_subset_left.trans inter_subset_left, ?_, ?_⟩
  · exact ((ho j).inter (isOpen_iInter_of_finite fun _ ↦ isOpen_iUnion hr)).inter
      (isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun _ ↦ hl i)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : ∃ i, x ∈ L i
    · obtain ⟨i, hi⟩ := hx
      exact mem_iUnion.mpr ⟨e i.succ, left i hi⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hw.symm.subset (mem_univ x))
    refine mem_iUnion.mpr ⟨j, ⟨hs j (subset_closure hj), mem_iInter.mpr fun _ ↦ ?_⟩,
      mem_iInter₂.mpr fun i hij ↦ ?_⟩
    · by_contra hn
      refine he.subset (mem_iInter.mpr fun i ↦ ?_ : x ∈ ⋂ i, P i)
      by_contra hn'
      rcases (heq i).symm.subset hn' with hl | hr
      · exact hx ⟨i, hl⟩
      exact hn (mem_iUnion.mpr ⟨i, hr⟩)
    subst j
    exact ha i (subset_closure hj)
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (mem_iInter.mp (hx 0).1.2 rfl)
  exact disjoint_left.mp (hd i) (mem_iInter₂.mp (hx i.succ).2 i rfl) hi

/-- The finite partition criterion implies the corresponding bound on
covering dimension in a normal space. -/
theorem Partitions.coveringDimLe (h : Partitions X n) : CoveringDimLe X n := by
  classical
  intro m U ho hc
  have shrink (S : Finset (Fin (n + 2) ↪ Fin m)) :
      ∃ V : Fin m → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ U j) ∧
      (⋃ j, V j) = Set.univ ∧ ∀ e ∈ S, ∀ x, ¬ ∀ i, x ∈ V (e i) := by
    induction S using Finset.induction_on with
    | empty => exact ⟨U, ho, fun _ ↦ subset_rfl, hc, fun _ he ↦ (Finset.notMem_empty _ he).elim⟩
    | @insert e S _ ih =>
      obtain ⟨W, hw, hs, hcov, he⟩ := ih
      obtain ⟨V, hv, hl, ht, h'⟩ := shrink_tuple h W hw hcov e
      refine ⟨V, hv, fun i ↦ (hl i).trans (hs i), ht, fun f hf x hx ↦ ?_⟩
      rcases Finset.mem_insert.mp hf with rfl | hf'
      · exact h' x hx
      exact he f hf' x fun i ↦ hl (f i) (hx i)
  obtain ⟨V, hv, hs, ht, he⟩ := shrink Finset.univ
  refine ⟨V, hv, hs, ht, fun x ↦ ?_⟩
  by_contra! hx
  let T := {i | x ∈ V i}
  have hcard : (↑(n + 2) : ℕ∞) ≤ T.encard := by
    rw [← (toFinite T).cast_ncard_eq]
    exact_mod_cast (show n + 2 ≤ T.ncard from hx)
  obtain ⟨f, hf, hi⟩ := (le_encard_iff_exists_fin_injective T _).mp hcard
  exact he ⟨f, hi⟩ (Finset.mem_univ _) x hf

end TopologyByExample.ChartDimension
