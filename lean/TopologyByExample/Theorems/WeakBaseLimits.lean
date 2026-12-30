/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Theorems.OrbitIntersections
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Tactic.TypeStar

/-!
# Weak bases and simultaneous limits

In a weakly first countable T₁ space, a convergent set with infinitely
many terms outside a weak basic set has infinite subsets with arbitrarily
many simultaneous limits. Finite covering dimension rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakLimits

open RadialMore

variable {X : Type*} [TopologicalSpace X] {B : X → ℕ → Set X}

private theorem range_converges {f : ℕ → X} {x : X} (h : Tendsto f atTop (𝓝 x)) :
    Alpha.Converges x (range f) := by
  intro U hu
  have hf : (f ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
    rw [Nat.cofinite_eq_atTop]
    exact h hu)
  refine (hf.image f).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, hi, rfl⟩

private theorem infinite_range [T1Space X] {f : ℕ → X} {x : X}
    (h : Tendsto f atTop (𝓝 x)) (hne : x ∉ range f) : (range f).Infinite :=
  fun hf ↦ hne (hf.isClosed.mem_of_tendsto h (Eventually.of_forall (mem_range_self (f := f))))

section Indexed

variable {ι : Type*} {q : ι → X} {D : ι → ℕ → Set X}
  (ha : ∀ i, Antitone (D i)) (ho : ∀ U, IsOpen U ↔ ∀ i, q i ∈ U → ∃ n, D i n ⊆ U)

include ha ho in
private theorem extra_limit [T1Space X] {x : X} {T F H : Set X} (ht : T.Infinite)
    (hx : Alpha.Converges x T) (hn : x ∉ T)
    (hk : ∀ i, q i = x → ∃ k, Disjoint (D i k) T)
    (hf : F.Finite) (hxf : x ∉ F) (hH : IsOpen H) (hxH : x ∈ H) :
    ∃ y ∈ H, y ≠ x ∧ y ∉ F ∧ ∃ S ⊆ T, S.Infinite ∧ Alpha.Converges y S := by
  let W := (H ∩ Fᶜ) ∩ Tᶜ
  have hw : ¬ IsOpen W := by
    intro hw
    exact ht ((hx W (hw.mem_nhds ⟨⟨hxH, hxf⟩, hn⟩)).subset fun _ hz ↦ ⟨hz, fun h ↦ h.2 hz⟩)
  rw [ho] at hw
  push Not at hw
  obtain ⟨y, hy, hbad⟩ := hw
  obtain ⟨m, hm⟩ := (ho _).mp (hH.inter hf.isClosed.isOpen_compl) y hy.1
  have hit (k : ℕ) : ∃ z ∈ D y k, z ∈ T := by
    by_contra! h
    exact hbad (max m k) fun z hz ↦
      ⟨hm (ha y (le_max_left ..) hz), h z (ha y (le_max_right ..) hz)⟩
  have hne : q y ≠ x := by
    intro h
    obtain ⟨k, hk⟩ := hk y h
    obtain ⟨z, hz, hzt⟩ := hit k
    exact disjoint_left.mp hk hz hzt
  choose f hb ht' using hit
  have hty : Tendsto f atTop (𝓝 (q y)) := by
    apply tendsto_nhds.mpr
    intro U hu hyu
    obtain ⟨k, hk⟩ := (ho U).mp hu y hyu
    exact (eventually_ge_atTop k).mono fun j hj ↦ hk (ha y hj (hb j))
  have hs : range f ⊆ T := range_subset_iff.mpr ht'
  exact ⟨q y, hy.1.1, hne, hy.1.2, _, hs, infinite_range hty fun h ↦ hy.2 (hs h),
    range_converges hty⟩

