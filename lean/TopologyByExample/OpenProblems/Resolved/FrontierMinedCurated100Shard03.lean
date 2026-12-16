/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Spaces.FlipUltrafilterSequences
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.RatApex
public import TopologyByExample.Spaces.Strands
public import TopologyByExample.Spaces.ThetaSpace
public import TopologyByExample.Spaces.UltraconnectedBetaNat
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BaireUncountableOpen
public import TopologyByExample.Theorems.BiconnectedNonT0
public import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquareSober
public import TopologyByExample.Theorems.LowerSetWellOrder
public import TopologyByExample.Theorems.RadialPSpace
public import TopologyByExample.Theorems.RationalCone
public import TopologyByExample.Theorems.SeparablePSpaceLocallyPathConnected
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallSetTopology
import TopologyByExample.Theorems.UniqueSequentialPaths

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard03`

Consolidated from 16 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp7909.lean
section _Consolidated_001

/-!
# A countable sequentially discrete space with a dispersion point (TBE-OP-7909)

The refined rationals with an apex (`TopologyByExample.RatApex`) have a dispersion point, are
sequentially discrete, and are not countable dense homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp7909

/-- TBE-OP-7909 has a positive answer. -/
theorem curated100Frontier7909 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7909 :=
  ⟨RatApex, inferInstance, inferInstance, inferInstance,
    RatApex.not_countableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp7909

end
end _Consolidated_001

-- Source: TbeOp7958.lean
section _Consolidated_002

/-!
# TBE-OP-7958

A large well-order with the co-small topology is hereditarily
separable, uncountable, and has no nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.SmallSetTopology`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SmallSetTopology TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp7958

/-- `Curated100Frontier7958` holds: a large well-order with the co-small topology is hereditarily
separable, uncountable, and has no nontrivial convergent sequence. -/
theorem curated100Frontier7958 : OpenProblems.FrontierMined.Curated100Frontier7958 := by
  let _ : TopologicalSpace Big := coSmallTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ (U = ∅ ∨ IsSmall Uᶜ) := fun _ ↦ Iff.rfl
  have := sequentiallyDiscreteSpace_coSmall hX
  exact ⟨Big, _, hereditarilySeparableSpace_coSmall hX, not_countable_big,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp7958

end
end _Consolidated_002

-- Source: TbeOp8004.lean
section _Consolidated_003

/-!
# Rationally many graphs over a dispersion-point space (TBE-OP-8004)

Let `F` be a nontrivial connected metric space with a point `v` such that `F ∖ {v}` is totally
disconnected (for instance the Knaster–Kuratowski fan with its apex). Inside `F × ℝ` consider the
union `X` of the graphs `G_q` of the maps `x ↦ q · d(x, v)`, `q ∈ ℚ`.

* `X` is metrizable, as a subspace of a metric space.
* `X` is connected: each `G_q` is a continuous image of `F`, and all of them contain `(v, 0)`.
* `(v, 0)` is a dispersion point: on `X ∖ {(v, 0)}` the first coordinate and the ratio
  `s / d(x, v)` (a rational number) are continuous, so a connected subset has constant first
  coordinate and constant ratio, hence is a single point.
* `X` is meagre: each `G_q` is closed, and has empty interior, since near any of its points off
  the fibre over `v` lie points `(x, r · d(x, v))` with `r ≠ q` rational, and every neighbourhood of
  `(v, 0)` in `G_q` contains such points as `v` is not isolated in `F`.

This settles TBE-OP-8004 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8004

variable {F : Type*} [MetricSpace F]

/-- The union of the graphs of `x ↦ q · d(x, v)` for rational `q`. -/
def graphs (v : F) : Set (F × ℝ) := {p | ∃ q : ℚ, p.2 = q * dist p.1 v}

/-- The point of the `q`-th graph over `x`. -/
def graphPt (v : F) (q : ℚ) (x : F) : graphs v := ⟨(x, q * dist x v), q, rfl⟩

/-- The base point `(v, 0)`. -/
def base (v : F) : graphs v := graphPt v 0 v

/-- The graph maps are continuous. -/
theorem continuous_graphPt (v : F) (q : ℚ) : Continuous (graphPt v q) := by
  unfold graphPt; fun_prop

/-- Every graph passes through the base point. -/
theorem graphPt_self (v : F) (q : ℚ) : graphPt v q v = base v := by
  simp [graphPt, base]

/-- A point of `X` over `v` is the base point. -/
theorem eq_base_of_fst_eq {v : F} {p : graphs v} (h : p.val.1 = v) : p = base v := by
  obtain ⟨q, hq⟩ := p.property
  refine Subtype.ext (Prod.ext h ?_)
  rw [hq, h]
  simp [base, graphPt]

