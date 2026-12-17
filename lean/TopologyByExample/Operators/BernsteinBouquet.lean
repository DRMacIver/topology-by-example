/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.UniformConvergence
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete

/-!
# Uniform bouquets of metric spaces

In a family of copies of a pointed metric space identify the basepoints, and
give the bouquet the topology of uniform convergence on the coordinates. Every
coordinate projection is continuous. When every path in the original space is
constant, this remains true on the bouquet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped UniformConvergence

namespace TopologyByExample.UniformBouquet

universe u v

variable {B : Type u} {I : Type v} (p : B)

/-- The bouquet of copies of `B` indexed by `I`, with common basepoint `p`. -/
def carrier (I : Type v) : Set (I →ᵤ B) :=
  {f | ∃ i : I, ∀ j, j ≠ i → UniformFun.toFun f j = p}

/-- The subspace of the uniform function space forming the bouquet. -/
abbrev Space (I : Type v) := ↥(carrier p I)

/-- Each coordinate measures position on the corresponding branch. -/
def eval (i : I) (f : Space p I) : B := UniformFun.toFun f.val i

/-- The coordinate projections are continuous for uniform convergence. -/
theorem continuous_eval [MetricSpace B] (i : I) : Continuous (eval p i) :=
  (UniformFun.uniformContinuous_eval B i).continuous.comp continuous_subtypeVal

/-- A single branch of the bouquet. -/
def branch (i : I) (x : B) : Space p I := by
  classical
  exact ⟨UniformFun.ofFun (fun j ↦ if j = i then x else p), i, fun _ h ↦ ite_eq_right h⟩

/-- Evaluation on the given branch recovers the point. -/
@[simp] theorem eval_branch (i : I) (x : B) : eval p i (branch p i x) = x := by
  simp [eval, branch]

/-- Other evaluations see the basepoint. -/
theorem eval_branch_of_ne {i j : I} (h : j ≠ i) (x : B) :
    eval p j (branch p i x) = p := by
  simp [eval, branch, h]

/-- On each branch the original distances are preserved. -/
theorem isometry_branch [MetricSpace B] (i : I) : Isometry (branch p i) := by
  intro x y
  change edist (branch p i x).val (branch p i y).val = _
  apply le_antisymm
  · rw [UniformFun.edist_le]
    intro j
    change edist (eval p j (branch p i x)) (eval p j (branch p i y)) ≤ _
    by_cases h : j = i
    · simp [h]
    · simp [eval_branch_of_ne p h]
  · simpa [branch] using UniformFun.edist_eval_le
      (f := (branch p i x).val) (g := (branch p i y).val) (x := i)

variable {p}

/-- A point is specified by its coordinates. -/
@[ext] theorem ext {f g : Space p I} (h : ∀ i, eval p i f = eval p i g) : f = g :=
  Subtype.ext (UniformFun.toFun.injective (funext h))

/-- Each point belongs to some branch. -/
theorem exists_branch (f : Space p I) : ∃ i : I, ∃ x : B, branch p i x = f := by
  obtain ⟨i, h⟩ := f.property
  refine ⟨i, eval p i f, ext fun j ↦ ?_⟩
  by_cases hj : j = i
  · subst j
    exact eval_branch p i _
  exact (eval_branch_of_ne p hj _).trans (h _ hj).symm

/-- Any non-base value determines its branch. -/
theorem eq_branch_of_ne {f : Space p I} {i : I} (h : eval p i f ≠ p) :
    branch p i (eval p i f) = f := by
  obtain ⟨j, x, rfl⟩ := exists_branch f
  by_cases hij : i = j
  · subst j
    rw [eval_branch]
  exact (h (eval_branch_of_ne p hij x)).elim

variable (p I)

/-- In a bouquet over a totally path disconnected space every path is constant. -/
theorem totallyPathDisconnected [MetricSpace B] [TotallyPathDisconnectedSpace B] :
    TotallyPathDisconnectedSpace (Space p I) :=
  ⟨fun _ _ h ↦ ext fun i ↦
    TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map (continuous_eval p i))⟩

variable [Nonempty I]

/-- The common basepoint. -/
def tip : Space p I := ⟨UniformFun.ofFun (fun _ ↦ p), Classical.arbitrary I, fun _ _ ↦ rfl⟩

variable {I}

/-- All branches pass through the tip. -/
@[simp] theorem branch_basepoint (i : I) : branch p i p = tip I p := by
  apply ext
  intro j
  by_cases h : j = i
  · subst j
    exact eval_branch p i p
  exact eval_branch_of_ne p h p

/-- A union of branch images of the same preconnected subset through the
basepoint is preconnected. -/
theorem isPreconnected_branches [MetricSpace B] {s : Set B} (hp : p ∈ s) (hs : IsPreconnected s) :
    IsPreconnected (⋃ i : I, branch p i '' s) :=
  isPreconnected_iUnion ⟨tip I p, mem_iInter.mpr fun i ↦ ⟨p, hp, branch_basepoint p i⟩⟩
    fun i ↦ hs.image _ (isometry_branch p i).continuous.continuousOn

