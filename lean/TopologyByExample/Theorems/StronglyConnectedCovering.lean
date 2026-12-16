/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Refinements

/-!
# Strongly connected spaces, normality without `T₁`, and related implications

* A connected strongly paracompact space is Lindelöf: a star-finite cover of a connected space
  by nonempty open sets is countable.
* A strongly connected shrinking space is compact (it is ultraconnected, and then every open cover
  contains the whole space).
* A normal strongly connected space is ultranormal.
* A countable chain condition together with hereditary collectionwise normality gives countable
  spread.
* A `C`-space has open path components.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Connected spaces and star-finite covers -/

/-- The finite "balls" around a fixed member of a cover: the members reachable by at most `n`
steps through intersecting members. -/
def ball (V : Set (Set X)) (s₀ : Set X) : ℕ → Set (Set X)
  | 0 => {s₀}
  | n + 1 => ball V s₀ n ∪ ⋃ t ∈ ball V s₀ n, {v ∈ V | (v ∩ t).Nonempty}

omit [TopologicalSpace X] in
theorem ball_subset {V : Set (Set X)} {s₀ : Set X} (h₀ : s₀ ∈ V) (n : ℕ) : ball V s₀ n ⊆ V := by
  induction n with
  | zero => simpa [ball] using h₀
  | succ n ih =>
    refine union_subset ih ?_
    exact iUnion₂_subset fun t _ v hv ↦ hv.1

omit [TopologicalSpace X] in
theorem ball_finite {V : Set (Set X)} (hV : ∀ t ∈ V, {v ∈ V | (v ∩ t).Nonempty}.Finite)
    {s₀ : Set X} (h₀ : s₀ ∈ V) (n : ℕ) : (ball V s₀ n).Finite := by
  induction n with
  | zero => exact finite_singleton _
  | succ n ih =>
    exact ih.union (ih.biUnion fun t ht ↦ hV t (ball_subset h₀ n ht))

omit [TopologicalSpace X] in
theorem ball_mono {V : Set (Set X)} {s₀ : Set X} {m n : ℕ} (h : m ≤ n) :
    ball V s₀ m ⊆ ball V s₀ n := by
  induction h with
  | refl => exact subset_rfl
  | step _ ih => exact ih.trans subset_union_left

