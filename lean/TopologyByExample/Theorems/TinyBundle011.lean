/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Subpath
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle007
public import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.TinyBundle011`

Antichain bundle of 8 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArcJoining
section _Consolidated_001

/-!
# Joining arcs in Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two points coincide or there is an injective path between them. -/
def ArcJoined (x y : X) : Prop := x ≠ y → ∃ p : Path x y, Function.Injective p

/-- Continuous injections preserve joining by arcs. -/
theorem ArcJoined.map {x y : X} (h : ArcJoined x y) {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) : ArcJoined (f x) (f y) := by
  intro hne
  obtain ⟨p, hp⟩ := h (fun e ↦ hne (congrArg f e))
  exact ⟨p.map hf, hi.comp hp⟩

/-- Joining by arcs is symmetric. -/
theorem ArcJoined.symm {x y : X} (h : ArcJoined x y) : ArcJoined y x := by
  intro hne
  obtain ⟨p, hp⟩ := h (Ne.symm hne)
  exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩

private theorem injective_subpath {x y : X} (p : Path x y) (hp : Function.Injective p)
    {a b : unitInterval} (hab : a ≠ b) : Function.Injective (p.subpath a b) := by
  apply hp.comp
  intro s t he
  have h := congrArg Subtype.val he
  change (1 - (s : ℝ)) * a + s * b = (1 - (t : ℝ)) * a + t * b at h
  have h₀ : ((s : ℝ) - t) * ((b : ℝ) - a) = 0 := by linarith only [h]
  exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp h₀).resolve_right
    (sub_ne_zero.mpr (fun hh ↦ hab (Subtype.ext hh.symm)))))

/-- Joining by arcs is transitive in a Hausdorff space. -/
theorem ArcJoined.trans [T2Space X] {x y z : X} (hxy : ArcJoined x y) (hyz : ArcJoined y z) :
    ArcJoined x z := by
  by_cases he : x = y
  · simpa only [he] using hyz
  by_cases he' : y = z
  · simpa only [← he'] using hxy
  obtain ⟨p, hp⟩ := hxy he
  obtain ⟨q, hq⟩ := hyz he'
  let F := p ⁻¹' range q
  have hclosed : IsClosed F := (isCompact_range q.continuous).isClosed.preimage p.continuous
  have hne : F.Nonempty := ⟨1, 0, q.source.trans p.target.symm⟩
  obtain ⟨a, ha⟩ := hclosed.isCompact.exists_isLeast hne
  obtain ⟨b, hb⟩ := ha.1
  intro hxz
  by_cases ha₀ : a = 0
  · subst a
    have hb₁ : b ≠ 1 := fun hh ↦ hxz (p.source.symm.trans (hb.symm.trans (hh ▸ q.target)))
    exact ⟨(q.subpath b 1).cast (p.source.symm.trans hb.symm) q.target.symm,
      injective_subpath q hq hb₁⟩
  by_cases hb₁ : b = 1
  · subst b
    exact ⟨(p.subpath 0 a).cast p.source.symm (q.target.symm.trans hb),
      injective_subpath p hp (Ne.symm ha₀)⟩
  let r := (p.subpath 0 a).cast p.source.symm rfl
  let s := (q.subpath b 1).cast hb.symm q.target.symm
  have hr : Function.Injective r := injective_subpath p hp (Ne.symm ha₀)
  have hs : Function.Injective s := injective_subpath q hq hb₁
  refine ⟨r.trans s, injective_path_trans r s hr hs ?_⟩
  intro i j hij
  let u := Icc.convexComb 0 a i
  let v := Icc.convexComb b 1 j
  have huv : p u = q v := hij
  have huF : u ∈ F := ⟨v, huv.symm⟩
  have hua : u = a := le_antisymm (Icc.convexComb_le (bot_le : 0 ≤ a) i) (ha.2 huF)
  have hir : r i = p a := congrArg p hua
  exact ⟨hr (hir.trans r.target.symm), hs (hij.symm.trans (hir.trans s.source.symm))⟩

/-- The points joined to a given point by arcs form an open set in a locally arc-connected
Hausdorff space. -/
theorem isOpen_arcJoined [T2Space X] [LocallyInjectivelyPathConnectedSpace X] (x : X) :
    IsOpen {y | ArcJoined x y} := by
  rw [isOpen_iff_mem_nhds]
  intro y hy
  obtain ⟨U, hU, hyU, -, hA⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open y univ isOpen_univ trivial
  apply Filter.mem_of_superset (hU.mem_nhds hyU)
  intro z hz
  have harc : ArcJoined (⟨y, hyU⟩ : U) ⟨z, hz⟩ := hA.exists_injective_path _ _
  exact ArcJoined.trans hy (harc.map continuous_subtypeVal Subtype.val_injective)

/-- A connected locally arc-connected Hausdorff space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_preconnected_locally [T2Space X] [PreconnectedSpace X]
    [LocallyInjectivelyPathConnectedSpace X] : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  let s := {z | ArcJoined x z}
  have hs : IsOpen s := isOpen_arcJoined x
  have hsc : IsOpen sᶜ := by
    rw [isOpen_iff_mem_nhds]
    intro z hz
    have hzz : ArcJoined z z := fun hn ↦ (hn rfl).elim
    apply Filter.mem_of_superset ((isOpen_arcJoined z).mem_nhds hzz)
    intro w hw hxw
    exact hz (ArcJoined.trans hxw (ArcJoined.symm hw))
  have hcl := preconnectedSpace_iff_clopen.mp (inferInstance : PreconnectedSpace X) s
    ⟨isOpen_compl_iff.mp hsc, hs⟩
  rcases hcl with h | h
  · have hx : x ∈ s := fun hn ↦ (hn rfl).elim
    simp [h] at hx
  · exact (show y ∈ s by rw [h]; trivial)

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [ContinuousAdd E] [ContinuousSMul ℝ E]

/-- A segment contained in a subspace joins its endpoints by an arc. -/
theorem arcJoined_of_segment_subset {s : Set E} {x y : s}
    (h : segment ℝ (x : E) (y : E) ⊆ s) : ArcJoined x y := by
  let p := Path.segment (x : E) (y : E)
  have hp (t) : p t ∈ s := h (by rw [← Path.range_segment]; exact mem_range_self t)
  let q : Path x y :=
    { toFun := fun t ↦ ⟨p t, hp t⟩
      continuous_toFun := p.continuous.subtype_mk hp
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  intro hxy
  have hne : (x : E) ≠ (y : E) := fun e ↦ hxy (Subtype.ext e)
  exact ⟨q, fun _ _ he ↦ Path.segment_injective_of_ne hne (congrArg Subtype.val he)⟩

/-- Every star-convex subset of a Hausdorff real topological vector space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_starConvex [T2Space E] {s : Set E} {o : E}
    (hs : StarConvex ℝ o s) : InjectivelyPathConnectedSpace s := by
  refine ⟨fun x y ↦ ?_⟩
  let hub : s := ⟨o, hs.mem ⟨x, x.property⟩⟩
  have h (z : s) : ArcJoined hub z := arcJoined_of_segment_subset (hs.segment_subset z.property)
  exact (h x).symm.trans (h y)

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ContinuumwiseDenseSets
section _Consolidated_002

/-!
# Countable linear covers and continuumwise density

A countable cover by compact sets continuously injected into the real line
provides an actual countable set meeting every nondegenerate subcontinuum.
Baire category finds one cover member with relative interior in the
subcontinuum; boundary bumping finds a smaller nondegenerate connected set
inside it. Its real coordinate contains an interval and hence a rational.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- A countable compact cover with an injective continuous real coordinate on each piece. -/
structure CountableLinearCover (X : Type*) [TopologicalSpace X] where
  /-- The compact pieces. -/
  piece : ℕ → Set X
  /-- Each piece is compact. -/
  compact : ∀ n, IsCompact (piece n)
  /-- The pieces cover the space. -/
  covers : ∀ x, ∃ n, x ∈ piece n
  /-- A continuous real coordinate on each piece. -/
  coordinate : ∀ n, C(piece n, ℝ)
  /-- Each coordinate distinguishes the points of its piece. -/
  injective : ∀ n, Function.Injective (coordinate n)

/-- A compact space with an injective real coordinate has a one-piece linear cover. -/
def CountableLinearCover.ofRealInjection {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (g : C(X, ℝ)) (hg : Function.Injective g) : CountableLinearCover X where
  piece _ := univ
  compact _ := isCompact_univ
  covers _ := ⟨0, mem_univ _⟩
  coordinate _ := g.comp ⟨Subtype.val, continuous_subtypeVal⟩
  injective _ := hg.comp Subtype.val_injective

namespace CountableLinearCover

variable {X : Type*} [MetricSpace X] (D : CountableLinearCover X)

/-- Points with rational coordinate in at least one compact piece. -/
def rationalSet : Set X :=
  ⋃ n, Subtype.val '' ((D.coordinate n) ⁻¹' range (fun q : ℚ ↦ (q : ℝ)))

/-- Injectivity of the coordinates makes the rational-coordinate set countable. -/
theorem countable_rationalSet : D.rationalSet.Countable :=
  countable_iUnion fun n ↦ ((countable_range (fun q : ℚ ↦ (q : ℝ))).preimage
    (D.injective n)).image Subtype.val

/-- Rational-coordinate points meet every nondegenerate subcontinuum. -/
theorem rationalSet_meets_subcontinuum {S : Set X} (hSc : IsCompact S)
    (hS : IsPreconnected S) (hSn : ¬S.Subsingleton) : (S ∩ D.rationalSet).Nonempty := by
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  obtain ⟨a₀, ha₀, b₀, hb₀, hab₀⟩ := Set.not_subsingleton_iff.mp hSn
  let : Nontrivial S := ⟨⟨⟨a₀, ha₀⟩, ⟨b₀, hb₀⟩,
    fun he ↦ hab₀ (congrArg Subtype.val he)⟩⟩
  let : ConnectedSpace S := ⟨inferInstance⟩
  have hclosed (n : ℕ) : IsClosed (Subtype.val ⁻¹' D.piece n : Set S) :=
    (D.compact n).isClosed.preimage continuous_subtypeVal
  have hcover : (⋃ n, Subtype.val ⁻¹' D.piece n : Set S) = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨n, hn⟩ := D.covers z.val
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨n, a, ha⟩ := nonempty_interior_of_iUnion_of_closed hclosed hcover
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (isOpen_interior.mem_nhds ha)
  obtain ⟨b, hba⟩ := exists_ne a
  have hab : 0 < dist a b := dist_pos.mpr hba.symm
  let r := min (ε / 2) (dist a b / 2)
  have hr : 0 < r := lt_min (half_pos hε) (half_pos hab)
  have hre : r < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hrb : r < dist a b := (min_le_right _ _).trans_lt (half_lt_self hab)
  obtain ⟨C, hC, hCc, hCn⟩ := exists_nontrivial_preconnected_closedBall a b hr hrb
  have hmem (z : C) : z.val.val ∈ D.piece n := by
    change z.val ∈ Subtype.val ⁻¹' D.piece n
    apply interior_subset
    apply hball
    exact (Metric.mem_closedBall.mp (hC z.property)).trans_lt hre
  let j : C → D.piece n := fun z ↦ ⟨z.val.val, hmem z⟩
  have hj : Continuous j :=
    (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  let g : C → ℝ := fun z ↦ D.coordinate n (j z)
  have hg : Continuous g := (D.coordinate n).continuous.comp hj
  have hginj : Function.Injective g := by
    intro z w he
    exact Subtype.ext (Subtype.ext
      (congrArg (fun t : D.piece n ↦ t.val) (D.injective n he)))
  let : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hCc
  obtain ⟨u, hu, v, hv, huv⟩ := Set.not_subsingleton_iff.mp hCn
  let u' : C := ⟨u, hu⟩
  let v' : C := ⟨v, hv⟩
  have hne : g u' ≠ g v' := fun he ↦ huv (congrArg Subtype.val (hginj he))
  have hrat : ∃ z : C, ∃ q : ℚ, g z = q := by
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · obtain ⟨q, huq, hqv⟩ := exists_rat_btwn hlt
      obtain ⟨z, hz⟩ := (isPreconnected_range hg).Icc_subset
        (mem_range_self u') (mem_range_self v') ⟨huq.le, hqv.le⟩
      exact ⟨z, q, hz⟩
    · obtain ⟨q, hvq, hqu⟩ := exists_rat_btwn hlt
      obtain ⟨z, hz⟩ := (isPreconnected_range hg).Icc_subset
        (mem_range_self v') (mem_range_self u') ⟨hvq.le, hqu.le⟩
      exact ⟨z, q, hz⟩
  obtain ⟨z, q, hz⟩ := hrat
  exact ⟨z.val.val, z.val.property,
    mem_iUnion.mpr ⟨n, j z, ⟨q, hz.symm⟩, rfl⟩⟩

include D in
/-- A countable compact linear cover constructs a countable continuumwise-dense set. -/
theorem exists_countable_meets_subcontinua : ∃ E : Set X, E.Countable ∧
    ∀ S : Set X, IsCompact S → IsPreconnected S → ¬S.Subsingleton → (S ∩ E).Nonempty :=
  ⟨D.rationalSet, D.countable_rationalSet, fun _ hSc hS hSn ↦
    D.rationalSet_meets_subcontinuum hSc hS hSn⟩

end CountableLinearCover
end TopologyByExample
end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CpDefinitions
section _Consolidated_003

/-!
# `C_p`-spaces as subtypes and `l`-equivalence

The pointwise function space `C_p(X, Y)` is `TopologyByExample.PointwiseFunctionSpace X Y`. It is
often convenient to work instead with the subtype `{f : X → Y // Continuous f}` of the product
`X → Y`, with the subspace topology. `PointwiseFunctionSpace.homeomorphSubtype` identifies the two.

`TopologyByExample.LEquivalent X Y` says that `C_p(X)` and `C_p(Y)` (real-valued functions, in
the subtype presentation) are linearly homeomorphic.

The definition of `l`-equivalence was written by Antigravity (Google's AI model); it was
factored out, and the homeomorphism added, by Claude (Anthropic's AI model) under the direction
of David R. MacIver, who reviews this file and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

universe u v

namespace PointwiseFunctionSpace

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- `C_p(X, Y)` is homeomorphic to the subspace of continuous functions in the product
`X → Y`. -/
def homeomorphSubtype : PointwiseFunctionSpace X Y ≃ₜ {f : X → Y // Continuous f} where
  toFun f := ⟨f.toFun, f.toContinuousMap.continuous⟩
  invFun f := ⟨⟨f.val, f.property⟩⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (isEmbedding_toFun.continuous).subtype_mk _
  continuous_invFun := by
    rw [isEmbedding_toFun.isInducing.continuous_iff]
    exact continuous_subtypeVal

/-- The function underlying the image of `f` is `f` itself. -/
@[simp]
theorem homeomorphSubtype_apply_coe (f : PointwiseFunctionSpace X Y) :
    (homeomorphSubtype f : X → Y) = f.toFun :=
  rfl

end PointwiseFunctionSpace

/-- Two spaces `X` and `Y` are *`l`-equivalent* if there is a linear homeomorphism between
`C_p(X)` and `C_p(Y)`, presented as spaces of continuous real-valued functions with the topology
of pointwise convergence. -/
def LEquivalent (X : Type u) [TopologicalSpace X] (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ h : {f : X → ℝ // Continuous f} ≃ₜ {f : Y → ℝ // Continuous f},
    (∀ f g : {f : X → ℝ // Continuous f}, ∀ x : Y,
      (h ⟨fun t => f.val t + g.val t, f.property.add g.property⟩).val x =
      (h f).val x + (h g).val x) ∧
    (∀ (c : ℝ) (f : {f : X → ℝ // Continuous f}) (x : Y),
      (h ⟨fun t => c * f.val t,
        (continuous_const : Continuous fun _ : X => c).mul f.property⟩).val x =
      c * (h f).val x)

end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DowkerProduct
section _Consolidated_004

/-!
# Normal products and countable paracompactness

The closed-sequence criterion detects failure of normality after taking a product
with a space containing a nontrivial convergent sequence. The converse for compact
metrizable factors is developed alongside this implication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closed sets placed at the points of any sequence form a closed subset
of the product when their first-coordinate sets decrease to the empty set. -/
theorem isClosed_iUnion_prod_singleton_of_antitone [T1Space Y]
    {F : ℕ → Set X} (hFc : ∀ n, IsClosed (F n)) (hFa : Antitone F)
    (hF : ⋂ n, F n = ∅) (y : ℕ → Y) : IsClosed (⋃ n, F n ×ˢ {y n}) := by
  have hlf : LocallyFinite (fun n ↦ F n ×ˢ {y n}) := by
    intro x
    obtain ⟨N, hN⟩ : ∃ N, x.1 ∉ F N := by
      by_contra! h
      exact (eq_empty_iff_forall_notMem.1 hF) x.1 (mem_iInter.2 h)
    refine ⟨Prod.fst ⁻¹' (F N)ᶜ,
      ((hFc N).isOpen_compl.preimage continuous_fst).mem_nhds hN,
      (finite_le_nat N).subset fun n hn ↦ ?_⟩
    change n ≤ N
    by_contra hlt
    obtain ⟨z, hz, hzN⟩ := hn
    exact hzN (hFa (le_of_lt (lt_of_not_ge hlt)) hz.1)
  exact hlf.isClosed_iUnion fun n ↦ (hFc n).prod isClosed_singleton

/-- If a factor contains a sequence converging to a point outside its range,
normality of the product forces countable paracompactness of the other factor. -/
theorem countablyParacompactSpace_of_normalSpace_prod_of_tendsto [T1Space Y]
    [NormalSpace (X × Y)] {y : ℕ → Y} {z : Y} (hy : ∀ n, y n ≠ z)
    (hz : Tendsto y atTop (𝓝 z)) : CountablyParacompactSpace X := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hFc hFa hF
  let A : Set (X × Y) := ⋃ n, F n ×ˢ {y n}
  let B : Set (X × Y) := Prod.snd ⁻¹' {z}
  have hA : IsClosed A := isClosed_iUnion_prod_singleton_of_antitone hFc hFa hF y
  have hB : IsClosed B := isClosed_singleton.preimage continuous_snd
  have hAB : A ⊆ Bᶜ := by
    intro p hpA hpB
    obtain ⟨n, hn⟩ := mem_iUnion.1 hpA
    exact hy n ((mem_singleton_iff.1 hn.2).symm.trans hpB)
  obtain ⟨U, hUo, hAU, hUB⟩ := normal_exists_closure_subset hA hB.isOpen_compl hAB
  refine ⟨fun n ↦ (fun x : X ↦ (x, y n)) ⁻¹' U,
    fun n ↦ hUo.preimage (continuous_id.prodMk continuous_const), ?_, ?_⟩
  · intro n x hx
    exact hAU (mem_iUnion.2 ⟨n, hx, rfl⟩)
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hxy : ∀ n, (x, y n) ∈ closure U := fun n ↦
      (continuous_id.prodMk continuous_const).closure_preimage_subset U (mem_iInter.1 hx n)
    have hxz : (x, z) ∈ closure U := isClosed_closure.mem_of_tendsto
      (tendsto_const_nhds.prodMk_nhds hz) (Eventually.of_forall hxy)
    exact hUB hxz rfl

end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.FullNormalCountableParacompact
section _Consolidated_005

/-!
# Point-star refinements imply countable paracompactness

Apply a point-star refinement to the complements of a decreasing closed
sequence. The unions of refinement members meeting each closed set are open
envelopes with empty intersection. Normality then shrinks these envelopes, so
the closed-sequence criterion applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Every fully T₄ space is countably paracompact. -/
theorem FullyT4Space.countablyParacompactSpace {X : Type*} [TopologicalSpace X]
    [FullyT4Space X] : CountablyParacompactSpace X := by
  classical
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hFc _ hF
  have hcov : ⋃₀ range (fun n ↦ (F n)ᶜ) = univ := by
    ext x
    simp only [sUnion_range, mem_iUnion, mem_compl_iff, mem_univ, iff_true]
    by_contra! h
    have hx := mem_iInter.2 h
    simp only [hF, mem_empty_iff_false] at hx
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement
    (range (fun n ↦ (F n)ᶜ)) (by rintro _ ⟨n, rfl⟩; exact (hFc n).isOpen_compl) hcov
  let U : ℕ → Set X := fun n ↦ ⋃₀ {v ∈ V | (v ∩ F n).Nonempty}
  have hUo (n : ℕ) : IsOpen (U n) := isOpen_sUnion fun v hv ↦ hVo v hv.1
  have hFU (n : ℕ) : F n ⊆ U n := by
    intro x hx
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ x)
    exact mem_sUnion.2 ⟨v, ⟨hv, x, hxv, hx⟩, hxv⟩
  have hUi : ⋂ n, U n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hstar x
    obtain ⟨v, ⟨hv, y, hyv, hyF⟩, hxv⟩ := mem_sUnion.1 (mem_iInter.1 hx n)
    exact hsub v hv hxv hyv hyF
  choose G hGo hFG hGU using fun n ↦ normal_exists_closure_subset (hFc n) (hUo n) (hFU n)
  exact ⟨G, hGo, hFG, subset_empty_iff.1 (hUi ▸ iInter_mono hGU)⟩

end TopologyByExample
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.LeafBundle034
section _Consolidated_006

/-!
# Countable power of the Sorgenfrey line is a Baire space

We prove `BaireSpace (ℕ → SorgenfreyLine)` by a nested-box construction: at each step `n`, given
a basic open box `∏_{i ∈ I} [a i, b i)` inside `U ∩ ⋂_{k < n} f k`, we intersect with the dense
open set `f n` and shrink every active right endpoint strictly so that the coordinatewise supremum
of the left endpoints lies strictly below every right endpoint and hence in every box.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SpaceProperties.SorgenfreyPowerBaire

private abbrev S := SorgenfreyLine
private abbrev ofR (r : ℝ) : S := SorgenfreyLine.toReal.symm r

private structure Box where
  supp : Finset ℕ
  lo : ℕ → ℝ
  hi : ℕ → ℝ
  lt : ∀ i, lo i < hi i

private def Box.set (B : Box) : Set (ℕ → S) :=
  {x | ∀ i ∈ B.supp, x i ∈ Ico (ofR (B.lo i)) (ofR (B.hi i))}

private theorem Box.isOpen (B : Box) : IsOpen B.set := by
  have heq :
      B.set = ⋂ i ∈ B.supp, (fun x : ℕ → S ↦ x i) ⁻¹' Ico (ofR (B.lo i)) (ofR (B.hi i)) := by
    ext x
    simp [Box.set]
  rw [heq]
  exact isOpen_biInter_finset fun i _ ↦
    (SorgenfreyLine.isOpen_Ico _ _).preimage (continuous_apply i)

private theorem Box.nonempty (B : Box) : B.set.Nonempty := by
  refine ⟨fun i ↦ ofR (B.lo i), fun i _ ↦ ?_⟩
  exact ⟨le_rfl, SorgenfreyLine.toReal_lt_toReal.mp (by simpa [ofR] using B.lt i)⟩

private theorem exists_box_subset {U : Set (ℕ → S)} (hU : IsOpen U) {x : ℕ → S} (hx : x ∈ U) :
    ∃ B : Box, (∀ i, B.lo i = SorgenfreyLine.toReal (x i)) ∧ B.set ⊆ U := by
  obtain ⟨I, u, hu, huU⟩ := isOpen_pi_iff.mp hU x hx
  have hex (i : ℕ) : ∃ r : ℝ, SorgenfreyLine.toReal (x i) < r ∧
      (i ∈ I → Ico (x i) (ofR r) ⊆ u i) := by
    by_cases hi : i ∈ I
    · obtain ⟨y, hxy, hyu⟩ := SorgenfreyLine.isOpen_iff.mp (hu i hi).1 (x i) (hu i hi).2
      refine ⟨SorgenfreyLine.toReal y, SorgenfreyLine.toReal_lt_toReal.mpr hxy, fun _ ↦ ?_⟩
      simpa [ofR] using hyu
    · exact ⟨SorgenfreyLine.toReal (x i) + 1, lt_add_one _, fun h ↦ absurd h hi⟩
  choose hi hlt hsub using hex
  refine ⟨⟨I, fun i ↦ SorgenfreyLine.toReal (x i), hi, hlt⟩, fun _ ↦ rfl, fun y hy ↦ ?_⟩
  refine huU fun i hiI ↦ hsub i hiI ?_
  simpa [ofR] using hy i hiI

private theorem refine_box (B : Box) {W : Set (ℕ → S)} (hWo : IsOpen W) (hWd : Dense W) :
    ∃ B' : Box, B.supp ⊆ B'.supp ∧ B'.set ⊆ B.set ∩ W ∧
      (∀ i ∈ B.supp, B.lo i ≤ B'.lo i ∧ B'.hi i < B.hi i) := by
  obtain ⟨x, hxB, hxW⟩ := hWd.inter_open_nonempty B.set B.isOpen B.nonempty
  obtain ⟨B₀, hB₀lo, hB₀sub⟩ := exists_box_subset (B.isOpen.inter hWo) ⟨hxB, hxW⟩
  classical
  let supp' : Finset ℕ := B.supp ∪ B₀.supp
  let lo' : ℕ → ℝ := B₀.lo
  let hi' : ℕ → ℝ := fun i ↦
    if i ∈ B.supp then min (B₀.hi i) ((lo' i + B.hi i) / 2) else B₀.hi i
  have hlt' (i : ℕ) : lo' i < hi' i := by
    dsimp only [hi']
    split_ifs with hiB
    · refine lt_min (B₀.lt i) ?_
      have hxlt : lo' i < B.hi i := by
        dsimp only [lo']
        rw [hB₀lo i]
        have := SorgenfreyLine.toReal_lt_toReal.mpr (hxB i hiB).2
        simpa [ofR] using this
      linarith
    · exact B₀.lt i
  refine ⟨⟨supp', lo', hi', hlt'⟩, Finset.subset_union_left, fun y hy ↦ hB₀sub fun i hi0 ↦ ?_,
    fun i hiB ↦ ?_⟩
  · have hyi := hy i (Finset.mem_union_right _ hi0)
    refine ⟨hyi.1, lt_of_lt_of_le hyi.2 ?_⟩
    apply SorgenfreyLine.toReal_le_toReal.mp
    simp only [ofR, RingEquiv.apply_symm_apply, hi']
    split_ifs
    · exact min_le_left _ _
    · exact le_rfl
  · refine ⟨?_, ?_⟩
    · rw [hB₀lo i]
      have := SorgenfreyLine.toReal_le_toReal.mpr (hxB i hiB).1
      simpa [ofR] using this
    · dsimp only [hi']
      split_ifs
      have hxlt : lo' i < B.hi i := by
        dsimp only [lo']
        rw [hB₀lo i]
        have := SorgenfreyLine.toReal_lt_toReal.mpr (hxB i hiB).2
        simpa [ofR] using this
      exact lt_of_le_of_lt (min_le_right _ _) (by linarith)

/-- The countable power `ℕ → SorgenfreyLine` is a Baire space. -/
public theorem baireSpace : BaireSpace (ℕ → SorgenfreyLine) := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x₀, hx₀⟩
  obtain ⟨B₀, -, hB₀U⟩ := exists_box_subset hUo hx₀
  let step : ℕ → Box → Box := fun n B ↦ (refine_box B (hfo n) (hfd n)).choose
  have hstep_spec (n : ℕ) (B : Box) :
      B.supp ⊆ (step n B).supp ∧ (step n B).set ⊆ B.set ∩ f n ∧
        (∀ i ∈ B.supp, B.lo i ≤ (step n B).lo i ∧ (step n B).hi i < B.hi i) :=
    (refine_box B (hfo n) (hfd n)).choose_spec
  let seq : ℕ → Box := Nat.rec B₀ step
  have hseq_supp (n : ℕ) : (seq n).supp ⊆ (seq (n + 1)).supp := (hstep_spec n (seq n)).1
  have hseq_sub (n : ℕ) : (seq (n + 1)).set ⊆ (seq n).set ∩ f n := (hstep_spec n (seq n)).2.1
  have hseq_mono_supp {m n : ℕ} (hmn : m ≤ n) : (seq m).supp ⊆ (seq n).supp := by
    induction hmn with
    | refl => exact Subset.rfl
    | step _ ih => exact Subset.trans ih (hseq_supp _)
  have hseq_lo_le {m n : ℕ} (hmn : m ≤ n) {i : ℕ} (hi : i ∈ (seq m).supp) :
      (seq m).lo i ≤ (seq n).lo i := by
    induction hmn with
    | refl => exact le_rfl
    | step hle ih =>
      exact le_trans ih ((hstep_spec _ (seq _)).2.2 i (hseq_mono_supp hle hi)).1
  have hseq_hi_lt {m n : ℕ} (hmn : m < n) {i : ℕ} (hi : i ∈ (seq m).supp) :
      (seq n).hi i < (seq m).hi i := by
    induction hmn with
    | refl => exact ((hstep_spec m (seq m)).2.2 i hi).2
    | step hle ih =>
      exact lt_trans ((hstep_spec _ (seq _)).2.2 i (hseq_mono_supp (Nat.le_of_lt hle) hi)).2 ih
  have hseq_lo_lt_hi (m n : ℕ) {i : ℕ} (hi_m : i ∈ (seq m).supp) (hi_n : i ∈ (seq n).supp) :
      (seq n).lo i < (seq m).hi i := by
    rcases le_total m n with hmn | hnm
    · rcases eq_or_lt_of_le hmn with rfl | hlt
      · exact (seq m).lt i
      · exact lt_trans ((seq n).lt i) (hseq_hi_lt hlt hi_m)
    · exact lt_of_le_of_lt (hseq_lo_le hnm hi_n) ((seq m).lt i)
  classical
  let x : ℕ → S := fun i ↦
    if h : ∃ m, i ∈ (seq m).supp then
      ofR (sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i})
    else ofR 0
  have hx_mem (m : ℕ) : x ∈ (seq m).set := by
    intro i hi
    have hex : ∃ k, i ∈ (seq k).supp := ⟨m, hi⟩
    have hx_eq : SorgenfreyLine.toReal (x i) =
        sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} := by
      change SorgenfreyLine.toReal (if h : ∃ k, i ∈ (seq k).supp then _ else _) = _
      split_ifs
      simp [ofR]
    have hne : {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i}.Nonempty :=
      ⟨(seq m).lo i, m, hi, rfl⟩
    have hbdd : BddAbove {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} := by
      refine ⟨(seq (m + 1)).hi i, ?_⟩
      rintro _ ⟨n, hn, rfl⟩
      exact le_of_lt (hseq_lo_lt_hi (m + 1) n (hseq_supp m hi) hn)
    refine ⟨SorgenfreyLine.toReal_le_toReal.mp ?_, SorgenfreyLine.toReal_lt_toReal.mp ?_⟩
    · rw [hx_eq]
      simpa [ofR] using le_csSup hbdd ⟨m, hi, rfl⟩
    · rw [hx_eq]
      have hle : sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} ≤ (seq (m + 1)).hi i :=
        csSup_le hne fun _ ⟨n, hn, hr⟩ ↦ hr ▸ le_of_lt (hseq_lo_lt_hi (m + 1) n (hseq_supp m hi) hn)
      have hlt : (seq (m + 1)).hi i < (seq m).hi i := hseq_hi_lt (Nat.lt_succ_self m) hi
      simpa [ofR] using lt_of_le_of_lt hle hlt
  exact ⟨x, hB₀U (hx_mem 0), mem_iInter.mpr fun n ↦ (hseq_sub n (hx_mem (n + 1))).2⟩

end TopologyByExample.SpaceProperties.SorgenfreyPowerBaire
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PathDispersionUltraconnected
section _Consolidated_007

/-!
# Hyperconnected or ultraconnected path-connected spaces with a dispersion point

Every path-connected space with a dispersion point is either hyperconnected or ultraconnected.
Consequently, failure of hyperconnectedness forces ultraconnectedness in a path-connected space
with a dispersion point.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If a point specializes to every point of `X`, then `X` is hyperconnected. -/
theorem preirreducibleSpace_of_forall_specializes (p : X) (hp : ∀ q : X, p ⤳ q) :
    PreirreducibleSpace X := by
  refine ⟨fun u v hu hv ⟨x, _, hxu⟩ ⟨y, _, hyv⟩ ↦ ?_⟩
  exact ⟨p, mem_univ p, (hp x).mem_open hu hxu, (hp y).mem_open hv hyv⟩

/-- A path-connected space with a dispersion point is hyperconnected or ultraconnected. -/
theorem preirreducibleSpace_or_ultraconnectedSpace_of_hasDispersionPoint
    [PathPreconnectedSpace X] [HasDispersionPoint X] :
    PreirreducibleSpace X ∨ UltraconnectedSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  rcases dispersion_specialization_dichotomy hp with h | h
  · exact Or.inl (preirreducibleSpace_of_forall_specializes p h)
  · exact Or.inr ⟨fun x y ↦ ⟨p, specializes_iff_mem_closure.mp (h x),
      specializes_iff_mem_closure.mp (h y)⟩⟩

/-- Failure of hyperconnectedness forces ultraconnectedness in a path-connected space with a
dispersion point. -/
theorem ultraconnectedSpace_of_path_dispersion_not_preirreducible
    [PathPreconnectedSpace X] [HasDispersionPoint X] (h : ¬ PreirreducibleSpace X) :
    UltraconnectedSpace X :=
  preirreducibleSpace_or_ultraconnectedSpace_of_hasDispersionPoint.resolve_left h

end TopologyByExample
end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.WeakOnePoint
section _Consolidated_008

/-!
# Sequential limits in the one-point compactification of a KC space

A sequence converging to an original point eventually lies in a compact subset of
the original space. If compact subsets there are closed, the point at infinity cannot
be another limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [KCSpace X]

private theorem eq_of_tendsto_coe_of_kcSpace {u : ℕ → OnePoint X} {x : X}
    {y : OnePoint X} (hx : Tendsto u atTop (𝓝 ↑x)) (hy : Tendsto u atTop (𝓝 y)) :
    (x : OnePoint X) = y := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hx.eventually (isOpen_range_coe.eventually_mem (mem_range_self x)))
  choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
  have ht (z : OnePoint X) (hz : Tendsto u atTop (𝓝 z)) :
      Tendsto (((↑) : X → OnePoint X) ∘ v) atTop (𝓝 z) :=
    (hz.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hv n).symm
  have hvx : Tendsto v atTop (𝓝 x) := isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr (ht _ hx)
  have hc := hvx.isCompact_insert_range
  have hclosed : IsClosed (((↑) : X → OnePoint X) '' insert x (range v)) :=
    isClosed_image_coe.mpr ⟨KCSpace.isClosed_of_isCompact _ hc, hc⟩
  obtain ⟨z, _, rfl⟩ := hclosed.mem_of_tendsto (ht _ hy)
    (.of_forall fun n ↦ mem_image_of_mem _ (mem_insert_of_mem _ (mem_range_self n)))
  have : UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
  exact coe_eq_coe.mpr (UniqueSequentialLimitsSpace.eq_of_tendsto hvx
    (isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr (ht _ hy)))

/-- The one-point compactification of a KC space has unique sequential limits. -/
theorem uniqueSequentialLimitsSpace_onePoint_of_kcSpace :
    UniqueSequentialLimitsSpace (OnePoint X) where
  eq_of_tendsto {u x y} hx hy := by
    induction x using OnePoint.rec with
    | coe _ => exact eq_of_tendsto_coe_of_kcSpace hx hy
    | infty =>
      induction y using OnePoint.rec with
      | infty => rfl
      | coe _ => exact (eq_of_tendsto_coe_of_kcSpace hy hx).symm

end TopologyByExample
end

end _Consolidated_008
