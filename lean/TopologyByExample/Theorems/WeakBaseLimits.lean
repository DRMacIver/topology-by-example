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

variable (ha : ∀ x, Antitone (B x)) (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U)

include ha ho in
private theorem extra_limit [T1Space X] {x : X} {T F H : Set X} (ht : T.Infinite)
    (hx : Alpha.Converges x T) (hn : x ∉ T) (hk : ∃ k, Disjoint (B x k) T)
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
  have hit (k : ℕ) : ∃ z ∈ B y k, z ∈ T := by
    by_contra! h
    exact hbad (max m k) fun z hz ↦
      ⟨hm (ha y (le_max_left ..) hz), h z (ha y (le_max_right ..) hz)⟩
  have hne : y ≠ x := by
    rintro rfl
    obtain ⟨k, hk⟩ := hk
    obtain ⟨z, hz, hzt⟩ := hit k
    exact disjoint_left.mp hk hz hzt
  choose f hb ht' using hit
  have hty : Tendsto f atTop (𝓝 y) := by
    apply tendsto_nhds.mpr
    intro U hu hyu
    obtain ⟨k, hk⟩ := (ho U).mp hu y hyu
    exact (eventually_ge_atTop k).mono fun j hj ↦ hk (ha y hj (hb j))
  have hs : range f ⊆ T := range_subset_iff.mpr ht'
  exact ⟨y, hy.1.1, hne, hy.1.2, _, hs, infinite_range hty fun h ↦ hy.2 (hs h),
    range_converges hty⟩

variable (hr : ∀ x n, x ∈ B x n)

include ha ho hr in
/-- If a weak basic set misses infinitely many terms of a converging set, one
can thin the remainder to obtain arbitrarily many simultaneous limits. -/
theorem many_limits [T1Space X] {x : X} {S : Set X} (hs : Alpha.Converges x S)
    {k : ℕ} (hbad : (S \ B x k).Infinite) (m : ℕ) :
    ∃ (T : Set X) (p : Fin m → X), T ⊆ S \ B x k ∧ T.Infinite ∧ Function.Injective p ∧
      x ∉ range p ∧ ∀ i, Alpha.Converges (p i) T := by
  induction m with
  | zero =>
    exact ⟨_, Fin.elim0, subset_rfl, hbad, fun _ _ _ ↦ Subsingleton.elim _ _,
      fun ⟨i, _⟩ ↦ i.elim0, fun i ↦ i.elim0⟩
  | succ m ih =>
    obtain ⟨T, p, hT, ht, hp, hxp, hc⟩ := ih
    have hx : Alpha.Converges x T := fun U hu ↦ (hs U hu).subset
      (sdiff_subset_sdiff_left (hT.trans sdiff_subset))
    obtain ⟨y, -, hy, hyp, U, hu, hU, hcy⟩ := extra_limit ha ho ht hx
      (fun h ↦ (hT h).2 (hr x k)) ⟨k, disjoint_left.mpr fun _ hz ht ↦ (hT ht).2 hz⟩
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

private def Absorbs (B : X → ℕ → Set X) : Prop :=
  ∀ ⦃x : X⦄ ⦃S : Set X⦄, Alpha.Converges x S → ∀ n, (S \ B x n).Finite

include ha ho hr in
private theorem absorbs_dimension [T1Space X] [FiniteDimensionalSpace X] : Absorbs B := by
  intro x S hs k
  by_contra hbad
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  obtain ⟨T, p, -, ht, hp, -, hc⟩ := many_limits ha ho hr hs hbad (n + 2)
  obtain ⟨V, hv, hm, he⟩ := OrbitIntersections.dimension hn p hp
  have hf : (⋃ i, T \ V i).Finite :=
    finite_iUnion fun i ↦ hc i _ ((hv i).mem_nhds (hm i))
  obtain ⟨z, hz, hz'⟩ := (ht.sdiff hf).nonempty
  exact he ⟨z, fun i ↦ by_contra fun h ↦ hz' (mem_iUnion.mpr ⟨i, hz, h⟩)⟩

include ha ho hr in
private theorem absorbs_local [LocallyHausdorffSpace X] : Absorbs B := by
  have : T1Space X := LocallyHausdorffSpace.t1
  intro x S hs k
  by_contra hbad
  obtain ⟨V, hv, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨H, hH, hoH, hxH⟩ := mem_nhds_iff.mp hv
  have hx : Alpha.Converges x (S \ B x k) := fun U hu ↦
    (hs U hu).subset (sdiff_subset_sdiff_left sdiff_subset)
  obtain ⟨y, hy, hne, -, T, hT, hti, hcy⟩ := extra_limit ha ho hbad hx
    (fun h ↦ h.2 (hr x k)) ⟨k, disjoint_left.mpr fun _ hz ht ↦ ht.2 hz⟩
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

include ha ho in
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
  obtain ⟨k, hk⟩ := (ho U).mp hu x hx
  have hf : (⋃ n ∈ Finset.range k, S n \ V).Finite :=
    (Finset.range k).finite_toSet.biUnion fun n _ ↦ (hs n).2.2 _ hv
  apply hf.subset
  rintro z ⟨hz, hn⟩
  obtain ⟨n, hzn, hzb⟩ := mem_iUnion.mp hz
  have hlt : n < k := lt_of_not_ge fun he ↦ hn (hsU (hk (ha x he hzb)))
  exact mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hlt, hzn, hn⟩

include hr ho in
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
      obtain ⟨n, hn⟩ := (ho V).mp hv x hx
      exact ⟨n, trivial, hn.trans hs⟩
    exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (hb n) hn
  exact hB.isCountablyGenerated

variable [Weak X]

/-- Finite covering dimension gives α₁ in a weakly first countable T₁ space. -/
theorem alpha_of_dimension [T1Space X] [FiniteDimensionalSpace X] : Alpha.Space .one X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  exact alpha_of_absorbs ha ho (absorbs_dimension ha ho hr)

/-- Local Hausdorffness gives α₁ in a weakly first countable space. -/
theorem alpha_of_local [LocallyHausdorffSpace X] : Alpha.Space .one X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  exact alpha_of_absorbs ha ho (absorbs_local ha ho hr)

variable [FrechetUrysohnSpace X]

/-- In a finite-dimensional Fréchet–Urysohn T₁ space, weak first countability
implies first countability. -/
theorem first_of_dimension [T1Space X] [FiniteDimensionalSpace X] :
    FirstCountableTopology X := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  exact first_of_absorbs ho hr (absorbs_dimension ha ho hr)

/-- In a locally Hausdorff Fréchet–Urysohn space, weak first countability
implies first countability. -/
theorem first_of_local [LocallyHausdorffSpace X] : FirstCountableTopology X := by
  have : T1Space X := LocallyHausdorffSpace.t1
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  exact first_of_absorbs ho hr (absorbs_local ha ho hr)

end TopologyByExample.WeakLimits
