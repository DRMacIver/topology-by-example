/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Bounded
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.InductiveDimension.Functions
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Order.T5
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.Polish.Bundle01
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.Polish.Bundle03`

Consolidated from 27 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BiconnectedPSpace
section _Consolidated_001

/-!
# A biconnected P-space that is not path connected

Take the reals as a discrete set `D` and add two points `p` and `q`. A set is open if it contains
all of `D` whenever it contains `p`, and all but countably many points of `D` whenever it contains
`q`.

* Countable intersections of open sets are open, so this is a P-space.
* Every nonempty open set meets `D`, and every open set containing `p` contains `D`, so the space
  is connected.
* A connected subset with two points contains `p`: otherwise it contains some `d ∈ D` and another
  point, and `{d}` together with the complement of `{p, d}` disconnects it. Two disjoint sets
  cannot both contain `p`, so the space is biconnected.
* For a path `γ` starting at `q`, the preimages of the points of `D` it meets are disjoint nonempty
  open subsets of `[0, 1]`, so it meets only a countable set `C ⊆ D`. Then `γ⁻¹{q}` is the preimage
  of the open set `{q} ∪ (D \ C)`, so it is clopen, and `γ` is constant. Hence `q` and `p` are not
  joined by a path.

The declarations are in the namespace `TopologyByExample.BiconnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BiconnectedPSpace

/-- The reals as a discrete set, with two extra points. -/
inductive PQ : Type
  /-- The point whose neighbourhoods contain every point of `D`. -/
  | p : PQ
  /-- The point whose neighbourhoods contain all but countably many points of `D`. -/
  | q : PQ
  /-- The points of `D`. -/
  | d (x : ℝ) : PQ

namespace PQ

instance : TopologicalSpace PQ where
  IsOpen U := (p ∈ U → ∀ x, d x ∈ U) ∧ (q ∈ U → {x | d x ∉ U}.Countable)
  isOpen_univ := ⟨fun _ _ ↦ trivial, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := ⟨fun h x ↦ ⟨hU.1 h.1 x, hV.1 h.2 x⟩, fun h ↦
    ((hU.2 h.1).union (hV.2 h.2)).mono fun x hx ↦ by
      by_contra h'
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h'
      exact hx ⟨h'.1, h'.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun h x ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨U, hU, hpU⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).1 hpU x⟩
    · obtain ⟨U, hU, hqU⟩ := mem_sUnion.1 h
      refine ((hS U hU).2 hqU).mono ?_
      intro x hx h'
      exact hx (mem_sUnion.2 ⟨U, hU, h'⟩)

theorem isOpen_iff {U : Set PQ} :
    IsOpen U ↔ (p ∈ U → ∀ x, d x ∈ U) ∧ (q ∈ U → {x | d x ∉ U}.Countable) := Iff.rfl

theorem isOpen_singleton_d (x : ℝ) : IsOpen ({d x} : Set PQ) :=
  ⟨fun h ↦ by simp at h, fun h ↦ by simp at h⟩

theorem isClosed_singleton_q : IsClosed ({q} : Set PQ) := by
  rw [← isOpen_compl_iff]
  exact ⟨fun _ x ↦ by simp, fun h ↦ by simp at h⟩

instance : PSpace PQ := by
  refine ⟨fun s ⟨T, hT, hTc, hs⟩ ↦ ?_⟩
  subst hs
  refine ⟨fun h x ↦ mem_sInter.2 fun t ht ↦ (hT t ht).1 (mem_sInter.1 h t ht) x, fun h ↦ ?_⟩
  refine (hTc.biUnion fun t ht ↦ (hT t ht).2 (mem_sInter.1 h t ht)).mono fun x hx ↦ ?_
  simp only [mem_sInter, not_forall] at hx
  obtain ⟨t, ht, hxt⟩ := hx
  exact mem_biUnion ht hxt

/-- Every nonempty open set contains a point of `D`. -/
theorem exists_d_mem {U : Set PQ} (hU : IsOpen U) (hne : U.Nonempty) : ∃ x, d x ∈ U := by
  obtain ⟨z, hz⟩ := hne
  cases z with
  | p => exact ⟨0, hU.1 hz 0⟩
  | q =>
    by_contra h
    push Not at h
    exact Cardinal.not_countable_real ((hU.2 hz).mono fun x _ ↦ h x)
  | d x => exact ⟨x, hz⟩

instance : PreconnectedSpace PQ := by
  refine ⟨fun U V hU hV hcov hUn hVn ↦ ?_⟩
  simp only [univ_inter] at hUn hVn ⊢
  rcases hcov (mem_univ p) with hp | hp
  · obtain ⟨x, hx⟩ := exists_d_mem hV hVn
    exact ⟨d x, hU.1 hp x, hx⟩
  · obtain ⟨x, hx⟩ := exists_d_mem hU hUn
    exact ⟨d x, hx, hV.1 hp x⟩

/-- A preconnected set with two points contains `p`. -/
theorem p_mem_of_isPreconnected {t : Set PQ} (ht : IsPreconnected t) (hn : ¬t.Subsingleton) :
    p ∈ t := by
  by_contra hp
  obtain ⟨a, ha, b, hb, hab⟩ := not_subsingleton_iff.1 hn
  have hd : ∃ x, d x ∈ t := by
    cases a with
    | p => exact absurd ha hp
    | d x => exact ⟨x, ha⟩
    | q =>
      cases b with
      | p => exact absurd hb hp
      | q => exact absurd rfl hab
      | d x => exact ⟨x, hb⟩
  obtain ⟨x, hx⟩ := hd
  obtain ⟨c, hc, hcx⟩ : ∃ c ∈ t, c ≠ d x := by
    by_cases h : a = d x
    · exact ⟨b, hb, fun h' ↦ hab (h.trans h'.symm)⟩
    · exact ⟨a, ha, h⟩
  have hV : IsOpen ({p, d x}ᶜ : Set PQ) := by
    refine ⟨fun h ↦ absurd (Or.inl rfl) h, fun _ ↦ (countable_singleton x).mono fun y hy ↦ ?_⟩
    simp only [mem_ofPred_eq, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or,
      not_and, not_not] at hy
    simpa using hy
  obtain ⟨z, -, hz1, hz2⟩ := ht _ _ (isOpen_singleton_d x) hV
    (fun z hz ↦ by
      by_cases h : z = d x
      · exact Or.inl h
      · exact Or.inr (by rintro (rfl | rfl) <;> simp_all))
    ⟨d x, hx, rfl⟩ ⟨c, hc, by rintro (rfl | rfl) <;> simp_all⟩
  exact hz2 (Or.inr hz1)

instance : BiconnectedSpace PQ where
  partition_subsingleton s t hs ht hst _ := by
    by_contra h
    push Not at h
    exact disjoint_left.1 hst (p_mem_of_isPreconnected hs (not_subsingleton_iff.2 h.1))
      (p_mem_of_isPreconnected ht (not_subsingleton_iff.2 h.2))