/-- In a connected space, a star-finite open cover by nonempty sets is countable. -/
theorem countable_of_starFinite [PreconnectedSpace X] {V : Set (Set X)}
    (hopen : ∀ v ∈ V, IsOpen v) (hne : ∀ v ∈ V, v.Nonempty) (hcov : ⋃₀ V = univ)
    (hV : ∀ t ∈ V, {v ∈ V | (v ∩ t).Nonempty}.Finite) : V.Countable := by
  rcases V.eq_empty_or_nonempty with rfl | ⟨s₀, h₀⟩
  · exact countable_empty
  set C : Set X := ⋃ n, ⋃ t ∈ ball V s₀ n, t with hC
  have hmemC (y : X) : y ∈ C ↔ ∃ n, ∃ t ∈ ball V s₀ n, y ∈ t := by simp [hC]
  have hstep {n : ℕ} {t' t : Set X} (ht' : t' ∈ ball V s₀ n) (ht : t ∈ V)
      (hne : (t ∩ t').Nonempty) : t ∈ ball V s₀ (n + 1) := Or.inr (mem_iUnion₂.2 ⟨t', ht', ht, hne⟩)
  have hCo : IsOpen C :=
    isOpen_iUnion fun n ↦ isOpen_biUnion fun t ht ↦ hopen t (ball_subset h₀ n ht)
  have hCc : IsClosed C := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨t, ht, hxt⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
    refine ⟨t, ?_, hopen t ht, hxt⟩
    intro y hyt hyC
    obtain ⟨n, t', ht', hyt'⟩ := (hmemC y).1 hyC
    exact hx ((hmemC x).2 ⟨n + 1, t, hstep ht' ht ⟨y, hyt, hyt'⟩, hxt⟩)
  obtain ⟨x₀, hx₀⟩ := hne s₀ h₀
  have hCu : C = univ := IsClopen.eq_univ ⟨hCc, hCo⟩ ⟨x₀, (hmemC x₀).2 ⟨0, s₀, rfl, hx₀⟩⟩
  have hsub : V ⊆ ⋃ n, ball V s₀ n := by
    intro t ht
    obtain ⟨x, hxt⟩ := hne t ht
    obtain ⟨n, t', ht', hxt'⟩ := (hmemC x).1 (hCu ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n + 1, hstep ht' ht ⟨x, hxt, hxt'⟩⟩
  exact (countable_iUnion fun n ↦ (ball_finite hV h₀ n).countable).mono hsub

/-- A connected strongly paracompact space is Lindelöf. -/
theorem lindelofSpace_of_preconnected_stronglyParacompact [PreconnectedSpace X]
    [h : StronglyParacompactSpace X] : LindelofSpace X := by
  refine ⟨?_⟩
  rw [isLindelof_iff_countable_subcover]
  intro ι U hU hcov
  obtain ⟨V, hV, hstar⟩ := h.refineCover (range U)
    (by rintro _ ⟨i, rfl⟩; exact hU i) (by simpa [sUnion_range, univ_subset_iff] using hcov)
  set W : Set (Set X) := {v ∈ V 0 | v.Nonempty} with hW
  have hWc : W.Countable := by
    refine countable_of_starFinite (fun v hv ↦ (hV 0).isOpen v hv.1) (fun v hv ↦ hv.2) ?_ ?_
    · rw [eq_univ_iff_forall]
      intro x
      obtain ⟨v, hv, hxv⟩ := Refinements.member (hV 0).cover x
      exact mem_sUnion.2 ⟨v, ⟨hv, ⟨x, hxv⟩⟩, hxv⟩
    · intro t ht
      exact (hstar t ht.1).subset fun v hv ↦ ⟨hv.1.1, hv.2⟩
  have hch : ∀ v ∈ W, ∃ i, v ⊆ U i := by
    intro v hv
    obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := (hV 0).refines v hv.1
    exact ⟨i, hsub⟩
  rcases isEmpty_or_nonempty ι with hι | hι
  · refine ⟨∅, countable_empty, fun x _ ↦ ?_⟩
    obtain ⟨i, -⟩ := mem_iUnion.1 (hcov (mem_univ x))
    exact isEmptyElim i
  choose! f hf using hch
  refine ⟨f '' W, hWc.image f, fun x _ ↦ ?_⟩
  obtain ⟨v, hv, hxv⟩ := Refinements.member (hV 0).cover x
  exact mem_iUnion₂.2 ⟨f v, mem_image_of_mem f ⟨hv, ⟨x, hxv⟩⟩, hf v ⟨hv, ⟨x, hxv⟩⟩ hxv⟩

/-! ### Strongly connected spaces -/

/-- A normal strongly connected space is ultranormal. -/
theorem ultranormalSpace_of_normal_stronglyConnected [NormalSpace X] [StronglyConnectedSpace X] :
    UltranormalSpace X := by
  have : UltraconnectedSpace X := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  refine ⟨fun A B hA hB hd ↦ ?_⟩
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨∅, isClopen_empty, subset_rfl, by simp⟩
  rcases B.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
  · exact ⟨univ, isClopen_univ, by simp, by simp⟩
  obtain ⟨z, haz, hbz⟩ := UltraconnectedSpace.exists_specializes a b
  exact (hd.ne_of_mem (haz.mem_closed hA ha) (hbz.mem_closed hB hb) rfl).elim

/-- In an ultraconnected shrinking space every open cover contains the whole space, unless the
space is empty. -/
theorem univ_mem_of_ultraconnected_shrinking [UltraconnectedSpace X] [ShrinkingSpace X]
    [Nonempty X] (U : Set (Set X)) (hU : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) : univ ∈ U := by
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink U hU hc
  by_contra hno
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨u, hu, hxu⟩ := hcov x
  have hne : uᶜ.Nonempty := by
    rw [nonempty_compl]
    intro h
    exact hno (h ▸ hu)
  obtain ⟨y, hy⟩ := hne
  have hxc : x ∈ closure (W u) := subset_closure hxu
  obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
  have h1 : z ∈ closure (W u) := hxz.mem_closed isClosed_closure hxc
  have h2 : z ∈ uᶜ := hyz.mem_closed (hU u hu).isClosed_compl hy
  exact h2 ((hW u hu).2 h1)

/-- A strongly connected shrinking space is compact. -/
theorem compactSpace_of_shrinking_stronglyConnected [ShrinkingSpace X] [StronglyConnectedSpace X] :
    CompactSpace X := by
  have : NormalSpace X := normal_of_shrinking
  have : UltraconnectedSpace X := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  rcases isEmpty_or_nonempty X with h | h
  · infer_instance
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ : univ ∈ range U := by
    refine univ_mem_of_ultraconnected_shrinking (range U) ?_ ?_
    · rintro _ ⟨i, rfl⟩
      exact hU i
    · simpa [sUnion_range, eq_univ_iff_forall, mem_iUnion] using hcov
  exact ⟨{i}, by simp [hi]⟩

/-- A nonempty strongly connected shrinking space has a point whose only open neighbourhood is
the whole space. -/
theorem exists_forall_isOpen_of_shrinking_stronglyConnected [ShrinkingSpace X]
    [StronglyConnectedSpace X] [Nonempty X] :
    ∃ x : X, ∀ U : Set X, IsOpen U → x ∈ U → U = univ := by
  have : NormalSpace X := normal_of_shrinking
  have : UltraconnectedSpace X := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  by_contra h
  push Not at h
  have := univ_mem_of_ultraconnected_shrinking {u : Set X | IsOpen u ∧ u ≠ univ}
    (fun u hu ↦ hu.1) (by
      rw [eq_univ_iff_forall]
      intro x
      obtain ⟨U, hU, hxU, hne⟩ := h x
      exact mem_sUnion.2 ⟨U, ⟨hU, hne⟩, hxU⟩)
  exact this.2 rfl

/-! ### Hereditary collectionwise normality and spread -/

/-- If every subspace is collectionwise normal and the space has the countable chain condition,
every discrete subspace is countable. -/
theorem countableSpread_of_ccc_hereditarilyCollectionwiseNormal
    [HereditarilyCollectionwiseNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountableSpread X := by
  refine ⟨fun D hD ↦ ?_⟩
  have := hD.to_subtype
  -- `D` is discrete: choose open sets `O d` meeting `D` only in `d`.
  have hD' : ∀ d : D, ∃ O : Set X, IsOpen O ∧ O ∩ D = {d.val} := by
    intro d
    have := (isOpen_discrete ({d} : Set D))
    obtain ⟨O, hO, hOd⟩ := isOpen_induced_iff.1 this
    refine ⟨O, hO, ?_⟩
    ext y
    constructor
    · rintro ⟨hyO, hyD⟩
      have : (⟨y, hyD⟩ : D) ∈ Subtype.val ⁻¹' O := hyO
      rw [hOd] at this
      simpa [Subtype.ext_iff] using this
    · rintro rfl
      have : d ∈ Subtype.val ⁻¹' O := by rw [hOd]; rfl
      exact ⟨this, d.property⟩
  choose O hO hOD using hD'
  set W : Set X := ⋃ d, O d with hW
  have hWo : IsOpen W := isOpen_iUnion hO
  have hdO (d : D) : d.val ∈ O d := by
    have : d.val ∈ O d ∩ D := by rw [hOD d]; rfl
    exact this.1
  -- If `y ∈ closure {d}` and `y ∈ O d'` then `d = d'`.
  have key (d d' : D) {y : X} (hy : y ∈ closure ({d.val} : Set X)) (hyO : y ∈ O d') : d = d' := by
    have hmem : d.val ∈ O d' := by
      obtain ⟨z, hz, hzd⟩ := mem_closure_iff.1 hy (O d') (hO d') hyO
      rw [mem_singleton_iff] at hzd
      exact hzd ▸ hz
    have : d.val ∈ O d' ∩ D := ⟨hmem, d.property⟩
    rw [hOD d'] at this
    exact Subtype.ext this
  let F : D → Set W := fun d ↦ Subtype.val ⁻¹' closure ({d.val} : Set X)
  let S : Set (Set W) := range F
  have hFinj : Function.Injective F := by
    intro d d' h
    have hd : (⟨d.val, mem_iUnion.2 ⟨d, hdO d⟩⟩ : W) ∈ F d := subset_closure rfl
    rw [h] at hd
    exact key d' d hd (hdO d) |>.symm
  have hSc : ∀ s ∈ S, IsClosed s := by
    rintro _ ⟨d, rfl⟩
    exact isClosed_closure.preimage continuous_subtypeVal
  have hSd : IsDiscreteFamily (fun s : S ↦ s.val) := by
    rintro ⟨x, hx⟩
    obtain ⟨d₀, hxd₀⟩ := mem_iUnion.1 hx
    refine ⟨Subtype.val ⁻¹' O d₀, (hO d₀).preimage continuous_subtypeVal, hxd₀, ?_⟩
    have hs (s : S) (hn : (Subtype.val ⁻¹' O d₀ ∩ s.val).Nonempty) : s.val = F d₀ := by
      obtain ⟨d, hd⟩ := s.property
      obtain ⟨⟨y, hyW⟩, hy1, hy2⟩ := hn
      rw [← hd] at hy2 ⊢
      have := key d d₀ (by simpa [F] using hy2) hy1
      rw [this]
    intro s t hs' ht'
    exact Subtype.ext ((hs s hs').trans (hs t ht').symm)
  obtain ⟨E, hEo, hEs, hEd⟩ := (HereditarilyCollectionwiseNormalSpace.subspace W).expand S hSc hSd
  -- Turn the expansions into pairwise disjoint nonempty open sets of `X`.
  have hdW (d : D) : (⟨d.val, mem_iUnion.2 ⟨d, hdO d⟩⟩ : W) ∈ F d := subset_closure rfl
  let G : D → Set X := fun d ↦ Subtype.val '' E ⟨F d, d, rfl⟩
  have hGo (d : D) : IsOpen (G d) := hWo.isOpenMap_subtypeVal _ (hEo _)
  have hGn (d : D) : (G d).Nonempty := ⟨d.val, _, hEs ⟨F d, d, rfl⟩ (hdW d), rfl⟩
  have hGd : Pairwise fun d d' ↦ Disjoint (G d) (G d') := by
    intro d d' hne
    have hne' : (⟨F d, d, rfl⟩ : S) ≠ ⟨F d', d', rfl⟩ :=
      fun h ↦ hne (hFinj (congrArg Subtype.val h))
    have : Disjoint (E ⟨F d, d, rfl⟩) (E ⟨F d', d', rfl⟩) := hEd hne'
    rw [Set.disjoint_left] at this ⊢
    rintro _ ⟨w, hw, rfl⟩ ⟨w', hw', hww'⟩
    exact this hw (by rwa [show w' = w from Subtype.ext hww'] at hw')
  have hGinj : Function.Injective G := by
    intro d d' h
    by_contra hne
    have : Disjoint (G d) (G d') := hGd hne
    rw [h] at this
    obtain ⟨x, hx⟩ := hGn d'
    exact this.le_bot ⟨hx, hx⟩
  have hcount := hccc (range G) (by rintro _ ⟨d, rfl⟩; exact ⟨hGo d, hGn d⟩)
    (by
      rintro _ ⟨d, rfl⟩ _ ⟨d', rfl⟩ hne
      exact hGd fun h ↦ hne (by rw [h]))
  have : Countable (range G) := hcount.to_subtype
  have : Countable D := (hGinj.codRestrict (fun d ↦ mem_range_self d)).countable
  exact countable_coe_iff.1 this

/-! ### `C`-spaces -/

/-- Every `C`-space has open path components. -/
theorem openPathComponents_of_cSpace [CSpace X] : LocalHomotopy.OpenPathComponents X := by
  change ∀ x : X, ∃ s ∈ 𝓝 x, IsPathConnected s
  intro x
  obtain ⟨y, -, hy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x (mem_univ x)
  refine ⟨saturation {y}, mem_interior_iff_mem_nhds.1 hy, ?_⟩
  refine ⟨y, mem_saturation_singleton y, fun z hz ↦ ?_⟩
  have hzy : SpecLE y z := by rwa [saturation_singleton_eq] at hz
  exact ((specLE_iff_specializes.1 hzy).joinedIn hz (mem_saturation_singleton y)).symm

end TopologyByExample.SatM
