/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin044

/-!
# An obstruction to finite dimension and countable metacompactness

If all open expansions of a discrete sequence of closed sets have nonempty
intersection, finite initial segments force arbitrarily large overlaps in
open shrinkings and the tails obstruct countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- A discrete sequence of closed sets with no open expansion of empty intersection. -/
structure InseparableSequence (D : ℕ → Set X) : Prop where
  /-- The sets are pairwise disjoint. -/
  apart : Pairwise fun m n ↦ Disjoint (D m) (D n)
  /-- All subunions are closed. -/
  closed : ∀ I : Set ℕ, IsClosed (⋃ n ∈ I, D n)
  /-- Every open expansion has a common point. -/
  meet : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, D n ⊆ U n) → (⋂ n, U n).Nonempty

namespace InseparableSequence

variable {D : ℕ → Set X}

/-- Decreasing tails cannot have open expansions with empty intersection. -/
theorem not_countablyMetacompact (h : InseparableSequence D) :
    ¬ CountablyMetacompactSpace X := by
  intro hc
  let F (n : ℕ) := ⋃ m ∈ Ici n, D m
  have ha : Antitone F := fun _ _ hle ↦ biUnion_subset_biUnion_left (Ici_subset_Ici.mpr hle)
  have he : ⋂ n, F n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp (mem_iInter.mp hx 0)
    obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (n + 1))
    exact disjoint_left.mp (h.apart (show n < m from hm).ne) hn hxm
  obtain ⟨U, hu, hs, he⟩ := exists_open_supersets_of_countablyMetacompactSpace
    F (fun _ ↦ h.closed _) ha he
  exact (h.meet U hu fun n _ hx ↦ hs n (mem_biUnion (self_mem_Ici) hx)).ne_empty he

/-- No finite bound suffices for the order of open shrinkings of finite covers. -/
theorem not_finiteDimensional (h : InseparableSequence D) : ¬ FiniteDimensionalSpace X := by
  intro hd
  obtain ⟨n, hn⟩ := hd.out
  let U (i : Fin (n + 2)) := (⋃ j ∈ (Iio (n + 2) \ {i.val}), D j)ᶜ
  have hu : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ ⋃ j ∈ Iio (n + 2), D j
    · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
      refine mem_iUnion.mpr ⟨⟨j, hj⟩, ?_⟩
      intro he
      obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp he
      exact disjoint_left.mp (h.apart (show m ≠ j from hm.2)) hxm hxj
    · refine mem_iUnion.mpr ⟨0, fun he ↦ hx ?_⟩
      obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp he
      exact mem_biUnion hm.1 hxm
  obtain ⟨V, hv, hs, hu, ho⟩ := hn _ U (fun _ ↦ (h.closed _).isOpen_compl) hu
  have hsub (i) : D i.val ⊆ V i := by
    intro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hu ▸ mem_univ x : x ∈ ⋃ j, V j)
    by_cases he : i = j
    · exact he.symm ▸ hj
    exact (hs j hj (mem_biUnion (show i.val ∈ Iio (n + 2) \ {j.val} from
      ⟨i.isLt, fun e ↦ he (Fin.ext e)⟩) hx)).elim
  let W (m : ℕ) := if hm : m < n + 2 then V ⟨m, hm⟩ else univ
  have hw (m) : IsOpen (W m) := by
    unfold W
    split
    · exact hv _
    · exact isOpen_univ
  have hsub' (m) : D m ⊆ W m := by
    unfold W
    split
    · rename_i hm
      exact hsub ⟨m, hm⟩
    · exact subset_univ _
  obtain ⟨x, hx⟩ := h.meet W hw hsub'
  have he : {i | x ∈ V i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    change x ∈ V i
    simpa only [W, dite_eq_left i.isLt] using mem_iInter.mp hx i.val
  have hh := ho x
  rw [he, Set.ncard_univ, Nat.card_fin] at hh
  omega

end InseparableSequence

end TopologyByExample.Independence
