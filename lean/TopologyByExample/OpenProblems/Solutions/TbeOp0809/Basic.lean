/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import TopologyByExample.Spaces.OmegaOne

/-!
# Wijsman subspaces on a separated set

In the Wijsman topology we retain all distance probes in the ambient space. Only the
sets being probed are restricted to a separated family of points. The finite tests below
are a variant of the window construction for TBE-OP-2247 with explicit rational margins.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2

/-- Indexing a uniformly separated subset. -/
structure Spaced (I X : Type) [MetricSpace X] where
  /-- Locations in the metric space. -/
  pt : I → X
  /-- Uniform positive lower bound on distance between distinct indices. -/
  sep : ∃ ε : ℝ, 0 < ε ∧ Pairwise fun i j ↦ ε ≤ dist (pt i) (pt j)

/-- A test in the ambient space with a positive buffer. -/
structure Probe (X : Type) where
  /-- Test centre. -/
  x : X
  /-- Inner radius. -/
  r : ℚ
  /-- Outer radius. -/
  s : ℚ
  /-- There is room between the two bounds. -/
  gap : (r : ℝ) < s

variable {X I : Type} [MetricSpace X]

/-- Points close to the centre. -/
@[expose] def near (f : Spaced I X) (p : Probe X) := {i | dist p.x (f.pt i) ≤ p.r}

/-- A slightly larger trace. -/
@[expose] def trace (f : Spaced I X) (p : Probe X) := {i | dist p.x (f.pt i) < p.s}

/-- The inner trace is contained in the outer trace. -/
theorem near_sub (f : Spaced I X) (p : Probe X) : near f p ⊆ trace f p :=
  fun _ h ↦ lt_of_le_of_lt h p.gap

/-- Distinct indices give distinct points. -/
theorem Spaced.inj (f : Spaced I X) : Injective f.pt := by
  obtain ⟨ε, hε, h⟩ := f.sep
  intro i j hij
  by_contra ne
  exact hε.not_ge (by simpa [hij] using h ne)

/-- Every subset of the indexed family is closed in the ambient space. -/
theorem Spaced.closed (f : Spaced I X) (A : Set I) : IsClosed (f.pt '' A) := by
  obtain ⟨ε, hε, h⟩ := f.sep
  apply Metric.isClosed_of_pairwise_le_dist hε
  rintro _ ⟨i, _, rfl⟩ _ ⟨j, _, rfl⟩ ne
  exact h (ne ∘ congrArg f.pt)

/-- A nonempty part of the separated set, with the relative Wijsman topology. -/
@[ext] structure Spot (f : Spaced I X) where
  /-- Indices present. -/
  s : Set I
  /-- At least one point occurs. -/
  ne : s.Nonempty

variable {f : Spaced I X}

/-- Equip the underlying set of the hyperspace with the Wijsman topology. -/
local instance wTop : TopologicalSpace (VietorisHyperspace X) := wijsmanTopology X

/-- Realization as a nonempty closed subset of the ambient space. -/
def realize (A : Spot f) : VietorisHyperspace X :=
  ⟨f.pt '' A.s, f.closed A.s, A.ne.image _⟩

/-- The relative Wijsman topology with every ambient probe. -/
instance : TopologicalSpace (Spot f) := induced realize (wijsmanTopology X)

/-- Distance to a varying nonempty closed set is a Wijsman coordinate. -/
theorem eval_cont (x : X) :
    Continuous[wijsmanTopology X, _] (fun A : VietorisHyperspace X ↦ infDist x A.val) := by
  have h : Continuous (fun A : VietorisHyperspace X ↦ fun y ↦ sInf (dist y '' A.val)) :=
    continuous_induced_dom
  exact ((continuous_apply x).comp h).congr fun A ↦
    (isGLB_infDist A.property.2).csInf_eq (A.property.2.image _)

/-- Restricting a distance coordinate to the indexed family preserves continuity. -/
theorem spot_cont (x : X) :
    Continuous (fun A : Spot f ↦ infDist x (f.pt '' A.s)) :=
  (eval_cont x).comp (continuous_induced_dom (f := realize))

