/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Irreducible
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic.TypeStar

/-!
# Finite words ordered by length and support

Each length carries the product topology. Neighbourhoods of a word also contain
all shorter words on its alphabet, allowing arbitrary repetitions. This makes the
empty word an isolated generic point and any two point closures intersect.
Families of words of bounded length on a finite alphabet will be the finite tests
in the compact covering games.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A finite word, including the empty word. -/
structure ShortWord (X : Type*) where
  /-- The length of the word. -/
  len : ℕ
  /-- The tuple of letters. -/
  letters : Fin len → X

namespace ShortWord

variable {X : Type*}

/-- Words of length at most `n` with letters in `V`. -/
def bounded (n : ℕ) (V : Set X) : Set (ShortWord X) :=
  {w | w.len ≤ n ∧ range w.letters ⊆ V}

/-- The word of length zero. -/
def nil : ShortWord X := ⟨0, Fin.elim0⟩

instance : Nonempty (ShortWord X) := ⟨nil⟩

/-- A letter regarded as a word of length one. -/
def letter (x : X) : ShortWord X := ⟨1, fun _ ↦ x⟩

theorem letter_injective : Function.Injective (letter (X := X)) := by
  intro x y h
  have h' : (fun _ : Fin 1 ↦ x) = (fun _ ↦ y) := by simpa [letter] using h
  exact congrFun h' 0

/-- There are only finitely many words of bounded length on a finite alphabet. -/
theorem finite_bounded (n : ℕ) {V : Set X} (hV : V.Finite) : (bounded n V).Finite := by
  have := hV.to_subtype
  let f (m : ℕ) (g : Fin m → V) : ShortWord X := ⟨m, fun i ↦ g i⟩
  refine ((finite_Iic n).biUnion fun m _ ↦ finite_range (f m)).subset ?_
  rintro ⟨m, g⟩ ⟨(hm : m ≤ n), hg⟩
  exact mem_biUnion (show m ∈ Iic n from hm)
    (mem_range.mpr ⟨fun i ↦ ⟨g i, hg (mem_range_self i)⟩, rfl⟩)

variable [TopologicalSpace X]

instance : TopologicalSpace (ShortWord X) where
  IsOpen U := (∀ n, IsOpen (mk n ⁻¹' U)) ∧ ∀ w ∈ U, ∀ v : ShortWord X,
    v.len < w.len → range v.letters ⊆ range w.letters → v ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := ⟨fun n ↦ (hU.1 n).inter (hV.1 n), fun w hw v hl hr ↦
    ⟨hU.2 w hw.1 v hl hr, hV.2 w hw.2 v hl hr⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n
    · rintro w ⟨U, hU, hw⟩ v hl hr
      exact ⟨U, hU, (hS U hU).2 w hw v hl hr⟩

/-- The trace on one level is open in the finite power. -/
theorem isOpen_level {U : Set (ShortWord X)} (hU : IsOpen U) (n : ℕ) :
    IsOpen (mk n ⁻¹' U) := hU.1 n

/-- All words on an open alphabet form an open set. -/
theorem isOpen_alphabet {V : Set X} (hV : IsOpen V) :
    IsOpen {w : ShortWord X | range w.letters ⊆ V} := by
  refine ⟨fun n ↦ ?_, fun _ hw _ _ hr ↦ hr.trans hw⟩
  change IsOpen {f : Fin n → X | range f ⊆ V}
  simp only [range_subset_iff, ofPred_forall]
  exact isOpen_iInter_of_finite fun i ↦ hV.preimage (continuous_apply i)

/-- An initial segment in the lengths is open. -/
theorem isOpen_lengths (n : ℕ) : IsOpen {w : ShortWord X | w.len ≤ n} := by
  refine ⟨fun m ↦ ?_, fun _ hw _ hl _ ↦ hl.le.trans hw⟩
  change IsOpen {f : Fin m → X | m ≤ n}
  by_cases h : m ≤ n <;> simp [h]

/-- Bounding the lengths preserves openness of the alphabet test. -/
theorem isOpen_bounded (n : ℕ) {V : Set X} (hV : IsOpen V) :
    IsOpen (bounded n V) := (isOpen_lengths n).inter (isOpen_alphabet hV)

theorem nil_mem {U : Set (ShortWord X)} (hU : IsOpen U) (hne : U.Nonempty) :
    nil ∈ U := by
  obtain ⟨⟨n, f⟩, hw⟩ := hne
  cases n with
  | zero =>
    rwa [show nil = mk 0 f from congrArg (mk 0) (Subsingleton.elim _ _)]
  | succ n =>
    refine hU.2 _ hw _ (Nat.zero_lt_succ n) ?_
    rintro _ ⟨i, rfl⟩
    exact Fin.elim0 i

/-- The empty word is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint (ShortWord X) := by
  refine ⟨nil, ?_⟩
  convert isOpen_lengths (X := X) 0 using 1
  ext ⟨n, f⟩
  cases n with
  | zero => exact iff_of_true (congrArg (mk 0) (Subsingleton.elim _ _)) (le_refl 0)
  | succ n => simp [nil]

/-- Every nonempty open set contains the same point. -/
theorem hyperconnected : PreirreducibleSpace (ShortWord X) := by
  refine (preirreducibleSpace_iff_open_dense _).mpr fun U ho hu ↦
    dense_iff_inter_open.mpr fun V hV hv ↦ ?_
  exact ⟨nil, nil_mem hV hv, nil_mem ho hu⟩

/-- The intersection of dense open sets contains the empty word. -/
theorem baire : BaireSpace (ShortWord X) :=
  ⟨fun _ ho hd ↦ dense_iff_inter_open.mpr fun _ hV hv ↦
    ⟨nil, nil_mem hV hv, mem_iInter.mpr fun n ↦ nil_mem (ho n) (hd n).nonempty⟩⟩

/-- Concatenation with an extra letter gives a point in both closures. -/
theorem ultraconnected [Nonempty X] : UltraconnectedSpace (ShortWord X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨fun w v ↦ ?_⟩
  let z := mk (w.len + v.len + 1) (Fin.append (Fin.append w.letters v.letters) (fun _ ↦ x))
  have hsub : range (Fin.append w.letters v.letters) ⊆ range z.letters := by
    rintro _ ⟨i, rfl⟩
    exact ⟨_, Fin.append_left (Fin.append w.letters v.letters) (fun _ : Fin 1 ↦ x) i⟩
  refine ⟨z, specializes_iff_mem_closure.mp (specializes_iff_forall_open.mpr fun U ho hz ↦
      ho.2 z hz w (Nat.lt_succ_of_le (Nat.le_add_right _ _)) (Subset.trans ?_ hsub)),
    specializes_iff_mem_closure.mp (specializes_iff_forall_open.mpr fun U ho hz ↦
      ho.2 z hz v (Nat.lt_succ_of_le (Nat.le_add_left _ _)) (Subset.trans ?_ hsub))⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, Fin.append_left _ _ i⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨_, Fin.append_right _ _ i⟩

end ShortWord

end TopologyByExample
