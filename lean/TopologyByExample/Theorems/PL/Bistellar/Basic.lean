/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Faces

/-!
# Bistellar moves relative to a subcomplex

For disjoint nonempty vertex sets P and Q the first region consists of the
faces of the simplex on their union missing at least one vertex of Q. A
bistellar move replaces this region by the corresponding one with P and Q
exchanged. The untouched complex may contain neither P nor Q as a face.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

namespace Bistellar

variable {V : Type*} {s P Q : Finset V} {K L : PreAbstractSimplicialComplex V}

/-- All nonempty faces of a simplex. -/
def simplex (P : Finset V) : PreAbstractSimplicialComplex V where
  faces := {s | s.Nonempty ∧ s ⊆ P}
  isRelLowerSet_faces := fun {_} h ↦
    ⟨h.1, fun _ hst ht ↦ ⟨ht, Subset.trans hst h.2⟩⟩

/-- A face of a simplex is a nonempty subset of its vertices. -/
@[simp] theorem mem_simplex : s ∈ simplex P ↔ s.Nonempty ∧ s ⊆ P := Iff.rfl

/-- A face of the union belongs to one of the complexes. -/
theorem mem_sup : s ∈ K ⊔ L ↔ s ∈ K ∨ s ∈ L := Iff.rfl

variable [DecidableEq V] {a b c : V}

/-- The join of the simplex on P with the boundary of the simplex on Q. -/
def region (P Q : Finset V) : PreAbstractSimplicialComplex V where
  faces := {s | s.Nonempty ∧ s ⊆ P ∪ Q ∧ ¬Q ⊆ s}
  isRelLowerSet_faces := fun {_} h ↦
    ⟨h.1, fun _ hst ht ↦ ⟨ht, Subset.trans hst h.2.1,
      fun h' ↦ h.2.2 (Subset.trans h' hst)⟩⟩

/-- Faces in a bistellar region omit at least one vertex of the second set. -/
@[simp] theorem mem_region :
    s ∈ region P Q ↔ s.Nonempty ∧ s ⊆ P ∪ Q ∧ ¬Q ⊆ s := Iff.rfl

/-- When the omitted vertex is specified the region is a simplex. -/
theorem region_singleton (h : a ∉ P) : region P {a} = simplex P := by
  refine SetLike.ext fun s ↦ ?_
  rw [mem_region, mem_simplex, union_singleton, singleton_subset_iff]
  exact and_congr_right fun _ ↦
    ⟨fun g ↦ (subset_insert_iff_of_notMem g.2).mp g.1,
      fun hs ↦ ⟨Subset.trans hs (subset_insert _ _), fun ha ↦ h (hs ha)⟩⟩

/-- Split off a single facet in the bistellar region. -/
theorem region_insert (h : a ∉ P ∪ Q) :
    region P (insert a Q) = region (insert a P) Q ⊔ simplex (P ∪ Q) := by
  refine SetLike.ext fun s ↦ ?_
  rw [mem_sup, mem_region, mem_region, mem_simplex, union_insert, insert_union, insert_subset_iff]
  constructor
  · rintro ⟨hs, hsub, hn⟩
    by_cases ha : a ∈ s
    · exact .inl ⟨hs, hsub, fun g ↦ hn ⟨ha, g⟩⟩
    · exact .inr ⟨hs, (subset_insert_iff_of_notMem ha).mp hsub⟩
  · rintro (⟨hs, hsub, hn⟩ | ⟨hs, hsub⟩)
    · exact ⟨hs, hsub, fun g ↦ hn g.2⟩
    · exact ⟨hs, Subset.trans hsub (subset_insert _ _), fun g ↦ h (hsub g.1)⟩


/-- A region with a pair in the second position is formed by two simplices. -/
theorem region_pair (ha : a ∉ P) (hb : b ∉ P) (hab : a ≠ b) :
    region P {a, b} = simplex (insert a P) ⊔ simplex (insert b P) := by
  have ha' : a ∉ P ∪ ({b} : Finset V) := fun h ↦
    (mem_union.mp h).elim ha (fun g ↦ hab (mem_singleton.mp g))
  have hb' : b ∉ insert a P := fun h ↦ (mem_insert.mp h).elim hab.symm hb
  rw [region_insert ha', region_singleton hb', union_singleton]

/-- A region with three vertices in the second position is formed by three simplices. -/
theorem region_triple (ha : a ∉ P) (hb : b ∉ P) (hc : c ∉ P)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    region P {a, b, c} = simplex (insert a (insert b P)) ⊔
      simplex (insert a (insert c P)) ⊔ simplex (insert b (insert c P)) := by
  have ha' : a ∉ P ∪ ({b, c} : Finset V) := by
    rw [mem_union, mem_insert, mem_singleton]
    exact not_or.mpr ⟨ha, not_or.mpr ⟨hab, hac⟩⟩
  have hb' : b ∉ insert a P := fun h ↦ (mem_insert.mp h).elim hab.symm hb
  have hc' : c ∉ insert a P := fun h ↦ (mem_insert.mp h).elim hac.symm hc
  rw [region_insert ha', region_pair hb' hc' hbc, insert_comm b a, insert_comm c a,
    union_insert, union_singleton]

/-- Equivalence by a sequence of bistellar moves leaving R untouched. -/
inductive Equivalent (R : PreAbstractSimplicialComplex V) :
    PreAbstractSimplicialComplex V → PreAbstractSimplicialComplex V → Prop
  /-- A complex is equivalent to itself. -/
  | refl (K : PreAbstractSimplicialComplex V) : Equivalent R K K
  /-- A bistellar move on disjoint sets of vertices, with N left in place. -/
  | move (P Q : Finset V) (N : PreAbstractSimplicialComplex V)
      (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q)
      (hpN : P ∉ N) (hqN : Q ∉ N) (hr : R ≤ N) :
      Equivalent R (region P Q ⊔ N) (region Q P ⊔ N)
  /-- Concatenate two sequences of moves. -/
  | trans {K L M : PreAbstractSimplicialComplex V}
      (h : Equivalent R K L) (h' : Equivalent R L M) : Equivalent R K M

namespace Equivalent

variable {R R' : PreAbstractSimplicialComplex V}

/-- Reverse a sequence of moves. -/
theorem symm (h : Equivalent R K L) : Equivalent R L K := by
  induction h with
  | refl K => exact .refl K
  | move P Q N hp hq hd hpN hqN hr => exact .move Q P N hq hp hd.symm hqN hpN hr
  | trans _ _ ih ih' => exact ih'.trans ih

/-- Any subcomplex of the fixed complex can serve as the fixed complex. -/
theorem mono (h : Equivalent R K L) (hle : R' ≤ R) : Equivalent R' K L := by
  induction h with
  | refl K => exact .refl K
  | move P Q N hp hq hd hpN hqN hr => exact .move P Q N hp hq hd hpN hqN (hle.trans hr)
  | trans _ _ ih ih' => exact ih.trans ih'

end Equivalent

end Bistellar

end TopologyByExample.PL
