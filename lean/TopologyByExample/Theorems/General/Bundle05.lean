/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Data.Nat.Factorial.Basic
public import TopologyByExample.Spaces.General.Bundle05
import all TopologyByExample.Spaces.General.Bundle05
import all TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.General.Bundle05`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.EndomorphismSeries
section _Consolidated_001

/-!
# Falling factorial series on arithmetic progression spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

theorem binary_uncountable : Uncountable (ℕ → Bool) := by
  constructor
  intro h
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  exact (Bool.not_eq_self _).mp (congrFun hn n).symm

private theorem step (n k : ℕ) : n.descFactorial (k+1) + k * n.descFactorial k =
    n * n.descFactorial k := by
  rw [Nat.descFactorial_succ, ← Nat.add_mul]
  by_cases h : k ≤ n
  · rw [Nat.sub_add_cancel h]
  simp [Nat.descFactorial_of_lt (Nat.lt_of_not_ge h)]

private theorem congr_desc {m n a : ℕ} (h : m ≡ n [MOD a]) (k : ℕ) :
    m.descFactorial k ≡ n.descFactorial k [MOD a] := by
  induction k with
  | zero => exact Nat.ModEq.refl _
  | succ k ih =>
    apply Nat.ModEq.add_right_cancel (ih.mul_left k)
    rw [step, step]
    exact h.mul ih

private def partialSum (b : ℕ → Bool) (n : ℕ) : ℕ → ℕ
  | 0 => 1
  | k+1 => partialSum b n k + (if b k then n.descFactorial (k+1) else 0)

private theorem stable (b : ℕ → Bool) (n k : ℕ) (h : n ≤ k) :
    partialSum b n k = partialSum b n n := by
  induction k, h using Nat.le_induction with
  | base => rfl
  | succ k h ih => rw [partialSum, ih, Nat.descFactorial_of_lt (Nat.lt_succ_of_le h)]; simp

private theorem congr_sum (b : ℕ → Bool) {m n a : ℕ} (h : m ≡ n [MOD a]) :
    partialSum b m m ≡ partialSum b n n [MOD a] := by
  rw [← stable b m (max m n) (le_max_left ..), ← stable b n (max m n) (le_max_right ..)]
  generalize max m n = k
  induction k with
  | zero => exact Nat.ModEq.refl _
  | succ k ih =>
    rw [partialSum, partialSum]
    apply ih.add
    split
    · exact congr_desc h _
    exact Nat.ModEq.refl _

open ArithProgSpace

private def series (M : ModulusSet) (b : ℕ → Bool) : C(ArithProgSpace M, ArithProgSpace M) where
  toFun x := mk (x.val * partialSum b x.val x.val) (by
    apply Nat.mul_pos x.val_pos
    generalize x.val = n
    suffices ∀ k, 0 < partialSum b n k from this _
    intro k
    induction k with
    | zero => exact Nat.one_pos
    | succ k ih => exact Nat.add_pos_left ih _)
  continuous_toFun := by
    apply continuous_def.mpr
    intro U hU
    apply ArithProgSpace.isOpen_iff.mpr
    intro x hx
    obtain ⟨a, ha, hc, hs⟩ := ArithProgSpace.isOpen_iff.mp hU _ hx
    refine ⟨a, ha, hc.of_dvd_right (dvd_mul_right _ _), fun y hy ↦ hs ?_⟩
    change y.val ≡ x.val [MOD a] at hy
    exact hy.mul (congr_sum b hy)

theorem uncountably_many (M : ModulusSet) : ¬CountableEndomorphisms (ArithProgSpace M) := by
  intro h
  have := h.out
  have := binary_uncountable
  suffices Function.Injective (series M) from not_countable this.countable
  intro b c he
  have aux (n : ℕ) (hn : 0 < n) : partialSum b n n = partialSum c n n :=
    Nat.eq_of_mul_eq_mul_left hn (congrArg val (DFunLike.congr_fun he (mk n hn)))
  funext k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    have prev : ∀ j ≤ k, partialSum b (k+1) j = partialSum c (k+1) j := by
      intro j hj
      induction j with
      | zero => rfl
      | succ j hj' => rw [partialSum, partialSum, hj' (by omega), ih j (by omega)]
    have hh := aux (k+1) (by omega)
    rw [partialSum, partialSum, prev k le_rfl, Nat.add_left_cancel_iff] at hh
    have hp := Nat.descFactorial_pos.mpr (le_refl (k+1))
    cases hb : b k <;> cases hc : c k <;> simp_all only [Bool.false_eq_true, ↓reduceIte] <;> omega


theorem golomb : ¬CountableEndomorphisms GolombSpace := uncountably_many golombModuli

theorem kirch : ¬CountableEndomorphisms KirchSpace := uncountably_many kirchModuli

end TopologyByExample.MoreEndomorphisms

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.IncidenceNeighbours
section _Consolidated_002

/-!
# Common blocks in the two incidence topologies

Two group points lie in a common block whenever their difference occurs in the
label set. Since the multiplicities distinguish inverse pairs, at most one
inverse pair can have multiplicity zero. For either topology, each block is
minimal among the infinite closed irreducible sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.Spaces.Incidence.Model

open HomeoGroups

variable (M : Model)

private theorem missing_finite : {d : M.G | pairs M.S d = ∅}.Finite := by
  let D := {d : M.G | pairs M.S d = ∅}
  rcases D.eq_empty_or_nonempty with h | ⟨d, hd⟩
  · change D.Finite
    rw [h]
    exact finite_empty
  have ne (g : M.G) (hg : g ∈ D) : g ≠ 1 := by
    rintro rfl
    obtain ⟨x, hx⟩ := M.labels.infinite.nonempty
    have hm : x ∈ pairs M.S 1 := ⟨hx, by simpa using hx⟩
    rw [show pairs M.S 1 = ∅ from hg] at hm
    exact hm
  refine ((finite_singleton d⁻¹).insert d).subset fun g hg ↦ ?_
  exact M.labels.distinguish g (ne g hg) d (ne d hd)
    (congrArg ncard ((show pairs M.S g = ∅ from hg).trans (Eq.symm hd)))

private theorem exceptional (x : M.Y) :
    {y : M.Y | ¬ ∃ i, x ∈ M.B i ∧ y ∈ M.B i}.Finite := by
  let d (y : M.Y) := (M.old x).val⁻¹ * (M.old y).val
  have hi : Function.Injective d := fun _ _ h ↦ Point.ext (mul_left_cancel h)
  refine (M.missing_finite.preimage hi.injOn).subset fun y hy ↦ ?_
  apply eq_empty_of_forall_notMem
  intro s hs
  apply hy
  refine ⟨(M.old x).val * s⁻¹, ?_, ?_⟩
  · change ((M.old x).val * s⁻¹)⁻¹ * (M.old x).val ∈ M.S
    simpa [mul_assoc] using hs.1
  · change ((M.old x).val * s⁻¹)⁻¹ * (M.old y).val ∈ M.S
    simpa [d, mul_assoc] using hs.2

private theorem irredY (i : M.G) : IsPreirreducible (M.B i) := by
  rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  have hi : (M.B i).Infinite := block_inf M.labels i
  have hf := ((M.open_iff.mp hu) i x hxu hx).union ((M.open_iff.mp hv) i y hyv hy)
  obtain ⟨z, hz, hn⟩ := (hi.sdiff hf).nonempty
  exact ⟨z, hz, by_contra fun he ↦ hn (Or.inl ⟨hz, he⟩),
    by_contra fun he ↦ hn (Or.inr ⟨hz, he⟩)⟩

/-- Each group point shares a minimal infinite closed irreducible subset
with all but finitely many points of the noncompact incidence space. -/
theorem neighboursY (x : M.Y) : {y | ¬ Neighbours x y}.Finite := by
  apply (M.exceptional x).subset
  intro y hy
  rintro ⟨i, hx, hy'⟩
  have hc : IsClosed (M.B i) :=
    isOpen_compl_iff.mp (M.original_open.mp (block_closed M.labels M.fc i).isOpen_compl).1
  apply hy
  refine ⟨M.B i, hc, M.irredY i, block_inf M.labels i, ?_, hx, hy'⟩
  intro C hC _ hi hs z hz
  by_contra hn
  have hf := M.open_iff.mp hC.isOpen_compl i z hn hz
  exact hi (hf.subset fun w hw ↦ ⟨hs hw, fun h ↦ h hw⟩)

/-- An irreducible set cannot meet both sides of a clopen cut. -/
theorem preconnectedY : PreconnectedSpace M.Y := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have h (V : Set M.Y) (hv : IsClopen V) (x : M.Y) (hx : x ∈ V) : Vᶜ.Finite := by
    apply (M.neighboursY x).subset
    intro y hy
    rintro ⟨B, _, hb, _, _, hxB, hyB⟩
    obtain ⟨_, _, hz, hz'⟩ := hb V Vᶜ hv.isOpen hv.compl.isOpen ⟨x, hxB, hx⟩ ⟨y, hyB, hy⟩
    exact hz' hz
  rcases U.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · exact Or.inl he
  right
  apply eq_univ_of_forall
  intro y
  by_contra hy
  have hf := h Uᶜ hu.compl y hy
  rw [compl_compl] at hf
  have : Infinite M.Y := inferInstanceAs (Infinite M.X)
  exact infinite_univ ((hf.union (h U hu x hx)).subset fun z _ ↦ em (z ∈ U))

/-- Any two nonempty open subsets of the noncompact incidence space meet. A nonempty open
set is infinite, so it contains a point sharing an irreducible block with a point of the
other open set. -/
instance preirreducibleSpace_Y : PreirreducibleSpace M.Y := by
  constructor
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  have hi : U.Infinite := by
    obtain ⟨d, hd⟩ := M.labels.infinite.nonempty
    let i := (M.old x).val * d⁻¹
    have hb : x ∈ M.B i := by
      change ((M.old x).val * d⁻¹)⁻¹ * (M.old x).val ∈ M.S
      simpa [mul_assoc] using hd
    intro hf
    exact (block_inf M.labels i) (((hu i x hx hb).union hf).subset fun a ha ↦
      (em (a ∈ U)).elim Or.inr fun hn ↦ Or.inl ⟨ha, hn⟩)
  obtain ⟨z, hz, hn⟩ := (hi.sdiff (M.neighboursY y)).nonempty
  obtain ⟨B, _, hr, _, _, hyB, hzB⟩ := not_not.mp hn
  obtain ⟨p, _, hp⟩ := hr U V hu hv ⟨z, hzB, hz⟩ ⟨y, hyB, hy⟩
  exact ⟨p, trivial, hp⟩

/-- Each group point shares a minimal infinite closed irreducible subset
with all but finitely many points of the ultrafilter incidence space. -/
theorem neighboursW (x : M.W (Fin 0)) : {y | ¬ Neighbours x y}.Finite := by
  rcases M.casesW _ x with ⟨x, rfl⟩ | ⟨i, _⟩
  · apply ((M.exceptional x).image (M.coreW (Fin 0))).subset
    intro y hy
    rcases M.casesW _ y with ⟨y, rfl⟩ | ⟨i, _⟩
    · refine ⟨y, ?_, rfl⟩
      rintro ⟨a, hx, hy'⟩
      apply hy
      refine ⟨M.blockW _ a, M.blockW_closed _ a, M.blockW_irred _ a, M.blockW_inf _ a, ?_,
        (M.coreW_mem _ x a).mpr hx, (M.coreW_mem _ y a).mpr hy'⟩
      intro C hc hr hi hs
      obtain ⟨b, hb⟩ := M.contains_blockW _ hi hc hr
      rwa [← M.blockW_antichain _ (hb.trans hs)]
    exact Fin.elim0 i
  exact Fin.elim0 i

end TopologyByExample.Spaces.Incidence.Model

end

end _Consolidated_002
