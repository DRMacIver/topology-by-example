/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.UniformSpace.Uniformizable
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SeparationVariants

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
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ProperSpecializations

open FrontierMined Topology.IsLowerSet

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

private abbrev Rank := ℕ ×ₗ ℕ

@[ext]
private structure X where
  row : ℕ
  rank : Rank
  bound : (ofLex rank).1 ≤ row

private instance : PartialOrder X where
  le x y := x.row = y.row ∧ x.rank ≤ y.rank
  le_refl x := ⟨rfl, le_rfl⟩
  le_trans x y z h k := ⟨h.1.trans k.1, h.2.trans k.2⟩
  le_antisymm x y h k := X.ext h.1 (le_antisymm h.2 k.2)

private instance : TopologicalSpace X := Topology.lowerSet _
private instance : Topology.IsLowerSet X := ⟨rfl⟩

private theorem rank_lt {x y : X} (h : x < y) : x.rank < y.rank :=
  lt_of_le_not_ge h.le.2 fun he ↦ h.not_ge ⟨h.le.1.symm, he⟩

private instance : WellFoundedLT X := (InvImage.wf X.rank wellFounded_lt).mono
  fun _ _ h ↦ rank_lt h

private instance : ScatteredSpace X := Topology.IsLowerSet.scatteredSpace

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

private instance : RigidSpace X where
  out e := by
    apply Homeomorph.ext
    intro x
    exact X.ext (le_antisymm (by simpa using row_le e.symm (e x)) (row_le e x)) (rank_eq e x)

private instance : SoberSpace X where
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

/-- TBE-OP-7588. A topological group failing limit point compactness is functionally Hausdorff. -/
theorem op7588 : ¬Curated100Frontier7588 := by
  rintro ⟨Y, t, h, hf, ha⟩
  have : BihomogeneousSpace Y := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace Y := PolishSpaces.bihomogeneous_homogeneous
  have : T1Space Y := t1_of_homogeneous ha
  obtain ⟨g, hg⟩ := h.out
  let := IsTopologicalGroup.rightUniformSpace Y
  have : CompletelyRegularSpace Y := UniformSpace.toCompletelyRegularSpace
  exact hf inferInstance

/-- TBE-OP-8768. A homogeneous non-$T_1$ space is limit point compact. -/
theorem op8768 : ¬Curated100Frontier8768 := by
  rintro ⟨_, _, _, h, ht⟩
  exact ht (t1_of_homogeneous h)

/-- TBE-OP-8844. A homogeneous non-$T_0$ space is limit point compact. -/
theorem op8844 : ¬Curated100Frontier8844 := by
  rintro ⟨Y, _, _, h, ht⟩
  have : T1Space Y := t1_of_homogeneous h
  exact ht inferInstance

/-- TBE-OP-10171. Limit point compact and scattered, not pseudocompact. -/
theorem op10171 : Curated100Frontier10171 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

/-- TBE-OP-10337. Limit point compact and sober, not pseudocompact. -/
theorem op10337 : Curated100Frontier10337 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

/-- TBE-OP-10434. A limit point compact d-space that is not pseudocompact. -/
theorem op10434 : Curated100Frontier10434 := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  exact ⟨X, inferInstance, dSpace_of_wellFilteredSpace, accumulating, not_pseudo⟩

/-- TBE-OP-11120. Limit point compact and rigid, not pseudocompact. -/
theorem op11120 : Curated100Frontier11120 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

end

end TopologyByExample.OpenProblems.Solutions.ProperSpecializations