variable (I) [MetricSpace B]

/-- The bouquet is connected if its branches are. -/
theorem connected [PreconnectedSpace B] : PreconnectedSpace (Space p I) := by
  have hu : (⋃ i : I, branch p i '' univ) = univ := by
    refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨i, x, rfl⟩ := exists_branch f
    exact mem_iUnion.mpr ⟨i, x, trivial, rfl⟩
  constructor
  rw [← hu]
  exact isPreconnected_branches p (mem_univ _) isPreconnected_univ

/-- Local connectedness passes to an arbitrary uniform bouquet. -/
theorem locallyConnected [LocallyConnectedSpace B] : LocallyConnectedSpace (Space p I) := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro f U hU
  obtain ⟨i, x, rfl⟩ := exists_branch f
  by_cases hx : x = p
  · subst x
    rw [branch_basepoint] at hU ⊢
    obtain ⟨r, hr, hsub⟩ := EMetric.mem_nhds_iff.mp hU
    obtain ⟨V, hv, hc, hvsub⟩ := locallyConnectedSpace_iff_connected_subsets.mp
      (inferInstance : LocallyConnectedSpace B) p _ (Metric.eball_mem_nhds p hr)
    refine ⟨⋃ j : I, branch p j '' V, ?_, isPreconnected_branches p (mem_of_mem_nhds hv) hc, ?_⟩
    · obtain ⟨δ, hd, hdsub⟩ := EMetric.mem_nhds_iff.mp hv
      refine EMetric.mem_nhds_iff.mpr ⟨δ, hd, fun g hg ↦ ?_⟩
      obtain ⟨j, y, rfl⟩ := exists_branch g
      refine mem_iUnion.mpr ⟨j, y, hdsub ?_, rfl⟩
      rwa [Metric.mem_eball, ← branch_basepoint p j, (isometry_branch p j).edist_eq] at hg
    · refine iUnion_subset fun j ↦ image_subset_iff.mpr fun y hy ↦ hsub ?_
      change edist (branch p j y) (tip I p) < r
      rw [← branch_basepoint p j, (isometry_branch p j).edist_eq]
      exact hvsub hy
  obtain ⟨V, hv, hc, hvsub⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace B) x _
    ((isometry_branch p i).continuous.continuousAt.preimage_mem_nhds hU)
  refine ⟨branch p i '' V, ?_, hc.image _ (isometry_branch p i).continuous.continuousOn,
    image_subset_iff.mpr hvsub⟩
  have h : V ∩ {p}ᶜ ∈ 𝓝 (eval p i (branch p i x)) := by
    rw [eval_branch]
    exact inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds hx)
  exact mem_of_superset ((continuous_eval p i).continuousAt.preimage_mem_nhds h)
    fun g hg ↦ ⟨_, hg.1, eq_branch_of_ne hg.2⟩


omit [Nonempty I] in
/-- A separable bouquet of nontrivial branches has countably many indices. -/
theorem countable_index [Nontrivial B] [SeparableSpace (Space p I)] : Countable I := by
  let U (i : I) := eval p i ⁻¹' {p}ᶜ
  obtain ⟨x, hx⟩ := exists_ne p
  have hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
    intro i j hij
    refine disjoint_left.mpr fun f hi hj ↦ ?_
    have he := eq_branch_of_ne (i := i) (f := f) hi
    exact hj ((congrArg (eval p j) he.symm).trans (eval_branch_of_ne p hij.symm _))
  exact hd.countable_of_isOpen_disjoint
    (fun i ↦ isClosed_singleton.isOpen_compl.preimage (continuous_eval p i))
    (fun i ↦ ⟨branch p i x, by simpa [U] using hx⟩)

omit [Nonempty I] in
/-- A bouquet of meagre spaces is meagre, even with uncountably many branches. -/
theorem meagre (h : IsMeagre (univ : Set B)) : IsMeagre (univ : Set (Space p I)) := by
  obtain ⟨S, hs, hc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.mp h
  obtain ⟨t, ht, hpt⟩ := mem_sUnion.mp (hcover (mem_univ p))
  let K (s : Set B) := closure s ∪ closure t
  let F (s : Set B) := ⋂ i : I, eval p i ⁻¹' K s
  have hf (s : Set B) (hS : s ∈ S) : IsNowhereDense (F s) := by
    have hcl : IsClosed (F s) :=
      isClosed_iInter fun i ↦ (isClosed_closure.union isClosed_closure).preimage
        (continuous_eval p i)
    have hn : IsNowhereDense (K s) := (hs s hS).closure.union (hs t ht).closure
    rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
    intro f hmem
    obtain ⟨i, x, rfl⟩ := exists_branch f
    have hh : K s ∈ 𝓝 x := by
      apply mem_of_superset ((isometry_branch p i).continuous.continuousAt.preimage_mem_nhds
        (mem_interior_iff_mem_nhds.mp hmem))
      intro y hy
      have : eval p i (branch p i y) ∈ K s := mem_iInter.mp hy i
      rwa [eval_branch] at this
    exact (hn : interior (closure (K s)) = ∅).subset
      (mem_interior_iff_mem_nhds.mpr (mem_of_superset hh subset_closure))
  refine IsMeagre.mono ?_ (isMeagre_biUnion hc (f := F) fun s hS ↦ (hf s hS).isMeagre)
  intro f _
  obtain ⟨i, x, rfl⟩ := exists_branch f
  obtain ⟨s, hsS, hxs⟩ := mem_sUnion.mp (hcover (mem_univ x))
  refine mem_iUnion₂.mpr ⟨s, hsS, mem_iInter.mpr fun j ↦ ?_⟩
  change eval p j (branch p i x) ∈ K s
  by_cases hji : j = i
  · rw [hji, eval_branch]
    exact Or.inl (subset_closure hxs)
  rw [eval_branch_of_ne p hji]
  exact Or.inr (subset_closure hpt)