/-- The union of the graphs is connected. -/
theorem preconnectedSpace [PreconnectedSpace F] (v : F) : PreconnectedSpace (graphs v) := by
  have hU : (⋃ q : ℚ, range (graphPt v q)) = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨q, hq⟩ := p.property
    exact mem_iUnion.2 ⟨q, p.val.1, Subtype.ext (Prod.ext rfl hq.symm)⟩
  refine ⟨?_⟩
  rw [← hU]
  exact isPreconnected_iUnion ⟨base v, mem_iInter.2 fun q ↦ ⟨v, graphPt_self v q⟩⟩
    fun q ↦ isPreconnected_range (continuous_graphPt v q)

/-- A preconnected set of reals made of rationals has at most one point. -/
theorem subsingleton_of_subset_range_rat {S : Set ℝ} (hS : IsPreconnected S)
    (hSQ : S ⊆ range ((↑) : ℚ → ℝ)) : S.Subsingleton := by
  intro a ha b hb
  by_contra hab
  wlog hlt : a < b generalizing a b
  · exact this hb ha (Ne.symm hab) (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hab))
  obtain ⟨r, hr, har, hrb⟩ := exists_irrational_btwn hlt
  obtain ⟨q, hq⟩ := hSQ (hS.Icc_subset ha hb ⟨har.le, hrb.le⟩)
  exact hr ⟨q, hq⟩

