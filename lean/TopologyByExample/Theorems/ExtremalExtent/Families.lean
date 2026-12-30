/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalExtent.Thin
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Thinning cellular families and discrete subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ExtremalExtent

open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X] [ExtremallyDisconnected X]

/-- In an extremally disconnected space, separating neighbourhoods
also separate closures. -/
theorem separates_of_nhds {D : Type*} (x : D → X)
    (h : ∀ A : Set D, SeparatedNhds (x '' A) (x '' Aᶜ)) : Separates x := by
  intro A
  obtain ⟨U, V, hu, hv, hs, ht, hd⟩ := h A
  exact (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd hu hv).mono
    (closure_mono hs) (closure_mono ht)

/-- Choosing one point per member of a disjoint open family gives
a family whose disjoint parts have disjoint closures. -/
theorem separates_of_disjoint {I : Type*} (x : I → X) (U : I → Set X)
    (ho : ∀ i, IsOpen (U i)) (hm : ∀ i, x i ∈ U i)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) : Separates x := by
  apply separates_of_nhds
  intro A
  let W (B : Set I) := ⋃ i ∈ B, U i
  have hw (B) : IsOpen (W B) := isOpen_biUnion fun i _ ↦ ho i
  have hs (B) : x '' B ⊆ W B := by
    rintro _ ⟨i, hi, rfl⟩
    exact mem_iUnion₂.mpr ⟨i, hi, hm i⟩
  refine ⟨_, _, hw A, hw Aᶜ, hs A, hs Aᶜ, disjoint_left.mpr fun _ ha hb ↦ ?_⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp ha
  obtain ⟨j, hj, hn⟩ := mem_iUnion₂.mp hb
  exact disjoint_left.mp (hd (show i ≠ j from fun h ↦ hj (h ▸ hi))) hm hn

/-- Complete normality gives the same separation for every discrete set. -/
theorem separates_of_discrete [CompletelyNormalSpace X] {D : Set X} (hd : IsDiscrete D) :
    Separates (Subtype.val : D → X) := by
  have := hd.to_subtype
  have h (A : Set D) (x : D) (hx : x.val ∈ closure (Subtype.val '' A)) : x ∈ A :=
    (isClosed_discrete A).closure_subset (closure_subtype.mpr hx)
  apply separates_of_nhds
  intro A
  apply separatedNhds_iff_disjoint.mpr
  apply completely_normal
  · apply disjoint_left.mpr
    rintro _ hx ⟨x, hm, rfl⟩
    exact hm (h A x hx)
  · apply disjoint_left.mpr
    rintro _ ⟨x, hm, rfl⟩ hx
    exact h Aᶜ x hx hm

variable [T1Space X]

/-- Every uncountable disjoint family of nonempty open sets yields a
closed discrete subset of the same size, with at most one point from
each member of the family. -/
theorem cellular (hml : ∀ O : Set X, IsOpen O → MetaLindelofSpace O)
    (A : Set (Set X)) (ho : ∀ U ∈ A, IsOpen U ∧ U.Nonempty) (hd : A.PairwiseDisjoint id)
    (ha : ¬ A.Countable) :
    ∃ E ⊆ ⋃₀ A, IsClosed E ∧ IsDiscrete E ∧ #E = #A ∧
      ∀ U ∈ A, (U ∩ E).Subsingleton := by
  choose x hx using fun i : A ↦ (ho _ i.property).2
  have hs := separates_of_disjoint x Subtype.val (fun i ↦ (ho _ i.property).1) hx
    (fun i j h ↦ hd i.property j.property (fun he ↦ h (Subtype.ext he)))
  obtain ⟨E, he, hc, hD, hk⟩ := thin hml hs (lt_of_not_ge fun hh ↦ ha (mk_le_aleph0_iff.mp hh))
  refine ⟨E, he.trans (range_subset_iff.mpr fun i ↦ mem_sUnion.mpr ⟨_, i.property, hx i⟩),
    hc, hD, hk, fun U hu ↦ ?_⟩
  have hu' (y) (hy : y ∈ U ∩ E) : y = x ⟨U, hu⟩ := by
    obtain ⟨i, rfl⟩ := he hy.2
    exact congrArg x (Subtype.ext (hd.eq i.property hu (not_disjoint_iff.mpr ⟨_, hx i, hy.1⟩)))
  exact fun _ h _ h' ↦ (hu' _ h).trans (hu' _ h').symm

/-- In the completely normal case every uncountable discrete set
contains a closed discrete subset of the same cardinality. -/
theorem discrete [CompletelyNormalSpace X] (hml : ∀ O : Set X, IsOpen O → MetaLindelofSpace O)
    {D : Set X} (hd : IsDiscrete D) (hu : ¬ D.Countable) :
    ∃ E ⊆ D, IsClosed E ∧ IsDiscrete E ∧ #E = #D := by
  obtain ⟨E, he, hc, hd, hk⟩ := thin hml (separates_of_discrete hd)
    (lt_of_not_ge fun h ↦ hu (mk_le_aleph0_iff.mp h))
  rw [Subtype.range_coe] at he
  exact ⟨_, he, hc, hd, hk⟩

end TopologyByExample.ExtremalExtent
