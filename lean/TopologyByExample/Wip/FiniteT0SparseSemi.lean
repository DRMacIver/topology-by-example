/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A sparse semiregular completion

An old nonmaximal point needs an extra leaf only if it is not the infimum
of its strict upper bounds. This condition is intrinsic, so all symmetries
extend to the completion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SparseSemi

open Decoration FiniteT0 FastCap

variable {X : Type} [PartialOrder X]

/-- Nonmaximal points not determined by their strict upper bounds. -/
def tips (X : Type) [PartialOrder X] : Set X :=
  {y | ¬ IsMax y ∧ ∃ x, ¬ x ≤ y ∧ ∀ z, y < z → x ≤ z}

theorem invariant {f : Equiv.Perm X} (hf : PreservesOrder f) (y : X) :
    f y ∈ tips X ↔ y ∈ tips X := by
  have lt (x z : X) : f x < f z ↔ x < z := by
    rw [lt_iff_le_not_ge, hf, hf, lt_iff_le_not_ge]
  change (¬ IsMax (f y) ∧ _) ↔ ¬ IsMax y ∧ _
  rw [isMax_apply_iff_of_preservesOrder hf]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨x, hx, h⟩
    obtain ⟨x, rfl⟩ := f.surjective x
    exact ⟨x, mt (hf _ _).mpr hx, fun z hz ↦ (hf _ _).mp (h _ ((lt _ _).mpr hz))⟩
  · rintro ⟨x, hx, h⟩
    refine ⟨f x, mt (hf _ _).mp hx, fun z hz ↦ ?_⟩
    obtain ⟨z, rfl⟩ := f.surjective z
    exact (hf _ _).mpr (h _ ((lt _ _).mp hz))

theorem semiregular [Finite X] : SemiregularSpace (Decoration X (tips X)) := by
  apply semiregularSpace_iff_common_upper_bounds.mpr
  intro x y h
  by_contra bad
  let P (u : Decoration X (tips X)) := y ≤ u ∧ ¬ x ≤ u
  obtain ⟨u, _, hu⟩ := Finite.exists_le_maximal (p := P) (a := y) ⟨le_rfl, bad⟩
  have great {z} (hz : IsMax z) (hy : y ≤ z) : x ≤ z := by
    obtain ⟨w, hw, hw'⟩ := h _ hy
    exact hw.trans (hz hw')
  obtain ⟨⟨hy, hn⟩, hm⟩ := hu
  cases u with
  | top t => exact hn (great (isMax_top t) hy)
  | of p =>
    have np : ¬ IsMax p := by
      intro hp
      exact hn (great (fun z hz ↦ by
        cases z with
        | of q => exact of_le_of.mpr (hp (of_le_of.mp hz))
        | top t => exact (t.property.1 (hp.mono (of_le_top.mp hz))).elim) hy)
    have below (z : X) (hz : p < z) : x ≤ of z := by
      have le := (of_le_of (S := tips X)).mpr hz.le
      exact Classical.byContradiction fun e ↦ hz.not_ge (of_le_of.mp (hm ⟨hy.trans le, e⟩ le))
    cases x with
    | top t =>
      obtain ⟨z, hz⟩ := not_isMax_iff.mp np
      exact not_top_le_of t z (below z hz)
    | of a =>
      let t : tips X := ⟨p, np, a, mt of_le_of.mpr hn, fun z hz ↦ of_le_of.mp (below z hz)⟩
      exact hn (of_le_of.mpr (of_le_top.mp
        (great (isMax_top t) (hy.trans (of_le_top.mpr le_rfl)))))

/-- Test only the strict upper bounds when searching for another lower bound. -/
def tipDec (p : Model) (y : p.carrier) : Decidable (y ∈ tips p.carrier) := by
  let us := p.points.filter (fun z ↦ decide (y ≤ z ∧ ¬ z ≤ y))
  letI := p.maxDec y
  refine decidable_of_iff (¬ IsMax y ∧ ∃ x ∈ p.points, ¬ x ≤ y ∧ ∀ z ∈ us, x ≤ z) ?_
  simp only [tips, Set.mem_ofPred_eq, us, List.mem_filter, p.complete, true_and,
    decide_eq_true_eq, lt_iff_le_not_ge]

/-- Add the indicated leaves in enumeration order. -/
def model (p : Model) : Model := p.decorate (tips _) (tipDec p)

theorem commute (hb : OrderAutomorphismsCommute X → ∀ x : X, IsMax x → ¬ IsDownBeatPoint x) :
    OrderAutomorphismsCommute (Decoration X (tips X)) ↔ OrderAutomorphismsCommute X := by
  refine ⟨fun h e f he hf x ↦ ?_, fun h ↦ Rigidify.commute_decoration (hb h) h⟩
  have eq := h (extend e (invariant he)) (extend f (invariant hf))
    (preservesOrder_extend _ he) (preservesOrder_extend _ hf) (of x)
  simpa only [extend_of, of_injective.eq_iff] using eq

theorem moving (h : ¬ OrderAutomorphismFixedPointProperty X) :
    ¬ OrderAutomorphismFixedPointProperty (Decoration X (tips X)) := by
  intro hc
  apply h
  intro f hf
  obtain ⟨x, hx⟩ := hc (extend f (invariant hf)) (preservesOrder_extend _ hf)
  cases x with
  | of x => exact ⟨x, of_injective hx⟩
  | top t => exact ⟨t, congrArg Subtype.val (top.inj hx)⟩

/-- Complete an enumerated order carrying a free symmetry. -/
def complete {w v : ℕ} (a : Certified w)
    (hb : w.testBit 7 = true → ∀ x : a.model.carrier, IsMax x → ¬ IsDownBeatPoint x)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 20 = false ∧
      ∀ i, decoratedRow (wordRow32 w) false (w.testBit 7) true false i = wordRow32 v i) :
    Certified v := by
  refine ⟨model a.model, ?_⟩
  have move : ¬ OrderAutomorphismFixedPointProperty a.model.carrier := fun h ↦
    Bool.false_ne_true (hc.2.2.1.symm.trans
      ((a.correct 20).mp (homeomorphismFixedPointProperty_iff.mpr h)))
  have ab : OrderAutomorphismsCommute a.model.carrier ↔ w.testBit 7 = true :=
    abelianHomeomorphismGroup_iff.symm.trans (a.correct 7)
  have : Nonempty a.model.carrier := by
    by_contra! he
    exact Bool.false_ne_true (hc.1.symm.trans ((a.correct 8).mp
      (show NormalSpace a.model.carrier from
        normalSpace_iff_unique_minimum_below.mpr fun x ↦ isEmptyElim x)))
  have nr : ¬ OrderRigid (Decoration a.model.carrier (tips a.model.carrier)) := fun h ↦
    moving move (fun f hf ↦ ⟨of (Classical.arbitrary _), h f hf _⟩)
  intro i
  rw [← hc.2.2.2]
  exact decorated a.correct hc.1 hc.2.1 (iff_of_false nr Bool.false_ne_true)
    ((commute (fun h ↦ hb (ab.mp h))).trans ab) (iff_of_true semiregular rfl)
    (iff_of_false (moving move) Bool.false_ne_true) i

