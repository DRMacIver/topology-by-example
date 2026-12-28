/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.MetricSpace.Defs

import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.EMetricSpace.Paracompact
import TopologyByExample.Theorems.DiscreteFamilyExpansions
import TopologyByExample.Theorems.TinyBundle045

/-!
# Large locally finite families of open sets in metric spaces

A set in a metric space is separated if the distances of its different points have a positive lower
bound. Every nonempty open set `W` contains a nonempty open set `H` such that every nonempty open
subset of `H` contains separated sets that are as large as the separated subsets of `H`. If the
space is not compact, then it has an infinite locally finite family of disjoint nonempty open sets
with at least as many members as some `π`-base of `H`. A version for finitely many
sets `W` simultaneously is given, in which the open sets of the family are disjoint from smaller
open subsets of the sets `W`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function Metric
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LargeFamilies

/-- A locally finite family of disjoint nonempty open sets. -/
structure IsNice {X J : Type} [TopologicalSpace X] (N : J → Set X) : Prop where
  /-- The members are open. -/
  isOpen : ∀ j, IsOpen (N j)
  /-- The members are not empty. -/
  nonempty : ∀ j, (N j).Nonempty
  /-- The members are disjoint. -/
  disjoint : Pairwise (Disjoint on N)
  /-- The family is locally finite. -/
  locallyFinite : LocallyFinite N

variable {X : Type} [MetricSpace X]

/-- The distances of different points have a positive lower bound. -/
private def Sep (T : Set X) : Prop := ∃ ε > 0, T.Pairwise fun x y => ε ≤ dist x y

private theorem subsingleton_near {T : Set X} {ε : ℝ} (hT : T.Pairwise fun x y => ε ≤ dist x y)
    (x : X) : {s : T | (ball (s : X) (ε / 3) ∩ ball x (ε / 6)).Nonempty}.Subsingleton := by
  rintro s ⟨a, ha, ha'⟩ t ⟨b, hb, hb'⟩
  by_contra h
  have h1 := hT s.property t.property fun h1 => h (Subtype.ext h1)
  rw [mem_ball] at ha ha' hb hb'
  have h2 := dist_triangle4 (s : X) a b t
  have h3 := dist_triangle a x b
  rw [dist_comm (s : X) a] at h2
  rw [dist_comm x b] at h3
  linarith

private theorem disjoint_balls {T : Set X} {ε : ℝ} (hT : T.Pairwise fun x y => ε ≤ dist x y)
    {s t : T} (h : s ≠ t) : Disjoint (ball (s : X) (ε / 3)) (ball (t : X) (ε / 3)) := by
  refine ball_disjoint_ball ?_
  have h1 := hT s.property t.property fun h1 => h (Subtype.ext h1)
  have h2 := dist_nonneg (x := (s : X)) (y := t)
  linarith

/-- Maximal separated subsets. -/
private theorem exists_net (H : Set X) {ε : ℝ} (hε : 0 < ε) :
    ∃ S ⊆ H, (S.Pairwise fun x y => ε ≤ dist x y) ∧ ∀ x ∈ H, ∃ s ∈ S, dist x s < ε := by
  obtain ⟨S, hS⟩ := zorn_subset {S : Set X | S ⊆ H ∧ S.Pairwise fun x y => ε ≤ dist x y}
    fun c hc hch => ⟨⋃₀ c, ⟨sUnion_subset fun s hs => (hc hs).1,
      (pairwise_sUnion hch.directedOn).mpr fun s hs => (hc hs).2⟩, fun s => subset_sUnion_of_mem⟩
  refine ⟨S, hS.prop.1, hS.prop.2, fun x hx => ?_⟩
  by_contra! h
  have h1 : insert x S ⊆ S := hS.le_of_ge ⟨insert_subset hx hS.prop.1,
    hS.prop.2.insert fun y hy _ => ⟨h y hy, by rw [dist_comm]; exact h y hy⟩⟩ (subset_insert _ _)
  have h2 := h x (h1 (mem_insert _ _))
  rw [dist_self] at h2
  exact hε.not_ge h2

