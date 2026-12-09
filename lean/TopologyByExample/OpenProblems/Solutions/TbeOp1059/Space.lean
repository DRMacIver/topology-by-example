/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Bases
public import TopologyByExample.OpenProblems.Solutions.TbeOp1059.Basic
public import TopologyByExample.Theorems.FortSpaces

/-!
# A nowhere separable compact space embedded in the Cantor cube

Let `Pt` be the power set of `ℕ` with the discrete topology. The countable power `Kc` of its
one-point compactification is a compact Hausdorff space that is nowhere separable. It embeds in
the Cantor cube `(ℕ → Bool) → Bool` by a continuous injection `hmap` whose values all vanish on
the eventually-false sequences: a point `x` is sent to the indicator of the set of codes of the
pairs `(i, P)` with `x i = P`, and no code is eventually false.

The space `Kc` is one of the nowhere separable compacta of weight at most continuum listed in §4.2
of I. Juhász, J. van Mill and L. Soukup, *Condensations with extra properties*, arXiv:2511.13850v1
(2025), an unrefereed preprint, read in full. The proofs here and the coding are the agents' own.
That points of `Pt` are isolated in the one-point compactification is
`TopologyByExample.FortSpaces.isOpen_singleton_coe`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- `Set ℕ` with the discrete topology. -/
def Pt : Type := Set ℕ

/-- A point of `Pt` viewed as a set of natural numbers. -/
def Pt.toSet (P : Pt) : Set ℕ := P

/-- The discrete topology on `Pt`. -/
instance : TopologicalSpace Pt := ⊥

/-- `Pt` is discrete. -/
instance : DiscreteTopology Pt := ⟨rfl⟩

/-- `Pt` is locally compact, being discrete. -/
instance : WeaklyLocallyCompactSpace Pt where
  exists_compact_mem_nhds x := ⟨{x}, isCompact_singleton, by simp [nhds_discrete]⟩

/-- The compact space: the countable power of the one-point compactification of `Pt`. -/
abbrev Kc : Type := ℕ → OnePoint Pt

example : CompactSpace Kc := inferInstance
example : T2Space Kc := inferInstance
example : Nonempty Kc := inferInstance

/-- `Pt` is uncountable, by Cantor's theorem. -/
theorem uncountable_Pt : ¬ (univ : Set Pt).Countable := by
  intro h
  obtain ⟨f, hf⟩ := h.exists_eq_range ⟨(∅ : Set ℕ), mem_univ _⟩
  refine Function.cantor_surjective (α := ℕ) f fun P => ?_
  have : (P : Pt) ∈ range f := hf ▸ mem_univ _
  exact this

/-- The singleton of a point of `Pt` is clopen in the one-point compactification. -/
theorem isClopen_singleton_coe (p : Pt) :
    IsClopen ({(p : OnePoint Pt)} : Set (OnePoint Pt)) :=
  ⟨isClosed_singleton, FortSpaces.isOpen_singleton_coe p⟩

/-- The one-point compactification of `Pt` is not separable. -/
theorem not_isSeparable_univ_onePoint : ¬ IsSeparable (univ : Set (OnePoint Pt)) := by
  rintro ⟨c, hc, hsub⟩
  have hmem : ∀ p : Pt, (p : OnePoint Pt) ∈ c := by
    intro p
    obtain ⟨y, hy, hyc⟩ := mem_closure_iff.1 (hsub (mem_univ (p : OnePoint Pt))) _
      (FortSpaces.isOpen_singleton_coe p) rfl
    rw [mem_singleton_iff.1 hy] at hyc
    exact hyc
  apply uncountable_Pt
  have : ((↑) : Pt → OnePoint Pt) ⁻¹' c = univ := eq_univ_of_forall hmem
  rw [← this]
  exact hc.preimage OnePoint.coe_injective

/-- No nonempty open subset of `Kc` is separable. -/
theorem nowhereSeparable_kc : NowhereSeparable Kc := by
  rintro V hV ⟨x, hx⟩ hsep
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hV x hx
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset I
  have himg : (fun y : Kc => y j) '' V = univ := by
    refine eq_univ_of_forall fun q => ⟨Function.update x j q, hIu fun a ha => ?_, by simp⟩
    have hne : a ≠ j := fun h => hj (h ▸ ha)
    rw [Function.update_of_ne hne]
    exact (hu a ha).2
  exact not_isSeparable_univ_onePoint (himg ▸ hsep.image (continuous_apply j))

