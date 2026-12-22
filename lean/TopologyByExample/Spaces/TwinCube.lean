/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrataPower
public import TopologyByExample.Theorems.TwinDenseStrata
import TopologyByExample.Theorems.SeparationVariants
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# The Hilbert cube with two dense sets declared open

In the Hilbert cube the sequences that are eventually `0` and those that are eventually `1` form
disjoint dense sets. Declaring both open gives a second countable, metacompact, semiregular,
pseudocompact Hausdorff space which is not regular. It is injectively path connected and locally
so, and it is meagre in itself.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.TwinCube

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

/-- A constant sequence, or an alternating one. -/
def pattern : Option Bool → ℕ → I
  | some false => fun _ ↦ 0
  | some true => fun _ ↦ 1
  | none => fun k ↦ if k % 2 = 0 then 0 else 1

theorem disjoint_pattern {a b : Option Bool} (h : a ≠ b) :
    Disjoint (powerTail (pattern a)) (powerTail (pattern b)) := by
  refine disjoint_powerTail fun n ↦ ?_
  rcases a with _ | _ | _ <;> rcases b with _ | _ | _ <;> first
    | exact (h rfl).elim
    | (refine ⟨2 * n, by lia, ?_⟩; simp [pattern]; done)
    | (refine ⟨2 * n + 1, by lia, ?_⟩; simp [pattern, Nat.add_mod])

/-- The eventually zero and the eventually one sequences in the Hilbert cube. -/
def data : TwinDense (ℕ → I) where
  part i := powerTail (pattern (some i))
  disjoint := disjoint_pattern (by simp)
  dense_part _ := dense_powerTail _
  dense_rest := (dense_powerTail (pattern none)).mono fun _ hx h ↦
    let ⟨_, hi⟩ := mem_iUnion.1 h
    disjoint_left.1 (disjoint_pattern (Option.some_ne_none _).symm) hx hi

/-- The Hilbert cube with both dense sets declared open. -/
abbrev Space := data.Space

/-- A sequence whose tail set lies in a given stratum. -/
def target : TwinDense.Fork → ℕ → I
  | .stem => pattern none
  | .tine i => pattern (some i)

theorem powerTail_subset (p : TwinDense.Fork) :
    powerTail (target p) ⊆ data.strata.rank ⁻¹' {p} := by
  intro x hx
  cases p with
  | stem =>
    refine data.rank_eq_stem.2 fun h ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 h
    exact disjoint_left.1 (disjoint_pattern (Option.some_ne_none _).symm) hx hi
  | tine i => exact data.rank_eq_tine.2 hx

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ 0⟩

local instance : SemiregularSpace (ℕ → I) := semiregularSpace_of_regularSpace

theorem semiregularSpace : SemiregularSpace Space := inferInstance

theorem metacompactSpace : MetacompactSpace Space := inferInstance

instance : PathConnectedSpace Space :=
  have := DenseStrata.pathConnectedSpace powerTail_subset
  data.homeomorphStrata.symm.surjective.pathConnectedSpace data.homeomorphStrata.symm.continuous

instance : LocallyPathConnectedSpace Space :=
  have := DenseStrata.locPathConnectedSpace powerTail_subset
  data.homeomorphStrata.isOpenEmbedding.locallyPathConnectedSpace

theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space :=
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space :=
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := fun h ↦
  DenseStrata.not_hasCountableDispersionSet powerTail_subset
    (hasCountableDispersionSet_of_homeomorph data.homeomorphStrata h)

theorem not_regularSpace : ¬RegularSpace Space := data.not_regularSpace

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space := fun _ ↦
  data.strata.not_sigmaCompactSpace
    (data.homeomorphStrata.symm.isClosedEmbedding.sigmaCompactSpace)

theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  have hr : IsNowhereDense (data.forget ⁻¹' (⋃ i, data.part i)ᶜ) := by
    refine data.isClosed_rest.isNowhereDense_iff.2 (eq_empty_of_forall_notMem fun y hy ↦ ?_)
    obtain ⟨V, hV, hyV, hVs⟩ := data.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
    obtain ⟨z, hzV, hz⟩ := (data.dense_part true).inter_open_nonempty V hV ⟨_, hyV⟩
    exact hVs (data.forget.symm z) hzV (data.mem_star_rest (interior_subset hy) _)
      (mem_iUnion.2 ⟨true, hz⟩)
  have hs : ∀ (i : Bool) (m : ℕ), IsNowhereDense
      (data.forget ⁻¹' {x | ∀ k ≥ m, x k = pattern (some i) k}) := fun i m ↦ by
    have hc : IsClosed {x : ℕ → I | ∀ k ≥ m, x k = pattern (some i) k} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_apply k) continuous_const
    refine (hc.preimage data.continuous_forget).isNowhereDense_iff.2
      (eq_empty_of_forall_notMem fun y hy ↦ ?_)
    obtain ⟨V, hV, hyV, hVs⟩ := data.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
    obtain ⟨n, hn⟩ : data.forget y ∈ powerTail (pattern (some i)) := ⟨m, interior_subset hy⟩
    obtain ⟨z, hzV, hz, hzm⟩ := (dense_powerTail_diff (pattern (some i)) _ m).inter_open_nonempty
      V hV ⟨_, hyV⟩
    exact hzm (hVs (data.forget.symm z) hzV
      ((data.mem_star_part (i := i) ⟨n, hn⟩).2 hz))
  refine (hr.isMeagre.union (isMeagre_iUnion fun i ↦ isMeagre_iUnion fun m ↦
    (hs i m).isMeagre)).mono fun y _ ↦ ?_
  by_cases h : data.forget y ∈ ⋃ i, data.part i
  · obtain ⟨i, m, hm⟩ := mem_iUnion.1 h
    exact .inr (mem_iUnion₂.2 ⟨i, m, hm⟩)
  · exact .inl h

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp [Cardinal.mk_unitInterval]

end TopologyByExample.TwinCube
