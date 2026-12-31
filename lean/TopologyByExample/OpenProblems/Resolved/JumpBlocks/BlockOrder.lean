/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.JumpBlocks.BlockCode

/-!
# Lexicographic comparison with tournament tie breaking

Within a block, compare points by the tournament. The first pivot in that block makes
each such comparison stable when one point moves off the block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.JumpBlocks



variable {X : Type} [TopologicalSpace X] {B : Board X} {d : ℕ → X} {T : ℕ → Set X}
  {x y z : X}

/-- Compare blocks lexicographically, using the tournament within a block. -/
def Below (B : Board X) (d : ℕ → X) (T : ℕ → Set X) (x y : X) : Prop :=
  code B d T x < code B d T y ∨ (code B d T x = code B d T y ∧ B.lt x y)

/-- The strict comparison is asymmetric. -/
theorem Below.asymm (h : Below B d T x y) : ¬Below B d T y x := by
  rintro (h' | h') <;> rcases h with h | h
  · exact h.not_gt h'
  · exact h'.ne h.1.symm
  · exact h.ne h'.1.symm
  · exact B.asymm h.2 h'.2

namespace Board.System

variable (S : B.System d T) (hd : DenseRange d)
  (hj : ∀ ⦃x y⦄, B.Jump x y → x ∈ range d)

include S hd

