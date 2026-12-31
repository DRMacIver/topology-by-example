/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDualBlocks
public import TopologyByExample.Theorems.AlphaTwoDualCovers
public import TopologyByExample.Theorems.Subspaces.CompactTests
public import TopologyByExample.Theorems.SeparableCompressionMaps

/-!
# The compact-open character group of the diamond group

The dual has countable strong fan tightness but every compact subset is
finite. The cofinal compact blocks force nondiscreteness of the dual.
Both the dual and the full space of continuous maps to the two-element
group fail compact generation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.CompactDual

open TopologicalSpace

open DiamondGroup OrdinalCombinatorics CoverGames

variable (h : Diamond)

theorem countable_cover :
    ∃ V : Set (Set (Carrier h)), V.Countable ∧ Legal .compact V ∧
      (∀ U ∈ V, Kernel F U) ∧
      (¬∃ u : ℕ → Set (Carrier h), (∀ n, u n ∈ V) ∧
        ∀ K, IsCompact K → ∀ᶠ n in atTop, K ⊆ u n) ∧
      ∀ L : ℕ → Set (Carrier h), (∀ n, IsCompact (L n)) →
        ∃ K, IsCompact K ∧ ∀ n, ∃ U ∈ V, L n ⊆ U ∧ ¬K ⊆ U := by
  have := (strict h).strong.frechet
  obtain ⟨V,hc,hv,he⟩ := countable_kernels (kRothberger h).finite.countable (annihilate h)
  refine ⟨V,hc,hv,he,?_,fails_tests (precompact h) hv he⟩
  rintro ⟨u,hu,hg⟩
  exact no_gamma (precompact h) u (fun n ↦ he _ (hu n)) hg

theorem dual_group : AdmitsTopologicalGroupStructure (Dual h) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem dual_zero : ZeroDimensionalSpace (Dual h) := by
  have : ZeroDimensionalSpace C(Carrier h, F) := zero
  exact zeroDimensionalSpace_of_isInducing
    (ContinuousAddMonoidHom.isInducing_toContinuousMap (Carrier h) F)

theorem dual_fan : FanTightness .one (Dual h) :=
  FanTightness.of_isEmbedding (ContinuousAddMonoidHom.isEmbedding_toContinuousMap _ _)
    (fan (kRothberger h))

theorem dual_anti : AnticompactSpace (Dual h) := by
  have := (strict h).strong.frechet
  exact anti (precompact h)

theorem compression : SeparableCompression (Dual h) := by
  have := separable h
  obtain ⟨D,hD,hd⟩ := exists_countable_dense (Carrier h)
  have : Countable D := hD.to_subtype
  let r (f : Dual h) (x : D) := f x.val
  apply SeparableCompression.of_injection (f := r)
  · exact continuous_pi fun x ↦ continuous_eval_const x.val
  · intro f g he
    apply DFunLike.coe_injective
    exact hd.denseRange_subtypeVal.equalizer f.continuous g.continuous he

theorem not_discrete : ¬DiscreteTopology (Dual h) := by
  intro hd
  obtain ⟨W,hw,he⟩ :=
    (ContinuousAddMonoidHom.isInducing_toContinuousMap (Carrier h) F).isOpen_iff.mp
      (isOpen_discrete {0})
  have hz : (0 : Dual h).toContinuousMap ∈ W := by
    change (0 : Dual h) ∈ ContinuousAddMonoidHom.toContinuousMap ⁻¹' W
    rw [he]
    exact mem_singleton _
  obtain ⟨K,hk,heq⟩ := agree_basis (hw.mem_nhds hz)
  obtain ⟨m,hm,hmK⟩ := annihilate h K hk
  have hW : m ∈ ContinuousAddMonoidHom.toContinuousMap ⁻¹' W :=
    heq m.toContinuousMap (fun _ hx ↦ hmK _ hx)
  rw [he] at hW
  exact hm hW

theorem not_coherent : ¬CompactlyCoherentSpace (Dual h) := by
  intro hc
  have := dual_anti h
  exact not_discrete h CompactTests.anticompact_discrete

theorem ambient : FanTightness .one C(Carrier h, F) ∧
    ¬CompactlyCoherentSpace C(Carrier h, F) ∧ ¬CompactlyGeneratedSpace C(Carrier h, F) := by
  have hn : ¬CompactlyCoherentSpace C(Carrier h, F) := fun _ ↦ not_coherent h
    (Subspaces.kOne (ContinuousAddMonoidHom.isClosedEmbedding_toContinuousMap _ _))
  exact ⟨fan (kRothberger h),hn,fun _ ↦ hn inferInstance⟩

end TopologyByExample.Alpha.CompactDual
