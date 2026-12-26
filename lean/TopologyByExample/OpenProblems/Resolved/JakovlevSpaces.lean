/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.RankedSpace

/-!
# Jakovlev spaces under CH

Under the continuum hypothesis there is a Jakovlev space with `𝔠` points: a regular `T₁` space
with a partition into layers `L n` such that each point of `L n` has a compact countable open
neighbourhood whose other points lie in earlier layers, and each infinite subset of a layer has an
accumulation point. This is known, and is recorded in the survey of I. Juhász and W. Weiss in
*Open Problems in Topology II*, which asks for such spaces in ZFC. The layers are the sets of
points of equal rank in the space of `RankedSystem`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.JakovlevSpaces

open RankedSystem

/-- **TBE-OP-1725 under CH.** There is a Jakovlev space with `𝔠` points. -/
public theorem op1725_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    SetTheoreticFlagship.JakovlevSpaceContinuumZfc := by
  obtain ⟨I, _, _, S, N, hcard, hI, -, hN, hS⟩ := exists_system hCH
  let _ : TopologicalSpace I := (sys hN).topology
  have : (sys hN).Compatible := ⟨rfl⟩
  refine ⟨I, inferInstance, (sys hN).regularSpace fun m x y hy ↦
    (hN x).exists_disjoint (hN y) hy, ?_, hcard.trans hCH.symm, fun n ↦ {x | (N x).2 = n},
    fun m n hmn ↦ disjoint_left.mpr fun x hx hx' ↦ hmn (hx.symm.trans hx'),
    iUnion_eq_univ_iff.mpr fun x ↦ ⟨(N x).2, rfl⟩, fun n x hx ↦ ?_, fun n T hTn hT ↦ ?_⟩
  · have := t2Space hN
    infer_instance
  · refine ⟨(N x).1 0, (sys hN).isOpen 0 x, isCompact_nbhd hN x, (hN x).self 0,
      ((hI x).insert x).mono fun y hy ↦ ((hN x).le hy).eq_or_lt, ?_⟩
    rintro y ⟨hy, hyx⟩
    exact mem_iUnion₂.mpr ⟨(N y).2, (((hN x).lt hy hyx).2.trans_eq hx), rfl⟩
  · let e := hT.natEmbedding
    have hsub : (range fun k ↦ (e k).val) ⊆ T := range_subset_iff.mpr fun k ↦ (e k).property
    obtain ⟨y, hy⟩ := exists_acc hN hS (countable_range fun k ↦ (e k).val)
      (infinite_range_of_injective (Subtype.val_injective.comp e.injective))
      fun y hy ↦ (hTn (hsub hy)).le
    refine ⟨y, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
    obtain ⟨j, -, hj⟩ := ((sys hN).hasBasis y).mem_iff.mp hU
    obtain ⟨z, hz, hzy⟩ := (hy j).exists_notMem_finite (finite_singleton y)
    exact ⟨z, ⟨hj hz.1, hsub hz.2⟩, hzy⟩

/-- **TBE-OP-0183 under CH.** There is a Jakovlev space. -/
public theorem op0183_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    Opit2Ch18To37.JuhaszWeissExistsJakovlevSpaceZfc := by
  obtain ⟨X, _, h1, h2, h3, h4⟩ := op1725_of_ch hCH
  refine ⟨X, inferInstance, h1, h2, fun h ↦ ?_, h4⟩
  exact (aleph0_lt_continuum.trans_eq h3.symm).not_ge (mk_le_aleph0_iff.mpr h)

end TopologyByExample.OpenProblems.Resolved.JakovlevSpaces
