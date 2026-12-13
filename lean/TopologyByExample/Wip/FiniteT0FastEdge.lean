/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionQuillenCertificates
public import TopologyByExample.Slices.FiniteT0.Maps
public import Mathlib.Data.Fintype.Sum
import TopologyByExample.Slices.FiniteT0.Stong
import TopologyByExample.Slices.FiniteT0.HomologyBridge
import TopologyByExample.Slices.FiniteT0.ConstructionsSum
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Subdividing a cover relation

For a cover a ⋖ b replace the edge by a < p > q < b. The new vertices
remain above the strict predecessors of a and below the strict successors
of b. Removing the old comparison alone gives the cut order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

/-!
## Points forced into the eventual image of a fixed-point-free map

A point in the image of every fixed-point-free endomorphism belongs
to every sufficiently late image of each such map.
Such an endomorphism acts injectively on all these points at once.
A unique upper bound with sufficiently many forced predecessors then
gives a contradiction.
-/

public section

namespace TopologyByExample.FinitePoset

open Set Function

variable {X : Type} [PartialOrder X]

/-- Points in the image of every fixed-point-free endomorphism. -/
@[expose] def forced (X : Type) [PartialOrder X] : Set X :=
  {x | ∀ f : X → X, Monotone f → (∀ y, f y ≠ y) → x ∈ range f}

omit [PartialOrder X] in
private theorem repetition [Finite X] (f : X → X) :
    ∃ i k : ℕ, 0 < k ∧ ∀ x, f^[k] (f^[i] x) = f^[i] x := by
  obtain ⟨a, b, hne, he⟩ := Finite.exists_ne_map_eq_of_infinite (fun n : ℕ ↦ f^[n])
  wlog hab : a < b generalizing a b
  · exact this b a hne.symm he.symm (by omega)
  refine ⟨a, b - a, by omega, fun x ↦ ?_⟩
  rw [← iterate_add_apply, Nat.sub_add_cancel hab.le, ← he]

