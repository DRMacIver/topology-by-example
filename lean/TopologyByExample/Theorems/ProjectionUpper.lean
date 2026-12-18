/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBounds
import TopologyByExample.Theorems.ProjectionCount
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin

/-!
# Counting the 32-property profiles allowed by the obstructions

Only 22 coordinates occur in the implications. Encode their values as the
bits of a natural number and evaluate the implications on all inputs at
once. The remaining ten coordinates contribute a factor of 1024.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Finset

namespace TopologyByExample.IndependentProjection

/-- The profile is realised by a topological space. -/
@[expose] def Occurs (p : Fin 32 → Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), ∀ i, p i = true ↔ property X i

namespace Upper

/-- The coordinates used in the clauses, in the order of the packed table. -/
@[expose] def active : Fin 22 → Fin 32 :=
  ![0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 12, 14, 15, 16, 17, 19, 20, 21, 23, 25, 26, 29]

private def free : Fin 10 → Fin 32 := ![10, 11, 13, 18, 22, 24, 27, 28, 30, 31]

/-- An implication between active coordinates. An absent conclusion denotes false. -/
structure Clause where
  /-- Columns which must all be true for the implication to apply. -/
  premises : List (Fin 22)
  /-- The required column, or no column when the premises are incompatible. -/
  conclusion : Option (Fin 22)
  deriving DecidableEq

/-- The coordinates of an implication, in the original numbering. -/
@[expose] def Clause.coordinates (c : Clause) : List (Fin 32) :=
  (c.premises ++ c.conclusion.toList).map active

/-- The conjunction of the premises implies the conclusion. -/
@[expose] def Clause.Allows (c : Clause) (p : Fin 32 → Prop) : Prop :=
  c.premises.foldr (fun i r ↦ p (active i) → r) (c.conclusion.elim False (p ∘ active))

/-- The implications in the order of the fields of `Restrictions`, using compressed indices. -/
@[expose] def clauses : List Clause :=
  [⟨[0, 12, 19], none⟩, ⟨[10, 14], some 18⟩, ⟨[14, 21], some 18⟩,
   ⟨[6, 9, 14], some 4⟩, ⟨[6, 14, 20], some 4⟩,
   ⟨[3, 8, 17], some 2⟩, ⟨[8, 15, 17], some 2⟩,
   ⟨[0, 6, 19], some 5⟩, ⟨[0, 6, 14], some 4⟩,
   ⟨[9, 12, 13, 19], none⟩, ⟨[12, 13, 19, 20], none⟩,
   ⟨[0, 4, 5, 19], some 9⟩, ⟨[0, 4, 6, 19], some 9⟩, ⟨[0, 6, 14, 19], some 9⟩,
   ⟨[0, 4, 13, 14, 16], some 11⟩, ⟨[0, 4, 7, 13, 16], some 11⟩,
   ⟨[0, 6, 13, 14, 16], some 11⟩, ⟨[1, 4, 7, 13, 16], some 11⟩,
   ⟨[4, 13, 14, 16, 20], some 11⟩, ⟨[4, 7, 13, 16, 20], some 11⟩,
   ⟨[4, 7, 9, 13, 16], some 11⟩, ⟨[4, 9, 13, 14, 16], some 11⟩,
   ⟨[6, 13, 14, 16, 20], some 11⟩, ⟨[6, 9, 13, 14, 16], some 11⟩,
   ⟨[1, 6, 7, 13, 14, 16], some 11⟩]

/-- Each coordinate occurs at most once in each clause, so length measures its width. -/
theorem coordinates_nodup : ∀ c ∈ clauses, c.coordinates.Nodup := by decide +kernel

/-- Retain only the implications on at most `w` coordinates. -/
@[expose] def through (w : ℕ) : List Clause :=
  clauses.filter fun c ↦ c.coordinates.length ≤ w

/-- Simultaneous satisfaction of the implications through width `w`. -/
@[expose] def AllowsThrough (w : ℕ) (p : Fin 32 → Prop) : Prop :=
  ∀ c ∈ through w, c.Allows p

/-- The entire list is present at width seven. -/
theorem through_seven : through 7 = clauses := by decide +kernel

/-- The signed clauses give exactly the hypotheses and conclusions of the
twenty-five topological restrictions. -/
theorem allowsThrough_seven (p : Fin 32 → Prop) : AllowsThrough 7 p ↔ Restrictions p := by
  rw [AllowsThrough, through_seven]
  simp only [clauses, List.forall_mem_cons]
  constructor
  · rintro ⟨a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p', q, r, s, t, u, v, w, x, y, -⟩
    exact ⟨a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p', q, r, s, t, u, v, w, x, y⟩
  · intro h
    exact ⟨h.smallExtent, h.eulerOrbits, h.homologyOrbits, h.shrinkingRetracts,
      h.completelyNormalRetracts, h.localPaths, h.localContractions, h.metaLindelof,
      h.collectionwiseRetracts, h.shrinkingExtent, h.completelyNormalExtent,
      h.metaShrinking, h.kernelShrinking, h.orbitShrinking, h.collectionwiseOrbits,
      h.collectionwiseRadial, h.collectionwiseDOrbits, h.dimensionalRadial,
      h.completelyNormalOrbits, h.completelyNormalRadial, h.shrinkingRadial,
      h.shrinkingOrbits, h.completelyNormalDOrbits, h.shrinkingDOrbits, h.dimensionalDRadial,
      List.forall_mem_nil _⟩

