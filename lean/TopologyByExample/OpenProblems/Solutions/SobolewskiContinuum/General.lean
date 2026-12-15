/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import Mathlib.Topology.Subpath
public import TopologyByExample.Theorems.ArcLikeCharacterization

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

/-- An increasing union of arc-connected sets is arc-connected. -/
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
