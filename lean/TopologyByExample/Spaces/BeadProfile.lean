/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BeadCovers
public import TopologyByExample.Spaces.BeadGeneration
public import TopologyByExample.Spaces.BeadVanish
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalProperties

/-!
# Chains with finitely many homeomorphism orbits

Translations suffice for the orbit bound on chains of finite spaces.
Positive-degree vanishing transfers along the chain, whereas any nonzero
group on the original space obstructs finite generation in the same degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.BeadChain

variable {X : Type*} (p : X)

/-- A countable union of countable copies and single links. -/
theorem countable [Countable X] : Countable (BeadChain p) := by
  let f : ℤ × Option X → BeadChain p
    | (i, none) => link i
    | (i, some x) => bead i x
  apply Function.Surjective.countable (f := f)
  rintro (i | ⟨i, x⟩)
  · exact ⟨(i, none), rfl⟩
  exact ⟨(i, some x), rfl⟩

private def shift (k : ℤ) : BeadChain p → BeadChain p
  | link i => link (i + k)
  | bead i x => bead (i + k) x

variable [TopologicalSpace X]

private theorem continuous_shift (k : ℤ) : Continuous (shift p k) := by
  refine continuous_def.mpr fun U h ↦ ⟨fun i ↦ h.1 (i + k), fun i hi ↦ ?_⟩
  obtain ⟨hl, hr⟩ := h.2 (i + k) hi
  change link (i - 1 + k) ∈ U ∧ link (i + k) ∈ U
  rw [show i - 1 + k = i + k - 1 by omega]
  exact ⟨hl, hr⟩

private def translate (k : ℤ) : BeadChain p ≃ₜ BeadChain p where
  toFun := shift p k
  invFun := shift p (-k)
  left_inv := by intro x; cases x <;> simp [shift]
  right_inv := by intro x; cases x <;> simp [shift]
  continuous_toFun := continuous_shift _ _
  continuous_invFun := continuous_shift _ _

/-- One copy and a single link meet every orbit. -/
theorem finitelyManyOrbits [Finite X] : FinitelyManyOrbitsSpace (BeadChain p) := by
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨insert (link 0) (range (bead 0)), (finite_range _).insert _, ?_⟩
  rintro (i | ⟨i, x⟩)
  · refine ⟨link 0, mem_insert _ _, translate p i, ?_⟩
    change link (0 + i) = (link i : BeadChain p)
    rw [zero_add]
  refine ⟨bead 0 x, mem_insert_of_mem _ (mem_range_self _), translate p i, ?_⟩
  change bead (0 + i) x = (bead i x : BeadChain p)
  rw [zero_add]

/-- At every point a block is a finite open neighbourhood. -/
theorem locallyFinite [Finite X] : LocallyFiniteSpace (BeadChain p) := by
  have hf (i : ℤ) : (block p i).Finite := ((finite_range _).insert _).insert _
  constructor
  rintro (i | ⟨i, x⟩)
  · exact ⟨_, (open_block p i).mem_nhds (by simp), hf i⟩
  exact ⟨_, (open_block p i).mem_nhds (by simp), hf i⟩

/-- Paths within the copies and jumps along consecutive links join the chain. -/
theorem pathConnected [h : PathPreconnectedSpace X] : PathConnectedSpace (BeadChain p) := by
  have toLink (z : BeadChain p) : Joined z (link 0) := by
    rcases z with i | ⟨i, x⟩
    · exact ((jump_right p i).joinedIn (mem_univ _) (mem_univ _)).joined.trans (joined_link p i)
    exact ((h.joined x p).map (inc p i).continuous).trans (joined_link p i)
  exact ⟨inferInstance, fun x y ↦ (toLink x).trans (toLink y).symm⟩

/-- Integral acyclicity is preserved. -/
theorem acyclic (h : AcyclicSpace X) : AcyclicSpace (BeadChain p) := by
  have := h.pathConnected
  refine ⟨pathConnected p, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ n => exact vanish p ℤ n (h.vanish _ hn)

/-- Rational acyclicity is preserved. -/
theorem rational (h : RationallyAcyclicSpace X) : RationallyAcyclicSpace (BeadChain p) := by
  have := h.pathConnected
  refine ⟨pathConnected p, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ n => exact vanish p ℚ n (h.vanish _ hn)

/-- Nonzero first homology obstructs finite generation of homology. -/
theorem not_fg_homology (h : ¬TrivialFirstHomologySpace X) :
    ¬FinitelyGeneratedHomologySpace (BeadChain p) :=
  fun hf ↦ h ⟨trivial_of_finite p ℤ 0 (hf.fg 1)⟩

/-- For a path connected original space, a nonabelian fundamental group suffices. -/
theorem not_fg_group [PathConnectedSpace X] (h : ¬AbelianFundamentalGroupSpace X) :
    ¬FinitelyGeneratedFundamentalGroupSpace (BeadChain p) := by
  intro hf
  have := subsingleton_of_fg p hf
  refine h ⟨fun x a b ↦ ?_⟩
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected (X := X) (x₀ := x) (x₁ := p)
  exact e.injective (Subsingleton.elim _ _)

end TopologyByExample.BeadChain