/-- Raising the width bound only removes profiles. -/
theorem AllowsThrough.mono {u v : ℕ} {p : Fin 32 → Prop} (h : AllowsThrough v p)
    (huv : u ≤ v) : AllowsThrough u p := by
  intro c hc
  obtain ⟨hs, hw⟩ := List.mem_filter.mp hc
  exact h c (List.mem_filter.mpr ⟨hs, decide_eq_true ((of_decide_eq_true hw).trans huv)⟩)

private def col (i : Fin 22) := Table.column 22 i.val

private def implies (a b : ℕ) := (Table.full 22 ^^^ a) ||| b

private def clauseTable (c : Clause) : ℕ :=
  c.premises.foldr (fun i r ↦ implies (col i) r) (c.conclusion.elim 0 col)

private def table (cs : List Clause) : ℕ :=
  cs.foldr (fun c n ↦ clauseTable c &&& n) (Table.full 22)

private def code (p : Fin 32 → Bool) : ℕ :=
  (BitVec.ofBoolListLE (List.ofFn (p ∘ active))).toNat

private theorem code_lt (p : Fin 32 → Bool) : code p < 2 ^ 22 := by
  simpa only [code, List.length_ofFn] using (BitVec.ofBoolListLE (List.ofFn (p ∘ active))).isLt

private theorem bit_code (p : Fin 32 → Bool) (i : Fin 22) :
    (code p).testBit i.val = p (active i) := by
  change (BitVec.ofBoolListLE (List.ofFn (p ∘ active))).getLsbD i.val = _
  rw [BitVec.getLsbD_ofBoolListLE, List.getD_eq_getElem?_getD, List.getElem?_ofFn,
    dite_eq_left i.isLt]
  rfl

private theorem encode_injective :
    Function.Injective (fun p : Fin 32 → Bool ↦ (code p, p ∘ free)) := by
  have cover : ∀ i, (∃ j, active j = i) ∨ (∃ j, free j = i) := by decide +kernel
  intro p q h
  have h₁ : code p = code q := congrArg Prod.fst h
  have h₂ : p ∘ free = q ∘ free := congrArg Prod.snd h
  funext i
  rcases cover i with ⟨j, rfl⟩ | ⟨j, rfl⟩
  · rw [← bit_code p j, ← bit_code q j, h₁]
  · exact congrFun h₂ j

private theorem decode (j : ℕ) (hj : j < 2 ^ 22) (q : Fin 10 → Bool) :
    ∃ p : Fin 32 → Bool, (code p, p ∘ free) = (j, q) := by
  let f (p : Fin 32 → Bool) := ((⟨code p, code_lt p⟩ : Fin (2 ^ 22)), p ∘ free)
  have bij : Function.Bijective f := by
    rw [Fintype.bijective_iff_injective_and_card]
    refine ⟨fun p r h ↦ encode_injective ?_, ?_⟩
    · exact congrArg (fun a ↦ (a.1.val, a.2)) h
    · simp
  obtain ⟨p, hp⟩ := bij.2 (⟨j, hj⟩, q)
  exact ⟨p, congrArg (fun a ↦ (a.1.val, a.2)) hp⟩

private theorem bit_col (p : Fin 32 → Bool) (i : Fin 22) :
    (col i).testBit (code p) = true ↔ p (active i) = true := by
  rw [col, Table.bit_column i.isLt, bit_code, and_iff_right (code_lt p)]

private theorem bit_implies {j : ℕ} (hj : j < 2 ^ 22) (a b : ℕ) :
    (implies a b).testBit j = true ↔ (a.testBit j = true → b.testBit j = true) := by
  rw [implies, Nat.testBit_or, Nat.testBit_xor, Table.bit_full, decide_eq_true hj]
  cases a.testBit j <;> simp

private theorem bit_clauseTable (p : Fin 32 → Bool) (c : Clause) :
    (clauseTable c).testBit (code p) = true ↔ c.Allows (fun i ↦ p i = true) := by
  rcases c with ⟨l, r⟩
  simp only [clauseTable, Clause.Allows]
  induction l with
  | nil => cases r <;> simp [Option.elim, bit_col]
  | cons i l ih => simp only [List.foldr_cons, bit_implies (code_lt p), bit_col p, ih]

private theorem bit_table (p : Fin 32 → Bool) (cs : List Clause) :
    (table cs).testBit (code p) = true ↔ ∀ c ∈ cs, c.Allows (fun i ↦ p i = true) := by
  induction cs with
  | nil =>
    refine ⟨fun _ ↦ List.forall_mem_nil _, fun _ ↦ ?_⟩
    exact (Table.bit_full 22 _).trans (decide_eq_true (code_lt p))
  | cons c cs ih =>
    change (clauseTable c &&& table cs).testBit (code p) = true ↔ _
    rw [Nat.testBit_and, Bool.and_eq_true, bit_clauseTable, ih, List.forall_mem_cons]

