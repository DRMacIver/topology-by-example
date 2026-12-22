/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Contractible
import all TopologyByExample.Theorems.LabelCover
import Mathlib.Tactic.TypeStar
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# A covering by nonempty partial sequences of group labels

Prescribing a single label gives an open set disjoint from all its
nonidentity translates. In the contraction, a label moves one place to
the right before its old position becomes blank. This works even for a
sequence with just one label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.PartialLabels

/-- A partial sequence with at least one label. -/
@[ext] structure Total (G : Type*) where
  /-- A blank coordinate has value `none`. -/
  val : ℕ → Option G
  /-- At least one coordinate carries a label. -/
  nonblank : ∃ (n : ℕ) (a : G), val n = some a

variable {G : Type*}

/-- A single prescribed label. -/
def slice (n : ℕ) (a : G) : Set (Total G) := {x | x.val n = some a}

instance : TopologicalSpace (Total G) :=
  generateFrom {U | ∃ n a, U = slice n a}

theorem open_slice (n : ℕ) (a : G) : IsOpen (slice n a) :=
  isOpen_generateFrom_of_mem (g := {U | ∃ n a, U = slice n a}) ⟨n, a, rfl⟩

/-- It suffices to test the preimages of individual label conditions. -/
theorem continuous_of_slices {Y : Type*} [TopologicalSpace Y] {f : Y → Total G}
    (h : ∀ n a, IsOpen {y | (f y).val n = some a}) : Continuous f := by
  apply (continuous_generateFrom_iff (b := {U | ∃ n a, U = slice n a})).mpr
  rintro _ ⟨n, a, rfl⟩
  exact h n a

/-- The sequence with a single identity label at zero. -/
def first (G : Type*) [One G] : Total G where
  val
    | 0 => some 1
    | _ + 1 => none
  nonblank := ⟨0, 1, rfl⟩

instance [One G] : Nonempty (Total G) := ⟨first G⟩

variable [Group G]

instance : MulAction G (Total G) where
  smul g x := {
    val := fun n ↦ (x.val n).map (g * ·)
    nonblank := by
      obtain ⟨n, a, h⟩ := x.nonblank
      exact ⟨n, g * a, by simp [h]⟩ }
  one_smul x := by
    apply Total.ext
    funext n
    change (x.val n).map ((1 : G) * ·) = x.val n
    simp
  mul_smul g h x := by
    apply Total.ext
    funext n
    change (x.val n).map (g * h * ·) = ((x.val n).map (h * ·)).map (g * ·)
    cases x.val n <;> simp [mul_assoc]

theorem smul_val (g : G) (x : Total G) (n : ℕ) :
    (g • x).val n = (x.val n).map (g * ·) := rfl

/-- Partial sequences modulo a common left translation of their labels. -/
abbrev Space (G : Type*) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- Projection onto the orbit space. -/
def project : Total G → Space G := Quotient.mk _

/-- The translates of any slice are disjoint sheets. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    apply continuous_of_slices
    intro n a
    convert open_slice n (g⁻¹ * a) using 1
    ext x
    simp only [slice, mem_ofPred_eq, smul_val]
    cases x.val n <;> simp [eq_inv_mul_iff_mul_eq]
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨n, a, hx⟩ := x.nonblank
    refine ⟨slice n a, (open_slice n a).mem_nhds hx, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    change y.val n = some a at hy
    change (g • y).val n = some a at hg
    simpa [smul_val, hy] using hg

/-- A countable group gives countably many tests, and the orbit map is open. -/
theorem secondCountable [Countable G] : SecondCountableTopology (Space G) := by
  have : SecondCountableTopology (Total G) := by
    refine ⟨⟨{U | ∃ n a, U = slice n a}, ?_, rfl⟩⟩
    apply (countable_range fun i : ℕ × G ↦ slice i.1 i.2).mono
    rintro _ ⟨n, a, rfl⟩
    exact ⟨(n, a), rfl⟩
  exact (quotient_covering (G := G)).isOpenQuotientMap.secondCountableTopology

open LabelCover (cut cut_pos cut_lt_one)

private theorem cut_succ_lt (n : ℕ) : cut (n + 1) < cut n := by
  unfold cut
  apply one_div_lt_one_div_of_lt (by positivity)
  rw [Nat.cast_add, Nat.cast_one]
  linarith

/-- At a positive coordinate, take the preceding label up to time one. -/
private def replacement (z : I × Total G) : ℕ → Option G
  | 0 => some 1
  | n + 1 => if z.1.val < 1 then z.2.val n else none

private def entry (z : I × Total G) (n : ℕ) : Option G :=
  if z.1.val < cut n then z.2.val n
  else if cut n < z.1.val then replacement z n else none

private theorem entry_one (x : Total G) (n : ℕ) :
    entry (1, x) n = (first G).val n := by
  cases n <;> simp [entry, replacement, cut_lt_one, not_lt.mpr (cut_lt_one _).le, first]

private def move (z : I × Total G) : Total G where
  val := entry z
  nonblank := by
    obtain ⟨t, x⟩ := z
    rcases t.property.2.lt_or_eq with ht | ht
    · obtain ⟨n, a, hn⟩ := x.nonblank
      by_cases h : t.val < cut n
      · exact ⟨n, a, by simp [entry, h, hn]⟩
      have hs := (cut_succ_lt n).trans_le (le_of_not_gt h)
      exact ⟨n + 1, a, by simp [entry, not_lt.mpr hs.le, hs, replacement, ht, hn]⟩
    · have he : t = 1 := Subtype.ext ht
      subst t
      exact ⟨0, 1, entry_one x 0⟩

omit [Group G] in
private theorem continuous_time :
    Continuous (fun z : I × Total G ↦ z.1.val) :=
  continuous_subtypeVal.comp continuous_fst

private theorem open_replacement (n : ℕ) (a : G) :
    IsOpen {z : I × Total G | replacement z n = some a} := by
  cases n with
  | zero =>
    by_cases h : 1 = a <;> simp [replacement, h]
  | succ n =>
    convert (isOpen_lt continuous_time (continuous_const (y := (1 : ℝ)))).inter
      ((open_slice n a).preimage continuous_snd) using 1
    ext z
    simp [replacement, slice]

private theorem continuous_move : Continuous (move (G := G)) := by
  apply continuous_of_slices
  intro n a
  have hbefore := isOpen_lt (continuous_time (G := G)) (continuous_const (y := cut n))
  have hafter := isOpen_lt (continuous_const (y := cut n)) (continuous_time (G := G))
  convert (hbefore.inter ((open_slice n a).preimage continuous_snd)).union
    (hafter.inter (open_replacement n a)) using 1
  ext z
  rcases lt_trichotomy z.1.val (cut n) with h | h | h
  · simp [move, entry, slice, h, not_lt.mpr h.le]
  · simp [move, entry, slice, h]
  · simp [move, entry, slice, h, not_lt.mpr h.le]

/-- Giving the later coordinates earlier switch times lets each
nonblank label appear one place to its right before its original copy is erased. -/
theorem contractible : ContractibleSpace (Total G) := by
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨first G, ⟨{
    toFun := move
    continuous_toFun := continuous_move
    map_zero_left := ?_
    map_one_left := fun x ↦ Total.ext (funext (entry_one x))
  }⟩⟩
  intro x
  apply Total.ext
  funext n
  change entry (0, x) n = x.val n
  simp [entry, cut_pos]

end TopologyByExample.PartialLabels