assert_standard_axioms complete

open Code

/-- Detect down beats at maxima by deleting the diagonal bit in each maximal row. -/
theorem noBeat {c : Code}
    (h : allIdx (fun i r ↦ bit c.nonMaxMask i || !(c.rows.contains (r ^^^ 2 ^ i)))
      c.rows 0 = true)
    (x : c.Space) (hm : IsMax x) : ¬ IsDownBeatPoint x := by
  intro hx
  obtain ⟨y, hy, hg⟩ := hx
  have hn := (allIdx_points (P := fun z : c.Space ↦
    ¬ IsMax z ∨ (c.row z.val ^^^ 2 ^ z.val) ∉ c.rows)
    (fun z ↦ by simp [testBit_nonMaxMask z])).mp h x
  apply hn.resolve_left (not_not.mpr hm)
  have eq : c.row x.val ^^^ 2 ^ x.val = c.row y.val := by
    refine Nat.eq_of_testBit_eq fun i ↦ ?_
    rw [Nat.testBit_xor, Nat.testBit_two_pow]
    by_cases hi : x.val = i
    · subst i
      have hxx : (c.row x.val).testBit x.val = true := le_refl x
      have hxy : (c.row y.val).testBit x.val ≠ true := hy.not_ge
      simp [hxx, Bool.eq_false_iff.mpr hxy]
    · simp only [decide_eq_false hi, Bool.xor_false]
      apply Bool.eq_iff_iff.mpr
      constructor
      · intro hxi
        let z : c.Space := ⟨i, c.lt_of_testBit_row hxi⟩
        exact hg z (lt_of_le_of_ne (show z ≤ x from hxi) fun e ↦ hi (congrArg Space.val e.symm))
      · intro hyi
        let z : c.Space := ⟨i, c.lt_of_testBit_row hyi⟩
        exact (show z ≤ y from hyi).trans hy.le
  rw [eq, c.row_eq_getElem y.lt]
  exact List.getElem_mem _

end TopologyByExample.FinitePoset.SparseSemi