open scoped Classical in
/-- Coding of `ℕ × Pt` into Cantor space. -/
noncomputable def code (q : ℕ × Pt) : ℕ → Bool := fun n =>
  if (Nat.unpair n).1 = 0 then true
  else if (Nat.unpair n).1 = 1 then decide ((Nat.unpair n).2 = q.1)
  else if (Nat.unpair n).1 = 2 then decide ((Nat.unpair n).2 ∈ q.2.toSet)
  else false

/-- The values of a code at the pairs with first coordinate `0`. -/
theorem code_pair_zero (q : ℕ × Pt) (j : ℕ) : code q (Nat.pair 0 j) = true := by
  simp [code]

open scoped Classical in
/-- The values of a code at the pairs with first coordinate `1`. -/
theorem code_pair_one (q : ℕ × Pt) (j : ℕ) : code q (Nat.pair 1 j) = decide (j = q.1) := by
  simp [code]

open scoped Classical in
/-- The values of a code at the pairs with first coordinate `2`. -/
theorem code_pair_two (q : ℕ × Pt) (j : ℕ) :
    code q (Nat.pair 2 j) = decide (j ∈ q.2.toSet) := by
  simp [code]

/-- Distinct pairs have distinct codes. -/
theorem code_injective : Injective code := by
  rintro ⟨i, P⟩ ⟨i', P'⟩ h
  have hi : i = i' := by
    have := congrFun h (Nat.pair 1 i)
    simpa [code_pair_one] using this
  have hP : P = P' := by
    change P.toSet = P'.toSet
    refine Set.ext fun j => ?_
    have := congrFun h (Nat.pair 2 j)
    simpa [code_pair_two] using this
  rw [hi, hP]

/-- No code is eventually false. -/
theorem code_not_mem_evZero (q : ℕ × Pt) : code q ∉ evZero := by
  rintro ⟨N, hN⟩
  have := hN (Nat.pair 0 N) (Nat.right_le_pair 0 N)
  rw [code_pair_zero] at this
  exact Bool.noConfusion this

open scoped Classical in
/-- The map from `Kc` to the Cantor cube: `hmap x` is the indicator of the set of codes of the
pairs `(i, P)` with `x i = P`. -/
noncomputable def hmap (x : Kc) (s : ℕ → Bool) : Bool :=
  if hs : s ∈ range code then
    decide (x (Classical.choose hs).1 = ((Classical.choose hs).2 : OnePoint Pt))
  else false

open scoped Classical in
/-- The value of `hmap x` at the code of `(i, P)`. -/
theorem hmap_code (x : Kc) (q : ℕ × Pt) :
    hmap x (code q) = decide (x q.1 = (q.2 : OnePoint Pt)) := by
  have hs : code q ∈ range code := mem_range_self q
  have hq : Classical.choose hs = q := code_injective (Classical.choose_spec hs)
  simp only [hmap, hs, dite_true, hq]

open scoped Classical in
/-- Testing whether a point of the one-point compactification equals a given point of `Pt` is
continuous. -/
theorem continuous_decide_eq_coe (P : Pt) :
    Continuous fun y : OnePoint Pt => decide (y = (P : OnePoint Pt)) := by
  have := (continuous_boolIndicator_iff_isClopen _).2 (isClopen_singleton_coe P)
  convert this using 2 with y
  simp [Set.boolIndicator]

/-- The map `hmap` is continuous. -/
theorem continuous_hmap : Continuous hmap := by
  refine continuous_pi fun s => ?_
  by_cases hs : s ∈ range code
  · obtain ⟨q, rfl⟩ := hs
    simp only [hmap_code]
    exact (continuous_decide_eq_coe q.2).comp (continuous_apply q.1)
  · simp only [hmap, hs, dite_false]
    exact continuous_const

/-- The map `hmap` is injective. -/
theorem hmap_injective : Injective hmap := by
  intro x x' h
  funext i
  have key : ∀ P : Pt, x i = (P : OnePoint Pt) ↔ x' i = (P : OnePoint Pt) := by
    intro P
    have := congrFun h (code (i, P))
    simpa [hmap_code] using this
  cases hx : x i with
  | infty =>
    cases hx' : x' i with
    | infty => rfl
    | coe P => exact absurd ((key P).2 hx') (by rw [hx]; exact OnePoint.infty_ne_coe P)
  | coe P => exact ((key P).1 hx).symm

/-- Every value of `hmap` vanishes on the eventually-false sequences. -/
theorem hmap_eq_false {s : ℕ → Bool} (hs : s ∈ evZero) (x : Kc) : hmap x s = false := by
  have hs' : s ∉ range code := by
    rintro ⟨q, rfl⟩
    exact code_not_mem_evZero q hs
  simp only [hmap, hs', dite_false]

end TopologyByExample.OpenProblems.Solutions.TbeOp1059
