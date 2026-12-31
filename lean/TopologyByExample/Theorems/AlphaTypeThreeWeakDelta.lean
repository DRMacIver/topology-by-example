/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.DeltaSetSpace
import all TopologyByExample.Theorems.AlphaThreeDiscrete

/-!
# The Δ property of completely normal weakly σ-discrete spaces

On a discrete layer, separate each class of a countable partition from
the union of the other classes. This gives disjoint open expansions on
each layer. Removing the earlier closed initial segment makes the whole
family point-finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.WeaklySigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X]

/-- Extend the level sets of a natural-valued function on a discrete
subspace to pairwise disjoint open sets. -/
private theorem level_opens (f : X → ℕ) {D : Set X} (hd : IsDiscrete D) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ x ∈ D, x ∈ U (f x)) ∧
      ∀ x, ∃ b, ∀ n, x ∈ U n → n ≤ b := by
  let A (n : ℕ) := {x ∈ D | f x = n}
  have hs (n : ℕ) : A n ⊆ D := fun _ hx ↦ hx.1
  have sep (n : ℕ) : ∃ U V, IsOpen U ∧ IsOpen V ∧ A n ⊆ U ∧ D \ A n ⊆ V ∧ Disjoint U V := by
    have h₁ : Disjoint (closure (A n)) (D \ A n) :=
      disjoint_left.mpr fun _ h h' ↦ h'.2 (Alpha.trace_closure hd (hs n) ⟨h, h'.1⟩)
    have h₂ : Disjoint (A n) (closure (D \ A n)) :=
      disjoint_left.mpr fun _ h h' ↦ (Alpha.trace_closure hd sdiff_subset ⟨h', hs n h⟩).2 h
    exact separatedNhds_iff_disjoint.mpr (completely_normal h₁ h₂)
  choose U V hu hv ha hb hdis using sep
  let W (n : ℕ) := U n ∩ ⋂ i ∈ Iio n, V i
  have aux (x) {i j : ℕ} (hi : x ∈ W i) (hj : x ∈ W j) : j ≤ i := by
    by_contra! h
    exact disjoint_left.mp (hdis i) hi.1 (mem_iInter₂.mp hj.2 i h)
  refine ⟨W, fun n ↦ (hu n).inter ((finite_Iio n).isOpen_biInter fun i _ ↦ hv i), ?_, ?_⟩
  · exact fun x hx ↦ ⟨ha _ ⟨hx, rfl⟩, mem_iInter₂.mpr fun i hi ↦
      hb i ⟨hx, fun h ↦ (ne_of_lt hi) h.2.symm⟩⟩
  intro x
  by_cases hm : ∃ i, x ∈ W i
  · obtain ⟨i, hi⟩ := hm
    exact ⟨i, fun _ hj ↦ aux x hi hj⟩
  exact ⟨0, fun i hi ↦ (hm ⟨i, hi⟩).elim⟩

/-- Completely normal weakly σ-discrete spaces have the Δ property. -/
theorem delta [WeaklySigmaDiscreteSpace X] : DeltaSetSpace X := by
  classical
  obtain ⟨D, hd, hc, he⟩ := out (X := X)
  let F (i : ℕ) := ⋃ j < i, D j
  intro H hm hem
  have hf (x : X) : ∃ n, x ∉ H n := by
    have : x ∉ ⋂ n, H n := by rw [hem]; exact notMem_empty _
    exact not_forall.mp (mt mem_iInter.mpr this)
  choose f hf' using hf
  choose U hu hcov hbound using fun i ↦ level_opens f (hd i)
  let V (n : ℕ) := ⋃ i, ⋃ j > n, U i j \ F i
  have hD (x : X) : ∃ i, x ∈ D i := mem_iUnion.mp (he.symm.subset (mem_univ x))
  refine ⟨V, fun n ↦ ⟨isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦
    isOpen_iUnion fun _ ↦ (hu i j).sdiff (hc i), ?_⟩, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · intro x hx
    have hn : n < f x := lt_of_not_ge fun h ↦ hf' x (hm h hx)
    let i := Nat.find (hD x)
    refine mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨f x, hn, hcov i x (Nat.find_spec (hD x)), ?_⟩⟩
    intro h
    obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.mp h
    exact Nat.find_min (hD x) hk hkx
  obtain ⟨r, hr⟩ := hD x
  choose b hb using fun i ↦ hbound i x
  obtain ⟨n, hn⟩ := ((finite_Iic r).image b).bddAbove
  obtain ⟨i, hi⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
  obtain ⟨j, hj, huj, hix⟩ := mem_iUnion₂.mp hi
  have hir : i ≤ r := le_of_not_gt fun h ↦ hix (mem_iUnion₂.mpr ⟨r, h, hr⟩)
  exact (not_le_of_gt hj) ((hb i j huj).trans (hn (mem_image_of_mem b hir)))

end TopologyByExample.WeaklySigmaDiscreteSpace
