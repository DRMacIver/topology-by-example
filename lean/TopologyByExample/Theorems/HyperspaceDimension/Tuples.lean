/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
import Mathlib.Order.Filter.Bases.Finite
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic.TypeStar

/-!
# Finite tuples of closed regions meeting the members of a family

For a lower semicontinuous family of infinite subsets, any desired finite number of
disjoint closed regions can be chosen so that each set near a fixed member meets them all.
Compactness gives finitely many tuples which work throughout the parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X T κ : Type*} [TopologicalSpace X] [TopologicalSpace T] [Finite κ]

/-- The parameters whose sets meet each region in its interior. -/
def hits (K : T → Set X) (D : κ → Set X) : Set T :=
  ⋂ j, {t | (K t ∩ interior (D j)).Nonempty}

theorem open_hits {K : T → Set X} (hk : ∀ U, IsOpen U → IsOpen {t | (K t ∩ U).Nonempty})
    (D : κ → Set X) : IsOpen (hits K D) :=
  isOpen_iInter_of_finite fun _ ↦ hk _ isOpen_interior

/-- An open neighborhood at each point gives a finite indexed open cover. -/
theorem finite_neighborhoods [CompactSpace T] (W : T → Set T) (ho : ∀ t, IsOpen (W t))
    (hw : ∀ t, t ∈ W t) : ∃ (m : ℕ) (a : Fin m → T), ⋃ i, W (a i) = univ := by
  classical
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W ho
    (fun t _ ↦ mem_iUnion.mpr ⟨t, hw t⟩)
  let e := Fintype.equivFin ↥s
  refine ⟨_, fun i ↦ (e.symm i).val, eq_univ_of_forall fun t ↦ ?_⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hs (mem_univ t))
  exact mem_iUnion.mpr ⟨e ⟨i, hi⟩, by simpa using hm⟩

variable [T2Space X] [RegularSpace X]

/-- Finitely many pairwise disjoint closed regions meeting an infinite set. -/
theorem disjoint_hits (κ : Type*) [Finite κ] {K : Set X} (h : K.Infinite) :
    ∃ D : κ → Set X, (∀ j, IsClosed (D j)) ∧ Pairwise (Disjoint on D) ∧
      ∀ j, (K ∩ interior (D j)).Nonempty := by
  classical
  let := Fintype.ofFinite κ
  let e := Fintype.equivFin κ
  let p : κ → X := fun i ↦ (h.natEmbedding K (e i).val).val
  have hi : Injective p :=
    fun _ _ he ↦ e.injective (Fin.ext ((h.natEmbedding K).injective (Subtype.ext he)))
  have hd : Pairwise (Disjoint on fun i ↦ 𝓝 (p i)) :=
    fun _ _ hij ↦ disjoint_nhds_nhds.mpr (hi.ne hij)
  obtain ⟨D, hD, hdd⟩ := hd.exists_mem_filter_basis_of_disjoint (fun i ↦ closed_nhds_basis (p i))
  exact ⟨D, fun j ↦ (hD j).2, hdd, fun j ↦
    ⟨p j, (h.natEmbedding K (e j).val).property, mem_interior_iff_mem_nhds.mpr (hD j).1⟩⟩

/-- A compact parameter space needs just finitely many tuples of disjoint regions. -/
theorem retained_hits [CompactSpace T] (κ : Type*) [Finite κ] (K : T → Set X)
    (hi : ∀ t, (K t).Infinite) (hk : ∀ U, IsOpen U → IsOpen {t | (K t ∩ U).Nonempty}) :
    ∃ (m : ℕ) (D : Fin m → κ → Set X), (∀ i j, IsClosed (D i j)) ∧
      (∀ i, Pairwise (Disjoint on D i)) ∧ ∀ t, ∃ i, t ∈ hits K (D i) := by
  choose B hc hd hm using fun t ↦ disjoint_hits κ (hi t)
  obtain ⟨m, a, ha⟩ := finite_neighborhoods (fun t ↦ hits K (B t))
    (fun t ↦ open_hits hk _) (fun t ↦ mem_iInter.mpr (hm t))
  exact ⟨m, fun i ↦ B (a i), fun i ↦ hc _, fun i ↦ hd _,
    fun t ↦ mem_iUnion.mp (ha.symm ▸ mem_univ t)⟩

end TopologyByExample.HyperspaceDimension
