/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.ZMod.Defs
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Theorems.Consolidated.GeneralLayer002
public import TopologyByExample.Theorems.Consolidated.GeneralLayer003
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.LinearHomeomorphisms

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedHomeomorphismsPart03`

Consolidated from 46 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5041.lean
section _Consolidated_001

/-!
# TBE-OP-5041: bihomogeneous, not a topological group, not connected

We prove
`HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA`.
The witness is the disjoint sum `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`, which is bihomogeneous,
disconnected, and not Hausdorff (hence admits no topological group structure). A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5041

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5041 holds, witnessed by `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA :=
  ⟨CofinitePair.Sp, inferInstance, CofinitePair.not_admitsGroup, CofinitePair.bihomogeneous,
    CofinitePair.not_preconnected, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5041

end
end _Consolidated_001

-- Source: TbeOp5044.lean
section _Consolidated_002

/-!
# TBE-OP-5044: bihomogeneous, not strongly 2-homogeneous, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E`.
The witness is the disjoint sum `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`, which is bihomogeneous,
not strongly 2-homogeneous, and not Hausdorff (hence not metrizable). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5044

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5044 holds, witnessed by `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E :=
  ⟨CofinitePair.Sp, inferInstance, CofinitePair.bihomogeneous, CofinitePair.not_metrizable,
    CofinitePair.not_s2h, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5044

end
end _Consolidated_002

-- Source: TbeOp5045.lean
section _Consolidated_003

/-!
# TBE-OP-5045: strongly 2-homogeneous, Hausdorff, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable`.
The witness is the continuum power `RealsContinuumPower := unitInterval → ℝ`. It is a Hausdorff
real topological vector space whose coordinate projections separate points, so it is strongly
2-homogeneous via `LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual`, and it
fails first countability and hence is not metrizable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5045

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

private theorem separatingDual_realsContinuumPower : SeparatingDual ℝ RealsContinuumPower := by
  refine ⟨fun x hx ↦ ?_⟩
  by_contra h
  push Not at h
  exact hx (funext fun i ↦ h (ContinuousLinearMap.proj (R := ℝ) i))

/-- TBE-OP-5045 holds, witnessed by `RealsContinuumPower`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable := by
  have _ : SeparatingDual ℝ RealsContinuumPower := separatingDual_realsContinuumPower
  exact ⟨RealsContinuumPower, inferInstance,
    not_metrizableSpace_of_not_firstCountable RealsContinuumPower.not_firstCountableTopology,
    LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual RealsContinuumPower,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5045

end
end _Consolidated_003

-- Source: TbeOp5055.lean
section _Consolidated_004

/-!
# TBE-OP-5055: compact, not compact-open topological homeomorphism group, no fixed-point property

We prove
`HomeomorphismGroupsRowMUA3x042NotCompactOpenHomeoGroupAndNotHomeomorphismHB3F264`.
The witness is `P ⊕ P`, where `P := CompactT1NonCompactOpenHomeoSpace.Point`. It is compact and
`T₁`, its homeomorphism group is not compact-open topological (by reflection to the left summand),
and swapping the two summands is a fixed-point-free autohomeomorphism. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5055

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

private abbrev P : Type := TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

private theorem not_hfpp_sum : ¬HomeomorphismFixedPointProperty (P ⊕ P) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm P P)
  cases x with
  | inl a => exact Sum.inr_ne_inl hx
  | inr a => exact Sum.inl_ne_inr hx

/-- TBE-OP-5055 holds, witnessed by `P ⊕ P` for `P := CompactT1NonCompactOpenHomeoSpace.Point`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x042NotCompactOpenHomeoGroupAndNotHomeomorphismHB3F264 :=
  ⟨P ⊕ P, inferInstance, inferInstance,
    not_compactOpenHomeoGroup_sum_left
      TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.inversion_fails,
    not_hfpp_sum, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5055

end
end _Consolidated_004

-- Source: TbeOp5068.lean
section _Consolidated_005

/-!
# TBE-OP-5068: bihomogeneous, not strongly locally homogeneous, not compact

We prove
`HomeomorphismGroupsRowMUA3x055BihomogeneousAndNotStronglyLocallyHomogeneoH09EA65`.
The witness is the additive topological group `ℝ × ℚ`. It is bihomogeneous via `z ↦ x + y - z`,
non-compact, and fails strong local homogeneity because any homeomorphism supported in
`(-1, 1) × ℚ` fixes `(2, 0)` and hence preserves the connected component `ℝ × {0}` of `(0, 0)`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5068

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5068 holds, witnessed by `ℝ × ℚ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x055BihomogeneousAndNotStronglyLocallyHomogeneoH09EA65 :=
  ⟨RealRat.Sp, inferInstance, RealRat.bihomogeneous, RealRat.not_compact, RealRat.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5068

end
end _Consolidated_005

-- Source: TbeOp5075.lean
section _Consolidated_006

/-!
# TBE-OP-5075: a disconnected strongly 2-homogeneous `T₀` space with no group structure

We prove `HomeomorphismGroupsRowMUA3x062Strongly2HomogeneousAndNotAdmitsTopologicalH64B678`:
there exists a disconnected strongly 2-homogeneous `T₀` space admitting no topological group
structure.

Witness: the Sorgenfrey line `SorgenfreyLine`. It is first-countable, Hausdorff, and not
metrizable, so by Birkhoff-Kakutani it admits no topological group structure. The half-open
interval `[0, 1)` is a nontrivial proper clopen subset, so it is not connected. Translations
`x ↦ x + (b - a)` are homeomorphisms (since addition is continuous), making `SorgenfreyLine`
homogeneous; being zero-dimensional and Hausdorff, it is strongly 2-homogeneous by clopen swap.

Standard construction; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5075

private theorem not_preconnected : ¬PreconnectedSpace SorgenfreyLine := by
  intro h
  have hclop : IsClopen (Ico (0 : SorgenfreyLine) 1) := SorgenfreyLine.isClopen_Ico 0 1
  rcases isClopen_iff.1 hclop with h0 | h1
  · have hmem : (0 : SorgenfreyLine) ∈ Ico (0 : SorgenfreyLine) 1 := ⟨le_rfl, zero_lt_one⟩
    rw [h0] at hmem
    exact hmem
  · have hmem : (1 : SorgenfreyLine) ∈ Ico (0 : SorgenfreyLine) 1 := h1 ▸ mem_univ _
    exact (lt_irrefl (1 : SorgenfreyLine)) hmem.2

private theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace SorgenfreyLine :=
  stronglyTwoHomogeneousSpace_of_zeroDimensional_homogeneous fun a b ↦
    ⟨Homeomorph.addRight (b - a), by simp only [Homeomorph.coe_addRight, add_sub_cancel]⟩

/-- Solution to TBE-OP-5075. -/
theorem proved : HomeomorphismGroupsRowMUA3x062Strongly2HomogeneousAndNotAdmitsTopologicalH64B678 :=
  ⟨SorgenfreyLine, inferInstance,
    not_admitsTopologicalGroupStructure_of_firstCountable_not_metrizable
      SorgenfreyLine.not_metrizableSpace,
    not_preconnected, stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5075

end
end _Consolidated_006

-- Source: TbeOp5082.lean
section _Consolidated_007

/-!
# TBE-OP-5082: compact Hausdorff, uncountable homeomorphism group, infinitely many orbits

We prove
`HomeomorphismGroupsRowMUA4x069NotCountableHomeomorphismGroupAndNotFinitelH8EA109`.
The witness is `RigidDendrite ⊕ Circle`. Both summands are compact and Hausdorff, and every
autohomeomorphism preserves the two connected non-homeomorphic summands. Thus `RigidDendrite`
contributes infinitely many orbits and `Circle` contributes an uncountable homeomorphism group.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5082

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5082 holds, witnessed by `RigidDendrite ⊕ Circle`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x069NotCountableHomeomorphismGroupAndNotFinitelH8EA109 :=
  have : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  ⟨DendriteCircle.Sp, inferInstance, inferInstance, DendriteCircle.not_countableHomeo,
    DendriteCircle.not_finitelyManyOrbits, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5082

end
end _Consolidated_007

-- Source: TbeOp5083.lean
section _Consolidated_008

/-!
# TBE-OP-5083: uncountable homeomorphism group, strongly 2-homogeneous, fixed-point property

We prove
`HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268`.
The witness is the real projective plane `RealProjectivePlane`. It has the fixed-point property
(hence the homeomorphism fixed-point property), is strongly 2-homogeneous via `PGL(3, ℝ)`, and
is an infinite compact Hausdorff homogeneous space, hence has an uncountable homeomorphism group.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5083

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5083 holds, witnessed by `RealProjectivePlane`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268 :=
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  ⟨RealProjectivePlane, inferInstance, RP2.not_countableHomeo, RP2.hfpp,
    RP2.stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5083

end
end _Consolidated_008

-- Source: TbeOp5092.lean
section _Consolidated_009

/-!
# TBE-OP-5092: bihomogeneous, not a topological group, not compact, metrizable

We prove
`HomeomorphismGroupsRowMUA4x079BihomogeneousAndNotAdmitsTopologicalGroupStH92BAF0`.
The witness is `RealProjectivePlane × ℕ` (with `ℕ` discrete). It is metrizable, non-compact, and
bihomogeneous. It admits no topological group structure because the connected component of the
identity would be a topological group homeomorphic to `RealProjectivePlane`, contradicting that
`RealProjectivePlane` admits no topological group structure. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5092

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5092 holds, witnessed by `RealProjectivePlane × ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x079BihomogeneousAndNotAdmitsTopologicalGroupStH92BAF0 :=
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  ⟨RealProjectivePlane × ℕ, inferInstance, RP2.prodNat_not_admitsGroup, RP2.prodNat_bihomogeneous,
    RP2.prodNat_not_compact, RP2.prodNat_metrizable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5092

end
end _Consolidated_009

-- Source: TbeOp5100.lean
section _Consolidated_010

/-!
# TBE-OP-5100: a non-compact strongly 2-homogeneous compact-open `T₀` space with no group structure

We prove `HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1`:
there exists a non-compact `T₀` space that admits no topological group structure, is strongly
2-homogeneous, and has a compact-open topological homeomorphism group.

Witness: the long line `LongLine`. It is non-compact, first-countable, Hausdorff, and not
perfectly normal (hence not metrizable), so by Birkhoff-Kakutani it admits no topological group
structure. It is locally compact, locally connected (open intervals form a connected open basis),
and Hausdorff, so `Homeo(LongLine)` is a topological group in the compact-open topology by Arens's
theorem. For strong 2-homogeneity, an order-reversing involution handles orientation reversal, and
any order-preserving pair `x₁ < x₂`, `y₁ < y₂` embeds inside a compact interval `[c, d] ≃ₜ [0, 1]`
where a 3-piece piecewise-linear homeomorphism fixing `c` and `d` extends by the identity outside
`[c, d]`.

Standard construction; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OrderDual
open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5100

private theorem not_metrizable : ¬MetrizableSpace LongLine := by
  intro _
  let _ : MetricSpace LongLine := TopologicalSpace.metrizableSpaceMetric LongLine
  exact LongLine.not_perfectlyNormalSpace ⟨fun _ hs ↦ hs.isGδ⟩

private theorem locallyConnected : LocallyConnectedSpace LongLine := by
  refine ⟨fun x ↦ ?_⟩
  refine (nhds_basis_Ioo x).to_hasBasis (fun p ⟨hp1, hp2⟩ ↦ ?_) (fun s hs ↦ ?_)
  · exact ⟨Ioo p.1 p.2, ⟨isOpen_Ioo, ⟨hp1, hp2⟩, ⟨⟨x, hp1, hp2⟩, isPreconnected_Ioo⟩⟩, Subset.rfl⟩
  · obtain ⟨p, ⟨hp1, hp2⟩, hsub⟩ := (nhds_basis_Ioo x).mem_iff.1 (hs.1.mem_nhds hs.2.1)
    exact ⟨p, ⟨hp1, hp2⟩, hsub⟩

private theorem compactOpen : CompactOpenHomeoGroup LongLine :=
  have _ : LocallyConnectedSpace LongLine := locallyConnected
  locallyCompact_locallyConnected_t2_compactOpenHomeoGroup