/-- The base point is a dispersion point. -/
theorem isTotallyDisconnected_compl_base {v : F} (hF : IsTotallyDisconnected ({v}ᶜ : Set F)) :
    IsTotallyDisconnected ({base v}ᶜ : Set (graphs v)) := by
  intro t ht htc
  have hne : ∀ p ∈ t, p.val.1 ≠ v := fun p hp h ↦ ht hp (eq_base_of_fst_eq h)
  have hfst : ((fun p : graphs v ↦ p.val.1) '' t).Subsingleton :=
    hF _ (fun x ⟨p, hp, hpx⟩ ↦ hpx ▸ hne p hp)
      (htc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
  set ρ : graphs v → ℝ := fun p ↦ p.val.2 / dist p.val.1 v
  have hρ : ContinuousOn ρ t := by
    refine ContinuousOn.div (continuous_snd.comp continuous_subtypeVal).continuousOn
      ((continuous_fst.comp continuous_subtypeVal).dist continuous_const).continuousOn
      fun p hp ↦ dist_ne_zero.2 (hne p hp)
  have hρQ : ∀ p ∈ t, ρ p ∈ range ((↑) : ℚ → ℝ) := fun p hp ↦ by
    obtain ⟨q, hq⟩ := p.property
    refine ⟨q, ?_⟩
    simp only [ρ, hq]
    rw [mul_div_assoc, div_self (dist_ne_zero.2 (hne p hp)), mul_one]
  have hsnd : (ρ '' t).Subsingleton :=
    subsingleton_of_subset_range_rat (htc.image ρ hρ) (fun _ ⟨p, hp, hpx⟩ ↦ hpx ▸ hρQ p hp)
  intro p hp p' hp'
  have h1 : p.val.1 = p'.val.1 := hfst ⟨p, hp, rfl⟩ ⟨p', hp', rfl⟩
  have h2 : ρ p = ρ p' := hsnd ⟨p, hp, rfl⟩ ⟨p', hp', rfl⟩
  have hd : dist p.val.1 v ≠ 0 := dist_ne_zero.2 (hne p hp)
  refine Subtype.ext (Prod.ext h1 ?_)
  simp only [ρ, h1] at h2
  rw [← h1] at h2
  exact (div_left_inj₀ hd).1 h2

/-- The `q`-th graph as a subset of `X`. -/
def graphSet (v : F) (q : ℚ) : Set (graphs v) := {p | p.val.2 = q * dist p.val.1 v}

/-- Each graph is closed in `X`. -/
theorem isClosed_graphSet (v : F) (q : ℚ) : IsClosed (graphSet v q) :=
  isClosed_eq (continuous_snd.comp continuous_subtypeVal)
    (continuous_const.mul ((continuous_fst.comp continuous_subtypeVal).dist continuous_const))

/-- Each graph has empty interior in `X`. -/
theorem interior_graphSet [PreconnectedSpace F] [Nontrivial F] (v : F) (q : ℚ) :
    interior (graphSet v q) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun z hz ↦ ?_
  set U := interior (graphSet v q)
  have hUo : IsOpen U := isOpen_interior
  have hUG : U ⊆ graphSet v q := interior_subset
  -- a point of `U` off the fibre over `v`
  obtain ⟨z', hz'U, hz'v⟩ : ∃ z' ∈ U, z'.val.1 ≠ v := by
    by_cases hzv : z.val.1 = v
    · have hzb : z = base v := eq_base_of_fst_eq hzv
      have hW : IsOpen (graphPt v q ⁻¹' U) := hUo.preimage (continuous_graphPt v q)
      have hvW : v ∈ graphPt v q ⁻¹' U := by
        rw [mem_preimage, graphPt_self, ← hzb]; exact hz
      by_contra hcon
      push Not at hcon
      have hsub : graphPt v q ⁻¹' U = {v} := by
        refine subset_antisymm (fun x hx ↦ ?_) (singleton_subset_iff.2 hvW)
        exact hcon _ hx
      have hcl : IsClopen ({v} : Set F) := ⟨isClosed_singleton, hsub ▸ hW⟩
      rcases isClopen_iff.1 hcl with h | h
      · exact (singleton_nonempty v).ne_empty h
      · obtain ⟨w, hw⟩ := exists_ne v
        have : w ∈ ({v} : Set F) := h ▸ mem_univ w
        exact hw this
    · exact ⟨z, hz, hzv⟩
  set x := z'.val.1
  have hd : 0 < dist x v := dist_pos.2 hz'v
  let ψ : ℚ → graphs v := fun r ↦ graphPt v r x
  have hψ : Continuous ψ := by
    unfold ψ graphPt; fun_prop
  have hψq : ψ q = z' := by
    refine Subtype.ext (Prod.ext rfl ?_)
    exact (hUG hz'U).symm
  have hV : IsOpen (ψ ⁻¹' U) := hUo.preimage hψ
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV q (by rw [mem_preimage, hψq]; exact hz'U)
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show (q : ℝ) < q + ε by linarith)
  have hrU : ψ r ∈ U := hball (by
    rw [Metric.mem_ball, Rat.dist_eq, abs_lt]
    constructor <;> linarith)
  have h := hUG hrU
  simp only [graphSet, ψ, graphPt, mem_ofPred_eq] at h
  have : (r : ℝ) = q := mul_right_cancel₀ hd.ne' h
  exact absurd this hr1.ne'

/-- `X` is meagre in itself. -/
theorem isMeagre_univ [PreconnectedSpace F] [Nontrivial F] (v : F) :
    IsMeagre (univ : Set (graphs v)) := by
  have hU : (⋃ q : ℚ, graphSet v q) = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨q, hq⟩ := p.property
    exact mem_iUnion.2 ⟨q, hq⟩
  rw [← hU]
  exact isMeagre_iUnion fun q ↦ ((isClosed_graphSet v q).isNowhereDense_iff.2
    (interior_graphSet v q)).isMeagre

/-- The fan is nontrivial. -/
theorem nontrivial_fan : Nontrivial KnasterKuratowskiFan := by
  refine ⟨⟨KnasterKuratowski.toFan KnasterKuratowski.baseParam, KnasterKuratowski.apexPt, ?_⟩⟩
  have : KnasterKuratowski.toFan KnasterKuratowski.baseParam ∈
      ({KnasterKuratowski.apexPt}ᶜ : Set KnasterKuratowskiFan) := by
    rw [← KnasterKuratowski.range_toFan]; exact mem_range_self _
  exact this

/-- TBE-OP-8004 holds: there is a metrizable space with a dispersion point that is meagre in
itself. -/
theorem curated100Frontier8004 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8004 := by
  have : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  have : Nontrivial KnasterKuratowskiFan := nontrivial_fan
  refine ⟨graphs KnasterKuratowski.apexPt, inferInstance, ?_, inferInstance, fun h ↦ h ?_⟩
  · exact { toPreconnectedSpace := preconnectedSpace _
            exists_point := ⟨base _, isTotallyDisconnected_compl_base
              KnasterKuratowski.isTotallyDisconnected_compl_apexPt⟩ }
  · exact isMeagre_univ _

end TopologyByExample.OpenProblems.Solutions.TbeOp8004

end
end _Consolidated_003

-- Source: TbeOp8063.lean
section _Consolidated_004

/-!
# An anticompact space with a dispersion point that is not strongly connected (TBE-OP-8063)

The Knaster–Kuratowski fan is a Baire metric space without isolated points, so its nonempty open
sets are uncountable. Its countable-deletion refinement therefore is anticompact, keeps the apex
as a dispersion point, and has the distance to the apex as a nonconstant continuous real function.

The refinement is `TopologyByExample.CountableDeletion`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8063

open TopologyByExample.KnasterKuratowski

/-- The Knaster–Kuratowski fan has no isolated points. -/
theorem fanNotIsolated (x : KnasterKuratowskiFan) : ¬ IsOpen ({x} : Set KnasterKuratowskiFan) := by
  intro h
  by_cases hx : x = apexPt
  · subst hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 h apexPt rfl
    obtain ⟨q', -, hq'⟩ := exists_toFan_near_apex baseParam hε
    exact (range_toFan.subset ⟨q', rfl⟩) (hball hq')
  · obtain ⟨q, rfl⟩ : x ∈ range toFan := range_toFan ▸ hx
    have hpre : toFan ⁻¹' {toFan q} = {q} := by
      ext r
      simp [isEmbedding_toFan.injective.eq_iff]
    exact not_isOpen_singleton_params q (hpre ▸ h.preimage continuous_toFan)

/-- Every nonempty open set of the Knaster–Kuratowski fan is uncountable. -/
theorem fanNotCountable (U : Set KnasterKuratowskiFan) (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  have := KnasterKuratowskiFan.baireSpace
  exact notCountableOfIsOpen fanNotIsolated hU hne

/-- TBE-OP-8063 has a positive answer. -/
theorem curated100Frontier8063 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8063 := by
  have := KnasterKuratowskiFan.preconnectedSpace
  have hpre : PreconnectedSpace (CountableDeletion KnasterKuratowskiFan) :=
    CountableDeletion.preconnectedSpace fanNotCountable
  have hdisp : IsTotallyDisconnected
      ({CountableDeletion.mk apexPt}ᶜ : Set (CountableDeletion KnasterKuratowskiFan)) := by
    refine CountableDeletion.isTotallyDisconnectedOfOut ?_
    convert isTotallyDisconnected_compl_apexPt using 1
    ext z
    exact ⟨fun ⟨y, hy, hyz⟩ ↦ hyz ▸ hy, fun hz ↦ ⟨z, hz, rfl⟩⟩
  refine ⟨CountableDeletion KnasterKuratowskiFan, inferInstance,
    CountableDeletion.anticompactSpace, @HasDispersionPoint.mk _ _ hpre ⟨_, hdisp⟩, ?_⟩
  intro h
  have hne : toFan baseParam ≠ apexPt := range_toFan.subset ⟨baseParam, rfl⟩
  have := h.apply_eq_apply
    ⟨fun y ↦ dist (CountableDeletion.out y) apexPt,
      CountableDeletion.continuousOut.dist continuous_const⟩
    (CountableDeletion.mk (toFan baseParam)) (CountableDeletion.mk apexPt)
  simp only [ContinuousMap.coe_mk] at this
  change dist (toFan baseParam) apexPt = dist apexPt apexPt at this
  rw [dist_self, dist_eq_zero] at this
  exact hne this

end TopologyByExample.OpenProblems.Solutions.TbeOp8063

end
end _Consolidated_004

-- Source: TbeOp8066.lean
section _Consolidated_005

/-!
# TBE-OP-8066

A KC, locally path-connected space that is not Hausdorff.

The witness and lemmas are in `TopologyByExample.ThetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ThetaSpace TopologyByExample.ThetaSpace.TP

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8066

/-- `TBE-OP-8066`: a KC, locally path-connected space that is not Hausdorff. -/
theorem curated100Frontier8066 : Curated100Frontier8066 :=
  ⟨TP (cocountable : Filter ℝ), inferInstance, kcSpace cocountable_compl_mem, inferInstance,
    @not_t2Space _ _ cocountable_neBot⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8066

end
end _Consolidated_005

-- Source: TbeOp8111.lean
section _Consolidated_006

/-!
# TBE-OP-8111

`βℕ` with a point added for each finite set of ultrafilters
contains `βℕ`, is ultraconnected, and has no nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.UltraconnectedBetaNat`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.UltraconnectedBetaNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8111

/-- `Curated100Frontier8111` holds: `βℕ` with a point added for each finite set of ultrafilters
contains `βℕ`, is ultraconnected, and has no nontrivial convergent sequence. -/
theorem curated100Frontier8111 : OpenProblems.FrontierMined.Curated100Frontier8111 :=
  ⟨UB, inferInstance, inferInstance, inferInstance, not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8111

end
end _Consolidated_006

-- Source: TbeOp8123.lean
section _Consolidated_007

/-!
# A radial space without nontrivial convergent sequences is a P-space (TBE-OP-8123)

Radial spaces without nontrivial convergent sequences are P-spaces
(`TopologyByExample.pSpace_of_radial_of_not_hasNontrivialConvergentSequence`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8123

/-- TBE-OP-8123 is false: a radial space with no nontrivial convergent sequence is a P-space. -/
theorem not_curated100Frontier8123 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8123 := by
  rintro ⟨X, _, _, h₁, h₂⟩
  exact h₂ (pSpace_of_radial_of_not_hasNontrivialConvergentSequence h₁)

end TopologyByExample.OpenProblems.Solutions.TbeOp8123

end
end _Consolidated_007

-- Source: TbeOp8172.lean
section _Consolidated_008

/-!
# An arc connected homogeneous space that is not locally path connected (TBE-OP-8172)

The witness is the image of the real line in the product `∏ₙ ℝ/ℤ` under
`t ↦ (t / 2 ^ n)ₙ`, the path component of the identity in the dyadic solenoid. It is a subgroup,
hence homogeneous, and the parametrization is a continuous injection, so segments of the line give
arcs. Near the identity, the principal value of the first coordinate is a continuous real
parameter `s`; along a path, each coordinate minus `s / 2 ^ n` takes values in a countable set and
so is constant. The points `φ (2 ^ k)` converge to the identity, but are not joined to it by a path
on which the first coordinate avoids `1/2`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8172

/-- The dyadic solenoid parametrization `t ↦ (t / 2 ^ n)ₙ` of the real line. -/
noncomputable def solenoidParam : ℝ →+ (ℕ → AddCircle (1 : ℝ)) where
  toFun t := fun n ↦ ((t / 2 ^ n : ℝ) : AddCircle (1 : ℝ))
  map_zero' := by ext n; simp
  map_add' a b := by ext n; simp [add_div]

/-- The path component of the identity of the dyadic solenoid, as a subgroup of the product. -/
abbrev SolenoidLine : Type := solenoidParam.range

/-- The coordinates of the solenoid parametrization. -/
lemma solenoidParam_apply (t : ℝ) (n : ℕ) :
    solenoidParam t n = ((t / 2 ^ n : ℝ) : AddCircle (1 : ℝ)) := rfl

/-- The solenoid parametrization is continuous. -/
lemma continuous_solenoidParam : Continuous solenoidParam :=
  continuous_pi fun _ ↦ (AddCircle.continuous_mk' 1).comp (continuous_id.div_const _)

/-- The solenoid parametrization is injective. -/
lemma injective_solenoidParam : Function.Injective solenoidParam := by
  rw [injective_iff_map_eq_zero]
  intro t ht
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt |t| (by norm_num : (1 : ℝ) < 2)
  have h := congrFun ht n
  rw [solenoidParam_apply, Pi.zero_apply, AddCircle.coe_eq_zero_iff] at h
  obtain ⟨z, hz⟩ := h
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have ht' : t = z * 2 ^ n := by
    rw [zsmul_eq_mul, mul_one] at hz
    field_simp at hz
    linarith
  have hz1 : |(z : ℝ)| < 1 := by
    rw [ht', abs_mul, abs_of_pos h2] at hn
    nlinarith [abs_nonneg (z : ℝ)]
  have hz0 : z = 0 := by
    have : |z| < 1 := by exact_mod_cast hz1
    obtain ⟨h1, h2⟩ := abs_lt.1 this
    omega
  simp [ht', hz0]

/-- The point of the solenoid line with parameter `t`. -/
noncomputable def pt (t : ℝ) : SolenoidLine := ⟨solenoidParam t, t, rfl⟩

/-- The parametrization of the solenoid line is continuous. -/
lemma continuous_pt : Continuous pt := continuous_solenoidParam.subtype_mk _

/-- The parameter `0` gives the identity. -/
lemma pt_zero : pt 0 = 0 := Subtype.ext (map_zero solenoidParam)

/-- The points with parameter `2 ^ k` converge to the identity. -/
lemma tendsto_pt_two_pow : Tendsto (fun k : ℕ ↦ pt (2 ^ k)) atTop (𝓝 0) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro n
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop n] with k hk
  change (0 : AddCircle (1 : ℝ)) = solenoidParam (2 ^ k) n
  have hpow : (2 : ℝ) ^ k / 2 ^ n = 2 ^ (k - n) := by
    rw [pow_sub₀ _ two_ne_zero hk, div_eq_mul_inv]
  rw [solenoidParam_apply, hpow]
  have : ((2 : ℝ) ^ (k - n)) = ((2 ^ (k - n) : ℕ) : ℝ) := by push_cast; rfl
  rw [this, ← nsmul_one, AddCircle.coe_nsmul, AddCircle.coe_period, smul_zero]

/-- The solenoid line is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace SolenoidLine := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨a, ha⟩ := x.property
  obtain ⟨b, hb⟩ := y.property
  have hab : a ≠ b := by
    rintro rfl
    exact hxy (Subtype.ext (ha.symm.trans hb))
  let γ : Path x y :=
    { toFun := fun τ ↦ pt (a + (τ : ℝ) * (b - a))
      continuous_toFun := continuous_pt.comp (continuous_const.add
        (continuous_subtypeVal.mul continuous_const))
      source' := Subtype.ext (by simp [pt, ha])
      target' := Subtype.ext (by simp [pt, hb]) }
  refine ⟨γ, (γ.continuous.isClosedEmbedding fun s t hst ↦ ?_).isEmbedding⟩
  have h1 : a + (s : ℝ) * (b - a) = a + (t : ℝ) * (b - a) :=
    injective_solenoidParam (congrArg Subtype.val hst)
  have h2 : (b - a) ≠ 0 := sub_ne_zero.2 hab.symm
  exact Subtype.ext (mul_right_cancel₀ h2 (add_left_cancel h1))

/-- The solenoid line is homogeneous, being a topological group. -/
theorem homogeneousSpace : HomogeneousSpace SolenoidLine :=
  ⟨fun x y ↦ ⟨Homeomorph.addLeft (y - x), by simp⟩⟩

/-- A real number of the form `j / 2 ^ m - r`, with `j` and `r` integers, is not `±1 / 2 ^ (m+1)`.
-/
lemma abs_ne_of_int (m : ℕ) (j r : ℤ) :
    |(j : ℝ) / 2 ^ m - r| ≠ 1 / 2 ^ (m + 1) := by
  intro h
  have h2 : (0 : ℝ) < 2 ^ m := by positivity
  have hx : (j : ℝ) / 2 ^ m - r = ((j - r * 2 ^ m : ℤ) : ℝ) / 2 ^ m := by
    push_cast; field_simp
  rw [hx, abs_div, abs_of_pos h2, pow_succ] at h
  have h3 : |((j - r * 2 ^ m : ℤ) : ℝ)| * 2 = 1 := by
    field_simp at h; linarith
  have h4 : |(j - r * 2 ^ m : ℤ)| * 2 = 1 := by exact_mod_cast h3
  omega

/-- The solenoid line is not locally path connected. -/
theorem not_locPathConnectedSpace : ¬ LocallyPathConnectedSpace SolenoidLine := by
  intro hlpc
  let c0 : SolenoidLine → AddCircle (1 : ℝ) := fun x ↦ (x : ℕ → AddCircle (1 : ℝ)) 0
  have hc0 : Continuous c0 := (continuous_apply 0).comp continuous_subtypeVal
  let a : AddCircle (1 : ℝ) := ((-1 / 2 : ℝ) : AddCircle (1 : ℝ))
  let U : Set SolenoidLine := {x | c0 x ≠ a}
  have hU : IsOpen U := isOpen_ne_fun hc0 continuous_const
  have ha0 : (0 : AddCircle (1 : ℝ)) ≠ a := by
    intro h
    have := AddCircle.injOn_coe_Ico (p := (1 : ℝ)) (-1 / 2)
      (show (0 : ℝ) ∈ Ico (-1 / 2) (-1 / 2 + 1) by norm_num)
      (show (-1 / 2 : ℝ) ∈ Ico (-1 / 2) (-1 / 2 + 1) by norm_num) (by simpa [a] using h)
    norm_num at this
  have h0U : (0 : SolenoidLine) ∈ U := ha0
  obtain ⟨V, ⟨hV, hVpc⟩, hVU⟩ :=
    (path_connected_basis (0 : SolenoidLine)).mem_iff.1 (hU.mem_nhds h0U)
  obtain ⟨k, hk⟩ := (tendsto_pt_two_pow.eventually (mem_of_superset hV subset_rfl)).exists
  have hJ := hVpc.joinedIn 0 (mem_of_mem_nhds hV) _ hk
  let γ := hJ.somePath
  have hγU : ∀ τ, γ τ ∈ U := fun τ ↦ hVU (hJ.somePath_mem τ)
  -- the continuous principal parameter along `γ`
  let L : AddCircle (1 : ℝ) → ℝ := fun z ↦ (AddCircle.equivIco 1 (-1 / 2) z : ℝ)
  have hL : ∀ z, z ≠ a → ContinuousAt L z := fun z hz ↦
    continuous_subtypeVal.continuousAt.comp
      (AddCircle.continuousAt_equivIco (p := (1 : ℝ)) (-1 / 2) hz)
  have hLcoe : ∀ z, ((L z : ℝ) : AddCircle (1 : ℝ)) = z := fun z ↦ AddCircle.coe_equivIco
  have hL0 : L 0 = 0 := by
    have h := AddCircle.equivIco_coe_eq (p := (1 : ℝ)) (a := -1 / 2) (x := 0)
      ⟨by norm_num, by norm_num⟩
    rw [AddCircle.coe_zero] at h
    simp only [L, h]
  let s : unitInterval → ℝ := fun τ ↦ L (c0 (γ τ))
  have hs : Continuous s := continuous_iff_continuousAt.2 fun τ ↦
    (hL _ (hγU τ)).comp (f := fun τ ↦ c0 (γ τ)) (hc0.comp γ.continuous).continuousAt
  let m : ℕ := k + 1
  let d : unitInterval → AddCircle (1 : ℝ) := fun τ ↦
    (γ τ : ℕ → AddCircle (1 : ℝ)) m - ((s τ / 2 ^ m : ℝ) : AddCircle (1 : ℝ))
  have hd : Continuous d :=
    ((continuous_apply m).comp (continuous_subtypeVal.comp γ.continuous)).sub
      ((AddCircle.continuous_mk' 1).comp (hs.div_const _))
  -- `d` takes values `↑(j / 2 ^ m)` with `j` an integer
  have hdval : ∀ τ, ∃ j : ℤ, d τ = (((j : ℝ) / 2 ^ m : ℝ) : AddCircle (1 : ℝ)) := by
    intro τ
    obtain ⟨t, ht⟩ := (γ τ).property
    have hc : c0 (γ τ) = ((t : ℝ) : AddCircle (1 : ℝ)) := by
      simp [c0, ← ht, solenoidParam_apply]
    have hst : ((t - s τ : ℝ) : AddCircle (1 : ℝ)) = 0 := by
      rw [AddCircle.coe_sub, ← hc]
      simp only [s]
      rw [hLcoe, sub_self]
    obtain ⟨j, hj⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).1 hst
    refine ⟨j, ?_⟩
    simp only [d, ← ht, solenoidParam_apply]
    rw [← AddCircle.coe_sub, ← sub_div]
    congr 2
    rw [zsmul_eq_mul, mul_one] at hj
    rw [hj]
  have hd0 : d 0 = 0 := by
    have hs0 : s 0 = 0 := by
      simp only [s, Path.source]
      simp only [c0, ZeroMemClass.coe_zero, Pi.zero_apply]
      exact hL0
    simp [d, hs0, Path.source]
  have hd1 : d 1 = (((1 : ℝ) / 2 : ℝ) : AddCircle (1 : ℝ)) := by
    have hc1 : c0 (pt (2 ^ k)) = 0 := by
      simp only [c0, pt, solenoidParam_apply, pow_zero, div_one]
      have : ((2 : ℝ) ^ k) = ((2 ^ k : ℕ) : ℝ) := by push_cast; rfl
      rw [this, ← nsmul_one, AddCircle.coe_nsmul, AddCircle.coe_period, smul_zero]
    have hs1 : s 1 = 0 := by
      simp only [s, Path.target]
      rw [hc1]
      exact hL0
    simp only [d, Path.target, hs1, zero_div, AddCircle.coe_zero, sub_zero]
    simp only [pt, solenoidParam_apply, m]
    congr 1
    rw [pow_succ]
    field_simp
  -- the norm of `d` is continuous, starts at `0` and ends at `1 / 2`
  let e : unitInterval → ℝ := fun τ ↦ ‖d τ‖
  have he : Continuous e := continuous_norm.comp hd
  have he0 : e 0 = 0 := by simp [e, hd0]
  have he1 : e 1 = 1 / 2 := by
    simp only [e, hd1]
    rw [AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) one_ne_zero |>.2]
    · norm_num
    · rw [abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2), abs_one]
  obtain ⟨τ, hτ⟩ := intermediate_value_univ 0 1 he
    (show (1 : ℝ) / 2 ^ (m + 1) ∈ Icc (e 0) (e 1) by
      rw [he0, he1]
      refine ⟨by positivity, ?_⟩
      rw [div_le_div_iff_of_pos_left one_pos (by positivity) (by norm_num)]
      calc (2 : ℝ) = 2 ^ 1 := (pow_one 2).symm
        _ ≤ 2 ^ (m + 1) := pow_le_pow_right₀ (by norm_num) (by omega))
  obtain ⟨j, hj⟩ := hdval τ
  simp only [e, hj, AddCircle.norm_eq, inv_one, one_mul, mul_one] at hτ
  exact abs_ne_of_int m j (round ((j : ℝ) / 2 ^ m)) hτ

/-- TBE-OP-8172: the path component of the identity in the dyadic solenoid is arc connected and
homogeneous, but not locally path connected. -/
theorem curated100Frontier8172 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8172 :=
  ⟨SolenoidLine, inferInstance, arcConnectedSpace, homogeneousSpace,
    not_locPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8172

end
end _Consolidated_008

-- Source: TbeOp8257.lean
section _Consolidated_009

/-!
# TBE-OP-8257

A locally arc-connected space with unique sequential limits that is not
Hausdorff.

The witness and lemmas are in `TopologyByExample.ThetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ThetaSpace TopologyByExample.ThetaSpace.TP

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8257

/-- `TBE-OP-8257`: a locally arc-connected space with unique sequential limits that is not
Hausdorff. -/
theorem curated100Frontier8257 : Curated100Frontier8257 := by
  have := kcSpace cocountable_compl_mem
  exact ⟨TP (cocountable : Filter ℝ), inferInstance, .of_kcSpace inferInstance,
    uniqueSequentialLimitsSpace_of_kcSpace, @not_t2Space _ _ cocountable_neBot⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8257

end
end _Consolidated_009

-- Source: TbeOp8267.lean
section _Consolidated_010

/-!
# A meagre perfectly normal space with a dispersion point (TBE-OP-8267)

The rational cone over the Knaster–Kuratowski fan (`TopologyByExample.RationalCone.Cone`) is
connected, has a dispersion point, is metrizable and is meagre in itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8267

/-- The apex of the Knaster–Kuratowski fan is not isolated. -/
theorem neBot_apex : (𝓝[≠] KnasterKuratowski.apexPt).NeBot := by
  rw [← mem_closure_iff_nhdsWithin_neBot, ← KnasterKuratowski.range_toFan]
  exact KnasterKuratowski.denseRange_toFan _

/-- TBE-OP-8267 holds: the rational cone over the Knaster–Kuratowski fan. -/
theorem curated100Frontier8267 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8267 := by
  have := KnasterKuratowskiFan.preconnectedSpace
  have := neBot_apex
  refine ⟨RationalCone.Cone KnasterKuratowski.apexPt, inferInstance,
    { toPreconnectedSpace := RationalCone.preconnectedSpace _
      exists_point := ⟨RationalCone.vertex _,
          RationalCone.isTotallyDisconnected_compl_vertex _
        KnasterKuratowski.isTotallyDisconnected_compl_apexPt⟩ },
    inferInstance, fun h => h (RationalCone.isMeagre_univ _)⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp8267

end
end _Consolidated_010

-- Source: TbeOp8271.lean
section _Consolidated_011

/-!
# A locally path connected space with unique sequential limits whose square is not KC (TBE-OP-8271)

The strand space (`TopologyByExample.Strands`) is locally path connected and has unique
sequential limits, but its square is not KC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8271

/-- `Curated100Frontier8271` holds: the strand space is locally path connected, has unique
sequential limits, and does not have a KC square. -/
theorem curated100Frontier8271 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8271 :=
  ⟨Strands, inferInstance, inferInstance, inferInstance, Strands.not_kcSquare⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8271

end
end _Consolidated_011

-- Source: TbeOp8272.lean
section _Consolidated_012

/-!
# TBE-OP-8272

A biconnected space that is not `T₀` is extremally
disconnected.

The lemmas are in `TopologyByExample.BiconnectedNonT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.BiconnectedNonT0

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8272

/-- `Curated100Frontier8272` is false: a biconnected space that is not `T₀` is extremally
disconnected. -/
theorem not_curated100Frontier8272 :
    ¬OpenProblems.FrontierMined.Curated100Frontier8272 := by
  rintro ⟨X, _, hB, hE, hT⟩
  exact hE (extremallyDisconnected hT)

end TopologyByExample.OpenProblems.Solutions.TbeOp8272

end
end _Consolidated_012

-- Source: TbeOp8277.lean
section _Consolidated_013

/-!
# Compact perfectly normal spaces have weight at most the continuum (TBE-OP-8277)

A compact space is countably compact, and every countably compact perfectly normal space has a
base of cardinality at most the continuum
(`weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace`, which passes to the
separation quotient and uses first countability with the countable chain condition). No
separation axiom is assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8277

/-- TBE-OP-8277 is false: every compact perfectly normal space has weight at most `𝔠`. -/
theorem not_curated100Frontier8277 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8277 := by
  rintro ⟨X, _, _, _, h⟩
  exact h weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8277

end
end _Consolidated_013

-- Source: TbeOp8304.lean
section _Consolidated_014

/-!
# An extremally disconnected homogeneous space that is not locally connected (TBE-OP-8304)

The witness and its properties are in `TopologyByExample.Spaces.FlipUltrafilterSequences`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.FlipUltrafilterSequences

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8304

/-- Resolution of `TBE-OP-8304`: the ultrafilter topology on boolean sequences is extremally
disconnected and homogeneous and not locally connected. -/
theorem curated100Frontier8304 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8304 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_locallyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8304

end
end _Consolidated_014

-- Source: TbeOp8310.lean
section _Consolidated_015

/-!
# TBE-OP-8310

A hereditarily paracompact space with KC square is
sober.

The lemmas are in `TopologyByExample.KCSquareSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.KCSquareSober

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8310

/-- `Curated100Frontier8310` is false: a hereditarily paracompact space with KC square is
sober. -/
theorem not_curated100Frontier8310 : ¬OpenProblems.FrontierMined.Curated100Frontier8310 := by
  rintro ⟨X, _, hP, hK, hS⟩
  exact hS soberSpace_of_hereditarilyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8310

end
end _Consolidated_015

-- Source: TbeOp8337.lean
section _Consolidated_016

/-!
# Every separable P-space is locally path connected (TBE-OP-8337)

Separable P-spaces are locally path connected
(`TopologyByExample.locallyPathConnectedSpace_of_pSpace_separable`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8337

/-- TBE-OP-8337 is false: every separable P-space is locally path connected. -/
theorem not_curated100Frontier8337 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8337 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyPathConnectedSpace_of_pSpace_separable

end TopologyByExample.OpenProblems.Solutions.TbeOp8337

end
end _Consolidated_016
