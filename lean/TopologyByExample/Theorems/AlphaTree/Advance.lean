/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Patches
import all TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# Splitting a region into labelled successors

The α₄ selection is used here. In each region take an ultrafilter avoiding
all coverable subregions. The countable list associated with it lets us
put each successor beyond finitely many constraints. Thus a fixed test
will miss entire subtrees from some child onwards.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Obstruction

variable {X P : Type*} [TopologicalSpace X] [MetricSpace P]

/-- The two parts of a region shrink together, with no countable cover. -/
structure Region (x : X) (D : Set X) (B : P → Set X) where
  /-- Ground set of possible labels. -/
  points : Set X
  /-- Remaining test parameters. -/
  parameters : Set P
  /-- Only use points of the prescribed support. -/
  sub : points ⊆ D
  /-- Closed patches will yield test parameters on infinite branches. -/
  closed : IsClosed parameters
  /-- The parameter set is inhabited. -/
  nonempty : parameters.Nonempty
  /-- The remaining family has no countable cover on this region. -/
  large : ¬ Covered x D B points parameters

variable {x : X} {B : P → Set X} {f : ℕ → X}

/-- A labelled refinement avoiding the first m + 1 entries and
controlling the diameter of the parameter patch. -/
structure Step (f : ℕ → X) (R S : Region x (range f) B) (m k : ℕ) (ε : ℝ) : Prop where
  /-- Nested point sets. -/
  points : S.points ⊆ R.points
  /-- Nested parameter sets. -/
  parameters : S.parameters ⊆ R.parameters
  /-- A label from the child ground set. -/
  mem : f k ∈ S.points
  /-- Avoid the prescribed finite set, even if f repeats points. -/
  fresh : f k ∉ f '' Iic m
  /-- Every test left over contains this label. -/
  hit : ∀ p ∈ S.parameters, f k ∈ B p
  /-- Control on distances. -/
  dist_lt : ∀ p ∈ S.parameters, ∀ q ∈ S.parameters, dist p q < ε

variable [SecondCountableTopology P] [CompleteSpace P]

/-- At once choose all successors, imposing one bound on the label of
each, and avoiding each fixed test eventually. -/
theorem advance (h : SelectsOn .four x (range f)) (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) (R : Region x (range f) B)
    (m : ℕ → ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ (T : ℕ → Region x (range f) B) (k : ℕ → ℕ),
      (∀ n, Step f R (T n) (m n) (k n) ε) ∧
      ∀ p, ∀ᶠ n in atTop, Disjoint (T n).points (B p) := by
  obtain ⟨u, hu, hlarge⟩ := ultrafilter R.large
  have hp (U) (hU : U ∈ u) : U ∉ Tests.testFamily x (range f) :=
    fun h ↦ hlarge U hU (covered_test h)
  have hf (p) : B p ∈ Tests.testFamily x (range f) :=
    fun A ha hl ↦ (hb _ ha).mp hl p
  obtain ⟨E, he, hc⟩ := h.cover_away hp (fun K hk ↦ by
    have : CompleteSpace K := hk.completeSpace_coe
    infer_instance) B ho hf
  let U (n) := (R.points ∩ ⋂ j ≤ n, (E j)ᶜ) ∩ (f '' Iic (m n))ᶜ
  have hm (n) : U n ∈ u := by
    refine inter_mem (inter_mem hu ((biInter_mem (finite_Iic n)).mpr fun j _ ↦
      Ultrafilter.compl_mem_iff_notMem.mpr (he j))) (Ultrafilter.compl_mem_iff_notMem.mpr ?_)
    exact fun ht ↦ hp _ ht fun _ _ _ ↦ ((finite_Iic (m n)).image f).subset inter_subset_right
  have hsub (n) : U n ⊆ range f := inter_subset_left.trans (inter_subset_left.trans R.sub)
  have ex (n) : ∃ (S : Region x (range f) B) (k : ℕ),
      S.points = U n ∧ Step f R S (m n) k ε := by
    obtain ⟨d, hd, L, hl, hk, hn, ht, hv, hr⟩ :=
      shrink (hsub n) ho R.closed (hlarge _ (hm n)) hε
    obtain ⟨k, rfl⟩ := hsub n hd
    exact ⟨⟨U n, L, hsub n, hk, hn, ht⟩, k, rfl,
      ⟨fun _ hy ↦ hy.1.1, hl, hd, hd.2, hv, hr⟩⟩
  choose T k ht hs using ex
  refine ⟨T, k, hs, fun p ↦ ?_⟩
  obtain ⟨j, hj⟩ := hc p
  filter_upwards [eventually_ge_atTop j] with n hn
  rw [ht]
  exact disjoint_left.mpr fun _ hy h ↦ mem_iInter₂.mp hy.1.2 j hn (hj ⟨hsub n hy, h⟩)

end TopologyByExample.Alpha.Obstruction
