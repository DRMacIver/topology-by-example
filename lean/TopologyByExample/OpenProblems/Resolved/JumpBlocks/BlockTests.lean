/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.JumpBlocks.CycleTests

/-!
# Countably many tests for a separable tournament

Starting with cyclic intervals, iterate complements and cuts at dense-set points. Points
agreeing in these tests belong to linearly ordered blocks that outsiders see uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.JumpBlocks



variable {X : Type} [TopologicalSpace X]

/-- The test outcomes at a point. -/
def profile (T : ℕ → Set X) (x : X) : Set ℕ := {n | x ∈ T n}

namespace Board

variable (B : Board X) (d : ℕ → X)

open Classical in
private def word (a b : ℕ) : List (Option ℕ) → Set X
  | [] => if B.lt (d b) (d a) then {t | B.lt (d a) t ∧ B.lt t (d b)} else ∅
  | none :: l => (word a b l)ᶜ
  | some i :: l =>
      if d i ∉ word a b l then word a b l ∩ {t | B.lt t (d i)} else ∅

private theorem test_word (a b : ℕ) (l : List (Option ℕ)) : B.Test (B.word d a b l) := by
  have h : B.Test ∅ := ⟨isClopen_empty, fun _ _ _ => Iff.rfl⟩
  induction l with
  | nil =>
    rw [word]
    split
    · exact B.test_cycle ‹_›
    · exact h
  | cons o l ih =>
    cases o with
    | none => exact B.test_compl ih
    | some i =>
      rw [word]
      split
      · exact B.test_cut ih ‹_›
      · exact h

/-- Test system for a given dense sequence. -/
structure System (T : ℕ → Set X) : Prop where
  /-- Every test is clopen and preserves jumps. -/
  test : ∀ n, B.Test (T n)
  /-- Cyclic intervals from the sequence are tested. -/
  cycle : ∀ i j, B.lt (d j) (d i) → {t | B.lt (d i) t ∧ B.lt t (d j)} ∈ range T
  /-- Complements are tested. -/
  compl : ∀ U ∈ range T, Uᶜ ∈ range T
  /-- Relative cuts by rays are tested. -/
  cut : ∀ U ∈ range T, ∀ i, d i ∉ U → U ∩ {t | B.lt t (d i)} ∈ range T

/-- The countable closure under tests is obtained by finite words. -/
theorem exists_system : ∃ T, B.System d T := by
  let W (p : ℕ × ℕ × List (Option ℕ)) := B.word d p.1 p.2.1 p.2.2
  obtain ⟨T, hT⟩ := (countable_range W).exists_eq_range (range_nonempty W)
  refine ⟨T, ?_, ?_, ?_, ?_⟩
  · intro n
    have h : T n ∈ range W := hT.symm ▸ mem_range_self n
    obtain ⟨⟨a, b, l⟩, h⟩ := h
    rw [← h]
    exact B.test_word d a b l
  · intro i j h
    rw [← hT]
    exact ⟨(i, j, []), by simp [W, word, h]⟩
  · rw [← hT]
    rintro _ ⟨⟨a, b, l⟩, rfl⟩
    exact ⟨(a, b, none :: l), rfl⟩
  · rw [← hT]
    rintro _ ⟨⟨a, b, l⟩, rfl⟩ i hi
    refine ⟨(a, b, some i :: l), ?_⟩
    change d i ∉ B.word d a b l at hi
    simp [W, word, hi]

variable {B d} {T : ℕ → Set X} {x y z : X} (S : B.System d T) (hd : DenseRange d)

include S in
/-- Jumps lie within blocks. -/
theorem System.same (hj : B.Jump x y) : profile T x = profile T y :=
  Set.ext fun n => (S.test n).2 hj

omit [TopologicalSpace X] in
private theorem transfer {U : Set X} (e : profile T x = profile T y) (hU : U ∈ range T) :
    x ∈ U ↔ y ∈ U := by
  obtain ⟨n, rfl⟩ := hU
  change n ∈ profile T x ↔ n ∈ profile T y
  rw [e]

include S hd