include ha ho in
private theorem indexed_many_limits [T1Space X] {x : X} {S : Set X}
    (hs : Alpha.Converges x S) (hbad : S.Infinite) (hn : x ∉ S)
    (hk : ∀ i, q i = x → ∃ k, Disjoint (D i k) S) (m : ℕ) :
    ∃ (T : Set X) (p : Fin m → X), T ⊆ S ∧ T.Infinite ∧ Function.Injective p ∧
      x ∉ range p ∧ ∀ i, Alpha.Converges (p i) T := by
  induction m with
  | zero =>
    exact ⟨_, Fin.elim0, subset_rfl, hbad, fun _ _ _ ↦ Subsingleton.elim _ _,
      fun ⟨i, _⟩ ↦ i.elim0, fun i ↦ i.elim0⟩
  | succ m ih =>
    obtain ⟨T, p, hT, ht, hp, hxp, hc⟩ := ih
    have hx : Alpha.Converges x T := fun U hu ↦ (hs U hu).subset
      (sdiff_subset_sdiff_left hT)
    obtain ⟨y, -, hy, hyp, U, hu, hU, hcy⟩ := extra_limit ha ho ht hx
      (fun h ↦ hn (hT h)) (fun i hi ↦ (hk i hi).imp fun _ h ↦ h.mono_right hT)
      (finite_range p) hxp isOpen_univ (mem_univ x)
    refine ⟨U, Fin.cons y p, hu.trans hT, hU, Fin.cons_injective_iff.mpr ⟨hyp, hp⟩, ?_, ?_⟩
    · rintro ⟨i, he⟩
      cases i using Fin.cases with
      | zero => exact hy he
      | succ j => exact hxp ⟨j, he⟩
    intro i
    cases i using Fin.cases with
    | zero => exact hcy
    | succ j => exact fun V hv ↦ (hc j V hv).subset (sdiff_subset_sdiff_left hu)

end Indexed

