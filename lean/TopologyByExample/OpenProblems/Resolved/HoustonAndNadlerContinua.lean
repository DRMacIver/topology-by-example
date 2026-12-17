/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Piecewise
import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Subpath
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.PseudoArcNotPseudoContractible
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle053
public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer019
public import TopologyByExample.Theorems.Consolidated.SobolewskiContinuumPart02
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.Consolidated.TbeOp4000Part02
public import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinuaPart01
public import TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinuaPart03

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinua`

Split from `TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinua`
(6 open-problem solution section(s)) for parallel compilation.

This file was refactored by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SobolewskiContinuum/General.lean
section _Consolidated_002

/-!
# Unique arcs: general tools

Model-independent lemmas used to show that a concrete model of the continuum of
M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum without the fixed point
property*, Fund. Math. 228 (2015), 81–86) is uniquely arcwise connected.

A set `S` is `ArcUnique` if any two injective paths in `S` with the same endpoints have the same
range. We prove:

* `arcUnique_union`: gluing two arc-unique sets `T'` and `E` meeting in one point `e`, under a
  local condition saying that a path cannot leave `E \ {e}` or `T' \ {e}` except through `e`;
* `arcUnique_of_injOn`: a set on which a continuous real function is injective is arc-unique;
* `arcUnique_of_stages`, `injectivelyPathConnectedSpace_iUnion_of_monotone`: passage to increasing
unions;
* `isUniquelyArcwiseConnected_of`: the bridge to the catalogue notion;
* `connectedSpace_of_epsMaps`: a compact metric space admitting `ε`-maps onto `[0, 1]` for every
  `ε > 0` is connected (by the library's `HasIntervalMaps.connectedSpace`).

These are standard facts of continuum theory; except for the last, the arguments are the agents'
own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

variable {X : Type*} [TopologicalSpace X]

/-- Injective paths in `S` with the same endpoints have the same range. -/
def ArcUnique (S : Set X) : Prop :=
  ∀ (x y : X) (γ δ : Path x y), Function.Injective γ → Function.Injective δ →
    range γ ⊆ S → range δ ⊆ S → range γ = range δ

/-- A subpath of an injective path between distinct parameters is injective. -/
theorem injective_subpath {a b : X} (γ : Path a b) (hγ : Function.Injective γ) {s t : I}
    (hst : s ≠ t) : Function.Injective (γ.subpath s t) := by
  intro u v h
  change γ (Icc.convexComb s t u) = γ (Icc.convexComb s t v) at h
  have h' := congrArg Subtype.val (hγ h)
  rw [Icc.coe_convexComb, Icc.coe_convexComb] at h'
  have hst' : (t : ℝ) - s ≠ 0 := sub_ne_zero.mpr fun h ↦ hst (Subtype.ext h.symm)
  have : ((u : ℝ) - v) * ((t : ℝ) - s) = 0 := by linear_combination h'
  exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hst'))

/-- The reverse of an injective path is injective. -/
theorem injective_symm {a b : X} (γ : Path a b) (hγ : Function.Injective γ) :
    Function.Injective γ.symm := fun _ _ h ↦
  unitInterval.symm_bijective.injective (hγ h)

section Gluing

variable {A B U : Set X} {e : X}

/-- Gluing data: `A` and `B` meet exactly in `e`, and a path in `A ∪ B` passing through a point
of `A \ {e}` (resp. `B \ {e}`) stays in `A` (resp. `B`) near that parameter. -/
def GlueData (A B : Set X) (e : X) : Prop :=
  A ∩ B = {e} ∧
    (∀ γ : C(I, X), range γ ⊆ A ∪ B → ∀ t, γ t ∈ A \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ A) ∧
    (∀ γ : C(I, X), range γ ⊆ A ∪ B → ∀ t, γ t ∈ B \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ B)

/-- Gluing data is symmetric. -/
theorem GlueData.symm (g : GlueData A B e) : GlueData B A e :=
  ⟨by rw [inter_comm]; exact g.1, fun γ hγ ↦ g.2.2 γ (by rwa [union_comm]),
    fun γ hγ ↦ g.2.1 γ (by rwa [union_comm])⟩

/-- The glued point lies in both sets. -/
theorem GlueData.mem_left (g : GlueData A B e) : e ∈ A :=
  (g.1.symm ▸ mem_singleton e : e ∈ A ∩ B).1

/-- A point of both sets is the glued point. -/
theorem GlueData.eq_of_mem (g : GlueData A B e) {z : X} (ha : z ∈ A) (hb : z ∈ B) : z = e := by
  have : z ∈ A ∩ B := ⟨ha, hb⟩
  rwa [g.1] at this

/-- Under the local condition, the parameters sent into `A \ {e}` form an open set. -/
theorem isOpen_preimage_diff [T1Space X] (γ : C(I, X)) (hγ : range γ ⊆ U)
    (hA : ∀ γ : C(I, X), range γ ⊆ U → ∀ t, γ t ∈ A \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ A) :
    IsOpen (γ ⁻¹' (A \ {e})) := by
  rw [isOpen_iff_mem_nhds]
  intro t ht
  have h2 : ∀ᶠ t' in 𝓝 t, γ t' ≠ e := γ.continuous.continuousAt.eventually_ne ht.2
  exact ((hA γ hγ t ht).and h2).mono fun t' h ↦ ⟨h.1, h.2⟩

/-- A preconnected set of parameters avoiding `e` is sent entirely into `A` or into `B`. -/
theorem GlueData.piece [T1Space X] (g : GlueData A B e)
    (γ : C(I, X)) (hγ : range γ ⊆ A ∪ B) {S : Set I} (hS : IsPreconnected S)
    (he : ∀ t ∈ S, γ t ≠ e) : (∀ t ∈ S, γ t ∈ A) ∨ (∀ t ∈ S, γ t ∈ B) := by
  have hdisj : Disjoint (γ ⁻¹' (A \ {e})) (γ ⁻¹' (B \ {e})) := by
    rw [Set.disjoint_left]
    rintro t ⟨ha, hne⟩ ⟨hb, -⟩
    exact hne (g.eq_of_mem ha hb)
  have hsub : S ⊆ γ ⁻¹' (A \ {e}) ∪ γ ⁻¹' (B \ {e}) := by
    intro t ht
    rcases hγ (mem_range_self t) with h | h
    · exact Or.inl ⟨h, he t ht⟩
    · exact Or.inr ⟨h, he t ht⟩
  rcases hS.subset_or_subset (isOpen_preimage_diff γ hγ g.2.1) (isOpen_preimage_diff γ hγ g.2.2)
    hdisj hsub with h | h
  · exact Or.inl fun t ht ↦ (h ht).1
  · exact Or.inr fun t ht ↦ (h ht).1

variable {x y : X}

/-- Before a parameter sent to `e`, an injective path starting in `A` stays in `A`. -/
theorem GlueData.left_side [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hγ : Function.Injective γ) (hr : range γ ⊆ A ∪ B) (hx : x ∈ A) {c : I} (hc : γ c = e) :
    ∀ t ≤ c, γ t ∈ A := by
  have hne : ∀ t, t ≠ c → γ t ≠ e := fun t ht h ↦ ht (hγ (h.trans hc.symm))
  rcases g.piece γ.toContinuousMap hr isPreconnected_Iio (fun t ht ↦ hne t (ne_of_lt ht))
    with h | h
  · intro t ht
    rcases eq_or_lt_of_le ht with rfl | ht
    · exact hc ▸ g.mem_left
    · exact h t ht
  · intro t ht
    rcases eq_or_lt_of_le ht with rfl | ht'
    · exact hc ▸ g.mem_left
    · have hx0 : γ 0 = e := g.eq_of_mem (by simpa using hx)
        (h 0 (lt_of_le_of_lt unitInterval.nonneg' ht'))
      exact absurd (hγ (hc.trans hx0.symm)) (ne_of_gt (lt_of_le_of_lt unitInterval.nonneg' ht'))

/-- After a parameter sent to `e`, an injective path ending in `A` stays in `A`. -/
theorem GlueData.right_side [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hγ : Function.Injective γ) (hr : range γ ⊆ A ∪ B) (hy : y ∈ A) {c : I} (hc : γ c = e) :
    ∀ t, c ≤ t → γ t ∈ A := by
  have hne : ∀ t, t ≠ c → γ t ≠ e := fun t ht h ↦ ht (hγ (h.trans hc.symm))
  rcases g.piece γ.toContinuousMap hr isPreconnected_Ioi (fun t ht ↦ hne t (ne_of_gt ht))
    with h | h
  · intro t ht
    rcases eq_or_lt_of_le ht with rfl | ht
    · exact hc ▸ g.mem_left
    · exact h t ht
  · intro t ht
    rcases eq_or_lt_of_le ht with rfl | ht'
    · exact hc ▸ g.mem_left
    · have hy1 : γ 1 = e := g.eq_of_mem (by simpa using hy)
        (h 1 (lt_of_lt_of_le ht' unitInterval.le_one'))
      exact absurd (hγ (hc.trans hy1.symm)) (ne_of_lt (lt_of_lt_of_le ht' unitInterval.le_one'))

/-- An injective path in `A ∪ B` with both endpoints in `A` lies in `A`. -/
theorem GlueData.same_side [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hγ : Function.Injective γ) (hr : range γ ⊆ A ∪ B) (hx : x ∈ A) (hy : y ∈ A) :
    range γ ⊆ A := by
  rintro _ ⟨t, rfl⟩
  by_cases hc : ∃ c, γ c = e
  · obtain ⟨c, hc⟩ := hc
    rcases le_total t c with h | h
    · exact g.left_side γ hγ hr hx hc t h
    · exact g.right_side γ hγ hr hy hc t h
  · push Not at hc
    rcases g.piece γ.toContinuousMap hr isPreconnected_univ (fun t _ ↦ hc t) with h | h
    · exact h t trivial
    · exact absurd (g.eq_of_mem (by simpa using hx) (h 0 trivial)) (hc 0)

/-- An injective path in `A ∪ B` from a point of `A` to a point of `B` passes through `e`. -/
theorem GlueData.exists_eq [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hr : range γ ⊆ A ∪ B) (hx : x ∈ A) (hy : y ∈ B) : ∃ c, γ c = e := by
  by_contra hno
  push Not at hno
  rcases g.piece γ.toContinuousMap hr isPreconnected_univ (fun t _ ↦ hno t) with h | h
  · exact hno 1 (g.eq_of_mem (h 1 trivial) (by simpa using hy))
  · exact hno 0 (g.eq_of_mem (by simpa using hx) (h 0 trivial))

/-- For an injective path from `A` to `B` through `e` at time `c`, its part in `A` is the image
of `[0, c]`. -/
theorem GlueData.range_inter_eq [T1Space X] (g : GlueData A B e) (γ : Path x y)
    (hγ : Function.Injective γ) (hr : range γ ⊆ A ∪ B) (hx : x ∈ A) (hy : y ∈ B) {c : I}
    (hc : γ c = e) : range γ ∩ A = γ '' Icc 0 c := by
  ext z
  constructor
  · rintro ⟨⟨t, rfl⟩, hz⟩
    rcases le_or_gt t c with h | h
    · exact ⟨t, ⟨unitInterval.nonneg', h⟩, rfl⟩
    · have := g.eq_of_mem hz (g.symm.right_side γ hγ (by rwa [union_comm]) hy hc t h.le)
      exact absurd (hγ (this.trans hc.symm)) (ne_of_gt h)
  · rintro ⟨t, ⟨-, ht⟩, rfl⟩
    exact ⟨mem_range_self t, g.left_side γ hγ hr hx hc t ht⟩

/-- Two injective paths in `A ∪ B` from a point of `A` to a point of `B` have the same part in
`A`, when `A` is arc-unique. -/
theorem GlueData.range_inter_eq_range_inter [T1Space X] (g : GlueData A B e) (uA : ArcUnique A)
    (γ δ : Path x y) (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (hrγ : range γ ⊆ A ∪ B) (hrδ : range δ ⊆ A ∪ B) (hx : x ∈ A) (hy : y ∈ B) :
    range γ ∩ A = range δ ∩ A := by
  obtain ⟨c, hc⟩ := g.exists_eq γ hrγ hx hy
  obtain ⟨d, hd⟩ := g.exists_eq δ hrδ hx hy
  rw [g.range_inter_eq γ hγ hrγ hx hy hc, g.range_inter_eq δ hδ hrδ hx hy hd]
  by_cases hxe : x = e
  · have hc0 : c = 0 := hγ (hc.trans (hxe.symm.trans γ.source.symm))
    have hd0 : d = 0 := hδ (hd.trans (hxe.symm.trans δ.source.symm))
    subst hc0 hd0
    simp
  · have hc0 : (0 : I) ≠ c := fun h ↦ hxe (by rw [← hc, ← h, γ.source])
    have hd0 : (0 : I) ≠ d := fun h ↦ hxe (by rw [← hd, ← h, δ.source])
    rw [← γ.range_subpath_of_le 0 c unitInterval.nonneg',
      ← δ.range_subpath_of_le 0 d unitInterval.nonneg']
    have hsub : ∀ {a b : X} (p : Path a b) (s : I), Function.Injective p →
        p s = e → range p ⊆ A ∪ B → a ∈ A → b ∈ B → range (p.subpath 0 s) ⊆ A := by
      intro a b p s hp hs hpr ha hb
      rw [p.range_subpath_of_le 0 s unitInterval.nonneg', image_subset_iff]
      exact fun t ht ↦ g.left_side p hp hpr ha hs t ht.2
    exact uA (γ 0) (γ c) (γ.subpath 0 c) ((δ.subpath 0 d).cast (by simp) (by rw [hc, hd]))
      (injective_subpath γ hγ hc0) (injective_subpath δ hδ hd0)
      (hsub γ c hγ hc hrγ hx hy) (hsub δ d hδ hd hrδ hx hy)

/-- Two injective paths in `A ∪ B` from a point of `A` to a point of `B` have the same range. -/
theorem GlueData.range_eq_of_mixed [T1Space X] (g : GlueData A B e) (uA : ArcUnique A)
    (uB : ArcUnique B) (γ δ : Path x y) (hγ : Function.Injective γ)
    (hδ : Function.Injective δ) (hrγ : range γ ⊆ A ∪ B) (hrδ : range δ ⊆ A ∪ B) (hx : x ∈ A)
    (hy : y ∈ B) : range γ = range δ := by
  have hA := g.range_inter_eq_range_inter uA γ δ hγ hδ hrγ hrδ hx hy
  have hB := g.symm.range_inter_eq_range_inter uB γ.symm δ.symm
    (injective_symm γ hγ) (injective_symm δ hδ)
    (by rwa [Path.symm_range, union_comm]) (by rwa [Path.symm_range, union_comm]) hy hx
  rw [Path.symm_range, Path.symm_range] at hB
  rw [← inter_eq_left.mpr hrγ, ← inter_eq_left.mpr hrδ, inter_union_distrib_left,
    inter_union_distrib_left, hA, hB]

/-- **Gluing lemma.** Two arc-unique sets meeting in a single point `e`, glued so that paths can
pass from one to the other only through `e`, form an arc-unique set. -/
theorem arcUnique_union [T2Space X] {T' E : Set X} {e : X} (hTE : T' ∩ E = {e})
    (hE : ∀ γ : C(I, X), range γ ⊆ T' ∪ E → ∀ t, γ t ∈ E \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ E)
    (hT : ∀ γ : C(I, X), range γ ⊆ T' ∪ E → ∀ t, γ t ∈ T' \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ T')
    (h1 : ArcUnique T') (h2 : ArcUnique E) : ArcUnique (T' ∪ E) := by
  have g : GlueData T' E e := ⟨hTE, hT, hE⟩
  intro x y γ δ hγ hδ hrγ hrδ
  have hx : x ∈ T' ∪ E := hrγ ⟨0, γ.source⟩
  have hy : y ∈ T' ∪ E := hrγ ⟨1, γ.target⟩
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact h1 x y γ δ hγ hδ (g.same_side γ hγ hrγ hx hy) (g.same_side δ hδ hrδ hx hy)
  · exact g.range_eq_of_mixed h1 h2 γ δ hγ hδ hrγ hrδ hx hy
  · exact g.symm.range_eq_of_mixed h2 h1 γ δ hγ hδ (by rwa [union_comm])
      (by rwa [union_comm]) hx hy
  · exact h2 x y γ δ hγ hδ (g.symm.same_side γ hγ (by rwa [union_comm]) hx hy)
      (g.symm.same_side δ hδ (by rwa [union_comm]) hx hy)

end Gluing

/-- **Coordinate lemma.** A set on which some continuous real function is injective is
arc-unique: the arc between two of its points is cut out by an interval of values. -/
theorem arcUnique_of_injOn {π : X → ℝ} (hπ : Continuous π) {E : Set X} (hinj : Set.InjOn π E) :
    ArcUnique E := by
  have key : ∀ (x y : X) (γ δ : Path x y), Function.Injective γ → range γ ⊆ E →
      range δ ⊆ E → range γ ⊆ range δ := by
    intro x y γ δ hγ hrγ hrδ
    rintro _ ⟨t, rfl⟩
    have hfi : Function.Injective (π ∘ γ) := fun u v h ↦
      hγ (hinj (hrγ ⟨u, rfl⟩) (hrγ ⟨v, rfl⟩) h)
    have hfc : Continuous (π ∘ γ) := hπ.comp γ.continuous
    have hmem : π (γ t) ∈ uIcc (π x) (π y) := by
      rcases hfc.strictMono_of_inj hfi with h | h
      · have h0 := h.monotone (unitInterval.nonneg' : 0 ≤ t)
        have h1 := h.monotone (unitInterval.le_one' : t ≤ 1)
        simp only [Function.comp_apply, Path.source, Path.target] at h0 h1
        exact Set.Icc_subset_uIcc ⟨h0, h1⟩
      · have h0 := h.antitone (unitInterval.nonneg' : 0 ≤ t)
        have h1 := h.antitone (unitInterval.le_one' : t ≤ 1)
        simp only [Function.comp_apply, Path.source, Path.target] at h0 h1
        exact Set.Icc_subset_uIcc' ⟨h1, h0⟩
    have hdc : Continuous (π ∘ δ) := hπ.comp δ.continuous
    obtain ⟨s, hs⟩ : π (γ t) ∈ range (π ∘ δ) := by
      rcases le_total (π x) (π y) with hxy | hxy
      · rw [uIcc_of_le hxy] at hmem
        exact intermediate_value_univ 0 1 hdc (by simpa using hmem)
      · rw [uIcc_of_ge hxy] at hmem
        exact intermediate_value_univ 1 0 hdc (by simpa using hmem)
    exact ⟨s, hinj (hrδ ⟨s, rfl⟩) (hrγ ⟨t, rfl⟩) hs⟩
  intro x y γ δ hγ hδ hrγ hrδ
  exact (key x y γ δ hγ hrγ hrδ).antisymm (key x y δ γ hδ hrδ hrγ)

/-- Arc-uniqueness passes to a set whose paths all lie in one stage of an increasing sequence of
arc-unique sets. -/
theorem arcUnique_of_stages {T : ℕ → Set X} {Y : Set X} (hmono : Monotone T)
    (h : ∀ n, ArcUnique (T n))
    (hfin : ∀ γ : C(I, X), range γ ⊆ Y → ∃ n, range γ ⊆ T n) : ArcUnique Y := by
  intro x y γ δ hγ hδ hrγ hrδ
  obtain ⟨m, hm⟩ := hfin γ.toContinuousMap hrγ
  obtain ⟨n, hn⟩ := hfin δ.toContinuousMap hrδ
  exact h (max m n) x y γ δ hγ hδ (hm.trans (hmono (le_max_left m n)))
    (hn.trans (hmono (le_max_right m n)))

/-- An increasing union of injectively path connected sets is injectively path connected. -/
theorem injectivelyPathConnectedSpace_iUnion_of_monotone {T : ℕ → Set X} (hmono : Monotone T)
    (h : ∀ n, InjectivelyPathConnectedSpace (T n)) : InjectivelyPathConnectedSpace (⋃ n,
        T n : Set X) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp x.property
  obtain ⟨n, hn⟩ := mem_iUnion.mp y.property
  have hx : (x : X) ∈ T (max m n) := hmono (le_max_left m n) hm
  have hy : (y : X) ∈ T (max m n) := hmono (le_max_right m n) hn
  have hne : (⟨x, hx⟩ : T (max m n)) ≠ ⟨y, hy⟩ := fun h ↦
    hxy (Subtype.ext (by simpa using h))
  obtain ⟨p, hp⟩ := (h (max m n)).exists_injective_path _ _ hne
  let f : T (max m n) → (⋃ n, T n : Set X) := fun z ↦ ⟨z, mem_iUnion.mpr ⟨max m n, z.property⟩⟩
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  have hfi : Function.Injective f := fun u v h ↦ by
    have h' := congrArg Subtype.val h
    exact Subtype.ext h'
  exact ⟨(p.map hf).cast rfl rfl, hfi.comp hp⟩

/-- Arc-uniqueness of a set gives arc-uniqueness of the whole subspace. -/
theorem arcUnique_univ_subtype {S : Set X} (h : ArcUnique S) : ArcUnique (Set.univ : Set S) := by
  intro x y γ δ hγ hδ _ _
  have := h x y (γ.map continuous_subtypeVal) (δ.map continuous_subtypeVal)
    (Subtype.val_injective.comp hγ) (Subtype.val_injective.comp hδ)
    (by rintro _ ⟨t, rfl⟩; exact (γ t).property)
    (by rintro _ ⟨t, rfl⟩; exact (δ t).property)
  simp only [Path.map_coe, range_comp] at this
  exact Subtype.val_injective.image_injective this

/-- Bridge to the catalogue notion of a uniquely arcwise connected continuum. -/
theorem isUniquelyArcwiseConnected_of {Y : Type*} [TopologicalSpace Y] (hm : IsMetricContinuum Y)
    (ha : InjectivelyPathConnectedSpace Y) (hu : ArcUnique (Set.univ : Set Y)) :
    HoustonAndNadlerContinua.IsUniquelyArcwiseConnected Y := by
  have hpath : ∀ (x y : Y) (A : Set Y) (e : I ≃ₜ A), (e 0).val = x → (e 1).val = y →
      ∃ γ : Path x y, Function.Injective γ ∧ range γ = A := by
    intro x y A e h0 h1
    refine ⟨⟨⟨fun t ↦ (e t).val, by fun_prop⟩, h0, h1⟩,
      Subtype.val_injective.comp e.injective, ?_⟩
    ext z
    constructor
    · rintro ⟨t, rfl⟩
      exact (e t).property
    · intro hz
      exact ⟨e.symm ⟨z, hz⟩, by simp⟩
  have : TopologicalSpace.MetrizableSpace Y := hm.2
  refine ⟨hm, .of_injectivelyPathConnectedSpace, fun x y _ A B ⟨e, he0, he1⟩ ⟨f, hf0, hf1⟩ ↦ ?_⟩
  obtain ⟨γ, hγ, rfl⟩ := hpath x y A e he0 he1
  obtain ⟨δ, hδ, rfl⟩ := hpath x y B f hf0 hf1
  exact hu x y γ δ hγ hδ (subset_univ _) (subset_univ _)

/-- A compact metric space admitting, for every `ε > 0`, a continuous surjection onto `[0, 1]`
whose fibres have diameter less than `ε` is connected (a restatement of
`TopologyByExample.ArcLike.HasIntervalMaps.connectedSpace`). -/
theorem connectedSpace_of_epsMaps {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (h : ∀ ε : ℝ, 0 < ε → ∃ f : Y → Set.Icc (0 : ℝ) 1, Continuous f ∧ Function.Surjective f ∧
      ∀ y : Set.Icc (0 : ℝ) 1, ∀ x₁ x₂ : Y, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε) :
    ConnectedSpace Y :=
  ArcLike.HasIntervalMaps.connectedSpace fun ε hε ↦
    let ⟨f, hc, hs, hfib⟩ := h ε hε
    ⟨⟨f, hc⟩, hs, fun x y he ↦ hfib _ x y rfl he.symm⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_002

-- Source: TbeOp0498.lean
section _Consolidated_003

/-!
# The pseudo-arc is not pseudo-contractible

TBE-OP-0498, a consequence of Sobolewski’s characterization of pseudo-contractible
chainable continua. The proof, adapting the obstruction of Illanes, *Pseudo-homotopies
of the pseudo-arc*, Theorem 3, is `PseudoArcConstruction.not_pseudoContractible`; it
needs only that the parameter space be compact and connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0498

open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-- The pseudo-arc of the catalogue admits no pseudo-contraction. -/
theorem proved : KuperbergPseudoArcNotPseudoContractible := by
  rintro ⟨C, _, a, b, x₀, F, ⟨⟨_, _, _, _⟩, _⟩, hF, ha, hb⟩
  exact PseudoArcConstruction.not_pseudoContractible ⟨C, _, a, b, x₀, F, inferInstance,
    inferInstance, hF, ha, hb⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0498

end
end _Consolidated_003

-- Source: TbeOp0917/Local.lean
section _Consolidated_004

/-!
# Local inverse branches of an exactly k-to-one map

Separate the points in a fiber by disjoint closures of members of a countable
basis. There are only countably many choices for the tuple of these closed
sets. Baire category supplies a nonempty open set over which one fixed tuple
works. Each of the closed sets then gives one continuous inverse branch.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {k : ℕ}

/-- The local obstruction to an exactly k-to-one map. -/
def Twins (X : Type) [TopologicalSpace X] : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ Disjoint U V ∧
    ∃ g h : X → X, ContinuousOn g U ∧ ContinuousOn h V ∧
      MapsTo g U V ∧ MapsTo h V U ∧ LeftInvOn h g U ∧ LeftInvOn g h V

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]
  [CompactSpace Y] [T2Space Y] [Nonempty Y] {f : X → Y}

/-- A single tuple of disjoint closed sets meets each fiber over an open set. -/
theorem closed_branches (hf : Continuous f) (hk : IsExactlyKToOne k f) :
    ∃ (W : Set Y) (C : Fin k → Set X), IsOpen W ∧ W.Nonempty ∧
      (∀ i, IsClosed (C i)) ∧ Pairwise (fun i j ↦ Disjoint (C i) (C j)) ∧
      ∀ y ∈ W, ∀ i, y ∈ f '' C i := by
  classical
  have : Countable (countableBasis X) := (countable_countableBasis X).to_subtype
  let I := {b : Fin k → countableBasis X //
    Pairwise fun i j ↦ Disjoint (closure (b i).val) (closure (b j).val)}
  let C (b : I) (i : Fin k) := closure (b.val i).val
  let F (b : I) := ⋂ i, f '' C b i
  have hF (b : I) : IsClosed (F b) :=
    isClosed_iInter fun i ↦ hf.isClosedMap _ isClosed_closure
  have cov : ⋃ b, F b = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨hfin, hc⟩ := hk y
    have : Finite (f ⁻¹' {y}) := hfin.to_subtype
    have he : Nat.card (f ⁻¹' {y}) = k := by simpa [Nat.card_coe_set_eq] using hc
    let e : Fin k ≃ (f ⁻¹' {y}) :=
      (finCongr he.symm).trans (Finite.equivFin _).symm
    obtain ⟨U, hu, hd⟩ := hfin.t2_separation
    choose B hb hx hs using fun i ↦ (isBasis_countableBasis X).exists_closure_subset
      ((hu (e i).val).2.mem_nhds (hu (e i).val).1)
    have h : Pairwise (fun i j ↦ Disjoint (closure (B i)) (closure (B j))) := by
      intro i j hij
      exact (hd (e i).property (e j).property
        (fun h ↦ hij (e.injective (Subtype.ext h)))).mono (hs i) (hs j)
    refine mem_iUnion.mpr ⟨⟨fun i ↦ ⟨B i, hb i⟩, h⟩, mem_iInter.mpr fun i ↦ ?_⟩
    exact ⟨(e i).val, subset_closure (hx i), (e i).property⟩
  obtain ⟨b, hb⟩ := nonempty_interior_of_iUnion_of_closed hF cov
  exact ⟨_, C b, isOpen_interior, hb, fun _ ↦ isClosed_closure, b.property,
    fun _ hy ↦ mem_iInter.mp (interior_subset hy)⟩

/-- A constant multiplicity of at least two forces disjoint homeomorphic opens. -/
theorem twins_of_exactly (hf : Continuous f) (hk : IsExactlyKToOne k f) (h2 : 2 ≤ k) :
    Twins X := by
  classical
  obtain ⟨W, C, ho, ⟨y, hy⟩, hc, hd, hm⟩ := closed_branches hf hk
  have : Nonempty X := by
    obtain ⟨x, -⟩ := hm y hy ⟨0, by omega⟩
    exact ⟨x⟩
  choose! s hs hfs using fun i z (hz : z ∈ W) ↦ hm z hz i
  have cover {x : X} (hx : f x ∈ W) : ∃ i, s i (f x) = x := by
    have hinj : Injective (fun i ↦ s i (f x)) := by
      intro i j hij
      change s i (f x) = s j (f x) at hij
      by_contra hn
      exact disjoint_left.mp (hd hn) (hs i _ hx) (hij.symm ▸ hs j _ hx)
    have he : range (fun i ↦ s i (f x)) = f ⁻¹' {f x} := by
      apply eq_of_subset_of_ncard_le _ _ (hk (f x)).1
      · rintro _ ⟨i, rfl⟩
        exact hfs i _ hx
      · rw [(hk _).2, ncard_range_of_injective hinj, Nat.card_fin]
    exact he.symm.subset (mem_preimage.mpr rfl)
  let U (i : Fin k) := C i ∩ f ⁻¹' W
  have heq (i : Fin k) {x} (hx : x ∈ U i) : s i (f x) = x := by
    obtain ⟨j, hj⟩ := cover hx.2
    by_cases hij : i = j
    · exact hij.symm ▸ hj
    exact (disjoint_left.mp (hd hij) hx.1 (hj ▸ hs j _ hx.2)).elim
  have hU (i : Fin k) : IsOpen (U i) := by
    have he : U i = (f ⁻¹' W) \ ⋃ j : {j // j ≠ i}, C j.val := by
      ext x
      constructor
      · rintro ⟨hx, hx'⟩
        refine ⟨hx', fun hm ↦ ?_⟩
        obtain ⟨j, hj⟩ := mem_iUnion.mp hm
        exact disjoint_left.mp (hd j.property) hj hx
      · rintro ⟨hx, hn⟩
        obtain ⟨j, hj⟩ := cover hx
        have hmem : x ∈ C j := hj ▸ hs j _ hx
        by_cases he : j = i
        · exact ⟨he ▸ hmem, hx⟩
        exact (hn (mem_iUnion.mpr ⟨⟨j, he⟩, hmem⟩)).elim
    rw [he]
    exact (ho.preimage hf).sdiff (isClosed_iUnion_of_finite fun _ ↦ hc _)
  have hcont (i : Fin k) : ContinuousOn (s i) W := by
    rw [continuousOn_iff_continuous_domRestrict, continuous_iff_isClosed]
    intro D hD
    have he : (W.domRestrict (s i)) ⁻¹' D = Subtype.val ⁻¹' (f '' (D ∩ C i)) := by
      ext z
      constructor
      · exact fun hz ↦ ⟨_, ⟨hz, hs i _ z.property⟩, hfs i _ z.property⟩
      · rintro ⟨x, ⟨hx, hx'⟩, hxz⟩
        change s i z.val ∈ D
        rw [← hxz, heq i ⟨hx', show f x ∈ W by rw [hxz]; exact z.property⟩]
        exact hx
    rw [he]
    exact (hf.isClosedMap _ (hD.inter (hc i))).preimage continuous_subtypeVal
  have hgo (i j : Fin k) : MapsTo (s i ∘ f) (U j) (U i) := by
    intro x hx
    exact ⟨hs i _ hx.2, show f (s i (f x)) ∈ W by rw [hfs i _ hx.2]; exact hx.2⟩
  have hback (i j : Fin k) : LeftInvOn (s i ∘ f) (s j ∘ f) (U i) := by
    intro x hx
    change s i (f (s j (f x))) = x
    rw [hfs j _ hx.2, heq i hx]
  let i : Fin k := ⟨0, by omega⟩
  let j : Fin k := ⟨1, by omega⟩
  refine ⟨U i, U j, hU i, hU j, ⟨s i y, hs i _ hy, ?_⟩,
    (hd (show i ≠ j by simp [i, j])).mono inter_subset_left inter_subset_left,
    s j ∘ f, s i ∘ f, (hcont j).comp hf.continuousOn (fun _ hx ↦ hx.2),
    (hcont i).comp hf.continuousOn (fun _ hx ↦ hx.2), hgo j i, hgo i j, hback i j, hback j i⟩
  change f (s i y) ∈ W
  rw [hfs i _ hy]
  exact hy

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917

end
end _Consolidated_004

-- Source: TbeOp3999.lean
section _Consolidated_007

/-!
# A disk retraction with at most one exceptional value

Fix the boundary point `(1, 0)`. The retraction fixes the circle and sends the open disk
to that point. Each fiber is a singleton or the open disk together with one boundary
point. The latter is path connected by radial segments through the origin. Above every
other boundary point, a convergent sequence eventually has its unique lifts on the boundary.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3999

open HoustonAndNadlerContinua Set Filter Topology

private abbrev Disk := ↥closedTwoDiskSet
private abbrev Boundary := ↥unitCirclePlaneSet

private def tip : Boundary := ⟨(1, 0), by norm_num [unitCirclePlaneSet]⟩
private def origin : Disk := ⟨(0, 0), by norm_num [closedTwoDiskSet]⟩
private def incl (y : Boundary) : Disk := ⟨y.val, y.property.le⟩

private noncomputable def retract (x : Disk) : Boundary := by
  classical
  exact if h : x.val ∈ unitCirclePlaneSet then ⟨x.val, h⟩ else tip

private theorem retract_incl (y : Boundary) : retract (incl y) = y := by
  simp [retract, incl, y.property]

private theorem eq_incl_of_retract {x : Disk} {y : Boundary}
    (hy : y ≠ tip) (hxy : retract x = y) : x = incl y := by
  classical
  unfold retract at hxy
  split at hxy
  · exact Subtype.ext (congrArg (fun z : Boundary => z.val) hxy)
  · exact (hy hxy.symm).elim

private def radial (x : Disk) (s : unitInterval) : Disk :=
  ⟨(s.val * x.val.1, s.val * x.val.2), by
    change (s.val * x.val.1) ^ 2 + (s.val * x.val.2) ^ 2 ≤ 1
    have hx : x.val.1 ^ 2 + x.val.2 ^ 2 ≤ 1 := x.property
    calc
      _ = s.val ^ 2 * (x.val.1 ^ 2 + x.val.2 ^ 2) := by ring
      _ ≤ s.val ^ 2 * 1 := mul_le_mul_of_nonneg_left hx (sq_nonneg _)
      _ ≤ 1 := by nlinarith [s.property.1, s.property.2, mul_nonneg s.property.1
                                  (sub_nonneg.mpr s.property.2)]⟩

private theorem radial_one (x : Disk) : radial x 1 = x := by
  apply Subtype.ext
  simp [radial]

private theorem radial_strict (x : Disk) (s : unitInterval) (hs : s ≠ 1) :
    (radial x s).val ∉ unitCirclePlaneSet := by
  have hlt : s.val < 1 := lt_of_le_of_ne s.property.2 (fun h => hs (Subtype.ext h))
  have hpos : 0 < 1 + s.val := by linarith [s.property.1]
  have hh : s.val ^ 2 < 1 := by nlinarith [mul_pos (sub_pos.mpr hlt) hpos]
  have hx : x.val.1 ^ 2 + x.val.2 ^ 2 ≤ 1 := x.property
  have hm := mul_le_mul_of_nonneg_left hx (sq_nonneg s.val)
  change ¬ (s.val * x.val.1) ^ 2 + (s.val * x.val.2) ^ 2 = 1
  intro he
  nlinarith

private theorem tipFiber : IsConnected (retract ⁻¹' {tip}) := by
  classical
  apply IsPathConnected.isConnected
  refine ⟨origin, ?_, ?_⟩
  · change retract origin = tip
    norm_num [retract, origin, unitCirclePlaneSet]
  · intro x hx
    let p : Path origin x :=
      ⟨⟨radial x, by unfold radial; fun_prop⟩, by apply Subtype.ext; simp [radial, origin],
        radial_one x⟩
    refine ⟨p, fun s => ?_⟩
    change retract (radial x s) = tip
    by_cases hs : s = 1
    · simpa [hs, radial_one] using hx
    · simp [retract, radial_strict x s hs]

/-- A retraction with connected fibers has at most one exceptional value in the stated sense. -/
theorem proved : LelekMonotoneRetractionDiskToCircleAlmostEverywhereValueContinuous := by
  classical
  refine ⟨retract, retract_incl, ?_, (Set.finite_singleton tip).subset ?_⟩
  · intro y
    by_cases hy : y = tip
    · simpa [hy] using tipFiber
    · have hf : retract ⁻¹' {y} = {incl y} := by
        ext x
        change (retract x = y) ↔ x = incl y
        exact ⟨eq_incl_of_retract hy, fun h => h ▸ retract_incl y⟩
      rw [hf]
      exact isConnected_singleton
  · intro y hbad
    by_contra hy
    apply hbad
    intro ys xs x hys hlift hcluster
    have he : xs =ᶠ[atTop] fun n => incl (ys n) := by
      filter_upwards [hys.eventually_ne hy] with n hn
      exact eq_incl_of_retract hn (hlift n)
    have hi : Continuous incl := by unfold incl; fun_prop
    have ht : Tendsto xs atTop (𝓝 (incl y)) := (hi.continuousAt.tendsto.comp hys).congr' he.symm
    obtain ⟨φ, hφ, hlim⟩ := hcluster.tendsto_subseq
    have heq := tendsto_nhds_unique hlim (ht.comp hφ.tendsto_atTop)
    exact heq ▸ retract_incl y

end TopologyByExample.OpenProblems.Solutions.TbeOp3999

end
end _Consolidated_007

-- Source: TbeOp4200.lean
section _Consolidated_019

/-!
# TBE-OP-4200: Iliadis's problem for Moore spaces

For every Hausdorff space `R` there is a nontrivial Moore space on which every continuous map into
`R` is constant (`exists_moore_constant`). In particular this holds for every Moore space `R`,
which answers the Moore-space case of Iliadis's Problem 183 of the Houston Problem Book
(`proved`).

## Source and provenance

The theorem is due to H. Brandenburg and A. Mysior, *For every Hausdorff space Y there exists a
non-trivial Moore space on which all continuous functions into Y are constant*, Pacific J. Math.
111 (1984) 1–8 (open access; read in full). The paper also makes the space metacompact, which is
not needed here and not proved. Its §2 (Lemma 1, the Bernstein-type partition, and Lemma 2, the
space `S` with two end points identified by every continuous map into `Y`) is followed in
`Cardinals.lean`, `Concrete.lean` and `KeyLemma.lean`, with the changes recorded there. Its §3,
which turns `S` into the final space through the iteration `M_{k+1} = S(M_k)` and a topology on
the union, is replaced by the agents' own construction on finite lists (`ListSpace.lean`): the
copy of `S` attached at a list `w` has its lower end at the empty list and its upper end at `w`,
so every list is identified with the empty list. Nothing here is claimed as new.

The question goes back to S. Iliadis and V. Tzannes, *Spaces on which every continuous map into a
given space is constant*, Canad. J. Math. 38 (1986) 1281–1298 (read), who call a space
`R`-monolithic when every continuous map from it into `R` is constant and ask, for a space `R`
with a property `P`, whether there is an `R`-monolithic space with property `P`, naming the
Moore spaces among the cases of interest. Brandenburg and Mysior state their theorem as an answer
to a question of H. Herrlich on embeddings into powers and do not mention Iliadis's question.
The text of the Houston Problem Book itself was not consulted; the statement follows the
catalogue.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal TopologyByExample.OpenProblems

namespace TopologyByExample.BrandenburgMysior

/-- The tower is nonempty. -/
instance (R : Type) : Nonempty (K R) := ⟨(⟨0, Sum.inr 0⟩ : Σ n, Tower R n)⟩

/-- Brandenburg–Mysior: for every Hausdorff space `R` there is a nontrivial Moore space on which
every continuous map into `R` is constant. -/
theorem exists_moore_constant (R : Type) [TopologicalSpace R] [T2Space R] :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ IsMooreSpace X ∧ ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y := by
  obtain ⟨Z, hZ⟩ := exists_partition (aleph0_le_mk_seq R)
    (fam R : (R → ℕ → Set (List (K R))) → Set (ℕ → K R)) (mk_index_le R)
  refine ⟨(nd Z).Sp, inferInstance, NbhdData.nontrivial, NbhdData.isMooreSpace,
    fun f hf x y => ?_⟩
  have hw : ∀ w : (nd Z).Sp, f [] = f w := fun w =>
    key (aleph0_le_mk_seq R) (mk_lt_cof R) hZ (fun s => f (s :: w)) (f []) (f w)
      (fun _ hV => NbhdData.tendsto_nil hf w hV)
      (fun s _ hV => NbhdData.tendsto_cons hf s w hV)
      (fun _ hV => NbhdData.tendsto_self hf w hV)
  rw [← hw x, ← hw y]

end TopologyByExample.BrandenburgMysior

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4200

/-- Iliadis's problem for Moore spaces has a positive answer: for every Moore space `R` there is a
nondegenerate Moore space on which every continuous map into `R` is constant. -/
theorem proved : HoustonAndNadlerContinua.IliadisMooreRMonolithicSpace := by
  intro R _ hR
  have : RegularSpace R := hR.1
  have : T1Space R := hR.2.1
  exact BrandenburgMysior.exists_moore_constant R

end TopologyByExample.OpenProblems.Solutions.TbeOp4200

end
end _Consolidated_019

-- Source: SobolewskiContinuum/Chain3.lean
section _Consolidated_021

/-!
# Sobolewski's chainable booklet `Z` is a chainable continuum

The booklet `Z` of M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum
without the fixed point property*, Fund. Math. 228 (2015), 81–86; read in full),
realised concretely in `ℝ⁴` as `ZSpace`, is a chainable metric continuum. Compactness and
nontriviality are in `ZDefs`, the `ε`-maps in `Chain2`; connectedness follows from the
`ε`-maps by `connectedSpace_of_epsMaps`. The paper states chainability of `Z` without proof
(remarking that `Z` is an inverse limit of chainable finite booklets); the proof here, by
explicit `ε`-maps, is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-- The booklet is connected. -/
theorem connectedSpace_ZSpace : ConnectedSpace ZSpace :=
  connectedSpace_of_epsMaps exists_epsMap_ZSpace

/-- Sobolewski's booklet `Z` is a chainable continuum. -/
theorem isChainableContinuum_ZSpace : IsChainableContinuum ZSpace :=
  ⟨⟨⟨inferInstance, inferInstance, connectedSpace_ZSpace, inferInstance⟩, inferInstance⟩,
    exists_epsMap_ZSpace⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_021
