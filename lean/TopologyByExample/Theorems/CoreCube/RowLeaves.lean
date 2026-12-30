/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Rows
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.DiscreteSubset
import TopologyByExample.Theorems.SparseTwin044

/-!
# Covering obstructions from the terminal points of rows

The terminal points with bounded row number form a closed discrete set.
A cover separating these points forces their common predecessors to lie in
many members of every open refinement. A single row obstructs countable
metacompactness by its decreasing sequence of closed spine tails.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Any set of terminal points with bounded row number at active sites
is closed and discrete. The rows at inactive sites need no bound. -/
theorem closed_discrete_terminals {D : Set (Space A S T)} (n : ℕ)
    (hD : ∀ x ∈ D, ∃ r : A.Index, (r.1 ∈ A.active → r.2 < n) ∧ x = row r none) :
    IsClosed D ∧ IsDiscrete D := by
  have hc : ∀ E ⊆ D, IsClosed E := by
    intro E he
    have h : ∀ x ∈ E, ∃ r : A.Index, (r.1 ∈ A.active → r.2 < n) ∧ x = row r none :=
      fun x hx ↦ hD x (he hx)
    have hb : ∀ b, base b ∈ Eᶜ := by
      intro b e
      obtain ⟨_, _, heq⟩ := h _ e
      cases heq
    apply isOpen_compl_iff.mp
    refine open_iff.mpr ⟨?_, ?_, ?_, fun x _ ↦ hb (foot x), ?_, ?_⟩
    · rw [show base ⁻¹' Eᶜ = univ from eq_univ_of_forall hb]
      exact isOpen_univ
    · suffices left ⁻¹' Eᶜ = univ by rw [this]; exact isOpen_univ
      refine eq_univ_of_forall fun s hs ↦ ?_
      obtain ⟨_, _, heq⟩ := h _ hs
      cases heq
    · suffices right ⁻¹' Eᶜ = univ by rw [this]; exact isOpen_univ
      refine eq_univ_of_forall fun t ht ↦ ?_
      obtain ⟨_, _, heq⟩ := h _ ht
      cases heq
    · intro r i j hij hj hi
      obtain ⟨s, _, e⟩ := h _ hi
      obtain ⟨rfl, rfl⟩ := row.inj e
      cases j with
      | none => exact hj hi
      | some _ => exact hij
    · refine fun _ _ ↦ ⟨univ, isOpen_univ, trivial, n, ?_⟩
      intro d hd _ _ j hj i hi
      obtain ⟨s, hs, e⟩ := h _ hi
      rw [← (row.inj e).1] at hs
      exact hj.not_gt (hs hd)
  exact ⟨hc _ (Subset.refl D), isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun E he ↦ ⟨E, hc E he, inter_eq_left.mpr he⟩⟩

private theorem cover_except {ι X : Type} [Nonempty ι] {f : ι → X} (hf : Injective f) :
    (⋃ i, (f '' {i}ᶜ)ᶜ) = univ := by
  refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
  by_cases hx : x ∈ range f
  · obtain ⟨i, rfl⟩ := hx
    exact ⟨i, fun ⟨j, hj, e⟩ ↦ hj (hf e)⟩
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact ⟨i, fun h ↦ hx (image_subset_range _ _ h)⟩

private theorem index_eq_of_mem_except {ι X : Type} {f : ι → X} {i j : ι}
    (h : f j ∈ (f '' {i}ᶜ)ᶜ) : j = i := by
  by_contra hne
  exact h ⟨j, hne, rfl⟩

/-- Arbitrarily large finite sets of terminal points over one site force
unbounded overlap in finite open shrinkings. -/
theorem not_finiteDimensional : ¬FiniteDimensionalSpace (Space A S T) := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  let f : Fin (n + 2) → Space A S T := fun i ↦ row (A.p, i.val) none
  have hf : Injective f := fun _ _ e ↦ Fin.ext (congrArg Prod.snd (row.inj e).1)
  have ho : ∀ i, IsOpen (f '' {i}ᶜ)ᶜ := by
    intro i
    rw [isOpen_compl_iff]
    refine (closed_discrete_terminals (n + 2) ?_).1
    rintro _ ⟨j, _, rfl⟩
    exact ⟨(A.p, j.val), fun _ ↦ j.isLt, rfl⟩
  obtain ⟨V, hv, hs, hc, hm⟩ := hn _ _ ho (cover_except hf)
  have hall : {i | base A.p.val ∈ V i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ (f i)))
    obtain rfl := index_eq_of_mem_except (hs j hj)
    exact (foot_specializes (f i)).mem_open (hv _) hj
  have hle := hm (base A.p.val)
  rw [hall, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at hle
  exact (Nat.not_succ_le_self _ hle)

/-- Infinitely many sites give an infinite set of terminal points without
an accumulation point. -/
theorem not_limitPointCompact (hd : A.D.Infinite) :
    ¬∀ D : Set (Space A S T), D.Infinite → ∃ x, AccPt x (𝓟 D) := by
  intro h
  let f : A.D → Space A S T := fun d ↦ row (d, 0) none
  have hf : Injective f := fun _ _ e ↦ congrArg Prod.fst (row.inj e).1
  have : Infinite A.D := hd.to_subtype
  obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective hf)
  have hc : IsClosed (range f) ∧ IsDiscrete (range f) := by
    refine closed_discrete_terminals 1 ?_
    rintro _ ⟨d, rfl⟩
    exact ⟨(d, 0), fun _ ↦ zero_lt_one, rfl⟩
  exact hx.ne (isClosed_and_discrete_iff.mp hc x).eq_bot

/-- The closures along a spine decrease to the empty set, but any
choice of open supersets has the site in its intersection. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace (Space A S T) := by
  intro h
  let r : A.Index := (A.p, 0)
  let F (n : ℕ) := closure ({row r (some n)} : Set (Space A S T))
  have hf : Antitone F := by
    intro m n hmn
    exact (row_specializes.mpr (show Below (A.code r) (some m) (some n) from hmn)).closure_subset
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hall (n : ℕ) : row r (some n) ⤳ x :=
      specializes_iff_mem_closure.mpr (mem_iInter.mp hx n)
    obtain ⟨i, rfl, _⟩ := above_row (hall 0)
    cases i with
    | none => exact Nat.not_succ_le_self _ (row_specializes.mp (hall (A.code r + 1)))
    | some k => exact Nat.not_succ_le_self _ (row_specializes.mp (hall (k + 1)))
  obtain ⟨G, ho, hs, hg⟩ := exists_open_supersets_of_countablyMetacompactSpace F
    (fun _ ↦ isClosed_closure) hf he
  have hx : base A.p.val ∈ ⋂ n, G n := mem_iInter.mpr fun n ↦
    (foot_specializes (row r (some n) : Space A S T)).mem_open (ho n)
      (hs n (subset_closure (mem_singleton _)))
  exact (show base A.p.val ∉ ⋂ n, G n by rw [hg]; exact notMem_empty _) hx

end TopologyByExample.CoreCube.Space