/-- All nonempty subsets of the indexed family form a closed Wijsman subspace. -/
theorem closed_spots (f : Spaced I X) [Nonempty I] :
    @IsClosedEmbedding _ _ _ (wijsmanTopology X) (realize (f := f)) := by
  refine ⟨⟨⟨rfl⟩, ?_⟩, ?_⟩
  · intro A B h
    exact Spot.ext (Set.image_injective.mpr f.inj (congrArg Subtype.val h))
  have hc : IsClosed (range f.pt) := by simpa using f.closed univ
  have he : range (realize (f := f)) =
      ⋂ x : X, {A : VietorisHyperspace X | infDist x (range f.pt) ≤ infDist x A.val} := by
    ext A
    constructor
    · rintro ⟨B, rfl⟩
      refine mem_iInter.mpr fun x ↦ (le_infDist (realize B).property.2).mpr ?_
      rintro _ ⟨i, _, rfl⟩
      exact infDist_le_dist_of_mem (mem_range_self i)
    · intro h
      have sub : A.val ⊆ range f.pt := by
        intro x hx
        apply (hc.mem_iff_infDist_zero (range_nonempty f.pt)).mpr
        exact le_antisymm ((mem_iInter.mp h x).trans (infDist_zero_of_mem hx).le)
          infDist_nonneg
      have im := image_preimage_eq_of_subset sub
      have hn : (f.pt ⁻¹' A.val).Nonempty :=
        Set.image_nonempty.mp (im.symm ▸ A.property.2)
      exact ⟨⟨_, hn⟩, Subtype.ext im⟩
  rw [he]
  exact isClosed_iInter fun x ↦ isClosed_le continuous_const (eval_cont x)

/-- Normality passes to this closed subspace. -/
theorem normal_spots (f : Spaced I X) [Nonempty I]
    (hn : @NormalSpace (VietorisHyperspace X) (wijsmanTopology X)) :
    NormalSpace (Spot f) :=
  (closed_spots f).normalSpace

/-- Containing a given indexed point is a closed condition. -/
theorem closed_bit (i : I) : IsClosed {A : Spot f | i ∈ A.s} := by
  have e : {A : Spot f | i ∈ A.s} = {A | infDist (f.pt i) (f.pt '' A.s) = 0} := by
    ext A
    change i ∈ A.s ↔ infDist _ _ = 0
    rw [← (f.closed A.s).mem_iff_infDist_zero (A.ne.image f.pt)]
    exact (f.inj.mem_set_image).symm
  rw [e]
  exact isClosed_eq (spot_cont _) continuous_const

/-- Omitting a given indexed point is a closed condition as well. -/
theorem closed_miss (i : I) : IsClosed {A : Spot f | i ∉ A.s} := by
  obtain ⟨ε, hε, h⟩ := f.sep
  have e : {A : Spot f | i ∉ A.s} = {A | ε ≤ infDist (f.pt i) (f.pt '' A.s)} := by
    ext A
    change i ∉ A.s ↔ ε ≤ infDist _ _
    constructor
    · intro hi
      apply (le_infDist (A.ne.image f.pt)).mpr
      rintro _ ⟨j, hj, rfl⟩
      exact h (fun he ↦ hi (he.symm ▸ hj))
    · intro he hi
      exact hε.not_ge (he.trans (infDist_zero_of_mem (mem_image_of_mem f.pt hi)).le)
  rw [e]
  exact isClosed_le continuous_const (spot_cont _)

/-- An arbitrary conjunction of closed conditions is closed. -/
theorem closed_all {Z : Type} [TopologicalSpace Z] {J : Sort*} {p : Z → J → Prop}
    (h : ∀ j, IsClosed {z | p z j}) : IsClosed {z | ∀ j, p z j} := by
  rw [ofPred_forall (fun j z ↦ p z j)]
  exact isClosed_iInter h

/-- Two closed conditions can be imposed together. -/
theorem closed_and {Z : Type} [TopologicalSpace Z] {p q : Z → Prop}
    (h : IsClosed {z | p z}) (k : IsClosed {z | q z}) :
    IsClosed {z | p z ∧ q z} := h.inter k

/-- An implication is closed if the premise is open and the conclusion closed. -/
theorem closed_imp {Z : Type} [TopologicalSpace Z] {p q : Z → Prop}
    (h : IsClosed {z | ¬p z}) (k : IsClosed {z | q z}) :
    IsClosed {z | p z → q z} := by
  simp only [imp_iff_not_or]
  exact h.union k

/-- Sufficient tests for an open neighborhood. -/
structure Tests (A : Spot f) (U : Set (Spot f)) where
  /-- Positive witnesses. -/
  F : Set I
  /-- Finitely many hits. -/
  fin : F.Finite
  /-- True at the specified point. -/
  sub : F ⊆ A.s
  /-- Negative tests. -/
  T : Finset (Probe X)
  /-- Negative tests have a uniform buffer at this point. -/
  safe : ∀ p ∈ T, (p.s : ℝ) < infDist p.x (f.pt '' A.s)
  /-- The tests indeed suffice. -/
  capture : ∀ B : Spot f, F ⊆ B.s → (∀ p ∈ T, Disjoint (near f p) B.s) → B ∈ U

/-- A finite set of witnesses and finitely many buffered tests suffice locally. -/
theorem getTests {U : Set (Spot f)} (hu : IsOpen U) {A : Spot f} (ha : A ∈ U) :
    Nonempty (Tests A U) := by
  classical
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
  let d (A : Spot f) (x : X) := infDist x (f.pt '' A.s)
  have eq (B : Spot f) (x : X) : sInf (dist x '' (realize B).val) = d B x :=
    (isGLB_infDist (realize B).property.2).csInf_eq ((realize B).property.2.image _)
  have mem (B : Spot f) : d B ∈ W ↔ realize B ∈
      (fun C : VietorisHyperspace X ↦ fun x ↦ sInf (dist x '' C.val)) ⁻¹' W := by
    simp only [mem_preimage, eq]
  obtain ⟨J, G, hg, hsub⟩ := isOpen_pi_iff.mp hw (d A) ((mem A).mpr ha)
  have aux (i : ↥J) : ∃ j : I, ∃ p : Probe X, p.x = i.val ∧ j ∈ A.s ∧
      (p.s : ℝ) < d A i ∧ ∀ z : ℝ, p.r ≤ z → z ≤ dist i.val (f.pt j) → z ∈ G i := by
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hg i i.property).1 _ (hg i i.property).2
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn (sub_lt_self (d A i) hδ)
    obtain ⟨s, hs, hs'⟩ := exists_rat_btwn hr'
    obtain ⟨_, ⟨j, hj, rfl⟩, hdist⟩ := (infDist_lt_iff (A.ne.image f.pt)).mp
      (lt_add_of_pos_right (d A i) hδ)
    refine ⟨j, ⟨i, r, s, hs⟩, rfl, hj, hs', fun z hz hz' ↦ hball ?_⟩
    change (r : ℝ) ≤ z at hz
    rw [mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  choose j p hp hj hs hcap using aux
  refine ⟨⟨range j, finite_range _, ?_, Finset.univ.image p, ?_, ?_⟩⟩
  · rintro _ ⟨i, rfl⟩
    exact hj i
  · intro q hq
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hq
    rw [hp]
    exact hs i
  · intro B hB hT
    apply (mem B).mp
    apply hsub
    intro x hx
    let i : ↥J := ⟨x, hx⟩
    apply hcap i
    · apply (le_infDist (B.ne.image f.pt)).mpr
      rintro _ ⟨k, hk, rfl⟩
      have hn : k ∉ near f (p i) := fun h ↦
        disjoint_left.mp (hT _ (Finset.mem_image_of_mem p (Finset.mem_univ i))) h hk
      change ¬dist (p i).x (f.pt k) ≤ _ at hn
      rw [hp] at hn
      exact (not_le.mp hn).le
    · exact infDist_le_dist_of_mem (mem_image_of_mem _ (hB (mem_range_self i)))

variable {A : Spot f} {U : Set (Spot f)}

/-- The enlarged negative tests miss the current point. -/
theorem Tests.avoid (t : Tests A U) {p : Probe X} (hp : p ∈ t.T) :
    Disjoint (trace f p) A.s := by
  refine disjoint_left.mpr fun i hi ha ↦ ?_
  exact (lt_of_lt_of_le (t.safe p hp)
    (infDist_le_dist_of_mem (mem_image_of_mem f.pt ha))).not_ge (le_of_lt hi)

/-- Removing points while retaining the positive witnesses preserves membership. -/
theorem Tests.down (t : Tests A U) {B : Spot f} (hb : t.F ⊆ B.s)
    (hs : B.s ⊆ A.s) : B ∈ U :=
  t.capture B hb fun _ hp ↦ (t.avoid hp).mono (near_sub _ _) hs

/-- The negative tests alone define a neighborhood after a small tightening. -/
theorem Tests.lower (t : Tests A U) :
    ∃ V : Set (Spot f), IsOpen V ∧ A ∈ V ∧
      ∀ B ∈ V, ∀ p ∈ t.T, Disjoint (near f p) B.s := by
  refine ⟨⋂ p : ↥t.T, {B : Spot f | (p.val.s : ℝ) < infDist p.val.x (f.pt '' B.s)},
    isOpen_iInter_of_finite (fun _ ↦ isOpen_lt continuous_const (spot_cont _)),
    mem_iInter.mpr (fun p ↦ t.safe _ p.property), ?_⟩
  intro B hb p hp
  apply disjoint_left.mpr
  intro i hi h
  have hd : (p.s : ℝ) < dist p.x (f.pt i) :=
    lt_of_lt_of_le (mem_iInter.mp hb ⟨p, hp⟩) (infDist_le_dist_of_mem (mem_image_of_mem _ h))
  exact (p.gap.trans hd).not_ge hi

/-- The normality assumption, with probes from all of the ambient metric space. -/
abbrev WNormal (X : Type) [MetricSpace X] :=
  @NormalSpace (VietorisHyperspace X) (wijsmanTopology X)

/-- A small indexing type for the countable ordinals. -/
abbrev O := OmegaOne

/-- Countably many exclusions cannot exhaust an uncountable set. -/
theorem fresh {J : Type} {S T : Set J} (h : ¬ S.Countable) (k : T.Countable) :
    ∃ j ∈ S, j ∉ T :=
  not_subset.mp (fun sub ↦ h (k.mono sub))

/-- An uncountable set admits an injection from the countable ordinals. -/
theorem many {J : Type} {S : Set J} (h : ¬ S.Countable) :
    ∃ a : O → J, Injective a ∧ ∀ i, a i ∈ S := by
  open Cardinal Ordinal in
    have he : Cardinal.mk O ≤ Cardinal.mk S := by
      change #(ω₁ : Ordinal.{0}).ToType ≤ _
      rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.aleph_one_le_iff]
      exact lt_of_not_ge fun hle ↦ h (Cardinal.mk_le_aleph0_iff.mp hle)
    obtain ⟨e⟩ := he
    exact ⟨fun i ↦ (e i).val, Subtype.val_injective.comp e.injective,
      fun i ↦ (e i).property⟩

