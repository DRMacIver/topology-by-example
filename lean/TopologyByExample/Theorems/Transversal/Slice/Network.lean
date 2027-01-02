/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Slice.Basic
public import TopologyByExample.Theorems.Transversal.KNetwork
import TopologyByExample.Theorems.NetworkExtensions

/-!
# A countable k-network for the space of slices

Each neighbourhood of the distinguished point contains every slice
except possibly finitely many. A compact set uses only finitely many
columns in those slices. Each such column is included in the
neighbourhood except for finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Transversal.Slice

/-- A small set meets only finitely many slices. -/
theorem finite_slices {A : Set D} (ha : ideal.Small A) :
    ((fun d : D ↦ d.1.1) '' A).Finite := by
  let f (d : D) := d.1.1
  choose! q hq he using fun n (hn : n ∈ f '' A) ↦ (show ∃ d ∈ A, f d = n from hn)
  have hg : Good (q '' (f '' A)) := by
    intro n
    refine (finite_singleton (q n).1.2).subset ?_
    rintro k ⟨m, i, hi, h⟩
    have hin : i = n := (he i hi).symm.trans (congrArg f h)
    subst i
    exact congrArg (fun d : D ↦ d.1.2) h.symm
  refine ((ha _ hg).image f).subset fun n hn ↦ ?_
  exact ⟨q n, ⟨hq n hn, mem_image_of_mem _ hn⟩, he n hn⟩

/-- The distinguished point is nonisolated. -/
theorem not_isolated : ¬IsOpen ({x} : Set Space) := by
  apply ideal.not_isolated
  intro h
  exact infinite_univ (α := ℕ) ((finite_slices h).subset fun n _ ↦
    ⟨((n, 0), 0), mem_univ _, rfl⟩)

/-- Exactly one point is nonisolated. -/
theorem almost : AlmostDiscreteSpace Space := ⟨x, not_isolated, isolated⟩

/-- Take every slice outside F, add the columns C and remove E. -/
private def piece (F : Set ℕ) (C : Set (ℕ × ℕ)) (E : Set D) : Set Space :=
  insert x (p '' {d | (d.1.1 ∉ F ∨ d.1 ∈ C) ∧ d ∉ E})

/-- One network member suffices to cover a compact set inside the given
open neighbourhood of the distinguished point. -/
private theorem cover {K U : Set Space} (hk : IsCompact K) (ho : IsOpen U) (hs : K ⊆ U)
    (hx : x ∈ U) :
    ∃ (F : Set ℕ) (C : Set (ℕ × ℕ)) (E : Set D), F.Finite ∧ C.Finite ∧ E.Finite ∧
      K ⊆ piece F C E ∧ piece F C E ⊆ U := by
  let A := {d | p d ∉ U}
  have ha : ideal.Small A := ideal.isOpen_iff.mp ho hx
  let F := (fun d : D ↦ d.1.1) '' A
  have hf : F.Finite := finite_slices ha
  let C := ⋃ n ∈ F, Prod.mk n '' {k | ∃ m, p ((n, k), m) ∈ K}
  have ht : Good (p ⁻¹' K) := good_of_orthogonal (ideal.compact_orthogonal hk)
  have hc : C.Finite := hf.biUnion fun n _ ↦ (ht n).image _
  let E := A ∩ {d : D | d.1 ∈ C}
  have he : E.Finite := by
    apply ha
    intro n
    exact (hc.image Prod.snd).subset fun k hk ↦ ⟨(n, k), hk.choose_spec, rfl⟩
  refine ⟨F, C, E, hf, hc, he, ?_, insert_subset hx (image_subset_iff.mpr ?_)⟩
  · rintro (_ | d) hd
    · exact mem_insert _ _
    refine mem_insert_of_mem _ ⟨d, ⟨or_iff_not_imp_left.mpr ?_, fun hn ↦ hn.1 (hs hd)⟩, rfl⟩
    intro h
    exact mem_iUnion₂.mpr ⟨d.1.1, not_not.mp h, d.1.2, ⟨d.2, hd⟩, rfl⟩
  intro d hd
  by_contra hn
  exact hd.2 ⟨hn, hd.1.resolve_left (not_not.mpr (mem_image_of_mem _ hn))⟩

/-- Finite sets and the pieces specified by finite data form a countable k-network. -/
theorem countableKNetwork : CountableKNetwork Space := by
  have : Countable Space := countable
  let g (r : Finset ℕ × Finset (ℕ × ℕ) × Finset D) := piece r.1 r.2.1 r.2.2
  apply CountableKNetwork.of_pseudobase
    ((countable_range g).union (countable_ofPred_finite_subset (to_countable univ)))
  intro K hk U ho hs
  by_cases hx : x ∈ U
  · obtain ⟨F, C, E, hf, hc, he, h₁, h₂⟩ := cover hk ho hs hx
    refine ⟨_, .inl ⟨(hf.toFinset, hc.toFinset, he.toFinset), ?_⟩, h₁, h₂⟩
    simp only [g, hf.coe_toFinset, hc.coe_toFinset, he.coe_toFinset]
  have hfin := AlmostDiscreteSpace.finite_away isolated hk hk.isClosed.isOpen_compl
    (fun h ↦ hx (hs h))
  exact ⟨K, .inr ⟨hfin.subset fun _ h ↦ ⟨h, fun e ↦ e h⟩, subset_univ _⟩, Subset.rfl, hs⟩

/-- In particular the space has countable cs*-character. -/
theorem csStar : CountableCsStar Space := by
  have := countableKNetwork
  exact CountableKNetwork.csStar

end TopologyByExample.Alpha.Transversal.Slice
