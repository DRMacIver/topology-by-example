/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoPolarReserve

/-!
# A countable family of partial gap layers

A countable pair of orthogonal families admits a separator modulo
finite sets. Separately choose an infinite set meeting every earlier
layer finitely, inside a specified set whenever it has enough room.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

open CardinalCharacteristics
open Cardinal hiding univ

namespace Recursion

/-- A pair of layers. -/
abbrev Pair := Bool → Set ℕ

/-- The union of the two layers. -/
def used (p : Pair) := p false ∪ p true

/-- Earlier layers are almost contained in later ones, within each pair
the layers are disjoint, and each pair has infinite complement. -/
structure Chain {ι : Type} [LinearOrder ι] (f : ι → Pair) : Prop where
  mono : ∀ i j, i ≤ j → ∀ s, (f i s \ f j s).Finite
  sep : ∀ i, Disjoint (f i false) (f i true)
  room : ∀ i, (used (f i))ᶜ.Infinite

/-- D still has infinitely many unused points at every earlier layer. -/
def Available {ι : Type} (f : ι → Pair) (D : Set ℕ) :=
  D.Infinite ∧ ∀ i, (D \ used (f i)).Infinite

variable {ι : Type} [LinearOrder ι] {f : ι → Pair}

theorem Chain.used_mono (h : Chain f) (i j : ι) (hij : i ≤ j) :
    (used (f i) \ used (f j)).Finite := by
  refine ((h.mono i j hij false).union (h.mono i j hij true)).subset ?_
  rintro x ⟨hx | hx,hx'⟩
  · exact .inl ⟨hx,fun hu ↦ hx' (.inl hu)⟩
  · exact .inr ⟨hx,fun hu ↦ hx' (.inr hu)⟩

theorem Chain.cross (h : Chain f) (i j : ι) : (f i false ∩ f j true).Finite := by
  rcases le_total i j with hij | hji
  · exact (h.mono i j hij false).subset
      fun _ hx ↦ ⟨hx.1,fun ht ↦ disjoint_left.mp (h.sep j) ht hx.2⟩
  · exact (h.mono j i hji true).subset
      fun _ hx ↦ ⟨hx.2,disjoint_left.mp (h.sep i) hx.1⟩

variable [Countable ι]

theorem Chain.reserve (h : Chain f) (D : Set ℕ) :
    ∃ P : Set ℕ, P.Infinite ∧ (∀ i, (P ∩ used (f i)).Finite) ∧
      (Available f D → P ⊆ D) := by
  have hw : #ι < pseudoIntersectionNumber := mk_le_aleph0.trans_lt
    (aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber)
  by_cases hh : Available f D
  · obtain ⟨P,hP,hi,hf⟩ := PolarGap.reserve hw (fun i ↦ used (f i)) h.used_mono hh.1 hh.2
    exact ⟨P,hi,hf,fun _ ↦ hP⟩
  · have hi (i) : (univ \ used (f i)).Infinite := (h.room i).mono fun _ hx ↦ ⟨mem_univ _,hx⟩
    obtain ⟨P,_,hi,hf⟩ := PolarGap.reserve hw (fun i ↦ used (f i)) h.used_mono infinite_univ hi
    exact ⟨P,hi,hf,fun he ↦ (hh he).elim⟩

theorem Chain.separate (h : Chain f) :
    ∃ V : Pair, Disjoint (V false) (V true) ∧ ∀ i s, (f i s \ V s).Finite := by
  obtain ⟨e,he⟩ := Countable.exists_injective_nat ι
  let E (i : ι) := {j | e j ≤ e i}
  have hf (i) : (E i).Finite := (finite_Iic _).preimage he.injOn
  let L := ⋃ i, f i false \ ⋃ j ∈ E i, f j true
  refine ⟨fun s ↦ if s then Lᶜ else L,disjoint_compl_right,?_⟩
  intro i s
  cases s with
  | false =>
    refine ((hf i).biUnion (fun j _ ↦ h.cross i j)).subset ?_
    intro n hx
    have hn : n ∈ ⋃ j ∈ E i, f j true :=
      by_contra fun h ↦ hx.2 (mem_iUnion.mpr ⟨i,hx.1,h⟩)
    obtain ⟨j,hj,hn⟩ := mem_iUnion₂.mp hn
    exact mem_iUnion₂.mpr ⟨j,hj,hx.1,hn⟩
  | true =>
    refine ((hf i).biUnion (fun j _ ↦ h.cross j i)).subset ?_
    intro n hx
    have hn : n ∈ L := not_not.mp hx.2
    obtain ⟨j,hj,hn⟩ := mem_iUnion.mp hn
    have he' : e j < e i :=
      lt_of_not_ge fun h ↦ hn (mem_iUnion₂.mpr ⟨i,h,hx.1⟩)
    exact mem_iUnion₂.mpr ⟨j,he'.le,hj,hx.1⟩

end Recursion

end TopologyByExample.Alpha.PolarGap