/-- Every open set contains one all of whose open subsets have equally large separated subsets. -/
private theorem exists_homogeneous {W : Set X} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ H ⊆ W, IsOpen H ∧ H.Nonempty ∧ ∀ G ⊆ H, IsOpen G → G.Nonempty → ∀ S ⊆ H, Sep S →
      ∃ T ⊆ G, Sep T ∧ #S ≤ #T := by
  let τ (G : Set X) : Cardinal.{0} := sInf {c | ∀ T ⊆ G, Sep T → #T < c}
  have hτ (G : Set X) : ∀ T ⊆ G, Sep T → #T < τ G :=
    csInf_mem (s := {c | ∀ T ⊆ G, Sep T → #T < c})
      ⟨Order.succ #X, fun T _ _ => Order.lt_succ_of_le (Cardinal.mk_set_le T)⟩
  let 𝒢 : Set (Set X) := {G | G ⊆ W ∧ IsOpen G ∧ G.Nonempty}
  obtain ⟨H, hH, hmin⟩ := (InvImage.wf τ Cardinal.lt_wf).has_min 𝒢 ⟨W, subset_rfl, hW, hne⟩
  refine ⟨H, hH.1, hH.2.1, hH.2.2, fun G hG hGo hGn S hS hSs => ?_⟩
  by_contra! h
  refine hmin G ⟨hG.trans hH.1, hGo, hGn⟩ ?_
  exact (csInf_le' (show #S ∈ {c | ∀ T ⊆ G, Sep T → #T < c} from h)).trans_lt (hτ H S hS hSs)

/-- A noncompact space has an infinite locally finite family of disjoint nonempty open sets. -/
private theorem exists_nice_nat (hX : ¬ CompactSpace X) : ∃ N : ℕ → Set X, IsNice N := by
  have h1 : ¬ CountablyCompactSpace X := fun h => hX (by
    have : SeqCompactSpace X := inferInstance
    exact compactSpace_iff_seqCompactSpace.mpr this)
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_nat_of_not_countablyCompact h1
  obtain ⟨W, hW, hl⟩ := exists_locallyFinite_expansion hf.injective fun S hS => by
    rw [← image_preimage_eq_of_subset hS]
    exact hf.isClosedMap _ (isClosed_discrete _)
  have h2 (n : ℕ) : ∃ r > 0, ∀ m ≠ n, r ≤ dist (f m) (f n) := by
    have h3 : IsClosed (f '' {n}ᶜ) := hf.isClosedMap _ (isClosed_discrete _)
    have h4 : f n ∈ (f '' {n}ᶜ)ᶜ := by
      rintro ⟨m, hm, h⟩
      exact hm (hf.injective h)
    obtain ⟨r, hr, h5⟩ := Metric.isOpen_iff.mp h3.isOpen_compl _ h4
    exact ⟨r, hr, fun m hm => not_lt.mp fun h => h5 (mem_ball.mpr h) ⟨m, hm, rfl⟩⟩
  choose r hr hr' using h2
  refine ⟨fun n => W n ∩ ball (f n) (r n / 2), fun n => (hW n).1.inter isOpen_ball,
    fun n => ⟨f n, (hW n).2, mem_ball_self (half_pos (hr n))⟩, fun m n hmn => ?_,
    hl.subset fun n => inter_subset_left⟩
  refine Disjoint.mono inter_subset_right inter_subset_right (ball_disjoint_ball ?_)
  have h3 := hr' n m hmn
  have h4 := hr' m n hmn.symm
  rw [dist_comm] at h4
  linarith

/-- A large family for a homogeneous open set. -/
private theorem exists_family (hX : ¬ CompactSpace X) {H : Set X} (hH : IsOpen H)
    (hne : H.Nonempty) (hom : ∀ G ⊆ H, IsOpen G → G.Nonempty → ∀ S ⊆ H, Sep S →
      ∃ T ⊆ G, Sep T ∧ #S ≤ #T) :
    ∃ (J : Type) (N : J → Set X) (B : J → Set X), Infinite J ∧ IsNice N ∧
      (∀ j, IsOpen (B j) ∧ (B j).Nonempty) ∧
      ∀ G ⊆ H, IsOpen G → G.Nonempty → ∃ j, B j ⊆ G := by
  have hpos (n : ℕ) : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  choose S hSH hS hScov using fun n => exists_net H (hpos n)
  have hSne (n : ℕ) : (S n).Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨s, hs, -⟩ := hScov n x hx
    exact ⟨s, hs⟩
  let I : Type := Σ n, S n
  have : Nonempty I := ⟨⟨0, _, (hSne 0).some_mem⟩⟩
  let b (i : I) : Set X := ball i.2 (1 / ((i.1 : ℝ) + 1))
  have hb (i : I) : IsOpen (b i) ∧ (b i).Nonempty := ⟨isOpen_ball, _, mem_ball_self (hpos _)⟩
  have hbase : ∀ G ⊆ H, IsOpen G → G.Nonempty → ∃ i, b i ⊆ G := by
    rintro G hG hGo ⟨x, hx⟩
    obtain ⟨r, hr, hrG⟩ := Metric.isOpen_iff.mp hGo x hx
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hr)
    obtain ⟨s, hs, hxs⟩ := hScov n x (hG hx)
    refine ⟨⟨n, s, hs⟩, (ball_subset_ball' ?_).trans hrG⟩
    rw [dist_comm] at hxs
    dsimp only
    linarith
  suffices h : ∃ (J : Type) (N : J → Set X), Infinite J ∧ IsNice N ∧ ∃ σ : J → I, Surjective σ by
    obtain ⟨J, N, hJ, hN, σ, hσ⟩ := h
    refine ⟨J, N, b ∘ σ, hJ, hN, fun j => hb _, fun G hG hGo hGn => ?_⟩
    obtain ⟨i, hi⟩ := hbase G hG hGo hGn
    obtain ⟨j, rfl⟩ := hσ i
    exact ⟨j, hi⟩
  by_cases h : ∃ T ⊆ H, Sep T ∧ T.Infinite
  · obtain ⟨T, hTH, ⟨ε, hε, hT⟩, hTi⟩ := h
    let e := hTi.natEmbedding
    let G (n : ℕ) : Set X := ball (e n : X) (ε / 3) ∩ H
    have hG (n : ℕ) : IsOpen (G n) := isOpen_ball.inter hH
    have hG' (n : ℕ) : (G n).Nonempty :=
      ⟨e n, mem_ball_self (by positivity), hTH (e n).property⟩
    choose U hUG hU hSU using fun n => hom (G n) inter_subset_right (hG n) (hG' n) (S n) (hSH n)
      ⟨_, hpos n, hS n⟩
    choose δ hδ hUδ using hU
    have hUne (n : ℕ) : (U n).Nonempty := by
      have h1 : #(S n) ≠ 0 := Cardinal.mk_ne_zero_iff.mpr (hSne n).to_subtype
      exact nonempty_coe_sort.mp (Cardinal.mk_ne_zero_iff.mp fun h2 =>
        h1 (nonpos_iff_eq_zero.mp (h2 ▸ hSU n)))
    let J : Type := Σ n, U n
    let N (j : J) : Set X := ball (j.2 : X) (δ j.1 / 3) ∩ G j.1
    refine ⟨J, N, ?_, ⟨fun j => isOpen_ball.inter (hG _), fun j => ⟨j.2, mem_ball_self (by
      have := hδ j.1
      positivity), hUG _ j.2.property⟩, ?_, ?_⟩, ?_⟩
    · exact Infinite.of_injective (fun n : ℕ => (⟨n, _, (hUne n).some_mem⟩ : J))
        fun m n h => congrArg Sigma.fst h
    · rintro ⟨n, s⟩ ⟨m, t⟩ h
      by_cases hnm : n = m
      · subst hnm
        exact (disjoint_balls (hUδ n) fun h1 => h (congrArg (Sigma.mk n) h1)).mono inter_subset_left
          inter_subset_left
      · exact (disjoint_balls hT fun h1 => hnm (e.injective h1)).mono
          (inter_subset_right.trans inter_subset_left) (inter_subset_right.trans inter_subset_left)
    · intro x
      have h1 : {n | (ball (e n : X) (ε / 3) ∩ ball x (ε / 6)).Nonempty}.Finite :=
        ((subsingleton_near hT x).preimage e.injective).finite
      refine ⟨ball x (ε / 6) ∩ ⋂ n ∈ h1.toFinset, ball x (δ n / 6),
        inter_mem (ball_mem_nhds _ (by positivity)) ((biInter_finset_mem _).mpr fun n _ =>
          ball_mem_nhds _ (by have := hδ n; positivity)), ?_⟩
      refine (h1.biUnion fun n _ =>
        ((subsingleton_near (hUδ n) x).finite.image (Sigma.mk n))).subset ?_
      rintro ⟨n, s⟩ ⟨y, hy, hy'⟩
      have h2 : (ball (e n : X) (ε / 3) ∩ ball x (ε / 6)).Nonempty := ⟨y, hy.2.1, hy'.1⟩
      exact mem_biUnion h2 ⟨s, ⟨y, hy.1, mem_iInter₂.mp hy'.2 n (h1.mem_toFinset.mpr h2)⟩, rfl⟩
    · have h1 : #I ≤ #J := by
        simp only [I, J, Cardinal.mk_sigma]
        exact Cardinal.sum_le_sum _ _ hSU
      obtain ⟨g⟩ := Cardinal.le_def _ _ |>.mp h1
      exact ⟨invFun g, invFun_surjective g.injective⟩
  · push Not at h
    have h1 (n : ℕ) : Finite (S n) := (h (S n) (hSH n) ⟨_, hpos n, hS n⟩)
    obtain ⟨N, hN⟩ := exists_nice_nat hX
    exact ⟨ℕ, N, inferInstance, hN, exists_surjective_nat I⟩

/-- For finitely many nonempty open sets in a noncompact metric space there are smaller nonempty
open sets, a family of nonempty open sets that is a `π`-base for all of them, and a locally finite
family with the same index set of disjoint nonempty open sets that are disjoint from them. -/
theorem exists_families (hX : ¬ CompactSpace X) {ι : Type} [Finite ι] [Nonempty ι]
    {W : ι → Set X} (hW : ∀ i, IsOpen (W i) ∧ (W i).Nonempty) :
    ∃ (J : Type) (N B : J → Set X) (V : ι → Set X), Infinite J ∧ IsNice N ∧
      (∀ j, IsOpen (B j) ∧ (B j).Nonempty) ∧
      (∀ i, V i ⊆ W i ∧ IsOpen (V i) ∧ (V i).Nonempty) ∧ (∀ i j, Disjoint (V i) (N j)) ∧
      ∀ i, ∀ G ⊆ V i, IsOpen G → G.Nonempty → ∃ j, B j ⊆ G := by
  choose H hHW hHo hHn hom using fun i => exists_homogeneous (hW i).1 (hW i).2
  choose J N B hJ hN hB hBG using fun i => exists_family hX (hHo i) (hHn i) (hom i)
  obtain ⟨i₀, hi₀⟩ := Finite.exists_max fun i => #(J i)
  have hJ₀ : Infinite (J i₀) := hJ i₀
  have h1 (i : ι) : ∃ σ : J i₀ → J i, Surjective σ := by
    have : Infinite (J i) := hJ i
    obtain ⟨g⟩ := (Cardinal.le_def _ _).mp (hi₀ i)
    exact ⟨invFun g, invFun_surjective g.injective⟩
  choose σ hσ using h1
  obtain ⟨e, he⟩ : ∃ e : J i₀ → ι × J i₀, Surjective e := by
    have h2 : #(ι × J i₀) ≤ #(J i₀) := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.mul_le_of_le (Cardinal.aleph0_le_mk _)
        ((Cardinal.lt_aleph0_of_finite ι).le.trans (Cardinal.aleph0_le_mk _)) le_rfl
    obtain ⟨g⟩ := (Cardinal.le_def _ _).mp h2
    exact ⟨invFun g, invFun_surjective g.injective⟩
  have h3 (i : ι) : ∃ V ⊆ H i, IsOpen V ∧ V.Nonempty ∧ {j | (N i₀ j ∩ V).Nonempty}.Finite := by
    obtain ⟨x, hx⟩ := hHn i
    obtain ⟨U, hU, hUf⟩ := (hN i₀).locallyFinite x
    obtain ⟨O, hOU, hO, hxO⟩ := _root_.mem_nhds_iff.mp hU
    exact ⟨O ∩ H i, inter_subset_right, hO.inter (hHo i), ⟨x, hxO, hx⟩,
      hUf.subset fun j hj => hj.mono (inter_subset_inter_right _ (inter_subset_left.trans hOU))⟩
  choose V hVH hVo hVn hVf using h3
  let D : Set (J i₀) := ⋃ i, {j | (N i₀ j ∩ V i).Nonempty}
  have hD : D.Finite := finite_iUnion hVf
  have h4 : #(Dᶜ : Set (J i₀)) = #(J i₀) :=
    Cardinal.mk_compl_of_infinite D (hD.lt_aleph0.trans_le (Cardinal.aleph0_le_mk _))
  obtain ⟨f⟩ := Cardinal.eq.mp h4.symm
  have hf : Injective fun j => (f j : J i₀) := Subtype.val_injective.comp f.injective
  refine ⟨J i₀, fun j => N i₀ (f j), fun j => B (e j).1 (σ _ (e j).2), V, hJ₀,
    ⟨fun j => (hN i₀).isOpen _, fun j => (hN i₀).nonempty _,
      fun j k hjk => (hN i₀).disjoint (hf.ne hjk), (hN i₀).locallyFinite.comp_injective hf⟩,
    fun j => hB _ _, fun i => ⟨(hVH i).trans (hHW i), hVo i, hVn i⟩, fun i j => ?_,
    fun i G hG hGo hGn => ?_⟩
  · refine disjoint_left.mpr fun x hx hx' => (f j).property ?_
    exact mem_iUnion.mpr ⟨i, x, hx', hx⟩
  · obtain ⟨j, hj⟩ := hBG i G (hG.trans (hVH i)) hGo hGn
    obtain ⟨k, rfl⟩ := hσ i j
    obtain ⟨l, hl⟩ := he (i, k)
    refine ⟨l, ?_⟩
    dsimp only
    rw [hl]
    exact hj

end TopologyByExample.OpenProblems.Resolved.LargeFamilies
