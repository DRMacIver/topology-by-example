/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Tactic.LinearCombination
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.Topology.MetricSpace.Pseudo.Constructions
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Tactic.Positivity.Finset
import Mathlib.Topology.Algebra.Ring.Real

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.CantorOrbit`

Consolidated from 9 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CantorOrbit/Base.lean
section _Consolidated_001

/-!
# Products of spheres with antipodal actions

Use the boundary of the cross-polytope as a sphere. The dimension of the sphere
at index `j` is the number of subsets of the preceding indices.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

/-- The boundary of the cross-polytope of dimension `d + 1`. -/
abbrev Sphere (d : ℕ) := {v : Fin (d + 1) → ℝ // ∑ i, |v i| = 1}

/-- Antipodal reflection. -/
def antipode {d : ℕ} (x : Sphere d) : Sphere d :=
  ⟨-x.val, by simp only [Pi.neg_apply, abs_neg, x.property]⟩

/-- The first `n` sphere factors. -/
abbrev Block (n : ℕ) := (j : Fin n) → Sphere (2 ^ j.val)

/-- Change the sign of one block coordinate. -/
def flip {n : ℕ} (j : Fin n) (x : Block n) : Block n :=
  fun i ↦ if i = j then antipode (x i) else x i

/-- A simultaneous sign change. -/
def turn {n : ℕ} (e : Fin n → Bool) (x : Block n) : Block n :=
  fun i ↦ if e i then antipode (x i) else x i

/-- Every continuous scalar function is constant on some orbit in each finite block. -/
def FiniteOrbitProperty : Prop :=
  ∀ n : ℕ, ∀ u : Block n → ℝ, Continuous u →
    ∃ x : Block n, ∀ e : Fin n → Bool, u (turn e x) = u x

/-- Reflection is an involution. -/
@[simp]
theorem antipode_antipode {d : ℕ} (x : Sphere d) : antipode (antipode x) = x := by
  apply Subtype.ext
  exact neg_neg x.val

/-- The positive vertex on axis `i`. -/
def pole {d : ℕ} (i : Fin (d + 1)) : Sphere d :=
  ⟨fun j ↦ if i = j then 1 else 0, by simp [apply_ite abs]⟩

instance (d : ℕ) : Inhabited (Sphere d) := ⟨pole 0⟩

instance (d : ℕ) : CompactSpace (Sphere d) := by
  change CompactSpace ↥{v : Fin (d + 1) → ℝ | ∑ i, |v i| = 1}
  apply isCompact_iff_compactSpace.mp
  refine (isCompact_Icc (a := fun _ : Fin (d + 1) ↦ (-1 : ℝ)) (b := fun _ ↦ 1)).of_isClosed_subset
    (isClosed_eq (by fun_prop) continuous_const) ?_
  intro v hv
  have h (i : Fin (d + 1)) : |v i| ≤ 1 := by
    calc
      _ ≤ ∑ j, |v j| := Finset.single_le_sum (f := fun j ↦ |v j|)
        (fun _ _ ↦ abs_nonneg _) (Finset.mem_univ i)
      _ = 1 := hv
  exact ⟨fun i ↦ (abs_le.mp (h i)).1, fun i ↦ (abs_le.mp (h i)).2⟩

/-- Nontrivial characters of the sign group, indexed by their supports. -/
abbrev Supports (n : ℕ) := {s : Finset (Fin n) // s.Nonempty}

/-- The simultaneous zero assertion for one function per nontrivial character. -/
def CommonZero : Prop :=
  ∀ n : ℕ, ∀ g : Supports n → Block n → ℝ, (∀ s, Continuous (g s)) →
    (∀ s j x, g s (flip j x) = if j ∈ s.val then -g s x else g s x) →
    ∃ x, ∀ s, g s x = 0

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_001

-- Source: CantorOrbit/Chain.lean
section _Consolidated_002

/-!
# Ordered simplices and mod-two cochains

We keep the order of the vertices. Repetitions of a simplex in a chain cancel in pairs
when evaluated on a cochain.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {α : Type}

/-- Delete one vertex in all possible ways. -/
def faces : List α → List (List α)
  | [] => []
  | x :: l => l :: (faces l).map (List.cons x)

/-- Pair an ordered chain with a cochain, modulo two. -/
def pair (c : List (List α)) (h : List α → ZMod 2) : ZMod 2 := (c.map h).sum

/-- The coboundary, including the augmentation in degree zero. -/
def cob (h : List α → ZMod 2) (l : List α) : ZMod 2 := pair (faces l) h

/-- Pairing is additive in the cochain. -/
theorem pair_plus (c : List (List α)) (h g : List α → ZMod 2) :
    pair c (fun l ↦ h l + g l) = pair c h + pair c g := List.sum_map_add

/-- Concatenation adds the values of chains. -/
theorem pair_append (c d : List (List α)) (h : List α → ZMod 2) :
    pair (c ++ d) h = pair c h + pair d h := by simp only [pair, List.map_append, List.sum_append]

/-- Evaluate a concatenated family of chains one member at a time. -/
theorem pair_flat {β : Type} (c : List β) (g : β → List (List α)) (h : List α → ZMod 2) :
    pair (c.flatMap g) h = (c.map (fun l ↦ pair (g l) h)).sum := by
  induction c with
  | nil => rfl
  | cons a c ih => simp only [List.flatMap_cons, pair_append, ih, List.map_cons, List.sum_cons]

/-- A map of simplices can be applied before evaluating a cochain. -/
theorem pair_map {β : Type} (c : List (List β)) (f : List β → List α)
    (h : List α → ZMod 2) : pair (c.map f) h = pair c (fun l ↦ h (f l)) := by
  simp only [pair, List.map_map, Function.comp_def]

/-- Split the boundary according to whether the first vertex was deleted. -/
theorem cob_head (h : List α → ZMod 2) (x : α) (l : List α) :
    cob h (x :: l) = h l + cob (fun t ↦ h (x :: t)) l := by
  simp only [cob, pair, faces, List.map_cons, List.map_map, Function.comp_def, List.sum_cons]

/-- The coboundary operator is additive. -/
theorem cob_plus (h g : List α → ZMod 2) (l : List α) :
    cob (fun t ↦ h t + g t) l = cob h l + cob g l := pair_plus _ _ _

/-- Coboundaries commute with pullback along a vertex map. -/
theorem cob_map (h : List α → ZMod 2) (f : α → α) (l : List α) :
    cob h (l.map f) = cob (fun t ↦ h (t.map f)) l := by
  induction l generalizing h with
  | nil => rfl
  | cons x l ih => rw [List.map_cons, cob_head, cob_head, ih]; rfl

/-- Number of axes traversed in each sphere factor. -/
abbrev Degree (n : ℕ) := Fin n → ℕ

/-- Lower one entry of a multi-index by one. -/
def dec {n : ℕ} (I : Degree n) (j : Fin n) : Degree n :=
  fun i ↦ if i = j then I i - 1 else I i

/-- A family of chains with the product-of-hemispheres boundary formula. -/
structure ChainSystem (n : ℕ) where
  /-- The ordered simplices assigned to each multi-index. -/
  chain : Degree n → List (List (Block n))
  /-- The zero-dimensional chain consists of one vertex. -/
  base : ∃ x, chain 0 = [[x]]
  /-- Pairing a coboundary with a positive-dimensional cell gives a sum over
  the two hemispheres in each active factor. -/
  boundary : ∀ I : Degree n, (∀ j, I j ≤ 2 ^ j.val) → I ≠ 0 →
    ∀ h : List (Block n) → ZMod 2,
      pair (chain I) (cob h) = ∑ j : Fin n,
        if 0 < I j then pair (chain (dec I j)) h +
          pair (chain (dec I j)) (fun l ↦ h (l.map (flip j))) else 0

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_002

-- Source: CantorOrbit/Fourier.lean
section _Consolidated_003

/-!
# Walsh coefficients of a finite antipodal orbit

Each nonconstant Walsh coefficient changes sign in the coordinates of its support.
If these coefficients have a common zero, Walsh inversion shows that the original function
is constant on the corresponding finite orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

private def sign : Bool → ℝ
  | false => 1
  | true => -1

private def character {n : ℕ} (s : Finset (Fin n)) (e : Fin n → Bool) : ℝ :=
  ∏ j ∈ s, sign (e j)

private def switchBit {n : ℕ} (j : Fin n) (e : Fin n → Bool) : Fin n → Bool :=
  Function.update e j (!e j)

private theorem switchBit_involutive {n : ℕ} (j : Fin n) :
    Function.Involutive (switchBit j) := by
  intro e
  funext i
  by_cases hi : i = j
  · subst i
    simp only [switchBit, Function.update_self, Bool.not_not]
  · simp only [switchBit, Function.update_self, Bool.not_not, Function.update_of_ne hi]

private theorem turn_switchBit_flip {n : ℕ} (j : Fin n) (e : Fin n → Bool) (x : Block n) :
    turn (switchBit j e) (flip j x) = turn e x := by
  funext i
  by_cases hi : i = j
  · subst i
    cases he : e j <;> simp [turn, switchBit, flip, he, antipode_antipode]
  · simp only [turn, switchBit, ne_eq, hi, not_false_eq_true, Function.update_of_ne, flip,
      ↓reduceIte]

private theorem character_switchBit {n : ℕ} (s : Finset (Fin n)) (j : Fin n)
    (e : Fin n → Bool) :
    character s (switchBit j e) = (if j ∈ s then -1 else 1) * character s e := by
  by_cases h : j ∈ s
  · have hfactor (v : Fin n → Bool) :
        character s v = sign (v j) * character (s.erase j) v :=
      (Finset.mul_prod_erase s (fun i ↦ sign (v i)) h).symm
    have hrest : character (s.erase j) (switchBit j e) = character (s.erase j) e := by
      apply Finset.prod_congr rfl
      intro i hi
      simp only [switchBit, Function.update_of_ne (Finset.ne_of_mem_erase hi)]
    rw [hfactor (switchBit j e), hfactor e, hrest]
    cases he : e j <;> simp [switchBit, sign, h, he]
  · rw [ite_eq_right h, one_mul]
    apply Finset.prod_congr rfl
    intro i hi
    have hij : i ≠ j := fun hij ↦ h (hij ▸ hi)
    simp only [switchBit, Function.update_of_ne hij]

private theorem continuous_turn' {n : ℕ} (e : Fin n → Bool) : Continuous (turn e) := by
  have ha (d : ℕ) : Continuous (antipode : Sphere d → Sphere d) :=
    (continuous_neg.comp continuous_subtypeVal).subtype_mk _
  apply continuous_pi
  intro i
  cases he : e i
  · simpa [turn, he] using (continuous_apply i : Continuous fun x : Block n ↦ x i)
  · simpa [turn, he, Function.comp_def] using
      (ha _).comp (continuous_apply i : Continuous fun x : Block n ↦ x i)

private def walsh {n : ℕ} (u : Block n → ℝ) (s : Finset (Fin n)) (x : Block n) : ℝ :=
  ∑ e : Fin n → Bool, character s e * u (turn e x)

private theorem continuous_walsh {n : ℕ} {u : Block n → ℝ} (hu : Continuous u)
    (s : Finset (Fin n)) : Continuous (walsh u s) :=
  continuous_finsetSum _ fun e _ ↦ continuous_const.mul (hu.comp (continuous_turn' e))

private theorem walsh_flip {n : ℕ} (u : Block n → ℝ) (s : Finset (Fin n)) (j : Fin n)
    (x : Block n) :
    walsh u s (flip j x) = if j ∈ s then -walsh u s x else walsh u s x := by
  unfold walsh
  calc
    _ = ∑ e : Fin n → Bool,
        character s (switchBit j e) * u (turn (switchBit j e) (flip j x)) :=
      ((switchBit_involutive j).bijective.sum_comp
        (fun e ↦ character s e * u (turn e (flip j x)))).symm
    _ = ∑ e : Fin n → Bool, (if j ∈ s then -1 else 1) * (character s e * u (turn e x)) := by
      apply Finset.sum_congr rfl
      intro e _
      rw [turn_switchBit_flip, character_switchBit, mul_assoc]
    _ = _ := by
      rw [← Finset.mul_sum]
      split <;> simp_all

private theorem character_mul {n : ℕ} (s : Finset (Fin n)) (e t : Fin n → Bool) :
    character s e * character s t = character s (fun j ↦ e j ^^ t j) := by
  unfold character
  rw [← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro j _
  cases he : e j <;> cases ht : t j <;> simp [sign, he, ht]

private theorem orthogonality {n : ℕ} (e t : Fin n → Bool) :
    (∑ s : Finset (Fin n), character s e * character s t) =
      if e = t then (2 : ℝ) ^ n else 0 := by
  classical
  have hpow : (Finset.univ : Finset (Fin n)).powerset = Finset.univ := by ext; simp only [
      Finset.powerset_univ, Finset.mem_univ]
  simp_rw [character_mul]
  have hexpand := (Finset.prod_one_add (f := fun j : Fin n ↦ sign (e j ^^ t j)) Finset.univ)
  rw [hpow] at hexpand
  change (∑ s : Finset (Fin n), ∏ j ∈ s, sign (e j ^^ t j)) = _
  rw [← hexpand]
  by_cases he : e = t
  · subst t
    norm_num [sign]
  · rw [ite_eq_right he]
    obtain ⟨j, hj⟩ : ∃ j, e j ≠ t j := by
      by_contra! hn
      exact he (funext hn)
    apply Finset.prod_eq_zero (Finset.mem_univ j)
    cases hep : e j <;> cases htp : t j <;> simp_all [sign]

private theorem walsh_inversion {n : ℕ} (u : Block n → ℝ) (x : Block n) (e : Fin n → Bool) :
    (∑ s : Finset (Fin n), character s e * walsh u s x) = (2 : ℝ) ^ n * u (turn e x) := by
  calc
    _ = ∑ s : Finset (Fin n), ∑ t : Fin n → Bool,
        (character s e * character s t) * u (turn t x) := by
      simp only [walsh, Finset.mul_sum, mul_assoc]
    _ = ∑ t : Fin n → Bool, (∑ s : Finset (Fin n), character s e * character s t) *
        u (turn t x) := by
      rw [Finset.sum_comm]
      simp only [Finset.sum_mul]
    _ = _ := by
      simp_rw [orthogonality]
      rw [Finset.sum_eq_single e]
      · simp only [↓reduceIte]
      · intro t _ ht
        simp only [ht.symm, ↓reduceIte, zero_mul]
      · simp only [Finset.mem_univ, not_true_eq_false, ↓reduceIte, mul_eq_zero, pow_eq_zero_iff',
          OfNat.ofNat_ne_zero, ne_eq, false_and, false_or, IsEmpty.forall_iff]

/-- A simultaneous zero of the nontrivial coefficients gives a monochromatic orbit. -/
theorem finite_of_zero (h : CommonZero) : FiniteOrbitProperty := by
  intro n u hu
  obtain ⟨x, hx⟩ := h n (fun s ↦ walsh u s.val)
    (fun s ↦ continuous_walsh hu s.val) (fun s ↦ walsh_flip u s.val)
  have hconstant (e : Fin n → Bool) : (2 : ℝ) ^ n * u (turn e x) = walsh u ∅ x := by
    rw [← walsh_inversion u x e, Finset.sum_eq_single ∅]
    · simp only [character, Finset.prod_empty, one_mul]
    · intro s _ hs
      rw [show walsh u s x = 0 from hx ⟨s, Finset.ne_empty_iff_nonempty.mp hs⟩, mul_zero]
    · simp only [Finset.mem_univ, not_true_eq_false, mul_eq_zero, IsEmpty.forall_iff]
  have hid : turn (fun _ : Fin n ↦ false) x = x := by funext j; simp only [turn,
      Bool.false_eq_true, ↓reduceIte]
  have hn : (2 : ℝ) ^ n ≠ 0 := pow_ne_zero n (by norm_num)
  refine ⟨x, fun e ↦ mul_left_cancel₀ hn ?_⟩
  simpa only [hid] using (hconstant e).trans (hconstant (fun _ ↦ false)).symm

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_003

-- Source: CantorOrbit/Euler.lean
section _Consolidated_004

/-!
# A parity argument on products of hemispheres

A colouring for each character changes by that character under reflection.
Its coboundary is invariant. We multiply these coboundaries in order of increasing
largest support index and evaluate the product on the chain of top hemispheres.
At each step the boundary formula leaves just one term, the reflection in the
largest index of the first remaining character. The final value is one, so some
simplex has both colours for every character.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {α : Type} {n : ℕ}

private theorem twice_zero (a : ZMod 2) : a + a = 0 := by revert a; decide

private theorem pair_scale (c : List (List α)) (a : ZMod 2) (f : List α → ZMod 2) :
    pair c (fun l ↦ a * f l) = a * pair c f := by
  induction c with
  | nil => simp only [pair, List.map_nil, List.sum_nil, mul_zero]
  | cons l c ih =>
    simp only [pair, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, mul_add]

private theorem cob_cob (l : List α) (f : List α → ZMod 2) : cob (cob f) l = 0 := by
  induction l generalizing f with
  | nil => simp only [cob, pair, faces, List.map_nil, List.sum_nil]
  | cons x l ih =>
    rw [cob_head]
    simp_rw [cob_head f x]
    change cob f l + pair (faces l) (fun k ↦ f k + cob (fun a ↦ f (x :: a)) k) = 0
    rw [pair_plus]
    change cob f l + (cob f l + cob (cob (fun a ↦ f (x :: a))) l) = 0
    rw [ih, add_zero, twice_zero]

private def front (a : α → ZMod 2) (g : List α → ZMod 2) : List α → ZMod 2
  | [] => 0
  | x :: l => a x * g (x :: l)

private theorem cob_front (a : α → ZMod 2) (g : List α → ZMod 2)
    (hg : ∀ l, cob g l = 0) (x : α) (l : List α) :
    cob (front a g) (x :: l) = front a g l + a x * g l := by
  have h := hg (x :: l)
  rw [cob_head] at h
  have he : cob (fun k ↦ g (x :: k)) l = g l := by
    simpa only [← add_assoc, twice_zero, zero_add, add_zero] using
      congrArg (fun z ↦ g l + z) h
  rw [cob_head]
  change front a g l + pair (faces l) (fun k ↦ a x * g (x :: k)) = _
  rw [pair_scale]
  change front a g l + a x * cob (fun k ↦ g (x :: k)) l = _
  rw [he]

private def unitCochain (l : List α) : ZMod 2 :=
  cob (fun k ↦ if k.isEmpty then 1 else 0) l

private theorem unitCochain_cons (x : α) (l : List α) :
    unitCochain (x :: l) = if l.isEmpty then 1 else 0 := by
  rw [unitCochain, cob_head]
  simp only [List.isEmpty_iff, cob, pair, List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte,
      List.map_const', List.sum_replicate, nsmul_zero, add_zero]

private def peak (s : Supports n) : Fin n := s.val.max' s.property

private def multiplicity (S : Finset (Supports n)) (j : Fin n) : ℕ :=
  (S.filter (fun s ↦ peak s = j)).card

private theorem peak_mem (s : Supports n) : peak s ∈ s.val :=
  Finset.max'_mem _ _

private theorem multiplicity_univ (j : Fin n) :
    multiplicity Finset.univ j = 2 ^ j.val := by
  suffices multiplicity Finset.univ j = (Finset.Iio j).powerset.card by simpa only [
      Finset.card_powerset, Fin.card_Iio] using this
  unfold multiplicity
  apply Finset.card_bij (fun s _ ↦ s.val.erase j)
  · intro s hs
    have he := (Finset.mem_filter.mp hs).2
    apply Finset.mem_powerset.mpr
    intro i hi
    obtain ⟨hne, hmem⟩ := Finset.mem_erase.mp hi
    exact Finset.mem_Iio.mpr (lt_of_le_of_ne
      ((show i ≤ peak s from Finset.le_max' _ i hmem).trans_eq he) hne)
  · intro s hs t ht hst
    have hsj : j ∈ s.val := (Finset.mem_filter.mp hs).2 ▸ peak_mem s
    have htj : j ∈ t.val := (Finset.mem_filter.mp ht).2 ▸ peak_mem t
    apply Subtype.ext
    simpa only [Finset.insert_erase hsj, Finset.insert_erase htj] using
      congrArg (insert j) hst
  · intro t ht
    have hlt : ∀ i ∈ t, i < j :=
      fun _ hi ↦ Finset.mem_Iio.mp (Finset.mem_powerset.mp ht hi)
    let s : Supports n := ⟨insert j t, Finset.insert_nonempty j t⟩
    refine ⟨s, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, ?_⟩
    · apply le_antisymm
      · apply Finset.max'_le
        intro i hi
        rcases Finset.mem_insert.mp hi with rfl | h
        · exact le_rfl
        · exact (hlt i h).le
      · exact Finset.le_max' _ j (Finset.mem_insert_self _ _)
    · exact Finset.erase_insert (fun hj ↦ (hlt j hj).false)

private theorem multiplicity_erase (S : Finset (Supports n)) (s : Supports n) (hs : s ∈ S) :
    multiplicity (S.erase s) = dec (multiplicity S) (peak s) := by
  funext j
  unfold multiplicity dec
  rw [Finset.filter_erase]
  by_cases h : j = peak s
  · rw [ite_eq_left h, Finset.card_erase_of_mem (Finset.mem_filter.mpr ⟨hs, h.symm⟩)]
  · rw [ite_eq_right h, Finset.erase_eq_of_notMem (by simp [Ne.symm h])]

private theorem multiplicity_le (S : Finset (Supports n)) (j : Fin n) :
    multiplicity S j ≤ 2 ^ j.val := by
  rw [← multiplicity_univ]
  exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.subset_univ S))

variable (b : Supports n → Block n → ZMod 2)

/-- The cochain for a set of characters is invariant, is a cocycle and vanishes
whenever one of these characters has constant colour on the simplex. -/
private structure ColourCocycle (S : Finset (Supports n)) (g : List (Block n) → ZMod 2) : Prop where
  closed : ∀ l, cob g l = 0
  empty : g [] = 0
  fixed : ∀ j l, g (l.map (flip j)) = g l
  vanishes : ∀ s ∈ S, ∀ l, (∀ x ∈ l, ∀ y ∈ l, b s x = b s y) → g l = 0

private theorem unit_colourCocycle : ColourCocycle b ∅ unitCochain := by
  refine ⟨fun l ↦ cob_cob l _, by simp [unitCochain, cob, faces, pair], ?_, by simp⟩
  intro j l
  cases l with
  | nil => rfl
  | cons x l => simp only [List.map_cons, unitCochain_cons, List.isEmpty_map, List.isEmpty_iff]

variable (hb : ∀ s j x, b s (flip j x) = b s x + if j ∈ s.val then 1 else 0)

include hb in
private theorem front_flip {S : Finset (Supports n)} {g : List (Block n) → ZMod 2}
    (hg : ColourCocycle b S g) (s : Supports n) (j : Fin n) (l : List (Block n)) :
    front (b s) g (l.map (flip j)) =
      front (b s) g l + (if j ∈ s.val then 1 else 0) * g l := by
  cases l with
  | nil => simp only [front, List.map_nil, hg.empty, mul_zero, add_zero]
  | cons x l =>
    change b s (flip j x) * g ((x :: l).map (flip j)) =
      b s x * g (x :: l) + _ * g (x :: l)
    rw [hb, hg.fixed, add_mul]

include hb in
private theorem step_colourCocycle (S : Finset (Supports n)) (s : Supports n)
    {g : List (Block n) → ZMod 2} (hg : ColourCocycle b (S.erase s) g) :
    ColourCocycle b S (cob (front (b s) g)) := by
  refine ⟨fun l ↦ cob_cob l _, by simp [cob, faces, pair], ?_, ?_⟩
  · intro j l
    cases l with
    | nil => rfl
    | cons x l =>
      rw [List.map_cons, cob_front _ _ hg.closed, cob_front _ _ hg.closed,
        front_flip b hb hg, hb, hg.fixed, add_mul, add_add_add_comm, twice_zero, add_zero]
  · intro t ht l hc
    cases l with
    | nil => simp only [cob, pair, faces, List.map_nil, List.sum_nil]
    | cons x l =>
      rw [cob_front _ _ hg.closed]
      cases l with
      | nil => simp only [front, hg.empty, mul_zero, add_zero]
      | cons y l =>
        rw [front]
        by_cases h : t = s
        · subst t
          rw [hc x (by simp) y (by simp), twice_zero]
        · have hz := hg.vanishes t (Finset.mem_erase.mpr ⟨h, ht⟩) (y :: l)
            (fun a ha c hc' ↦ hc a (List.mem_cons_of_mem x ha) c (List.mem_cons_of_mem x hc'))
          simp only [hz, mul_zero, add_zero]

variable (C : ChainSystem n)

include hb in
private theorem step_evaluation (S : Finset (Supports n)) (s : Supports n) (hs : s ∈ S)
    (hmin : ∀ t ∈ S, peak s ≤ peak t)
    {g : List (Block n) → ZMod 2} (hg : ColourCocycle b (S.erase s) g) :
    pair (C.chain (multiplicity S)) (cob (front (b s) g)) =
      pair (C.chain (multiplicity (S.erase s))) g := by
  have hm : 0 < multiplicity S (peak s) :=
    Finset.card_pos.mpr ⟨s, Finset.mem_filter.mpr ⟨hs, rfl⟩⟩
  have hn : multiplicity S ≠ 0 := fun h ↦ hm.ne' (congrFun h (peak s))
  rw [C.boundary _ (multiplicity_le S) hn, Finset.sum_eq_single (peak s)]
  · rw [ite_eq_left hm, multiplicity_erase S s hs]
    simp_rw [front_flip b hb hg, ite_eq_left (peak_mem s), one_mul]
    rw [pair_plus, ← add_assoc, twice_zero, zero_add]
  · intro j _ hj
    by_cases hjp : 0 < multiplicity S j
    · obtain ⟨t, ht⟩ := Finset.card_pos.mp hjp
      obtain ⟨htS, he⟩ := Finset.mem_filter.mp ht
      have hjn : j ∉ s.val := by
        intro hmem
        exact hj (le_antisymm (Finset.le_max' _ j hmem) ((hmin t htS).trans_eq he))
      rw [ite_eq_left hjp]
      simp_rw [front_flip b hb hg, ite_eq_right hjn, zero_mul, add_zero]
      rw [twice_zero]
    · rw [ite_eq_right hjp]
  · simp only [Finset.mem_univ, not_true_eq_false, ite_eq_right_iff, IsEmpty.forall_iff]

include hb in
private theorem exists_colourCocycle (S : Finset (Supports n)) :
    ∃ g, ColourCocycle b S g ∧ pair (C.chain (multiplicity S)) g = 1 := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with h | h
    · subst S
      obtain ⟨x, hx⟩ := C.base
      have he : multiplicity (∅ : Finset (Supports n)) = 0 := by
        ext j
        simp only [multiplicity, Finset.filter_empty, Finset.card_empty, Pi.zero_apply]
      exact ⟨unitCochain, unit_colourCocycle b, by simp [he, hx, pair, unitCochain_cons]⟩
    · obtain ⟨s, hs, hmin⟩ := Finset.exists_min_image S peak h
      obtain ⟨g, hg, he⟩ := ih (S.erase s) (Finset.erase_ssubset hs)
      exact ⟨_, step_colourCocycle b hb S s hg, (step_evaluation b hb C S s hs hmin hg).trans he⟩

/-- For every equivariant family of binary colours there is a top simplex
on which each colour takes both values. -/
theorem exists_rainbow {n : ℕ} (C : ChainSystem n) (b : Supports n → Block n → ZMod 2)
    (hb : ∀ s j x, b s (flip j x) = b s x + if j ∈ s.val then 1 else 0) :
    ∃ l ∈ C.chain (fun j ↦ 2 ^ j.val), ∀ s, ∃ x ∈ l, ∃ y ∈ l, b s x ≠ b s y := by
  obtain ⟨g, hg, he⟩ := exists_colourCocycle b hb C Finset.univ
  rw [show multiplicity (Finset.univ : Finset (Supports n)) = (fun j ↦ 2 ^ j.val)
    from funext multiplicity_univ] at he
  by_contra! h
  have hz : ∀ l ∈ C.chain (fun j ↦ 2 ^ j.val), g l = 0 := by
    intro l hl
    obtain ⟨s, hs⟩ := h l hl
    exact hg.vanishes s (Finset.mem_univ _) l hs
  have hzero : pair (C.chain (fun j ↦ 2 ^ j.val)) g = 0 := by
    unfold pair
    apply List.sum_eq_zero
    intro a ha
    obtain ⟨l, hl, rfl⟩ := List.mem_map.mp ha
    exact hz l hl
  exact zero_ne_one (hzero.symm.trans he)

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_004

-- Source: CantorOrbit/Move.lean
section _Consolidated_005

/-!
# Contractions of products of cross-polytope hemispheres

Each hemisphere is supported on an initial segment of coordinates, with its last
coordinate nonnegative. Interpolating towards that last positive vertex preserves
the ℓ¹ norm. In the supremum metric, the interpolation is nonexpansive at a fixed
time and has speed at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {n : ℕ}

/-- Membership in the product of the hemispheres specified by the multi-index. -/
def Good (I : Degree n) (x : Block n) : Prop :=
  ∀ (j : Fin n) (i : Fin (2 ^ j.val + 1)),
    (I j < i.val → (x j).val i = 0) ∧ (I j = i.val → 0 ≤ (x j).val i)

/-- The zeroth hemisphere product contains the product of the zeroth positive poles. -/
theorem good_zero : Good (0 : Degree n) (default : Block n) := by
  intro j i
  change (0 < i.val → (pole 0 : Sphere (2 ^ j.val)).val i = 0) ∧
    (0 = i.val → 0 ≤ (pole 0 : Sphere (2 ^ j.val)).val i)
  constructor
  · intro hi
    have hne : (0 : Fin (2 ^ j.val + 1)) ≠ i := by
      intro e
      have h := congrArg Fin.val e
      simp only [Fin.coe_ofNat_eq_mod, Nat.zero_mod] at h
      omega
    simp only [pole, hne, ↓reduceIte]
  · intro _
    simp only [pole]
    split <;> norm_num

/-- Both signs of a lower-dimensional hemisphere lie in the next hemisphere. -/
theorem good_step {I : Degree n} {j : Fin n} (hj : 0 < I j) {x : Block n}
    (hx : Good (dec I j) x) : Good I x ∧ Good I (flip j x) := by
  have hbelow : dec I j j < I j := by simp [dec]; omega
  have hz (i : Fin (2 ^ j.val + 1)) (hi : I j ≤ i.val) : (x j).val i = 0 :=
    (hx j i).1 (hbelow.trans_le hi)
  constructor
  · intro k i
    by_cases hk : k = j
    · subst k
      exact ⟨fun hi ↦ hz i hi.le, fun hi ↦ (hz i hi.le).symm ▸ le_rfl⟩
    · simpa only [dec, hk, ↓reduceIte] using hx k i
  · intro k i
    by_cases hk : k = j
    · subst k
      constructor
      · intro hi
        simp only [flip, ↓reduceIte, antipode, Pi.neg_apply, hz i hi.le, neg_zero]
      · intro hi
        simp only [flip, ↓reduceIte, antipode, Pi.neg_apply, hz i hi.le, neg_zero, Std.le_refl]
    · simpa only [flip, hk, ↓reduceIte, dec] using hx k i

/-- A coordinate reflection preserves distance. -/
theorem dist_flip (j : Fin n) (x y : Block n) : dist (flip j x) (flip j y) = dist x y := by
  have hcoord (i : Fin n) : dist (flip j x i) (flip j y i) = dist (x i) (y i) := by
    by_cases hi : i = j
    · simp only [flip, hi, ↓reduceIte, Subtype.dist_eq, antipode]
      have hneg (k : Fin (2 ^ i.val + 1)) : dist (-(x i).val k) (-(y i).val k) =
          dist ((x i).val k) ((y i).val k) := by
        rw [Real.dist_eq, Real.dist_eq, neg_sub_neg, abs_sub_comm]
      exact le_antisymm ((dist_pi_le_iff dist_nonneg).mpr fun k ↦ by
          simpa only [Pi.neg_apply, hneg] using
            (dist_pi_le_iff dist_nonneg).mp (le_refl (dist (x i).val (y i).val)) k)
        ((dist_pi_le_iff dist_nonneg).mpr fun k ↦ by
          simpa only [Pi.neg_apply, ← hneg] using
            (dist_pi_le_iff dist_nonneg).mp (le_refl (dist (-(x i).val) (-(y i).val))) k)
    · simp only [flip, hi, ↓reduceIte]
  exact le_antisymm ((dist_pi_le_iff dist_nonneg).mpr fun i ↦
    (hcoord i).trans_le ((dist_pi_le_iff dist_nonneg).mp le_rfl i))
    ((dist_pi_le_iff dist_nonneg).mpr fun i ↦
      (hcoord i).symm.trans_le ((dist_pi_le_iff dist_nonneg).mp le_rfl i))

private def slide {d : ℕ} (p : Fin (d + 1)) (r : ℝ) (hr : r ∈ Icc 0 1)
    (x : Sphere d) (hx : 0 ≤ x.val p) : Sphere d :=
  ⟨fun i ↦ (1 - r) * x.val i + r * (pole p).val i, by
    have habs (i : Fin (d + 1)) :
        |(1 - r) * x.val i + r * (pole p).val i| =
          (1 - r) * |x.val i| + r * |(pole p).val i| := by
      by_cases hi : p = i
      · subst i
        have h₀ := mul_nonneg (sub_nonneg.mpr hr.2) hx
        simp only [pole, ↓reduceIte, mul_one, abs_of_nonneg (add_nonneg h₀ hr.1), abs_of_nonneg hx,
            abs_one]
      · simp only [pole, hi, ↓reduceIte, mul_zero, add_zero, abs_mul,
          abs_of_nonneg (sub_nonneg.mpr hr.2), abs_zero]
    simp_rw [habs]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, x.property, (pole p).property]
    ring⟩

private theorem abs_sphere_apply_le_one {d : ℕ} (x : Sphere d) (i : Fin (d + 1)) :
    |x.val i| ≤ 1 := by
  calc
    |x.val i| ≤ ∑ j, |x.val j| :=
      Finset.single_le_sum (fun j _ ↦ abs_nonneg (x.val j)) (Finset.mem_univ i)
    _ = 1 := x.property

/-- A hemisphere product contracts to its last positive poles in K discrete time steps.
At adjacent steps the change in distance is at most 2 / K. -/
theorem exists_move (I : Degree n) (hb : ∀ j, I j ≤ 2 ^ j.val) (K : ℕ) (hk : 0 < K) :
    ∃ (H : ℕ → Block n → Block n) (v : Block n),
      H 0 = id ∧ H K = (fun _ ↦ v) ∧ Good I v ∧
      (∀ t ≤ K, ∀ x, Good I x → Good I (H t x)) ∧
      (∀ t < K, ∀ a b : ℕ, t ≤ a → a ≤ t + 1 → t ≤ b → b ≤ t + 1 →
        ∀ x y, Good I x → Good I y →
          dist (H a x) (H b y) ≤ dist x y + 2 / (K : ℝ)) := by
  classical
  have hk' : (0 : ℝ) < K := by exact_mod_cast hk
  let p (j : Fin n) : Fin (2 ^ j.val + 1) := ⟨I j, Nat.lt_succ_of_le (hb j)⟩
  let v : Block n := fun j ↦ pole (p j)
  let r (t : ℕ) := (t : ℝ) / (K : ℝ)
  have hr (t : ℕ) (ht : t ≤ K) : r t ∈ Icc 0 1 :=
    ⟨by dsimp [r]; positivity, (div_le_one hk').mpr (by exact_mod_cast ht)⟩
  let H (t : ℕ) (x : Block n) : Block n :=
    if t = 0 then x else if t = K then v else
      if ht : t ≤ K ∧ Good I x then
        fun j ↦ slide (p j) (r t) (hr t ht.1) (x j) ((ht.2 j (p j)).2 rfl)
      else v
  have hH (t : ℕ) (ht : t ≤ K) (x : Block n) (hx : Good I x)
      (j : Fin n) (i : Fin (2 ^ j.val + 1)) :
      (H t x j).val i = (1 - r t) * (x j).val i + r t * (v j).val i := by
    by_cases h₀ : t = 0
    · subst t
      simp only [↓reduceIte, CharP.cast_eq_zero, zero_div, sub_zero, one_mul, zero_mul, add_zero,
          H, r]
    by_cases hK : t = K
    · subst t
      simp only [hk.ne', ↓reduceIte, ne_eq, hk'.ne', not_false_eq_true, div_self, sub_self,
          zero_mul, one_mul, zero_add, H, r]
    simp only [slide, h₀, ↓reduceIte, hK, ht, hx, and_self, ↓reduceDIte, H, v]
  have hv : Good I v := by
    intro j i
    constructor
    · intro hi
      have hne : p j ≠ i := fun e ↦ hi.ne (congrArg Fin.val e)
      simp only [pole, hne, ↓reduceIte, v]
    · intro _
      simp only [v, pole]
      split <;> norm_num
  refine ⟨H, v, ?_, ?_, hv, ?_, ?_⟩
  · funext x
    simp only [↓reduceIte, id_eq, H]
  · funext x
    simp only [hk.ne', ↓reduceIte, H]
  · intro t ht x hx j i
    rw [hH t ht x hx]
    constructor
    · intro hi
      rw [(hx j i).1 hi, (hv j i).1 hi]
      ring
    · intro hi
      exact add_nonneg (mul_nonneg (sub_nonneg.mpr (hr t ht).2) ((hx j i).2 hi))
        (mul_nonneg (hr t ht).1 ((hv j i).2 hi))
  · intro t ht a b hta hat htb hbt x y hx hy
    have haK : a ≤ K := hat.trans (Nat.succ_le_of_lt ht)
    have hbK : b ≤ K := hbt.trans (Nat.succ_le_of_lt ht)
    have hab : |r a - r b| ≤ 1 / (K : ℝ) := by
      dsimp only [r]
      rw [← sub_div, abs_div, abs_of_pos hk']
      apply (div_le_div_iff_of_pos_right hk').mpr
      have ha₁ : (t : ℝ) ≤ a := by exact_mod_cast hta
      have ha₂ : (a : ℝ) ≤ (t : ℝ) + 1 := by exact_mod_cast hat
      have hb₁ : (t : ℝ) ≤ b := by exact_mod_cast htb
      have hb₂ : (b : ℝ) ≤ (t : ℝ) + 1 := by exact_mod_cast hbt
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    have hnonneg : 0 ≤ dist x y + 2 / (K : ℝ) := by positivity
    apply (dist_pi_le_iff hnonneg).mpr
    intro j
    rw [Subtype.dist_eq]
    apply (dist_pi_le_iff hnonneg).mpr
    intro i
    have hxy : |(x j).val i - (y j).val i| ≤ dist x y := by
      have hf : dist (x j) (y j) ≤ dist x y :=
        (dist_pi_le_iff dist_nonneg).mp le_rfl j
      exact (Real.dist_eq _ _ ▸
        (dist_pi_le_iff dist_nonneg).mp (le_rfl : dist (x j).val (y j).val ≤ _) i).trans hf
    have hvy : |(v j).val i - (y j).val i| ≤ 2 :=
      (abs_sub _ _).trans (by linarith [abs_sphere_apply_le_one (v j) i,
        abs_sphere_apply_le_one (y j) i])
    rw [Real.dist_eq, hH a haK x hx, hH b hbK y hy]
    rw [show (1 - r a) * (x j).val i + r a * (v j).val i -
        ((1 - r b) * (y j).val i + r b * (v j).val i) =
        (1 - r a) * ((x j).val i - (y j).val i) +
          (r a - r b) * ((v j).val i - (y j).val i) by ring]
    calc
      _ ≤ |(1 - r a) * ((x j).val i - (y j).val i)| +
          |(r a - r b) * ((v j).val i - (y j).val i)| := abs_add_le _ _
      _ = (1 - r a) * |(x j).val i - (y j).val i| +
          |r a - r b| * |(v j).val i - (y j).val i| := by
        rw [abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.mpr (hr a haK).2)]
      _ ≤ dist x y + (1 / (K : ℝ)) * 2 := by
        apply add_le_add
        · exact (mul_le_of_le_one_left (abs_nonneg _) (by linarith [(hr a haK).1])).trans hxy
        · exact mul_le_mul hab hvy (abs_nonneg _) (by positivity)
      _ = dist x y + 2 / (K : ℝ) := by ring

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_005

-- Source: CantorOrbit/Prism.lean
section _Consolidated_006

/-!
# Filling a cycle through a sequence of maps

Between two successive images of each ordered simplex, insert a prism.
Its boundary consists of the two ends and the prisms on the boundary.
Over a cycle the latter cancel. A final cone fills the constant image.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {α : Type}

/-- The elementary prism on an ordered simplex between two vertex maps. -/
def prism (f g : α → α) : List α → List (List α)
  | [] => []
  | x :: l => (f x :: g x :: l.map g) :: (prism f g l).map (List.cons (f x))

private theorem prism_head (f g : α → α) (x : α) (l : List α) (h : List α → ZMod 2) :
    pair (prism f g (x :: l)) h =
      h (f x :: g x :: l.map g) + pair (prism f g l) (fun t ↦ h (f x :: t)) := by
  simp only [pair, prism, List.map_cons, List.map_map, Function.comp_def, List.sum_cons]

private theorem prism_stokes (f g : α → α) (l : List α) (h : List α → ZMod 2) :
    pair (prism f g l) (cob h) + cob (fun t ↦ pair (prism f g t) h) l =
      h (l.map f) + h (l.map g) := by
  induction l generalizing h with
  | nil => simp only [pair, prism, List.map_nil, List.sum_nil, cob, faces, ZModModule.add_self]
  | cons x l ih =>
    specialize ih (fun t ↦ h (f x :: t))
    rw [prism_head, cob_head, cob_head]
    simp only [prism_head, cob_head, pair_plus, cob_plus, List.map_cons]
    rw [cob_map (fun t ↦ h (f x :: g x :: t)) g l]
    linear_combination (norm := abel) ih +
      ZModModule.add_self (pair (prism f g l) h) +
      ZModModule.add_self (cob (fun t ↦ h (f x :: g x :: t.map g)) l) +
      ZModModule.add_self (h (f x :: l.map g))

/-- Prisms between successive images of a chain. -/
def walk (H : ℕ → α → α) (c : List (List α)) : ℕ → List (List α)
  | 0 => []
  | k + 1 => walk H c k ++ c.flatMap (prism (H k) (H (k + 1)))

private theorem walk_boundary (H : ℕ → α → α) (c : List (List α))
    (hc : ∀ h, pair c (cob h) = 0) (k : ℕ) (h : List α → ZMod 2) :
    pair (walk H c k) (cob h) =
      pair c (fun l ↦ h (l.map (H 0))) + pair c (fun l ↦ h (l.map (H k))) := by
  induction k with
  | zero => rw [ZModModule.add_self]; rfl
  | succ k ih =>
    have hs : pair (c.flatMap (prism (H k) (H (k + 1)))) (cob h) =
        pair c (fun l ↦ h (l.map (H k))) + pair c (fun l ↦ h (l.map (H (k + 1)))) := by
      rw [pair_flat]
      change pair c _ = _
      rw [← add_zero (pair c _), ← hc (fun t ↦ pair (prism (H k) (H (k + 1)) t) h),
        ← pair_plus]
      simp_rw [prism_stokes]
      exact pair_plus ..
    rw [walk, pair_append, ih, hs, add_assoc, ← add_assoc (pair c (fun l ↦ h (l.map (H k)))),
      ZModModule.add_self, zero_add]

/-- Contract a chain through `K` stages and cone off its final image. -/
def fill (H : ℕ → α → α) (v : α) (K : ℕ) (c : List (List α)) : List (List α) :=
  walk H c K ++ c.map (fun l ↦ v :: l.map (H K))

/-- A contraction fills every cycle. -/
theorem fill_boundary (H : ℕ → α → α) (v : α) (K : ℕ) (h₀ : H 0 = id)
    (c : List (List α)) (hc : ∀ h, pair c (cob h) = 0) (h : List α → ZMod 2) :
    pair (fill H v K c) (cob h) = pair c h := by
  rw [fill, pair_append, walk_boundary H c hc, pair_map]
  simp only [cob_head, cob_map, pair_plus, hc, h₀, List.map_id]
  rw [add_zero, add_assoc, ZModModule.add_self, add_zero]

private theorem mem_prism {f g : α → α} {l s : List α} (hs : s ∈ prism f g l)
    {x : α} (hx : x ∈ s) : ∃ a ∈ l, x = f a ∨ x = g a := by
  induction l generalizing s with
  | nil => simp only [prism, List.not_mem_nil] at hs
  | cons a l ih =>
    rw [prism, List.mem_cons] at hs
    rcases hs with rfl | hs
    · simp only [List.mem_cons, List.mem_map] at hx
      rcases hx with rfl | rfl | ⟨b, hb, rfl⟩
      · exact ⟨a, .head _, .inl rfl⟩
      · exact ⟨a, .head _, .inr rfl⟩
      · exact ⟨b, .tail _ hb, .inr rfl⟩
    · obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hs
      rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨a, .head _, .inl rfl⟩
      obtain ⟨b, hb, e⟩ := ih hw hx
      exact ⟨b, .tail _ hb, e⟩

private theorem mem_walk {H : ℕ → α → α} {c : List (List α)} {k : ℕ} {s : List α}
    (hs : s ∈ walk H c k) :
    ∃ t < k, ∃ l ∈ c, s ∈ prism (H t) (H (t + 1)) l := by
  induction k with
  | zero => simp only [walk, List.not_mem_nil] at hs
  | succ k ih =>
    rw [walk, List.mem_append] at hs
    rcases hs with hs | hs
    · obtain ⟨t, ht, h⟩ := ih hs
      exact ⟨t, Nat.lt_succ_of_lt ht, h⟩
    · exact ⟨k, Nat.lt_succ_self k, List.mem_flatMap.mp hs⟩

/-- All vertices in a simplex of the filling come from one time step of one original
simplex, or are equal to the endpoint of the contraction. -/
theorem mem_fill {H : ℕ → α → α} {v : α} {K : ℕ} {c : List (List α)} {s : List α}
    (he : H K = fun _ ↦ v) (hs : s ∈ fill H v K c) :
    (∀ x ∈ s, x = v) ∨ ∃ t < K, ∃ l ∈ c, ∀ x ∈ s,
      ∃ a ∈ l, ∃ i : ℕ, t ≤ i ∧ i ≤ t + 1 ∧ x = H i a := by
  rcases List.mem_append.mp hs with hs | hs
  · obtain ⟨t, ht, l, hl, h⟩ := mem_walk hs
    right
    refine ⟨t, ht, l, hl, fun x hx ↦ ?_⟩
    obtain ⟨a, ha, hxa⟩ := mem_prism h hx
    rcases hxa with hxa | hxa
    · exact ⟨a, ha, t, le_rfl, Nat.le_succ _, hxa⟩
    · exact ⟨a, ha, t + 1, Nat.le_succ _, le_rfl, hxa⟩
  · obtain ⟨l, _, rfl⟩ := List.mem_map.mp hs
    left
    intro x hx
    rcases List.mem_cons.mp hx with e | hx
    · exact e
    · obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
      rw [he]

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_006

-- Source: CantorOrbit/Zero.lean
section _Consolidated_007

/-!
# A simultaneous zero from arbitrarily fine chains

For each nontrivial character, colour the vertices by the sign of its real-valued
function. At a zero, use the parity of the signs of the first nonzero coordinates
in the sphere factors belonging to the character. If there is no common zero,
compactness gives a scale at which some colour is constant on every simplex.
This contradicts the parity argument for the top chain.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {d n : ℕ}

private theorem one_add_one_mod_two : (1 : ZMod 2) + 1 = 0 := by decide

private noncomputable def nonzeroIndices (x : Sphere d) : Finset (Fin (d + 1)) :=
  Finset.univ.filter fun i ↦ x.val i ≠ 0

private theorem nonzeroIndices_nonempty (x : Sphere d) : (nonzeroIndices x).Nonempty := by
  classical
  by_contra h
  have he (i : Fin (d + 1)) : x.val i = 0 := by
    by_contra hi
    exact h ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩⟩
  have hsum := x.property
  simp only [he, abs_zero, Finset.sum_const_zero, zero_ne_one] at hsum

private theorem nonzeroIndices_antipode (x : Sphere d) :
    nonzeroIndices (antipode x) = nonzeroIndices x := by
  classical
  ext i
  simp only [nonzeroIndices, antipode, Pi.neg_apply, ne_eq, neg_eq_zero, Finset.mem_filter,
      Finset.mem_univ, true_and]

private noncomputable def firstNonzero (x : Sphere d) : Fin (d + 1) :=
  (nonzeroIndices x).min' (nonzeroIndices_nonempty x)

private theorem firstNonzero_mem (x : Sphere d) : firstNonzero x ∈ nonzeroIndices x :=
  Finset.min'_mem _ _

private theorem firstNonzero_antipode (x : Sphere d) :
    firstNonzero (antipode x) = firstNonzero x := by
  apply le_antisymm
  · apply Finset.min'_le
    rw [nonzeroIndices_antipode]
    exact firstNonzero_mem x
  · apply Finset.min'_le
    rw [← nonzeroIndices_antipode x]
    exact firstNonzero_mem (antipode x)

private noncomputable def factorColour (x : Sphere d) : ZMod 2 :=
  if 0 < x.val (firstNonzero x) then 0 else 1

private theorem factorColour_antipode (x : Sphere d) :
    factorColour (antipode x) = factorColour x + 1 := by
  unfold factorColour
  rw [firstNonzero_antipode]
  have hm : x.val (firstNonzero x) ≠ 0 :=
    (Finset.mem_filter.mp (firstNonzero_mem x)).2
  change (if 0 < -x.val (firstNonzero x) then (0 : ZMod 2) else 1) =
    (if 0 < x.val (firstNonzero x) then (0 : ZMod 2) else 1) + 1
  rcases lt_or_gt_of_ne hm with hn | hp
  · simp only [neg_pos.mpr hn, ↓reduceIte, hn.not_gt, one_add_one_mod_two]
  · simp only [(neg_nonpos.mpr hp.le).not_gt, ↓reduceIte, hp, zero_add]

private noncomputable def fallbackColour (s : Supports n) (x : Block n) : ZMod 2 :=
  ∑ i ∈ s.val, factorColour (x i)

private theorem fallbackColour_flip (s : Supports n) (j : Fin n) (x : Block n) :
    fallbackColour s (flip j x) = fallbackColour s x + if j ∈ s.val then 1 else 0 := by
  classical
  have h (i : Fin n) :
      factorColour (flip j x i) = factorColour (x i) + if i = j then 1 else 0 := by
    by_cases hi : i = j
    · subst i
      simpa only [flip, ↓reduceIte] using factorColour_antipode (x j)
    · simp only [flip, hi, ↓reduceIte, add_zero]
  simp only [fallbackColour, h, Finset.sum_add_distrib, Finset.sum_ite_eq']

private noncomputable def signColour (g : Supports n → Block n → ℝ) (s : Supports n)
    (x : Block n) : ZMod 2 :=
  if g s x = 0 then fallbackColour s x else if 0 < g s x then 0 else 1

private theorem signColour_flip (g : Supports n → Block n → ℝ)
    (hg : ∀ s j x, g s (flip j x) = if j ∈ s.val then -g s x else g s x)
    (s : Supports n) (j : Fin n) (x : Block n) :
    signColour g s (flip j x) = signColour g s x + if j ∈ s.val then 1 else 0 := by
  unfold signColour
  rw [hg s j x, fallbackColour_flip]
  by_cases hj : j ∈ s.val
  · by_cases hz : g s x = 0
    · simp only [hj, ↓reduceIte, hz, neg_zero]
    · rcases lt_or_gt_of_ne hz with hn | hp
      · simp only [hj, ↓reduceIte, neg_eq_zero, hz, neg_pos.mpr hn, hn.not_gt, one_add_one_mod_two]
      · simp only [hj, ↓reduceIte, neg_eq_zero, hz, (neg_nonpos.mpr hp.le).not_gt, hp, zero_add]
  · simp only [hj, ↓reduceIte, add_zero]

/-- Arbitrarily fine product chains force a common zero of any continuous
equivariant family. -/
theorem commonZero_of_fine
    (fine : ∀ (n : ℕ) (ε : ℝ), 0 < ε → ∃ C : ChainSystem n,
      ∀ l ∈ C.chain (fun j ↦ 2 ^ j.val), ∀ x ∈ l, ∀ y ∈ l, dist x y < ε) : CommonZero := by
  intro n g hg he
  by_contra! hn
  let U (p : Supports n × Bool) : Set (Block n) :=
    if p.2 then {x | 0 < g p.1 x} else {x | g p.1 x < 0}
  have ho (p : Supports n × Bool) : IsOpen (U p) := by
    unfold U
    split
    · exact isOpen_lt continuous_const (hg p.1)
    · exact isOpen_lt (hg p.1) continuous_const
  have hc : univ ⊆ ⋃ p, U p := by
    intro x _
    obtain ⟨s, hs⟩ := hn x
    rcases lt_or_gt_of_ne hs with hl | hr
    · exact mem_iUnion.mpr ⟨(s, false), hl⟩
    · exact mem_iUnion.mpr ⟨(s, true), hr⟩
  obtain ⟨ε, hε, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hc
  obtain ⟨C, hdiam⟩ := fine n ε hε
  obtain ⟨l, hl, hr⟩ := exists_rainbow C (signColour g) (signColour_flip g he)
  obtain ⟨s, _⟩ := hn (default : Block n)
  obtain ⟨v, hv, _⟩ := hr s
  obtain ⟨p, hp⟩ := hball v (mem_univ v)
  obtain ⟨x, hx, y, hy, hxy⟩ := hr p.1
  have hux := hp (Metric.mem_ball.mpr (hdiam l hl x hx v hv))
  have huy := hp (Metric.mem_ball.mpr (hdiam l hl y hy v hv))
  apply hxy
  cases hsign : p.2
  · have hnegX : g p.1 x < 0 := by simpa [U, hsign] using hux
    have hnegY : g p.1 y < 0 := by simpa [U, hsign] using huy
    simp [signColour, hnegX.ne, hnegY.ne, hnegX.not_gt, hnegY.not_gt]
  · have hposX : 0 < g p.1 x := by simpa [U, hsign] using hux
    have hposY : 0 < g p.1 y := by simpa [U, hsign] using huy
    simp [signColour, hposX.ne', hposY.ne', hposX, hposY]

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_007

-- Source: CantorOrbit/Shell.lean
section _Consolidated_008

/-!
# Boundaries of products of hemispheres

The boundary in coordinate `j` consists of two copies of the chain one
dimension lower, interchanged by the antipodal involution. Taking a second
boundary in the same factor gives zero. Terms involving two distinct factors
cancel in pairs because the involutions commute.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {n : ℕ}

/-- The total dimension of a product cell. -/
def weight (I : Degree n) : ℕ := ∑ j, I j

/-- Lowering a positive entry reduces the total dimension by one. -/
theorem weight_dec (I : Degree n) (j : Fin n) (hj : 0 < I j) :
    weight (dec I j) + 1 = weight I := by
  have e (i : Fin n) : dec I j i + (if i = j then 1 else 0) = I i := by
    by_cases h : i = j
    · subst i; simp [dec, Nat.sub_add_cancel hj]
    · simp [dec, h]
  simpa [weight, Finset.sum_add_distrib] using
    Finset.sum_congr (s₁ := Finset.univ) rfl (fun i _ ↦ e i)

/-- Only the origin has total dimension zero. -/
theorem weight_eq_zero (I : Degree n) : weight I = 0 ↔ I = 0 := by
  simp only [weight, Finset.sum_eq_zero_iff, Finset.mem_univ, forall_const, funext_iff,
      Pi.zero_apply]

/-- Ordered chains in the product, one per multi-index. -/
abbrev Chains (n : ℕ) := Degree n → List (List (Block n))

/-- The prescribed boundary of a product cell. -/
noncomputable def shell (c : Chains n) (I : Degree n) : List (List (Block n)) :=
  (Finset.univ : Finset (Fin n)).toList.flatMap fun j ↦
    if 0 < I j then c (dec I j) ++ (c (dec I j)).map (List.map (flip j)) else []

/-- Evaluate the boundary as a sum over the sphere factors. -/
theorem pair_shell (c : Chains n) (I : Degree n) (h : List (Block n) → ZMod 2) :
    pair (shell c I) h = ∑ j : Fin n,
      if 0 < I j then pair (c (dec I j)) h +
        pair (c (dec I j)) (fun l ↦ h (l.map (flip j))) else 0 := by
  rw [shell, pair_flat, ← List.sum_toFinset _ (Finset.nodup_toList _), Finset.toList_toFinset]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  split
  · rw [pair_append, pair_map]
  · rfl

/-- Only the chains in codimension one affect the boundary formula. -/
theorem pair_shell_eq {c d : Chains n} (I : Degree n)
    (he : ∀ j, 0 < I j → c (dec I j) = d (dec I j)) (h : List (Block n) → ZMod 2) :
    pair (shell c I) h = pair (shell d I) h := by
  rw [pair_shell, pair_shell]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  split
  · rw [he j (by assumption)]
  · rfl

private theorem dec_comm (I : Degree n) (i j : Fin n) :
    dec (dec I i) j = dec (dec I j) i := by
  funext k
  simp only [dec]
  split_ifs <;> rfl

private theorem flip_comm (i j : Fin n) :
    (flip i ∘ flip j : Block n → Block n) = flip j ∘ flip i := by
  funext x k
  simp only [flip, Function.comp_apply]
  split_ifs <;> rfl

private theorem flip_twice (i : Fin n) : (flip i ∘ flip i : Block n → Block n) = id := by
  funext x k
  simp only [flip, Function.comp_apply, id_eq]
  split_ifs <;> simp

private theorem symmetric_zero {α : Type} [Fintype α] (F : α → α → ZMod 2)
    (hs : ∀ i j, F i j = F j i) (hd : ∀ i, F i i = 0) :
    ∑ i, ∑ j, F i j = 0 := by
  rw [← Fintype.sum_prod_type' F]
  apply Finset.sum_involution (fun p _ ↦ p.swap)
  · rintro ⟨i, j⟩ _
    exact (congrArg (F i j + ·) (hs j i)).trans (ZModModule.add_self _)
  · rintro ⟨i, j⟩ _ h he
    have e : j = i := congrArg Prod.fst he
    subst j
    exact h (hd i)
  · exact fun _ _ ↦ rfl
  · exact fun _ _ ↦ Finset.mem_univ _

private def tile (c : Chains n) (I : Degree n) (h : List (Block n) → ZMod 2) (i j : Fin n) :
    ZMod 2 :=
  if 0 < I i then
    if 0 < dec I i j then
      let d := c (dec (dec I i) j)
      pair d h + pair d (fun l ↦ h (l.map (flip j))) +
        (pair d (fun l ↦ h (l.map (flip i))) +
          pair d (fun l ↦ h ((l.map (flip j)).map (flip i))))
    else 0
  else 0

private theorem tile_symmetric (c : Chains n) (I : Degree n) (h : List (Block n) → ZMod 2)
    (i j : Fin n) : tile c I h i j = tile c I h j i := by
  by_cases he : i = j
  · rw [he]
  have hd : dec I i j = I j := by simp only [dec, Ne.symm he, ↓reduceIte]
  have hd' : dec I j i = I i := by simp only [dec, he, ↓reduceIte]
  simp only [tile, hd, hd', dec_comm I i j, List.map_map, flip_comm i j]
  split_ifs <;> abel

private theorem tile_diag (c : Chains n) (I : Degree n) (h : List (Block n) → ZMod 2)
    (i : Fin n) : tile c I h i i = 0 := by
  simp only [tile, List.map_map, flip_twice, List.map_id]
  split_ifs
  · rw [add_comm (pair _ (fun l ↦ h (l.map (flip i)))), ZModModule.add_self]
  all_goals rfl

/-- If the chains in the previous dimension have the prescribed boundaries,
then the proposed boundary is a cycle. -/
theorem shell_cycle {c : Chains n} (I : Degree n) (hc : c 0 = [[default]])
    (hb : ∀ i, 0 < I i → dec I i ≠ 0 → ∀ h,
      pair (c (dec I i)) (cob h) = pair (shell c (dec I i)) h)
    (h : List (Block n) → ZMod 2) : pair (shell c I) (cob h) = 0 := by
  rw [pair_shell]
  refine Eq.trans ?_ (symmetric_zero (tile c I h) (tile_symmetric c I h) (tile_diag c I h))
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  by_cases hi : 0 < I i
  · rw [ite_eq_left hi]
    simp_rw [cob_map]
    by_cases hz : dec I i = 0
    · simp only [pair, hz, hc, Pi.default_def, List.map_cons, cob, faces, List.map_nil,
        List.sum_cons, List.sum_nil, add_zero, ZModModule.add_self, tile, Pi.zero_apply,
        lt_self_iff_false, ↓reduceIte, ite_self, Finset.sum_const_zero]
    rw [hb i hi hz, hb i hi hz, pair_shell, pair_shell, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    simp only [tile, ite_eq_left hi]
    split <;> simp
  · simp only [hi, ↓reduceIte, tile, Finset.sum_const_zero]

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_008

-- Source: CantorOrbit/Fine.lean
section _Consolidated_009

/-!
# Arbitrarily fine products of hemispheres

Build one dimension at a time. The two opposite hemispheres in each active
factor give the boundary. Contract this boundary to a pole in many small
steps. The resulting prisms increase the diameter bound by at most `2 / K`
per dimension, where `K` is the number of steps.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {n : ℕ}

private def controlled (K : ℕ) (I : Degree n) (l : List (Block n)) : Prop :=
  (∀ x ∈ l, Good I x) ∧ ∀ x ∈ l, ∀ y ∈ l, dist x y ≤ weight I * (2 / (K : ℝ))

private def stage (K k : ℕ) (c : Chains n) : Prop :=
  c 0 = [[default]] ∧ ∀ I, (∀ j, I j ≤ 2 ^ j.val) → weight I ≤ k →
    (∀ l ∈ c I, controlled K I l) ∧
      (I ≠ 0 → ∀ h, pair (c I) (cob h) = pair (shell c I) h)

private theorem dec_bound {I : Degree n} (hb : ∀ j, I j ≤ 2 ^ j.val) (i j : Fin n) :
    dec I i j ≤ 2 ^ j.val := by
  exact le_trans (by unfold dec; split <;> simp) (hb j)

private theorem controlled_shell {K k : ℕ} {c : Chains n} (hc : stage K k c) {I : Degree n}
    (hb : ∀ j, I j ≤ 2 ^ j.val) (hi : weight I = k + 1)
    {l : List (Block n)} (hl : l ∈ shell c I) :
    (∀ x ∈ l, Good I x) ∧ ∀ x ∈ l, ∀ y ∈ l, dist x y ≤ (k : ℝ) * (2 / (K : ℝ)) := by
  obtain ⟨j, _, hj⟩ := List.mem_flatMap.mp hl
  split at hj
  next hp =>
    have hw : weight (dec I j) = k := Nat.succ.inj ((weight_dec I j hp).trans hi)
    have h := (hc.2 _ (dec_bound hb j) hw.le).1
    rcases List.mem_append.mp hj with he | he
    · obtain ⟨hg, hd⟩ := h l he
      rw [hw] at hd
      exact ⟨fun x hx ↦ (good_step hp (hg x hx)).1, hd⟩
    · obtain ⟨s, hs, rfl⟩ := List.mem_map.mp he
      obtain ⟨hg, hd⟩ := h s hs
      rw [hw] at hd
      constructor
      · intro x hx
        obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
        exact (good_step hp (hg a ha)).2
      · intro x hx y hy
        obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
        obtain ⟨b, hb', rfl⟩ := List.mem_map.mp hy
        rw [dist_flip]
        exact hd a ha b hb'
  next => simp only [List.not_mem_nil] at hj

private theorem fill_stage {K k : ℕ} (hK : 0 < K) {c : Chains n} (hc : stage K k c)
    {I : Degree n} (hb : ∀ j, I j ≤ 2 ^ j.val) (hi : weight I = k + 1) :
    ∃ d : List (List (Block n)), (∀ l ∈ d, controlled K I l) ∧
      ∀ h, pair d (cob h) = pair (shell c I) h := by
  obtain ⟨H, v, h₀, he, hv, hg, hd⟩ := exists_move I hb K hK
  refine ⟨fill H v K (shell c I), ?_, fill_boundary H v K h₀ _ (shell_cycle I hc.1 ?_)⟩
  · intro s hs
    rcases mem_fill he hs with heq | ⟨t, ht, l, hl, hw⟩
    · refine ⟨fun x hx ↦ heq x hx ▸ hv, ?_⟩
      intro x hx y hy
      rw [heq x hx, heq y hy, dist_self]
      positivity
    obtain ⟨ha, hdist⟩ := controlled_shell hc hb hi hl
    constructor
    · intro x hx
      obtain ⟨a, h, i, _, hi', rfl⟩ := hw x hx
      exact hg i (hi'.trans ht) a (ha a h)
    · intro x hx y hy
      obtain ⟨a, h, i, hi₁, hi₂, rfl⟩ := hw x hx
      obtain ⟨b, h', j, hj₁, hj₂, rfl⟩ := hw y hy
      rw [hi, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
      exact (hd t ht i j hi₁ hi₂ hj₁ hj₂ a b (ha a h) (ha b h')).trans
        (add_le_add_left (hdist a h b h') _)
  · intro i hpos
    have hw : weight (dec I i) = k := Nat.succ.inj ((weight_dec I i hpos).trans hi)
    exact (hc.2 _ (dec_bound hb i) hw.le).2

private theorem exists_stage (n K : ℕ) (hK : 0 < K) (k : ℕ) :
    ∃ c : Chains n, stage K k c := by
  classical
  induction k with
  | zero =>
    refine ⟨fun _ ↦ [[default]], rfl, fun I _ hi ↦ ?_⟩
    have hz := (weight_eq_zero I).mp (Nat.eq_zero_of_le_zero hi)
    subst I
    have hg : Good (0 : Degree n) (fun _ ↦ default) := good_zero
    simp only [Pi.default_def, List.mem_cons, List.not_mem_nil, or_false, controlled, weight,
        Pi.zero_apply, Finset.sum_const_zero, CharP.cast_eq_zero, zero_mul, dist_le_zero,
        forall_eq, hg, imp_self, implies_true, and_self, ne_eq, not_true_eq_false,
        IsEmpty.forall_iff]
  | succ k ih =>
    obtain ⟨c, hc⟩ := ih
    have step (I : Degree n) : ∃ d : List (List (Block n)),
        (weight I ≤ k → d = c I) ∧
        ((∀ j, I j ≤ 2 ^ j.val) → weight I = k + 1 →
          (∀ l ∈ d, controlled K I l) ∧ ∀ h, pair d (cob h) = pair (shell c I) h) := by
      by_cases h : (∀ j, I j ≤ 2 ^ j.val) ∧ weight I = k + 1
      · obtain ⟨d, hd⟩ := fill_stage hK hc h.1 h.2
        exact ⟨d, fun h' ↦ (Nat.not_succ_le_self k (h.2.ge.trans h')).elim, fun _ _ ↦ hd⟩
      · exact ⟨c I, fun _ ↦ rfl, fun hb hi ↦ (h ⟨hb, hi⟩).elim⟩
    choose d hd using step
    refine ⟨d, ((hd 0).1 (by simp [weight])).trans hc.1, fun I hb hi ↦ ?_⟩
    have he (h : List (Block n) → ZMod 2) : pair (shell c I) h = pair (shell d I) h := by
      apply pair_shell_eq
      intro j hj
      have hw := weight_dec I j hj
      exact ((hd _).1 (by omega)).symm
    rcases Nat.eq_or_lt_of_le hi with hi | hi
    · obtain ⟨hg, hem⟩ := (hd I).2 hb hi
      exact ⟨hg, fun _ h ↦ (hem h).trans (he h)⟩
    · have hlo : weight I ≤ k := Nat.le_of_lt_succ hi
      rw [(hd I).1 hlo]
      obtain ⟨hg, hem⟩ := hc.2 _ hb hlo
      exact ⟨hg, fun hn h ↦ (hem hn h).trans (he h)⟩

/-- Arbitrarily fine ordered chains for the product of antipodal spheres, with
the boundary identity in every dimension. -/
theorem fine_chains (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ChainSystem n, ∀ l ∈ C.chain (fun j ↦ 2 ^ j.val),
      ∀ x ∈ l, ∀ y ∈ l, dist x y < ε := by
  let D : Degree n := fun j ↦ 2 ^ j.val
  obtain ⟨K, hK⟩ := exists_nat_gt ((weight D : ℝ) * 2 / ε)
  have hpos : (0 : ℝ) < K := lt_of_le_of_lt (by positivity) hK
  have hdiam : (weight D : ℝ) * (2 / K) < ε := by
    rw [← mul_div_assoc, div_lt_iff₀ hpos, mul_comm ε]
    exact (div_lt_iff₀ hε).mp hK
  obtain ⟨c, hc⟩ := exists_stage n K (by exact_mod_cast hpos) (weight D)
  have hw (I : Degree n) (hb : ∀ j, I j ≤ 2 ^ j.val) : weight I ≤ weight D :=
    Finset.sum_le_sum fun j _ ↦ hb j
  refine ⟨⟨c, ⟨default, hc.1⟩, fun I hb hz h ↦ ?_⟩, ?_⟩
  · exact ((hc.2 _ hb (hw I hb)).2 hz h).trans (pair_shell c I h)
  · intro l hl x hx y hy
    exact lt_of_le_of_lt (((hc.2 D (fun _ ↦ le_rfl) le_rfl).1 l hl).2 x hx y hy) hdiam

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_009
