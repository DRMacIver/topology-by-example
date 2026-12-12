/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NatEmbedding
import Mathlib.Topology.DiscreteSubset
import Mathlib.Order.Interval.Finset.Nat
/-!
# Intersections of closed sets in complementary topologies

This is the descending-intersection argument of Tkachenko, Tkachuk, Wilson and Yaschenko,
*No submaximal topology on a countable set is T₁-complementary*, Lemma 3.5.
An infinite discrete subset of a diagonal sequence would give a proper infinite set closed
in both topologies. Keeping one point out of the diagonal lets the argument apply to all
decreasing sequences of infinite closed sets, including sequences beginning with the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1298.Intersection

private lemma misses_stage {X : Type*} {F : ℕ → Set X} (hd : Antitone F) (s : Set X)
    (hs : s.Finite) (h : ∀ x ∈ s, x ∉ ⋂ n, F n) : ∃ n, Disjoint s (F n) := by
  classical
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert a s ha hs ih =>
    obtain ⟨m, hm⟩ := ih (fun x hx ↦ h x (mem_insert_of_mem _ hx))
    obtain ⟨n, hn⟩ := not_forall.mp (fun hall ↦ h a (mem_insert _ _) (mem_iInter.mpr hall))
    refine ⟨max m n, disjoint_left.mpr ?_⟩
    intro x hx hxF
    rcases mem_insert_iff.mp hx with rfl | hx
    · exact hn (hd (le_max_right _ _) hxF)
    · exact disjoint_left.mp hm hx (hd (le_max_left _ _) hxF)

/-- Decreasing infinite closed sets have infinite intersection in a putative complement. -/
public theorem infinite_inter {X : Type} [t : TopologicalSpace X] [T2Space X]
    (mu : TopologicalSpace X) (hmu : @T1Space X mu)
    (discClosed : letI := t; ∀ D : Set X, DiscreteTopology D → IsClosed D)
    (common : ∀ D : Set X, @IsClosed X t D → @IsClosed X mu D → D = univ ∨ D.Finite)
    (F : ℕ → Set X) (hd : Antitone F) (hc : ∀ n, @IsClosed X mu (F n))
    (hi : ∀ n, (F n).Infinite) : (⋂ n, F n).Infinite := by
  classical
  let : TopologicalSpace X := t
  intro hfin
  let K := ⋂ n, F n
  obtain ⟨z, _, hz⟩ := ((hi 0).sdiff hfin).nonempty
  have hex (n : ℕ) := ((hi n).sdiff (hfin.insert z)).nonempty
  choose a ha using hex
  have haF (n : ℕ) : a n ∈ F n := (ha n).1
  have haK (n : ℕ) : a n ∉ K := fun h ↦ (ha n).2 (mem_insert_of_mem _ h)
  have haz (n : ℕ) : a n ≠ z := fun e ↦ (ha n).2 (mem_insert_iff.mpr (Or.inl e))
  have hr : (range a).Infinite := by
    intro hs
    obtain ⟨n, hn⟩ := misses_stage hd _ hs (by rintro x ⟨i, rfl⟩; exact haK i)
    exact disjoint_left.mp hn (mem_range_self n) (haF n)
  let : Infinite (range a) := hr.to_subtype
  obtain ⟨s, hsi, hsd⟩ := exists_infinite_discreteTopology (range a)
  let D : Set X := Subtype.val '' s
  have hD : D.Infinite := hsi.image Subtype.val_injective.injOn
  have hdD : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp
    ((isDiscrete_iff_discreteTopology.mpr hsd).image IsInducing.subtypeVal)
  have hDR : D ⊆ range a := by rintro x ⟨v, _, rfl⟩; exact v.property
  have heq : K ∪ D = ⋂ n, (F n ∪ D ∩ (a '' Iio n)) := by
    ext x
    constructor
    · rintro (hx | hx)
      · exact mem_iInter.mpr fun n ↦ Or.inl (mem_iInter.mp hx n)
      · obtain ⟨i, rfl⟩ := hDR hx
        refine mem_iInter.mpr fun n ↦ ?_
        by_cases h : n ≤ i
        · exact Or.inl (hd h (haF i))
        · exact Or.inr ⟨hx, i, lt_of_not_ge h, rfl⟩
    · intro hx
      by_cases h : x ∈ D
      · exact Or.inr h
      · exact Or.inl (mem_iInter.mpr fun n ↦ (mem_iInter.mp hx n).resolve_right (fun h' ↦ h h'.1))
  have hclosed : @IsClosed X mu (K ∪ D) := by
    let : TopologicalSpace X := mu
    rw [heq]
    exact isClosed_iInter fun n ↦ (hc n).union
      (((finite_Iio n).image a).subset inter_subset_right).isClosed
  rcases common _ (hfin.isClosed.union (discClosed D hdD)) hclosed with hall | hf
  · have hz' : z ∈ K ∪ D := hall ▸ mem_univ _
    rcases hz' with hk | hd'
    · exact hz hk
    · obtain ⟨i, hi⟩ := hDR hd'
      exact haz i hi
  · exact hD (hf.subset subset_union_right)
end TopologyByExample.OpenProblems.Solutions.TbeOp1298.Intersection
