/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsStages

/-!
# Finite restrictions at limit stages

At a limit stage take the maximum of a finite set of stages witnessing
the occurrence of the prescribed rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.DiamondRows

open Tsaban

variable {D : Schedule} {S : Slots} {d : Ω → Block}

/-- All rows added strictly after the test at `b`. -/
def later (d : Ω → Block) (b : Ω) : Set Cantor :=
  ⋃ c ∈ Ioi b, range (d c).row

/-- A finite pattern on a union of blocks already occurs at one stage. -/
theorem full_union {E : Set Cantor} {T : Test} {b : Ω} {B : Set Ω} (hb : B ⊆ Ioi b)
    (hp : ∀ c ∈ B, T.Full ((window d b c ∪ range (d c).row) \ E)) :
    T.Full ((⋃ c ∈ B, range (d c).row) \ E) := by
  intro A hA hf u
  rcases A.eq_empty_or_nonempty with rfl | hn
  · exact T.full_empty _ (empty_subset _) hf u
  choose f hB hx using fun x : A ↦ mem_iUnion₂.mp (hA x.property).1
  have : Finite A := hf.to_subtype
  have : Nonempty A := hn.to_subtype
  obtain ⟨y, -, hy⟩ := Set.exists_max_image univ f finite_univ univ_nonempty
  refine hp (f y) (hB y) A ?_ hf u
  intro z hz
  refine ⟨?_, (hA hz).2⟩
  let x : A := ⟨z, hz⟩
  rcases (hy x trivial).lt_or_eq with h | h
  · exact Or.inl (mem_biUnion (s := Ioo b (f y)) (x := f x) ⟨hb (hB x), h⟩ (hx x))
  right
  rw [← h]
  exact hx x

/-- A legal initial segment leaves every earlier test full at its upper endpoint. -/
theorem previous {a : Ω} (h : ∀ b < a, Legal D S d b (d b)) :
    ∀ b < a, ∀ T, (d b).test = some T → T.Below b ∧ T.Full (window d b a \ D.exempt b) := by
  intro b hb T ht
  refine ⟨((h b hb).valid T ht).below, full_union Ioo_subset_Ioi_self ?_⟩
  exact fun c hc ↦ (h c hc.2).ok.2 b hc.1 T ht

/-- Each test in a completed construction controls every nonexempt row in the tail. -/
theorem full_later (h : ∀ c, Legal D S d c (d c)) {b : Ω} {T : Test}
    (ht : (d b).test = some T) : T.Full (later d b \ D.exempt b) :=
  full_union Subset.rfl fun c hc ↦ (h c).ok.2 b hc T ht

end TopologyByExample.DiamondRows