/-- The range of such an injection is uncountable. -/
theorem many_range {J : Type} {a : O → J} (h : Injective a) : ¬ (range a).Countable := by
  intro hc
  have sub : (univ : Set O) ⊆ a ⁻¹' range a := fun i _ ↦ ⟨i, rfl⟩
  exact not_countable_univ (Countable.mono sub (hc.preimage h))

/-- Countable ordinals can index uncountably many copies of each request. -/
theorem repeat_requests : Nonempty (O ≃ O × O) := by
  open Cardinal in
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk O)]

/-- At each stage prescribe a countable set to avoid at all later stages. -/
theorem select {J K : Type} (bad : J → Set K) (small : ∀ j, (bad j).Countable)
    (P : O → Set K → J → Prop) (step : ∀ i N, N.Countable → ∃ j, P i N j) :
    ∃ g : O → J, ∀ i, P i (⋃ k, ⋃ _ : k < i, bad (g k)) (g i) := by
  let hist (i : O) (g : ∀ k : O, k < i → J) := ⋃ k, ⋃ h : k < i, bad (g k h)
  have hc (i : O) (g : ∀ k : O, k < i → J) : (hist i g).Countable :=
    (OmegaOne.countable_Iio i).biUnion fun k h ↦ small (g k h)
  let F (i : O) (g : ∀ k : O, k < i → J) := (step i _ (hc i g)).choose
  let g := wellFounded_lt.fix F
  refine ⟨g, fun i ↦ ?_⟩
  have he : g i = F i (fun k _ ↦ g k) := wellFounded_lt.fix_eq F i
  exact he.symm ▸ (step i _ (hc i (fun k _ ↦ g k))).choose_spec

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809
