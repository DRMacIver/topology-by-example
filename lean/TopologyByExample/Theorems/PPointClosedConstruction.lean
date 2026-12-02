/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NonPPointClopenSequence
public import TopologyByExample.Theorems.PPointClosedIntersection

/-!
# A closed subspace making a non-P-point into a P-point

An omega-one recursion chooses disjoint clopen pieces converging towards a
distinguished point, while their union avoids a fixed open F-sigma closure.
The intersection of the two closures is exactly the distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι κ : Type*} [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X]

/-- Countable clopen unions have disjoint closures whenever they are disjoint. -/
theorem CountableSeparation.disjoint_clopen_union_closures [Countable ι] [Countable κ]
    (h : CountableSeparation X) (A : ι → Clopens X) (B : κ → Clopens X)
    (hd : Disjoint (⋃ i, (A i : Set X)) (⋃ j, (B j : Set X))) :
    Disjoint (closure (⋃ i, (A i : Set X))) (closure (⋃ j, (B j : Set X))) := by
  apply h.disjointOpenFsigmaClosures _ _ (isOpen_iUnion fun i ↦ (A i).isOpen)
    (isOpen_iUnion fun j ↦ (B j).isOpen) _ _ hd
  · rw [compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun i ↦ (A i).isClopen.compl.isOpen
  · rw [compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun j ↦ (B j).isClopen.compl.isOpen

namespace PPointClosedConstruction

variable {p : X} (A : ℕ → Clopens X) (C : OmegaOne → Clopens X)

/-- Every earlier piece avoids the fixed open F-sigma closure. -/
def Good {a : OmegaOne} (old : Iio a → Clopens X) : Prop :=
  ∀ b, Disjoint (old b : Set X) (closure (⋃ n, (A n : Set X)))

/-- The next nonempty piece avoids earlier pieces and respects all past neighborhoods. -/
def StepSpec (a : OmegaOne) (old : Iio a → Clopens X) (E : Clopens X) : Prop :=
  (E : Set X).Nonempty ∧ Disjoint (E : Set X) (closure (⋃ n, (A n : Set X))) ∧
    (E : Set X) ⊆ C a ∧
    ∀ b : Iio a, (E : Set X) ⊆ C b.val ∧ Disjoint (E : Set X) (old b : Set X)

/-- Nonempty G-delta interior and clopen separation give the actual next piece. -/
theorem exists_step (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) (hg : Good A old) :
    ∃ E, StepSpec A C a old E := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let U := ⋃ n, (A n : Set X)
  let P := ⋃ b : Iio a, (old b : Set X)
  have hd : Disjoint P U := by
    apply disjoint_iUnion_left.mpr
    intro b
    exact (hg b).mono_right subset_closure
  have hsep : Disjoint (closure P) (closure U) :=
    hS.disjoint_clopen_union_closures old A hd
  let H := (C a : Set X) ∩ (⋂ b : Iio a, (C b.val : Set X)) ∩ Uᶜ ∩ (closure P)ᶜ
  have hgd : IsGδ H := by
    apply IsGδ.inter _ isClosed_closure.isOpen_compl.isGδ
    apply IsGδ.inter
    · exact (C a).isOpen.isGδ.inter (IsGδ.iInter_of_isOpen fun b ↦ (C b.val).isOpen)
    · dsimp [U]
      rw [compl_iUnion]
      exact IsGδ.iInter_of_isOpen fun n ↦ (A n).isClopen.compl.isOpen
  have hpH : p ∈ H := by
    refine ⟨⟨⟨hC a, mem_iInter.mpr fun b ↦ hC b.val⟩, ?_⟩, ?_⟩
    · intro hm
      obtain ⟨n, hn⟩ := mem_iUnion.mp hm
      exact hpA n hn
    · exact fun h ↦ disjoint_left.mp hsep h hp
  obtain ⟨x, hx⟩ := (hG H hgd ⟨p, hpH⟩).nonempty
  obtain ⟨E, hE, hxE, hEH⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hx
  have hsub : E ⊆ H := hEH.trans interior_subset
  have hUE : U ⊆ Eᶜ := fun y hyU hyE ↦ (hsub hyE).1.2 hyU
  have hclUE := closure_minimal hUE hE.compl.isClosed
  refine ⟨⟨E, hE⟩, ⟨x, hxE⟩, disjoint_left.mpr (fun _ hE hU ↦ hclUE hU hE),
    fun _ h ↦ (hsub h).1.1.1, fun b ↦ ⟨?_, ?_⟩⟩
  · exact fun _ h ↦ mem_iInter.mp (hsub h).1.1.2 b
  · exact disjoint_left.mpr fun _ hE hb ↦
      (hsub hE).2 (subset_closure (mem_iUnion.mpr ⟨b, hb⟩))

/-- Choose the next piece for a valid history. -/
def next (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) : Clopens X := by
  classical
  exact if hg : Good A old then (exists_step A C hS hG hp hpA hC a old hg).choose else ⊥

/-- The chosen next piece satisfies its defining requirements for every valid history. -/
theorem next_spec (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) (hg : Good A old) :
    StepSpec A C a old (next A C hS hG hp hpA hC a old) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step A C hS hG hp hpA hC a old hg).choose_spec

/-- The omega-one recursion of clopen pieces. -/
def pieces (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) : OmegaOne → Clopens X :=
  wellFounded_lt.fix fun a old ↦ next A C hS hG hp hpA hC a (fun b ↦ old b.val b.property)

/-- Induction proves the full specification of every constructed piece. -/
theorem pieces_spec (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) :
    StepSpec A C a (fun b : Iio a ↦ pieces A C hS hG hp hpA hC b.val)
      (pieces A C hS hG hp hpA hC a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good A (fun b : Iio a ↦ pieces A C hS hG hp hpA hC b.val) :=
      fun b ↦ (ih b.val b.property).2.1
    conv_rhs => rw [pieces, WellFounded.fix_eq]
    exact next_spec A C hS hG hp hpA hC a _ hg

/-- The pieces are pairwise disjoint. -/
theorem pieces_pairwise (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) :
    Pairwise fun a b ↦ Disjoint (pieces A C hS hG hp hpA hC a : Set X)
      (pieces A C hS hG hp hpA hC b : Set X) := by
  intro a b hab
  rcases lt_or_gt_of_ne hab with h | h
  · exact ((pieces_spec A C hS hG hp hpA hC b).2.2.2 ⟨a, h⟩).2.symm
  · exact ((pieces_spec A C hS hG hp hpA hC a).2.2.2 ⟨b, h⟩).2

end PPointClosedConstruction
end TopologyByExample.ClopenPatterns