end TopologyByExample.UniformBouquet

namespace TopologyByExample.BernsteinBouquet

open UniformBouquet Cardinal

/-- A chosen point of Bernstein's connected set. -/
def base : BernsteinPlane.carrier := Classical.arbitrary _

/-- The uniform bouquet of copies of Bernstein's connected set indexed by `I`. -/
abbrev Space (I : Type*) := UniformBouquet.Space base I

variable {I : Type*}

private theorem seed_nontrivial : Nontrivial BernsteinPlane.carrier := by
  rw [← one_lt_iff_nontrivial, BernsteinPlane.cardinal_carrier]
  exact one_lt_aleph0.trans_le aleph0_le_continuum

/-- The bouquet is connected. -/
theorem connected [Nonempty I] : PreconnectedSpace (Space I) :=
  UniformBouquet.connected I base

/-- The bouquet is locally connected. -/
theorem locallyConnected [Nonempty I] : LocallyConnectedSpace (Space I) := by
  let := BernsteinPlane.locallyConnectedSpace
  exact UniformBouquet.locallyConnected I base

/-- Every path in the bouquet is constant. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace (Space I) := by
  let := BernsteinPlane.totally_path_disconnected
  exact UniformBouquet.totallyPathDisconnected I base

/-- The bouquet is meagre. -/
theorem meagre : IsMeagre (Set.univ : Set (Space I)) :=
  UniformBouquet.meagre I base BernsteinPlane.isMeagre_univ

/-- A separable Bernstein bouquet has countably many branches. -/
theorem countable_index (h : SeparableSpace (Space I)) : Countable I := by
  let := seed_nontrivial
  exact UniformBouquet.countable_index I base

variable [Nonempty I]

/-- The cardinality of a nonempty Bernstein bouquet. -/
theorem cardinality : #(Space I) = max 𝔠 #I := by
  let : Nontrivial BernsteinPlane.carrier := seed_nontrivial
  let f : BernsteinPlane.carrier × I → Space I := fun z ↦ branch base z.2 z.1
  have hf : Function.Surjective f := by
    intro g
    obtain ⟨i, x, hg⟩ := exists_branch g
    exact ⟨(x, i), hg⟩
  apply le_antisymm
  · apply (mk_le_of_surjective hf).trans
    rw [mk_prod, BernsteinPlane.cardinal_carrier, lift_continuum, lift_id']
    exact (mul_le_mul' (le_max_left _ _) (le_max_right _ _)).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (le_max_left _ _)))
  refine max_le ?_ ?_
  · obtain ⟨i⟩ := ‹Nonempty I›
    simpa only [BernsteinPlane.cardinal_carrier, lift_continuum, lift_id'] using
      lift_mk_le'.mpr ⟨⟨_, (isometry_branch base i).injective⟩⟩
  · obtain ⟨x, hx⟩ := exists_ne base
    apply mk_le_of_injective (f := fun i : I ↦ branch base i x)
    intro i j he
    by_contra hij
    exact hx ((eval_branch base i x).symm.trans
      ((congrArg (eval base i) he).trans (eval_branch_of_ne base hij _)))

/-- At most continuum many indices give continuum many points. -/
theorem cardinality_c (h : #I ≤ 𝔠) : #(Space I) = 𝔠 := by
  rw [cardinality, max_eq_left h]

/-- The bouquet preserves cardinality two to the continuum. -/
theorem cardinality_pow (h : #I = 2 ^ 𝔠) : #(Space I) = 2 ^ 𝔠 := by
  rw [cardinality, h, max_eq_right (cantor _).le]

/-- The indices inject into the bouquet. -/
theorem cardinality_bound (h : #(Space I) ≤ 2 ^ 𝔠) : #I ≤ 2 ^ 𝔠 := by
  rw [cardinality] at h
  exact (le_max_right _ _).trans h

end TopologyByExample.BernsteinBouquet
