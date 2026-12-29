/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Resolved.LeastUniverse
public import TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable
import TopologyByExample.OpenProblems.Resolved.MeasurableUniverse
public import TopologyByExample.Theorems.ParacompactRealcompactness
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.ProximalCovers
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Cardinals.SpacesCore
import Mathlib.Tactic

/-!
# Dieudonné completeness and cleavability over separable metric spaces

At a point in the closure of the evaluation image, the fibres of countable
coordinate restrictions generate a countably complete filter. Cleavability
makes this an ultrafilter. Thus below the first measurable cardinal such a space
is realcompact.

Conversely, on a set carrying a free countably complete ultrafilter, construct
a dense subspace of a Cantor cube with one block of coordinates for each subset.
Each block eventually reads off membership of its subset. The countable chain
condition forces the ultrafilter to be Cauchy for every compatible uniformity,
but the singleton blocks prevent convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Resolved.MetricCleavers

open Forcing LeastUniverse EncyclopediaAndHandbook

section Positive

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T35Space X]
  [MetrizableSpace Y]

omit [T35Space X] in
private theorem realized (hx : BelowMeasurable X) (u : Ultrafilter X)
    (hu : RealConvergent (u : Filter X)) {Z : Type} [TopologicalSpace Z]
    [MetrizableSpace Z] {f : X → Z} (hf : Continuous f) :
    ∃ x, Tendsto f (u : Filter X) (𝓝 (f x)) := by
  have : RealcompactSpace (range f) :=
    realcompactSpace_of_metrizable_of_belowMeasurable (hx.of_le mk_range_le)
  obtain ⟨⟨_, x, rfl⟩, ht⟩ :=
    hu.exists_tendsto_of_realcompactSpace (f := rangeFactorization f) (hf.subtype_mk _)
  exact ⟨x, tendsto_subtype_rng.mp ht⟩