/-- Tie breaking is transitive. -/
theorem below_trans (h : Below B d T x y) (h' : Below B d T y z) : Below B d T x z := by
  rcases h with h | ⟨e, h⟩ <;> rcases h' with h' | ⟨e', h'⟩
  · exact Or.inl (lt_trans h h')
  · exact Or.inl (h.trans_eq e')
  · exact Or.inl (e.trans_lt h')
  · exact Or.inr ⟨e.trans e', S.trans hd ((S.code_eq_iff hd).mp e) h h'⟩

/-- The linear order on the blocks with tournament tie breaking. -/
@[instance_reducible]
def order (S : B.System d T) (hd : DenseRange d) : LinearOrder X where
  le x y := x = y ∨ Below B d T x y
  lt := Below B d T
  le_refl _ := Or.inl rfl
  le_trans x y z h h' := by
    rcases h with rfl | h
    · exact h'
    rcases h' with rfl | h'
    · exact Or.inr h
    exact Or.inr (S.below_trans hd h h')
  le_antisymm x y h h' := h.resolve_right fun hb => by
    rcases h' with rfl | h'
    · exact hb.asymm hb
    exact hb.asymm h'
  lt_iff_le_not_ge x y := by
    refine ⟨fun hb => ⟨Or.inr hb, ?_⟩, ?_⟩
    · rintro (rfl | h)
      · exact hb.asymm hb
      exact hb.asymm h
    · rintro ⟨h, hh⟩
      exact h.resolve_left fun e => hh (Or.inl e.symm)
  le_total x y := by
    by_cases hx : x = y
    · exact Or.inl (Or.inl hx)
    rcases lt_trichotomy (code B d T x) (code B d T y) with h | h | h
    · exact Or.inl (Or.inr (Or.inl h))
    · rcases B.compare hx with hxy | hyx
      · exact Or.inl (Or.inr (Or.inr ⟨h, hxy⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨h.symm, hyx⟩))
    · exact Or.inr (Or.inr (Or.inl h))
  toDecidableLE := Classical.decRel _

include hj

/-- Inside a block, earlier scores remain unchanged near either end of a comparison. -/
theorem before_pivot (e : profile T x = profile T y) (hxy : B.lt x y) :
    ∃ n, profile T x = profile T (d n) ∧
      (∀ᶠ z in 𝓝 x, ∀ i < n, score B T (d i) z = score B T (d i) y) ∧
      (∀ᶠ z in 𝓝 y, ∀ i < n, score B T (d i) z = score B T (d i) x) := by
  classical
  have h := S.pivot hd hj e hxy
  let n := Nat.find h
  refine ⟨n, Nat.find_spec h, ?_, ?_⟩
  · refine (eventually_all_finite (Set.finite_Iio n)).mpr fun i hi => ?_
    have hne : profile T x ≠ profile T (d i) := Nat.find_min h hi
    filter_upwards [S.score_const hne] with z hz using hz.trans (S.score_eq hd e _)
  · refine (eventually_all_finite (Set.finite_Iio n)).mpr fun i hi => ?_
    have hne : profile T y ≠ profile T (d i) := fun h' => Nat.find_min h hi (e.trans h')
    filter_upwards [S.score_const hne] with z hz using hz.trans (S.score_eq hd e.symm _)

/-- Lower rays of the full order are open. -/
theorem lower_open (y : X) : IsOpen {x | Below B d T x y} := by
  refine isOpen_iff_mem_nhds.mpr fun x hx => ?_
  rcases hx with h | ⟨he, hxy⟩
  · filter_upwards [S.code_lower hd h] with z hz using Or.inl hz
  have e := (S.code_eq_iff hd).mp he
  obtain ⟨n, hn, hl, _⟩ := S.before_pivot hd hj e hxy
  have hy := e.symm.trans hn
  filter_upwards [hl, (B.lower y).mem_nhds hxy] with z hz hzy
  by_cases h : profile T z = profile T y
  · exact Or.inr ⟨(S.code_eq_iff hd).mpr h, hzy⟩
  have hzn := (S.uniform hd hy (Ne.symm h)).2.mp hzy
  have hne : profile T z ≠ profile T (d n) := fun h' => h (h'.trans hy.symm)
  exact Or.inl ⟨n, hz, (score_neg hne hzn).trans_eq (score_eq_zero B hy).symm⟩

/-- Upper rays of the full order are open. -/
theorem upper_open (x : X) : IsOpen {y | Below B d T x y} := by
  refine isOpen_iff_mem_nhds.mpr fun y hy => ?_
  rcases hy with h | ⟨he, hxy⟩
  · filter_upwards [S.code_upper hd h] with z hz using Or.inl hz
  have e := (S.code_eq_iff hd).mp he
  obtain ⟨n, hn, _, hr⟩ := S.before_pivot hd hj e hxy
  filter_upwards [hr, (B.upper x).mem_nhds hxy] with z hz hxz
  by_cases h : profile T x = profile T z
  · exact Or.inr ⟨(S.code_eq_iff hd).mpr h, hxz⟩
  have hnz := (S.uniform hd hn h).1.mp hxz
  have hne : profile T z ≠ profile T (d n) := fun h' => h (hn.trans h'.symm)
  exact Or.inl ⟨n, fun i hi => (hz i hi).symm, (score_eq_zero B hn).trans_lt (score_pos hne hnz)⟩

end Board.System

namespace Board.System

variable (S : B.System d T) (hd : DenseRange d)

include S hd in
/-- No point can be inserted into a jump of the original tournament. -/
theorem adjacent (h : B.Jump x y) (z : X) :
    ¬(Below B d T x z ∧ Below B d T z y) ∧ ¬(Below B d T y z ∧ Below B d T z x) := by
  have e := (S.code_eq_iff hd).mpr (S.same h)
  constructor
  · rintro ⟨h1, h2⟩
    have hz : code B d T x = code B d T z := by
      refine le_antisymm (h1.elim le_of_lt fun he => he.1.le) ?_
      exact (h2.elim le_of_lt fun he => he.1.le).trans e.ge
    exact (h.2 z).1 ⟨(h1.resolve_left hz.not_lt).2,
      (h2.resolve_left (hz.symm.trans e).not_lt).2⟩
  · rintro ⟨h1, h2⟩
    exact (S.below_trans hd h1 h2).asymm (Or.inr ⟨e, h.1⟩)

end Board.System

end TopologyByExample.OpenProblems.Resolved.JumpBlocks