/-- A uniform finite bound on the number of limits of an infinite set. -/
def Bounded (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ m : ℕ, ∀ (T : Set X) (p : Fin m → X), T.Infinite → Function.Injective p →
    (∀ i, Alpha.Converges (p i) T) → False

/-- A bound on simultaneous limits forces a converging set to meet every
level of at least one of the decreasing families over its limit. -/
theorem Bounded.hits [T1Space X] (h : Bounded X) {ι : Type*} {q : ι → X}
    {D : ι → ℕ → Set X} (ha : ∀ i, Antitone (D i))
    (ho : ∀ U, IsOpen U ↔ ∀ i, q i ∈ U → ∃ n, D i n ⊆ U)
    {x : X} {S : Set X} (hs : Alpha.Converges x S) (hi : S.Infinite) (hn : x ∉ S) :
    ∃ i, q i = x ∧ ∀ k, (D i k ∩ S).Nonempty := by
  by_contra! he
  obtain ⟨m, hm⟩ := h
  obtain ⟨T, p, -, ht, hp, -, hc⟩ := indexed_many_limits ha ho hs hi hn
    (fun i e ↦ (he i e).imp fun _ hh ↦ disjoint_iff_inter_eq_empty.mpr hh) m
  exact hm T p ht hp hc

/-- Unique sequential limits give a bound of one. -/
theorem bounded_of_unique [UniqueSequentialLimitsSpace X] : Bounded X := by
  refine ⟨2, fun T p ht hp hc ↦ ?_⟩
  let e := ht.natEmbedding T
  let f : ℕ → X := fun n ↦ (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have he (i) : Tendsto f atTop (𝓝 (p i)) := by
    intro U hu
    rw [← Nat.cofinite_eq_atTop]
    exact mem_cofinite.mpr (((hc i U hu).preimage hf.injOn).subset
      fun n hn ↦ ⟨(e n).property, hn⟩)
  exact hp.ne (by decide : (0 : Fin 2) ≠ 1)
    (UniqueSequentialLimitsSpace.eq_of_tendsto (he 0) (he 1))

/-- Covering dimension at most n bounds the number of limits by n + 1. -/
theorem bounded_of_dimension [T1Space X] [FiniteDimensionalSpace X] : Bounded X := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  refine ⟨n + 2, fun T p ht hp hc ↦ ?_⟩
  obtain ⟨V, hv, hm, he⟩ := OrbitIntersections.dimension hn p hp
  have hf : (⋃ i, T \ V i).Finite :=
    finite_iUnion fun i ↦ hc i _ ((hv i).mem_nhds (hm i))
  obtain ⟨z, hz, hz'⟩ := (ht.sdiff hf).nonempty
  exact he ⟨z, fun i ↦ by_contra fun h ↦ hz' (mem_iUnion.mpr ⟨i, hz, h⟩)⟩

variable (ha : ∀ x, Antitone (B x)) (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U)

variable (hr : ∀ x n, x ∈ B x n)

include ha ho hr in
/-- If a weak basic set misses infinitely many terms of a converging set, one
can thin the remainder to obtain arbitrarily many simultaneous limits. -/
theorem many_limits [T1Space X] {x : X} {S : Set X} (hs : Alpha.Converges x S)
    {k : ℕ} (hbad : (S \ B x k).Infinite) (m : ℕ) :
    ∃ (T : Set X) (p : Fin m → X), T ⊆ S \ B x k ∧ T.Infinite ∧ Function.Injective p ∧
      x ∉ range p ∧ ∀ i, Alpha.Converges (p i) T := by
  refine indexed_many_limits (q := id) ha ho (x := x) (S := S \ B x k)
    (fun U hu ↦ (hs U hu).subset (sdiff_subset_sdiff_left sdiff_subset)) hbad
    (fun h ↦ h.2 (hr x k)) ?_ m
  rintro _ rfl
  exact ⟨k, disjoint_left.mpr fun _ hz ht ↦ ht.2 hz⟩

private def Absorbs (B : X → ℕ → Set X) : Prop :=
  ∀ ⦃x : X⦄ ⦃S : Set X⦄, Alpha.Converges x S → ∀ n, (S \ B x n).Finite

include ha ho hr in
private theorem absorbs_bounded [T1Space X] (h : Bounded X) : Absorbs B := by
  intro x S hs k
  by_contra hbad
  obtain ⟨m, hm⟩ := h
  obtain ⟨T, p, -, ht, hp, -, hc⟩ := many_limits ha ho hr hs hbad m
  exact hm T p ht hp hc

include ha ho hr in
private theorem absorbs_local [LocallyHausdorffSpace X] : Absorbs B := by
  have : T1Space X := LocallyHausdorffSpace.t1
  intro x S hs k
  by_contra hbad
  obtain ⟨V, hv, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨H, hH, hoH, hxH⟩ := mem_nhds_iff.mp hv
  have hx : Alpha.Converges x (S \ B x k) := fun U hu ↦
    (hs U hu).subset (sdiff_subset_sdiff_left sdiff_subset)
  obtain ⟨y, hy, hne, -, T, hT, hti, hcy⟩ := extra_limit (q := id) ha ho hbad hx
    (fun h ↦ h.2 (hr x k)) (by rintro _ rfl; exact ⟨k, disjoint_left.mpr fun _ hz ht ↦ ht.2 hz⟩)
    finite_empty (notMem_empty x) hoH hxH
  have : T2Space H := (IsEmbedding.inclusion hH).t2Space
  obtain ⟨U, W, hu, hw, hu', hw', hd⟩ := t2_separation
    (show (⟨y, hy⟩ : H) ≠ ⟨x, hxH⟩ from fun h ↦ hne (congrArg Subtype.val h))
  have huO := hoH.isOpenEmbedding_subtypeVal.isOpenMap U hu
  have hwO := hoH.isOpenEmbedding_subtypeVal.isOpenMap W hw
  have huf := hcy _ (huO.mem_nhds (mem_image_of_mem _ hu'))
  have hwf := hx _ (hwO.mem_nhds (mem_image_of_mem _ hw'))
  obtain ⟨z, hz, hn⟩ := (hti.sdiff (huf.union hwf)).nonempty
  have hU : z ∈ Subtype.val '' U := by_contra fun h ↦ hn (Or.inl ⟨hz, h⟩)
  have hW : z ∈ Subtype.val '' W := by_contra fun h ↦ hn (Or.inr ⟨hT hz, h⟩)
  exact disjoint_left.mp (disjoint_image_of_injective Subtype.val_injective hd) hU hW

variable (href : ∀ x (U : Set X), IsOpen U → x ∈ U → ∃ n, B x n ⊆ U)

include ha href in
private theorem alpha_of_absorbs (h : Absorbs B) : Alpha.Space .one X := by
  constructor
  intro x S hs _
  let P (n : ℕ) := S n ∩ B x n
  have sub (n : ℕ) : P n ⊆ S n := inter_subset_left
  have large (n : ℕ) : (S n \ P n).Finite :=
    (h (hs n).2.2 n).subset fun _ hz ↦ ⟨hz.1, fun hb ↦ hz.2 ⟨hz.1, hb⟩⟩
  have hi : (P 0).Infinite := by
    intro hfin
    apply (hs 0).2.1
    exact (hfin.union (large 0)).subset fun z hz ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hz, hn⟩
  refine ⟨⋃ n, P n, iUnion_mono sub, countable_iUnion fun n ↦ (hs n).1.mono (sub n),
    hi.mono (subset_iUnion _ 0), ?_,
    fun n ↦ (large n).subset (sdiff_subset_sdiff_right (subset_iUnion _ n))⟩
  intro V hv
  obtain ⟨U, hsU, hu, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨k, hk⟩ := href x U hu hx
  have hf : (⋃ n ∈ Finset.range k, S n \ V).Finite :=
    (Finset.range k).finite_toSet.biUnion fun n _ ↦ (hs n).2.2 _ hv
  apply hf.subset
  rintro z ⟨hz, hn⟩
  obtain ⟨n, hzn, hzb⟩ := mem_iUnion.mp hz
  have hlt : n < k := lt_of_not_ge fun he ↦ hn (hsU (hk (ha x he hzb)))
  exact mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hlt, hzn, hn⟩

include hr href in
private theorem first_of_absorbs [T1Space X] [FrechetUrysohnSpace X] (h : Absorbs B) :
    FirstCountableTopology X := by
  constructor
  intro x
  have hb (n : ℕ) : B x n ∈ 𝓝 x := by
    by_contra hn
    have hcl : x ∈ closure (B x n)ᶜ := by
      rwa [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
    obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hcl
    have hs : range f ⊆ (B x n)ᶜ := range_subset_iff.mpr hf
    exact infinite_range ht (fun hx ↦ hs hx (hr x n))
      ((h (range_converges ht) n).subset fun _ hz ↦ ⟨hz, hs hz⟩)
  have hB : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (B x) := by
    refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := href x V hv hx
      exact ⟨n, trivial, hn.trans hs⟩
    exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (hb n) hn
  exact hB.isCountablyGenerated

variable [Weak X]

/-- A finite bound on simultaneous limits suffices for α₁. -/
theorem Bounded.alpha [T1Space X] (h : Bounded X) : Alpha.Space .one X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  exact alpha_of_absorbs ha (fun x U hu ↦ (ho U).mp hu x) (absorbs_bounded ha ho hr h)

/-- Under the same bound, Fréchet–Urysohn gives first countability. -/
theorem Bounded.first [T1Space X] [FrechetUrysohnSpace X] (h : Bounded X) :
    FirstCountableTopology X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  exact first_of_absorbs hr (fun x U hu ↦ (ho U).mp hu x) (absorbs_bounded ha ho hr h)

/-- Finite covering dimension gives α₁ in a weakly first countable T₁ space. -/
theorem alpha_of_dimension [T1Space X] [FiniteDimensionalSpace X] : Alpha.Space .one X :=
  bounded_of_dimension.alpha

/-- Local Hausdorffness gives α₁ in a weakly first countable space. -/
theorem alpha_of_local [LocallyHausdorffSpace X] : Alpha.Space .one X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  exact alpha_of_absorbs ha (fun x U hu ↦ (ho U).mp hu x) (absorbs_local ha ho hr)

variable [FrechetUrysohnSpace X]

/-- In a finite-dimensional Fréchet–Urysohn T₁ space, weak first countability
implies first countability. -/
theorem first_of_dimension [T1Space X] [FiniteDimensionalSpace X] :
    FirstCountableTopology X :=
  bounded_of_dimension.first

/-- In a locally Hausdorff Fréchet–Urysohn space, weak first countability
implies first countability. -/
theorem first_of_local [LocallyHausdorffSpace X] : FirstCountableTopology X := by
  have : T1Space X := LocallyHausdorffSpace.t1
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  exact first_of_absorbs hr (fun x U hu ↦ (ho U).mp hu x) (absorbs_local ha ho hr)

end TopologyByExample.WeakLimits