/-- Cleavability over any metrizable space suffices below the first measurable cardinal. -/
public theorem realcompact (hx : BelowMeasurable X) (h : IsCleavableOver X Y) :
    RealcompactSpace X := by
  classical
  refine ⟨⟨isEmbedding_realEvaluation, isClosed_of_closure_subset ?_⟩⟩
  intro z hz
  obtain ⟨u, hu⟩ := exists_real_ultrafilter_of_mem_evaluation_closure hz
  have hu' (f : C(X, ℝ)) : Tendsto f (u : Filter X) (𝓝 (z f)) :=
    tendsto_pi_nhds.mp hu f
  have hr : RealConvergent (u : Filter X) := fun f ↦ ⟨_, hu' f⟩
  let F (s : Set C(X, ℝ)) := {x : X | ∀ f ∈ s, f x = z f}
  have hn (s : Set C(X, ℝ)) (hs : s.Countable) : (F s).Nonempty := by
    have : Countable s := hs.to_subtype
    let g (x : X) (f : s) := f.val x
    have hg : Continuous g := continuous_pi fun f ↦ f.val.continuous
    obtain ⟨x, ht⟩ := realized hx u hr hg
    exact ⟨x, fun f hf ↦ tendsto_nhds_unique (tendsto_pi_nhds.mp ht ⟨f, hf⟩) (hu' f)⟩
  let v : Filter X :=
    { sets := {A | ∃ s, s.Countable ∧ F s ⊆ A}
      univ_sets := ⟨∅, countable_empty, subset_univ _⟩
      sets_of_superset := by
        rintro _ _ ⟨s, hs, he⟩ hh
        exact ⟨s, hs, he.trans hh⟩
      inter_sets := by
        rintro _ _ ⟨s, hs, he⟩ ⟨t, ht, hf⟩
        exact ⟨s ∪ t, hs.union ht, fun x h ↦
          ⟨he fun f hm ↦ h f (Or.inl hm), hf fun f hm ↦ h f (Or.inr hm)⟩⟩ }
  have hv : v.NeBot := by
    rw [Filter.neBot_iff, Ne, ← empty_mem_iff_bot]
    rintro ⟨s, hs, he⟩
    exact (hn _ hs).ne_empty (eq_empty_of_subset_empty he)
  have hcc : CountableInterFilter v := by
    constructor
    intro S hs hm
    choose t ht he using fun A : S ↦
      (show ∃ s, s.Countable ∧ F s ⊆ A.val from hm A.val A.prop)
    have : Countable S := hs.to_subtype
    refine ⟨⋃ A, t A, countable_iUnion ht, fun x hh ↦ mem_sInter.mpr fun A ha ↦ ?_⟩
    exact he ⟨A, ha⟩ fun f hf ↦ hh f (mem_iUnion.mpr ⟨_, hf⟩)
  have hvu (A : Set X) : Aᶜ ∉ v ↔ A ∈ v := by
    refine ⟨fun ha ↦ ?_, fun hv' hc ↦ ?_⟩
    · let := TopologicalSpace.metrizableSpaceMetric Y
      obtain ⟨f, hf, hA⟩ := h A
      obtain ⟨a, ht⟩ := realized hx u hr hf
      let g : C(X, ℝ) := ⟨fun x ↦ dist (f x) (f a), hf.dist continuous_const⟩
      have hz' : z g = 0 :=
        (tendsto_nhds_unique (hu' g) (ht.dist tendsto_const_nhds)).trans (dist_self _)
      have hh : F {g} ∈ v := ⟨{g}, countable_singleton _, Subset.rfl⟩
      have hk {x : X} (hx : x ∈ F {g}) : f x = f a :=
        dist_eq_zero.mp ((hx g rfl).trans hz')
      by_cases hm : a ∈ A
      · refine mem_of_superset hh fun x he ↦ ?_
        rw [← hA]
        exact ⟨a, hm, (hk he).symm⟩
      · refine (ha (mem_of_superset hh fun x he hx ↦ hm ?_)).elim
        rw [← hA]
        exact ⟨x, hx, hk he⟩
    · obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem (inter_mem hv' hc)
      exact hx' hx
  obtain ⟨x, hx'⟩ := hx.out (Ultrafilter.ofComplNotMemIff v hvu) hcc
  refine ⟨x, funext fun f ↦ ?_⟩
  have hh : F {f} ∈ v := ⟨{f}, countable_singleton _, Subset.rfl⟩
  obtain ⟨y, hy, he⟩ := Filter.nonempty_of_mem (inter_mem hh (show {x} ∈ v from hx'))
  exact (show y = x from he) ▸ hy f rfl

end Positive

/-! ## The obstruction from a countably complete ultrafilter -/

private theorem cauchy {I : Type} [UniformSpace I] [WeaklyLindelofSpace I]
    (u : Ultrafilter I) [CountableInterFilter (u : Filter I)] :
    Cauchy (u : Filter I) := by
  refine cauchy_iff.mpr ⟨inferInstance, fun V hv ↦ ?_⟩
  obtain ⟨W, ho, hc, hl, hs⟩ := ProximalSpace.small_cover hv
  have hn := WeaklyLindelofSpace.countable_nonempty hl ho
  have he : ∃ i, W i ∈ u := by
    by_contra! h
    have hm : ∀ᶠ x in (u : Filter I), ∀ i ∈ {i | (W i).Nonempty}, x ∉ W i :=
      (eventually_countable_ball hn).mpr fun i _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (h i)
    obtain ⟨x, hx⟩ := hm.exists
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, W i by rw [hc]; trivial)
    exact hx i ⟨x, hi⟩ hi
  obtain ⟨i, hi⟩ := he
  exact ⟨W i, hi, fun ⟨x, y⟩ h ↦ hs i x (subset_closure h.1) y (subset_closure h.2)⟩

private theorem no_limit {X : Type} [TopologicalSpace X]
    (h : IsCleavableOver X (ℕ → Bool)) {u : Ultrafilter X}
    [hc : CountableInterFilter (u : Filter X)] (x : X)
    (hu : (u : Filter X) ≤ 𝓝 x) : {x} ∈ u := by
  obtain ⟨f, hf, he⟩ := h {x}
  have hs : BelowMeasurable (ℕ → Bool) :=
    BelowMeasurable.pi BelowMeasurable.of_countable fun _ ↦ BelowMeasurable.of_countable
  obtain ⟨y, hy⟩ := BelowMeasurable.fiber u hc hs f
  have ht : Tendsto f (u : Filter X) (𝓝 y) := tendsto_nhds_of_eventually_eq hy
  have hh : f x = y := tendsto_nhds_unique ((hf.tendsto x).mono_left hu) ht
  refine mem_of_superset hy fun z hz ↦ ?_
  rw [← he]
  exact ⟨x, rfl, hh.trans (show f z = y from hz).symm⟩

open Cardinals in
private theorem table (I D : Type) [Infinite I] [Infinite D]
    (h : #D ≤ #I) (hp : (2 : Cardinal) ^ #I ≤ 2 ^ #D) :
    ∃ (F : I → Set I × ℕ → Bool) (S : Set I), #S = #D ∧ Dense (F '' S) ∧
      ∀ x, ∃ n : ℕ, ∀ m ≥ n, ∀ A, F x (A, m) = true ↔ x ∈ A := by
  classical
  have hc : #(Set I × ℕ) = #(Set I) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq]
  have hle : #(Set I × ℕ) ≤ #(Set D) := by rw [hc, mk_set, mk_set]; exact hp
  obtain ⟨e⟩ := hle
  have hI : #(IndepCarrier D × ℕ) = #D := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_indepCarrier, mk_mul_aleph0_eq]
  obtain ⟨b⟩ := hI.le.trans h
  have : Nonempty (IndepCarrier D × ℕ) :=
    (aleph0_le_mk_iff.mp (hI.symm ▸ aleph0_le_mk D)).nonempty
  let a := Function.invFun b
  let F (x : I) (t : Set I × ℕ) :=
    if t.2 < (a x).2 then decide ((a x).1 ∈ indepSet (e t)) else decide (x ∈ t.1)
  have hs : #(range b) = #D := by
    simpa only [lift_id, hI] using mk_range_eq_of_injective b.injective
  refine ⟨F, range b, hs, ?_,
    fun x ↦ ⟨(a x).2, fun m hm A ↦ by simp [F, hm.not_gt]⟩⟩
  intro f
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp ho f hu
  let P := (s.filter fun t ↦ f t = true).image e
  let N := (s.filter fun t ↦ f t = false).image e
  have hd : Disjoint P N := by
    refine Finset.disjoint_left.mpr ?_
    intro y hp hn
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨u, hu, he⟩ := Finset.mem_image.mp hn
    obtain rfl := e.injective he
    exact Bool.noConfusion ((Finset.mem_filter.mp ht).2.symm.trans (Finset.mem_filter.mp hu).2)
  obtain ⟨z, hp, hn⟩ := (indepSet_bool_comb_infinite P N hd).nonempty
  let x := b (z, s.sup Prod.snd + 1)
  have hx : a x = (z, s.sup Prod.snd + 1) := Function.leftInverse_invFun b.injective _
  refine ⟨F x, hs fun t ht ↦ ?_, ⟨x, mem_range_self _, rfl⟩⟩
  have hlt : t.2 < s.sup Prod.snd + 1 := Nat.lt_succ_of_le (Finset.le_sup ht)
  have he : F x t = f t := by
    simp only [F, hx, ite_eq_left hlt]
    cases hf : f t with
    | true =>
      exact decide_eq_true (mem_iInter₂.mp hp _ (Finset.mem_image.mpr
        ⟨t, Finset.mem_filter.mpr ⟨ht, hf⟩, rfl⟩))
    | false =>
      exact decide_eq_false (mem_iInter₂.mp hn _ (Finset.mem_image.mpr
        ⟨t, Finset.mem_filter.mpr ⟨ht, hf⟩, rfl⟩))
  rw [he]
  exact (hv t ht).2

/-- When the power sets have equal size, the independent rows can be confined to
a dense subset of the smaller cardinality. Every block still cleaves its subset. -/
public theorem cleavingSpace (I D : Type) [Infinite I] [Infinite D]
    (h : #D ≤ #I) (hp : (2 : Cardinal) ^ #I ≤ 2 ^ #D) :
    ∃ (_ : TopologicalSpace I) (S : Set I), #S = #D ∧ Dense S ∧ T35Space I ∧
      WeaklyLindelofSpace I ∧ IsCleavableOver I (ℕ → Bool) := by
  classical
  obtain ⟨F, S, hS, hd, he⟩ := table I D h hp
  let t := TopologicalSpace.induced F inferInstance
  let : TopologicalSpace I := t
  have hi : IsInducing F := ⟨rfl⟩
  have hs (A : Set I) {x y} (hxy : (fun n ↦ F x (A, n)) = (fun n ↦ F y (A, n))) :
      x ∈ A ↔ y ∈ A := by
    obtain ⟨n, hn⟩ := he x
    obtain ⟨m, hm⟩ := he y
    exact (hn _ (le_max_left n m) _).symm.trans
      (by rw [congrFun hxy (max n m)]; exact hm _ (le_max_right n m) _)
  have hb : IsEmbedding F := ⟨hi, fun x y hxy ↦ (hs {y} (x := x) (y := y)
    (by rw [hxy])).mpr rfl⟩
  have hr : DenseRange F := hd.mono (image_subset_range _ _)
  refine ⟨t, S, hS, hi.dense_iff.mpr fun x ↦ hd (F x), hb.t35Space, ?_, ?_⟩
  · exact WeaklyLindelofSpace.of_ccc
      (ccc_of_isDenseInducing ⟨hi, hr⟩ (ccc_pi_of_separable (Y := fun _ ↦ Bool)))
  · intro A
    refine ⟨fun x n ↦ F x (A, n), continuous_pi fun n ↦
      (continuous_apply (A, n)).comp hi.continuous, Subset.antisymm ?_ (subset_preimage_image _ _)⟩
    rintro x ⟨y, hy, he'⟩
    exact (hs A he').mp hy

private theorem bad {I : Type} (h : ¬ BelowMeasurable I) :
    ¬ CleavableOverSeparableMetricDieudonneComplete := by
  classical
  have : Infinite I := by
    by_contra! hi
    exact h BelowMeasurable.of_countable
  obtain ⟨t, _, _, _, ht, hcc, hcl⟩ := cleavingSpace I I le_rfl le_rfl
  intro H
  obtain ⟨-, v, hv, hc⟩ := H I (ℕ → Bool) ht inferInstance inferInstance hcl
  have hex : ∃ u : Ultrafilter I, CountableInterFilter (u : Filter I) ∧ ∀ x, {x} ∉ u := by
    by_contra! he
    exact h ⟨he⟩
  obtain ⟨u, huc, hu⟩ := hex
  have key {Z : Type} [τ : TopologicalSpace Z] (hcc : WeaklyLindelofSpace Z)
      (v : UniformSpace Z) (hv : v.toTopologicalSpace = τ) (hc : @CompleteSpace Z v)
      (w : Ultrafilter Z) [CountableInterFilter (w : Filter Z)] :
      ∃ x, (w : Filter Z) ≤ 𝓝 x := by
    subst τ
    let := v
    exact cauchy_iff_exists_le_nhds.mp (cauchy w)
  obtain ⟨x, hx⟩ := key hcc v hv hc u
  exact hu x (no_limit hcl x hx)

/-- TBE-OP-4100 is equivalent to the nonexistence of a free countably complete ultrafilter. -/
public theorem op4100_iff :
    CleavableOverSeparableMetricDieudonneComplete ↔ ∀ I : Type, BelowMeasurable I := by
  refine ⟨fun h I ↦ by_contra fun hn ↦ bad hn h, ?_⟩
  intro h X Y _ _ hx hy _ hcl
  have : RealcompactSpace X := realcompact (h X) hcl
  exact ⟨hx, (dieudonneComplete_of_realcompact (X := X)).out⟩

/-- With no Grothendieck universe every such space is Dieudonné complete. -/
public theorem op4100 (h : ¬ ∃ U : ZFSet.{0}, IsUniverseIn univ U) :
    CleavableOverSeparableMetricDieudonneComplete :=
  op4100_iff.mpr fun _ ↦ by_contra fun hn ↦ h (MeasurableUniverse.exists_universe hn)

/-- With a supercompact cardinal the conclusion fails even for Cantor-valued cleaving maps. -/
public theorem not_op4100 (h : ∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) :
    ¬ CleavableOverSeparableMetricDieudonneComplete := by
  obtain ⟨κ, hκ⟩ := h
  obtain ⟨_, hn⟩ := SupercompactMeasurable.exists_not_belowMeasurable hκ
  exact bad hn

end TopologyByExample.OpenProblems.Resolved.MetricCleavers