/-- A three-cycle cannot contain two points of one block. -/
theorem System.acyclic (e : profile T x = profile T y) (hxy : B.lt x y) (hyz : B.lt y z)
    (hzx : B.lt z x) : False := by
  obtain ⟨i, hyi, hix⟩ := hd.exists_mem_open ((B.upper y).inter (B.lower x)) ⟨z, hyz, hzx⟩
  obtain ⟨j, hxj, hji⟩ := hd.exists_mem_open ((B.upper x).inter (B.lower (d i))) ⟨y, hxy, hyi⟩
  exact B.asymm hyi ((transfer e (S.cycle i j hji)).mp ⟨hix, hxj⟩).1

/-- Points between members of one block must themselves be in that block. -/
theorem System.between (e : profile T x = profile T y) (hxz : B.lt x z) (hzy : B.lt z y) :
    profile T x = profile T z := by
  by_contra h
  obtain ⟨n, hn⟩ : ∃ n, ¬(x ∈ T n ↔ z ∈ T n) :=
    not_forall.mp (fun he => h (Set.ext he))
  obtain ⟨U, hU, hx, hz⟩ : ∃ U ∈ range T, x ∈ U ∧ z ∉ U := by
    by_cases hx : x ∈ T n
    · exact ⟨T n, mem_range_self _, hx, fun hz => hn (iff_of_true hx hz)⟩
    · exact ⟨(T n)ᶜ, S.compl _ (mem_range_self _), hx, fun hz => hn (iff_of_false hx hz)⟩
  have hc : IsClopen U := by obtain ⟨i, rfl⟩ := hU; exact (S.test i).1
  obtain ⟨i, hi, hxi, hiy⟩ := hd.exists_mem_open
    (hc.compl.isOpen.inter ((B.upper x).inter (B.lower y))) ⟨z, hz, hxz, hzy⟩
  exact B.asymm hiy ((transfer e (S.cut U hU i hi)).mp ⟨hx, hxi⟩).2

end Board

namespace Board.System

variable {B : Board X} {d : ℕ → X} {T : ℕ → Set X} {x y z : X} (S : B.System d T)
  (hd : DenseRange d)

include S hd

/-- The tournament on each block is transitive. -/
theorem trans (e : profile T x = profile T y) (hxy : B.lt x y) (hyz : B.lt y z) :
    B.lt x z := by
  have hxz : x ≠ z := by rintro rfl; exact B.asymm hxy hyz
  exact (B.compare hxz).resolve_right (S.acyclic hd e hxy hyz)

/-- Outsiders compare uniformly with a block. -/
theorem uniform (e : profile T x = profile T y) (h : profile T x ≠ profile T z) :
    (B.lt x z ↔ B.lt y z) ∧ (B.lt z x ↔ B.lt z y) := by
  have hx : z ≠ x := by rintro rfl; exact h rfl
  have hy : z ≠ y := by rintro rfl; exact h e
  rcases B.compare hx with hzx | hxz <;> rcases B.compare hy with hzy | hyz
  · exact ⟨iff_of_false (B.asymm hzx) (B.asymm hzy), iff_of_true hzx hzy⟩
  · exact (h (e.trans (S.between hd e.symm hyz hzx))).elim
  · exact (h (S.between hd e hxz hzy)).elim
  · exact ⟨iff_of_true hxz hyz, iff_of_false (B.asymm hxz) (B.asymm hyz)⟩

/-- Every nontrivial block contains a pivot from the dense set if jumps are marked. -/
theorem pivot (hj : ∀ ⦃x y⦄, B.Jump x y → x ∈ range d) (e : profile T x = profile T y)
    (hxy : B.lt x y) : ∃ n, profile T x = profile T (d n) := by
  by_cases h : ∃ z, B.lt x z ∧ B.lt z y
  · obtain ⟨z, hxz, hzy⟩ := h
    obtain ⟨i, hxi, hiy⟩ :=
      hd.exists_mem_open ((B.upper x).inter (B.lower y)) ⟨z, hxz, hzy⟩
    exact ⟨i, S.between hd e hxi hiy⟩
  · have hJ : B.Jump x y := ⟨hxy, fun z =>
      ⟨fun hz => h ⟨z, hz⟩, fun hz => S.acyclic hd e hxy hz.1 hz.2⟩⟩
    obtain ⟨i, hi⟩ := hj hJ
    exact ⟨i, by rw [hi]⟩

end Board.System

end TopologyByExample.OpenProblems.Resolved.JumpBlocks