theorem injOn_forced [Finite X] (f : X → X) (hf : Monotone f) (hn : ∀ x, f x ≠ x) :
    InjOn f (forced X) := by
  obtain ⟨i, k, hk, he⟩ := repetition f
  let n := k * i
  have late : ∀ x, f^[n] x ∈ range f^[i] := by
    intro x
    have hi : i ≤ n := Nat.le_mul_of_pos_left i hk
    exact ⟨f^[n - i] x, by rw [← iterate_add_apply, Nat.add_sub_of_le hi]⟩
  have fixed : ∀ x ∈ range f^[i], f^[n] x = x := by
    rintro _ ⟨x, rfl⟩
    unfold n
    rw [iterate_mul]
    exact iterate_fixed (he x) i
  have mem : forced X ⊆ range f^[i] := by
    intro x hx
    have ng : ∀ y, f^[n] (f y) ≠ y := by
      intro y eq
      have hmem : y ∈ range f^[i] := eq ▸ late (f y)
      rw [← iterate_succ_apply, iterate_succ_apply', fixed y hmem] at eq
      exact hn y eq
    obtain ⟨y, rfl⟩ := hx (fun y ↦ f^[n] (f y)) ((hf.iterate n).comp hf) ng
    exact late (f y)
  intro x hx y hy eq
  have h (z : X) (hz : z ∈ forced X) : f^[k] z = z := by
    obtain ⟨w, rfl⟩ := mem hz
    exact he w
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  have heq := congrArg (f^[m]) eq
  rw [← iterate_succ_apply, ← iterate_succ_apply, ← hm, h x hx, h y hy] at heq
  exact heq

theorem orderFixedPointProperty_of_forced [Finite X] (z : X) (s : Set X)
    (hs : s ⊆ forced X) (hz : s ⊆ Iic z)
    (small : ∀ y, y ≠ z → (Iic y).ncard < s.ncard) : OrderFixedPointProperty X := by
  intro f hf
  by_contra h
  push Not at h
  exact (small (f z) (h z)).not_ge
    (ncard_le_ncard_of_injOn f (fun x hx ↦ hf x z (hz hx)) ((injOn_forced f hf h).mono hs))

assert_standard_axioms orderFixedPointProperty_of_forced

end TopologyByExample.FinitePoset

end

@[expose] public section

namespace TopologyByExample.FinitePoset.Edge

open Set

variable {X : Type} [PartialOrder X] {a b : X} (h : a ⋖ b)

/-- The same points with the comparison from a to b removed. -/
structure Cut (h : a ⋖ b) where
  /-- The original point. -/
  val : X

instance [Finite X] : Finite (Cut h) :=
  Finite.of_injective Cut.val (by rintro ⟨x⟩ ⟨y⟩ e; exact congrArg Cut.mk e)

instance : PartialOrder (Cut h) where
  le x y := x.val ≤ y.val ∧ (x.val = a → y.val ≠ b)
  le_refl x := ⟨le_rfl, fun ha hb ↦ h.1.ne (ha.symm.trans hb)⟩
  le_trans x y z u v := by
    refine ⟨u.1.trans v.1, fun ha hb ↦ ?_⟩
    have hy : y.val ≠ a := fun e ↦ v.2 e hb
    exact h.2 (lt_of_le_of_ne (le_trans ha.ge u.1) (Ne.symm hy))
      (lt_of_le_of_ne (le_trans v.1 hb.le) (u.2 ha))
  le_antisymm x y u v := congrArg Cut.mk (le_antisymm u.1 v.1)

/-- A two-point subdivision of a single edge. -/
inductive Stretch (h : a ⋖ b)
  | old (x : X)
  | peak
  | valley

namespace Stretch

variable {h}

/-- Comparisons across the subdivided edge. -/
def rel : Stretch h → Stretch h → Prop := by
  rintro (x | _ | _) (y | _ | _)
  · exact (⟨x⟩ : Cut h) ≤ (⟨y⟩ : Cut h)
  · exact x ≤ a
  · exact x < a
  · exact b < y
  · exact True
  · exact False
  · exact b ≤ y
  · exact True
  · exact True

theorem rel_trans {x y z : Stretch h} (u : rel x y) (v : rel y z) : rel x z := by
  cases x <;> cases y <;> cases z <;> simp only [rel] at *
  all_goals try first | exact u | exact v | exact u.trans v
  · exact le_trans u.1 v
  · exact lt_of_le_of_lt u.1 v
  · exact ⟨u.trans (h.1.le.trans v.le), fun _ ↦ v.ne'⟩
  · exact ⟨u.le.trans (h.1.le.trans v), fun e ↦ (u.ne e).elim⟩
  · exact u.le
  · exact lt_of_lt_of_le u v.1
  · exact (h.1.not_ge (u.le.trans v.le)).elim
  · exact u.trans v.1
  · exact v.le

instance : PartialOrder (Stretch h) where
  le := rel
  le_refl x := by cases x <;> simp only [rel]; exact le_rfl
  le_trans _ _ _ := rel_trans
  le_antisymm x y u v := by
    cases x <;> cases y <;> simp only [rel] at *
    · exact congrArg old (le_antisymm u.1 v.1)
    · exact (h.1.not_ge (v.le.trans u)).elim
    · exact (h.1.not_ge (v.trans u.le)).elim
    · exact (h.1.not_ge (u.le.trans v)).elim
    · exact (h.1.not_ge (u.trans v.le)).elim

instance [Finite X] : Finite (Stretch h) :=
  letI := Fintype.ofFinite X
  Finite.of_surjective (Sum.elim old (fun i ↦ if i then peak else valley) :
    X ⊕ Bool → Stretch h) (by
    rintro (x | _ | _)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr true, rfl⟩
    · exact ⟨.inr false, rfl⟩)

theorem old_injective : Function.Injective (old : X → Stretch h) := by
  intro x y e
  cases e
  rfl

variable (h)

/-- Send both interior points to the top of the original edge. -/
def fold : Stretch h →o X where
  toFun := by rintro (x | _ | _); exacts [x, b, b]
  monotone' := by
    rintro (x | _ | _) (y | _ | _) t
    · exact t.1
    · exact le_trans t h.1.le
    · exact le_trans (show x < a from t).le h.1.le
    · exact (show b < y from t).le
    · exact le_rfl
    · exact le_rfl
    · exact t
    · exact le_rfl
    · exact le_rfl

theorem start : (old a : Stretch h) ⋖ peak := by
  refine ⟨lt_iff_le_not_ge.mpr ⟨le_rfl, not_lt_of_ge h.1.le⟩, ?_⟩
  rintro (x | _ | _) u v
  · exact u.ne (congrArg old (le_antisymm u.le.1 v.le))
  · exact v.ne rfl
  · exact (lt_irrefl a (show a < a from u.le))

theorem finish : (valley : Stretch h) ⋖ old b := by
  refine ⟨lt_iff_le_not_ge.mpr ⟨le_rfl, not_lt_of_ge h.1.le⟩, ?_⟩
  rintro (x | _ | _) u v
  · exact v.ne (congrArg old (le_antisymm v.le.1 u.le))
  · exact (lt_irrefl b (show b < b from v.le))
  · exact u.ne rfl

end Stretch

end TopologyByExample.FinitePoset.Edge

end

/-!
## Weak equivalence under edge subdivision

Fold both added points to the upper endpoint. Only the principal ideal
at that endpoint has a preimage without an evident greatest point.
It is the union of two principal ideals meeting in a principal ideal.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.Edge

open Set Topology McCord.Realization

variable {X : Type} [PartialOrder X] [Finite X]

theorem twoIdeals (p q m : X) (cover : ∀ x, x ≤ p ∨ x ≤ q)
    (hp : m ≤ p) (hq : m ≤ q) (meet : ∀ x, x ≤ p → x ≤ q → x ≤ m) :
    ContractibleSpace (OfFinite X) := by
  classical
  let := Fintype.ofFinite X
  let : TopologicalSpace X := Topology.upperSet _
  have : Topology.IsUpperSet X := ⟨rfl⟩
  let f (x : X) := if x ≤ p then x else q
  let g (x : X) := if x ≤ p then x else m
  have hf : Monotone f := by
    intro x y h
    by_cases hy : y ≤ p
    · simpa only [f, ite_eq_left hy, ite_eq_left (h.trans hy)] using h
    have hq' := (cover y).resolve_left hy
    simp only [f, ite_eq_right hy]
    split
    · exact h.trans hq'
    · exact le_rfl
  have hg : Monotone g := by
    intro x y h
    by_cases hy : y ≤ p
    · simpa only [g, ite_eq_left hy, ite_eq_left (h.trans hy)] using h
    simp only [g, ite_eq_right hy]
    split
    · exact meet x (by assumption) (h.trans ((cover y).resolve_left hy))
    · exact le_rfl
  let F : C(X, X) := ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp hf⟩
  let G : C(X, X) := ⟨g, Topology.IsUpperSet.monotone_iff_continuous.mp hg⟩
  have h₁ : ∀ x, ContinuousMap.id X x ≤ F x := by
    intro x
    change x ≤ f x
    unfold f
    split
    · exact le_rfl
    · exact (cover x).resolve_left (by assumption)
  have h₂ : ∀ x, G x ≤ F x := by
    intro x
    change g x ≤ f x
    by_cases h : x ≤ p <;> simp [g, f, h, hq]
  have h₃ : ∀ x, G x ≤ ContinuousMap.const X p x := by
    intro x
    change g x ≤ p
    unfold g
    split <;> assumption
  have hc : ContractibleSpace X := (contractible_iff_id_nullhomotopic _).mpr
    ⟨p, (homotopicRel_of_le h₁).homotopic.symm.trans
      ((homotopicRel_of_le h₂).homotopic.trans (homotopicRel_of_le h₃).homotopic.symm)⟩
  have := (Homeomorph.contractibleSpace_iff
    (Topology.IsUpperSet.WithUpperSetHomeomorph (α := X))).mpr hc
  exact contractibleSpace_of_upperSet

namespace Stretch

variable {a b : X} (h : a ⋖ b)

private theorem exceptional : ContractibleSpace (OfFinite (fold h ⁻¹' Iic b)) := by
  apply twoIdeals (⟨peak, le_rfl⟩ : ↥(fold h ⁻¹' Iic b)) ⟨old b, le_rfl⟩ ⟨valley, le_rfl⟩
  · rintro ⟨x | _ | _, hx⟩
    · by_cases e : x = a
      · exact Or.inl e.le
      · exact Or.inr ⟨hx, fun h ↦ (e h).elim⟩
    · exact Or.inl le_rfl
    · exact Or.inl trivial
  · exact trivial
  · exact le_rfl
  · rintro ⟨x | _ | _, hx⟩ u v
    · exact lt_of_le_of_ne (show x ≤ a from u) (fun e ↦ v.2 e rfl)
    · exact (lt_irrefl b (show b < b from v)).elim
    · exact le_rfl

private theorem fibre (x : X) : ContractibleSpace (OfFinite (fold h ⁻¹' Iic x)) := by
  by_cases e : x = b
  · subst x
    exact exceptional h
  let z : ↥(fold h ⁻¹' Iic x) := ⟨old x, le_rfl⟩
  have top : ∀ y, y ≤ z := by
    rintro ⟨y | _ | _, hy⟩
    · exact ⟨hy, fun _ ↦ e⟩
    · exact lt_of_le_of_ne (show b ≤ x from hy) (Ne.symm e)
    · exact hy
  exact twoIdeals z z z (fun y ↦ Or.inl (top y)) le_rfl le_rfl (fun _ h _ ↦ h)

/-- The fold preserves the homotopy type of the order realization. -/
def equiv : ContinuousMap.HomotopyEquiv (OfFinite (Stretch h)) (OfFinite X) :=
  FibreTheorem.homotopyEquiv (fold h) (fibre h)

assert_standard_axioms equiv

end Stretch

end TopologyByExample.FinitePoset.Edge

end

/-!
## Cutting a subdivided edge at either end

After a cut, fold the two new vertices towards the attached end.
The principal fibres contract by the same two-ideal argument as for the uncut edge.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.Edge.Stretch

open Set McCord.Realization

variable {X : Type} [PartialOrder X] {a b : X} (h : a ⋖ b)

private def rightFold : Cut (start h) →o Cut h where
  toFun t := ⟨fold h t.val⟩
  monotone' := by
    rintro ⟨x | _ | _⟩ ⟨y | _ | _⟩ t
    · exact t.1
    · exact ⟨le_trans t.1 h.1.le, fun e _ ↦ t.2 (congrArg old e) rfl⟩
    · exact ⟨le_trans (show x < a from t.1).le h.1.le, fun e ↦
        ((show x < a from t.1).ne e).elim⟩
    · exact ⟨(show b < y from t.1).le, fun e ↦ (h.1.ne e.symm).elim⟩
    · exact le_rfl
    · exact le_rfl
    · exact ⟨t.1, fun e ↦ (h.1.ne e.symm).elim⟩
    · exact le_rfl
    · exact le_rfl

private def leftFold : Cut (finish h) →o Cut h where
  toFun := by rintro ⟨x | _ | _⟩; exacts [⟨x⟩, ⟨a⟩, ⟨a⟩]
  monotone' := by
    rintro ⟨x | _ | _⟩ ⟨y | _ | _⟩ t
    · exact t.1
    · exact ⟨t.1, fun _ ↦ h.1.ne⟩
    · exact ⟨(show x < a from t.1).le, fun _ ↦ h.1.ne⟩
    · exact ⟨h.1.le.trans (show b < y from t.1).le, fun _ ↦ (show b < y from t.1).ne'⟩
    · exact le_rfl
    · exact le_rfl
    · exact ⟨h.1.le.trans t.1, fun _ e ↦ t.2 rfl (congrArg old e)⟩
    · exact le_rfl
    · exact le_rfl

variable [Finite X]

private theorem rightFibre (z : Cut h) :
    ContractibleSpace (OfFinite (rightFold h ⁻¹' Iic z)) := by
  obtain ⟨x⟩ := z
  let y : ↥(rightFold h ⁻¹' Iic ⟨x⟩) := ⟨⟨old x⟩, le_refl (⟨x⟩ : Cut h)⟩
  by_cases e : x = b
  · subst x
    apply twoIdeals y ⟨⟨peak⟩, le_refl (⟨b⟩ : Cut h)⟩
      ⟨⟨valley⟩, le_refl (⟨b⟩ : Cut h)⟩
    · rintro ⟨⟨w | _ | _⟩, hw⟩
      · exact Or.inl ⟨hw, by simp [y]⟩
      · exact Or.inr le_rfl
      · exact Or.inl ⟨le_rfl, by simp⟩
    · exact ⟨le_rfl, by simp⟩
    · exact ⟨trivial, by simp⟩
    · rintro ⟨⟨w | _ | _⟩, hw⟩ u v
      · exact ⟨lt_of_le_of_ne (show w ≤ a from v.1) (fun e ↦ u.1.2 e rfl), by simp⟩
      · exact (lt_irrefl b (show b < b from u.1)).elim
      · exact le_rfl
  have top : ∀ w, w ≤ y := by
    rintro ⟨⟨w | _ | _⟩, hw⟩
    · exact ⟨hw, by simp [y]⟩
    · exact ⟨lt_of_le_of_ne (show b ≤ x from hw.1) (Ne.symm e), by simp⟩
    · exact ⟨hw.1, by simp⟩
  exact twoIdeals y y y (fun w ↦ Or.inl (top w)) le_rfl le_rfl (fun _ u _ ↦ u)

private theorem leftFibre (z : Cut h) :
    ContractibleSpace (OfFinite (leftFold h ⁻¹' Iic z)) := by
  obtain ⟨x⟩ := z
  let y : ↥(leftFold h ⁻¹' Iic ⟨x⟩) := ⟨⟨old x⟩, le_refl (⟨x⟩ : Cut h)⟩
  by_cases t : (⟨a⟩ : Cut h) ≤ ⟨x⟩ ∧ ¬ b < x
  · obtain ⟨ha, hn⟩ := t
    apply twoIdeals y ⟨⟨peak⟩, ha⟩ ⟨⟨old a⟩, ha⟩
    · rintro ⟨⟨w | _ | _⟩, hw⟩
      · exact Or.inl ⟨hw, by simp⟩
      · exact Or.inr le_rfl
      · exact Or.inr ⟨trivial, by simp⟩
    · exact ⟨ha, by simp⟩
    · exact ⟨le_rfl, by simp⟩
    · rintro ⟨⟨w | _ | _⟩, hw⟩ u v
      · exact ⟨⟨v.1, fun _ ↦ h.1.ne⟩, by simp⟩
      · exact (hn u.1).elim
      · exact (hn (lt_of_le_of_ne u.1 (Ne.symm (ha.2 rfl)))).elim
  have top : ∀ w, w ≤ y := by
    rintro ⟨⟨w | _ | _⟩, hw⟩
    · exact ⟨hw, by simp⟩
    · exact ⟨of_not_not (fun n ↦ t ⟨hw, n⟩), by simp⟩
    · have t : b < x := of_not_not (fun n ↦ t ⟨hw, n⟩)
      exact ⟨t.le, fun _ u ↦ t.ne (old_injective u.symm)⟩
  exact twoIdeals y y y (fun w ↦ Or.inl (top w)) le_rfl le_rfl (fun _ u _ ↦ u)

/-- Cutting at the start leaves the new vertices attached on the right. -/
def startEquiv : ContinuousMap.HomotopyEquiv (OfFinite (Cut (start h))) (OfFinite (Cut h)) :=
  FibreTheorem.homotopyEquiv (rightFold h) (rightFibre h)

/-- Cutting at the finish leaves the new vertices attached on the left. -/
def finishEquiv : ContinuousMap.HomotopyEquiv (OfFinite (Cut (finish h))) (OfFinite (Cut h)) :=
  FibreTheorem.homotopyEquiv (leftFold h) (leftFibre h)

assert_standard_axioms startEquiv
assert_standard_axioms finishEquiv

end TopologyByExample.FinitePoset.Edge.Stretch

end

/-!
## Critical edges force both endpoints

If an endomorphism misses either endpoint, it is still monotone after
cutting the edge. A rationally acyclic cut therefore forces both endpoints
into the image of every fixed-point-free endomorphism.
-/

public section

namespace TopologyByExample.FinitePoset.Edge

open Set Topology

variable {X : Type} [PartialOrder X] {a b : X} {h : a ⋖ b}

/-- An edge whose removal gives a rationally acyclic space. -/
@[expose] def Critical (h : a ⋖ b) : Prop := RationallyAcyclicSpace (WithUpperSet (Cut h))

variable [Finite X]

theorem Critical.ends (hc : Critical h) : a ∈ forced X ∧ b ∈ forced X := by
  let : TopologicalSpace (Cut h) := Topology.upperSet _
  have : Topology.IsUpperSet (Cut h) := ⟨rfl⟩
  have := t0Space_of_isUpperSet (α := Cut h)
  have : RationallyAcyclicSpace (Cut h) :=
    (SameWeakHomotopyCoordinates.of_homeomorph
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := Cut h)) .rationallyAcyclic rfl).mp hc
  have fp : OrderFixedPointProperty (Cut h) := fixedPointProperty_iff.mp
    (FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace (Cut h))
  have hit (f : X → X) (hf : Monotone f) (hn : ∀ x, f x ≠ x) :
      a ∈ range f ∧ b ∈ range f := by
    by_contra he
    let g : Cut h → Cut h := fun x ↦ ⟨f x.val⟩
    obtain ⟨x, hx⟩ := fp g (fun x y t ↦
      ⟨hf t.1, fun u v ↦ he ⟨⟨x.val, u⟩, ⟨y.val, v⟩⟩⟩)
    exact hn x.val (congrArg Cut.val hx)
  exact ⟨fun f hf hn ↦ (hit f hf hn).1, fun f hf hn ↦ (hit f hf hn).2⟩

theorem Critical.start (hc : Critical h) : Critical (Stretch.start h) :=
  (sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations (Stretch.startEquiv h)
    .rationallyAcyclic rfl).mpr hc

theorem Critical.finish (hc : Critical h) : Critical (Stretch.finish h) :=
  (sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations (Stretch.finishEquiv h)
    .rationallyAcyclic rfl).mpr hc

assert_standard_axioms Critical.ends
assert_standard_axioms Critical.start
assert_standard_axioms Critical.finish

end TopologyByExample.FinitePoset.Edge

end

/-!
## Subdivision preserves a second critical edge

Cutting another edge commutes with subdivision when their upper endpoints
differ and neither edge starts where the other ends.
-/

public section

namespace TopologyByExample.FinitePoset.Edge

open Topology Stretch

variable {X : Type} [PartialOrder X] {a b c d : X} (h : a ⋖ b) (k : c ⋖ d)
    (hd : d ≠ b)

include h k hd in
theorem lift : (old c : Stretch h) ⋖ old d := by
  refine ⟨lt_of_le_of_ne ⟨k.1.le, fun _ ↦ hd⟩ (fun e ↦ k.1.ne (old_injective e)), ?_⟩
  rintro (x | _ | _) u v
  · exact k.2 (lt_of_le_of_ne u.le.1 (fun e ↦ u.ne (congrArg old e)))
      (lt_of_le_of_ne v.le.1 (fun e ↦ v.ne (congrArg old e)))
  · exact k.2 (lt_of_le_of_lt u.le h.1) (show b < d from v.le)
  · exact k.2 (show c < a from u.le) (lt_of_lt_of_le h.1 v.le)

include h k hd in
private theorem other : (⟨a⟩ : Cut k) ⋖ ⟨b⟩ := by
  refine ⟨lt_of_le_of_ne ⟨h.1.le, fun _ ↦ Ne.symm hd⟩ (fun e ↦ h.1.ne
    (congrArg Cut.val e)), ?_⟩
  rintro ⟨x⟩ u v
  exact h.2 (lt_of_le_of_ne u.le.1 (fun e ↦ u.ne (congrArg Cut.mk e)))
    (lt_of_le_of_ne v.le.1 (fun e ↦ v.ne (congrArg Cut.mk e)))

variable (hc : c ≠ b) (ha : d ≠ a)

private def swap (hc : c ≠ b) (ha : d ≠ a) : Cut (lift h k hd) ≃o Stretch (other h k hd) where
  toFun := by rintro ⟨x | _ | _⟩; exacts [old ⟨x⟩, peak, valley]
  invFun := by rintro (x | _ | _); exacts [⟨old x.val⟩, ⟨peak⟩, ⟨valley⟩]
  left_inv := by rintro ⟨x | _ | _⟩ <;> rfl
  right_inv := by rintro (x | _ | _) <;> rfl
  map_rel_iff' := by
    rintro ⟨x | _ | _⟩ ⟨y | _ | _⟩
    · change ((x ≤ y ∧ (x = c → y ≠ d)) ∧
        ((⟨x⟩ : Cut k) = ⟨a⟩ → (⟨y⟩ : Cut k) ≠ ⟨b⟩)) ↔
        ((x ≤ y ∧ (x = a → y ≠ b)) ∧
        ((old x : Stretch h) = old c → (old y : Stretch h) ≠ old d))
      simp only [Cut.mk.injEq, old.injEq, ne_eq]
      exact ⟨fun t ↦ ⟨⟨t.1.1, t.2⟩, t.1.2⟩, fun t ↦ ⟨⟨t.1.1, t.2⟩, t.1.2⟩⟩
    · exact ⟨fun t ↦ ⟨t.1, by simp⟩, fun t ↦ ⟨t.1, fun _ ↦ Ne.symm ha⟩⟩
    · change (⟨x⟩ : Cut k) < ⟨a⟩ ↔ (x < a ∧ _)
      rw [lt_iff_le_and_ne]
      exact ⟨fun t ↦ ⟨lt_of_le_of_ne t.1.1 (fun e ↦ t.2 (congrArg Cut.mk e)), by simp⟩,
        fun t ↦ ⟨⟨t.1.le, fun _ ↦ Ne.symm ha⟩, fun e ↦ t.1.ne (congrArg Cut.val e)⟩⟩
    · change (⟨b⟩ : Cut k) < ⟨y⟩ ↔ (b < y ∧ _)
      rw [lt_iff_le_and_ne]
      exact ⟨fun t ↦ ⟨lt_of_le_of_ne t.1.1 (fun e ↦ t.2 (congrArg Cut.mk e)), by simp⟩,
        fun t ↦ ⟨⟨t.1.le, fun e ↦ (hc e.symm).elim⟩, fun e ↦ t.1.ne (congrArg Cut.val e)⟩⟩
    · exact ⟨fun _ ↦ le_rfl, fun _ ↦ le_rfl⟩
    · exact ⟨fun t ↦ False.elim t, fun t ↦ t.1⟩
    · exact ⟨fun t ↦ ⟨t.1, by simp⟩, fun t ↦ ⟨t.1, fun e ↦ (hc e.symm).elim⟩⟩
    · exact ⟨fun _ ↦ ⟨trivial, by simp⟩, fun _ ↦ trivial⟩
    · exact ⟨fun _ ↦ le_rfl, fun _ ↦ le_rfl⟩

private def homeo {Y : Type} [PartialOrder Y] (e : X ≃o Y) :
    WithUpperSet X ≃ₜ WithUpperSet Y := by
  letI : TopologicalSpace X := Topology.upperSet _
  letI : TopologicalSpace Y := Topology.upperSet _
  haveI : Topology.IsUpperSet X := ⟨rfl⟩
  haveI : Topology.IsUpperSet Y := ⟨rfl⟩
  exact (Topology.IsUpperSet.WithUpperSetHomeomorph (α := X)).trans
    (e.toHomeomorphOfIsUpperSet.trans
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := Y)).symm)

include hc ha in
theorem Critical.lift [Finite X] (hk : Critical k) : Critical (Edge.lift h k hd) :=
  ((SameWeakHomotopyCoordinates.of_homeomorph (homeo (swap h k hd hc ha))).trans
    (sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations
      (Stretch.equiv (other h k hd))) .rationallyAcyclic rfl).mpr hk

assert_standard_axioms Critical.lift

end TopologyByExample.FinitePoset.Edge

end
