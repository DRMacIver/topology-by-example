/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Tactic.TypeStar
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# A contractible covering space of sequences of group labels

Coordinates can carry a label or be blank. Specifying a label at one
coordinate is an open condition. The left action of the group therefore
gives a quotient covering. Switching coordinates at times tending to
zero contracts the total space and every nonempty intersection of slices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.LabelCover

/-- A sequence with infinitely many blanks and infinitely many labels. -/
@[ext] structure Total (G : Type*) where
  /-- `none` denotes a blank and `some a` a label. -/
  val : ℕ → Option G
  /-- Infinitely many coordinates are blank. -/
  blanks : {n | val n = none}.Infinite
  /-- Infinitely many coordinates are labelled. -/
  labels : {n | val n ≠ none}.Infinite

variable {G : Type*}

/-- Every sequence contains a label. -/
theorem Total.nonblank (x : Total G) : ∃ (n : ℕ) (a : G), x.val n = some a := by
  obtain ⟨n, hn⟩ := x.labels.nonempty
  cases he : x.val n with
  | none => exact (hn he).elim
  | some a => exact ⟨n, a, he⟩

/-- The entries at a single coordinate distinguish the sheets of the covering. -/
def slice (n : ℕ) (a : G) : Set (Total G) := {x | x.val n = some a}

instance : TopologicalSpace (Total G) :=
  generateFrom {U | ∃ n a, U = slice n a}

theorem open_slice (n : ℕ) (a : G) : IsOpen (slice n a) :=
  isOpen_generateFrom_of_mem (g := {U | ∃ n a, U = slice n a}) ⟨n, a, rfl⟩

/-- To check continuity into the total space it suffices to test single labels. -/
theorem continuous_of_slices {Y : Type*} [TopologicalSpace Y] {f : Y → Total G}
    (h : ∀ n a, IsOpen {y | (f y).val n = some a}) : Continuous f := by
  apply (continuous_generateFrom_iff (b := {U | ∃ n a, U = slice n a})).mpr
  rintro _ ⟨n, a, rfl⟩
  exact h n a

/-- The sequence carrying the identity label at exactly the even coordinates. -/
def first (G : Type*) [One G] : Total G where
  val n := if n % 2 = 0 then some 1 else none
  blanks := by
    refine (infinite_range_of_injective (f := fun n : ℕ ↦ 2 * n + 1) ?_).mono ?_
    · intro i j h
      dsimp at h
      omega
    · rintro _ ⟨n, rfl⟩
      simp
  labels := by
    refine (infinite_range_of_injective (f := fun n : ℕ ↦ 2 * n) ?_).mono ?_
    · intro i j h
      dsimp at h
      omega
    · rintro _ ⟨n, rfl⟩
      simp

instance [One G] : Nonempty (Total G) := ⟨first G⟩

section Action

variable [Group G]

instance : MulAction G (Total G) where
  smul g x := {
    val := fun n ↦ (x.val n).map (g * ·)
    blanks := by simpa using x.blanks
    labels := by simpa using x.labels }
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

/-- The orbit space under simultaneous left multiplication of the labels. -/
abbrev Space (G : Type*) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- Projection from sequences to their orbits. -/
def project : Total G → Space G := Quotient.mk _

/-- A nonblank coordinate supplies a neighbourhood disjoint from all its
nonidentity translates. -/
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

end Action

private def cut (n : ℕ) : ℝ := 1 / ((n : ℝ) + 2)

private theorem cut_pos (n : ℕ) : 0 < cut n := by
  unfold cut
  positivity

private theorem cut_lt_one (n : ℕ) : cut n < 1 := by
  have : (1 : ℝ) < (n : ℝ) + 2 := by linarith [Nat.cast_nonneg (α := ℝ) n]
  simpa [cut] using one_div_lt_one_div_of_lt zero_lt_one this

private theorem eventually_cut_lt {t : ℝ} (ht : 0 < t) : ∀ᶠ n in atTop, cut n < t := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / t)
  filter_upwards [eventually_ge_atTop N] with n hn
  unfold cut
  apply (div_lt_comm₀ (by positivity) ht).mpr
  exact (hN.trans_le (Nat.cast_le.mpr hn)).trans (lt_add_of_pos_right _ zero_lt_two)

private theorem infinite_of_tail {u : ℕ → Option G}
    (h : ∃ y : Total G, ∀ᶠ n in atTop, u n = y.val n) (P : Option G → Prop)
    (hp : ∀ y : Total G, {n | P (y.val n)}.Infinite) : {n | P (u n)}.Infinite := by
  obtain ⟨y, hy⟩ := h
  rw [← Nat.cofinite_eq_atTop] at hy
  refine ((hp y).sdiff (mem_cofinite.mp hy)).mono ?_
  rintro n ⟨hn, he⟩
  have hne : u n = y.val n := not_not.mp he
  change P (u n)
  exact hne.symm ▸ (show P (y.val n) from hn)

