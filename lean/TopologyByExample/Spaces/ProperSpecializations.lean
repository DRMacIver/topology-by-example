/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SeparationVariants

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Accumulation points from proper specializations

In a homogeneous space a single proper specialization supplies one at
every point. Thus every nonempty subset has an accumulation point.

For a rigid example take the disjoint union of the nonzero finite
multiples of ω in the lower-set topology. Each point specializes to its
successor. Every homeomorphism preserves ranks within the well-orders,
so the order types distinguish the components. Their indices give an
unbounded continuous real function.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
Extracted from `TopologyByExample.OpenProblems.Solutions.ProperSpecializations` by Gemini
(Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ProperSpecializations

open Topology.IsLowerSet

private theorem acc {X : Type} [TopologicalSpace X] {s : Set X} {x y : X} (hx : x ∈ s)
    (h : x ⤳ y) (hne : x ≠ y) : AccPt y (𝓟 s) := by
  apply accPt_iff_nhds.mpr
  intro U hu
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  exact ⟨x, ⟨hv (h.mem_open ho hy), hx⟩, hne⟩

private theorem t1_of_homogeneous {X : Type} [TopologicalSpace X] [HomogeneousSpace X]
    (h : ¬∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : T1Space X := by
  refine t1Space_iff_specializes_imp_eq.mpr ?_
  intro x y hxy
  by_contra hne
  apply h
  intro s hs
  obtain ⟨z, hz⟩ := hs.nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out x z
  exact ⟨e y, acc (he.symm ▸ hz : e x ∈ s) (hxy.map e.continuous) (e.injective.ne hne)⟩

/-- Lexicographic rank `ℕ ×ₗ ℕ`. -/
public abbrev Rank := ℕ ×ₗ ℕ

/-- Rigid scattered limit point compact non-pseudocompact poset space. -/
@[ext]
public structure X where
  /-- The row index. -/
  row : ℕ
  /-- The lexicographic rank within the row. -/
  rank : Rank
  bound : (ofLex rank).1 ≤ row

public instance instPartialOrder : PartialOrder X where
  le x y := x.row = y.row ∧ x.rank ≤ y.rank
  le_refl x := ⟨rfl, le_rfl⟩
  le_trans x y z h k := ⟨h.1.trans k.1, h.2.trans k.2⟩
  le_antisymm x y h k := X.ext h.1 (le_antisymm h.2 k.2)

public instance instTopologicalSpace : TopologicalSpace X := Topology.lowerSet _
public instance instIsLowerSet : Topology.IsLowerSet X := ⟨rfl⟩

private theorem rank_lt {x y : X} (h : x < y) : x.rank < y.rank :=
  lt_of_le_not_ge h.le.2 fun he ↦ h.not_ge ⟨h.le.1.symm, he⟩

private instance : WellFoundedLT X := (InvImage.wf X.rank wellFounded_lt).mono
  fun _ _ h ↦ rank_lt h

public instance instScatteredSpace : ScatteredSpace X := Topology.IsLowerSet.scatteredSpace

private theorem accumulating (s : Set X) (hs : s.Infinite) : ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨x, hx⟩ := hs.nonempty
  let y : X := ⟨x.row, toLex ((ofLex x.rank).1, (ofLex x.rank).2 + 1), x.bound⟩
  have h : x.rank < y.rank := Prod.Lex.right _ (Nat.lt_succ_self _)
  exact ⟨y, acc hx (specializes_iff_le.mpr (show x ≤ y from ⟨rfl, h.le⟩))
    (fun he ↦ h.ne (congrArg X.rank he))⟩

private theorem mono (e : X ≃ₜ X) : StrictMono e :=
  (show Monotone e from fun _ _ h ↦ specializes_iff_le.mp
    ((specializes_iff_le.mpr h).map e.continuous)).strictMono_of_injective e.injective

private theorem rank_le (e : X ≃ₜ X) (x : X) : x.rank ≤ (e x).rank := by
  induction x using WellFoundedLT.induction with
  | ind x ih =>
    by_contra! h
    have hb : (ofLex (e x).rank).1 ≤ (ofLex x.rank).1 := by
      rcases Prod.Lex.lt_iff.mp h with h | h
      · exact h.le
      · exact h.1.le
    let y : X := ⟨x.row, (e x).rank, hb.trans x.bound⟩
    have hy : y < x := lt_of_le_not_ge ⟨rfl, h.le⟩ (fun a ↦ h.not_ge a.2)
    exact (rank_lt (mono e hy)).not_ge (ih y hy)

private theorem rank_eq (e : X ≃ₜ X) (x : X) : (e x).rank = x.rank := by
  exact le_antisymm (by simpa using rank_le e.symm (e x)) (rank_le e x)

private theorem row_le (e : X ≃ₜ X) (x : X) : x.row ≤ (e x).row := by
  let y : X := ⟨x.row, toLex (x.row, 0), le_rfl⟩
  have hr : (e y).row = (e x).row := by
    rcases le_total y.rank x.rank with h | h
    · exact ((mono e).monotone (show y ≤ x from ⟨rfl, h⟩)).1
    · exact ((mono e).monotone (show x ≤ y from ⟨rfl, h⟩)).1.symm
  have h := (e y).bound
  rw [rank_eq, hr] at h
  exact h

public instance instRigidSpace : RigidSpace X where
  out e := by
    apply Homeomorph.ext
    intro x
    exact X.ext (le_antisymm (by simpa using row_le e.symm (e x)) (row_le e x)) (rank_eq e x)

public instance instSoberSpace : SoberSpace X where
  toT0Space := inferInstance
  sober {F} hi hc := by
    obtain ⟨x, hx, hmin⟩ := exists_minimal_of_wellFoundedLT (· ∈ F) hi.nonempty
    have ho (y : X) : IsOpen (Iic y) := isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic _)
    refine ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
    intro y hy
    obtain ⟨z, hz, hzx, hzy⟩ := hi.isPreirreducible _ _ (ho x) (ho y)
      ⟨x, hx, self_mem_Iic⟩ ⟨y, hy, self_mem_Iic⟩
    exact specializes_iff_mem_closure.mp (specializes_iff_le.mpr (le_trans (hmin hz hzx) hzy))

private theorem not_pseudo : ¬PseudocompactSpace X := by
  intro h
  let f : C(X, ℝ) := ⟨fun x ↦ x.row, continuous_def.mpr fun U _ ↦
    isOpen_iff_isLowerSet.mpr fun y x h hy ↦ by
      change (x.row : ℝ) ∈ U
      rw [show x.row = y.row from h.1]
      exact hy⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  exact hn.not_ge (hb (mem_range_self (f := f) ⟨n, toLex (0, 0), Nat.zero_le _⟩))

public section

/-- Every infinite subset of `X` has an accumulation point (limit point compact). -/
theorem limitPointCompact : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := accumulating

/-- `X` is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace X := not_pseudo

/-- `X` is nonempty. -/
instance instNonempty : Nonempty X := ⟨⟨0, toLex (0, 0), le_rfl⟩⟩

end

end TopologyByExample.ProperSpecializations