/-- `q` and `p` are not joined by a path. -/
theorem not_joined_q_p : ¬Joined q p := by
  rintro ⟨γ⟩
  set C := {x | d x ∈ range γ}
  have hC : C.Countable := by
    refine Set.PairwiseDisjoint.countable_of_isOpen (s := fun x ↦ γ ⁻¹' {d x}) ?_
      (fun x _ ↦ (isOpen_singleton_d x).preimage γ.continuous) fun x hx ↦ ?_
    · intro x _ y _ hxy
      exact disjoint_left.2 fun t h1 h2 ↦ hxy (by simpa using h1.symm.trans h2)
    · obtain ⟨t, ht⟩ := hx
      exact ⟨t, ht⟩
  have hW : IsOpen ({z | z ≠ p ∧ ∀ x, z = d x → x ∉ C} : Set PQ) := by
    refine ⟨fun h ↦ absurd rfl h.1, fun _ ↦ hC.mono fun x hx ↦ ?_⟩
    simp only [mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and, not_forall,
      not_not] at hx
    obtain ⟨y, hy, hyC⟩ := hx
    cases hy
    exact hyC
  have hpre : γ ⁻¹' {z | z ≠ p ∧ ∀ x, z = d x → x ∉ C} = γ ⁻¹' {q} := by
    ext t
    simp only [mem_preimage, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨hp, hd⟩
      cases h : γ t with
      | p => exact absurd h hp
      | q => rfl
      | d x => exact absurd ⟨t, h⟩ (hd x h)
    · intro h
      rw [h]
      exact ⟨by simp, fun x hx ↦ by cases hx⟩
  have hclopen : IsClopen (γ ⁻¹' {q}) :=
    ⟨isClosed_singleton_q.preimage γ.continuous, hpre ▸ hW.preimage γ.continuous⟩
  have h1 := hclopen.eq_univ ⟨0, by simp⟩
  have : γ 1 = q := by
    have : (1 : unitInterval) ∈ γ ⁻¹' {q} := h1 ▸ mem_univ _
    simp at this
  rw [γ.target] at this
  cases this

theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace PQ :=
  fun h ↦ not_joined_q_p (h.joined q p)

end PQ

end TopologyByExample.BiconnectedPSpace

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CantorDoubledFinitePoints
section _Consolidated_002

/-!
# A compact totally disconnected space that is not Baire

Let `C` be the Cantor space `ℕ → Bool` and `D ⊆ C` the countable set of indicator functions of
finite sets, which has no isolated points. The space `X` is `C` together with a second copy `D'`
of `D`. A set `U` is open when its trace on `D'` is open in `D` and every point `c ∈ U ∩ C` has a
neighbourhood `V` in `C` with `V ⊆ U` and only finitely many points of `D' ∩ V` outside `U`.

The projection `X → C` is continuous, and its fibres have at most two points, a point of `C` and
its copy in the open set `D'`, which are separated by the open sets `D'` and `X ∖ {d'}`. So `X` is
totally disconnected. `X` is compact: finitely many members of an open cover cover `C`, missing
only finitely many points of `D'`. Finally the open sets `X ∖ {d'}` (`d ∈ D`) are dense, since
the points of `D'` are not isolated, but their intersection `C` misses the nonempty open set
`D'`, so `X` is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CantorDoubledFinitePoints

/-- The Cantor space. -/
abbrev C := ℕ → Bool

/-- The indicator function of a finite set. -/
def ind (s : Finset ℕ) : C := fun n => decide (n ∈ s)

/-- The countable set of indicator functions of finite sets. -/
def D : Set C := range ind

/-- The carrier: the Cantor space with a second copy of `D`. -/
inductive Pt : Type
  /-- A point of the Cantor space. -/
  | base : C → Pt
  /-- A point of the copy of `D`. -/
  | dup : D → Pt

/-- The open sets of `Pt`. -/
def IsOpenPt (U : Set Pt) : Prop :=
  IsOpen {d : D | Pt.dup d ∈ U} ∧
    ∀ c, Pt.base c ∈ U → ∃ V ∈ 𝓝 c, (∀ y ∈ V, Pt.base y ∈ U) ∧
      {d : D | (d : C) ∈ V ∧ Pt.dup d ∉ U}.Finite

/-- The topology on `Pt`. -/
instance : TopologicalSpace Pt where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨by simp, fun c _ => ⟨univ, univ_mem, fun _ _ => mem_univ _, by simp⟩⟩
  isOpen_inter U W hU hW := by
    refine ⟨hU.1.inter hW.1, fun c hc => ?_⟩
    obtain ⟨V₁, hV₁, hV₁U, hF₁⟩ := hU.2 c hc.1
    obtain ⟨V₂, hV₂, hV₂W, hF₂⟩ := hW.2 c hc.2
    refine ⟨V₁ ∩ V₂, inter_mem hV₁ hV₂, fun y hy => ⟨hV₁U y hy.1, hV₂W y hy.2⟩,
      (hF₁.union hF₂).subset fun d hd => ?_⟩
    by_cases h : Pt.dup d ∈ U
    · exact Or.inr ⟨hd.1.2, fun h' => hd.2 ⟨h, h'⟩⟩
    · exact Or.inl ⟨hd.1.1, h⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, fun c hc => ?_⟩
    · have : {d : D | Pt.dup d ∈ ⋃₀ F} = ⋃ U ∈ F, {d : D | Pt.dup d ∈ U} := by
        ext d; simp
      rw [this]
      exact isOpen_biUnion fun U hU => (hF U hU).1
    · obtain ⟨U, hUF, hcU⟩ := mem_sUnion.1 hc
      obtain ⟨V, hV, hVU, hfin⟩ := (hF U hUF).2 c hcU
      exact ⟨V, hV, fun y hy => mem_sUnion.2 ⟨U, hUF, hVU y hy⟩,
        hfin.subset fun d hd => ⟨hd.1, fun h => hd.2 (mem_sUnion.2 ⟨U, hUF, h⟩)⟩⟩

/-- Unfolding the open sets. -/
theorem isOpen_iff (U : Set Pt) : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- The projection to the Cantor space. -/
def proj : Pt → C
  | .base c => c
  | .dup d => d

/-- The projection is continuous. -/
theorem continuous_proj : Continuous proj := by
  refine continuous_def.2 fun W hW => ⟨?_, fun c hc => ⟨W, hW.mem_nhds hc, fun y hy => hy, ?_⟩⟩
  · exact continuous_subtypeVal.isOpen_preimage W hW
  · exact (finite_empty).subset fun d hd => hd.2 hd.1

/-- The copy of `D` is open. -/
theorem isOpen_range_dup : IsOpen (range Pt.dup) :=
  ⟨by simp, fun c hc => by obtain ⟨d, hd⟩ := hc; cases hd⟩

/-- Removing one point of the copy of `D` leaves an open set. -/
theorem isOpen_compl_dup (d : D) : IsOpen ({Pt.dup d}ᶜ : Set Pt) := by
  refine ⟨?_, fun c _ => ⟨univ, univ_mem, fun _ _ => by simp, ?_⟩⟩
  · have : {e : D | Pt.dup e ∈ ({Pt.dup d}ᶜ : Set Pt)} = {d}ᶜ := by
      ext e; simp
    rw [this]
    exact isOpen_compl_singleton
  · exact (finite_singleton d).subset fun e he => by simpa using he.2

/-- The continuity of the inclusion of the copy of `D`. -/
theorem continuous_dup : Continuous Pt.dup :=
  continuous_def.2 fun _ hU => hU.1

/-- No point of `D` is isolated. -/
theorem not_isOpen_singleton (d : D) : ¬ IsOpen ({d} : Set D) := by
  intro h
  obtain ⟨_, s, rfl⟩ := d
  let K := s.sup id + 1
  have hK : ∀ m, m + K ∉ s := fun m hm => by
    have := Finset.le_sup (f := id) hm
    simp only [id] at this
    omega
  let u : ℕ → D := fun m => ⟨ind (insert (m + K) s), mem_range_self _⟩
  have hu : Tendsto u atTop (𝓝 ⟨ind s, mem_range_self _⟩) := by
    refine tendsto_subtype_rng.2 (tendsto_pi_nhds.2 fun n => ?_)
    refine tendsto_const_nhds.congr' ((eventually_gt_atTop n).mono fun m hm => ?_)
    have hne : n ≠ m + K := by omega
    simp [u, ind, Finset.mem_insert, hne]
  obtain ⟨m, hm⟩ := (hu.eventually (h.mem_nhds rfl)).exists
  have h1 := congrFun (congrArg Subtype.val hm) (m + K)
  simp [u, ind, hK m] at h1

/-- The space is compact. -/
theorem compactSpace : CompactSpace Pt := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hcov => ?_⟩
  have hbase : ∀ c, ∃ i, Pt.base c ∈ U i := fun c => mem_iUnion.1 (hcov (mem_univ _))
  have hdup : ∀ d, ∃ i, Pt.dup d ∈ U i := fun d => mem_iUnion.1 (hcov (mem_univ _))
  choose i hi using hbase
  choose j hj using hdup
  have hV : ∀ c, ∃ V ∈ 𝓝 c, (∀ y ∈ V, Pt.base y ∈ U (i c)) ∧
      {d : D | (d : C) ∈ V ∧ Pt.dup d ∉ U (i c)}.Finite := fun c => (hUo (i c)).2 c (hi c)
  choose V hVn hVU hVfin using hV
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover V fun c _ => hVn c
  have hE : (⋃ c ∈ t, {d : D | (d : C) ∈ V c ∧ Pt.dup d ∉ U (i c)}).Finite :=
    t.finite_toSet.biUnion fun c _ => hVfin c
  classical
  refine ⟨t.image i ∪ hE.toFinset.image j, fun x _ => ?_⟩
  cases x with
  | base y =>
    obtain ⟨c, hct, hyc⟩ := mem_iUnion₂.1 (ht (mem_univ y))
    exact mem_iUnion₂.2 ⟨i c, Finset.mem_union_left _ (Finset.mem_image_of_mem i hct),
      hVU c y hyc⟩
  | dup d =>
    obtain ⟨c, hct, hdc⟩ := mem_iUnion₂.1 (ht (mem_univ (d : C)))
    by_cases h : Pt.dup d ∈ U (i c)
    · exact mem_iUnion₂.2 ⟨i c, Finset.mem_union_left _ (Finset.mem_image_of_mem i hct), h⟩
    · refine mem_iUnion₂.2 ⟨j d, Finset.mem_union_right _ (Finset.mem_image_of_mem j ?_), hj d⟩
      exact hE.mem_toFinset.2 (mem_iUnion₂.2 ⟨c, hct, hdc, h⟩)

/-- The space is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace Pt := by
  refine ⟨fun S _ hS x hx y hy => ?_⟩
  have hsub := (hS.image proj continuous_proj.continuousOn).subsingleton
  have hxy : proj x = proj y := hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  -- A point of `C` and a point of `D'` in `S` with the same projection give a contradiction.
  have key : ∀ a d, Pt.base a ∈ S → Pt.dup d ∈ S → (a = d) → False := by
    intro a d ha hd had
    obtain ⟨z, hzS, hzu, hzv⟩ := hS _ _ (isOpen_compl_dup d) isOpen_range_dup
      (fun w _ => by
        by_cases h : w = Pt.dup d
        · exact Or.inr ⟨d, h.symm⟩
        · exact Or.inl h)
      ⟨Pt.base a, ha, by simp⟩ ⟨Pt.dup d, hd, d, rfl⟩
    obtain ⟨e, rfl⟩ := hzv
    have h1 : proj (Pt.dup e) = proj (Pt.base a) :=
      hsub (mem_image_of_mem _ hzS) (mem_image_of_mem _ ha)
    simp only [proj] at h1
    exact hzu (by rw [show e = d from Subtype.ext (h1.trans had)]; rfl)
  cases x with
  | base a =>
    cases y with
    | base b => simpa [proj] using hxy
    | dup d => exact (key a d hx hy hxy).elim
  | dup d =>
    cases y with
    | base b => exact (key b d hy hx hxy.symm).elim
    | dup e => simpa [proj, Subtype.ext_iff] using hxy

/-- The space is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Pt := by
  intro _
  have : Countable D := (countable_range ind).to_subtype
  have hd : Dense (⋂ d : D, ({Pt.dup d}ᶜ : Set Pt)) := by
    refine dense_iInter_of_isOpen isOpen_compl_dup fun d => ?_
    refine dense_compl_singleton_iff_not_open.2 fun h => not_isOpen_singleton d ?_
    have : {e : D | Pt.dup e ∈ ({Pt.dup d} : Set Pt)} = {d} := by
      ext e; simp
    rw [← this]
    exact h.1
  obtain ⟨z, hz2, hz1⟩ := hd.inter_open_nonempty _ isOpen_range_dup
    ⟨Pt.dup ⟨ind ∅, mem_range_self _⟩, mem_range_self _⟩
  obtain ⟨e, rfl⟩ := hz2
  exact mem_iInter.1 hz1 e rfl

end TopologyByExample.CantorDoubledFinitePoints

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CantorPlusCofinitePoint
section _Consolidated_003

/-!
# The Cantor set with a cofinite extra point

The space `TopologyByExample.CantorPlusCofinitePoint`.

Add to the Cantor set `ℕ → Bool` a point `p` whose neighbourhoods are the cofinite sets. The space
is `T₁`, and since nonempty open subsets of the Cantor set are infinite, every neighbourhood of `p`
meets every nonempty open set.

* If a continuous self-map `f` moves `p` to a Cantor point `c`, then `f` is constant: another
  Cantor value would give disjoint open preimages, one of them containing `p`; and the value `p`
  would give a nonempty open preimage of the complement of `{c}`, which meets the open preimage
  of the Cantor part (a neighbourhood of `p`) and so produces another Cantor value. So `f` fixes
  `c`, and every continuous self-map has a fixed point.
* Along a path, the set where the path takes a given Cantor value is closed, and open because on an
  interval mapped into the (open, totally disconnected) Cantor part the path is constant. So every
  path is constant.
* The sequence of unit vectors converges both to the zero sequence and to `p`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The Cantor set with one extra point `none`. -/
def CantorPlusCofinitePoint : Type := Option (ℕ → Bool)

namespace CantorPlusCofinitePoint

/-- The extra point. -/
def extraPoint : CantorPlusCofinitePoint := none

/-- The inclusion of the Cantor set. -/
def ofCantor (a : ℕ → Bool) : CantorPlusCofinitePoint := some a

/-- The Cantor part of a set. -/
def cantorPart (U : Set CantorPlusCofinitePoint) : Set (ℕ → Bool) := ofCantor ⁻¹' U

/-- A set is open when its Cantor part is open, and cofinite if the set contains `extraPoint`. -/
instance : TopologicalSpace CantorPlusCofinitePoint where
  IsOpen U := IsOpen (cantorPart U) ∧ (extraPoint ∈ U → (cantorPart U)ᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ => by simp [cantorPart]⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h => ?_⟩
    have : (cantorPart (U ∩ V))ᶜ = (cantorPart U)ᶜ ∪ (cantorPart V)ᶜ := by
      simp [cantorPart, preimage_inter]
    rw [this]
    exact (hU.2 h.1).union (hV.2 h.2)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h => ?_⟩
    · have : cantorPart (⋃₀ S) = ⋃ U ∈ S, cantorPart U := by simp [cantorPart, preimage_sUnion]
      rw [this]
      exact isOpen_biUnion fun U hU => (hS U hU).1
    · obtain ⟨U, hU, hpU⟩ := mem_sUnion.1 h
      exact (hS U hU).2 hpU |>.subset (compl_subset_compl.2
        (preimage_mono (subset_sUnion_of_mem hU)))

/-- The open sets of the space. -/
theorem isOpen_iff (U : Set CantorPlusCofinitePoint) :
    IsOpen U ↔ IsOpen (cantorPart U) ∧ (extraPoint ∈ U → (cantorPart U)ᶜ.Finite) := Iff.rfl

/-- The inclusion of the Cantor set is injective. -/
theorem ofCantor_injective : Function.Injective ofCantor := Option.some_injective _

/-- The Cantor set is an open subspace. -/
theorem isOpenEmbedding_ofCantor : IsOpenEmbedding ofCantor := by
  refine .of_continuous_injective_isOpenMap ?_ ofCantor_injective ?_
  · exact continuous_def.2 fun U hU => hU.1
  · intro V hV
    refine (isOpen_iff _).2 ⟨?_, fun h => ?_⟩
    · rw [cantorPart, preimage_image_eq _ ofCantor_injective]
      exact hV
    · obtain ⟨a, -, ha⟩ := h
      cases ha

/-- The complement of `extraPoint` is open. -/
theorem isOpen_compl_extraPoint : IsOpen ({extraPoint}ᶜ : Set CantorPlusCofinitePoint) := by
  refine (isOpen_iff _).2 ⟨?_, fun h => absurd rfl h⟩
  have : cantorPart {extraPoint}ᶜ = univ := by
    ext b
    simp only [cantorPart, mem_preimage, mem_compl_iff, mem_singleton_iff, mem_univ, iff_true]
    exact Option.some_ne_none b
  rw [this]
  exact isOpen_univ

/-- The complement of a Cantor point is open. -/
theorem isOpen_compl_ofCantor (a : ℕ → Bool) :
    IsOpen ({ofCantor a}ᶜ : Set CantorPlusCofinitePoint) := by
  have h1 : cantorPart {ofCantor a}ᶜ = {a}ᶜ := by
    ext b
    simp only [cantorPart, mem_preimage, mem_compl_iff, mem_singleton_iff,
      ofCantor_injective.eq_iff]
  refine (isOpen_iff _).2 ⟨?_, fun _ => ?_⟩
  · rw [h1]
    exact isClosed_singleton.isOpen_compl
  · rw [h1, compl_compl]
    exact finite_singleton a

/-- The space is `T₁`. -/
instance : T1Space CantorPlusCofinitePoint := by
  refine ⟨fun x => ⟨?_⟩⟩
  cases x with
  | none => exact isOpen_compl_extraPoint
  | some a => exact isOpen_compl_ofCantor a

/-- Nonempty open subsets of the Cantor set are infinite. -/
theorem infinite_of_isOpen {V : Set (ℕ → Bool)} (hV : IsOpen V) (hne : V.Nonempty) :
    V.Infinite := by
  obtain ⟨q, hq⟩ := hne
  obtain ⟨t, ⟨x, n, rfl⟩, hqt, htV⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ : ℕ => Bool).mem_nhds_iff.1 (hV.mem_nhds hq)
  let ψ : (ℕ → Bool) → (ℕ → Bool) := fun w k => if k < n then q k else w (k - n)
  have hψ : Function.Injective ψ := by
    intro w w' h
    funext m
    have := congrFun h (m + n)
    simpa [ψ] using this
  have hψV : range ψ ⊆ V := by
    rintro _ ⟨w, rfl⟩
    refine htV fun i hi => ?_
    simp only [ψ, hi, ite_true]
    exact hqt i hi
  intro hfin
  have : Finite (ℕ → Bool) := by
    have := (hfin.subset hψV).preimage hψ.injOn
    rw [preimage_range] at this
    exact finite_univ_iff.1 this
  exact not_finite (ℕ → Bool)

/-- Every neighbourhood of `extraPoint` meets every nonempty open set. -/
theorem inter_nonempty {U V : Set CantorPlusCofinitePoint} (hU : IsOpen U) (hpU : extraPoint ∈ U)
    (hV : IsOpen V) (hne : V.Nonempty) : (U ∩ V).Nonempty := by
  by_cases hpV : extraPoint ∈ V
  · exact ⟨extraPoint, hpU, hpV⟩
  obtain ⟨x, hx⟩ := hne
  cases x with
  | none => exact absurd hx hpV
  | some a =>
    obtain ⟨b, hbV, hbU⟩ := ((infinite_of_isOpen hV.1 ⟨a, hx⟩).sdiff (hU.2 hpU)).nonempty
    exact ⟨ofCantor b, not_not.1 hbU, hbV⟩

/-- The space has the fixed-point property. -/
instance : FixedPointProperty CantorPlusCofinitePoint := by
  refine ⟨fun f hf => ?_⟩
  cases hfp : f extraPoint with
  | none => exact ⟨extraPoint, hfp⟩
  | some c₀ =>
    have hA : ∀ y d, f y = ofCantor d → d = c₀ := by
      intro y d hy
      by_contra hdc
      obtain ⟨V, W, hV, hW, hcV, hdW, hVW⟩ := t2_separation (Ne.symm hdc)
      obtain ⟨z, hzV, hzW⟩ := inter_nonempty
        ((isOpenEmbedding_ofCantor.isOpenMap V hV).preimage hf)
        (show f extraPoint ∈ ofCantor '' V from ⟨c₀, hcV, hfp.symm⟩)
        ((isOpenEmbedding_ofCantor.isOpenMap W hW).preimage hf) ⟨y, d, hdW, hy.symm⟩
      obtain ⟨v, hv, hv'⟩ := hzV
      obtain ⟨w, hw, hw'⟩ := hzW
      exact hVW.ne_of_mem hv hw (ofCantor_injective (hv'.trans hw'.symm))
    have hB : ∀ y, f y ≠ extraPoint := by
      intro y hy
      obtain ⟨z, hz1, hz2⟩ := inter_nonempty
        ((isOpenEmbedding_ofCantor.isOpenMap univ isOpen_univ).preimage hf)
        (show f extraPoint ∈ ofCantor '' univ from ⟨c₀, mem_univ _, hfp.symm⟩)
        ((isClosed_singleton (x := ofCantor c₀)).isOpen_compl.preimage hf)
        ⟨y, by simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, hy]; exact
          (Option.some_ne_none c₀).symm⟩
      obtain ⟨d, -, hd⟩ := hz1
      exact hz2 (by rw [← hd, hA z d hd.symm]; rfl)
    refine ⟨ofCantor c₀, ?_⟩
    cases h : f (ofCantor c₀) with
    | none => exact absurd h (hB _)
    | some d => rw [hA _ d h]; rfl

/-- A preconnected set of Cantor points has at most one point. -/
theorem subsingleton_of_subset_range {T : Set CantorPlusCofinitePoint} (hT : IsPreconnected T)
    (hTc : T ⊆ range ofCantor) : T.Subsingleton := by
  have h : IsPreconnected (ofCantor ⁻¹' T) := by
    rw [← isOpenEmbedding_ofCantor.isInducing.isPreconnected_image, image_preimage_eq_of_subset hTc]
    exact hT
  intro x hx y hy
  obtain ⟨a, rfl⟩ := hTc hx
  obtain ⟨b, rfl⟩ := hTc hy
  rw [h.subsingleton hx hy]

/-- The space is totally path-disconnected. -/
instance : TotallyPathDisconnectedSpace CantorPlusCofinitePoint := by
  refine ⟨fun x y ⟨γ⟩ => ?_⟩
  by_cases hex : ∃ t a, γ t = ofCantor a
  · obtain ⟨t₀, a, ht₀⟩ := hex
    let S : Set unitInterval := γ ⁻¹' {ofCantor a}
    have hclosed : IsClosed S := isClosed_singleton.preimage γ.continuous
    have hopen : IsOpen S := by
      refine isOpen_iff_mem_nhds.2 fun t ht => ?_
      have hR : γ ⁻¹' range ofCantor ∈ 𝓝 t :=
        (isOpenEmbedding_ofCantor.isOpen_range.preimage γ.continuous).mem_nhds ⟨a, ht.symm⟩
      refine mem_of_superset (ordConnectedComponent_mem_nhds.2 hR) fun s hs => ?_
      have hT : IsPreconnected (γ '' uIcc t s) :=
        isPreconnected_uIcc.image γ γ.continuous.continuousOn
      exact (subsingleton_of_subset_range hT (image_subset_iff.2 hs)
        (mem_image_of_mem γ right_mem_uIcc) (mem_image_of_mem γ left_mem_uIcc)).trans ht
    have hS := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨t₀, ht₀⟩
    have h0 : γ 0 = ofCantor a := (hS ▸ mem_univ (0 : unitInterval) : (0 : unitInterval) ∈ S)
    have h1 : γ 1 = ofCantor a := (hS ▸ mem_univ (1 : unitInterval) : (1 : unitInterval) ∈ S)
    rw [γ.source] at h0
    rw [γ.target] at h1
    rw [h0, h1]
  · push Not at hex
    have hn : ∀ t, γ t = extraPoint := fun t => by
      cases h : γ t with
      | none => rfl
      | some a => exact absurd h (hex t a)
    exact γ.source.symm.trans ((hn 0).trans ((hn 1).symm.trans γ.target))

/-- The unit vectors converge both to the zero sequence and to `extraPoint`. -/
theorem not_uniqueSequentialLimitsSpace :
    ¬ UniqueSequentialLimitsSpace CantorPlusCofinitePoint := by
  intro h
  let e : ℕ → ℕ → Bool := fun n k => decide (k = n)
  have he : Function.Injective e := fun n m hnm => by
    have := congrFun hnm n
    simpa [e, eq_comm] using this
  have h0 : Tendsto e atTop (𝓝 fun _ => false) := by
    refine tendsto_pi_nhds.2 fun k => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [e, hn.ne]
  have h1 : Tendsto (fun n => ofCantor (e n)) atTop (𝓝 (ofCantor fun _ => false)) :=
    (isOpenEmbedding_ofCantor.continuous.tendsto _).comp h0
  have h2 : Tendsto (fun n => ofCantor (e n)) atTop (𝓝 extraPoint) := by
    refine tendsto_nhds.2 fun U hU hpU => ?_
    have hfin := ((isOpen_iff U).1 hU).2 hpU
    rw [← Nat.cofinite_eq_atTop]
    exact Filter.eventually_cofinite.2 (hfin.preimage he.injOn)
  exact Option.some_ne_none _ (h.eq_of_tendsto h1 h2)

end CantorPlusCofinitePoint

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CantorSetPerfect
section _Consolidated_004

/-!
# The Cantor set has no isolated points

* `TopologyByExample.CantorSet.instPerfectSpace`: the Cantor set `ℕ → Bool` has no isolated
  points, as an instance.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample

namespace CantorSet

/-- The Cantor set has no isolated points. -/
instance instPerfectSpace : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite

end CantorSet

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.ErdosNormTopology
section _Consolidated_005

/-!
# Recovering norm convergence from coordinates and norms in ℓ²

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- In real ℓ², coordinate convergence and convergence of norms imply norm convergence. -/
theorem tendsto_of_coordinates_and_norm {ι : Type*} {l : Filter ι}
    (u : ι → Ambient) (x : Ambient)
    (h : ∀ i, Tendsto (fun n ↦ u n i) l (𝓝 (x i)))
    (hn : Tendsto (fun n ↦ ‖u n‖) l (𝓝 ‖x‖)) : Tendsto u l (𝓝 x) :=
  HilbertNormGraph.tendsto_of_coordinates_norm h hn

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.ErdosDimension
section _Consolidated_006

/-!
# The small inductive dimension of complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology TopologicalSpace Metric
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- The coordinate map on a sphere, with values in the countable coordinate alphabet. -/
def sphereCoordinates (c : CompleteErdos) (r : ℝ) : sphere c r → (ℕ → coordinates) :=
  fun x i ↦ ⟨x.val.val i, x.val.property i⟩

/-- The sphere coordinate map is continuous. -/
theorem continuous_sphereCoordinates (c : CompleteErdos) (r : ℝ) :
    Continuous (sphereCoordinates c r) :=
  continuous_pi fun i ↦ ((continuous_coordinate i).comp continuous_subtypeVal).subtype_mk _

/-- On a norm sphere the coordinate topology agrees with the norm topology. -/
theorem isInducing_sphereCoordinates (c : CompleteErdos) (r : ℝ) :
    IsInducing (sphereCoordinates c r) := by
  rw [isInducing_iff_nhds]
  intro z
  apply le_antisymm ((continuous_sphereCoordinates c r).tendsto z).le_comap
  let l := comap (sphereCoordinates c r) (𝓝 (sphereCoordinates c r z))
  have hf : Tendsto (sphereCoordinates c r) l (𝓝 (sphereCoordinates c r z)) := tendsto_comap
  have hcoord : ∀ i, Tendsto (fun y : sphere c r ↦ y.val.val i - c.val i)
      l (𝓝 (z.val.val i - c.val i)) := by
    intro i
    exact (((continuous_subtypeVal.comp (continuous_apply i)).tendsto _).comp hf).sub_const _
  have hnorm : ∀ y : sphere c r, ‖y.val.val - c.val‖ = r := by
    intro y
    simpa only [mem_sphere, Subtype.dist_eq, dist_eq_norm] using y.property
  have hn : Tendsto (fun y : sphere c r ↦ ‖y.val.val - c.val‖)
      l (𝓝 ‖z.val.val - c.val‖) := by
    simpa only [hnorm] using (tendsto_const_nhds (x := r) (f := l))
  have h := tendsto_of_coordinates_and_norm
    (fun y : sphere c r ↦ y.val.val - c.val) (z.val.val - c.val) hcoord hn
  have hv : Tendsto (fun y : sphere c r ↦ y.val.val) l (𝓝 z.val.val) := by
    simpa only [sub_add_cancel] using h.add_const c.val
  have hz : Tendsto (fun y : sphere c r ↦ y) l (𝓝 z) :=
    tendsto_subtype_rng.mpr (tendsto_subtype_rng.mpr hv)
  simpa only [Tendsto, map_id'] using hz

/-- Every sphere in complete Erdős space is zero-dimensional. -/
instance sphere_zeroDimensional (c : CompleteErdos) (r : ℝ) :
    ZeroDimensionalSpace (sphere c r) := by
  have : ZeroDimensionalSpace coordinates := countable_coordinates.zeroDimensionalSpace
  exact (isInducing_sphereCoordinates c r).hasSmallInductiveDimensionLT inferInstance

/-- Ball frontiers inherit zero-dimensionality from their containing spheres. -/
instance frontier_ball_zeroDimensional (c : CompleteErdos) (r : ℝ) :
    ZeroDimensionalSpace (frontier (ball c r)) :=
  (IsEmbedding.inclusion frontier_ball_subset_sphere).isInducing.hasSmallInductiveDimensionLT
    (sphere_zeroDimensional c r)

/-- Complete Erdős space has small inductive dimension at most one. -/
instance smallInductiveDimensionLE_one : HasSmallInductiveDimensionLE CompleteErdos 1 := by
  let B : Set (Set CompleteErdos) := {U | ∃ c r, U = ball c r}
  have hB : IsTopologicalBasis B := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro U ⟨c, r, rfl⟩
      exact isOpen_ball
    · intro x U hx hU
      obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds hx)
      exact ⟨ball x r, ⟨x, r, rfl⟩, mem_ball_self hr, hsub⟩
  exact .succ 1 B hB (by rintro U ⟨c, r, rfl⟩; infer_instance)

/-- Complete Erdős space has small inductive dimension exactly one. -/
theorem smallInductiveDimension_eq_one : smallInductiveDimension CompleteErdos = 1 :=
  smallInductiveDimension_eq 1 smallInductiveDimensionLE_one not_zeroDimensionalSpace

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.ErdosSpace
section _Consolidated_007

/-!
# Erdős space

The rational-coordinate subspace of real square-summable sequences, equipped
with the norm subspace topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample

/-- The rational-coordinate additive subgroup of real Hilbert sequence space. -/
def rationalHilbertSubgroup : AddSubgroup ℓ²(ℕ, ℝ) where
  carrier := {x | ∀ n, ∃ q : ℚ, x n = q}
  zero_mem' n := ⟨0, by simp⟩
  add_mem' {x y} hx hy n := by
    obtain ⟨q, hq⟩ := hx n
    obtain ⟨r, hr⟩ := hy n
    exact ⟨q + r, by simp [← hq, ← hr]⟩
  neg_mem' {x} hx n := by
    obtain ⟨q, hq⟩ := hx n
    exact ⟨-q, by simp [← hq]⟩

/-- Erdős space: rational-coordinate square-summable real sequences. -/
def ErdosSpace := rationalHilbertSubgroup
namespace ErdosSpace
instance : NormedAddCommGroup ErdosSpace :=
  inferInstanceAs (NormedAddCommGroup rationalHilbertSubgroup)

/-- Inclusion into real Hilbert sequence space. -/
def inclusion : ErdosSpace → ℓ²(ℕ, ℝ) := Subtype.val

@[simp] theorem inclusion_add (x y : ErdosSpace) :
    inclusion (x + y) = inclusion x + inclusion y := rfl
@[simp] theorem inclusion_zero : inclusion 0 = 0 := rfl

/-- The exact norm metric agrees with the ambient Hilbert-space metric. -/
theorem isometry_inclusion : Isometry inclusion := isometry_subtypeVal

/-- Each coordinate is a continuous real-valued function. -/
theorem continuous_coordinate (n : ℕ) : Continuous (fun x ↦ inclusion x n) :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous.comp isometry_inclusion.continuous

/-- A one-coordinate rational vector. -/
def single (n : ℕ) (q : ℚ) : ErdosSpace :=
  ⟨lp.single 2 n (q : ℝ), fun j ↦ by
    by_cases h : j = n
    · subst j; exact ⟨q, by simp⟩
    · exact ⟨0, by simp [lp.single_apply, h]⟩⟩

@[simp] theorem inclusion_single (n : ℕ) (q : ℚ) :
    inclusion (single n q) = lp.single 2 n (q : ℝ) := rfl

/-- Norm of a one-coordinate rational vector. -/
theorem norm_single (n : ℕ) (q : ℚ) : ‖single n q‖ = ‖q‖ := by
  change ‖lp.single (E := fun _ : ℕ ↦ ℝ) 2 n (q : ℝ)‖ = ‖q‖
  rw [lp.norm_single (by norm_num)]
  exact Rat.norm_cast_real q

/-- The rational coordinate of a point. -/
def coordinate (x : ErdosSpace) (n : ℕ) : ℚ := (x.property n).choose

@[simp] theorem coordinate_cast (x : ErdosSpace) (n : ℕ) :
    (coordinate x n : ℝ) = inclusion x n := (x.property n).choose_spec.symm

@[simp] theorem inclusion_sum {ι : Type*} (s : Finset ι) (f : ι → ErdosSpace) :
    inclusion (∑ i ∈ s, f i) = ∑ i ∈ s, inclusion (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => simp [ha, ih]

/-- Finite rational sequences are dense for the norm topology. -/
theorem dense_finite_sums :
    DenseRange (fun z : Σ s : Finset ℕ, s → ℚ ↦ ∑ i : z.1, single i (z.2 i)) := by
  intro x
  have hsum : Tendsto (fun s : Finset ℕ ↦ ∑ i ∈ s, single i (coordinate x i))
      atTop (𝓝 x) := by
    apply isometry_inclusion.isEmbedding.tendsto_nhds_iff.mpr
    have h := (lp.hasSum_single (p := 2) (by norm_num) (inclusion x))
    simpa only [HasSum, SummationFilter.unconditional_filter, Function.comp_def,
      inclusion_sum, inclusion_single, coordinate_cast] using h
  apply isClosed_closure.mem_of_tendsto hsum
  filter_upwards [] with s
  apply subset_closure
  refine ⟨⟨s, fun i ↦ coordinate x i⟩, ?_⟩
  exact Finset.sum_coe_sort s (fun i ↦ single i (coordinate x i))

instance : SeparableSpace ErdosSpace := dense_finite_sums.separableSpace'
instance : SecondCountableTopology ErdosSpace := inferInstance

/-- Distinct points can be separated by clopen coordinate cuts. -/
instance : TotallySeparatedSpace ErdosSpace := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  have hne : ∃ n, inclusion x n ≠ inclusion y n := by
    by_contra! h
    exact hxy (Subtype.ext (lp.ext (funext h)))
  obtain ⟨n, hn⟩ := hne
  have hc : Continuous (fun x : ErdosSpace ↦ coordinate x n) :=
    Rat.isEmbedding_coe_real.isInducing.continuous_iff.mpr (by
      simpa only [Function.comp_def, coordinate_cast] using continuous_coordinate n)
  have hq : coordinate x n ≠ coordinate y n := by
    intro h
    apply hn
    simpa using congrArg (fun q : ℚ ↦ (q : ℝ)) h
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated hq
  exact ⟨(fun x ↦ coordinate x n) ⁻¹' U, hU.preimage hc, hx, hy⟩

/-- A rational coordinate line is isometric. -/
theorem isometry_single (n : ℕ) : Isometry (single n) := by
  apply isometry_iff_dist_eq.mpr
  intro q r
  change dist (lp.single (E := fun _ : ℕ ↦ ℝ) 2 n (q : ℝ))
    (lp.single 2 n (r : ℝ)) = dist q r
  rw [(lp.isometry_single n).dist_eq, Rat.dist_cast]

instance : Nontrivial ErdosSpace := (isometry_single 0).injective.nontrivial

/-- Translating a rational coordinate line gives a continuous map. -/
theorem continuous_line (x : ErdosSpace) (n : ℕ) :
    Continuous (fun q : ℚ ↦ x + single n q) :=
  continuous_const.add (isometry_single n).continuous

@[simp] theorem single_zero (n : ℕ) : single n 0 = 0 := by
  apply isometry_inclusion.injective
  simp only [inclusion_single, inclusion_zero, Rat.cast_zero, lp.single_zero]

/-- No point is isolated. -/
theorem not_isOpen_singleton (x : ErdosSpace) : ¬IsOpen ({x} : Set ErdosSpace) := by
  intro h
  have he : (fun q : ℚ ↦ x + single 0 q) ⁻¹' {x} = {0} := by
    ext q
    simp only [mem_preimage, mem_singleton_iff, add_eq_left]
    exact (isometry_single 0).injective.eq_iff' (single_zero 0)
  exact _root_.not_isOpen_singleton (0 : ℚ) (he ▸ h.preimage (continuous_line x 0))

/-- Each rational coordinate fibre is closed and nowhere dense. -/
theorem isNowhereDense_fibre (q : ℚ) :
    IsNowhereDense {x : ErdosSpace | inclusion x 0 = q} := by
  have hc : IsClosed {x : ErdosSpace | inclusion x 0 = q} :=
    isClosed_eq (continuous_coordinate 0) continuous_const
  apply hc.isNowhereDense_iff.mpr
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  have hxf := interior_subset hx
  have hpre := (isOpen_interior (s := {x : ErdosSpace | inclusion x 0 = q})).preimage
    (continuous_line x 0)
  have hz : (0 : ℚ) ∈ (fun r : ℚ ↦ x + single 0 r) ⁻¹'
      interior {x : ErdosSpace | inclusion x 0 = q} := by simpa
  have he : (fun r : ℚ ↦ x + single 0 r) ⁻¹'
      interior {x : ErdosSpace | inclusion x 0 = q} = {0} := by
    apply Subset.antisymm
    · intro r hr
      have hf := interior_subset hr
      change inclusion x 0 + (r : ℝ) = (q : ℝ) at hf
      change inclusion x 0 = (q : ℝ) at hxf
      have : (r : ℝ) = 0 := by linarith
      exact_mod_cast this
    · exact singleton_subset_iff.mpr hz
  exact _root_.not_isOpen_singleton (0 : ℚ) (he ▸ hpre)

/-- Erdős space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set ErdosSpace) := by
  have he : (univ : Set ErdosSpace) = ⋃ q : ℚ, {x | inclusion x 0 = q} := by
    ext x
    simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]
    exact x.property 0
  rw [he]
  exact isMeagre_iUnion fun q ↦ (isNowhereDense_fibre q).isMeagre

end ErdosSpace
end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.ErdosClopen
section _Consolidated_008

/-!
# The clopen obstruction in Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.ErdosSpace

/-- A finite initial segment of rational coordinates. -/
def initialSum (q : ℕ → ℚ) (n : ℕ) : ErdosSpace :=
  ∑ i ∈ Finset.range n, single i (q i)

@[simp] theorem partial_zero (q : ℕ → ℚ) : initialSum q 0 = 0 := by simp [initialSum]

@[simp] theorem partial_succ (q : ℕ → ℚ) (n : ℕ) :
    initialSum q (n + 1) = initialSum q n + single n (q n) := by
  simp [initialSum, Finset.sum_range_succ]

/-- Coordinates of a finite initial segment. -/
theorem partial_apply (q : ℕ → ℚ) (n k : ℕ) :
    inclusion (initialSum q n) k = if k < n then (q k : ℝ) else 0 := by
  unfold initialSum
  rw [inclusion_sum]
  simp only [inclusion_single, lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
  simp

/-- Bounded rational initial segments converge in the norm to a rational-coordinate point. -/
theorem exists_limit_of_bounded_partial (q : ℕ → ℚ) (C : ℝ)
    (hC : ∀ n, ‖initialSum q n‖ ≤ C) :
    ∃ x : ErdosSpace, (∀ k, inclusion x k = q k) ∧
      Tendsto (initialSum q) atTop (𝓝 x) := by
  have hp : Tendsto (fun n ↦ (inclusion (initialSum q n) : ℕ → ℝ))
      atTop (𝓝 (fun k ↦ (q k : ℝ))) := by
    apply tendsto_pi_nhds.mpr
    intro k
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [partial_apply, hn]
  have hb : Bornology.IsBounded (range (fun n ↦ inclusion (initialSum q n))) := by
    apply isBounded_iff_forall_norm_le.mpr
    exact ⟨C, forall_mem_range.mpr hC⟩
  have hm : Memℓp (fun k ↦ (q k : ℝ)) 2 := lp.memℓp_of_tendsto hb hp
  let x : ErdosSpace := ⟨⟨fun k ↦ (q k : ℝ), hm⟩, fun k ↦ ⟨q k, rfl⟩⟩
  have hx : ∀ k, inclusion x k = (q k : ℝ) := fun _ ↦ rfl
  refine ⟨x, hx, ?_⟩
  apply isometry_inclusion.isEmbedding.tendsto_nhds_iff.mpr
  simpa only [Function.comp_def, initialSum, inclusion_sum, inclusion_single, hx] using
    (lp.hasSum_single (p := 2) (by norm_num) (inclusion x)).tendsto_sum_nat

/-- A positive dyadic coordinate can be appended inside any open neighbourhood. -/
theorem exists_dyadic_append {U : Set ErdosSpace} (hU : IsOpen U)
    {x : ErdosSpace} (hx : x ∈ U) (n : ℕ) :
    ∃ m : ℕ, x + single n ((1 / 2 : ℚ) ^ m) ∈ U := by
  have ht : Tendsto (fun m : ℕ ↦ (1 / 2 : ℚ) ^ m) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hl := (continuous_line x n).continuousAt.tendsto.comp ht
  have hh : ∀ᶠ m in atTop, x + single n ((1 / 2 : ℚ) ^ m) ∈ U := by
    apply hl.eventually
    simpa using hU.mem_nhds hx
  exact hh.exists

@[simp] theorem single_add (n : ℕ) (q r : ℚ) :
    single n (q + r) = single n q + single n r := by
  apply isometry_inclusion.injective
  simp only [inclusion_single, inclusion_add, Rat.cast_add, lp.single_add]

/-- A clopen neighbourhood of zero cannot be contained in the unit ball. -/
theorem not_clopen_small {U : Set ErdosSpace} (hU : IsClopen U) (h0 : 0 ∈ U)
    (hb : ∀ x ∈ U, ‖x‖ < 1) : False := by
  classical
  let pick (n : ℕ) (x : U) := Nat.find (exists_dyadic_append hU.isOpen x.property n)
  let next (n : ℕ) (x : U) : U :=
    ⟨x.val + single n ((1 / 2 : ℚ) ^ pick n x),
      Nat.find_spec (exists_dyadic_append hU.isOpen x.property n)⟩
  let u : ℕ → U := fun n ↦ Nat.rec ⟨0, h0⟩ next n
  let m : ℕ → ℕ := fun n ↦ pick n (u n)
  let q : ℕ → ℚ := fun n ↦ (1 / 2 : ℚ) ^ m n
  have hu : ∀ n, (u n).val = initialSum q n := by
    intro n
    induction n with
    | zero => simp [u]
    | succ n ih =>
      change (u n).val + single n (q n) = initialSum q (n + 1)
      rw [ih, partial_succ]
  have hm : ∀ n, m n ≠ 0 := by
    intro n hn
    have hc : inclusion (initialSum q (n + 1)) n = 1 := by
      simp [partial_apply, q, hn]
    have hlt : ‖initialSum q (n + 1)‖ < 1 := by
      rw [← hu (n + 1)]
      exact hb (u (n + 1)).val (u (n + 1)).property
    have he : ‖inclusion (initialSum q (n + 1))‖ = ‖initialSum q (n + 1)‖ := by
      simpa only [dist_zero_right, inclusion_zero] using
        isometry_inclusion.dist_eq (initialSum q (n + 1)) 0
    have hnorm : 1 ≤ ‖initialSum q (n + 1)‖ := by
      rw [← he]
      have h := lp.norm_apply_le_norm (p := 2) (by norm_num)
        (inclusion (initialSum q (n + 1))) n
      rw [hc, norm_one] at h
      exact h
    exact (not_lt_of_ge hnorm) hlt
  have hout : ∀ n, initialSum q n + single n (2 * q n) ∉ U := by
    intro n
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (hm n)
    have hp : (1 / 2 : ℚ) ^ k = 2 * q n := by
      dsimp [q]
      rw [hk, pow_succ]
      ring
    have hf := Nat.find_min (exists_dyadic_append hU.isOpen (u n).property n)
      (show k < pick n (u n) by change k < m n; omega)
    simpa only [hu, hp] using hf
  obtain ⟨x, _, hlim⟩ := exists_limit_of_bounded_partial q 1
    (fun n ↦ (hu n ▸ hb (u n).val (u n).property).le)
  have hx : x ∈ U := hU.isClosed.mem_of_tendsto hlim
    (Eventually.of_forall fun n ↦ hu n ▸ (u n).property)
  have hshift : Tendsto (fun n ↦ initialSum q (n + 1)) atTop (𝓝 x) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hterm : Tendsto (fun n ↦ single n (q n)) atTop (𝓝 0) := by
    simpa only [partial_succ, add_sub_cancel_left, sub_self] using hshift.sub hlim
  have hlim' : Tendsto (fun n ↦ initialSum q n + single n (2 * q n)) atTop (𝓝 x) := by
    have he : ∀ n, initialSum q n + single n (2 * q n) =
        initialSum q (n + 1) + single n (q n) := by
      intro n
      rw [two_mul, single_add, partial_succ, add_assoc]
    simpa only [he, add_zero] using hshift.add hterm
  exact (hU.isOpen.isClosed_compl.mem_of_tendsto hlim'
    (Eventually.of_forall hout)) hx

/-- Erdős space is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace ErdosSpace := by
  intro h
  obtain ⟨U, hU, h0, hsub⟩ := exists_isClopen_mem_of_isOpen Metric.isOpen_ball
    (Metric.mem_ball_self (by norm_num : (0 : ℝ) < 1) : (0 : ErdosSpace) ∈ Metric.ball 0 1)
  exact not_clopen_small hU h0 fun x hx ↦ by
    simpa [Metric.mem_ball, dist_zero_right] using hsub hx

end TopologyByExample.ErdosSpace

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.ErdosHomogeneity
section _Consolidated_009

/-!
# Strong 2-homogeneity of rational Erdős space

A rank-one perturbation of the identity takes one vector to another when
they share a nonzero coordinate. Composition and translation then give
transitivity on ordered pairs of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.ErdosSpace

private def update (i : ℕ) (x y z : ErdosSpace) : ErdosSpace :=
  ⟨inclusion z + (inclusion z i / inclusion x i) • (inclusion y - inclusion x), fun j ↦ by
    refine ⟨coordinate z j + coordinate z i / coordinate x i *
      (coordinate y j - coordinate x j), ?_⟩
    push_cast
    simp only [coordinate_cast]
    rfl⟩

private theorem continuous_update (i : ℕ) (x y : ErdosSpace) :
    Continuous (update i x y) := by
  apply isometry_inclusion.isEmbedding.isInducing.continuous_iff.mpr
  exact isometry_inclusion.continuous.add
    (((continuous_coordinate i).div_const (inclusion x i)).smul
      (continuous_const (y := inclusion y - inclusion x)))

private theorem update_inverse (i : ℕ) (x y : ErdosSpace)
    (hx : inclusion x i ≠ 0) (hy : inclusion y i ≠ 0) :
    Function.LeftInverse (update i y x) (update i x y) := by
  intro z
  have h : inclusion (update i x y z) i / inclusion y i = inclusion z i / inclusion x i := by
    change (inclusion z i + inclusion z i / inclusion x i * (inclusion y i - inclusion x i)) /
      inclusion y i = inclusion z i / inclusion x i
    field_simp
    ring
  apply isometry_inclusion.injective
  change inclusion z + (inclusion z i / inclusion x i) • (inclusion y - inclusion x) +
    (inclusion (update i x y z) i / inclusion y i) • (inclusion x - inclusion y) = inclusion z
  rw [h, add_assoc, ← smul_add, sub_add_sub_cancel, sub_self, smul_zero, add_zero]

private theorem move_of_coordinate (i : ℕ) (x y : ErdosSpace)
    (hx : inclusion x i ≠ 0) (hy : inclusion y i ≠ 0) :
    ∃ e : ErdosSpace ≃ₜ ErdosSpace, e 0 = 0 ∧ e x = y := by
  let e : ErdosSpace ≃ₜ ErdosSpace :=
    { toFun := update i x y
      invFun := update i y x
      left_inv := update_inverse i x y hx hy
      right_inv := update_inverse i y x hy hx
      continuous_toFun := continuous_update i x y
      continuous_invFun := continuous_update i y x }
  refine ⟨e, isometry_inclusion.injective ?_, isometry_inclusion.injective ?_⟩
  · change inclusion 0 + (inclusion 0 i / inclusion x i) • (inclusion y - inclusion x) =
      inclusion 0
    simp
  · change inclusion x + (inclusion x i / inclusion x i) • (inclusion y - inclusion x) =
      inclusion y
    rw [div_self hx, one_smul, add_comm, sub_add_cancel]

private theorem exists_coordinate {x : ErdosSpace} (hx : x ≠ 0) :
    ∃ i, inclusion x i ≠ 0 := by
  by_contra! h
  exact hx (isometry_inclusion.injective (lp.ext (funext h)))

private theorem move_nonzero (x y : ErdosSpace) (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ e : ErdosSpace ≃ₜ ErdosSpace, e 0 = 0 ∧ e x = y := by
  obtain ⟨i, hi⟩ := exists_coordinate hx
  obtain ⟨j, hj⟩ := exists_coordinate hy
  by_cases h : inclusion y i = 0
  · by_cases k : inclusion x j = 0
    · have hi' : inclusion (x + y) i ≠ 0 := by simpa [h] using hi
      have hj' : inclusion (x + y) j ≠ 0 := by simpa [k] using hj
      obtain ⟨f, hf, hf'⟩ := move_of_coordinate i x (x + y) hi hi'
      obtain ⟨g, hg, hg'⟩ := move_of_coordinate j (x + y) y hj' hj
      exact ⟨f.trans g, by simp [hf, hg], by simp [hf', hg']⟩
    · exact move_of_coordinate j x y k hj
  · exact move_of_coordinate i x y hi h

/-- Rational Erdős space is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace ErdosSpace := by
  constructor
  intro a b c d hab hcd
  obtain ⟨e, h0, he⟩ := move_nonzero (b - a) (d - c) (sub_ne_zero.mpr hab.symm)
    (sub_ne_zero.mpr hcd.symm)
  refine ⟨((Homeomorph.addRight (-a)).trans e).trans (Homeomorph.addRight c), ?_, ?_⟩
  · simp [h0]
  · simp [← sub_eq_add_neg, he]

end TopologyByExample.ErdosSpace

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.ErdosInfinity
section _Consolidated_010

/-!
# Erdős space with a point at infinity

The space `TopologyByExample.ErdosInfinity`.

Let `E` be Erdős space, the rational-coordinate points of `ℓ²`. Adjoin a point `∞` whose
neighbourhoods are the complements of bounded sets, realised as a subspace of `ℓ² × ℝ` by the
normalised graph embedding `x ↦ ((1 + ‖x‖)⁻² x, (1 + ‖x‖)⁻¹)` together with the origin. The result
`X` is a separable metric space.

* Every nonempty clopen subset of `E` is unbounded: after a translation and a multiplication by a
  large natural number, a bounded clopen set containing a point would become a clopen
  neighbourhood of `0` inside the unit ball, which is impossible (`ErdosSpace.not_clopen_small`).
  Hence a clopen subset of `X` missing `∞` is empty, and `X` is connected.
* `X \ {∞}` is homeomorphic to `E`, which is totally disconnected; so `∞` is a dispersion point
  and `X` is biconnected.
* `X \ {∞}` is open in `X` and homeomorphic to `E`, which is meagre in itself; an open subspace of
  a Baire space is Baire, so `X` is not a Baire space.

This follows the construction of the library's `CompleteErdosInfinity`, with rational Erdős space
in place of complete Erdős space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp

namespace TopologyByExample

open ErdosSpace

namespace ErdosInfinity

/-- Every nonempty clopen subset of Erdős space is unbounded. -/
theorem not_clopen_bounded {V : Set ErdosSpace} (hV : IsClopen V) {a : ErdosSpace} (ha : a ∈ V)
    (R : ℝ) (hb : ∀ x ∈ V, ‖x‖ ≤ R) : False := by
  obtain ⟨N, hN⟩ := exists_nat_gt (R + ‖a‖)
  let g : ErdosSpace → ErdosSpace := fun y ↦ a + N • y
  have hg : Continuous g := continuous_const.add (continuous_nsmul N)
  refine not_clopen_small (hV.preimage hg) (by simpa [g] using ha) fun y hy ↦ ?_
  have h1 : ‖a + N • y‖ ≤ R := hb _ hy
  have h2 : ‖N • y‖ = N * ‖y‖ := by
    change ‖((N • y : ErdosSpace) : ℓ²(ℕ, ℝ))‖ = N * ‖(y : ℓ²(ℕ, ℝ))‖
    rw [AddSubgroup.coe_nsmul, ← Nat.cast_smul_eq_nsmul ℝ, norm_smul, Real.norm_natCast]
  have h3 : ‖N • y‖ ≤ R + ‖a‖ := by
    have := norm_sub_le (a + N • y) a
    rw [add_sub_cancel_left] at this
    linarith
  have hNpos : (0 : ℝ) < N := lt_of_le_of_lt (by linarith [hb a ha, norm_nonneg a]) hN
  rw [h2] at h3
  by_contra hy1
  have : (N : ℝ) * 1 ≤ N * ‖y‖ := mul_le_mul_of_nonneg_left (not_lt.1 hy1) hNpos.le
  linarith

/-- The underlying set of Erdős space in `ℓ²`. -/
def carrier : Set ℓ²(ℕ, ℝ) := {x | ∀ n, ∃ q : ℚ, x n = q}

end ErdosInfinity

/-- Erdős space together with a point at infinity. -/
def ErdosInfinity : Type :=
  {z : ℓ²(ℕ, ℝ) × ℝ // z ∈ NormInfinity.extension ErdosInfinity.carrier}

namespace ErdosInfinity

/-- The metric inherited from `ℓ² × ℝ`. -/
instance : MetricSpace ErdosInfinity := inferInstanceAs (MetricSpace (Subtype _))

/-- The added point at infinity. -/
def point : ErdosInfinity := ⟨0, Or.inl rfl⟩

/-- Include an Erdős point. -/
def ofErdos (x : ErdosSpace) : ErdosInfinity :=
  ⟨NormInfinity.embed x.val, Or.inr ⟨x.val, x.property, rfl⟩⟩

/-- The inclusion of Erdős space is continuous. -/
theorem continuous_ofErdos : Continuous ofErdos :=
  (NormInfinity.continuous_embed.comp continuous_subtypeVal).subtype_mk _

/-- The inclusion of Erdős space is injective. -/
theorem ofErdos_injective : Function.Injective ofErdos := fun _ _ h ↦
  Subtype.ext (NormInfinity.embed_injective (congrArg Subtype.val h))

/-- No Erdős point is the point at infinity. -/
theorem ofErdos_ne_point (x : ErdosSpace) : ofErdos x ≠ point := fun h ↦
  NormInfinity.embed_ne_zero x.val (congrArg Subtype.val h)

/-- Every point is the point at infinity or an Erdős point. -/
theorem eq_point_or_mem_range (z : ErdosInfinity) : z = point ∨ z ∈ range ofErdos := by
  rcases z.property with hz | ⟨x, hx, he⟩
  · exact Or.inl (Subtype.ext hz)
  · exact Or.inr ⟨⟨x, hx⟩, Subtype.ext he⟩

/-- The distance from an Erdős point to the point at infinity. -/
theorem dist_ofErdos_point (x : ErdosSpace) :
    dist (ofErdos x) point = (1 + ‖x.val‖)⁻¹ := by
  change dist (NormInfinity.embed x.val) 0 = _
  rw [dist_zero_right, NormInfinity.norm_embed]
  rfl

/-- A clopen set omitting infinity is empty. -/
theorem eq_empty_of_isClopen_of_notMem {U : Set ErdosInfinity} (hU : IsClopen U)
    (hp : point ∉ U) : U = ∅ := by
  refine eq_empty_of_forall_notMem fun z hz ↦ ?_
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU.compl.isOpen point hp
  obtain hzp | ⟨a, rfl⟩ := eq_point_or_mem_range z
  · exact hp (hzp ▸ hz)
  · refine not_clopen_bounded (hU.preimage continuous_ofErdos) hz r⁻¹ fun x hx ↦ ?_
    have hd : r ≤ dist (ofErdos x) point := by
      by_contra h
      exact hball (lt_of_not_ge h) hx
    rw [dist_ofErdos_point] at hd
    have hi := (inv_le_inv₀ (NormInfinity.height_pos x.val) hr).mpr hd
    have hb : 1 + ‖x.val‖ ≤ r⁻¹ := by simpa [NormInfinity.height] using hi
    change ‖x.val‖ ≤ r⁻¹
    linarith

/-- Erdős space with a point at infinity is connected. -/
instance : PreconnectedSpace ErdosInfinity := by
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  by_cases hp : point ∈ U
  · right
    have he := eq_empty_of_isClopen_of_notMem hU.compl (by simpa using hp)
    exact compl_empty_iff.1 he
  · exact Or.inl (eq_empty_of_isClopen_of_notMem hU hp)

/-- Points other than the point at infinity have nonzero second coordinate. -/
theorem snd_ne_zero {z : ErdosInfinity} (hz : z ≠ point) : z.val.2 ≠ 0 := by
  obtain h | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · exact (hz h).elim
  · exact ne_of_gt (NormInfinity.height_pos x.val)

/-- Recover an Erdős point from the punctured extension. -/
def punctureRecover (z : {z : ErdosInfinity // z ≠ point}) : ErdosSpace :=
  ⟨NormInfinity.recover z.val.val, by
    obtain h | ⟨x, hx⟩ := eq_point_or_mem_range z.val
    · exact (z.property h).elim
    · rw [← hx]
      change ∀ n, ∃ q : ℚ, NormInfinity.recover (NormInfinity.embed x.val) n = q
      rw [NormInfinity.recover_embed]
      exact x.property⟩

/-- `punctureRecover` is a left inverse of the inclusion. -/
theorem ofErdos_punctureRecover (z : {z : ErdosInfinity // z ≠ point}) :
    ofErdos (punctureRecover z) = z.val :=
  Subtype.ext (NormInfinity.embed_recover (snd_ne_zero z.property)
    (NormInfinity.norm_eq_of_mem_extension z.val.property))

/-- `punctureRecover` is continuous. -/
theorem continuous_punctureRecover : Continuous punctureRecover := by
  refine Continuous.subtype_mk (continuous_iff_continuousAt.mpr fun z ↦ ?_) _
  exact ((NormInfinity.continuousAt_recover (snd_ne_zero z.property)).comp
    continuous_subtypeVal.continuousAt).comp continuous_subtypeVal.continuousAt

/-- The punctured extension is homeomorphic to Erdős space. -/
def punctureHomeomorph : ErdosSpace ≃ₜ {z : ErdosInfinity // z ≠ point} where
  toFun x := ⟨ofErdos x, ofErdos_ne_point x⟩
  invFun := punctureRecover
  left_inv x := ofErdos_injective (ofErdos_punctureRecover ⟨ofErdos x, ofErdos_ne_point x⟩)
  right_inv z := Subtype.ext (ofErdos_punctureRecover z)
  continuous_toFun := continuous_ofErdos.subtype_mk _
  continuous_invFun := continuous_punctureRecover

/-- The inclusion of Erdős space is an open embedding. -/
theorem isOpenEmbedding_ofErdos : IsOpenEmbedding ofErdos :=
  (isOpen_compl_singleton (x := point)).isOpenEmbedding_subtypeVal.comp
    punctureHomeomorph.isOpenEmbedding

/-- The complement of the point at infinity is totally disconnected. -/
theorem isTotallyDisconnected_compl_point :
    IsTotallyDisconnected ({point}ᶜ : Set ErdosInfinity) := by
  apply totallyDisconnectedSpace_subtype_iff.mp
  exact ⟨isTotallyDisconnected_of_image continuous_punctureRecover.continuousOn
    punctureHomeomorph.symm.injective (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- `∞` is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint ErdosInfinity where
  exists_point := ⟨point, isTotallyDisconnected_compl_point⟩

/-- Erdős space with a point at infinity is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace ErdosInfinity := by
  intro h
  have : BaireSpace ErdosSpace := isOpenEmbedding_ofErdos.baireSpace
  have hm : (univ : Set ErdosSpace)ᶜ ∈ residual ErdosSpace := isMeagre_univ
  obtain ⟨x, hx⟩ := (dense_of_mem_residual hm).nonempty
  exact hx (mem_univ x)

end ErdosInfinity

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.ErdosSigmaCompact
section _Consolidated_011

/-!
# Failure of sigma-compactness in Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.ErdosSpace

/-- Rational coordinates are continuous as rational-valued maps. -/
theorem continuous_rat_coordinate (n : ℕ) : Continuous (fun x ↦ coordinate x n) :=
  Rat.isEmbedding_coe_real.isInducing.continuous_iff.mpr (by
    simpa only [Function.comp_def, coordinate_cast] using continuous_coordinate n)

/-- A rational sequence dominated by a geometric sequence defines an Erdős point. -/
theorem memℓp_of_geometric_bound (q : ℕ → ℚ)
    (hq : ∀ n, ‖q n‖ ≤ (1 / 2 : ℝ) ^ n) : Memℓp (fun n ↦ (q n : ℝ)) 2 := by
  have hs : Summable (fun n ↦ ‖(q n : ℝ)‖) :=
    (summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num : (1 / 2 : ℝ) < 1)).of_nonneg_of_le (fun _ ↦ norm_nonneg _)
        (fun n ↦ by simpa only [Rat.norm_cast_real] using hq n)
  have hm : Memℓp (fun n ↦ (q n : ℝ)) 1 := by
    apply memℓp_gen
    simpa using hs
  exact hm.of_exponent_ge (by norm_num)

/-- Every sequence of compact subsets misses an Erdős point. -/
theorem exists_outside_compacts (K : ℕ → Set ErdosSpace) (hK : ∀ n, IsCompact (K n)) :
    ∃ x : ErdosSpace, ∀ n, x ∉ K n := by
  have hex : ∀ n, ∃ q : ℚ, q ∉ (fun x ↦ coordinate x n) '' K n ∧
      ‖q‖ < (1 / 2 : ℝ) ^ n := by
    intro n
    have hc := (hK n).image (continuous_rat_coordinate n)
    obtain ⟨q, hq, hb⟩ := (Rat.dense_compl_compact hc).exists_mem_open
      (Metric.isOpen_ball (x := (0 : ℚ)) (ε := (1 / 2 : ℝ) ^ n))
      ⟨0, Metric.mem_ball_self (by positivity)⟩
    exact ⟨q, hq, by simpa only [Metric.mem_ball, dist_zero_right] using hb⟩
  choose q hq hbound using hex
  let x : ErdosSpace :=
    ⟨⟨fun n ↦ (q n : ℝ), memℓp_of_geometric_bound q (fun n ↦ (hbound n).le)⟩,
      fun n ↦ ⟨q n, rfl⟩⟩
  refine ⟨x, fun n hx ↦ hq n ?_⟩
  refine ⟨x, hx, ?_⟩
  apply Rat.cast_injective (α := ℝ)
  exact coordinate_cast x n

/-- Erdős space is not sigma-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ErdosSpace := by
  intro h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := ErdosSpace)
  obtain ⟨x, hx⟩ := exists_outside_compacts K hK
  have hm : x ∈ ⋃ n, K n := hcover ▸ mem_univ x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact hx n hn

end TopologyByExample.ErdosSpace

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.ErdosCardinality
section _Consolidated_012

/-!
# Cardinality of Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Topology
open scoped lp
namespace TopologyByExample.ErdosSpace

/-- Binary sequences encoded by geometrically decreasing rational coordinates. -/
def binaryPoint (b : ℕ → Bool) : ErdosSpace := by
  let q : ℕ → ℚ := fun n ↦ if b n then (1 / 2 : ℚ) ^ n else 0
  have hq : ∀ n, ‖q n‖ ≤ (1 / 2 : ℝ) ^ n := by
    intro n
    dsimp [q]
    split_ifs
    · rw [← Rat.norm_cast_real]
      norm_num [norm_pow]
    · simp only [norm_zero]; positivity
  exact ⟨⟨fun n ↦ (q n : ℝ), memℓp_of_geometric_bound q hq⟩, fun n ↦ ⟨q n, rfl⟩⟩

@[simp] theorem binaryPoint_apply (b : ℕ → Bool) (n : ℕ) :
    inclusion (binaryPoint b) n = if b n then (1 / 2 : ℝ) ^ n else 0 := by
  dsimp [binaryPoint, inclusion]
  split_ifs <;> simp_all

/-- Distinct binary sequences give distinct points. -/
theorem binaryPoint_injective : Function.Injective binaryPoint := by
  intro b c h
  funext n
  have he := congrArg (fun x : ErdosSpace ↦ inclusion x n) h
  simp only [binaryPoint_apply] at he
  cases hb : b n <;> cases hc : c n
  · rfl
  · have he' : (0 : ℝ) = (1 / 2 : ℝ) ^ n := by simpa [hb, hc] using he
    exact False.elim ((pow_ne_zero n (by norm_num : (1 / 2 : ℝ) ≠ 0)) he'.symm)
  · simp [hb, hc] at he
  · rfl

/-- Erdős space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum ErdosSpace := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have h := Cardinal.mk_le_of_injective binaryPoint_injective
  simpa only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.lift_ofNat, Cardinal.lift_aleph0, Cardinal.two_power_aleph0] using h

end TopologyByExample.ErdosSpace

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.ErdosProperties
section _Consolidated_013

/-!
# Chart properties of Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.ErdosSpace

/-- Erdős space has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint ErdosSpace := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact not_isOpen_singleton x hx

/-- Erdős space fails to be of second category. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set ErdosSpace) :=
  not_not_intro isMeagre_univ

end TopologyByExample.ErdosSpace

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.CompleteErdosSpace
section _Consolidated_014

/-!
# A complete Erdős-type space

The allowed coordinates are zero and the nonnegative powers of one half.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample

/-- The convergent sequence of positive dyadic values, together with its limit. -/
def dyadicValues : Set ℝ := insert 0 (range fun n : ℕ ↦ (1 / 2 : ℝ) ^ n)

/-- The permitted coordinate values form a closed subset of the real line. -/
theorem isClosed_dyadicValues : IsClosed dyadicValues :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (1 / 2 : ℝ) < 1)).isCompact_insert_range.isClosed

/-- Square-summable sequences with zero or positive dyadic coordinates. -/
def CompleteErdosSpace := {x : ℓ²(ℕ, ℝ) // ∀ n, x n ∈ dyadicValues}

namespace CompleteErdosSpace
instance : MetricSpace CompleteErdosSpace := inferInstanceAs (MetricSpace (Subtype _))

/-- The defining coordinate conditions are closed in Hilbert space. -/
theorem isClosed_carrier : IsClosed {x : ℓ²(ℕ, ℝ) | ∀ n, x n ∈ dyadicValues} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_dyadicValues.preimage
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous

instance : CompleteSpace CompleteErdosSpace := by
  have : IsClosed {x : ℓ²(ℕ, ℝ) | ∀ n, x n ∈ dyadicValues} := isClosed_carrier
  exact this.isComplete.completeSpace_coe

instance : Zero CompleteErdosSpace := ⟨⟨0, fun _ ↦ by simp [dyadicValues]⟩⟩

/-- Inclusion into the rational-coordinate Erdős space. -/
def inclusion (x : CompleteErdosSpace) : ErdosSpace := ⟨x.val, fun n ↦ by
  rcases x.property n with h | ⟨m, hm⟩
  · exact ⟨0, by simpa using h⟩
  · exact ⟨(1 / 2 : ℚ) ^ m, by simpa using hm.symm⟩⟩

/-- Inclusion preserves the Hilbert metric. -/
theorem isometry_inclusion : Isometry inclusion := fun _ _ ↦ rfl

instance : SecondCountableTopology CompleteErdosSpace :=
  isometry_inclusion.isEmbedding.isInducing.secondCountableTopology

@[simp] theorem inclusion_zero : inclusion 0 = 0 := rfl

instance : TotallySeparatedSpace CompleteErdosSpace := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated
    (isometry_inclusion.injective.ne hxy)
  exact ⟨inclusion ⁻¹' U, hU.preimage isometry_inclusion.continuous, hx, hy⟩

/-- Append a dyadic value in a coordinate that is currently zero. -/
def append (x : CompleteErdosSpace) (n m : ℕ) (hx : x.val n = 0) : CompleteErdosSpace :=
  ⟨x.val + lp.single 2 n ((1 / 2 : ℝ) ^ m), fun k ↦ by
    by_cases hk : k = n
    · subst k
      simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same, hx, zero_add]
      exact Or.inr ⟨m, rfl⟩
    · simpa [lp.single_apply, hk] using x.property k⟩

@[simp] theorem inclusion_append (x : CompleteErdosSpace) (n m : ℕ) (hx : x.val n = 0) :
    inclusion (append x n m hx) = inclusion x + ErdosSpace.single n ((1 / 2 : ℚ) ^ m) := by
  apply Subtype.ext
  simp [inclusion, append, ErdosSpace.single]

/-- Dyadic appends tend to the original point. -/
theorem tendsto_append (x : CompleteErdosSpace) (n : ℕ) (hx : x.val n = 0) :
    Tendsto (fun m ↦ append x n m hx) atTop (𝓝 x) := by
  apply isometry_inclusion.isEmbedding.tendsto_nhds_iff.mpr
  have hpow : Tendsto (fun m : ℕ ↦ (1 / 2 : ℚ) ^ m) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  simpa only [Function.comp_def, inclusion_append, ErdosSpace.single_zero, add_zero] using
    (ErdosSpace.continuous_line (inclusion x) n).continuousAt.tendsto.comp hpow

/-- An open neighbourhood contains a dyadic append in any currently zero coordinate. -/
theorem exists_dyadic_append {U : Set CompleteErdosSpace} (hU : IsOpen U)
    {x : CompleteErdosSpace} (hxU : x ∈ U) (n : ℕ) (hx : x.val n = 0) :
    ∃ m : ℕ, append x n m hx ∈ U :=
  ((tendsto_append x n hx).eventually (hU.mem_nhds hxU)).exists

/-- Binary sequences give points with geometrically decreasing coordinates. -/
def binaryPoint (b : ℕ → Bool) : CompleteErdosSpace :=
  ⟨ErdosSpace.inclusion (ErdosSpace.binaryPoint b), fun n ↦ by
    rw [ErdosSpace.binaryPoint_apply]
    cases h : b n
    · exact Or.inl rfl
    · exact Or.inr ⟨n, rfl⟩⟩

@[simp] theorem inclusion_binaryPoint (b : ℕ → Bool) :
    inclusion (binaryPoint b) = ErdosSpace.binaryPoint b := rfl

/-- Distinct binary sequences determine distinct points. -/
theorem binaryPoint_injective : Function.Injective binaryPoint := by
  intro b c h
  apply ErdosSpace.binaryPoint_injective
  simpa only [inclusion_binaryPoint] using congrArg inclusion h

/-- The complete Erdős-type space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum CompleteErdosSpace := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have h := Cardinal.mk_le_of_injective binaryPoint_injective
  simpa only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.lift_ofNat, Cardinal.lift_aleph0, Cardinal.two_power_aleph0] using h

end CompleteErdosSpace
end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.CompleteErdosClopen
section _Consolidated_015

/-!
# A clopen obstruction in the complete Erdős-type space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.CompleteErdosSpace
open ErdosSpace (initialSum partial_succ partial_apply single inclusion_single)

/-- A clopen neighbourhood of zero cannot lie in the unit ball. -/
theorem not_clopen_small {U : Set CompleteErdosSpace} (hU : IsClopen U) (h0 : 0 ∈ U)
    (hb : ∀ x ∈ U, ‖inclusion x‖ < 1) : False := by
  classical
  let State (n : ℕ) := {x : U // ∀ k, n ≤ k → x.val.val k = 0}
  let pick (n : ℕ) (x : State n) := Nat.find
    (exists_dyadic_append hU.isOpen x.val.property n (x.property n le_rfl))
  let next (n : ℕ) (x : State n) : State (n + 1) :=
    ⟨⟨append x.val.val n (pick n x) (x.property n le_rfl), Nat.find_spec
      (exists_dyadic_append hU.isOpen x.val.property n (x.property n le_rfl))⟩, by
      intro k hk
      have hkn : k ≠ n := by omega
      change x.val.val.val k +
        Pi.single (M := fun _ : ℕ ↦ ℝ) n ((1 / 2 : ℝ) ^ pick n x) k = 0
      simp [hkn, x.property k (by omega)]⟩
  let u : (n : ℕ) → State n := Nat.rec ⟨⟨0, h0⟩, fun _ _ ↦ rfl⟩ next
  let m : ℕ → ℕ := fun n ↦ pick n (u n)
  let q : ℕ → ℚ := fun n ↦ (1 / 2 : ℚ) ^ m n
  have hu : ∀ n, inclusion (u n).val.val = initialSum q n := by
    intro n
    induction n with
    | zero => simp [u]
    | succ n ih =>
      change inclusion (append (u n).val.val n (m n) ((u n).property n le_rfl)) =
        initialSum q (n + 1)
      rw [inclusion_append, ih, partial_succ]
  have hm : ∀ n, m n ≠ 0 := by
    intro n hn
    have hc : ErdosSpace.inclusion (initialSum q (n + 1)) n = 1 := by
      simp [partial_apply, q, hn]
    have hlt : ‖initialSum q (n + 1)‖ < 1 := by
      rw [← hu (n + 1)]
      exact hb _ (u (n + 1)).val.property
    have he : ‖ErdosSpace.inclusion (initialSum q (n + 1))‖ = ‖initialSum q (n + 1)‖ := by
      simpa only [dist_zero_right, ErdosSpace.inclusion_zero] using
        ErdosSpace.isometry_inclusion.dist_eq (initialSum q (n + 1)) 0
    have hnorm : 1 ≤ ‖initialSum q (n + 1)‖ := by
      rw [← he]
      have h := lp.norm_apply_le_norm (p := 2) (by norm_num)
        (ErdosSpace.inclusion (initialSum q (n + 1))) n
      rw [hc, norm_one] at h
      exact h
    exact (not_lt_of_ge hnorm) hlt
  have hout : ∀ n, initialSum q n + single n (2 * q n) ∈ inclusion '' Uᶜ := by
    intro n
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (hm n)
    have hp : (1 / 2 : ℚ) ^ k = 2 * q n := by
      dsimp [q]
      rw [hk, pow_succ]
      ring
    have hf := Nat.find_min
      (exists_dyadic_append hU.isOpen (u n).val.property n ((u n).property n le_rfl))
      (show k < pick n (u n) by change k < m n; omega)
    refine ⟨append (u n).val.val n k ((u n).property n le_rfl), hf, ?_⟩
    rw [inclusion_append, hu, hp]
  obtain ⟨x, _, hlim⟩ := ErdosSpace.exists_limit_of_bounded_partial q 1
    (fun n ↦ (hu n ▸ hb (u n).val.val (u n).val.property).le)
  have hx : x ∈ inclusion '' U :=
    (isometry_inclusion.isClosedEmbedding.isClosedMap U hU.isClosed).mem_of_tendsto hlim
      (Eventually.of_forall fun n ↦ ⟨(u n).val.val, (u n).val.property, hu n⟩)
  have hshift : Tendsto (fun n ↦ initialSum q (n + 1)) atTop (𝓝 x) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hterm : Tendsto (fun n ↦ single n (q n)) atTop (𝓝 0) := by
    simpa only [partial_succ, add_sub_cancel_left, sub_self] using hshift.sub hlim
  have hlim' : Tendsto (fun n ↦ initialSum q n + single n (2 * q n)) atTop (𝓝 x) := by
    have he : ∀ n, initialSum q n + single n (2 * q n) =
        initialSum q (n + 1) + single n (q n) := by
      intro n
      rw [two_mul, ErdosSpace.single_add, partial_succ, add_assoc]
    simpa only [he, add_zero] using hshift.add hterm
  have hx' : x ∈ inclusion '' Uᶜ :=
    (isometry_inclusion.isClosedEmbedding.isClosedMap Uᶜ hU.compl.isClosed).mem_of_tendsto
      hlim' (Eventually.of_forall hout)
  obtain ⟨y, hy, hye⟩ := hx
  obtain ⟨z, hz, hze⟩ := hx'
  exact hz (isometry_inclusion.injective (hye.trans hze.symm) ▸ hy)

/-- The complete Erdős-type space is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace CompleteErdosSpace := by
  intro h
  obtain ⟨U, hU, h0, hsub⟩ := exists_isClopen_mem_of_isOpen Metric.isOpen_ball
    (Metric.mem_ball_self (by norm_num : (0 : ℝ) < 1) :
      (0 : CompleteErdosSpace) ∈ Metric.ball 0 1)
  apply not_clopen_small hU h0
  intro x hx
  have hd := hsub hx
  change dist x 0 < 1 at hd
  simpa only [← isometry_inclusion.dist_eq x 0, inclusion_zero, dist_zero_right] using hd

end TopologyByExample.CompleteErdosSpace

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.CompleteErdosBoundedClopen
section _Consolidated_016

/-!
# Bounded clopen obstructions in complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.CompleteErdosSpace
open ErdosSpace (initialSum partial_succ partial_apply single inclusion_single)

/-- A clopen neighbourhood of zero cannot be bounded. -/
theorem not_clopen_bounded_zero {U : Set CompleteErdosSpace} (hU : IsClopen U) (h0 : 0 ∈ U)
    (R : ℝ) (hb : ∀ x ∈ U, ‖inclusion x‖ ≤ R) : False := by
  classical
  let State (n : ℕ) := {x : U // ∀ k, n ≤ k → x.val.val k = 0}
  let pick (n : ℕ) (x : State n) := Nat.find
    (exists_dyadic_append hU.isOpen x.val.property n (x.property n le_rfl))
  let next (n : ℕ) (x : State n) : State (n + 1) :=
    ⟨⟨append x.val.val n (pick n x) (x.property n le_rfl), Nat.find_spec
      (exists_dyadic_append hU.isOpen x.val.property n (x.property n le_rfl))⟩, by
      intro k hk
      have hkn : k ≠ n := by omega
      change x.val.val.val k +
        Pi.single (M := fun _ : ℕ ↦ ℝ) n ((1 / 2 : ℝ) ^ pick n x) k = 0
      simp [hkn, x.property k (by omega)]⟩
  let u : (n : ℕ) → State n := Nat.rec ⟨⟨0, h0⟩, fun _ _ ↦ rfl⟩ next
  let m : ℕ → ℕ := fun n ↦ pick n (u n)
  let q : ℕ → ℚ := fun n ↦ (1 / 2 : ℚ) ^ m n
  have hu : ∀ n, inclusion (u n).val.val = initialSum q n := by
    intro n
    induction n with
    | zero => simp [u]
    | succ n ih =>
      change inclusion (append (u n).val.val n (m n) ((u n).property n le_rfl)) =
        initialSum q (n + 1)
      rw [inclusion_append, ih, partial_succ]
  obtain ⟨x, _, hlim⟩ := ErdosSpace.exists_limit_of_bounded_partial q R
    (fun n ↦ hu n ▸ hb (u n).val.val (u n).val.property)
  have hshift : Tendsto (fun n ↦ initialSum q (n + 1)) atTop (𝓝 x) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hterm : Tendsto (fun n ↦ single n (q n)) atTop (𝓝 0) := by
    simpa only [partial_succ, add_sub_cancel_left, sub_self] using hshift.sub hlim
  have hm : ∀ᶠ n in atTop, m n ≠ 0 := by
    have hn := (tendsto_order.mp hterm.norm).2 1 (by simp)
    filter_upwards [hn] with n hn
    intro he
    change ‖single n (q n)‖ < 1 at hn
    rw [ErdosSpace.norm_single] at hn
    simp [q, he] at hn
  have hout : ∀ᶠ n in atTop, initialSum q n + single n (2 * q n) ∈ inclusion '' Uᶜ := by
    filter_upwards [hm] with n hmn
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero hmn
    have hp : (1 / 2 : ℚ) ^ k = 2 * q n := by
      dsimp [q]
      rw [hk, pow_succ]
      ring
    have hf := Nat.find_min
      (exists_dyadic_append hU.isOpen (u n).val.property n ((u n).property n le_rfl))
      (show k < pick n (u n) by change k < m n; omega)
    refine ⟨append (u n).val.val n k ((u n).property n le_rfl), hf, ?_⟩
    rw [inclusion_append, hu, hp]
  have hx : x ∈ inclusion '' U :=
    (isometry_inclusion.isClosedEmbedding.isClosedMap U hU.isClosed).mem_of_tendsto hlim
      (Eventually.of_forall fun n ↦ ⟨(u n).val.val, (u n).val.property, hu n⟩)
  have hlim' : Tendsto (fun n ↦ initialSum q n + single n (2 * q n)) atTop (𝓝 x) := by
    have he : ∀ n, initialSum q n + single n (2 * q n) =
        initialSum q (n + 1) + single n (q n) := by
      intro n
      rw [two_mul, ErdosSpace.single_add, partial_succ, add_assoc]
    simpa only [he, add_zero] using hshift.add hterm
  have hx' : x ∈ inclusion '' Uᶜ :=
    (isometry_inclusion.isClosedEmbedding.isClosedMap Uᶜ hU.compl.isClosed).mem_of_tendsto
      hlim' hout
  obtain ⟨y, hy, hye⟩ := hx
  obtain ⟨z, hz, hze⟩ := hx'
  exact hz (isometry_inclusion.injective (hye.trans hze.symm) ▸ hy)

end TopologyByExample.CompleteErdosSpace

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.CompleteErdosProperties
section _Consolidated_017

/-!
# Chart properties of the dyadic Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.CompleteErdosSpace

/-- The dyadic Erdős space is not sigma-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CompleteErdosSpace := by
  intro h
  exact not_zeroDimensionalSpace SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

end TopologyByExample.CompleteErdosSpace

end

end _Consolidated_017

-- Source: TopologyByExample.Spaces.CompleteErdosTruncation
section _Consolidated_018

/-!
# Finite-coordinate approximations in complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.CompleteErdosSpace

/-- Retain the first coordinates and replace the rest by zero. -/
def truncate (n : ℕ) (x : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨∑ i ∈ Finset.range n, lp.single 2 i (x.val i), fun k ↦ by
    have he : (∑ i ∈ Finset.range n, lp.single 2 i (x.val i)) k =
        if k < n then x.val k else 0 := by
      change (∑ i ∈ Finset.range n, (lp.single 2 i (x.val i) : ℓ²(ℕ, ℝ))) k = _
      simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
      simp
    rw [he]
    split_ifs
    · exact x.property k
    · exact Or.inl rfl⟩

@[simp] theorem truncate_apply (n : ℕ) (x : CompleteErdosSpace) (k : ℕ) :
    (truncate n x).val k = if k < n then x.val k else 0 := by
  change (∑ i ∈ Finset.range n, (lp.single 2 i (x.val i) : ℓ²(ℕ, ℝ))) k = _
  simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
  simp

/-- Finite-coordinate truncation is continuous. -/
theorem continuous_truncate (n : ℕ) : Continuous (truncate n) := by
  apply Continuous.subtype_mk
  apply continuous_finsetSum
  intro i _
  exact (lp.isometry_single (p := 2) i).continuous.comp
    ((lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 i).continuous.comp continuous_subtypeVal)

/-- Truncations converge in the Hilbert metric. -/
theorem tendsto_truncate (x : CompleteErdosSpace) :
    Tendsto (fun n ↦ truncate n x) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  exact (lp.hasSum_single (p := 2) (by norm_num) x.val).tendsto_sum_nat

/-- Each allowed coordinate has norm at most one. -/
theorem norm_coordinate_le_one (x : CompleteErdosSpace) (k : ℕ) : ‖x.val k‖ ≤ 1 := by
  rcases x.property k with h | ⟨m, hm⟩
  · rw [h, norm_zero]
    norm_num
  · rw [← hm, norm_pow]
    exact pow_le_one₀ (norm_nonneg _) (by norm_num)

/-- Truncated points have a norm bound depending only on the number of coordinates. -/
theorem norm_truncate_le (n : ℕ) (x : CompleteErdosSpace) : ‖(truncate n x).val‖ ≤ n := by
  calc
    _ ≤ ∑ i ∈ Finset.range n, ‖lp.single (E := fun _ : ℕ ↦ ℝ) 2 i (x.val i)‖ :=
      norm_sum_le _ _
    _ ≤ ∑ _i ∈ Finset.range n, (1 : ℝ) := by
      apply Finset.sum_le_sum
      intro i _
      rw [lp.norm_single (by norm_num)]
      exact norm_coordinate_le_one x i
    _ = n := by simp

/-- Replace an initial coordinate segment by that of a fixed point. -/
def replacePrefix (n : ℕ) (a x : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨(truncate n a).val + x.val - (truncate n x).val, fun k ↦ by
    change (truncate n a).val k + x.val k - (truncate n x).val k ∈ dyadicValues
    by_cases hk : k < n
    · simpa [truncate_apply, hk] using a.property k
    · simpa [truncate_apply, hk] using x.property k⟩

/-- Replacing finitely many coordinates is continuous. -/
theorem continuous_replacePrefix (n : ℕ) (a : CompleteErdosSpace) :
    Continuous (replacePrefix n a) := by
  apply Continuous.subtype_mk
  exact (continuous_const.add continuous_subtypeVal).sub
    (continuous_subtypeVal.comp (continuous_truncate n))

@[simp] theorem replacePrefix_zero (n : ℕ) (a : CompleteErdosSpace) :
    replacePrefix n a 0 = truncate n a := by
  apply Subtype.ext
  apply lp.ext
  funext k
  have hz : (0 : CompleteErdosSpace).val k = 0 := rfl
  simp [replacePrefix, truncate_apply, hz]

/-- The original norm is bounded by the replaced norm and two finite-coordinate bounds. -/
theorem norm_le_replacePrefix (n : ℕ) (a x : CompleteErdosSpace) :
    ‖x.val‖ ≤ ‖(replacePrefix n a x).val‖ + ‖(truncate n a).val‖ + n := by
  calc
    ‖x.val‖ = ‖((replacePrefix n a x).val - (truncate n a).val) +
        (truncate n x).val‖ := by congr 1; dsimp [replacePrefix]; abel
    _ ≤ ‖(replacePrefix n a x).val - (truncate n a).val‖ + ‖(truncate n x).val‖ :=
      norm_add_le _ _
    _ ≤ (‖(replacePrefix n a x).val‖ + ‖(truncate n a).val‖) + n :=
      add_le_add (norm_sub_le _ _) (norm_truncate_le n x)

/-- Every nonempty clopen set in complete dyadic Erdős space is unbounded. -/
theorem not_clopen_bounded {U : Set CompleteErdosSpace} (hU : IsClopen U)
    (hne : U.Nonempty) (R : ℝ) (hb : ∀ x ∈ U, ‖inclusion x‖ ≤ R) : False := by
  obtain ⟨a, ha⟩ := hne
  obtain ⟨n, hn⟩ := ((tendsto_truncate a).eventually (hU.isOpen.mem_nhds ha)).exists
  let V : Set CompleteErdosSpace := replacePrefix n a ⁻¹' U
  have hV : IsClopen V := hU.preimage (continuous_replacePrefix n a)
  have hzero : (0 : CompleteErdosSpace) ∈ V := by simpa [V] using hn
  apply not_clopen_bounded_zero hV hzero (R + ‖(truncate n a).val‖ + n)
  intro x hx
  have hbound := hb (replacePrefix n a x) hx
  change ‖(replacePrefix n a x).val‖ ≤ R at hbound
  change ‖x.val‖ ≤ _
  exact (norm_le_replacePrefix n a x).trans (by gcongr)

/-- A nonempty clopen set contains points of arbitrarily large norm. -/
theorem exists_norm_gt_of_isClopen {U : Set CompleteErdosSpace} (hU : IsClopen U)
    (hne : U.Nonempty) (R : ℝ) : ∃ x ∈ U, R < ‖inclusion x‖ := by
  by_contra h
  push Not at h
  exact not_clopen_bounded hU hne R h

end TopologyByExample.CompleteErdosSpace

end

end _Consolidated_018

-- Source: TopologyByExample.Spaces.CompleteErdosInfinity
section _Consolidated_019

/-!
# Adjoining a point at infinity to complete dyadic Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample

/-- The normalized image of dyadic Erdős space together with the origin. -/
def CompleteErdosInfinity :=
  {z : ℓ²(ℕ, ℝ) × ℝ // z ∈ NormInfinity.extension {x | ∀ n, x n ∈ dyadicValues}}

namespace CompleteErdosInfinity

instance : MetricSpace CompleteErdosInfinity := inferInstanceAs (MetricSpace (Subtype _))


instance : CompleteSpace CompleteErdosInfinity :=
  (NormInfinity.isClosed_extension CompleteErdosSpace.isClosed_carrier).isComplete.completeSpace_coe

/-- The added point at infinity. -/
def point : CompleteErdosInfinity := ⟨0, Or.inl rfl⟩

instance : Nonempty CompleteErdosInfinity := ⟨point⟩

/-- Include a dyadic Erdős point in the extension. -/
def ofErdos (x : CompleteErdosSpace) : CompleteErdosInfinity :=
  ⟨NormInfinity.embed x.val, Or.inr ⟨x.val, x.property, rfl⟩⟩

/-- The inclusion is continuous. -/
theorem continuous_ofErdos : Continuous ofErdos :=
  (NormInfinity.continuous_embed.comp continuous_subtypeVal).subtype_mk _

/-- The inclusion is injective. -/
theorem ofErdos_injective : Function.Injective ofErdos := by
  intro x y h
  apply Subtype.ext
  exact NormInfinity.embed_injective (congrArg Subtype.val h)

/-- No original point equals the added point. -/
theorem ofErdos_ne_point (x : CompleteErdosSpace) : ofErdos x ≠ point := by
  intro h
  exact NormInfinity.embed_ne_zero x.val (congrArg Subtype.val h)

/-- Every point is either the added point or an original Erdős point. -/
theorem eq_point_or_mem_range (z : CompleteErdosInfinity) : z = point ∨ z ∈ range ofErdos := by
  rcases z.property with hz | ⟨x, hx, he⟩
  · exact Or.inl (Subtype.ext hz)
  · exact Or.inr ⟨⟨x, hx⟩, Subtype.ext he⟩

instance : SeparableSpace CompleteErdosInfinity := by
  let f : CompleteErdosSpace ⊕ Unit → CompleteErdosInfinity := Sum.elim ofErdos (fun _ ↦ point)
  have hf : Continuous f := continuous_sum_dom.mpr ⟨continuous_ofErdos, continuous_const⟩
  have hs : Function.Surjective f := by
    intro z
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · exact ⟨Sum.inr (), rfl⟩
    · exact ⟨Sum.inl x, rfl⟩
  exact hs.denseRange.separableSpace hf

instance : SecondCountableTopology CompleteErdosInfinity := inferInstance

/-- Distance to infinity decreases as the original norm increases. -/
theorem dist_ofErdos_point (x : CompleteErdosSpace) :
    dist (ofErdos x) point = (1 + ‖x.val‖)⁻¹ := by
  change dist (NormInfinity.embed x.val) 0 = _
  rw [dist_zero_right, NormInfinity.norm_embed]
  rfl

/-- A clopen set omitting infinity must be empty. -/
theorem eq_empty_of_isClopen_of_notMem {U : Set CompleteErdosInfinity} (hU : IsClopen U)
    (hp : point ∉ U) : U = ∅ := by
  apply eq_empty_of_forall_notMem
  intro z hz
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU.compl.isOpen point hp
  obtain hzp | ⟨a, rfl⟩ := eq_point_or_mem_range z
  · exact hp (hzp ▸ hz)
  · let V := ofErdos ⁻¹' U
    have hV : IsClopen V := hU.preimage continuous_ofErdos
    apply CompleteErdosSpace.not_clopen_bounded hV ⟨a, hz⟩ r⁻¹
    intro x hx
    have hd : r ≤ dist (ofErdos x) point := by
      by_contra h
      exact hball (lt_of_not_ge h) hx
    rw [dist_ofErdos_point] at hd
    have hi := (inv_le_inv₀ (NormInfinity.height_pos x.val) hr).mpr hd
    have hb : 1 + ‖x.val‖ ≤ r⁻¹ := by simpa [NormInfinity.height] using hi
    change ‖x.val‖ ≤ r⁻¹
    linarith

instance : PreconnectedSpace CompleteErdosInfinity := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases hp : point ∈ U
  · right
    have he := eq_empty_of_isClopen_of_notMem hU.compl (by simpa using hp)
    apply Set.eq_univ_of_forall
    intro x
    by_contra hx
    have hc : x ∈ Uᶜ := hx
    rw [he] at hc
    exact hc
  · exact Or.inl (eq_empty_of_isClopen_of_notMem hU hp)

/-- A point other than infinity has nonzero height. -/
theorem snd_ne_zero {z : CompleteErdosInfinity} (hz : z ≠ point) : z.val.2 ≠ 0 := by
  obtain h | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · exact (hz h).elim
  · exact ne_of_gt (NormInfinity.height_pos x.val)

/-- Recover an Erdős point from the punctured extension. -/
def punctureRecover (z : {z : CompleteErdosInfinity // z ≠ point}) : CompleteErdosSpace :=
  ⟨NormInfinity.recover z.val.val, by
    obtain h | ⟨x, hx⟩ := eq_point_or_mem_range z.val
    · exact (z.property h).elim
    · rw [← hx]
      change ∀ n, NormInfinity.recover (NormInfinity.embed x.val) n ∈ dyadicValues
      rw [NormInfinity.recover_embed]
      exact x.property⟩

/-- Recovery inverts inclusion on the punctured extension. -/
theorem ofErdos_punctureRecover (z : {z : CompleteErdosInfinity // z ≠ point}) :
    ofErdos (punctureRecover z) = z.val := by
  apply Subtype.ext
  exact NormInfinity.embed_recover (snd_ne_zero z.property)
    (NormInfinity.norm_eq_of_mem_extension z.val.property)

/-- Recovery is continuous on the punctured extension. -/
theorem continuous_punctureRecover : Continuous punctureRecover := by
  apply Continuous.subtype_mk
  apply continuous_iff_continuousAt.mpr
  intro z
  exact ((NormInfinity.continuousAt_recover (snd_ne_zero z.property)).comp
    continuous_subtypeVal.continuousAt).comp continuous_subtypeVal.continuousAt

/-- Recovery is injective on the punctured extension. -/
theorem punctureRecover_injective : Function.Injective punctureRecover := by
  intro x y h
  apply Subtype.ext
  exact (ofErdos_punctureRecover x).symm.trans
    ((congrArg ofErdos h).trans (ofErdos_punctureRecover y))

/-- Removing infinity leaves a totally disconnected space. -/
theorem isTotallyDisconnected_compl_point :
    IsTotallyDisconnected ({point}ᶜ : Set CompleteErdosInfinity) := by
  apply totallyDisconnectedSpace_subtype_iff.mp
  constructor
  exact isTotallyDisconnected_of_image continuous_punctureRecover.continuousOn
    punctureRecover_injective (isTotallyDisconnected_of_totallyDisconnectedSpace _)

instance : HasDispersionPoint CompleteErdosInfinity where
  exists_point := ⟨point, isTotallyDisconnected_compl_point⟩

/-- The extension has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum CompleteErdosInfinity := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have h := Cardinal.mk_le_of_injective ofErdos_injective
  rw [show Cardinal.mk CompleteErdosSpace = Cardinal.continuum from
    CompleteErdosSpace.cardinalityContinuum] at h
  exact h

end CompleteErdosInfinity
end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Spaces.CompleteErdosInfinityProperties
section _Consolidated_020

/-!
# Compactness and symmetry properties of the complete Erdős dispersion-point space

This file was written by Codex (OpenAI's AI model) and Antigravity (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
open scoped lp ENNReal
namespace TopologyByExample.CompleteErdosInfinity

/-- Every original point is recovered from a point of the punctured extension. -/
theorem punctureRecover_surjective : Function.Surjective punctureRecover := by
  intro x
  refine ⟨⟨ofErdos x, ofErdos_ne_point x⟩, ?_⟩
  apply Subtype.ext
  exact NormInfinity.recover_embed x.val

/-- Sigma-compactness would pass to the punctured space and then to Erdős space. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace CompleteErdosInfinity := by
  intro h
  let := h
  let D (n : ℕ) : Set CompleteErdosInfinity := {z | (1 / (n + 1 : ℝ)) ≤ dist z point}
  have hc (n : ℕ) : IsClosed (D n) :=
    isClosed_le continuous_const (continuous_id.dist continuous_const)
  have he : ({point}ᶜ : Set CompleteErdosInfinity) = ⋃ n, D n := by
    ext z
    constructor
    · intro hz
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hz)
      exact mem_iUnion.mpr ⟨n, hn.le⟩
    · intro hz
      obtain ⟨n, hn⟩ := mem_iUnion.mp hz
      intro heq
      have hp : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
      change 1 / (n + 1 : ℝ) ≤ dist z point at hn
      rw [show z = point from heq, dist_self] at hn
      exact (not_lt_of_ge hn) hp
  have hsc : IsSigmaCompact ({point}ᶜ : Set CompleteErdosInfinity) := by
    rw [he]
    exact isSigmaCompact_iUnion D fun n ↦
      isSigmaCompact_univ.of_isClosed_subset (hc n) (subset_univ _)
  let : SigmaCompactSpace {z : CompleteErdosInfinity // z ≠ point} :=
    isSigmaCompact_iff_sigmaCompactSpace.mp hsc
  exact CompleteErdosSpace.not_sigmaCompactSpace
    (sigmaCompactSpace_of_surjective continuous_punctureRecover punctureRecover_surjective)

private noncomputable def permAmb (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) : ℓ²(ℕ, ℝ) :=
  ⟨fun n ↦ x (σ n), by
    have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
    change Memℓp (fun n ↦ x (σ n)) 2
    rw [memℓp_gen_iff hp]
    exact (σ.summable_iff (f := fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)).mpr
      ((memℓp_gen_iff hp).mp x.property)⟩

private theorem permAmb_apply (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) (n : ℕ) :
    permAmb σ x n = x (σ n) := rfl

private theorem norm_permAmb (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    ‖permAmb σ x‖ = ‖x‖ := by
  have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
  rw [lp.norm_eq_tsum_rpow hp (permAmb σ x), lp.norm_eq_tsum_rpow hp x]
  congr 1
  exact σ.tsum_eq (fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)

private theorem isometry_permAmb (σ : Equiv.Perm ℕ) : Isometry (permAmb σ) := by
  rw [isometry_iff_dist_eq]
  intro x y
  rw [dist_eq_norm, dist_eq_norm]
  have hsub : permAmb σ x - permAmb σ y = permAmb σ (x - y) := by
    apply lp.ext
    funext n
    rfl
  rw [hsub, norm_permAmb]

private theorem permAmb_smul (σ : Equiv.Perm ℕ) (c : ℝ) (x : ℓ²(ℕ, ℝ)) :
    permAmb σ (c • x) = c • permAmb σ x := by
  apply lp.ext
  funext n
  rfl

private theorem permAmb_comp (σ τ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    permAmb σ (permAmb τ x) = permAmb (σ.trans τ) x := by
  apply lp.ext
  funext n
  rfl

private theorem permAmb_symm_left (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    permAmb σ.symm (permAmb σ x) = x := by
  apply lp.ext
  funext n
  exact congrArg x (σ.apply_symm_apply n)

private theorem permAmb_symm_right (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    permAmb σ (permAmb σ.symm x) = x := by
  apply lp.ext
  funext n
  exact congrArg x (σ.symm_apply_apply n)

private noncomputable def permHomeo (σ : Equiv.Perm ℕ) :
    CompleteErdosInfinity ≃ₜ CompleteErdosInfinity :=
  let F (τ : Equiv.Perm ℕ) : ℓ²(ℕ, ℝ) × ℝ → ℓ²(ℕ, ℝ) × ℝ := fun z ↦ (permAmb τ z.1, z.2)
  have hF_mem (τ : Equiv.Perm ℕ) (z : CompleteErdosInfinity) :
      F τ z.val ∈ NormInfinity.extension {x | ∀ n, x n ∈ dyadicValues} := by
    rcases z.property with hz0 | ⟨x, hx, hxz⟩
    · left
      rw [hz0]
      refine Prod.ext ?_ rfl
      apply lp.ext
      funext n
      rfl
    · right
      refine ⟨permAmb τ x, fun n ↦ hx (τ n), ?_⟩
      rw [← hxz]
      have hh : NormInfinity.height (permAmb τ x) = NormInfinity.height x := by
        simp [NormInfinity.height, norm_permAmb]
      apply Prod.ext
      · change NormInfinity.height (permAmb τ x) ^ 2 • permAmb τ x =
          permAmb τ (NormInfinity.height x ^ 2 • x)
        rw [hh, permAmb_smul]
      · exact hh
  { toFun := fun z ↦ ⟨F σ z.val, hF_mem σ z⟩
    invFun := fun z ↦ ⟨F σ.symm z.val, hF_mem σ.symm z⟩
    left_inv := fun z ↦ Subtype.ext (Prod.ext (permAmb_symm_left σ z.val.1) rfl)
    right_inv := fun z ↦ Subtype.ext (Prod.ext (permAmb_symm_right σ z.val.1) rfl)
    continuous_toFun :=
      ((((isometry_permAmb σ).continuous.comp continuous_fst).prodMk continuous_snd).comp
        continuous_subtypeVal).subtype_mk _
    continuous_invFun :=
      ((((isometry_permAmb σ.symm).continuous.comp continuous_fst).prodMk continuous_snd).comp
        continuous_subtypeVal).subtype_mk _ }

private noncomputable def basisPoint (k : ℕ) : CompleteErdosSpace :=
  ⟨lp.single 2 k 1, fun n ↦ by
    rw [lp.coeFn_single]
    by_cases hn : n = k
    · subst hn
      simp only [Pi.single_eq_same]
      exact Or.inr ⟨0, by norm_num⟩
    · simp only [Pi.single_eq_of_ne hn]
      exact Or.inl rfl⟩

private theorem permHomeo_basis_coord (σ : Equiv.Perm ℕ) (k n : ℕ) :
    (permHomeo σ (ofErdos (basisPoint k))).val.1 n =
      if σ n = k then NormInfinity.height (basisPoint k).val ^ 2 else 0 := by
  change (permAmb σ (NormInfinity.height (basisPoint k).val ^ 2 • (basisPoint k).val)) n = _
  rw [permAmb_apply]
  change NormInfinity.height (basisPoint k).val ^ 2 *
      (lp.single (E := fun _ : ℕ ↦ ℝ) 2 k 1) (σ n) = _
  rw [lp.coeFn_single]
  by_cases h : σ n = k
  · simp [h]
  · simp [h]

private theorem permHomeo_injective : Function.Injective permHomeo := by
  intro σ τ h
  ext n
  have hpt := congrArg (fun e : CompleteErdosInfinity ≃ₜ CompleteErdosInfinity ↦
    (e (ofErdos (basisPoint (τ n)))).val.1 n) h
  rw [permHomeo_basis_coord, permHomeo_basis_coord] at hpt
  simp only [↓reduceIte] at hpt
  by_contra hne
  simp only [hne, ↓reduceIte] at hpt
  exact (sq_pos_of_pos (NormInfinity.height_pos (basisPoint (τ n)).val)).ne' hpt.symm

private def boolPairSwapFun (f : ℕ → Bool) (n : ℕ) : ℕ :=
  if f (n / 2) then if n % 2 = 0 then n + 1 else n - 1 else n

private theorem boolPairSwapFun_involutive (f : ℕ → Bool) :
    Function.Involutive (boolPairSwapFun f) := by
  intro n
  unfold boolPairSwapFun
  by_cases hf : f (n / 2) = true
  · simp only [hf, ↓reduceIte]
    by_cases he : n % 2 = 0
    · have hdiv : (n + 1) / 2 = n / 2 := by omega
      have hmod : (n + 1) % 2 ≠ 0 := by omega
      simp [he, hdiv, hf, hmod]
    · have hdiv : (n - 1) / 2 = n / 2 := by omega
      have hmod : (n - 1) % 2 = 0 := by omega
      simp [he, hdiv, hf, hmod]
      omega
  · simp [hf]

private def boolPairSwap (f : ℕ → Bool) : Equiv.Perm ℕ :=
  (boolPairSwapFun_involutive f).toPerm (boolPairSwapFun f)

private theorem boolPairSwap_injective : Function.Injective boolPairSwap := by
  intro f g h
  funext k
  have hk := congrArg (fun σ : Equiv.Perm ℕ ↦ σ (2 * k)) h
  change boolPairSwapFun f (2 * k) = boolPairSwapFun g (2 * k) at hk
  unfold boolPairSwapFun at hk
  have hdiv : (2 * k) / 2 = k := by omega
  have hmod : (2 * k) % 2 = 0 := by omega
  simp only [hdiv, hmod, ↓reduceIte] at hk
  cases hfk : f k <;> cases hgk : g k <;> simp [hfk, hgk] at hk ⊢

/-- The complete Erdős dispersion-point space has uncountably many autohomeomorphisms. -/
theorem not_countableHomeomorphismGroup :
    ¬ CountableHomeomorphismGroup CompleteErdosInfinity := by
  intro h
  have : Countable (CompleteErdosInfinity ≃ₜ CompleteErdosInfinity) := h.out
  have : Countable (ℕ → Bool) :=
    Function.Injective.countable (permHomeo_injective.comp boolPairSwap_injective)
  have hcard : Cardinal.mk (ℕ → Bool) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat] at hcard
  simp only [Cardinal.lift_id] at hcard
  exact not_le_of_gt (Cardinal.cantor Cardinal.aleph0) hcard

/-- The complete Erdős dispersion-point space has a non-abelian homeomorphism group. -/
theorem not_abelianHomeomorphismGroup :
    ¬ AbelianHomeomorphismGroup CompleteErdosInfinity := by
  intro h
  have hcomm := h.out (permHomeo (Equiv.swap 0 1)) (permHomeo (Equiv.swap 1 2))
  have hpt := congrArg (fun e : CompleteErdosInfinity ≃ₜ CompleteErdosInfinity ↦
    (e (ofErdos (basisPoint 0))).val.1 2) hcomm
  have hcomp (σ τ : Equiv.Perm ℕ) (z : CompleteErdosInfinity) :
      ((permHomeo σ).trans (permHomeo τ) z).val.1 =
        (permHomeo (τ.trans σ) z).val.1 := by
    change permAmb τ (permAmb σ z.val.1) = permAmb (τ.trans σ) z.val.1
    exact permAmb_comp τ σ z.val.1
  rw [hcomp, hcomp] at hpt
  rw [permHomeo_basis_coord, permHomeo_basis_coord] at hpt
  have h1 : ((Equiv.swap (1 : ℕ) 2).trans (Equiv.swap 0 1)) 2 = 0 := by decide
  have h2 : ((Equiv.swap (0 : ℕ) 1).trans (Equiv.swap 1 2)) 2 ≠ 0 := by decide
  simp only [h1, h2, ↓reduceIte] at hpt
  exact (sq_pos_of_pos (NormInfinity.height_pos (basisPoint 0).val)).ne' hpt

end TopologyByExample.CompleteErdosInfinity

end

end _Consolidated_020

-- Source: TopologyByExample.Spaces.CollapsedErdosInfinity
section _Consolidated_021

/-!
# A perfectly normal nonmetrizable dispersion-point space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample
namespace CollapsedErdosInfinity

/-- A suitable set exists by noncompactness and the Lindelöf property. -/
theorem exists_collapsedSet :
    ∃ A : Set CompleteErdosInfinity, CompleteErdosInfinity.point ∈ A ∧
      A.Countable ∧ A.Infinite ∧ IsClosed A ∧ IsDiscrete A := by
  apply exists_countable_infinite_closed_discrete_containing
  intro h
  let := h
  exact CompleteErdosInfinity.not_sigmaCompactSpace inferInstance

/-- A chosen countably infinite closed discrete set containing the dispersion point. -/
def collapsedSet : Set CompleteErdosInfinity := exists_collapsedSet.choose

/-- The chosen set has the properties used in the collapse construction. -/
theorem collapsedSet_spec : CompleteErdosInfinity.point ∈ collapsedSet ∧
    collapsedSet.Countable ∧ collapsedSet.Infinite ∧ IsClosed collapsedSet ∧
    IsDiscrete collapsedSet := exists_collapsedSet.choose_spec

/-- The collapsed set has empty interior. -/
theorem interior_collapsedSet : interior collapsedSet = ∅ := by
  let : Nontrivial CompleteErdosInfinity :=
    ⟨⟨CompleteErdosInfinity.ofErdos 0, CompleteErdosInfinity.point,
      CompleteErdosInfinity.ofErdos_ne_point 0⟩⟩
  let : ConnectedSpace CompleteErdosInfinity := ⟨inferInstance⟩
  exact interior_eq_empty_of_isDiscrete collapsedSet_spec.2.2.2.2

end CollapsedErdosInfinity

/-- The complete Erdős dispersion space with a countable closed discrete set collapsed. -/
abbrev CollapsedErdosInfinity := Collapse CollapsedErdosInfinity.collapsedSet

namespace CollapsedErdosInfinity

instance : T1Space CollapsedErdosInfinity := Collapse.t1Space collapsedSet_spec.2.2.2.1
instance : PerfectlyNormalSpace CollapsedErdosInfinity :=
  Collapse.perfectlyNormalSpace collapsedSet_spec.2.2.2.1
instance : ParacompactSpace CollapsedErdosInfinity :=
  Collapse.paracompactSpace collapsedSet_spec.2.2.2.1
instance : ConnectedSpace CollapsedErdosInfinity := by
  let : ConnectedSpace CompleteErdosInfinity := ⟨inferInstance⟩
  exact Collapse.surjective_mk.connectedSpace Collapse.continuous_mk

instance : SeparableSpace CollapsedErdosInfinity :=
  Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk

instance : BaireSpace CollapsedErdosInfinity :=
  Collapse.baireSpace collapsedSet_spec.2.2.2.1 interior_collapsedSet

instance : HasDispersionPoint CollapsedErdosInfinity where
  exists_point := ⟨Collapse.mk collapsedSet CompleteErdosInfinity.point,
    Collapse.isTotallyDisconnected_compl_collapsed collapsedSet_spec.2.2.2.1
      collapsedSet_spec.1 CompleteErdosInfinity.isTotallyDisconnected_compl_point⟩

/-- The collapsed point has no countable neighbourhood basis. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology CollapsedErdosInfinity := by
  apply Collapse.not_firstCountableTopology collapsedSet_spec.2.2.2.1
    (Set.Subset.refl collapsedSet) collapsedSet_spec.2.2.1
    collapsedSet_spec.2.2.2.1 collapsedSet_spec.2.2.2.2
  rw [interior_collapsedSet]
  exact Set.disjoint_empty _

/-- The collapse is not metrizable. -/
theorem not_metrizableSpace : ¬ MetrizableSpace CollapsedErdosInfinity := by
  intro h
  let := h
  exact not_firstCountableTopology inferInstance

/-- The collapsed space has more than one point. -/
theorem nontrivial : Nontrivial CollapsedErdosInfinity := by
  rcases subsingleton_or_nontrivial CollapsedErdosInfinity with h | h
  · exact False.elim (not_firstCountableTopology inferInstance)
  · exact h

/-- Sigma-compactness of the quotient would imply sigma-compactness before collapsing. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace CollapsedErdosInfinity := by
  intro h
  let := h
  let p := Collapse.mk collapsedSet CompleteErdosInfinity.point
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp
    (isClosed_singleton (x := p)).isGδ
  have hp : IsSigmaCompact ({p}ᶜ : Set CollapsedErdosInfinity) := by
    rw [he, compl_iInter]
    exact isSigmaCompact_iUnion _ fun n =>
      isSigmaCompact_univ.of_isClosed_subset (ho n).isClosed_compl (subset_univ _)
  have hemb := (Collapse.isOpenEmbedding_compl collapsedSet_spec.2.2.2.1).isEmbedding
  have hpun : IsSigmaCompact (Set.univ : Set ↥(collapsedSetᶜ)) := by
    apply hemb.isSigmaCompact_iff.mpr
    simpa only [Set.image_univ, Collapse.range_compl collapsedSet_spec.1] using hp
  have hcomp : IsSigmaCompact (collapsedSetᶜ : Set CompleteErdosInfinity) :=
    isSigmaCompact_iff_isSigmaCompact_univ.mpr hpun
  have hset : IsSigmaCompact collapsedSet := by
    rw [← Set.biUnion_of_singleton collapsedSet]
    exact isSigmaCompact_biUnion collapsedSet_spec.2.1 fun _ _ =>
      isCompact_singleton.isSigmaCompact
  have hall := isSigmaCompact_iUnion (fun b : Bool => cond b collapsedSet collapsedSetᶜ)
    (fun b => by cases b <;> simpa using (show _ from by assumption))
  have hwhole : IsSigmaCompact (Set.univ : Set CompleteErdosInfinity) := by
    simpa only [← Set.union_eq_iUnion, Set.union_compl_self] using hall
  exact CompleteErdosInfinity.not_sigmaCompactSpace (isSigmaCompact_univ_iff.mp hwhole)

/-- Collapsing countably many points leaves the cardinality equal to the continuum. -/
theorem cardinalityContinuum : CardinalityContinuum CollapsedErdosInfinity := by
  have hc : Cardinal.mk CompleteErdosInfinity = Cardinal.continuum :=
    CompleteErdosInfinity.cardinalityContinuum
  apply le_antisymm
  · exact hc ▸ Cardinal.mk_le_of_surjective (Collapse.surjective_mk (A := collapsedSet))
  · let : Infinite CompleteErdosInfinity := Cardinal.infinite_iff.mpr
      (hc ▸ Cardinal.aleph0_lt_continuum.le)
    have hsmall : Cardinal.mk collapsedSet < Cardinal.mk CompleteErdosInfinity := by
      rw [hc]
      exact (Cardinal.le_aleph0_iff_set_countable.mpr collapsedSet_spec.2.1).trans_lt
        Cardinal.aleph0_lt_continuum
    have he := Cardinal.mk_compl_of_infinite collapsedSet hsmall
    have hi := Cardinal.mk_le_of_injective
      (Collapse.isOpenEmbedding_compl collapsedSet_spec.2.2.2.1).injective
    rwa [he, hc] at hi

end CollapsedErdosInfinity
end TopologyByExample

end
end

end _Consolidated_021

-- Source: TopologyByExample.Spaces.CompleteErdosSpaceSwaps
section _Consolidated_022

/-!
# Conditional coordinate swaps of complete dyadic Erdős space

Every nonzero permitted coordinate value is isolated among the permitted values. So for two
coordinates `i ≠ j` and two nonzero values `a`, `b`, the set of points carrying `a` and `b` in
the coordinates `i` and `j`, in either order, is clopen. Exchanging the two coordinates on this
set and doing nothing elsewhere is a norm-preserving involutive homeomorphism, which moves each
point by at most `2 |a - b|`.

We also record that the coordinates of a compact family of points are uniformly small far out.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped lp ENNReal

namespace TopologyByExample.CompleteErdosSpace

/-- Permute the coordinates of a square-summable sequence. -/
def permuteAmbient (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) : ℓ²(ℕ, ℝ) :=
  ⟨fun n ↦ x (σ n), by
    have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
    change Memℓp (fun n ↦ x (σ n)) 2
    rw [memℓp_gen_iff hp]
    exact (σ.summable_iff (f := fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)).mpr
      ((memℓp_gen_iff hp).mp x.property)⟩

/-- Coordinates of a permuted sequence. -/
@[simp] theorem permuteAmbient_apply (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) (n : ℕ) :
    permuteAmbient σ x n = x (σ n) := rfl

/-- Permuting coordinates preserves the norm. -/
theorem norm_permuteAmbient (σ : Equiv.Perm ℕ) (x : ℓ²(ℕ, ℝ)) :
    ‖permuteAmbient σ x‖ = ‖x‖ := by
  have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
  rw [lp.norm_eq_tsum_rpow hp (permuteAmbient σ x), lp.norm_eq_tsum_rpow hp x]
  congr 1
  exact σ.tsum_eq (fun n ↦ ‖x n‖ ^ (2 : ℝ≥0∞).toReal)

/-- Permuting coordinates is an isometry. -/
theorem isometry_permuteAmbient (σ : Equiv.Perm ℕ) : Isometry (permuteAmbient σ) := by
  rw [isometry_iff_dist_eq]
  intro x y
  rw [dist_eq_norm, dist_eq_norm]
  have hsub : permuteAmbient σ x - permuteAmbient σ y = permuteAmbient σ (x - y) := by
    apply lp.ext
    funext n
    rfl
  rw [hsub, norm_permuteAmbient]

/-- Each coordinate is continuous on complete dyadic Erdős space. -/
theorem continuous_coordinate (n : ℕ) :
    Continuous fun x : CompleteErdosSpace ↦ x.val n :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous.comp continuous_subtypeVal

/-- Permute the coordinates of a point of complete dyadic Erdős space. -/
def permute (σ : Equiv.Perm ℕ) (x : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨permuteAmbient σ x.val, fun n ↦ x.property (σ n)⟩

/-- Coordinates of a permuted point. -/
@[simp] theorem permute_apply (σ : Equiv.Perm ℕ) (x : CompleteErdosSpace) (n : ℕ) :
    (permute σ x).val n = x.val (σ n) := rfl

/-- Permuting coordinates is continuous. -/
theorem continuous_permute (σ : Equiv.Perm ℕ) : Continuous (permute σ) :=
  ((isometry_permuteAmbient σ).continuous.comp continuous_subtypeVal).subtype_mk _

/-- A nonzero permitted value is the only permitted value within half of itself. -/
theorem eq_of_mem_dyadicValues_of_abs_sub_lt {t : ℝ} (ht : t ∈ dyadicValues) (m : ℕ)
    (h : |t - (1 / 2 : ℝ) ^ m| < (1 / 2 : ℝ) ^ m / 2) : t = (1 / 2 : ℝ) ^ m := by
  have hm : (0 : ℝ) < (1 / 2) ^ m := by positivity
  rcases ht with rfl | ⟨n, rfl⟩
  · rw [zero_sub, abs_neg, abs_of_pos hm] at h
    linarith
  · rcases lt_trichotomy n m with hnm | rfl | hnm
    · exfalso
      have hle : (1 / 2 : ℝ) ^ m * 2 ≤ (1 / 2) ^ n := by
        have : (1 / 2 : ℝ) ^ m = (1 / 2) ^ (m - (n + 1)) * (1 / 2) ^ (n + 1) := by
          rw [← pow_add]; congr 1; omega
        rw [this, pow_succ]
        have h1 : (1 / 2 : ℝ) ^ (m - (n + 1)) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
        have h2 : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
        nlinarith
      rw [abs_of_nonneg (by linarith)] at h
      linarith
    · rfl
    · exfalso
      have hle : (1 / 2 : ℝ) ^ n * 2 ≤ (1 / 2) ^ m := by
        have : (1 / 2 : ℝ) ^ n = (1 / 2) ^ (n - (m + 1)) * (1 / 2) ^ (m + 1) := by
          rw [← pow_add]; congr 1; omega
        rw [this, pow_succ]
        have h1 : (1 / 2 : ℝ) ^ (n - (m + 1)) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
        have h2 : (0 : ℝ) ≤ (1 / 2) ^ m := by positivity
        nlinarith
      have hn : (0 : ℝ) < (1 / 2) ^ n := by positivity
      rw [abs_of_neg (by linarith)] at h
      linarith

/-- Points with a prescribed nonzero value in a given coordinate form a clopen set. -/
theorem isClopen_coordinate_eq (i m : ℕ) :
    IsClopen {x : CompleteErdosSpace | x.val i = (1 / 2 : ℝ) ^ m} := by
  refine ⟨isClosed_eq (continuous_coordinate i) continuous_const, ?_⟩
  have he : {x : CompleteErdosSpace | x.val i = (1 / 2 : ℝ) ^ m} =
      {x | |x.val i - (1 / 2 : ℝ) ^ m| < (1 / 2 : ℝ) ^ m / 2} := by
    ext x
    constructor
    · intro hx
      change x.val i = _ at hx
      change |x.val i - _| < _
      rw [hx, sub_self, abs_zero]
      positivity
    · exact fun hx ↦ eq_of_mem_dyadicValues_of_abs_sub_lt (x.property i) m hx
  rw [he]
  exact isOpen_lt (continuous_abs.comp ((continuous_coordinate i).sub continuous_const))
    continuous_const

/-- The points carrying the values `a` and `b` in the coordinates `i` and `j`, in either
order. -/
def swapGuard (i j : ℕ) (a b : ℝ) : Set CompleteErdosSpace :=
  {x | (x.val i = a ∧ x.val j = b) ∨ (x.val i = b ∧ x.val j = a)}

/-- For nonzero permitted values the guard set is clopen. -/
theorem isClopen_swapGuard (i j m n : ℕ) :
    IsClopen (swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) :=
  ((isClopen_coordinate_eq i m).inter (isClopen_coordinate_eq j n)).union
    ((isClopen_coordinate_eq i n).inter (isClopen_coordinate_eq j m))

/-- Exchanging the coordinates `i` and `j` maps the guard set into itself. -/
theorem permute_mem_swapGuard {i j : ℕ} {a b : ℝ} {x : CompleteErdosSpace}
    (hx : x ∈ swapGuard i j a b) : permute (Equiv.swap i j) x ∈ swapGuard i j a b := by
  simp only [swapGuard, mem_ofPred_eq, permute_apply, Equiv.swap_apply_left,
    Equiv.swap_apply_right] at hx ⊢
  tauto

/-- Exchanging two coordinates twice gives back the original point. -/
theorem permute_swap_involutive (i j : ℕ) : Function.Involutive (permute (Equiv.swap i j)) := by
  intro x
  apply Subtype.ext
  apply lp.ext
  funext k
  simp

open Classical in
/-- Exchange the coordinates `i` and `j` on the part of the guard set inside a frame `F`, and fix
every other point. -/
def frameSwapFun (F : Set CompleteErdosSpace) (i j : ℕ) (a b : ℝ) (x : CompleteErdosSpace) :
    CompleteErdosSpace :=
  if x ∈ swapGuard i j a b ∩ F then permute (Equiv.swap i j) x else x

/-- On the framed guard set the two coordinates are exchanged. -/
theorem frameSwapFun_of_mem {F : Set CompleteErdosSpace} {i j : ℕ} {a b : ℝ}
    {x : CompleteErdosSpace} (hx : x ∈ swapGuard i j a b ∩ F) :
    frameSwapFun F i j a b x = permute (Equiv.swap i j) x := by
  simp [frameSwapFun, hx]

/-- Off the framed guard set every point is fixed. -/
theorem frameSwapFun_of_notMem {F : Set CompleteErdosSpace} {i j : ℕ} {a b : ℝ}
    {x : CompleteErdosSpace} (hx : x ∉ swapGuard i j a b ∩ F) : frameSwapFun F i j a b x = x := by
  simp [frameSwapFun, hx]

/-- A framed swap is an involution when the frame is invariant under the exchange. -/
theorem frameSwapFun_involutive {F : Set CompleteErdosSpace} {i j : ℕ} (a b : ℝ)
    (hinv : ∀ x ∈ F, permute (Equiv.swap i j) x ∈ F) :
    Function.Involutive (frameSwapFun F i j a b) := by
  intro x
  by_cases hx : x ∈ swapGuard i j a b ∩ F
  · rw [frameSwapFun_of_mem hx, frameSwapFun_of_mem ⟨permute_mem_swapGuard hx.1, hinv x hx.2⟩,
      permute_swap_involutive]
  · rw [frameSwapFun_of_notMem hx, frameSwapFun_of_notMem hx]

/-- A framed swap with a clopen frame is continuous. -/
theorem continuous_frameSwapFun {F : Set CompleteErdosSpace} (hF : IsClopen F) (i j m n : ℕ) :
    Continuous (frameSwapFun F i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) := by
  classical
  apply Continuous.if _ (continuous_permute _) continuous_id
  intro x hx
  change x ∈ frontier (swapGuard i j _ _ ∩ F) at hx
  rw [((isClopen_swapGuard i j m n).inter hF).frontier_eq] at hx
  exact hx.elim

/-- The conditional exchange of the coordinates `i` and `j`, performed exactly on the points of
a clopen invariant frame `F` carrying the values `(1 / 2) ^ m` and `(1 / 2) ^ n` there in either
order. -/
def frameSwap (i j m n : ℕ) (F : Set CompleteErdosSpace) (hF : IsClopen F)
    (hinv : ∀ x ∈ F, permute (Equiv.swap i j) x ∈ F) :
    CompleteErdosSpace ≃ₜ CompleteErdosSpace where
  toFun := frameSwapFun F i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)
  invFun := frameSwapFun F i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)
  left_inv := frameSwapFun_involutive _ _ hinv
  right_inv := frameSwapFun_involutive _ _ hinv
  continuous_toFun := continuous_frameSwapFun hF i j m n
  continuous_invFun := continuous_frameSwapFun hF i j m n

section frameSwap

variable {i j m n : ℕ} {F : Set CompleteErdosSpace} {hF : IsClopen F}
  {hinv : ∀ x ∈ F, permute (Equiv.swap i j) x ∈ F}

/-- The framed swap preserves the norm. -/
theorem norm_frameSwap (x : CompleteErdosSpace) :
    ‖(frameSwap i j m n F hF hinv x).val‖ = ‖x.val‖ := by
  change ‖(frameSwapFun F i j _ _ x).val‖ = _
  by_cases hx : x ∈ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n) ∩ F
  · rw [frameSwapFun_of_mem hx]
    exact norm_permuteAmbient _ _
  · rw [frameSwapFun_of_notMem hx]

/-- A point outside the guard set is fixed by the framed swap. -/
theorem frameSwap_of_notMem {x : CompleteErdosSpace}
    (hx : x ∉ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) :
    frameSwap i j m n F hF hinv x = x :=
  frameSwapFun_of_notMem fun h ↦ hx h.1

/-- A point outside the frame is fixed by the framed swap. -/
theorem frameSwap_of_notMem_frame {x : CompleteErdosSpace} (hx : x ∉ F) :
    frameSwap i j m n F hF hinv x = x :=
  frameSwapFun_of_notMem fun h ↦ hx h.2

/-- On the framed guard set the two coordinates are exchanged. -/
theorem frameSwap_apply_of_mem {x : CompleteErdosSpace}
    (hx : x ∈ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) (hxF : x ∈ F) (k : ℕ) :
    (frameSwap i j m n F hF hinv x).val k = x.val (Equiv.swap i j k) := by
  change (frameSwapFun F i j _ _ x).val k = _
  rw [frameSwapFun_of_mem ⟨hx, hxF⟩, permute_apply]

end frameSwap

/-- The conditional exchange of the coordinates `i` and `j`, performed exactly on the points
carrying the values `(1 / 2) ^ m` and `(1 / 2) ^ n` there in either order. -/
def condSwap (i j m n : ℕ) : CompleteErdosSpace ≃ₜ CompleteErdosSpace :=
  frameSwap i j m n univ isClopen_univ fun _ _ ↦ trivial

/-- The conditional exchange preserves the norm. -/
theorem norm_condSwap (i j m n : ℕ) (x : CompleteErdosSpace) :
    ‖(condSwap i j m n x).val‖ = ‖x.val‖ :=
  norm_frameSwap x

/-- A point outside the guard set is fixed. -/
theorem condSwap_of_notMem {i j m n : ℕ} {x : CompleteErdosSpace}
    (hx : x ∉ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) : condSwap i j m n x = x :=
  frameSwap_of_notMem hx

/-- On the guard set the two coordinates are exchanged. -/
theorem condSwap_apply_of_mem {i j m n : ℕ} {x : CompleteErdosSpace}
    (hx : x ∈ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) (k : ℕ) :
    (condSwap i j m n x).val k = x.val (Equiv.swap i j k) :=
  frameSwap_apply_of_mem hx (mem_univ x) k

/-- Exchanging two coordinates moves a point by at most twice their difference. -/
theorem dist_permute_swap_le (i j : ℕ) (x : CompleteErdosSpace) :
    dist (permute (Equiv.swap i j) x) x ≤ 2 * |x.val i - x.val j| := by
  by_cases hij : i = j
  · subst hij
    rw [Equiv.swap_self, show permute (Equiv.refl ℕ) x = x from rfl, dist_self]
    positivity
  change dist (permute (Equiv.swap i j) x).val x.val ≤ _
  rw [dist_eq_norm]
  have he : (permute (Equiv.swap i j) x).val - x.val =
      lp.single 2 i (x.val j - x.val i) + lp.single 2 j (x.val i - x.val j) := by
    apply lp.ext
    funext k
    simp only [lp.coeFn_sub, lp.coeFn_add, Pi.sub_apply, Pi.add_apply, lp.single_apply]
    change x.val (Equiv.swap i j k) - x.val k = _
    by_cases hki : k = i
    · subst hki
      simp [hij]
    by_cases hkj : k = j
    · subst hkj
      simp [hij]
    rw [Equiv.swap_apply_of_ne_of_ne hki hkj]
    simp [hki, hkj]
  rw [he]
  apply (norm_add_le _ _).trans
  rw [lp.norm_single (by norm_num), lp.norm_single (by norm_num), Real.norm_eq_abs,
    Real.norm_eq_abs, abs_sub_comm (x.val j)]
  linarith

/-- The framed swap moves every point by at most twice the difference of the two values. -/
theorem dist_frameSwap_le (i j m n : ℕ) (F : Set CompleteErdosSpace) (hF : IsClopen F)
    (hinv : ∀ x ∈ F, permute (Equiv.swap i j) x ∈ F) (x : CompleteErdosSpace) :
    dist (frameSwap i j m n F hF hinv x) x ≤ 2 * |(1 / 2 : ℝ) ^ m - (1 / 2 : ℝ) ^ n| := by
  change dist (frameSwapFun F i j _ _ x) x ≤ _
  by_cases hx : x ∈ swapGuard i j ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n) ∩ F
  · rw [frameSwapFun_of_mem hx]
    apply (dist_permute_swap_le i j x).trans
    rcases hx.1 with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [h1, h2]
    · rw [h1, h2, abs_sub_comm]
  · rw [frameSwapFun_of_notMem hx, dist_self]
    positivity

/-- The conditional exchange moves every point by at most twice the difference of the two
values. -/
theorem dist_condSwap_le (i j m n : ℕ) (x : CompleteErdosSpace) :
    dist (condSwap i j m n x) x ≤ 2 * |(1 / 2 : ℝ) ^ m - (1 / 2 : ℝ) ^ n| :=
  dist_frameSwap_le i j m n _ _ _ x

/-- The points whose coordinates `1, …, M` all equal one. -/
def prefixFrame (M : ℕ) : Set CompleteErdosSpace := {x | ∀ k, 1 ≤ k → k ≤ M → x.val k = 1}

/-- The prefix frame is clopen. -/
theorem isClopen_prefixFrame (M : ℕ) : IsClopen (prefixFrame M) := by
  have he : prefixFrame M = ⋂ k ∈ Finset.Icc 1 M,
      {x : CompleteErdosSpace | x.val k = (1 / 2 : ℝ) ^ 0} := by
    ext x
    simp [prefixFrame, Finset.mem_Icc, and_imp]
  rw [he]
  exact isClopen_biInter_finset fun k _ ↦ isClopen_coordinate_eq k 0

/-- The prefix frame is invariant under exchanging two coordinates outside `1, …, M`. -/
theorem permute_mem_prefixFrame {M i j : ℕ} (hi : i = 0 ∨ M < i) (hj : j = 0 ∨ M < j)
    {x : CompleteErdosSpace} (hx : x ∈ prefixFrame M) :
    permute (Equiv.swap i j) x ∈ prefixFrame M := by
  intro k hk1 hkM
  rw [permute_apply, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)]
  exact hx k hk1 hkM

/-- Points of the prefix frame have norm squared at least `M`. -/
theorem le_norm_sq_of_mem_prefixFrame {M : ℕ} {x : CompleteErdosSpace}
    (hx : x ∈ prefixFrame M) : (M : ℝ) ≤ ‖x.val‖ ^ 2 := by
  have hp : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
  have h := lp.sum_rpow_le_norm_rpow hp x.val (Finset.Icc 1 M)
  have h2 : (2 : ℝ≥0∞).toReal = ((2 : ℕ) : ℝ) := by norm_num
  rw [h2] at h
  simp only [Real.rpow_natCast] at h
  have h1 : ∀ k ∈ Finset.Icc 1 M, ‖x.val k‖ ^ 2 = 1 := by
    intro k hk
    rw [Finset.mem_Icc] at hk
    rw [hx k hk.1 hk.2, norm_one, one_pow]
  have hs : ∑ k ∈ Finset.Icc 1 M, ‖x.val k‖ ^ 2 = M := by
    rw [Finset.sum_congr rfl h1]
    simp
  rw [hs] at h
  exact h

/-- A compact family of points has uniformly small coordinates far out. -/
theorem exists_coordinate_lt_of_isCompact {C : Set CompleteErdosSpace} (hC : IsCompact C)
    {δ : ℝ} (hδ : 0 < δ) : ∃ N, ∀ c ∈ C, ∀ n ≥ N, |c.val n| < δ := by
  obtain ⟨t, htC, ht, hcover⟩ := hC.finite_cover_balls (e := δ / 2) (by positivity)
  have hy (y : CompleteErdosSpace) : ∃ N, ∀ n ≥ N, |y.val n| < δ / 2 := by
    obtain ⟨N, hN⟩ := ((tendsto_truncate y).eventually
      (Metric.ball_mem_nhds y (show 0 < δ / 2 by positivity))).exists
    refine ⟨N, fun n hn ↦ ?_⟩
    have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      (y.val - (truncate N y).val) n
    simp only [lp.coeFn_sub, Pi.sub_apply, truncate_apply, show ¬ n < N by omega, ↓reduceIte,
      sub_zero, Real.norm_eq_abs] at h
    change dist (truncate N y).val y.val < _ at hN
    rw [dist_comm, dist_eq_norm] at hN
    exact h.trans_lt hN
  choose N hN using hy
  obtain ⟨M, hM⟩ := (ht.image N).bddAbove
  refine ⟨M, fun c hc n hn ↦ ?_⟩
  obtain ⟨y, hyt, hcy⟩ := mem_iUnion₂.mp (hcover hc)
  have hNy : N y ≤ M := hM ⟨y, hyt, rfl⟩
  have h1 := hN y n (by omega)
  have h2 := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0) (c.val - y.val) n
  rw [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs] at h2
  rw [Metric.mem_ball] at hcy
  change dist c.val y.val < _ at hcy
  rw [dist_eq_norm] at hcy
  calc |c.val n| ≤ |c.val n - y.val n| + |y.val n| := by
        have := abs_sub_abs_le_abs_sub (c.val n) (y.val n); linarith
    _ < δ / 2 + δ / 2 := add_lt_add_of_le_of_lt (h2.trans hcy.le) h1
    _ = δ := by ring

/-- The point whose coordinates are the successive powers of one half. -/
def geometricPoint : CompleteErdosSpace := binaryPoint fun _ ↦ true

/-- The coordinates of the geometric point. -/
@[simp] theorem geometricPoint_apply (n : ℕ) : geometricPoint.val n = (1 / 2 : ℝ) ^ n := by
  change ErdosSpace.inclusion (ErdosSpace.binaryPoint fun _ ↦ true) n = _
  rw [ErdosSpace.binaryPoint_apply]
  rfl

/-- The coordinates of the sum defining `framedPoint`. -/
theorem framedAmbient_apply (M n : ℕ) :
    (geometricPoint.val + ∑ k ∈ Finset.range (M + 1),
      lp.single 2 k (1 - (1 / 2 : ℝ) ^ k)) n = if n ≤ M then 1 else (1 / 2 : ℝ) ^ n := by
  change geometricPoint.val n + (∑ k ∈ Finset.range (M + 1),
    (lp.single 2 k (1 - (1 / 2 : ℝ) ^ k) : ℓ²(ℕ, ℝ))) n = _
  simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply, geometricPoint_apply]
  simp only [Pi.single_apply, Finset.sum_ite_eq, Finset.mem_range]
  split_ifs <;> first | (exfalso; omega) | ring

/-- The point whose coordinates `0, …, M` equal one and whose later coordinates are the
successive powers of one half. -/
def framedPoint (M : ℕ) : CompleteErdosSpace :=
  ⟨geometricPoint.val + ∑ k ∈ Finset.range (M + 1), lp.single 2 k (1 - (1 / 2 : ℝ) ^ k),
    fun n ↦ by
      rw [framedAmbient_apply]
      split_ifs
      · exact Or.inr ⟨0, by norm_num⟩
      · exact Or.inr ⟨n, rfl⟩⟩

/-- The coordinates of the framed point. -/
@[simp] theorem framedPoint_apply (M n : ℕ) :
    (framedPoint M).val n = if n ≤ M then 1 else (1 / 2 : ℝ) ^ n :=
  framedAmbient_apply M n

/-- The framed point lies in the prefix frame. -/
theorem framedPoint_mem_prefixFrame (M : ℕ) : framedPoint M ∈ prefixFrame M := by
  intro k _ hk
  simp [framedPoint_apply, hk]

end TopologyByExample.CompleteErdosSpace

end

end _Consolidated_022

-- Source: TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
section _Consolidated_023

/-!
# Compact-open composition on the complete Erdős dispersion space

A norm-preserving homeomorphism of complete dyadic Erdős space extends to the space obtained by
adjoining the point at infinity, fixing that point. Applying this to conditional coordinate
swaps shows that composition in `Homeo(X)` is not continuous for the compact-open topology.

Let `x` have coordinates `(1 / 2) ^ n`. A first swap exchanges two far coordinates `i < j` of
`x`; it moves every point by at most `2 (1 / 2) ^ i`. A second swap exchanges the coordinates
`0` and `j` exactly on the points whose values there are `1` and `(1 / 2) ^ i`. Far out, the
points of a compact set that are not close to infinity have small `j`-th coordinates, so the
second swap fixes them, and it moves points close to infinity only a little. But the composite
replaces the first coordinate `1` of `x` by `(1 / 2) ^ i`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped lp ENNReal

namespace TopologyByExample.CompleteErdosInfinity

open CompleteErdosSpace

/-- Recovery from an included point gives back the original point. -/
theorem punctureRecover_ofErdos (x : CompleteErdosSpace) :
    punctureRecover ⟨ofErdos x, ofErdos_ne_point x⟩ = x :=
  ofErdos_injective (ofErdos_punctureRecover _)

/-- The distance between two included points of equal norm. -/
theorem dist_ofErdos_of_norm_eq {x y : CompleteErdosSpace} (h : ‖x.val‖ = ‖y.val‖) :
    dist (ofErdos x) (ofErdos y) = NormInfinity.height x.val ^ 2 * dist x y := by
  change dist (NormInfinity.embed x.val) (NormInfinity.embed y.val) = _
  have hh : NormInfinity.height x.val = NormInfinity.height y.val := by
    simp [NormInfinity.height, h]
  rw [Prod.dist_eq]
  change max (dist (NormInfinity.height x.val ^ 2 • x.val)
    (NormInfinity.height y.val ^ 2 • y.val)) (dist (NormInfinity.height x.val)
      (NormInfinity.height y.val)) = _
  rw [← hh, dist_self, dist_smul₀, Real.norm_of_nonneg (sq_nonneg _)]
  exact max_eq_left (by positivity)

open Classical in
/-- The extension of a self-map of complete dyadic Erdős space fixing infinity. -/
def extendFun (T : CompleteErdosSpace → CompleteErdosSpace) (z : CompleteErdosInfinity) :
    CompleteErdosInfinity :=
  if h : z = point then point else ofErdos (T (punctureRecover ⟨z, h⟩))

/-- The extended map fixes the point at infinity. -/
@[simp] theorem extendFun_point (T : CompleteErdosSpace → CompleteErdosSpace) :
    extendFun T point = point := by
  simp [extendFun]

/-- The extended map acts as the given map on original points. -/
@[simp] theorem extendFun_ofErdos (T : CompleteErdosSpace → CompleteErdosSpace)
    (x : CompleteErdosSpace) : extendFun T (ofErdos x) = ofErdos (T x) := by
  simp [extendFun, ofErdos_ne_point, punctureRecover_ofErdos]

/-- The extension of a continuous norm-preserving map is continuous. -/
theorem continuous_extendFun {T : CompleteErdosSpace → CompleteErdosSpace} (hT : Continuous T)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) : Continuous (extendFun T) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : z = point
  · subst hz
    rw [ContinuousAt, extendFun_point, Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [ball_mem_nhds point hε] with w hw
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range w
    · simpa using hε
    · rw [extendFun_ofErdos, dist_ofErdos_point, hn, ← dist_ofErdos_point]
      exact hw
  · have ho : IsOpen {w : CompleteErdosInfinity | w ≠ point} := isOpen_ne
    have hc : ContinuousOn (extendFun T) {w | w ≠ point} := by
      rw [continuousOn_iff_continuous_domRestrict]
      have he : domRestrict {w | w ≠ point} (extendFun T) =
          fun w : {w : CompleteErdosInfinity // w ≠ point} ↦ ofErdos (T (punctureRecover w)) := by
        funext w
        have hw : w.val ≠ point := w.property
        simp [domRestrict, extendFun, hw]
      rw [he]
      exact continuous_ofErdos.comp (hT.comp continuous_punctureRecover)
    exact hc.continuousAt (ho.mem_nhds hz)

/-- A norm-preserving homeomorphism of complete dyadic Erdős space extends to a homeomorphism
of the complete Erdős dispersion space fixing the point at infinity. -/
def extend (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace) (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) :
    CompleteErdosInfinity ≃ₜ CompleteErdosInfinity where
  toFun := extendFun T
  invFun := extendFun T.symm
  left_inv z := by
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · simp
    · simp
  right_inv z := by
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · simp
    · simp
  continuous_toFun := continuous_extendFun T.continuous hn
  continuous_invFun := continuous_extendFun T.symm.continuous fun x ↦ by
    rw [← hn (T.symm x), Homeomorph.apply_symm_apply]

/-- The extended homeomorphism fixes the point at infinity. -/
@[simp] theorem extend_point (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) : extend T hn point = point :=
  extendFun_point T

/-- The extended homeomorphism acts as the given one on original points. -/
@[simp] theorem extend_ofErdos (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) (x : CompleteErdosSpace) :
    extend T hn (ofErdos x) = ofErdos (T x) :=
  extendFun_ofErdos T x

/-- An extended homeomorphism moves an included point by at most the height squared times the
original displacement. -/
theorem dist_extend_ofErdos (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) (x : CompleteErdosSpace) :
    dist (extend T hn (ofErdos x)) (ofErdos x) =
      dist (ofErdos x) point ^ 2 * dist (T x) x := by
  rw [extend_ofErdos, dist_ofErdos_of_norm_eq (hn x), dist_ofErdos_point]
  simp [NormInfinity.height, hn]

/-- An extended homeomorphism preserves the distance to infinity. -/
theorem dist_extend_point (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖) (z : CompleteErdosInfinity) :
    dist (extend T hn z) point = dist z point := by
  obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · simp
  · rw [extend_ofErdos, dist_ofErdos_point, dist_ofErdos_point, hn]

/-- The original points fill the complement of infinity. -/
def puncture : CompleteErdosSpace ≃ₜ {z : CompleteErdosInfinity // z ≠ point} where
  toFun x := ⟨ofErdos x, ofErdos_ne_point x⟩
  invFun := punctureRecover
  left_inv := punctureRecover_ofErdos
  right_inv z := Subtype.ext (ofErdos_punctureRecover z)
  continuous_toFun := continuous_ofErdos.subtype_mk _
  continuous_invFun := continuous_punctureRecover

/-- The inclusion of the original points is an open embedding. -/
theorem isOpenEmbedding_ofErdos : IsOpenEmbedding ofErdos :=
  (isOpen_ne (x := point)).isOpenEmbedding_subtypeVal.comp puncture.isOpenEmbedding

/-- The distance of a point to infinity is at most one. -/
theorem dist_point_le_one (z : CompleteErdosInfinity) : dist z point ≤ 1 := by
  obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · simp
  · rw [dist_ofErdos_point]
    exact inv_le_one_of_one_le₀ (by linarith [norm_nonneg x.val])

/-- Two norm-preserving conditional swaps, each moving the points of a given compact set by less
than `ε`, whose composite moves the point with coordinates `(1 / 2) ^ n` a definite distance. -/
theorem exists_swaps (K : Set CompleteErdosInfinity) (hK : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∃ (T S : CompleteErdosSpace ≃ₜ CompleteErdosSpace) (hT : ∀ x, ‖(T x).val‖ = ‖x.val‖)
      (hS : ∀ x, ‖(S x).val‖ = ‖x.val‖),
      (∀ k ∈ K, dist (extend T hT k) k < ε) ∧ (∀ k ∈ K, dist (extend S hS k) k < ε) ∧
      dist (ofErdos geometricPoint) point ^ 2 / 2 ≤
        dist (extend S hS (extend T hT (ofErdos geometricPoint))) (ofErdos geometricPoint) := by
  let x₀ := geometricPoint
  set h₀ := dist (ofErdos x₀) point with hh₀
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 2 by positivity)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  set i := n + 1 with hi
  set a : ℝ := (1 / 2) ^ i with ha
  have ha_pos : 0 < a := by positivity
  have ha_lt : a < ε / 2 := by
    calc a = (1 / 2) ^ n * (1 / 2) := by rw [ha, hi, pow_succ]
      _ ≤ (1 / 2) ^ n := by
        have : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
        linarith
      _ < ε / 2 := hn
  have ha_half : a ≤ 1 / 2 := by
    calc a = (1 / 2) ^ n * (1 / 2) := by rw [ha, hi, pow_succ]
      _ ≤ 1 * (1 / 2) := by
        gcongr
        exact pow_le_one₀ (by norm_num) (by norm_num)
      _ = 1 / 2 := one_mul _
  -- The points of `K` not close to infinity form a compact family.
  let K' : Set CompleteErdosInfinity := K ∩ {z | ε / 2 ≤ dist z point}
  have hK' : IsCompact K' :=
    hK.inter_right (isClosed_le continuous_const (continuous_id.dist continuous_const))
  let S : Set {z : CompleteErdosInfinity // z ≠ point} := Subtype.val ⁻¹' K'
  have hS : IsCompact S := by
    apply Subtype.isCompact_iff.mpr
    change IsCompact (Subtype.val '' (Subtype.val ⁻¹' K'))
    rwa [image_preimage_eq_inter_range, Subtype.range_coe_subtype, inter_eq_left.mpr]
    intro z hz hzp
    have := hz.2
    change ε / 2 ≤ dist z point at this
    rw [hzp, dist_self] at this
    linarith
  have hC : IsCompact (punctureRecover '' S) := hS.image continuous_punctureRecover
  obtain ⟨N, hN⟩ := exists_coordinate_lt_of_isCompact hC (show 0 < a / 2 by positivity)
  set j := max N (i + 1) with hj
  have hij : i < j := by omega
  have hj0 : j ≠ 0 := by omega
  have hi0 : i ≠ 0 := by omega
  -- Points of `K` that are not close to infinity have a small `j`-th coordinate.
  have hsmall (c : CompleteErdosSpace) (hc : ofErdos c ∈ K)
      (hd : ε / 2 ≤ dist (ofErdos c) point) : |c.val j| < a / 2 := by
    apply hN c ⟨⟨ofErdos c, ofErdos_ne_point c⟩, ⟨hc, hd⟩, punctureRecover_ofErdos c⟩
    omega
  let g := extend (condSwap i j i j) (norm_condSwap i j i j)
  let f := extend (condSwap 0 j 0 i) (norm_condSwap 0 j 0 i)
  refine ⟨condSwap i j i j, condSwap 0 j 0 i, norm_condSwap i j i j, norm_condSwap 0 j 0 i,
    ?_, ?_, ?_⟩
  · intro k _
    obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
    · simpa [g] using hε
    · change dist (g (ofErdos c)) (ofErdos c) < ε
      rw [dist_extend_ofErdos]
      have h1 := dist_condSwap_le i j i j c
      have h2 : |(1 / 2 : ℝ) ^ i - (1 / 2) ^ j| ≤ a := by
        rw [abs_of_nonneg (sub_nonneg.mpr (pow_le_pow_of_le_one (by norm_num) (by norm_num)
          hij.le))]
        have : (0 : ℝ) ≤ (1 / 2) ^ j := by positivity
        linarith
      have h3 := dist_point_le_one (ofErdos c)
      have h4 : dist (ofErdos c) point ^ 2 ≤ 1 := by
        have := dist_nonneg (x := ofErdos c) (y := point); nlinarith
      have h5 := dist_nonneg (x := condSwap i j i j c) (y := c)
      nlinarith
  · intro k hk
    obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
    · simpa [f] using hε
    · change dist (f (ofErdos c)) (ofErdos c) < ε
      by_cases hd : ε / 2 ≤ dist (ofErdos c) point
      · have hc := hsmall c hk hd
        have hng : c ∉ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) := by
          rintro (⟨_, h2⟩ | ⟨_, h2⟩)
          · rw [h2, ← ha, abs_of_pos ha_pos] at hc
            linarith
          · rw [h2, pow_zero, abs_one] at hc
            linarith
        change dist (extend _ _ (ofErdos c)) (ofErdos c) < ε
        rw [extend_ofErdos, condSwap_of_notMem hng, dist_self]
        exact hε
      · push Not at hd
        rw [dist_extend_ofErdos]
        have h1 := dist_condSwap_le 0 j 0 i c
        have h2 : |(1 / 2 : ℝ) ^ 0 - (1 / 2) ^ i| ≤ 1 := by
          rw [pow_zero, ← ha, abs_of_nonneg (by linarith)]
          linarith
        have h3 := dist_point_le_one (ofErdos c)
        have h0 := dist_nonneg (x := ofErdos c) (y := point)
        have h5 := dist_nonneg (x := condSwap 0 j 0 i c) (y := c)
        have h6 : dist (condSwap 0 j 0 i c) c ≤ 2 := by nlinarith
        have h7 : dist (ofErdos c) point ^ 2 ≤ dist (ofErdos c) point := by nlinarith
        nlinarith
  · -- The composite replaces the first coordinate of `x₀` by `a`.
    have hgx : x₀ ∈ swapGuard i j ((1 / 2 : ℝ) ^ i) ((1 / 2 : ℝ) ^ j) :=
      Or.inl ⟨geometricPoint_apply i, geometricPoint_apply j⟩
    set y := condSwap i j i j x₀ with hy
    have hy0 : y.val 0 = 1 := by
      rw [hy, condSwap_apply_of_mem hgx, Equiv.swap_apply_of_ne_of_ne (Ne.symm hi0)
        (Ne.symm hj0)]
      simp [x₀]
    have hyj : y.val j = a := by
      rw [hy, condSwap_apply_of_mem hgx, Equiv.swap_apply_right]
      simp [x₀, ha]
    have hfy : y ∈ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) :=
      Or.inl ⟨by rw [hy0, pow_zero], by rw [hyj]⟩
    set w := condSwap 0 j 0 i y with hw
    have hw0 : w.val 0 = a := by
      rw [hw, condSwap_apply_of_mem hfy, Equiv.swap_apply_left, hyj]
    have hfg : f (g (ofErdos x₀)) = ofErdos w := by
      simp [f, g, hw, hy]
    change h₀ ^ 2 / 2 ≤ dist (f (g (ofErdos x₀))) (ofErdos x₀)
    rw [hfg]
    have hnorm : ‖w.val‖ = ‖x₀.val‖ := by
      rw [hw, norm_condSwap, hy, norm_condSwap]
    rw [dist_ofErdos_of_norm_eq hnorm]
    have hh : NormInfinity.height w.val = h₀ := by
      rw [hh₀, dist_ofErdos_point, NormInfinity.height, hnorm]
    rw [hh]
    have hcoord : 1 - a ≤ dist w x₀ := by
      have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0) (w.val - x₀.val) 0
      have hx0 : x₀.val 0 = 1 := by simp [x₀]
      simp only [lp.coeFn_sub, Pi.sub_apply, hw0, hx0, Real.norm_eq_abs] at h
      rw [abs_sub_comm, abs_of_nonneg (by linarith)] at h
      have hd : dist w x₀ = ‖w.val - x₀.val‖ := dist_eq_norm (w.val) (x₀.val)
      rw [hd]
      exact h
    have : 0 ≤ h₀ ^ 2 := sq_nonneg _
    nlinarith

/-- The complete Erdős dispersion space does not have a compact-open topological
homeomorphism group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup CompleteErdosInfinity := by
  have hh₀pos : 0 < dist (ofErdos geometricPoint) point :=
    dist_pos.mpr (ofErdos_ne_point geometricPoint)
  refine HomeoGroups.not_compactOpenHomeoGroup_of_uniform_composition Topology.IsInducing.id
    (ofErdos geometricPoint) (W := ball (ofErdos geometricPoint)
      (dist (ofErdos geometricPoint) point ^ 2 / 2)) isOpen_ball
    (mem_ball_self (by positivity)) ?_
  intro K hK V hV
  obtain ⟨ε, hε, hεV⟩ := mem_uniformity_dist.mp hV
  obtain ⟨T, S, hT, hS, h₁, h₂, h₃⟩ := exists_swaps K hK hε
  exact ⟨extend T hT, extend S hS, fun k hk ↦ hεV (h₁ k hk), fun k hk ↦ hεV (h₂ k hk),
    fun h ↦ (not_lt.mpr h₃) (mem_ball.mp h)⟩

end TopologyByExample.CompleteErdosInfinity

end

end _Consolidated_023

-- Source: TopologyByExample.Spaces.CollapsedErdosInfinityHomeomorphisms
section _Consolidated_024

/-!
# Compact-open composition on the collapsed Erdős dispersion space

A homeomorphism fixing every point of the collapsed set descends to the collapse. The collapsed
set is closed and discrete and contains the point at infinity, so its other points have bounded
norm. Conditional coordinate swaps restricted to points with many coordinates equal to one
therefore fix the collapsed set, and the composition argument for the complete Erdős dispersion
space goes through: composition in `Homeo(X)` is not continuous for the compact-open topology.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped lp ENNReal

namespace TopologyByExample

namespace Collapse

variable {X : Type*} [TopologicalSpace X] {A : Set X}

omit [TopologicalSpace X] in
/-- A map sending `A` into `A` respects the collapsing relation. -/
theorem rel_of_mapsTo {h : X → X} (hA : MapsTo h A A) :
    ∀ x y, collapseSetoid A x y → collapseSetoid A (h x) (h y) := by
  intro x y hxy
  change x = y ∨ (x ∈ A ∧ y ∈ A) at hxy
  change h x = h y ∨ (h x ∈ A ∧ h y ∈ A)
  rcases hxy with rfl | ⟨hx, hy⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨hA hx, hA hy⟩

/-- A homeomorphism fixing every point of `A` descends to the collapse `X / A`. -/
def homeomorphOfFix (h : X ≃ₜ X) (hA : ∀ a ∈ A, h a = a) : Collapse A ≃ₜ Collapse A where
  toFun := Quotient.map' h (rel_of_mapsTo (by intro a ha; rw [hA a ha]; exact ha))
  invFun := Quotient.map' h.symm (rel_of_mapsTo (by
    intro a ha; rw [h.symm_apply_eq.mpr (hA a ha).symm]; exact ha))
  left_inv z := by
    obtain ⟨x, rfl⟩ := Quotient.mk''_surjective z
    rw [Quotient.map'_mk'', Quotient.map'_mk'', h.symm_apply_apply]
  right_inv z := by
    obtain ⟨x, rfl⟩ := Quotient.mk''_surjective z
    rw [Quotient.map'_mk'', Quotient.map'_mk'', h.apply_symm_apply]
  continuous_toFun := h.continuous.quotient_map' _
  continuous_invFun := h.symm.continuous.quotient_map' _

/-- The descended homeomorphism acts on classes through representatives. -/
@[simp] theorem homeomorphOfFix_mk (h : X ≃ₜ X) (hA : ∀ a ∈ A, h a = a) (x : X) :
    homeomorphOfFix h hA (mk A x) = mk A (h x) := rfl

end Collapse

namespace CollapsedErdosInfinity

open CompleteErdosSpace CompleteErdosInfinity

/-- The points of the collapsed set other than infinity are bounded away from infinity. -/
theorem exists_le_dist_point :
    ∃ r > 0, ∀ s ∈ collapsedSet, s ≠ point → r ≤ dist s point := by
  obtain ⟨U, hU, hUS⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp collapsedSet_spec.2.2.2.2
    point collapsedSet_spec.1
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU point (by
    have : point ∈ U ∩ collapsedSet := by rw [hUS]; rfl
    exact this.1)
  refine ⟨r, hr, fun s hs hsp ↦ ?_⟩
  by_contra hlt
  have : s ∈ U ∩ collapsedSet := ⟨hball (mem_ball.mpr (lt_of_not_ge hlt)), hs⟩
  rw [hUS] at this
  exact hsp this

/-- The composite of the two swaps moves the framed point far away. -/
private theorem far (M i j : ℕ) (hMi : M < i) (_hij : i < j)
    (g f : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hg : ∀ k, (g (framedPoint M)).val k = (framedPoint M).val (Equiv.swap i j k))
    (hf : ∀ k, (f (g (framedPoint M))).val k = (g (framedPoint M)).val (Equiv.swap 0 j k))
    (hng : ‖(g (framedPoint M)).val‖ = ‖(framedPoint M).val‖)
    (hnf : ‖(f (g (framedPoint M))).val‖ = ‖(g (framedPoint M)).val‖) :
    dist (ofErdos (framedPoint M)) point ^ 2 / 2 ≤
      dist (ofErdos (f (g (framedPoint M)))) (ofErdos (framedPoint M)) := by
  have hnorm : ‖(f (g (framedPoint M))).val‖ = ‖(framedPoint M).val‖ := hnf.trans hng
  rw [dist_ofErdos_of_norm_eq hnorm]
  have hh : NormInfinity.height (f (g (framedPoint M))).val =
      dist (ofErdos (framedPoint M)) point := by
    rw [dist_ofErdos_point, NormInfinity.height, hnorm]
  rw [hh]
  have hw0 : (f (g (framedPoint M))).val 0 = (1 / 2 : ℝ) ^ i := by
    rw [hf, Equiv.swap_apply_left, hg, Equiv.swap_apply_right, framedPoint_apply,
      ite_eq_right (by omega)]
  have ha : (1 / 2 : ℝ) ^ i ≤ 1 / 2 := by
    calc (1 / 2 : ℝ) ^ i ≤ (1 / 2) ^ 1 := pow_le_pow_of_le_one (by norm_num) (by norm_num)
          (by omega)
      _ = 1 / 2 := pow_one _
  have hcoord : 1 / 2 ≤ dist (f (g (framedPoint M))) (framedPoint M) := by
    have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      ((f (g (framedPoint M))).val - (framedPoint M).val) 0
    have hx0 : (framedPoint M).val 0 = 1 := by simp
    simp only [lp.coeFn_sub, Pi.sub_apply, hw0, hx0, Real.norm_eq_abs] at h
    rw [abs_sub_comm, abs_of_nonneg (by linarith)] at h
    have hd : dist (f (g (framedPoint M))) (framedPoint M) =
        ‖(f (g (framedPoint M))).val - (framedPoint M).val‖ :=
      dist_eq_norm (f (g (framedPoint M))).val (framedPoint M).val
    rw [hd]
    linarith
  have : 0 ≤ dist (ofErdos (framedPoint M)) point ^ 2 := sq_nonneg _
  nlinarith

/-- Near infinity the tested compact sets impose a uniform condition. -/
private theorem exists_radius_near_point
    {P : Set (Set CollapsedErdosInfinity × Set CollapsedErdosInfinity)} (hP : P.Finite)
    (hPp : ∀ p ∈ P, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2) :
    ∃ ρ > 0, ∀ p ∈ P, ∀ z ∈ Collapse.mk collapsedSet ⁻¹' p.1, dist z point < ρ →
      ∀ w, dist w point < ρ → Collapse.mk collapsedSet w ∈ p.2 := by
  let q := Collapse.mk collapsedSet
  have hev : ∀ p ∈ P, ∀ᶠ ρ in 𝓝[>] (0 : ℝ), ∀ z ∈ q ⁻¹' p.1, dist z point < ρ →
      ∀ w, dist w point < ρ → q w ∈ p.2 := by
    intro p hp
    obtain ⟨hK, hU, hKU⟩ := hPp p hp
    by_cases hpU : q point ∈ p.2
    · obtain ⟨ρ₀, hρ₀, hb⟩ := Metric.isOpen_iff.mp (hU.preimage Collapse.continuous_mk)
        point hpU
      filter_upwards [Ioo_mem_nhdsGT hρ₀] with ρ hρ z _ _ w hw
      exact hb (mem_ball.mpr (hw.trans hρ.2))
    · have hpK : point ∉ q ⁻¹' p.1 := fun h ↦ hpU (hKU h)
      obtain ⟨ρ₀, hρ₀, hb⟩ := Metric.isOpen_iff.mp
        ((hK.isClosed.preimage Collapse.continuous_mk).isOpen_compl) point hpK
      filter_upwards [Ioo_mem_nhdsGT hρ₀] with ρ hρ z hz hzρ
      exact absurd hz (hb (mem_ball.mpr (dist_comm z point ▸ hzρ.trans hρ.2)))
  obtain ⟨ρ, hρ, hρ0⟩ := (((hP.eventually_all).mpr hev).and self_mem_nhdsWithin).exists
  exact ⟨ρ, hρ0, hρ⟩

/-- Finitely many compact sets inside open sets have a common margin. -/
private theorem exists_uniform_margin {α ι : Type*} [MetricSpace α] {P : Set ι}
    (hP : P.Finite) (Q U : ι → Set α) (hQ : ∀ p ∈ P, IsCompact (Q p))
    (hU : ∀ p ∈ P, IsOpen (U p)) (hQU : ∀ p ∈ P, Q p ⊆ U p) :
    ∃ η > 0, ∀ p ∈ P, ∀ z ∈ Q p, ∀ w, dist w z < η → w ∈ U p := by
  have hev : ∀ p ∈ P, ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ z ∈ Q p, ∀ w, dist w z < η → w ∈ U p := by
    intro p hp
    obtain ⟨δ, hδ, hth⟩ := (hQ p hp).exists_thickening_subset_open (hU p hp) (hQU p hp)
    filter_upwards [Ioo_mem_nhdsGT hδ] with η hη z hz w hw
    exact hth (Metric.mem_thickening_iff.mpr ⟨z, hz, hw.trans hη.2⟩)
  obtain ⟨η, hη, hη0⟩ := (((hP.eventually_all).mpr hev).and self_mem_nhdsWithin).exists
  exact ⟨η, hη0, hη⟩

/-- The collapsed Erdős dispersion space does not have a compact-open topological
homeomorphism group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup CollapsedErdosInfinity := by
  let q := Collapse.mk collapsedSet
  have hSc : IsClosed collapsedSet := collapsedSet_spec.2.2.2.1
  -- A frame avoiding the collapsed set.
  obtain ⟨r, hr, hrS⟩ := exists_le_dist_point
  set M := ⌈(1 / r) ^ 2⌉₊ + 1 with hM
  have hframe (c : CompleteErdosSpace) (hc : ofErdos c ∈ collapsedSet) :
      c ∉ prefixFrame M := by
    intro hcF
    have h1 := le_norm_sq_of_mem_prefixFrame hcF
    have h2 := hrS _ hc (ofErdos_ne_point c)
    rw [dist_ofErdos_point] at h2
    have hn : ‖c.val‖ ≤ 1 / r := by
      have := (le_inv_comm₀ hr (by positivity)).mp h2
      rw [one_div]
      linarith
    have h3 : ‖c.val‖ ^ 2 ≤ (1 / r) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hn 2
    have h4 : (1 / r) ^ 2 ≤ ⌈(1 / r) ^ 2⌉₊ := Nat.le_ceil _
    have h5 : (M : ℝ) = ⌈(1 / r) ^ 2⌉₊ + 1 := by rw [hM]; push_cast; ring
    linarith
  have hfixS (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace) (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖)
      (hT : ∀ c, c ∉ prefixFrame M → T c = c) : ∀ s ∈ collapsedSet, extend T hn s = s := by
    intro s hs
    obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range s
    · exact extend_point T hn
    · rw [extend_ofErdos, hT c (hframe c hs)]
  -- The base point and the target neighbourhood.
  set x₀ := framedPoint M with hx₀
  have hx₀S : ofErdos x₀ ∉ collapsedSet := fun h ↦ hframe x₀ h (framedPoint_mem_prefixFrame M)
  set h₀ := dist (ofErdos x₀) point with hh₀
  have hh₀pos : 0 < h₀ := dist_pos.mpr (ofErdos_ne_point x₀)
  obtain ⟨r₁, hr₁, hball₁⟩ := Metric.isOpen_iff.mp hSc.isOpen_compl _ hx₀S
  set rW := min r₁ (h₀ ^ 2 / 2) with hrW
  have hrW : 0 < rW := lt_min hr₁ (by positivity)
  have hdisj : Disjoint (ball (ofErdos x₀) rW) collapsedSet := by
    rw [disjoint_left]
    intro z hz hzS
    exact hball₁ (ball_subset_ball (min_le_left _ _) hz) hzS
  have hWo : IsOpen (q '' ball (ofErdos x₀) rW) :=
    Collapse.isOpen_image_mk isOpen_ball fun z hz hzS ↦ absurd hzS (hdisj.notMem_of_mem_left hz)
  refine HomeoGroups.not_compactOpenHomeoGroup_of_composition (q (ofErdos x₀)) hWo
    ⟨ofErdos x₀, mem_ball_self hrW, rfl⟩ ?_
  intro P hP hPp
  -- Points of the tested compact sets close to infinity.
  obtain ⟨ρ, hρ0, hρ⟩ := exists_radius_near_point hP hPp
  -- The saturated open set where the swaps are harmless.
  let B : Set CompleteErdosInfinity :=
    {z | dist z point < ρ} ∪ ofErdos '' (prefixFrame M)ᶜ
  have hBo : IsOpen B := (isOpen_lt (continuous_id.dist continuous_const) continuous_const).union
    (isOpenEmbedding_ofErdos.isOpenMap _ (isClopen_prefixFrame M).isClosed.isOpen_compl)
  have hSB : collapsedSet ⊆ B := by
    intro s hs
    obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range s
    · left
      change dist point point < ρ
      rw [dist_self]
      exact hρ0
    · exact Or.inr ⟨c, hframe c hs, rfl⟩
  have hqB : IsOpen (q '' B) := Collapse.isOpen_image_mk hBo fun _ _ _ ↦ hSB
  have hqBpre : q ⁻¹' (q '' B) = B := Collapse.preimage_image_mk_of_subset hSB
  -- The remaining compact parts.
  let e : ↥(collapsedSetᶜ) → CollapsedErdosInfinity := fun z ↦ q z.val
  have he := Collapse.isOpenEmbedding_compl hSc
  let Q : Set CollapsedErdosInfinity × Set CollapsedErdosInfinity → Set CompleteErdosInfinity :=
    fun p ↦ Subtype.val '' (e ⁻¹' (p.1 \ q '' B))
  have hQc : ∀ p ∈ P, IsCompact (Q p) := by
    intro p hp
    apply IsCompact.image _ continuous_subtypeVal
    apply he.isInducing.isCompact_preimage' ((hPp p hp).1.diff hqB)
    rw [Collapse.range_compl collapsedSet_spec.1]
    rintro y ⟨_, hyB⟩ rfl
    exact hyB ⟨point, Or.inl (by simpa using hρ0), rfl⟩
  have hQU : ∀ p ∈ P, Q p ⊆ q ⁻¹' p.2 := by
    rintro p hp _ ⟨z, hz, rfl⟩
    exact (hPp p hp).2.2 hz.1
  have hQ : ∀ p ∈ P, ∀ z ∈ q ⁻¹' p.1, z ∉ B → z ∈ Q p := by
    intro p _ z hz hzB
    have hzS : z ∉ collapsedSet := fun h ↦ hzB (hSB h)
    refine ⟨⟨z, hzS⟩, ⟨hz, fun h ↦ hzB ?_⟩, rfl⟩
    rw [← hqBpre]
    exact h
  have hQB : ∀ p ∈ P, ∀ z ∈ Q p, z ∉ B := by
    rintro p _ _ ⟨z, hz, rfl⟩ hzB
    exact hz.2 ⟨z.val, hzB, rfl⟩
  -- A uniform margin around the compact parts.
  obtain ⟨η, hη0, hη⟩ := exists_uniform_margin hP Q (fun p ↦ q ⁻¹' p.2) hQc
    (fun p hp ↦ (hPp p hp).2.1.preimage Collapse.continuous_mk) hQU
  -- The compact family of original points whose coordinates must be small.
  let C : Set CompleteErdosSpace := ⋃ p ∈ P, ofErdos ⁻¹' Q p
  have hC : IsCompact C := by
    apply hP.isCompact_biUnion
    intro p hp
    apply isOpenEmbedding_ofErdos.isInducing.isCompact_preimage' (hQc p hp)
    intro z hz
    obtain hzp | hr := eq_point_or_mem_range z
    · refine absurd (Or.inl ?_) (hQB p hp z hz)
      change dist z point < ρ
      rw [hzp, dist_self]
      exact hρ0
    · exact hr
  have hCmem : ∀ p ∈ P, ∀ c, ofErdos c ∈ Q p → c ∈ C := fun p hp c hc ↦
    mem_iUnion₂.mpr ⟨p, hp, hc⟩
  -- The coordinates.
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < η / 2 by positivity)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  set i := n + M + 1 with hi
  set a : ℝ := (1 / 2) ^ i with ha
  have ha_pos : 0 < a := by positivity
  have ha_le : a ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have ha_lt : a < η / 2 := by
    calc a ≤ (1 / 2) ^ n := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < η / 2 := hn
  obtain ⟨N, hN⟩ := exists_coordinate_lt_of_isCompact hC (show 0 < a / 2 by positivity)
  set j := max N (i + 1) with hj
  have hij : i < j := by omega
  have hMi : M < i := by omega
  let g₀ := frameSwap i j i j (prefixFrame M) (isClopen_prefixFrame M)
    (fun _ hx ↦ permute_mem_prefixFrame (Or.inr hMi) (Or.inr (by omega)) hx)
  let f₀ := frameSwap 0 j 0 i (prefixFrame M) (isClopen_prefixFrame M)
    (fun _ hx ↦ permute_mem_prefixFrame (Or.inl rfl) (Or.inr (by omega)) hx)
  let gZ := extend g₀ norm_frameSwap
  let fZ := extend f₀ norm_frameSwap
  have hgS := hfixS g₀ norm_frameSwap fun _ hc ↦ frameSwap_of_notMem_frame hc
  have hfS := hfixS f₀ norm_frameSwap fun _ hc ↦ frameSwap_of_notMem_frame hc
  -- Common part of the two compact-open checks.
  have hcheck (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace) (hn : ∀ x, ‖(T x).val‖ = ‖x.val‖)
      (hT : ∀ c, c ∉ prefixFrame M → T c = c)
      (hQT : ∀ p ∈ P, ∀ c, ofErdos c ∈ Q p → q (ofErdos (T c)) ∈ p.2) (p) (hp : p ∈ P) :
      MapsTo (Collapse.homeomorphOfFix (extend T hn) (hfixS T hn hT)) p.1 p.2 := by
    intro y hy
    obtain ⟨z, rfl⟩ := Collapse.surjective_mk y
    rw [Collapse.homeomorphOfFix_mk]
    change q (extend T hn z) ∈ p.2
    by_cases hzB : z ∈ B
    · rcases hzB with hzρ | ⟨c, hc, rfl⟩
      · exact hρ p hp z hy hzρ _ ((dist_extend_point T hn z).trans_lt hzρ)
      · rw [extend_ofErdos, hT c hc]
        exact (hPp p hp).2.2 hy
    · have hzQ := hQ p hp z hy hzB
      obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range z
      · exact absurd (Or.inl (by simpa using hρ0)) hzB
      · rw [extend_ofErdos]
        exact hQT p hp c hzQ
  refine ⟨Collapse.homeomorphOfFix gZ hgS, Collapse.homeomorphOfFix fZ hfS, ?_, ?_, ?_⟩
  · intro p hp
    refine hcheck g₀ norm_frameSwap (fun _ hc ↦ frameSwap_of_notMem_frame hc) ?_ p hp
    intro p hp c hc
    apply hη p hp _ hc
    rw [← extend_ofErdos g₀ norm_frameSwap, dist_extend_ofErdos]
    have h1 := dist_frameSwap_le i j i j (prefixFrame M) (isClopen_prefixFrame M)
      (fun _ hx ↦ permute_mem_prefixFrame (Or.inr hMi) (Or.inr (by omega)) hx) c
    have h2 : |(1 / 2 : ℝ) ^ i - (1 / 2) ^ j| ≤ a := by
      rw [abs_of_nonneg (sub_nonneg.mpr (pow_le_pow_of_le_one (by norm_num) (by norm_num)
        hij.le))]
      have : (0 : ℝ) ≤ (1 / 2) ^ j := by positivity
      linarith
    have h3 := dist_point_le_one (ofErdos c)
    have h4 : dist (ofErdos c) point ^ 2 ≤ 1 := by
      have := dist_nonneg (x := ofErdos c) (y := point); nlinarith
    have h5 := dist_nonneg (x := g₀ c) (y := c)
    change dist (ofErdos c) point ^ 2 * dist (g₀ c) c < η
    nlinarith
  · intro p hp
    refine hcheck f₀ norm_frameSwap (fun _ hc ↦ frameSwap_of_notMem_frame hc) ?_ p hp
    intro p hp c hc
    have hcC := hCmem p hp c hc
    have hsmall := hN c hcC j (le_max_left _ _)
    have hng : c ∉ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) := by
      rintro (⟨_, h2⟩ | ⟨_, h2⟩)
      · rw [h2, ← ha, abs_of_pos ha_pos] at hsmall
        linarith
      · rw [h2, pow_zero, abs_one] at hsmall
        linarith
    change q (ofErdos (f₀ c)) ∈ p.2
    rw [frameSwap_of_notMem hng]
    exact hQU p hp hc
  · -- The composite moves the base point far away.
    have hx₀F : x₀ ∈ prefixFrame M := framedPoint_mem_prefixFrame M
    have hgx : x₀ ∈ swapGuard i j ((1 / 2 : ℝ) ^ i) ((1 / 2 : ℝ) ^ j) := by
      left
      rw [hx₀, framedPoint_apply, framedPoint_apply, ite_eq_right (by omega),
        ite_eq_right (by omega)]
      exact ⟨rfl, rfl⟩
    have hg (k : ℕ) : (g₀ x₀).val k = x₀.val (Equiv.swap i j k) :=
      frameSwap_apply_of_mem hgx hx₀F k
    have hgF : g₀ x₀ ∈ prefixFrame M := by
      intro k hk1 hkM
      rw [hg, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)]
      exact hx₀F k hk1 hkM
    have hfx : g₀ x₀ ∈ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) := by
      left
      rw [hg, hg, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega), Equiv.swap_apply_right,
        hx₀, framedPoint_apply, framedPoint_apply, ite_eq_left (by omega), ite_eq_right (by omega),
        pow_zero]
      exact ⟨rfl, rfl⟩
    have hf (k : ℕ) : (f₀ (g₀ x₀)).val k = (g₀ x₀).val (Equiv.swap 0 j k) :=
      frameSwap_apply_of_mem hfx hgF k
    have hfar := far M i j hMi hij g₀ f₀ hg hf (norm_frameSwap _) (norm_frameSwap _)
    rintro ⟨z, hz, hzq⟩
    have hzS : z ∉ collapsedSet := hdisj.notMem_of_mem_left hz
    change q z = q (fZ (gZ (ofErdos x₀))) at hzq
    have hzeq := Collapse.eq_of_mk_eq_mk_of_notMem hzq hzS
    rw [show fZ (gZ (ofErdos x₀)) = ofErdos (f₀ (g₀ x₀)) by simp [fZ, gZ]] at hzeq
    rw [hzeq, mem_ball] at hz
    have : rW ≤ h₀ ^ 2 / 2 := min_le_right _ _
    linarith

end CollapsedErdosInfinity

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Spaces.ErdosNormExtension
section _Consolidated_025

/-!
# Adjoining a point to the norm graph of dyadic Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace
open scoped lp
namespace TopologyByExample
namespace ErdosNormExtension

/-- The additional point has zero coordinates and height one. -/
def extra : (ℕ → ℝ) × ℝ := (0, 1)

/-- The norm graph of the dyadic Erdős space. -/
def embed (x : CompleteErdosSpace) : (ℕ → ℝ) × ℝ := HilbertNormGraph.graph x.val

/-- The graph retains the topology of dyadic Erdős space. -/
theorem isEmbedding_embed : Topology.IsEmbedding embed :=
  HilbertNormGraph.isEmbedding_graph.comp Topology.IsEmbedding.subtypeVal

/-- The graph together with its extra point. -/
def carrier : Set ((ℕ → ℝ) × ℝ) := Set.range embed ∪ {extra}

/-- The enlarged graph is a G-delta subset of its ambient space. -/
theorem isGδ_carrier : IsGδ carrier :=
  (isGδ_range_of_isEmbedding isEmbedding_embed).union isClosed_singleton.isGδ

end ErdosNormExtension

/-- The dyadic Erdős norm graph with an additional point above the zero vector. -/
def ErdosNormExtension := ErdosNormExtension.carrier

namespace ErdosNormExtension
instance : TopologicalSpace ErdosNormExtension := inferInstanceAs (TopologicalSpace (Subtype _))
instance : T2Space ErdosNormExtension := inferInstanceAs (T2Space (Subtype _))
instance : SecondCountableTopology ErdosNormExtension :=
  inferInstanceAs (SecondCountableTopology (Subtype _))
instance : IsCompletelyMetrizableSpace ErdosNormExtension :=
  isGδ_carrier.isCompletelyMetrizableSpace

/-- The adjoined point of the extension. -/
def point : ErdosNormExtension := ⟨extra, Or.inr rfl⟩

/-- The original dyadic Erdős space inside the extension. -/
def ofErdos (x : CompleteErdosSpace) : ErdosNormExtension := ⟨embed x, Or.inl ⟨x, rfl⟩⟩

instance : Nonempty ErdosNormExtension := ⟨point⟩

/-- The original embedding remains continuous after restricting its codomain. -/
theorem continuous_ofErdos : Continuous ofErdos := isEmbedding_embed.continuous.subtype_mk _

/-- No original point is the adjoined point. -/
theorem ofErdos_ne_point (x : CompleteErdosSpace) : ofErdos x ≠ point := by
  intro he
  have h := congrArg Subtype.val he
  have hx : x.val = 0 := lp.ext (congrArg Prod.fst h)
  have hh := congrArg Prod.snd h
  change ‖x.val‖ = 1 at hh
  simp [hx] at hh

/-- Every point is either the added point or an original graph point. -/
theorem eq_point_or_mem_range (z : ErdosNormExtension) : z = point ∨ z ∈ range ofErdos := by
  rcases z.property with ⟨x, hx⟩ | hz
  · exact Or.inr ⟨x, Subtype.ext hx⟩
  · exact Or.inl (Subtype.ext hz)

/-- Every coordinate of an extension point is dyadic or zero. -/
theorem coordinate_mem (z : ErdosNormExtension) (n : ℕ) : z.val.1 n ∈ dyadicValues := by
  rcases eq_point_or_mem_range z with rfl | ⟨x, rfl⟩
  · exact Or.inl rfl
  · exact x.property n

/-- Coordinate projection into the product of convergent dyadic sequences. -/
def coordinates (z : ErdosNormExtension) : ℕ → dyadicValues :=
  fun n => ⟨z.val.1 n, coordinate_mem z n⟩

/-- The coordinate projection is continuous. -/
theorem continuous_coordinates : Continuous coordinates := by
  apply continuous_pi
  intro n
  exact ((continuous_apply n).comp (continuous_fst.comp continuous_subtypeVal)).subtype_mk _

/-- Coordinate projection is injective on the original points. -/
theorem original_eq_of_coordinates_eq {x y : CompleteErdosSpace}
    (h : coordinates (ofErdos x) = coordinates (ofErdos y)) : x = y := by
  apply Subtype.ext
  apply lp.ext
  funext n
  exact congrArg Subtype.val (congrFun h n)

/-- Every fibre of coordinate projection is finite. -/
theorem finite_fibre (y : ℕ → dyadicValues) : (coordinates ⁻¹' {y}).Finite := by
  have hs : {z : ErdosNormExtension | coordinates z = y ∧ z ≠ point}.Subsingleton := by
    intro z hz w hw
    rcases eq_point_or_mem_range z with he | ⟨x, rfl⟩
    · exact (hz.2 he).elim
    rcases eq_point_or_mem_range w with he | ⟨v, rfl⟩
    · exact (hw.2 he).elim
    exact congrArg ofErdos (original_eq_of_coordinates_eq (hz.1.trans hw.1.symm))
  apply (hs.finite.insert point).subset
  intro z hz
  by_cases he : z = point
  · exact Or.inl he
  · exact Or.inr ⟨hz, he⟩

instance : TotallyDisconnectedSpace ErdosNormExtension := by
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  exact totallyDisconnectedSpace_of_finite_fibres continuous_coordinates finite_fibre

/-- A clopen neighbourhood of the added point must also contain the original zero vector. -/
theorem zero_mem_of_isClopen {U : Set ErdosNormExtension} (hU : IsClopen U)
    (hp : point ∈ U) : ofErdos 0 ∈ U := by
  by_contra hz
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  obtain ⟨O, hO, hOU⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hU.isOpen
  let level : (ℕ → dyadicValues) → (ℕ → ℝ) × ℝ := fun a => (fun n => (a n).val, 1)
  have hl : Continuous level :=
    (continuous_pi fun n => continuous_subtypeVal.comp (continuous_apply n)).prodMk
      continuous_const
  have hpO : level (coordinates point) ∈ O := by
    change point ∈ Subtype.val ⁻¹' O
    rwa [hOU]
  obtain ⟨V, hV, hpV, hVO⟩ := exists_isClopen_mem_of_isOpen
    (hO.preimage hl) hpO
  have hbound (x : CompleteErdosSpace) (hx : coordinates (ofErdos x) ∈ V)
      (hn : ‖x.val‖ = 1) : ofErdos x ∈ U := by
    rw [← hOU]
    change embed x ∈ O
    have hh := hVO hx
    change ((fun n => x.val n), 1) ∈ O at hh
    change ((fun n => x.val n), ‖x.val‖) ∈ O
    rwa [hn]
  let c : CompleteErdosSpace → (ℕ → dyadicValues) := coordinates ∘ ofErdos
  have hc : Continuous c := continuous_coordinates.comp continuous_ofErdos
  let W : Set CompleteErdosSpace :=
    (c ⁻¹' V ∩ {x | ‖x.val‖ < 1}) ∩ ofErdos ⁻¹' Uᶜ
  have hWo : IsOpen W :=
    ((hV.isOpen.preimage hc).inter (isOpen_lt (continuous_norm.comp continuous_subtypeVal)
      continuous_const)).inter (hU.isClosed.isOpen_compl.preimage continuous_ofErdos)
  have he : W = (c ⁻¹' V ∩ {x | ‖x.val‖ ≤ 1}) ∩ ofErdos ⁻¹' Uᶜ := by
    ext x
    constructor
    · rintro ⟨⟨hx, hn⟩, hu⟩
      change ‖x.val‖ < 1 at hn
      exact ⟨⟨hx, show ‖x.val‖ ≤ 1 from hn.le⟩, hu⟩
    · rintro ⟨⟨hx, hn⟩, hu⟩
      change ‖x.val‖ ≤ 1 at hn
      refine ⟨⟨hx, show ‖x.val‖ < 1 from lt_of_le_of_ne hn ?_⟩, hu⟩
      intro hh
      exact hu (hbound x hx hh)
  have hWc : IsClosed W := by
    rw [he]
    exact ((hV.isClosed.preimage hc).inter (isClosed_le
      (continuous_norm.comp continuous_subtypeVal) continuous_const)).inter
      (hU.isOpen.isClosed_compl.preimage continuous_ofErdos)
  apply CompleteErdosSpace.not_clopen_bounded_zero ⟨hWc, hWo⟩ ?_ 1
  · intro x hx
    exact hx.1.2.le
  · refine ⟨⟨?_, ?_⟩, hz⟩
    · exact hpV
    · change ‖(0 : ℓ²(ℕ, ℝ))‖ < 1
      norm_num

/-- The two points above the zero coordinate sequence cannot be separated by clopen sets. -/
theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace ErdosNormExtension := by
  intro h
  let := h
  obtain ⟨U, hU, hp, hz⟩ := exists_isClopen_of_totally_separated
    (ofErdos_ne_point 0).symm
  exact hz (zero_mem_of_isClopen hU hp)

/-- The extension has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum ErdosNormExtension := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have hinj : Function.Injective ofErdos := fun x y h =>
    isEmbedding_embed.injective (congrArg Subtype.val h)
  have hc := Cardinal.mk_le_of_injective hinj
  rwa [show Cardinal.mk CompleteErdosSpace = Cardinal.continuum from
    CompleteErdosSpace.cardinalityContinuum] at hc

end ErdosNormExtension
end TopologyByExample

end
end

end _Consolidated_025

-- Source: TopologyByExample.Spaces.ErdosNormExtensionHomeomorphisms
section _Consolidated_026

/-!
# Compact-open composition on the Erdős norm-graph extension

A norm-preserving homeomorphism of complete dyadic Erdős space that is the identity near the
adjoined point extends to the norm-graph extension. Conditional coordinate swaps are of this
kind, and they show that composition in `Homeo(X)` is not continuous for the compact-open
topology.

Let `x` have coordinates `(1 / 2) ^ n`. A swap of two far coordinates `i < j` of `x` leaves the
first coordinates and the norm of every point unchanged, so it is close to the identity in the
product uniformity. A second swap exchanges the coordinates `0` and `j` exactly on the points
whose values there are `1` and `(1 / 2) ^ i`; for `j` far enough out it fixes a prescribed
compact set. The composite replaces the first coordinate `1` of `x` by `(1 / 2) ^ i`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped lp ENNReal Uniformity

namespace TopologyByExample.ErdosNormExtension

open CompleteErdosSpace

/-- An entourage of `(ℕ → ℝ) × ℝ` contains every pair agreeing in the second component and in
all sufficiently early coordinates. -/
theorem exists_cylinder_subset_of_mem_uniformity {V : Set (((ℕ → ℝ) × ℝ) × ((ℕ → ℝ) × ℝ))}
    (hV : V ∈ 𝓤 ((ℕ → ℝ) × ℝ)) :
    ∃ N, ∀ p q : (ℕ → ℝ) × ℝ, (∀ n < N, p.1 n = q.1 n) → p.2 = q.2 → (p, q) ∈ V := by
  let A : ℕ → Set (((ℕ → ℝ) × ℝ) × ((ℕ → ℝ) × ℝ)) :=
    fun N ↦ {pq | (∀ n < N, pq.1.1 n = pq.2.1 n) ∧ pq.1.2 = pq.2.2}
  have hA : Antitone A := fun N M hNM pq hpq ↦ ⟨fun n hn ↦ hpq.1 n (by omega), hpq.2⟩
  have hdiag {β : Type} [UniformSpace β]
      (h : ((ℕ → ℝ) × ℝ) × ((ℕ → ℝ) × ℝ) → β × β) (S : Set (((ℕ → ℝ) × ℝ) × ((ℕ → ℝ) × ℝ)))
      (hS : ∀ pq ∈ S, (h pq).1 = (h pq).2) : 𝓟 S ≤ comap h (𝓤 β) := by
    intro s hs
    obtain ⟨U, hU, hUs⟩ := mem_comap.mp hs
    apply mem_principal.mpr
    intro pq hpq
    apply hUs
    change h pq ∈ U
    rw [← Prod.mk.eta (p := h pq), hS pq hpq]
    exact refl_mem_uniformity hU
  have hle : (⨅ N, 𝓟 (A N)) ≤ 𝓤 ((ℕ → ℝ) × ℝ) := by
    rw [uniformity_prod, Pi.uniformity]
    refine le_inf ?_ ?_
    · rw [comap_iInf]
      refine le_iInf fun i ↦ ?_
      rw [comap_comap]
      exact iInf_le_of_le (i + 1) (hdiag _ _ fun pq hpq ↦ hpq.1 i (by omega))
    · exact iInf_le_of_le 0 (hdiag _ _ fun pq hpq ↦ hpq.2)
  obtain ⟨N, -, hN⟩ := (hasBasis_iInf_principal hA.directed_ge).mem_iff.mp (hle hV)
  exact ⟨N, fun p q h1 h2 ↦ hN ⟨h1, h2⟩⟩

/-- The original points are embedded in the extension. -/
theorem isEmbedding_ofErdos : IsEmbedding ofErdos :=
  (IsEmbedding.subtypeVal.of_comp_iff).mp isEmbedding_embed

/-- The original points fill the complement of the adjoined point. -/
def puncture : CompleteErdosSpace ≃ₜ {z : ErdosNormExtension // z ≠ point} :=
  IsEmbedding.toHomeomorphOfSurjective
    (f := fun x ↦ ⟨ofErdos x, ofErdos_ne_point x⟩)
    ((IsEmbedding.subtypeVal.of_comp_iff).mp isEmbedding_ofErdos)
    (fun z ↦ by
      obtain h | ⟨x, hx⟩ := eq_point_or_mem_range z.val
      · exact (z.property h).elim
      · exact ⟨x, Subtype.ext hx⟩)

/-- The punctured identification sends a point to its original copy. -/
@[simp] theorem puncture_apply (x : CompleteErdosSpace) :
    (puncture x).val = ofErdos x := rfl

/-- The inverse identification recovers the original point. -/
@[simp] theorem puncture_symm_ofErdos (x : CompleteErdosSpace) :
    puncture.symm ⟨ofErdos x, ofErdos_ne_point x⟩ = x :=
  puncture.symm_apply_eq.mpr rfl

open Classical in
/-- The extension of a self-map of complete dyadic Erdős space fixing the adjoined point. -/
def extendFun (T : CompleteErdosSpace → CompleteErdosSpace) (z : ErdosNormExtension) :
    ErdosNormExtension :=
  if h : z = point then point else ofErdos (T (puncture.symm ⟨z, h⟩))

/-- The extended map fixes the adjoined point. -/
@[simp] theorem extendFun_point (T : CompleteErdosSpace → CompleteErdosSpace) :
    extendFun T point = point := by
  simp [extendFun]

/-- The extended map acts as the given map on original points. -/
@[simp] theorem extendFun_ofErdos (T : CompleteErdosSpace → CompleteErdosSpace)
    (x : CompleteErdosSpace) : extendFun T (ofErdos x) = ofErdos (T x) := by
  simp [extendFun, ofErdos_ne_point]

/-- The extension of a continuous map that is the identity near the adjoined point is
continuous. -/
theorem continuous_extendFun {T : CompleteErdosSpace → CompleteErdosSpace} (hT : Continuous T)
    {O : Set ErdosNormExtension} (hO : IsOpen O) (hpO : point ∈ O)
    (hid : ∀ x, ofErdos x ∈ O → T x = x) : Continuous (extendFun T) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : z = point
  · subst hz
    have he : extendFun T =ᶠ[𝓝 point] id := by
      filter_upwards [hO.mem_nhds hpO] with w hw
      obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range w
      · simp
      · simp [hid x hw]
    exact continuousAt_id.congr he.symm
  · have ho : IsOpen {w : ErdosNormExtension | w ≠ point} := isOpen_ne
    have hc : ContinuousOn (extendFun T) {w | w ≠ point} := by
      rw [continuousOn_iff_continuous_domRestrict]
      have he : domRestrict {w | w ≠ point} (extendFun T) =
          fun w : {w : ErdosNormExtension // w ≠ point} ↦ ofErdos (T (puncture.symm w)) := by
        funext w
        have hw : w.val ≠ point := w.property
        simp [domRestrict, extendFun, hw]
      rw [he]
      exact continuous_ofErdos.comp (hT.comp puncture.symm.continuous)
    exact hc.continuousAt (ho.mem_nhds hz)

/-- A homeomorphism of complete dyadic Erdős space that is the identity near the adjoined
point extends to a homeomorphism of the extension fixing that point. -/
def extend (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace) {O : Set ErdosNormExtension}
    (hO : IsOpen O) (hpO : point ∈ O) (hid : ∀ x, ofErdos x ∈ O → T x = x) :
    ErdosNormExtension ≃ₜ ErdosNormExtension where
  toFun := extendFun T
  invFun := extendFun T.symm
  left_inv z := by
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · simp
    · simp
  right_inv z := by
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
    · simp
    · simp
  continuous_toFun := continuous_extendFun T.continuous hO hpO hid
  continuous_invFun := continuous_extendFun T.symm.continuous hO hpO fun x hx ↦ by
    rw [Homeomorph.symm_apply_eq, hid x hx]

/-- The extended homeomorphism fixes the adjoined point. -/
@[simp] theorem extend_point (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    {O : Set ErdosNormExtension} (hO : IsOpen O) (hpO : point ∈ O)
    (hid : ∀ x, ofErdos x ∈ O → T x = x) : extend T hO hpO hid point = point :=
  extendFun_point T

/-- The extended homeomorphism acts as the given one on original points. -/
@[simp] theorem extend_ofErdos (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    {O : Set ErdosNormExtension} (hO : IsOpen O) (hpO : point ∈ O)
    (hid : ∀ x, ofErdos x ∈ O → T x = x) (x : CompleteErdosSpace) :
    extend T hO hpO hid (ofErdos x) = ofErdos (T x) :=
  extendFun_ofErdos T x

/-- Each coordinate is continuous on the extension. -/
theorem continuous_coordinate (n : ℕ) : Continuous fun z : ErdosNormExtension ↦ z.val.1 n :=
  (continuous_apply n).comp (continuous_fst.comp continuous_subtypeVal)

/-- The neighbourhood of the adjoined point where the `p`-th coordinate is below `c`. -/
theorem isOpen_coordinate_lt (p : ℕ) (c : ℝ) :
    IsOpen {z : ErdosNormExtension | |z.val.1 p| < c} :=
  isOpen_lt (continuous_abs.comp (continuous_coordinate p)) continuous_const

/-- A conditional swap guarded in the coordinate `p` is the identity near the adjoined point. -/
theorem condSwap_eq_self_of_coordinate_lt {p q m n : ℕ} {x : CompleteErdosSpace}
    (hx : |x.val p| < min ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)) : condSwap p q m n x = x := by
  apply condSwap_of_notMem
  have hm : (0 : ℝ) < (1 / 2) ^ m := by positivity
  have hn : (0 : ℝ) < (1 / 2) ^ n := by positivity
  rintro (⟨h, _⟩ | ⟨h, _⟩) <;> rw [h] at hx
  · rw [abs_of_pos hm] at hx
    exact (min_le_left _ _).not_gt hx
  · rw [abs_of_pos hn] at hx
    exact (min_le_right _ _).not_gt hx

/-- The extension of the conditional swap of the coordinates `p` and `q`. -/
def extendCondSwap (p q m n : ℕ) : ErdosNormExtension ≃ₜ ErdosNormExtension :=
  extend (condSwap p q m n) (isOpen_coordinate_lt p (min ((1 / 2 : ℝ) ^ m) ((1 / 2 : ℝ) ^ n)))
    (by
      change |(0 : ℕ → ℝ) p| < _
      simp only [Pi.zero_apply, abs_zero]
      positivity)
    (fun _ hx ↦ condSwap_eq_self_of_coordinate_lt hx)

/-- The extended conditional swap acts as the swap on original points. -/
@[simp] theorem extendCondSwap_ofErdos (p q m n : ℕ) (x : CompleteErdosSpace) :
    extendCondSwap p q m n (ofErdos x) = ofErdos (condSwap p q m n x) :=
  extend_ofErdos _ _ _ _ x

/-- The extended conditional swap fixes the adjoined point. -/
@[simp] theorem extendCondSwap_point (p q m n : ℕ) :
    extendCondSwap p q m n point = point :=
  extend_point _ _ _ _

/-- The Erdős norm-graph extension does not have a compact-open topological homeomorphism
group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup ErdosNormExtension := by
  let x₀ := geometricPoint
  have hx₀ (n : ℕ) : (ofErdos x₀).val.1 n = (1 / 2 : ℝ) ^ n := geometricPoint_apply n
  refine HomeoGroups.not_compactOpenHomeoGroup_of_uniform_composition IsInducing.subtypeVal
    (ofErdos x₀) (W := {z | 1 / 2 < z.val.1 0})
    (isOpen_lt continuous_const (continuous_coordinate 0)) (by
      change 1 / 2 < (ofErdos x₀).val.1 0
      rw [hx₀]
      norm_num) ?_
  intro K hK V hV
  obtain ⟨N, hN⟩ := exists_cylinder_subset_of_mem_uniformity hV
  set i := N + 1 with hi
  set a : ℝ := (1 / 2) ^ i with ha
  have ha_pos : 0 < a := by positivity
  have ha_half : a ≤ 1 / 2 := by
    calc a = (1 / 2) ^ N * (1 / 2) := by rw [ha, hi, pow_succ]
      _ ≤ 1 * (1 / 2) := by
        gcongr
        exact pow_le_one₀ (by norm_num) (by norm_num)
      _ = 1 / 2 := one_mul _
  -- The points of `K` with first coordinate `1` or `a` form a compact family.
  let K' : Set ErdosNormExtension := K ∩ {z | z.val.1 0 = 1 ∨ z.val.1 0 = a}
  have hK' : IsCompact K' := hK.inter_right
    ((isClosed_eq (continuous_coordinate 0) continuous_const).union
      (isClosed_eq (continuous_coordinate 0) continuous_const))
  let S : Set {z : ErdosNormExtension // z ≠ point} := Subtype.val ⁻¹' K'
  have hS : IsCompact S := by
    apply Subtype.isCompact_iff.mpr
    change IsCompact (Subtype.val '' (Subtype.val ⁻¹' K'))
    rwa [image_preimage_eq_inter_range, Subtype.range_coe_subtype, inter_eq_left.mpr]
    rintro z ⟨_, hz⟩ rfl
    change (0 : ℕ → ℝ) 0 = 1 ∨ (0 : ℕ → ℝ) 0 = a at hz
    simp only [Pi.zero_apply] at hz
    rcases hz with h | h
    · norm_num at h
    · linarith
  have hC : IsCompact (puncture.symm '' S) := hS.image puncture.symm.continuous
  obtain ⟨N', hN'⟩ := exists_coordinate_lt_of_isCompact hC (show 0 < a / 2 by positivity)
  set j := max N' (i + 1) with hj
  have hij : i < j := by omega
  have hj0 : j ≠ 0 := by omega
  have hi0 : i ≠ 0 := by omega
  let g := extendCondSwap i j i j
  let f := extendCondSwap 0 j 0 i
  refine ⟨g, f, ?_, ?_, ?_⟩
  · intro k _
    apply hN
    · intro n hn
      obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
      · simp [g]
      · rw [show g (ofErdos c) = ofErdos (condSwap i j i j c) from
          extendCondSwap_ofErdos _ _ _ _ c]
        change (condSwap i j i j c).val n = c.val n
        by_cases hc : c ∈ swapGuard i j ((1 / 2 : ℝ) ^ i) ((1 / 2 : ℝ) ^ j)
        · rw [condSwap_apply_of_mem hc, Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)]
        · rw [condSwap_of_notMem hc]
    · obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
      · simp [g]
      · rw [show g (ofErdos c) = ofErdos (condSwap i j i j c) from
          extendCondSwap_ofErdos _ _ _ _ c]
        change ‖(condSwap i j i j c).val‖ = ‖c.val‖
        exact norm_condSwap i j i j c
  · intro k hk
    have hfk : f k = k := by
      obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range k
      · simp [f]
      · change extendCondSwap 0 j 0 i (ofErdos c) = ofErdos c
        rw [extendCondSwap_ofErdos]
        congr 1
        apply condSwap_of_notMem
        intro hc
        have h0 : c.val 0 = 1 ∨ c.val 0 = a := by
          rcases hc with ⟨h, _⟩ | ⟨h, _⟩
          · left; rw [h, pow_zero]
          · right; rw [h]
        have hcC : c ∈ puncture.symm '' S :=
          ⟨⟨ofErdos c, ofErdos_ne_point c⟩, ⟨hk, h0⟩, puncture_symm_ofErdos c⟩
        have hsmall := hN' c hcC j (le_max_left _ _)
        rcases hc with ⟨_, h⟩ | ⟨_, h⟩
        · rw [h, ← ha, abs_of_pos ha_pos] at hsmall
          linarith
        · rw [h, pow_zero, abs_one] at hsmall
          linarith
    rw [hfk]
    exact refl_mem_uniformity hV
  · -- The composite replaces the first coordinate of `x₀` by `a`.
    have hgx : x₀ ∈ swapGuard i j ((1 / 2 : ℝ) ^ i) ((1 / 2 : ℝ) ^ j) :=
      Or.inl ⟨geometricPoint_apply i, geometricPoint_apply j⟩
    set y := condSwap i j i j x₀ with hy
    have hy0 : y.val 0 = 1 := by
      rw [hy, condSwap_apply_of_mem hgx, Equiv.swap_apply_of_ne_of_ne (Ne.symm hi0)
        (Ne.symm hj0)]
      simp [x₀]
    have hyj : y.val j = a := by
      rw [hy, condSwap_apply_of_mem hgx, Equiv.swap_apply_right]
      simp [x₀, ha]
    have hfy : y ∈ swapGuard 0 j ((1 / 2 : ℝ) ^ 0) ((1 / 2 : ℝ) ^ i) :=
      Or.inl ⟨by rw [hy0, pow_zero], by rw [hyj]⟩
    set w := condSwap 0 j 0 i y with hw
    have hw0 : w.val 0 = a := by
      rw [hw, condSwap_apply_of_mem hfy, Equiv.swap_apply_left, hyj]
    have hfg : f (g (ofErdos x₀)) = ofErdos w := by
      simp [f, g, hw, hy]
    rw [hfg]
    change ¬ 1 / 2 < w.val 0
    rw [hw0]
    linarith

end TopologyByExample.ErdosNormExtension

end

end _Consolidated_026

-- Source: TopologyByExample.Spaces.ErdosProfile
section _Consolidated_027

/-!
# The property profile of complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.CompleteErdos

/-- The coordinate map into the product of the coordinate alphabet. -/
def coordinateMap (x : CompleteErdos) : ℕ → coordinates := fun i ↦ ⟨x.val i, x.property i⟩

/-- The coordinate map is continuous, though it does not induce the norm topology. -/
theorem continuous_coordinateMap : Continuous coordinateMap :=
  continuous_pi fun i ↦ (continuous_coordinate i).subtype_mk _

/-- The coordinate map is injective. -/
theorem coordinateMap_injective : Function.Injective coordinateMap := by
  intro x y h
  apply Subtype.ext
  apply lp.ext
  funext i
  exact congrArg Subtype.val (congrFun h i)

instance : TotallySeparatedSpace CompleteErdos := by
  have : ZeroDimensionalSpace coordinates := countable_coordinates.zeroDimensionalSpace
  exact totallySeparatedSpace_of_injective continuous_coordinateMap coordinateMap_injective

/-- Complete Erdős space has cardinality continuum. -/
theorem cardinal_mk : #CompleteErdos = 𝔠 := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨f, _, _, hf⟩ := (PerfectSpace.univ_perfect (α := CompleteErdos)).exists_nat_bool_injection
    (show (univ : Set CompleteErdos).Nonempty from Set.univ_nonempty)
  have h := Cardinal.mk_le_of_injective hf
  simpa [Cardinal.mk_arrow] using h

/-- Complete Erdős space has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint CompleteErdos := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact not_isOpen_singleton x hx

end TopologyByExample.CompleteErdos

end
end

end _Consolidated_027