private def revFn (z : LongLine) : LongLine :=
  match ofLex z with
  | Sum.inl x => toLex (Sum.inr ((OrderDual.ofDual x : OpenLongRay) : LongRay))
  | Sum.inr y =>
    if h : ⊥ < y then toLex (Sum.inl (toDual (⟨y, h⟩ : OpenLongRay)))
    else toLex (Sum.inr ⊥)

private theorem revFn_invol (z : LongLine) : revFn (revFn z) = z := by
  obtain ⟨x | y, rfl⟩ := toLex.surjective z
  · have hpos : (⊥ : LongRay) < ((OrderDual.ofDual x : OpenLongRay) : LongRay) :=
      (OrderDual.ofDual x : OpenLongRay).property
    change revFn (toLex (Sum.inr ((OrderDual.ofDual x : OpenLongRay) : LongRay))) = _
    dsimp only [revFn, ofLex_toLex]
    simp only [hpos, ↓reduceDIte]
    rfl
  · by_cases h : ⊥ < y
    · change revFn (if h' : ⊥ < y then toLex (Sum.inl (toDual (⟨y, h'⟩ : OpenLongRay)))
        else toLex (Sum.inr ⊥)) = _
      simp only [h, ↓reduceDIte]
      rfl
    · have hy : y = ⊥ := le_antisymm (not_lt.1 h) bot_le
      subst hy
      simp only [revFn, ofLex_toLex, lt_irrefl, ↓reduceDIte]