section Contraction

variable {S : Set (Total G)} (x : Total G) (F : Set ℕ)

open Classical in
private def entry (z : I × S) (n : ℕ) : Option G :=
  if n ∈ F then x.val n else
    if z.1.val < cut n then z.2.val.val n else if cut n < z.1.val then x.val n else none

variable (hs : ∀ y, y ∈ S ↔ ∀ n ∈ F, y.val n = x.val n)

include hs in
private theorem entry_zero (y : S) (n : ℕ) : entry x F (0, y) n = y.val.val n := by
  by_cases h : n ∈ F
  · simp [entry, h, (hs y.val).mp y.property n h]
  · simp [entry, h, cut_pos]

private def move (z : I × S) : S := by
  have h : ∃ y : Total G, ∀ᶠ n in atTop, entry x F z n = y.val n := by
    rcases z with ⟨t, y⟩
    rcases t.property.1.eq_or_lt with ht | ht
    · have he : t = 0 := Subtype.ext ht.symm
      subst t
      exact ⟨y.val, Eventually.of_forall (entry_zero x F hs y)⟩
    · refine ⟨x, ?_⟩
      filter_upwards [eventually_cut_lt ht] with n hn
      simp [entry, hn, not_lt.mpr hn.le]
  refine ⟨⟨entry x F z, infinite_of_tail h (· = none) Total.blanks,
    infinite_of_tail h (· ≠ none) Total.labels⟩, (hs _).mpr ?_⟩
  intro n hn
  simp [entry, hn]

private theorem continuous_move : Continuous (move x F hs) := by
  apply Continuous.subtype_mk
  apply continuous_of_slices
  intro n a
  change IsOpen {z : I × S | entry x F z n = some a}
  have hx : IsOpen {_z : I × S | x.val n = some a} := by
    by_cases h : x.val n = some a <;> simp [h]
  by_cases hn : n ∈ F
  · simpa only [entry, hn, ↓reduceIte] using hx
  have ht : Continuous (fun z : I × S ↦ z.1.val) := continuous_subtypeVal.comp continuous_fst
  have hbefore := isOpen_lt ht (continuous_const (y := cut n))
  have hafter := isOpen_lt (continuous_const (y := cut n)) ht
  have ho := (open_slice n a).preimage (continuous_subtypeVal.comp
    (continuous_snd : Continuous (Prod.snd : I × S → S)))
  convert (hbefore.inter ho).union (hafter.inter hx) using 1
  ext z
  rcases lt_trichotomy z.1.val (cut n) with h | h | h
  · simp [entry, hn, slice, h, not_lt.mpr h.le]
  · simp [entry, hn, slice, h]
  · simp [entry, hn, slice, h, not_lt.mpr h.le]

include hs in
/-- Keeping the prescribed coordinates fixed gives a contraction to any
point satisfying the prescription. -/
theorem contractible_fixed : ContractibleSpace S := by
  have hx : x ∈ S := (hs x).mpr fun _ _ ↦ rfl
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨x, hx⟩, ⟨{
    toFun := move x F hs
    continuous_toFun := continuous_move x F hs
    map_zero_left := fun y ↦ Subtype.ext (Total.ext (funext (entry_zero x F hs y)))
    map_one_left := ?_
  }⟩⟩
  intro y
  refine Subtype.ext (Total.ext (funext fun n ↦ ?_))
  change entry x F (1, y) n = x.val n
  simp [entry, cut_lt_one, not_lt.mpr (cut_lt_one _).le]

end Contraction

/-- Every nonempty intersection of slices contracts, even if infinitely
many coordinates are prescribed. -/
theorem contractible_slices {S : Set (Set (Total G))}
    (hs : ∀ U ∈ S, ∃ n a, U = slice n a) (hx : (⋂₀ S).Nonempty) :
    ContractibleSpace ↥(⋂₀ S) := by
  obtain ⟨x, hx⟩ := hx
  apply contractible_fixed x {n | ∃ a, slice n a ∈ S}
  intro y
  constructor
  · rintro hy n ⟨a, ha⟩
    have h : y.val n = some a := hy _ ha
    exact h.trans (show x.val n = some a from hx _ ha).symm
  · intro hy U hu
    obtain ⟨n, a, rfl⟩ := hs U hu
    exact (hy n ⟨a, hu⟩).trans (hx _ hu)

/-- The whole space contracts by switching every coordinate in turn. -/
theorem contractible [Group G] : ContractibleSpace (Total G) := by
  apply (Homeomorph.Set.univ _).contractibleSpace_iff.mp
  exact contractible_fixed (first G) ∅ (by simp)

end TopologyByExample.LabelCover