open Classical in
/-- The number of profiles left by the clauses up to the given width. -/
@[expose] noncomputable def survivors (w : ℕ) : ℕ :=
  #{p : Fin 32 → Bool | AllowsThrough w (fun i ↦ p i = true)}

set_option maxRecDepth 4096 in
open Classical in
private theorem count_rows (w : ℕ) (rows : Finset ℕ)
    (hr : ∀ j, j ∈ rows ↔ j < 2 ^ 22 ∧ (table (through w)).testBit j = true) :
    survivors w = #rows * 1024 := by
  suffices survivors w = #(rows ×ˢ (univ : Finset (Fin 10 → Bool))) by simpa using this
  unfold survivors
  refine card_bij (fun p _ ↦ (code p, p ∘ free)) ?_ (fun _ _ _ _ h ↦ encode_injective h) ?_
  · intro p hp
    exact mem_product.mpr ⟨(hr _).mpr ⟨code_lt p,
      (bit_table p (through w)).mpr (mem_filter.mp hp).2⟩, mem_univ _⟩
  · rintro ⟨j, q⟩ hj
    obtain ⟨hlt, hbit⟩ := (hr j).mp (mem_product.mp hj).1
    obtain ⟨p, hp⟩ := decode j hlt q
    refine ⟨p, mem_filter.mpr ⟨mem_univ _, (bit_table p (through w)).mp ?_⟩, hp⟩
    rw [show code p = j from congrArg Prod.fst hp]
    exact hbit

private theorem survivors_eq (w : ℕ) :
    survivors w = Table.count 17 (table (through w)) * 1024 := by
  rw [Table.count_eq (by decide)]
  apply count_rows
  intro j
  simp only [mem_filter, mem_range, show 32 * 2 ^ 17 = 2 ^ 22 by decide]

set_option maxRecDepth 4096 in
/-- Cumulative numbers of clauses and surviving assignments for widths two to seven. -/
theorem width_counts :
    ((through 2).length = 0 ∧ survivors 2 = 4294967296) ∧
    ((through 3).length = 3 ∧ survivors 3 = 3053453312) ∧
    ((through 4).length = 11 ∧ survivors 4 = 2325315584) ∧
    ((through 5).length = 14 ∧ survivors 5 = 2275901440) ∧
    ((through 6).length = 24 ∧ survivors 6 = 2188476416) ∧
    ((through 7).length = 25 ∧ survivors 7 = 2187288576) := by
  simp only [survivors_eq]
  decide +kernel

/-- How many profiles violate at least one clause of width at most `w`. -/
@[expose] noncomputable def excluded (w : ℕ) : ℕ := 2 ^ 32 - survivors w

open Classical in
/-- The excluded profiles are exactly the complement of the survivors. -/
theorem excluded_eq (w : ℕ) :
    excluded w = #{p : Fin 32 → Bool | ¬ AllowsThrough w (fun i ↦ p i = true)} := by
  have h := card_filter_add_card_filter_not (s := univ)
    (fun p : Fin 32 → Bool ↦ AllowsThrough w (fun i ↦ p i = true))
  rw [card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at h
  rw [excluded, survivors, ← h, Nat.add_sub_cancel_left]

/-- The first eleven clauses account for strictly between 93.445% and 93.455%
of the exclusions from all twenty-five, rounding to 93.45%. -/
theorem short_exclusion_share :
    93445 * excluded 7 < 100000 * excluded 4 ∧
    100000 * excluded 4 < 93455 * excluded 7 := by
  obtain ⟨_, _, ⟨_, h₄⟩, _, _, _, h₇⟩ := width_counts
  rw [excluded, excluded, h₄, h₇]
  decide

end Upper

open Upper

open Classical in
/-- Exactly this many Boolean profiles satisfy the twenty-five implications. -/
theorem card_restricted :
    #{p : Fin 32 → Bool | Restrictions (fun i ↦ p i = true)} = 2187288576 := by
  rw [show Restrictions = AllowsThrough 7 from
    funext fun p ↦ propext (allowsThrough_seven p).symm]
  exact width_counts.2.2.2.2.2.2

set_option maxRecDepth 4096 in
open Classical in
/-- Every realised profile satisfies the restrictions, giving a numerical upper
bound without any hypothesis on the value of the continuum. -/
theorem card_occurs_le : #{p : Fin 32 → Bool | Occurs p} ≤ 2187288576 := by
  rw [← card_restricted]
  apply card_le_card
  intro p hp
  obtain ⟨_, X, t, h⟩ := mem_filter.mp hp
  refine mem_filter.mpr ⟨mem_univ _, ?_⟩
  rw [show (fun i ↦ p i = true) = property X from funext fun i ↦ propext (h i)]
  exact restrictions X

end TopologyByExample.IndependentProjection