private theorem revFn_anti : ∀ a b : LongLine, a ≤ b ↔ revFn b ≤ revFn a := by
  intro a b
  obtain ⟨x | y, rfl⟩ := toLex.surjective a <;> obtain ⟨x' | y', rfl⟩ := toLex.surjective b
  · dsimp only [revFn, ofLex_toLex]
    rw [Sum.Lex.inl_le_inl_iff, Sum.Lex.inr_le_inr_iff]
    rfl
  · dsimp only [revFn, ofLex_toLex]
    have h1 : toLex (Sum.inl x : OpenLongRayᵒᵈ ⊕ LongRay) ≤ toLex (Sum.inr y') :=
      Sum.Lex.inl_le_inr _ _
    simp only [h1, true_iff]
    by_cases h : ⊥ < y'
    · simp only [h, ↓reduceDIte]; exact Sum.Lex.inl_le_inr _ _
    · simp only [h, ↓reduceDIte]; exact Sum.Lex.inr_le_inr_iff.2 bot_le
  · dsimp only [revFn, ofLex_toLex]
    have h1 : ¬(toLex (Sum.inr y : OpenLongRayᵒᵈ ⊕ LongRay) ≤ toLex (Sum.inl x')) :=
      not_le_of_gt (Sum.Lex.inl_lt_inr _ _)
    simp only [h1, false_iff]
    by_cases h : ⊥ < y
    · simp only [h, ↓reduceDIte]; exact not_le_of_gt (Sum.Lex.inl_lt_inr _ _)
    · simp only [h, ↓reduceDIte, Sum.Lex.inr_le_inr_iff]
      exact not_le_of_gt (OrderDual.ofDual x' : OpenLongRay).property
  · dsimp only [revFn, ofLex_toLex]
    by_cases hy : ⊥ < y <;> by_cases hy' : ⊥ < y'
    · simp only [hy, hy', ↓reduceDIte, Sum.Lex.inr_le_inr_iff, Sum.Lex.inl_le_inl_iff]
      rfl
    · have hy'eq : y' = ⊥ := le_antisymm (not_lt.1 hy') bot_le
      subst hy'eq
      simp only [hy, lt_irrefl, ↓reduceDIte]
      have hL : ¬(toLex (Sum.inr y : OpenLongRayᵒᵈ ⊕ LongRay) ≤ toLex (Sum.inr ⊥)) := by
        rw [Sum.Lex.inr_le_inr_iff]; exact not_le_of_gt hy
      have hR : ¬(toLex (Sum.inr ⊥ : OpenLongRayᵒᵈ ⊕ LongRay) ≤
          toLex (Sum.inl (toDual (⟨y, hy⟩ : OpenLongRay)))) :=
        not_le_of_gt (Sum.Lex.inl_lt_inr _ _)
      exact iff_of_false hL hR
    · have hyeq : y = ⊥ := le_antisymm (not_lt.1 hy) bot_le
      subst hyeq
      simp only [lt_irrefl, hy', ↓reduceDIte]
      exact iff_of_true (Sum.Lex.inr_le_inr_iff.2 bot_le) (Sum.Lex.inl_le_inr _ _)
    · have hyeq : y = ⊥ := le_antisymm (not_lt.1 hy) bot_le
      have hy'eq : y' = ⊥ := le_antisymm (not_lt.1 hy') bot_le
      subst hyeq hy'eq
      simp only [lt_irrefl, ↓reduceDIte]

private def revHomeo : LongLine ≃ₜ LongLine :=
  let e : LongLine ≃o LongLineᵒᵈ :=
    { toFun := fun z ↦ toDual (revFn z)
      invFun := fun z ↦ revFn (ofDual z)
      left_inv := fun z ↦ revFn_invol z
      right_inv := fun z ↦ by simp only [revFn_invol, toDual_ofDual]
      map_rel_iff' := fun {a b} ↦ (revFn_anti a b).symm }
  e.toHomeomorph.trans
    { toEquiv := OrderDual.ofDual
      continuous_toFun := continuous_id
      continuous_invFun := continuous_id }

private def unitSymm : unitInterval ≃ₜ unitInterval where
  toFun t := ⟨1 - (t : ℝ), ⟨by linarith [t.property.2], by linarith [t.property.1]⟩⟩
  invFun t := ⟨1 - (t : ℝ), ⟨by linarith [t.property.2], by linarith [t.property.1]⟩⟩
  left_inv t := Subtype.ext (by dsimp only; ring)
  right_inv t := Subtype.ext (by dsimp only; ring)
  continuous_toFun := Continuous.subtype_mk (continuous_const.sub continuous_subtypeVal) _
  continuous_invFun := Continuous.subtype_mk (continuous_const.sub continuous_subtypeVal) _

private def pwLinReal (u₁ u₂ v₁ v₂ : ℝ) (t : ℝ) : ℝ :=
  if t ≤ u₁ then v₁ / u₁ * t
  else if t ≤ u₂ then v₁ + (v₂ - v₁) / (u₂ - u₁) * (t - u₁)
  else v₂ + (1 - v₂) / (1 - u₂) * (t - u₂)

private theorem pwLinReal_continuous {u₁ u₂ v₁ v₂ : ℝ} (hu1 : 0 < u₁) (hu12 : u₁ < u₂) :
    Continuous (pwLinReal u₁ u₂ v₁ v₂) := by
  let A : Set ℝ := Iic u₁
  let B : Set ℝ := Icc u₁ u₂
  let C : Set ℝ := Ici u₂
  have hcov : A ∪ (B ∪ C) = univ := by
    ext t; simp only [A, B, C, mem_union, mem_Iic, mem_Icc, mem_Ici, mem_univ, iff_true]
    rcases le_total t u₁ with h1 | h1
    · exact Or.inl h1
    · rcases le_total t u₂ with h2 | h2
      · exact Or.inr (Or.inl ⟨h1, h2⟩)
      · exact Or.inr (Or.inr h2)
  have hA : ContinuousOn (pwLinReal u₁ u₂ v₁ v₂) A := by
    refine (show Continuous (fun t : ℝ ↦ v₁ / u₁ * t) by fun_prop).continuousOn.congr fun t ht ↦ ?_
    have hle : t ≤ u₁ := ht
    simp only [pwLinReal, hle, ↓reduceIte]
  have hB : ContinuousOn (pwLinReal u₁ u₂ v₁ v₂) B := by
    refine (show Continuous (fun t : ℝ ↦ v₁ + (v₂ - v₁) / (u₂ - u₁) * (t - u₁))
      by fun_prop).continuousOn.congr fun t ⟨h1, h2⟩ ↦ ?_
    by_cases he : t = u₁
    · subst t; simp only [pwLinReal, le_rfl, ↓reduceIte, sub_self, mul_zero, add_zero]
      have : u₁ ≠ 0 := hu1.ne'; field_simp
    · have hnot : ¬t ≤ u₁ := not_le.2 (lt_of_le_of_ne h1 (Ne.symm he))
      simp only [pwLinReal, hnot, h2, ↓reduceIte]
  have hC : ContinuousOn (pwLinReal u₁ u₂ v₁ v₂) C := by
    refine (show Continuous (fun t : ℝ ↦ v₂ + (1 - v₂) / (1 - u₂) * (t - u₂))
      by fun_prop).continuousOn.congr fun t ht ↦ ?_
    have hge : u₂ ≤ t := ht
    have hnot1 : ¬t ≤ u₁ := not_le.2 (hu12.trans_le hge)
    by_cases he : t = u₂
    · subst t
      simp only [pwLinReal, hnot1, le_rfl, ↓reduceIte, sub_self, mul_zero, add_zero]
      have : u₂ - u₁ ≠ 0 := sub_ne_zero.2 hu12.ne'; field_simp; ring
    · have hnot2 : ¬t ≤ u₂ := not_le.2 (lt_of_le_of_ne hge (Ne.symm he))
      simp only [pwLinReal, hnot1, hnot2, ↓reduceIte]
  exact continuousOn_univ.1 (hcov ▸
    hA.union_of_isClosed (hB.union_of_isClosed hC isClosed_Icc isClosed_Ici)
      isClosed_Iic (isClosed_Icc.union isClosed_Ici))

private theorem pwLinReal_mem {u₁ u₂ v₁ v₂ t : ℝ} (hu1 : 0 < u₁) (hu12 : u₁ < u₂) (hu2 : u₂ < 1)
    (hv1 : 0 < v₁) (hv12 : v₁ < v₂) (hv2 : v₂ < 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    pwLinReal u₁ u₂ v₁ v₂ t ∈ unitInterval := by
  dsimp only [pwLinReal]
  split_ifs with h1 h2
  · refine ⟨by positivity, ?_⟩
    have : v₁ / u₁ * t ≤ v₁ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hu1]; nlinarith
    linarith
  · have h1' : u₁ < t := not_le.1 h1
    have hd : 0 < u₂ - u₁ := sub_pos.2 hu12
    have hlow : 0 ≤ (v₂ - v₁) / (u₂ - u₁) * (t - u₁) :=
      mul_nonneg (div_nonneg (sub_nonneg.2 hv12.le) hd.le) (sub_nonneg.2 h1'.le)
    have hhi : (v₂ - v₁) / (u₂ - u₁) * (t - u₁) ≤ v₂ - v₁ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hd]; nlinarith
    exact ⟨by linarith, by linarith⟩
  · have h2' : u₂ < t := not_le.1 h2
    have hd : 0 < 1 - u₂ := sub_pos.2 hu2
    have hlow : 0 ≤ (1 - v₂) / (1 - u₂) * (t - u₂) :=
      mul_nonneg (div_nonneg (sub_nonneg.2 hv2.le) hd.le) (sub_nonneg.2 h2'.le)
    have hhi : (1 - v₂) / (1 - u₂) * (t - u₂) ≤ 1 - v₂ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hd]; nlinarith
    exact ⟨by linarith, by linarith⟩

private theorem pwLinReal_comp {u₁ u₂ v₁ v₂ t : ℝ} (hu1 : 0 < u₁) (hu12 : u₁ < u₂) (hu2 : u₂ < 1)
    (hv1 : 0 < v₁) (hv12 : v₁ < v₂) (hv2 : v₂ < 1) :
    pwLinReal v₁ v₂ u₁ u₂ (pwLinReal u₁ u₂ v₁ v₂ t) = t := by
  dsimp only [pwLinReal]
  by_cases h1 : t ≤ u₁
  · simp only [h1, ↓reduceIte]
    have hle : v₁ / u₁ * t ≤ v₁ := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hu1]; nlinarith
    simp only [hle, ↓reduceIte]
    have hu1' : u₁ ≠ 0 := hu1.ne'
    have hv1' : v₁ ≠ 0 := hv1.ne'
    field_simp
  · simp only [h1, ↓reduceIte]
    have h1' : u₁ < t := not_le.1 h1
    by_cases h2 : t ≤ u₂
    · simp only [h2, ↓reduceIte]
      have hd : 0 < u₂ - u₁ := sub_pos.2 hu12
      have hgt : ¬(v₁ + (v₂ - v₁) / (u₂ - u₁) * (t - u₁) ≤ v₁) := by
        have : 0 < (v₂ - v₁) / (u₂ - u₁) * (t - u₁) :=
          mul_pos (div_pos (sub_pos.2 hv12) hd) (sub_pos.2 h1')
        linarith
      have hle : v₁ + (v₂ - v₁) / (u₂ - u₁) * (t - u₁) ≤ v₂ := by
        have : (v₂ - v₁) / (u₂ - u₁) * (t - u₁) ≤ v₂ - v₁ := by
          rw [div_mul_eq_mul_div, div_le_iff₀ hd]; nlinarith
        linarith
      simp only [hgt, hle, ↓reduceIte]
      have hu' : u₂ - u₁ ≠ 0 := sub_ne_zero.2 hu12.ne'
      have hv' : v₂ - v₁ ≠ 0 := sub_ne_zero.2 hv12.ne'
      field_simp; ring
    · simp only [h2, ↓reduceIte]
      have h2' : u₂ < t := not_le.1 h2
      have hd : 0 < 1 - u₂ := sub_pos.2 hu2
      have hpos : 0 < (1 - v₂) / (1 - u₂) * (t - u₂) :=
        mul_pos (div_pos (sub_pos.2 hv2) hd) (sub_pos.2 h2')
      have hgt1 : ¬(v₂ + (1 - v₂) / (1 - u₂) * (t - u₂) ≤ v₁) := by linarith
      have hgt2 : ¬(v₂ + (1 - v₂) / (1 - u₂) * (t - u₂) ≤ v₂) := by linarith
      simp only [hgt1, hgt2, ↓reduceIte]
      have hu' : 1 - u₂ ≠ 0 := sub_ne_zero.2 hu2.ne'
      have hv' : 1 - v₂ ≠ 0 := sub_ne_zero.2 hv2.ne'
      field_simp; ring

private theorem stronglyTwoHomogeneous_lt {x₁ x₂ y₁ y₂ : LongLine} (hx : x₁ < x₂) (hy : y₁ < y₂) :
    ∃ h : LongLine ≃ₜ LongLine, h x₁ = y₁ ∧ h x₂ = y₂ := by
  obtain ⟨c, hcx1, hcy1⟩ : ∃ c : LongLine, c < x₁ ∧ c < y₁ := by
    rcases le_total x₁ y₁ with h | h
    · obtain ⟨c, hc⟩ := exists_lt x₁; exact ⟨c, hc, hc.trans_le h⟩
    · obtain ⟨c, hc⟩ := exists_lt y₁; exact ⟨c, hc.trans_le h, hc⟩
  obtain ⟨d, hx2d, hy2d⟩ : ∃ d : LongLine, x₂ < d ∧ y₂ < d := by
    rcases le_total x₂ y₂ with h | h
    · obtain ⟨d, hd⟩ := exists_gt y₂; exact ⟨d, h.trans_lt hd, hd⟩
    · obtain ⟨d, hd⟩ := exists_gt x₂; exact ⟨d, hd, h.trans_lt hd⟩
  have hcd : c < d := hcx1.trans (hx.trans hx2d)
  obtain ⟨e₀⟩ := LongLine.nonempty_homeomorph_Icc hcd
  let cI : Icc c d := ⟨c, left_mem_Icc.2 hcd.le⟩
  let dI : Icc c d := ⟨d, right_mem_Icc.2 hcd.le⟩
  have hIcc_pre : ∀ a b : Icc c d, IsPreconnected (Icc a b) := by
    intro a b
    have himg : (Subtype.val : Icc c d → LongLine) ⁻¹' Icc a.val b.val = Icc a b := rfl
    have heq : Subtype.val '' (Icc a b : Set (Icc c d)) = Icc a.val b.val := by
      ext z
      simp only [mem_image, mem_Icc, Subtype.exists]
      constructor
      · rintro ⟨w, _, ⟨h1, h2⟩, rfl⟩; exact ⟨h1, h2⟩
      · rintro ⟨h1, h2⟩
        exact ⟨z, ⟨a.property.1.trans h1, h2.trans b.property.2⟩, ⟨h1, h2⟩, rfl⟩
    exact (IsInducing.subtypeVal.isPreconnected_image (s := Icc a b)).1
      (heq ▸ isPreconnected_Icc)
  have hends : (e₀ cI = 0 ∧ e₀ dI = 1) ∨ (e₀ cI = 1 ∧ e₀ dI = 0) := by
    let p0 := e₀.symm 0
    let p1 := e₀.symm 1
    rcases le_total p0 p1 with hle | hle
    · have hpre : IsPreconnected ((fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p0 p1)) :=
        ((hIcc_pre p0 p1).image e₀ e₀.continuous.continuousOn).image _
          continuous_subtypeVal.continuousOn
      have h0m : (0 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p0 p1) :=
        ⟨0, ⟨p0, ⟨le_rfl, hle⟩, e₀.apply_symm_apply 0⟩, rfl⟩
      have h1m : (1 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p0 p1) :=
        ⟨1, ⟨p1, ⟨hle, le_rfl⟩, e₀.apply_symm_apply 1⟩, rfl⟩
      have hsub : ∀ z : Icc c d, z ∈ Icc p0 p1 := fun z ↦ by
        obtain ⟨t, ⟨w, hw, hwe⟩, hte⟩ := hpre.Icc_subset h0m h1m (e₀ z).property
        exact (e₀.injective (Subtype.ext hte.symm |>.trans hwe.symm)) ▸ hw
      have hp0 : p0 = cI := le_antisymm (hsub cI).1 p0.property.1
      have hp1 : p1 = dI := le_antisymm p1.property.2 (hsub dI).2
      exact Or.inl ⟨by rw [← hp0]; exact e₀.apply_symm_apply 0,
        by rw [← hp1]; exact e₀.apply_symm_apply 1⟩
    · have hpre : IsPreconnected ((fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p1 p0)) :=
        ((hIcc_pre p1 p0).image e₀ e₀.continuous.continuousOn).image _
          continuous_subtypeVal.continuousOn
      have h0m : (0 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p1 p0) :=
        ⟨0, ⟨p0, ⟨hle, le_rfl⟩, e₀.apply_symm_apply 0⟩, rfl⟩
      have h1m : (1 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e₀ '' Icc p1 p0) :=
        ⟨1, ⟨p1, ⟨le_rfl, hle⟩, e₀.apply_symm_apply 1⟩, rfl⟩
      have hsub : ∀ z : Icc c d, z ∈ Icc p1 p0 := fun z ↦ by
        obtain ⟨t, ⟨w, hw, hwe⟩, hte⟩ := hpre.Icc_subset h0m h1m (e₀ z).property
        exact (e₀.injective (Subtype.ext hte.symm |>.trans hwe.symm)) ▸ hw
      have hp1 : p1 = cI := le_antisymm (hsub cI).1 p1.property.1
      have hp0 : p0 = dI := le_antisymm p0.property.2 (hsub dI).2
      exact Or.inr ⟨by rw [← hp1]; exact e₀.apply_symm_apply 1,
        by rw [← hp0]; exact e₀.apply_symm_apply 0⟩
  obtain ⟨e, hec, hed⟩ : ∃ e : Icc c d ≃ₜ unitInterval, e cI = 0 ∧ e dI = 1 := by
    rcases hends with ⟨h0, h1⟩ | ⟨h0, h1⟩
    · exact ⟨e₀, h0, h1⟩
    · refine ⟨e₀.trans unitSymm, ?_, ?_⟩
      · ext; simp only [unitSymm, Homeomorph.trans_apply, h0, Homeomorph.homeomorph_mk_coe,
          Equiv.coe_fn_mk, Icc.coe_one, sub_self, Icc.mk_zero, Icc.coe_zero]
      · ext; simp only [unitSymm, Homeomorph.trans_apply, h1, Homeomorph.homeomorph_mk_coe,
          Equiv.coe_fn_mk, Icc.coe_zero, sub_zero, Icc.mk_one, Icc.coe_one]
  have he_mono : StrictMono e := by
    intro a b hab
    by_contra hnot
    have hle : e b ≤ e a := not_lt.1 hnot
    have hpre : IsPreconnected ((fun t : unitInterval ↦ (t : ℝ)) '' (e '' Icc cI a)) :=
      ((hIcc_pre cI a).image e e.continuous.continuousOn).image _
        continuous_subtypeVal.continuousOn
    have h0m : (0 : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e '' Icc cI a) :=
      ⟨0, ⟨cI, ⟨le_rfl, a.property.1⟩, hec⟩, rfl⟩
    have ham : (e a : ℝ) ∈ (fun t : unitInterval ↦ (t : ℝ)) '' (e '' Icc cI a) :=
      ⟨e a, ⟨a, ⟨a.property.1, le_rfl⟩, rfl⟩, rfl⟩
    obtain ⟨t, ⟨w, hw, hwe⟩, hte⟩ := hpre.Icc_subset h0m ham ⟨(e b).property.1, hle⟩
    have hbw : b = w := e.injective (Subtype.ext hte.symm |>.trans hwe.symm)
    exact not_lt_of_ge (hbw ▸ hw.2) hab
  let x₁I : Icc c d := ⟨x₁, hcx1.le, (hx.trans hx2d).le⟩
  let x₂I : Icc c d := ⟨x₂, (hcx1.trans hx).le, hx2d.le⟩
  let y₁I : Icc c d := ⟨y₁, hcy1.le, (hy.trans hy2d).le⟩
  let y₂I : Icc c d := ⟨y₂, (hcy1.trans hy).le, hy2d.le⟩
  let u₁ : ℝ := (e x₁I : ℝ)
  let u₂ : ℝ := (e x₂I : ℝ)
  let v₁ : ℝ := (e y₁I : ℝ)
  let v₂ : ℝ := (e y₂I : ℝ)
  have hu1 : 0 < u₁ := by simpa [u₁, hec] using he_mono (show cI < x₁I from hcx1)
  have hu12 : u₁ < u₂ := he_mono (show x₁I < x₂I from hx)
  have hu2 : u₂ < 1 := by simpa [u₂, hed] using he_mono (show x₂I < dI from hx2d)
  have hv1 : 0 < v₁ := by simpa [v₁, hec] using he_mono (show cI < y₁I from hcy1)
  have hv12 : v₁ < v₂ := he_mono (show y₁I < y₂I from hy)
  have hv2 : v₂ < 1 := by simpa [v₂, hed] using he_mono (show y₂I < dI from hy2d)
  let φ : unitInterval ≃ₜ unitInterval :=
    { toFun := fun t ↦ ⟨pwLinReal u₁ u₂ v₁ v₂ t,
        pwLinReal_mem hu1 hu12 hu2 hv1 hv12 hv2 t.property.1 t.property.2⟩
      invFun := fun t ↦ ⟨pwLinReal v₁ v₂ u₁ u₂ t,
        pwLinReal_mem hv1 hv12 hv2 hu1 hu12 hu2 t.property.1 t.property.2⟩
      left_inv := fun t ↦ Subtype.ext (pwLinReal_comp hu1 hu12 hu2 hv1 hv12 hv2)
      right_inv := fun t ↦ Subtype.ext (pwLinReal_comp hv1 hv12 hv2 hu1 hu12 hu2)
      continuous_toFun :=
        Continuous.subtype_mk ((pwLinReal_continuous hu1 hu12).comp continuous_subtypeVal) _
      continuous_invFun :=
        Continuous.subtype_mk ((pwLinReal_continuous hv1 hv12).comp continuous_subtypeVal) _ }
  have hφ0 : φ 0 = 0 := Subtype.ext (by simp [φ, pwLinReal, hu1.le])
  have hφ1 : φ 1 = 1 := Subtype.ext (by
    change pwLinReal u₁ u₂ v₁ v₂ 1 = 1
    dsimp only [pwLinReal]
    have h1 : ¬(1 : ℝ) ≤ u₁ := not_le.2 (hu12.trans hu2)
    have h2 : ¬(1 : ℝ) ≤ u₂ := not_le.2 hu2
    simp only [h1, h2, ↓reduceIte]
    have : 1 - u₂ ≠ 0 := sub_ne_zero.2 hu2.ne'; field_simp; ring)
  have hφu1 : φ (e x₁I) = e y₁I := Subtype.ext (by
    change pwLinReal u₁ u₂ v₁ v₂ u₁ = v₁
    dsimp only [pwLinReal]; simp only [le_rfl, ↓reduceIte]
    have : u₁ ≠ 0 := hu1.ne'; field_simp)
  have hφu2 : φ (e x₂I) = e y₂I := Subtype.ext (by
    change pwLinReal u₁ u₂ v₁ v₂ u₂ = v₂
    dsimp only [pwLinReal]
    have h1 : ¬u₂ ≤ u₁ := not_le.2 hu12
    simp only [h1, le_rfl, ↓reduceIte]
    have : u₂ - u₁ ≠ 0 := sub_ne_zero.2 hu12.ne'; field_simp; ring)
  let ψ : Icc c d ≃ₜ Icc c d := (e.trans φ).trans e.symm
  have hψc : ψ cI = cI := by
    change e.symm (φ (e cI)) = cI; rw [hec, hφ0, ← hec, e.symm_apply_apply]
  have hψd : ψ dI = dI := by
    change e.symm (φ (e dI)) = dI; rw [hed, hφ1, ← hed, e.symm_apply_apply]
  have hψc' : ψ.symm cI = cI := by
    conv_lhs => rw [← hψc]
    exact ψ.symm_apply_apply cI
  have hψd' : ψ.symm dI = dI := by
    conv_lhs => rw [← hψd]
    exact ψ.symm_apply_apply dI
  let extFn : (Icc c d ≃ₜ Icc c d) → LongLine → LongLine := fun g z ↦
    if hz : z ∈ Icc c d then (g ⟨z, hz⟩).val else z
  have hext_cont : ∀ g : Icc c d ≃ₜ Icc c d, g cI = cI → g dI = dI → Continuous (extFn g) := by
    intro g hgc hgd
    have hcov : Iic c ∪ (Icc c d ∪ Ici d) = univ := by
      ext z; simp only [mem_union, mem_Iic, mem_Icc, mem_Ici, mem_univ, iff_true]
      rcases le_total z c with h1 | h1
      · exact Or.inl h1
      · rcases le_total z d with h2 | h2
        · exact Or.inr (Or.inl ⟨h1, h2⟩)
        · exact Or.inr (Or.inr h2)
    have hL : ContinuousOn (extFn g) (Iic c) := by
      refine continuous_id.continuousOn.congr fun z hz ↦ ?_
      by_cases hmem : z ∈ Icc c d
      · have hzc : z = c := le_antisymm hz hmem.1
        subst hzc; dsimp [extFn]; simp only [hmem, ↓reduceDIte]; exact congrArg Subtype.val hgc
      · dsimp only [mem_Icc, id_eq, extFn]; simp only [hmem, ↓reduceDIte]
    have hM : ContinuousOn (extFn g) (Icc c d) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have hdom : (Icc c d).domRestrict (extFn g) = fun w ↦ (g w).val := by
        funext w; dsimp [domRestrict, extFn]; simp only [w.property, ↓reduceDIte]
      rw [hdom]
      exact continuous_subtypeVal.comp g.continuous
    have hR : ContinuousOn (extFn g) (Ici d) := by
      refine continuous_id.continuousOn.congr fun z hz ↦ ?_
      by_cases hmem : z ∈ Icc c d
      · have hzd : z = d := le_antisymm hmem.2 hz
        subst hzd; dsimp [extFn]; simp only [hmem, ↓reduceDIte]; exact congrArg Subtype.val hgd
      · dsimp only [mem_Icc, id_eq, extFn]; simp only [hmem, ↓reduceDIte]
    exact continuousOn_univ.1 (hcov ▸
      hL.union_of_isClosed (hM.union_of_isClosed hR isClosed_Icc isClosed_Ici)
        isClosed_Iic (isClosed_Icc.union isClosed_Ici))
  let F : LongLine ≃ₜ LongLine :=
    { toFun := extFn ψ
      invFun := extFn ψ.symm
      left_inv := fun z ↦ by
        by_cases hz : z ∈ Icc c d
        · dsimp only [mem_Icc, extFn]; simp only [hz, (ψ ⟨z, hz⟩).property, ↓reduceDIte]
          exact congrArg Subtype.val (ψ.symm_apply_apply ⟨z, hz⟩)
        · dsimp only [mem_Icc, extFn]; simp only [hz, ↓reduceDIte]
      right_inv := fun z ↦ by
        by_cases hz : z ∈ Icc c d
        · dsimp only [mem_Icc, extFn]; simp only [hz, (ψ.symm ⟨z, hz⟩).property, ↓reduceDIte]
          exact congrArg Subtype.val (ψ.apply_symm_apply ⟨z, hz⟩)
        · dsimp only [mem_Icc, extFn]; simp only [hz, ↓reduceDIte]
      continuous_toFun := hext_cont ψ hψc hψd
      continuous_invFun := hext_cont ψ.symm hψc' hψd' }
  refine ⟨F, ?_, ?_⟩
  · change extFn ψ x₁ = y₁
    have hx1m : x₁ ∈ Icc c d := x₁I.property
    simp only [extFn, hx1m, ↓reduceDIte]
    have h1 : ψ x₁I = y₁I := by
      change e.symm (φ (e x₁I)) = y₁I; rw [hφu1, e.symm_apply_apply]
    exact congrArg Subtype.val h1
  · change extFn ψ x₂ = y₂
    have hx2m : x₂ ∈ Icc c d := x₂I.property
    simp only [extFn, hx2m, ↓reduceDIte]
    have h2 : ψ x₂I = y₂I := by
      change e.symm (φ (e x₂I)) = y₂I; rw [hφu2, e.symm_apply_apply]
    exact congrArg Subtype.val h2

private theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace LongLine := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  rcases lt_or_gt_of_ne hx with hxlt | hxgt <;> rcases lt_or_gt_of_ne hy with hylt | hygt
  · exact stronglyTwoHomogeneous_lt hxlt hylt
  · have hlt : revHomeo y₁ < revHomeo y₂ := by
      have : revFn y₁ < revFn y₂ := lt_of_le_of_ne ((revFn_anti y₂ y₁).1 hygt.le)
        (fun heq ↦ hygt.ne' (by have := congrArg revFn heq; simpa only [revFn_invol] using this))
      exact this
    obtain ⟨h, h1, h2⟩ := stronglyTwoHomogeneous_lt hxlt hlt
    refine ⟨h.trans revHomeo, ?_, ?_⟩
    · change revFn (h x₁) = y₁; rw [h1]; exact revFn_invol y₁
    · change revFn (h x₂) = y₂; rw [h2]; exact revFn_invol y₂
  · have hlt : revHomeo x₁ < revHomeo x₂ := by
      have : revFn x₁ < revFn x₂ := lt_of_le_of_ne ((revFn_anti x₂ x₁).1 hxgt.le)
        (fun heq ↦ hxgt.ne' (by have := congrArg revFn heq; simpa only [revFn_invol] using this))
      exact this
    obtain ⟨h, h1, h2⟩ := stronglyTwoHomogeneous_lt hlt hylt
    exact ⟨revHomeo.trans h, by simpa using h1, by simpa using h2⟩
  · obtain ⟨h, h1, h2⟩ := stronglyTwoHomogeneous_lt hxgt hygt
    exact ⟨h, h2, h1⟩

/-- Solution to TBE-OP-5100. -/
theorem proved : HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1 :=
  ⟨LongLine, inferInstance,
    not_admitsTopologicalGroupStructure_of_firstCountable_not_metrizable not_metrizable,
    LongLine.not_compactSpace, compactOpen, stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5100

end
end _Consolidated_010

-- Source: TbeOp5101.lean
section _Consolidated_011

/-!
# TBE-OP-5101: not compact-open homeomorphism group, Hausdorff, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable`.
The witness is `RealsContinuumPower ⊕ ℚ`. It is Hausdorff, fails to be metrizable because its
left summand is not first-countable, and fails `CompactOpenHomeoGroup` by reflection to its
right summand `ℚ`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5101

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5101 holds, witnessed by `RealsContinuumPower ⊕ ℚ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable :=
  ⟨RealsContinuumPower ⊕ ℚ, inferInstance,
    not_compactOpenHomeoGroup_sum_right HomeoGroups.rat_not_compactOpenHomeoGroup,
    fun _ ↦ RealsContinuumPower.not_firstCountableTopology
      (Topology.IsEmbedding.inl (X := RealsContinuumPower) (Y := ℚ)).firstCountableTopology,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5101

end
end _Consolidated_011

-- Source: TbeOp5102.lean
section _Consolidated_012

/-!
# TBE-OP-5102: compact, T₁, infinite homeomorphism group, infinitely many orbits

We prove
`HomeomorphismGroupsRowMUA4x089NotFiniteHomeomorphismGroupAndNotFinitelyMaH77A1A0`.
The witness is `RigidDendrite ⊕ Circle`, which is compact and Hausdorff (hence `T₁`), has
infinitely many homeomorphism orbits, and has an infinite (in fact uncountable) homeomorphism
group. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5102

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5102 holds, witnessed by `RigidDendrite ⊕ Circle`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x089NotFiniteHomeomorphismGroupAndNotFinitelyMaH77A1A0 :=
  have : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  ⟨DendriteCircle.Sp, inferInstance, inferInstance, DendriteCircle.not_finiteHomeo,
    DendriteCircle.not_finitelyManyOrbits, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5102

end
end _Consolidated_012

-- Source: TbeOp5106.lean
section _Consolidated_013

/-!
# TBE-OP-5106: admits a topological group structure, not compact-open, not strongly 2-homogeneous

We prove
`HomeomorphismGroupsRowMUA3x093NotCompactOpenHomeoGroupAndNotStrongly2HomoH86B25A`.
The witness is `RealDirectSum × ZMod 2` (with `ZMod 2` discrete). It is a topological group,
homeomorphic to `RealDirectSum ⊕ RealDirectSum`, so its homeomorphism group is not compact-open
topological and it is not strongly 2-homogeneous (connected nontrivial summands). A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5106

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

private local instance : TopologicalSpace (ZMod 2) := ⊥

private local instance : DiscreteTopology (ZMod 2) := ⟨rfl⟩

private local instance : IsTopologicalAddGroup (ZMod 2) where
  continuous_add := continuous_of_discreteTopology
  continuous_neg := continuous_of_discreteTopology

private abbrev Sp : Type := RealDirectSum × ZMod 2

private def equivSum : Sp ≃ₜ (RealDirectSum ⊕ RealDirectSum) where
  toFun p := if p.2 = 0 then Sum.inl p.1 else Sum.inr p.1
  invFun
    | Sum.inl x => (x, 0)
    | Sum.inr x => (x, 1)
  left_inv := by
    rintro ⟨x, i⟩
    fin_cases i <;> rfl
  right_inv := by
    rintro (x | x) <;> rfl
  continuous_toFun := by
    refine Continuous.if ?_ (continuous_inl.comp continuous_fst)
      (continuous_inr.comp continuous_fst)
    intro p hp
    have hcl : IsClopen {q : Sp | q.2 = (0 : ZMod 2)} :=
      (isClopen_discrete ({(0 : ZMod 2)} : Set (ZMod 2))).preimage continuous_snd
    rw [hcl.frontier_eq] at hp
    exact hp.elim
  continuous_invFun :=
    continuous_sum_dom.2 ⟨continuous_id.prodMk continuous_const,
      continuous_id.prodMk continuous_const⟩

private theorem admitsGroup : AdmitsTopologicalGroupStructure Sp := by
  let _ : Group Sp := inferInstanceAs (Group (Multiplicative Sp))
  refine ⟨inferInstance, ?_⟩
  exact
    { continuous_mul := continuous_add (M := Sp)
      continuous_inv := continuous_neg (G := Sp) }

private theorem not_compactOpen : ¬CompactOpenHomeoGroup Sp := by
  intro h
  have hsum : CompactOpenHomeoGroup (RealDirectSum ⊕ RealDirectSum) :=
    (TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff equivSum).1 h
  exact not_compactOpenHomeoGroup_sum_left RealDirectSum.not_compactOpenHomeoGroup hsum

private theorem not_s2h : ¬StronglyTwoHomogeneousSpace Sp := by
  intro h
  have hsum : StronglyTwoHomogeneousSpace (RealDirectSum ⊕ RealDirectSum) :=
    (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff equivSum).1 h
  have : PreconnectedSpace RealDirectSum := RealDirectSum.connectedSpace.toPreconnectedSpace
  have : Nontrivial RealDirectSum := RealDirectSum.nontrivial
  have : Nonempty RealDirectSum := RealDirectSum.nonempty
  exact not_s2h_sum_of_connected_nontrivial hsum

/-- TBE-OP-5106 holds, witnessed by `RealDirectSum × ZMod 2`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x093NotCompactOpenHomeoGroupAndNotStrongly2HomoH86B25A :=
  ⟨Sp, inferInstance, admitsGroup, not_compactOpen, not_s2h, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5106

end
end _Consolidated_013

-- Source: TbeOp5115.lean
section _Consolidated_014

/-!
# TBE-OP-5115: admits a topological group structure, not compact, not strongly locally homogeneous

We prove
`HomeomorphismGroupsRowMUA3x102NotStronglyLocallyHomogeneousAndAdmitsTopolH333EA5`.
The witness is the additive topological group `ℝ × ℚ`, which is non-compact and fails strong local
homogeneity because any homeomorphism supported in `(-1, 1) × ℚ` fixes `(2, 0)` and preserves the
connected component `ℝ × {0}`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5115

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5115 holds, witnessed by `ℝ × ℚ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x102NotStronglyLocallyHomogeneousAndAdmitsTopolH333EA5 :=
  ⟨RealRat.Sp, inferInstance, RealRat.admitsGroup, RealRat.not_compact, RealRat.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5115

end
end _Consolidated_014

-- Source: TbeOp5118.lean
section _Consolidated_015

/-!
# TBE-OP-5118: non-abelian homeomorphism group, strongly 2-homogeneous, fixed-point property

We prove
`HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2`.
The witness is the real projective plane `RealProjectivePlane`, which has the homeomorphism
fixed-point property, is strongly 2-homogeneous, and has a non-abelian homeomorphism group. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5118

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5118 holds, witnessed by `RealProjectivePlane`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2 :=
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  ⟨RealProjectivePlane, inferInstance, RP2.not_abelian, RP2.hfpp, RP2.stronglyTwoHomogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5118

end
end _Consolidated_015

-- Source: TbeOp5017.lean
section _Consolidated_016

/-!
# TBE-OP-5017: a $T_0$ space with countable homeomorphism group, not abelian, not torsion

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x004CountableHomeomorphismGroupAndNotAbelianHomH1D3651`.
The witness is the sum of the upper (right order) topology on $\mathbb{Z}$ and a three-point
discrete space. Homeomorphisms preserve the connected summand, so the group is $\mathbb{Z} \times
S_3$ (translations times permutations): countable, not abelian, and the translations have infinite
order.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5017

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5017 holds: the sum of the upper (right order) topology on $\mathbb{Z}$ and a three-point
discrete space is a $T_0$ space with countable homeomorphism group, not abelian, not torsion. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x004CountableHomeomorphismGroupAndNotAbelianHomH1D3651 :=
  ⟨ZF.Sp, inferInstance,
    ZF.not_abelian,
    ZF.countableHomeo,
    inferInstance,
    ZF.not_torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5017

end
end _Consolidated_016

-- Source: TbeOp5021.lean
section _Consolidated_017

/-!
# TBE-OP-5021: a $T_0$ space with homeomorphism group not compact-open topological, infinitely many
orbits

We prove
`FrontierMined.HomeomorphismGroupsRowMUA2x008NotCompactOpenHomeoGroupAndNotFinitelyManyOrbits`. The
witness is the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order) topologies on
$\mathbb{Z}$ and on $\mathbb{N}$. The two connected summands are not homeomorphic ($\mathbb{N}^u$ is
compact, $\mathbb{Z}^u$ is not), so homeomorphisms preserve them; the rigid infinite summand
$\mathbb{N}^u$ gives infinitely many orbits. Inversion is discontinuous in the compact-open topology
on the homeomorphisms of $\mathbb{Z}^u$, and this passes to the sum because $f \mapsto f \oplus
\mathrm{id}$ is a homomorphism whose composite with restriction to the summand is an embedding.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5021

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5021 holds: the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order)
topologies on $\mathbb{Z}$ and on $\mathbb{N}$ is a $T_0$ space with homeomorphism group not
compact-open topological, infinitely many orbits. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA2x008NotCompactOpenHomeoGroupAndNotFinitelyManyOrbits :=
  ⟨ZN.Sp, inferInstance,
    ZN.not_compactOpen,
    ZN.not_finitelyManyOrbits,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5021

end
end _Consolidated_017

-- Source: TbeOp5027.lean
section _Consolidated_018

/-!
# TBE-OP-5027: a $T_0$ space with homeomorphism fixed-point property, open orbits, not $T_2$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x014OpenOrbitsAndHomeomorphismFixedPointPropertH421487`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Every homeomorphism fixes the isolated point, since the connected
two-point-or-more summand $\mathbb{Z}^u$ cannot be mapped into it; the orbits are $\mathbb{Z}^u$ (on
which the translations act transitively) and the point, both open; and $\mathbb{Z}^u$ is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5027

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5027 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with homeomorphism fixed-point property, open
orbits, not $T_2$. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x014OpenOrbitsAndHomeomorphismFixedPointPropertH421487 :=
  ⟨ZU.Sp, inferInstance,
    ZU.hfpp,
    ZU.openOrbits,
    inferInstance,
    ZU.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5027

end
end _Consolidated_018

-- Source: TbeOp5029.lean
section _Consolidated_019

/-!
# TBE-OP-5029: a $T_0$ space with homeomorphism group not compact-open topological, not connected,
not metrizable

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x016NotCompactOpenHomeoGroupAndNotConnectedAndNHC278E7`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Inversion is discontinuous in the compact-open topology on the homeomorphisms
of $\mathbb{Z}^u$, and this passes to the sum because $f \mapsto f \oplus \mathrm{id}$ is a
homomorphism whose composite with restriction to the summand is an embedding; the sum of two
nonempty spaces is disconnected; $\mathbb{Z}^u$ is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5029

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5029 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with homeomorphism group not compact-open
topological, not connected, not metrizable. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x016NotCompactOpenHomeoGroupAndNotConnectedAndNHC278E7 :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_compactOpen,
    ZU.not_preconnected,
    ZU.not_metrizable,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5029

end
end _Consolidated_019

-- Source: TbeOp5031.lean
section _Consolidated_020

/-!
# TBE-OP-5031: a $T_0$ space with countable dense homogeneous, countable homeomorphism group, not
homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x018CountableHomeomorphismGroupAndNotHomogeneouHB48020`.
The witness is the upper (right order) topology on $\omega_1$. Homeomorphisms preserve the
specialization order, and $\omega_1$ has no nontrivial order automorphism, so the space is rigid
(hence its homeomorphism group is trivial and it is not homogeneous); every countable subset of
$\omega_1$ is bounded, so no countable set is dense and countable dense homogeneity holds vacuously.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5031

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5031 holds: the upper (right order) topology on $\omega_1$ is a $T_0$ space with
countable dense homogeneous, countable homeomorphism group, not homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x018CountableHomeomorphismGroupAndNotHomogeneouHB48020 :=
  ⟨UpperOmegaOne, inferInstance,
    upperOmegaOne_cdh,
    W.countableHomeo,
    W.not_homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5031

end
end _Consolidated_020

-- Source: TbeOp5033.lean
section _Consolidated_021

/-!
# TBE-OP-5033: a $T_0$ space with not connected, open orbits, not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x020OpenOrbitsAndNotStronglyLocallyHomogeneousAHD322EA`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. The orbits are $\mathbb{Z}^u$ and the isolated point, both open; strong local
homogeneity of the sum would pass to $\mathbb{Z}^u$, a $T_0$ space with abelian homeomorphism group
that is not discrete.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5033

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5033 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with not connected, open orbits, not strongly
locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x020OpenOrbitsAndNotStronglyLocallyHomogeneousAHD322EA :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_preconnected,
    ZU.openOrbits,
    ZU.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5033

end
end _Consolidated_021

-- Source: TbeOp5034.lean
section _Consolidated_022

/-!
# TBE-OP-5034: a $T_0$ space with homeomorphism fixed-point property, not metrizable, strongly
locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x021HomeomorphismFixedPointPropertyAndStronglyLH7E57D6`.
The witness is the sum of the cofinite topology on $\mathbb{N}$ and an isolated point. Every
homeomorphism fixes the isolated point, since the connected infinite summand cannot be mapped into
it; every permutation of a cofinite space supported in an open set is a homeomorphism, so both
summands, and hence the sum, are strongly locally homogeneous; the cofinite topology on $\mathbb{N}$
is not $T_2$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5034

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5034 holds: the sum of the cofinite topology on $\mathbb{N}$ and an isolated point is a
$T_0$ space with homeomorphism fixed-point property, not metrizable, strongly locally homogeneous.
-/
theorem proved :
    HomeomorphismGroupsRowMUA3x021HomeomorphismFixedPointPropertyAndStronglyLH7E57D6 :=
  ⟨CU.Sp, inferInstance,
    CU.hfpp,
    CU.not_metrizable,
    CU.slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5034

end
end _Consolidated_022

-- Source: TbeOp5038.lean
section _Consolidated_023

/-!
# TBE-OP-5038: a $T_0$ space with abelian homeomorphism group, countable dense homogeneous, not
uniquely homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x025AbelianHomeomorphismGroupAndNotUniquelyHomoH115A0F`.
The witness is the upper (right order) topology on $\omega_1$. Homeomorphisms preserve the
specialization order, and $\omega_1$ has no nontrivial order automorphism, so the space is rigid:
its homeomorphism group is trivial and it is not homogeneous; every countable subset of $\omega_1$
is bounded, so no countable set is dense and countable dense homogeneity holds vacuously.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5038

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5038 holds: the upper (right order) topology on $\omega_1$ is a $T_0$ space with abelian
homeomorphism group, countable dense homogeneous, not uniquely homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x025AbelianHomeomorphismGroupAndNotUniquelyHomoH115A0F :=
  ⟨UpperOmegaOne, inferInstance,
    W.abelian,
    upperOmegaOne_cdh,
    inferInstance,
    not_uh_of_not_homogeneous W.not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5038

end
end _Consolidated_023

-- Source: TbeOp5042.lean
section _Consolidated_024

/-!
# TBE-OP-5042: a $T_0$ space with not countable dense homogeneous, not homogeneous, open orbits

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x029NotHomogeneousAndOpenOrbitsAndNotCountableDH142ED2`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Homeomorphisms preserve the connected summand and so fix the isolated point;
the orbits ($\mathbb{Z}^u$ and the point) are open; the space is countable and not discrete, so
removing a non-isolated point gives a countable dense set not equivalent to the whole space.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5042

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5042 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with not countable dense homogeneous, not
homogeneous, open orbits. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x029NotHomogeneousAndOpenOrbitsAndNotCountableDH142ED2 :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_cdh,
    ZU.not_homogeneous,
    ZU.openOrbits,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5042

end
end _Consolidated_024

-- Source: TbeOp5046.lean
section _Consolidated_025

/-!
# TBE-OP-5046: a $T_0$ space with homeomorphism group not compact-open topological, countable dense
homogeneous, not strongly 2-homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x033NotCompactOpenHomeoGroupAndNotStrongly2HomoH5815B7`.
The witness is the sum of the upper (right order) topologies on $\omega_1$ and on $\mathbb{Z}$. The
two connected summands are not homeomorphic (the first is compact), so homeomorphisms preserve them
and the space is not homogeneous, hence not strongly 2-homogeneous; the first summand has no
countable dense subset, so neither has the sum and countable dense homogeneity holds vacuously;
inversion is discontinuous in the compact-open topology on the homeomorphisms of $\mathbb{Z}^u$, and
this passes to the sum.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5046

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5046 holds: the sum of the upper (right order) topologies on $\omega_1$ and on
$\mathbb{Z}$ is a $T_0$ space with homeomorphism group not compact-open topological, countable dense
homogeneous, not strongly 2-homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x033NotCompactOpenHomeoGroupAndNotStrongly2HomoH5815B7 :=
  ⟨W.WZ, inferInstance,
    W.wz_not_compactOpen,
    W.wz_cdh,
    not_s2h_of_not_homogeneous W.wz_not_homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5046

end
end _Consolidated_025

-- Source: TbeOp5049.lean
section _Consolidated_026

/-!
# TBE-OP-5049: a $T_0$ space with compact-open topological homeomorphism group, countable dense
homogeneous, not $T_2$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x036CompactOpenHomeoGroupAndCountableDenseHomogH7ABCA2`.
The witness is the upper (right order) topology on $\omega_1$. Homeomorphisms preserve the
specialization order, and $\omega_1$ has no nontrivial order automorphism, so the space is rigid and
its (trivial) homeomorphism group is a topological group; no countable set is dense, so countable
dense homogeneity holds vacuously; upper topologies are not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5049

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5049 holds: the upper (right order) topology on $\omega_1$ is a $T_0$ space with
compact-open topological homeomorphism group, countable dense homogeneous, not $T_2$. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x036CompactOpenHomeoGroupAndCountableDenseHomogH7ABCA2 :=
  ⟨UpperOmegaOne, inferInstance,
    W.compactOpen,
    upperOmegaOne_cdh,
    inferInstance,
    W.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5049

end
end _Consolidated_026

-- Source: TbeOp5051.lean
section _Consolidated_027

/-!
# TBE-OP-5051: a $T_0$ space with not connected, infinitely many orbits, not $T_2$

We prove `FrontierMined.HomeomorphismGroupsRowMUA3x038NotFinitelyManyOrbitsAndNotT2AndNotConnected`.
The witness is the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order) topologies on
$\mathbb{Z}$ and on $\mathbb{N}$. The two connected summands are not homeomorphic ($\mathbb{N}^u$ is
compact, $\mathbb{Z}^u$ is not), so homeomorphisms preserve them, and the rigid infinite summand
$\mathbb{N}^u$ gives infinitely many orbits; upper topologies are not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5051

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5051 holds: the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order)
topologies on $\mathbb{Z}$ and on $\mathbb{N}$ is a $T_0$ space with not connected, infinitely many
orbits, not $T_2$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x038NotFinitelyManyOrbitsAndNotT2AndNotConnected :=
  ⟨ZN.Sp, inferInstance,
    ZN.not_preconnected,
    ZN.not_finitelyManyOrbits,
    inferInstance,
    ZN.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5051

end
end _Consolidated_027

-- Source: TbeOp5052.lean
section _Consolidated_028

/-!
# TBE-OP-5052: a $T_0$ space with uncountable homeomorphism group, no homeomorphism fixed-point
property, not metrizable, not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA4x039NotCountableHomeomorphismGroupAndNotHomeomoHEE0411`.
The witness is the sum of the upper (right order) topology on $\mathbb{Z}$ and a countably infinite
discrete space. All permutations of the discrete summand are homeomorphisms; a translation on
$\mathbb{Z}^u$ together with a fixed-point-free permutation of $\mathbb{N}$ has no fixed point;
$\mathbb{Z}^u$ is not $T_1$; strong local homogeneity of the sum would pass to $\mathbb{Z}^u$, a
$T_0$ space with abelian homeomorphism group that is not discrete.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5052

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5052 holds: the sum of the upper (right order) topology on $\mathbb{Z}$ and a countably
infinite discrete space is a $T_0$ space with uncountable homeomorphism group, no homeomorphism
fixed-point property, not metrizable, not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x039NotCountableHomeomorphismGroupAndNotHomeomoHEE0411 :=
  ⟨ZD.Sp, inferInstance,
    ZD.not_countableHomeo,
    ZD.not_hfpp,
    ZD.not_metrizable,
    ZD.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5052

end
end _Consolidated_028

-- Source: TbeOp5057.lean
section _Consolidated_029

/-!
# TBE-OP-5057: a $T_0$ space with rigid, countable dense homogeneous, not bihomogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x044RigidAndNotBihomogeneousAndCountableDenseHoHF05ED2`.
The witness is the upper (right order) topology on $\omega_1$. Homeomorphisms preserve the
specialization order, and $\omega_1$ has no nontrivial order automorphism, so the space is rigid
and, having two points, not homogeneous; every countable subset of $\omega_1$ is bounded, so no
countable set is dense and countable dense homogeneity holds vacuously.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5057

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5057 holds: the upper (right order) topology on $\omega_1$ is a $T_0$ space with rigid,
countable dense homogeneous, not bihomogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x044RigidAndNotBihomogeneousAndCountableDenseHoHF05ED2 :=
  ⟨UpperOmegaOne, inferInstance,
    not_bihomogeneous_of_not_homogeneous W.not_homogeneous,
    upperOmegaOne_cdh,
    upperOmegaOne_rigid,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5057

end
end _Consolidated_029

-- Source: TbeOp5059.lean
section _Consolidated_030

/-!
# TBE-OP-5059: a $T_0$ space with homeomorphism fixed-point property, $T_1$, not $T_2$

We prove `FrontierMined.HomeomorphismGroupsRowMUA3x046HomeomorphismFixedPointPropertyAndT1AndNotT2`.
The witness is the sum of the cofinite topology on $\mathbb{N}$ and an isolated point. Every
homeomorphism fixes the isolated point, since the connected infinite summand cannot be mapped into
it; both summands are $T_1$; the cofinite topology on $\mathbb{N}$ is not $T_2$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5059

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5059 holds: the sum of the cofinite topology on $\mathbb{N}$ and an isolated point is a
$T_0$ space with homeomorphism fixed-point property, $T_1$, not $T_2$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x046HomeomorphismFixedPointPropertyAndT1AndNotT2 :=
  ⟨CU.Sp, inferInstance,
    CU.hfpp,
    inferInstance,
    inferInstance,
    CU.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5059

end
end _Consolidated_030

-- Source: TbeOp5062.lean
section _Consolidated_031

/-!
# TBE-OP-5062: a $T_0$ space with abelian homeomorphism group, not connected, not $T_1$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x049AbelianHomeomorphismGroupAndNotT1AndNotConnected`. The
witness is the sum of the Sierpiński space and an isolated point. Homeomorphisms preserve the
connected two-point summand, and both summands are rigid, so the space is rigid and its
homeomorphism group trivial; the Sierpiński space is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5062

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5062 holds: the sum of the Sierpiński space and an isolated point is a $T_0$ space with
abelian homeomorphism group, not connected, not $T_1$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x049AbelianHomeomorphismGroupAndNotT1AndNotConnected :=
  ⟨PU.Sp, inferInstance,
    PU.abelian,
    PU.not_preconnected,
    inferInstance,
    PU.not_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5062

end
end _Consolidated_031

-- Source: TbeOp5063.lean
section _Consolidated_032

/-!
# TBE-OP-5063: a $T_0$ space with not connected, homogeneous, not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x050HomogeneousAndNotStronglyLocallyHomogeneousH837679`.
The witness is the sum of two copies of the upper (right order) topology on $\mathbb{Z}$.
Translations within a copy and the swap of the copies act transitively; strong local homogeneity of
the sum would pass to $\mathbb{Z}^u$, a $T_0$ space with abelian homeomorphism group that is not
discrete.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5063

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5063 holds: the sum of two copies of the upper (right order) topology on $\mathbb{Z}$ is
a $T_0$ space with not connected, homogeneous, not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x050HomogeneousAndNotStronglyLocallyHomogeneousH837679 :=
  ⟨ZZ.Sp, inferInstance,
    ZZ.not_preconnected,
    ZZ.homogeneous,
    ZZ.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5063

end
end _Consolidated_032

-- Source: TbeOp5066.lean
section _Consolidated_033

/-!
# TBE-OP-5066: a $T_0$ space with not countable dense homogeneous, homeomorphism fixed-point
property, strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x053HomeomorphismFixedPointPropertyAndStronglyLH10B532`.
The witness is the sum of the cofinite topology on $\mathbb{N}$ and an isolated point. Every
homeomorphism fixes the isolated point; every permutation of a cofinite space supported in an open
set is a homeomorphism, so the sum is strongly locally homogeneous; the space is countable and not
discrete, so removing a non-isolated point gives a countable dense set not equivalent to the whole
space.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5066

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5066 holds: the sum of the cofinite topology on $\mathbb{N}$ and an isolated point is a
$T_0$ space with not countable dense homogeneous, homeomorphism fixed-point property, strongly
locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x053HomeomorphismFixedPointPropertyAndStronglyLH10B532 :=
  ⟨CU.Sp, inferInstance,
    CU.not_cdh,
    CU.hfpp,
    CU.slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5066

end
end _Consolidated_033

-- Source: TbeOp5069.lean
section _Consolidated_034

/-!
# TBE-OP-5069: a $T_0$ space with homeomorphism fixed-point property, open orbits, not strongly
locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x056OpenOrbitsAndHomeomorphismFixedPointPropertHD3CEB2`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Every homeomorphism fixes the isolated point, since the connected summand
$\mathbb{Z}^u$ cannot be mapped into it; the orbits ($\mathbb{Z}^u$ and the point) are open; strong
local homogeneity of the sum would pass to $\mathbb{Z}^u$, a $T_0$ space with abelian homeomorphism
group that is not discrete.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5069

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5069 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with homeomorphism fixed-point property, open
orbits, not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x056OpenOrbitsAndHomeomorphismFixedPointPropertHD3CEB2 :=
  ⟨ZU.Sp, inferInstance,
    ZU.hfpp,
    ZU.openOrbits,
    ZU.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5069

end
end _Consolidated_034

-- Source: TbeOp5070.lean
section _Consolidated_035

/-!
# TBE-OP-5070: a $T_0$ space with not homogeneous, not metrizable, open orbits

We prove `FrontierMined.HomeomorphismGroupsRowMUA3x057NotHomogeneousAndOpenOrbitsAndNotMetrizable`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Homeomorphisms preserve the connected summand and so fix the isolated point;
the orbits ($\mathbb{Z}^u$ and the point) are open; $\mathbb{Z}^u$ is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5070

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5070 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with not homogeneous, not metrizable, open
orbits. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x057NotHomogeneousAndOpenOrbitsAndNotMetrizable :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_homogeneous,
    ZU.not_metrizable,
    ZU.openOrbits,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5070

end
end _Consolidated_035

-- Source: TbeOp5073.lean
section _Consolidated_036

/-!
# TBE-OP-5073: a $T_0$ space with countable dense homogeneous, finite homeomorphism group, not
homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x060FiniteHomeomorphismGroupAndNotHomogeneousAnH205E21`.
The witness is the upper (right order) topology on $\omega_1$. Homeomorphisms preserve the
specialization order, and $\omega_1$ has no nontrivial order automorphism, so the space is rigid
(trivial homeomorphism group, not homogeneous); every countable subset of $\omega_1$ is bounded, so
no countable set is dense and countable dense homogeneity holds vacuously.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5073

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5073 holds: the upper (right order) topology on $\omega_1$ is a $T_0$ space with
countable dense homogeneous, finite homeomorphism group, not homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x060FiniteHomeomorphismGroupAndNotHomogeneousAnH205E21 :=
  ⟨UpperOmegaOne, inferInstance,
    upperOmegaOne_cdh,
    W.finiteHomeo,
    W.not_homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5073

end
end _Consolidated_036

-- Source: TbeOp5079.lean
section _Consolidated_037

/-!
# TBE-OP-5079: a $T_0$ space with not abelian, compact-open topological homeomorphism group, no
homeomorphism fixed-point property, not $T_1$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA4x066NotAbelianHomeomorphismGroupAndCompactOpenHH857A1E`.
The witness is the product of a three-point discrete space and the Sierpiński space. Permutations of
the discrete factor give homeomorphisms, so the group contains the non-abelian group $S_3$ and a
fixed-point-free rotation; the homeomorphism group of a finite $T_0$ space is a topological group in
the compact-open topology; the Sierpiński space is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5079

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5079 holds: the product of a three-point discrete space and the Sierpiński space is a
$T_0$ space with not abelian, compact-open topological homeomorphism group, no homeomorphism
fixed-point property, not $T_1$. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x066NotAbelianHomeomorphismGroupAndCompactOpenHH857A1E :=
  ⟨FP.Sp, inferInstance,
    FP.not_abelian,
    FP.compactOpen,
    FP.not_hfpp,
    inferInstance,
    FP.not_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5079

end
end _Consolidated_037

-- Source: TbeOp5080.lean
section _Consolidated_038

/-!
# TBE-OP-5080: a $T_0$ space with homeomorphism group not compact-open topological, not connected,
not $T_2$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x067NotCompactOpenHomeoGroupAndNotT2AndNotConnected`. The
witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$ and
an isolated point. Inversion is discontinuous in the compact-open topology on the homeomorphisms of
$\mathbb{Z}^u$, and this passes to the sum because $f \mapsto f \oplus \mathrm{id}$ is a
homomorphism whose composite with restriction to the summand is an embedding; $\mathbb{Z}^u$ is not
$T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5080

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5080 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with homeomorphism group not compact-open
topological, not connected, not $T_2$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x067NotCompactOpenHomeoGroupAndNotT2AndNotConnected :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_compactOpen,
    ZU.not_preconnected,
    inferInstance,
    ZU.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5080

end
end _Consolidated_038

-- Source: TbeOp5081.lean
section _Consolidated_039

/-!
# TBE-OP-5081: a $T_0$ space with not connected, infinitely many orbits, not $T_1$

We prove `FrontierMined.HomeomorphismGroupsRowMUA3x068NotFinitelyManyOrbitsAndNotT1AndNotConnected`.
The witness is the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order) topologies on
$\mathbb{Z}$ and on $\mathbb{N}$. The two connected summands are not homeomorphic ($\mathbb{N}^u$ is
compact, $\mathbb{Z}^u$ is not), so homeomorphisms preserve them, and the rigid infinite summand
$\mathbb{N}^u$ gives infinitely many orbits; upper topologies are not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5081

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5081 holds: the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order)
topologies on $\mathbb{Z}$ and on $\mathbb{N}$ is a $T_0$ space with not connected, infinitely many
orbits, not $T_1$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x068NotFinitelyManyOrbitsAndNotT1AndNotConnected :=
  ⟨ZN.Sp, inferInstance,
    ZN.not_preconnected,
    ZN.not_finitelyManyOrbits,
    inferInstance,
    ZN.not_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5081

end
end _Consolidated_039

-- Source: TbeOp5084.lean
section _Consolidated_040

/-!
# TBE-OP-5084: a $T_0$ space with finite, not connected, homeomorphism fixed-point property

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x071HomeomorphismFixedPointPropertyAndNotConnecH83A94F`.
The witness is the sum of the Sierpiński space and an isolated point. Homeomorphisms preserve the
connected two-point summand, and both summands are rigid, so the space is rigid, and a rigid
nonempty space has the fixed-point property.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5084

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5084 holds: the sum of the Sierpiński space and an isolated point is a $T_0$ space with
finite, not connected, homeomorphism fixed-point property. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x071HomeomorphismFixedPointPropertyAndNotConnecH83A94F :=
  ⟨PU.Sp, inferInstance,
    PU.not_preconnected,
    inferInstance,
    PU.hfpp,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5084

end
end _Consolidated_040

-- Source: TbeOp5087.lean
section _Consolidated_041

/-!
# TBE-OP-5087: a $T_0$ space with not bihomogeneous, homeomorphism group not compact-open
topological, countable dense homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x074NotCompactOpenHomeoGroupAndNotBihomogeneousH1879BD`.
The witness is the sum of the upper (right order) topologies on $\omega_1$ and on $\mathbb{Z}$. The
two connected summands are not homeomorphic (the first is compact), so homeomorphisms preserve them
and the space is not homogeneous; the first summand has no countable dense subset, so countable
dense homogeneity holds vacuously; inversion is discontinuous in the compact-open topology on the
homeomorphisms of $\mathbb{Z}^u$, and this passes to the sum.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5087

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5087 holds: the sum of the upper (right order) topologies on $\omega_1$ and on
$\mathbb{Z}$ is a $T_0$ space with not bihomogeneous, homeomorphism group not compact-open
topological, countable dense homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x074NotCompactOpenHomeoGroupAndNotBihomogeneousH1879BD :=
  ⟨W.WZ, inferInstance,
    not_bihomogeneous_of_not_homogeneous W.wz_not_homogeneous,
    W.wz_not_compactOpen,
    W.wz_cdh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5087

end
end _Consolidated_041

-- Source: TbeOp5089.lean
section _Consolidated_042

/-!
# TBE-OP-5089: a $T_0$ space with not countable dense homogeneous, not homogeneous, strongly locally
homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x076NotHomogeneousAndStronglyLocallyHomogeneousH0967E9`.
The witness is the sum of the cofinite topology on $\mathbb{N}$ and an isolated point.
Homeomorphisms preserve the connected summand, so the space is not homogeneous; every permutation of
a cofinite space supported in an open set is a homeomorphism, so the sum is strongly locally
homogeneous; the space is countable and not discrete, so it is not countable dense homogeneous.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5089

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5089 holds: the sum of the cofinite topology on $\mathbb{N}$ and an isolated point is a
$T_0$ space with not countable dense homogeneous, not homogeneous, strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x076NotHomogeneousAndStronglyLocallyHomogeneousH0967E9 :=
  ⟨CU.Sp, inferInstance,
    CU.not_cdh,
    CU.not_homogeneous,
    CU.slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5089

end
end _Consolidated_042

-- Source: TbeOp5094.lean
section _Consolidated_043

/-!
# TBE-OP-5094: a $T_0$ space with not compact, finite homeomorphism group, homeomorphism fixed-point
property, not rigid, $T_1$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA5x081NotRigidAndFiniteHomeomorphismGroupAndHomeoH5EA7D9`.
The witness is the sum of the rigid open dendrite and a two-point discrete space. Homeomorphisms
preserve the connected summand, which is rigid, so the group is that of the two-point space: finite
and nontrivial; every homeomorphism fixes the dendrite pointwise; the open dendrite is not compact.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5094

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5094 holds: the sum of the rigid open dendrite and a two-point discrete space is a $T_0$
space with not compact, finite homeomorphism group, homeomorphism fixed-point property, not rigid,
$T_1$. -/
theorem proved :
    HomeomorphismGroupsRowMUA5x081NotRigidAndFiniteHomeomorphismGroupAndHomeoH5EA7D9 :=
  ⟨DB.Sp, inferInstance,
    DB.not_compact,
    DB.finiteHomeo,
    DB.hfpp,
    DB.not_rigid,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5094

end
end _Consolidated_043

-- Source: TbeOp5104.lean
section _Consolidated_044

/-!
# TBE-OP-5104: a $T_0$ space with not compact, homeomorphism fixed-point property, not rigid, $T_2$,
torsion homeomorphism group

We prove
`FrontierMined.HomeomorphismGroupsRowMUA5x091NotRigidAndTorsionHomeomorphismGroupAndHomeH112FE7`.
The witness is the sum of the rigid open dendrite and a two-point discrete space. Homeomorphisms
preserve the connected summand, which is rigid, so the group is that of the two-point space: finite
(hence torsion) and nontrivial; every homeomorphism fixes the dendrite pointwise; the open dendrite
is not compact.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5104

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5104 holds: the sum of the rigid open dendrite and a two-point discrete space is a $T_0$
space with not compact, homeomorphism fixed-point property, not rigid, $T_2$, torsion homeomorphism
group. -/
theorem proved :
    HomeomorphismGroupsRowMUA5x091NotRigidAndTorsionHomeomorphismGroupAndHomeH112FE7 :=
  ⟨DB.Sp, inferInstance,
    DB.not_compact,
    DB.hfpp,
    DB.not_rigid,
    inferInstance,
    inferInstance,
    DB.torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5104

end
end _Consolidated_044

-- Source: TbeOp5119.lean
section _Consolidated_045

/-!
# TBE-OP-5119: a $T_0$ space with abelian homeomorphism group, not connected, not $T_2$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x106AbelianHomeomorphismGroupAndNotT2AndNotConnected`. The
witness is the sum of the Sierpiński space and an isolated point. Homeomorphisms preserve the
connected two-point summand, and both summands are rigid, so the space is rigid and its
homeomorphism group trivial; the Sierpiński space is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5119

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5119 holds: the sum of the Sierpiński space and an isolated point is a $T_0$ space with
abelian homeomorphism group, not connected, not $T_2$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x106AbelianHomeomorphismGroupAndNotT2AndNotConnected :=
  ⟨PU.Sp, inferInstance,
    PU.abelian,
    PU.not_preconnected,
    inferInstance,
    PU.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5119

end
end _Consolidated_045

-- Source: TbeOp5064/Grid.lean
section _Consolidated_046

/-!
# A strongly locally homogeneous saturation of the rational grid

The union of the rational-coordinate lines in the plane is saturated under countably many
supported homeomorphisms. Rational rectangle boundaries give compact frontiers and the grid
gives connected neighborhoods. The saturation is covered by countably many closed nowhere
dense sets and contains a copy of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

private abbrev Plane := ℝ × ℝ

private def line : ℚ ⊕ ℚ → Set Plane
  | .inl q => {(q : ℝ)} ×ˢ univ
  | .inr q => univ ×ˢ {(q : ℝ)}

private def grid : Set Plane := ⋃ i, line i

private theorem mem_grid {x : Plane} :
    x ∈ grid ↔ x.1 ∈ range (Rat.cast : ℚ → ℝ) ∨ x.2 ∈ range (Rat.cast : ℚ → ℝ) := by
  constructor
  · intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    rcases i with q | q
    · exact Or.inl ⟨q, (show x.1 = (q : ℝ) from hi.1).symm⟩
    · exact Or.inr ⟨q, (show x.2 = (q : ℝ) from hi.2).symm⟩
  · rintro (⟨q, hq⟩ | ⟨q, hq⟩)
    · exact mem_iUnion.mpr ⟨Sum.inl q, hq.symm, mem_univ _⟩
    · exact mem_iUnion.mpr ⟨Sum.inr q, mem_univ _, hq.symm⟩

private theorem dense_grid : Dense grid := by
  have h : Dense (range (Rat.cast : ℚ → ℝ) ×ˢ (univ : Set ℝ)) :=
    Rat.denseRange_cast.prod dense_univ
  apply h.mono
  intro x hx
  exact mem_grid.mpr (Or.inl ((mem_prod.mp hx).1))

private theorem isClosed_line (i : ℚ ⊕ ℚ) : IsClosed (line i) := by
  cases i
  · exact isClosed_singleton.prod isClosed_univ
  · exact isClosed_univ.prod isClosed_singleton

private theorem interior_line (i : ℚ ⊕ ℚ) : interior (line i) = ∅ := by
  cases i <;> simp [line, interior_prod_eq, interior_singleton]

private theorem isNowhereDense_preimage {P F : Set Plane}
    (hP : Dense P) (hFc : IsClosed F) (hFn : IsNowhereDense F) :
    IsNowhereDense (Subtype.val ⁻¹' F : Set P) := by
  have hF := isClosed_isNowhereDense_iff_compl.mp ⟨hFc, hFn⟩
  suffices hd : Dense (Subtype.val ⁻¹' Fᶜ : Set P) by
    apply (isClosed_isNowhereDense_iff_compl.mpr ⟨hFc.isOpen_compl.preimage
      continuous_subtypeVal, hd⟩).2
  rw [IsInducing.subtypeVal.dense_iff, Subtype.image_preimage_coe, inter_comm]
  exact fun x ↦ (hF.2.inter_of_isOpen_left hP hF.1) x.val

private def word (T : Set (Plane ≃ₜ Plane)) : List T → Plane ≃ₜ Plane
  | [] => Homeomorph.refl _
  | h :: tail => (word T tail).trans h.val

private def saturation (T : Set (Plane ≃ₜ Plane)) : Set Plane :=
  ⋃ (w : List T) (i : ℚ ⊕ ℚ), word T w '' line i

private theorem grid_subset_saturation (T : Set (Plane ≃ₜ Plane)) : grid ⊆ saturation T := by
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  exact mem_iUnion₂.mpr ⟨[], i, x, hi, rfl⟩

private theorem mem_saturation_of_mem {T : Set (Plane ≃ₜ Plane)} {h : Plane ≃ₜ Plane}
    (hh : h ∈ T) {x : Plane} (hx : x ∈ saturation T) : h x ∈ saturation T := by
  obtain ⟨w, i, y, hy, rfl⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨⟨h, hh⟩ :: w, i, y, hy, rfl⟩

private theorem saturation_invariant (S : Set (Plane ≃ₜ Plane)) {h : Plane ≃ₜ Plane} (hh : h ∈ S)
    (x : Plane) :
    x ∈ saturation (S ∪ Homeomorph.symm '' S) ↔ h x ∈ saturation (S ∪ Homeomorph.symm '' S) := by
  refine ⟨mem_saturation_of_mem (Or.inl hh), fun hx ↦ ?_⟩
  simpa only [Homeomorph.symm_apply_apply] using
    mem_saturation_of_mem (Or.inr (mem_image_of_mem Homeomorph.symm hh)) hx

private theorem exists_nowhereDense_cover (T : Set (Plane ≃ₜ Plane)) (hT : T.Countable) :
    ∃ F : ℕ → Set (saturation T), (∀ n, IsClosed (F n)) ∧
      (∀ n, IsNowhereDense (F n)) ∧ (⋃ n, F n) = univ := by
  let P := saturation T
  let : Countable T := hT.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (List T × (ℚ ⊕ ℚ))
  let E (n : ℕ) : Set Plane := word T (e n).1 '' line (e n).2
  have hEc (n : ℕ) : IsClosed (E n) := (word T (e n).1).isClosedMap _ (isClosed_line _)
  have hEn (n : ℕ) : IsNowhereDense (E n) := by
    rw [(hEc n).isNowhereDense_iff]
    change interior (word T (e n).1 '' line (e n).2) = ∅
    rw [← (word T (e n).1).image_interior, interior_line, image_empty]
  refine ⟨fun n ↦ Subtype.val ⁻¹' E n, fun n ↦ (hEc n).preimage continuous_subtypeVal,
    fun n ↦ isNowhereDense_preimage (dense_grid.mono (grid_subset_saturation T)) (hEc n) (hEn n),
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨w, i, hi⟩ := mem_iUnion₂.mp x.property
  obtain ⟨n, hn⟩ := he (w, i)
  exact mem_iUnion.mpr ⟨n, show (x : Plane) ∈ E n by simpa [E, hn] using hi⟩


private theorem preconnected_rect_grid {a b c d : ℚ} (hab : a < b) (hcd : c < d) :
    IsPreconnected ((Ioo (a : ℝ) b ×ˢ Ioo (c : ℝ) d) ∩ grid) := by
  let I := Ioo (a : ℝ) b
  let J := Ioo (c : ℝ) d
  obtain ⟨p, hap, hpb⟩ := exists_between hab
  obtain ⟨q, hcq, hqd⟩ := exists_between hcd
  have hp : (p : ℝ) ∈ I := ⟨by exact_mod_cast hap, by exact_mod_cast hpb⟩
  have hq : (q : ℝ) ∈ J := ⟨by exact_mod_cast hcq, by exact_mod_cast hqd⟩
  let C : Set Plane := I ×ˢ {(q : ℝ)} ∪ {(p : ℝ)} ×ˢ J
  have hC : IsPreconnected C :=
    IsPreconnected.union ((p : ℝ), (q : ℝ)) ⟨hp, rfl⟩ ⟨rfl, hq⟩
      (isPreconnected_Ioo.prod isPreconnected_singleton)
      (isPreconnected_singleton.prod isPreconnected_Ioo)
  have hCsub : C ⊆ (I ×ˢ J) ∩ grid := by
    rintro ⟨x, y⟩ (⟨hx, hy⟩ | ⟨hx, hy⟩)
    · have hyq : y = (q : ℝ) := hy
      exact ⟨⟨hx, hyq ▸ hq⟩, mem_grid.mpr (Or.inr ⟨q, hyq.symm⟩)⟩
    · have hxp : x = (p : ℝ) := hx
      exact ⟨⟨hxp ▸ hp, hy⟩, mem_grid.mpr (Or.inl ⟨p, hxp.symm⟩)⟩
  let W : ℚ ⊕ ℚ → Set Plane := fun i ↦ C ∪ (line i ∩ (I ×ˢ J))
  have hW (i : ℚ ⊕ ℚ) : IsPreconnected (W i) := by
    rcases i with r | r
    · by_cases hr : (r : ℝ) ∈ I
      · have he : line (.inl r) ∩ (I ×ˢ J) = {(r : ℝ)} ×ˢ J := by
          rw [line, prod_inter_prod, univ_inter, inter_eq_left.mpr (singleton_subset_iff.mpr hr)]
        change IsPreconnected (C ∪ (line (.inl r) ∩ (I ×ˢ J)))
        rw [he]
        exact hC.union ((r : ℝ), (q : ℝ)) (Or.inl ⟨hr, rfl⟩) ⟨rfl, hq⟩
          (isPreconnected_singleton.prod isPreconnected_Ioo)
      · have he : line (.inl r) ∩ (I ×ˢ J) = ∅ := by
          refine eq_empty_of_forall_notMem fun z hz ↦ hr ?_
          exact (show z.1 = (r : ℝ) from hz.1.1) ▸ hz.2.1
        simpa [W, he] using hC
    · by_cases hr : (r : ℝ) ∈ J
      · have he : line (.inr r) ∩ (I ×ˢ J) = I ×ˢ {(r : ℝ)} := by
          rw [line, prod_inter_prod, univ_inter, inter_eq_left.mpr (singleton_subset_iff.mpr hr)]
        change IsPreconnected (C ∪ (line (.inr r) ∩ (I ×ˢ J)))
        rw [he]
        exact hC.union ((p : ℝ), (r : ℝ)) (Or.inr ⟨rfl, hr⟩) ⟨hp, rfl⟩
          (isPreconnected_Ioo.prod isPreconnected_singleton)
      · have he : line (.inr r) ∩ (I ×ˢ J) = ∅ := by
          refine eq_empty_of_forall_notMem fun z hz ↦ hr ?_
          exact (show z.2 = (r : ℝ) from hz.1.2) ▸ hz.2.2
        simpa [W, he] using hC
  have hpc := IsPreconnected.iUnion_of_reflTransGen hW (fun i j ↦
    Relation.ReflTransGen.single (show (W i ∩ W j).Nonempty from
      ⟨((p : ℝ), (q : ℝ)), Or.inl (Or.inl ⟨hp, rfl⟩), Or.inl (Or.inl ⟨hp, rfl⟩)⟩))
  have heq : (⋃ i, W i) = (I ×ˢ J) ∩ grid := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hC | ⟨hi, hIJ⟩⟩ := mem_iUnion.mp hx
      · exact hCsub hC
      · exact ⟨hIJ, mem_iUnion.mpr ⟨i, hi⟩⟩
    · rintro ⟨hIJ, hg⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hg
      exact mem_iUnion.mpr ⟨i, Or.inr ⟨hi, hIJ⟩⟩
  exact heq ▸ hpc

private def rect (a b c d : ℚ) : Set Plane := Ioo (a : ℝ) b ×ˢ Ioo (c : ℝ) d

private theorem isOpen_rect (a b c d : ℚ) : IsOpen (rect a b c d) :=
  isOpen_Ioo.prod isOpen_Ioo

private theorem exists_rect_subset {z : Plane} {U : Set Plane} (hU : IsOpen U) (hz : z ∈ U) :
    ∃ a b c d : ℚ, a < b ∧ c < d ∧ z ∈ rect a b c d ∧ rect a b c d ⊆ U := by
  obtain ⟨R, hR, hzR, hRU⟩ :=
    (Real.isTopologicalBasis_Ioo_rat.prod Real.isTopologicalBasis_Ioo_rat).exists_subset_of_mem_open
      hz hU
  obtain ⟨I, hI, J, hJ, rfl⟩ := hR
  simp only [mem_iUnion, mem_singleton_iff] at hI hJ
  obtain ⟨a, b, hab, rfl⟩ := hI
  obtain ⟨c, d, hcd, rfl⟩ := hJ
  exact ⟨a, b, c, d, hab, hcd, hzR, hRU⟩

private theorem locallyConnected_of_grid_subset {P : Set Plane} (hP : grid ⊆ P) :
    LocallyConnectedSpace P := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hxU ↦ ?_
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hxU
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨a, b, c, d, hab, hcd, hxR, hR⟩ := exists_rect_subset hW hxV
  let R := rect a b c d
  refine ⟨Subtype.val ⁻¹' R, (preimage_mono hR).trans hVU,
    (isOpen_rect a b c d).preimage continuous_subtypeVal, hxR, ⟨⟨x, hxR⟩, ?_⟩⟩
  rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe]
  exact (preconnected_rect_grid hab hcd).subset_closure
    (fun _ hz ↦ ⟨hP hz.2, hz.1⟩)
    (inter_subset_right.trans (dense_grid.open_subset_closure_inter (isOpen_rect a b c d)))

private theorem compact_frontier_rect (a b c d : ℚ) : IsCompact (frontier (rect a b c d)) :=
  ((isCompact_closure_Ioo.prod isCompact_closure_Ioo) : IsCompact
    (closure (Ioo (a : ℝ) b) ×ˢ closure (Ioo (c : ℝ) d))).of_isClosed_subset isClosed_frontier
      (by rw [← closure_prod_eq]; exact frontier_subset_closure)

private theorem frontier_rect_subset_grid {a b c d : ℚ} (hab : a < b) (hcd : c < d) :
    frontier (rect a b c d) ⊆ grid := by
  unfold rect
  rw [frontier_prod_eq, frontier_Ioo (by exact_mod_cast hab : (a : ℝ) < b),
    frontier_Ioo (by exact_mod_cast hcd : (c : ℝ) < d)]
  rintro ⟨x, y⟩ (⟨_, hy⟩ | ⟨hx, _⟩)
  · apply mem_grid.mpr
    right
    rcases (show y = (c : ℝ) ∨ y = (d : ℝ) from hy) with he | he
    · exact ⟨c, he.symm⟩
    · exact ⟨d, he.symm⟩
  · apply mem_grid.mpr
    left
    rcases (show x = (a : ℝ) ∨ x = (b : ℝ) from hx) with he | he
    · exact ⟨a, he.symm⟩
    · exact ⟨b, he.symm⟩

private theorem compactOpen_of_grid_subset {P : Set Plane} (hP : grid ⊆ P) :
    CompactOpenHomeoGroup P := by
  let : LocallyConnectedSpace P := locallyConnected_of_grid_subset hP
  refine compactOpenHomeoGroup_of_compact_frontier_basis fun x U hU hxU ↦ ?_
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨a, b, c, d, hab, hcd, hx, hsub⟩ := exists_rect_subset hW hxU
  let R := rect a b c d
  refine ⟨Subtype.val ⁻¹' R, (isOpen_rect a b c d).preimage continuous_subtypeVal,
    hx, preimage_mono hsub, ?_⟩
  have hK : IsCompact (Subtype.val ⁻¹' frontier R : Set P) := by
    rw [IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe, inter_eq_right.mpr
      ((frontier_rect_subset_grid hab hcd).trans hP)]
    exact compact_frontier_rect a b c d
  exact hK.of_isClosed_subset isClosed_frontier (continuous_subtypeVal.frontier_preimage_subset _)

private theorem not_cdh_saturation (T : Set (Plane ≃ₜ Plane)) (hT : T.Countable) :
    ¬CountableDenseHomogeneousSpace (saturation T) := by
  obtain ⟨F, hFc, hFn, hcover⟩ := exists_nowhereDense_cover T hT
  let e : ℝ → saturation T := fun x ↦ ⟨(x, 0), grid_subset_saturation T
    (mem_grid.mpr (Or.inr ⟨0, by norm_num⟩))⟩
  have he : Continuous e := (continuous_id.prodMk continuous_const).subtype_mk _
  exact not_cdh_of_closed_nowhereDense_cover F hFc hFn hcover e he
    (fun _ _ h ↦ congrArg (fun x : saturation T ↦ x.val.1) h)

open FrontierMined

/-- The saturation of the rational grid under countably many supported plane motions resolves
TBE-OP-5064. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x051CompactOpenHomeoGroupAndStronglyLocallyHomoHC5FB9C := by
  let : StronglyLocallyHomogeneousSpace Plane := HomeoGroups.plane_slh
  obtain ⟨B, S, hB, hSc, hS⟩ := exists_countable_supported_motions (X := Plane)
  let T := S ∪ Homeomorph.symm '' S
  exact ⟨saturation T, inferInstance, compactOpen_of_grid_subset (grid_subset_saturation T),
    not_cdh_saturation T (hSc.union (hSc.image _)), inferInstance,
    stronglyLocallyHomogeneousSpace_of_invariant_motions hB hS
      (fun _ hf ↦ saturation_invariant S hf),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5064

end
end _Consolidated_046
