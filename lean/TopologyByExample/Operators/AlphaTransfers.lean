/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
import all TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.SparseTwin006
import all TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Tactic.TypeStar

/-!
# Open pieces and fan obstructions for sequence selection

An open neighbourhood absorbs all but finitely many points of a convergent
set. This lets us amalgamate the traces inside a single piece.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Topology Set Filter

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem amalgamate {f : X → Y} (hf : IsOpenEmbedding f) {k : Kind} (h : Space k X)
    (x : X) (s : ℕ → Set Y)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges (f x) (s n))
    (hp : k = .half → Pairwise fun i j ↦ Disjoint (s i) (s j)) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges (f x) A ∧ Captures s A k := by
  let t (n : ℕ) := f ⁻¹' s n
  have hd (n) := (hs n).2.2 _ (hf.isOpen_range.mem_nhds (mem_range_self x))
  have ht (n) : (t n).Countable ∧ (t n).Infinite ∧ Converges x (t n) := by
    refine ⟨(hs n).1.preimage hf.injective, ?_, ?_⟩
    · intro he
      apply (hs n).2.1
      refine ((he.image f).union (hd n)).subset fun y hy ↦ ?_
      by_cases hm : y ∈ range f
      · obtain ⟨z, rfl⟩ := hm
        exact Or.inl ⟨z, hy, rfl⟩
      exact Or.inr ⟨hy, hm⟩
    intro U hU
    have he := (hs n).2.2 _ (hf.image_mem_nhds.mpr hU)
    exact (he.preimage hf.injective.injOn).subset fun z hz ↦
      ⟨hz.1, fun he ↦ hz.2 (hf.injective.mem_set_image.mp he)⟩
  obtain ⟨A, ha, hc, hi, hu, hk⟩ := h.out x t ht fun he _ _ hij ↦ (hp he hij).preimage f
  refine ⟨f '' A, ?_, hc.image _, hi.image hf.injective.injOn, ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha hz)
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro U hU
    refine ((hu _ (hf.continuous.continuousAt.preimage_mem_nhds hU)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hh⟩
    exact ⟨z, ⟨hz, hh⟩, rfl⟩
  have almost (n) (hn : (t n \ A).Finite) : (s n \ f '' A).Finite := by
    refine ((hn.image f).union (hd n)).subset fun y hy ↦ ?_
    by_cases hm : y ∈ range f
    · obtain ⟨z, rfl⟩ := hm
      exact Or.inl ⟨z, ⟨hy.1, fun hz ↦ hy.2 (mem_image_of_mem _ hz)⟩, rfl⟩
    exact Or.inr ⟨hy.1, hm⟩
  have he (n) : f '' (t n ∩ A) = s n ∩ f '' A := image_preimage_inter f A (s n)
  cases k <;> simp only [Captures] at hk ⊢
  · exact fun n ↦ almost n (hk n)
  · exact hk.mono fun n hn ↦ almost n hn
  · exact fun n ↦ he n ▸ (hk n).image hf.injective.injOn
  · simp only [← he]
    exact hk.mono fun n hn ↦ Set.Infinite.image hf.injective.injOn hn
  · simp only [← he]
    exact hk.mono fun n hn ↦ Set.Nonempty.image f hn

/-- The open summand at the limit point suffices for amalgamation. -/
theorem sum_iff {k : Kind} : Space k (X ⊕ Y) ↔ Space k X ∧ Space k Y := by
  constructor
  · intro h
    exact ⟨of_embedding (IsEmbedding.inl (Y := Y)), of_embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨hx, hy⟩
  constructor
  rintro (x | y) s hs hp
  · exact amalgamate .inl hx x s hs hp
  exact amalgamate .inr hy y s hs hp

/-- The first selection property on a sum. -/
theorem one_sum_iff : Space .one (X ⊕ Y) ↔ Space .one X ∧ Space .one Y := sum_iff

/-- At the new point every set converges, so the entire union works. -/
theorem one_openExtension_iff : Space .one (OpenExtension X) ↔ Space .one X := by
  constructor
  · intro h
    exact of_embedding OpenExtension.isEmbedding_some
  intro h
  constructor
  intro x s hs _
  cases x with
  | coe x => exact amalgamate OpenExtension.isOpenEmbedding_some h x s hs (by simp)
  | point =>
    refine ⟨_, Subset.rfl, countable_iUnion (fun n ↦ (hs n).1),
      (hs 0).2.1.mono (subset_iUnion s 0), ?_, fun n ↦ ?_⟩
    · intro U hu
      rw [OpenExtension.mem_nhds_point.mp hu]
      simp
    exact finite_empty.subset fun _ hz ↦ (hz.2 (subset_iUnion s n hz.1)).elim

open Cardinal in
/-- A different Boolean coordinate can be used to exclude each diagonal. -/
theorem cantorCube : ¬Space .four (ℝ → Bool) := by
  obtain ⟨e⟩ : Nonempty (ℝ ≃ (ℕ → ℕ)) := Cardinal.eq.mp (by
    simp [mk_real, aleph0_power_aleph0])
  exact power e e.surjective

open CWStar in
/-- One sequence on each of countably many spokes gives the fan obstruction. -/
theorem star : ¬Space .four CountableStar := by
  let r (k : ℕ) : ℝ := ((k : ℝ) + 1)⁻¹
  have pos (k) : 0 < r k := by unfold r; positivity
  let t (k : ℕ) : unitInterval :=
    ⟨r k, (pos k).le, inv_le_one_of_one_le₀ (by simp)⟩
  have hi : Function.Injective t := by
    intro i j h
    simpa [r, t] using congrArg Subtype.val h
  have hp (i k : ℕ) : spoke i (t k) = pt i ⟨r k, pos k, (t k).property.2⟩ :=
    spoke_of_pos i (pos k)
  apply not_four_of_fan CWStar.center (fun i k ↦ spoke i (t k))
  · intro i j m n h
    simp only [hp, pt.injEq] at h
    exact ⟨h.1, hi (Subtype.ext (congrArg (fun y : Ioc (0 : ℝ) 1 ↦ y.val) h.2))⟩
  · intro i
    have ht : Tendsto t atTop (𝓝 0) := tendsto_subtype_rng.mpr
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).congr'
        (Eventually.of_forall fun _ ↦ one_div _))
    have h := ((continuous_spoke i).tendsto _).comp ht
    rwa [spoke_zero] at h
  intro d
  let D := range (fun i ↦ spoke i (t (d i)))
  have hc : IsClosed D := by
    rw [CWStar.isClosed_iff]
    intro i
    have eq : spoke i ⁻¹' D = {t (d i)} := by
      ext z
      constructor
      · rintro ⟨j, hj⟩
        have he : j = i := by
          by_cases hz : z.val = 0
          · simp [hp, show spoke i z = CWStar.center by simp [spoke, hz]] at hj
          simp only [hp, spoke_of_pos i (lt_of_le_of_ne z.property.1 (Ne.symm hz))] at hj
          exact (pt.inj hj).1
        subst j
        exact (spoke_injective i hj).symm
      · rintro rfl
        exact ⟨i, rfl⟩
    rw [eq]
    exact isClosed_singleton
  refine ⟨Dᶜ, hc.isOpen_compl.mem_nhds ?_, fun i h ↦ h ⟨i, rfl⟩⟩
  rintro ⟨i, he⟩
  simp [hp] at he

open RealDirectSum in
/-- A diagonal through the coordinate sequences meets each finite stage
in a finite set, so it is closed in the direct limit. -/
theorem realDirectSum : ¬Space .four RealDirectSum := by
  let r (k : ℕ) : ℝ := ((k : ℝ) + 1)⁻¹
  have pos (k) : r k ≠ 0 := by unfold r; positivity
  have hi : Function.Injective r := by
    intro i j h
    simpa [r] using h
  apply not_four_of_fan (0 : RealDirectSum) (fun i k ↦ single i (r k))
  · intro i j m n h
    have he := congrArg (fun z : RealDirectSum ↦ z i) h
    by_cases hj : j = i
    · subst j
      exact ⟨rfl, hi (by simpa [single_apply] using he)⟩
    exact (pos m (by simpa [single_apply, hj] using he)).elim
  · intro i
    have ht : Tendsto r atTop (𝓝 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat.congr' (Eventually.of_forall fun _ ↦ one_div _)
    have h := ((continuous_single i).tendsto _).comp ht
    rwa [single_zero] at h
  intro d
  let p (i : ℕ) := single i (r (d i))
  have hc : IsClosed (range p) := by
    rw [RealDirectSum.isClosed_iff]
    intro n
    apply Set.Finite.isClosed
    refine (((finite_Iio n).image p).preimage (embedN_injective n).injOn).subset ?_
    rintro z ⟨i, hi⟩
    refine ⟨i, ?_, hi⟩
    by_contra hn
    have he := congrArg (fun w : RealDirectSum ↦ w i) hi
    exact pos (d i) (by simpa [p, single_apply, embedN_apply, show ¬i < n from hn] using he)
  refine ⟨_, hc.isOpen_compl.mem_nhds ?_, fun i h ↦ h ⟨i, rfl⟩⟩
  rintro ⟨i, hi⟩
  have he := congrArg (fun w : RealDirectSum ↦ w i) hi
  exact pos (d i) (by simpa [p, single_apply] using he)

/-- A single converging set at each point that almost contains all converging
sets at that point suffices for the strongest amalgamation property. -/
theorem one_of_dominating (h : ∀ x : X, ∃ D, Converges x D ∧
    ∀ A, Converges x A → (A \ D).Finite) : Space .one X := by
  constructor
  intro x s hs _
  obtain ⟨D, hd, he⟩ := h x
  let A := (⋃ n, s n) ∩ D
  have hh (n) : (s n \ A).Finite :=
    (he _ (hs n).2.2).subset fun _ hy ↦ ⟨hy.1, fun hz ↦ hy.2 ⟨mem_iUnion.mpr ⟨n, hy.1⟩, hz⟩⟩
  have hi : A.Infinite := by
    intro hf
    exact (hs 0).2.1 ((hf.union (hh 0)).subset fun y hy ↦ by
      by_cases hm : y ∈ A
      · exact Or.inl hm
      exact Or.inr ⟨hy, hm⟩)
  exact ⟨A, inter_subset_left, (countable_iUnion fun i ↦ (hs i).1).mono inter_subset_left,
    hi, fun U hu ↦ (hd U hu).subset (fun _ hy ↦ ⟨hy.1.2, hy.2⟩), hh⟩

private theorem insert_range {x : X} {f : ℕ → X} (hf : Tendsto f atTop (𝓝 x)) :
    Converges x (insert x (range f)) := by
  intro U hu
  rw [← Nat.cofinite_eq_atTop] at hf
  refine ((mem_cofinite.mp (hf hu)).image f).subset ?_
  rintro y ⟨(rfl | ⟨i, rfl⟩), hy⟩
  · exact (hy (mem_of_mem_nhds hu)).elim
  exact ⟨i, hy, rfl⟩

open ArensSpace in
/-- Only the intermediate limits need be retained at the top point. -/
theorem arens : Space .one ArensSpace := by
  apply one_of_dominating
  intro x
  cases x with
  | pt m n =>
    exact ⟨{pt m n}, fun U _ ↦ (finite_singleton _).sdiff,
      fun A h ↦ h _ ((isOpen_singleton_pt m n).mem_nhds rfl)⟩
  | lim m =>
    refine ⟨_, insert_range (tendsto_pt_lim m Function.injective_id), fun A h ↦ h _ ?_⟩
    refine IsOpen.mem_nhds ?_ (mem_insert _ _)
    rw [ArensSpace.isOpen_iff]
    constructor
    · rintro j (he | ⟨k, he⟩)
      · obtain rfl := ArensSpace.lim.inj he
        exact .of_forall fun k ↦ Or.inr ⟨k, rfl⟩
      cases he
    rintro (he | ⟨k, he⟩) <;> cases he
  | top =>
    refine ⟨_, insert_range (tendsto_lim_top Function.injective_id), fun A h ↦ ?_⟩
    by_contra hi
    obtain ⟨u, _, hu, ht⟩ := tendsto_of_infinite
      (x := top) (A := A \ insert top (range ArensSpace.lim))
      (fun U hv ↦ (h U hv).subset fun _ hy ↦ ⟨hy.1.1, hy.2⟩) hi
    apply not_tendsto_top (u := u) _ ht
    intro n
    have hh := (hu n).2
    cases he : u n with
    | top => exact (hh (Or.inl he)).elim
    | lim m => exact (hh (Or.inr ⟨m, he.symm⟩)).elim
    | pt m k => exact ⟨m, k, rfl⟩

open FranklinCompact in
/-- A converging set at infinity has only finitely many natural numbers,
by maximal almost disjointness. -/
theorem franklin : Space .one FranklinCompact.Space := by
  let j : Psi → FranklinCompact.Space := OnePoint.some
  have ho : IsOpenEmbedding j := OnePoint.isOpenEmbedding_coe
  apply one_of_dominating
  intro z
  cases z using OnePoint.rec with
  | coe x =>
    cases x with
    | nat n =>
      refine ⟨{j (Psi.nat n)}, fun _ _ ↦ (finite_singleton _).sdiff, fun A h ↦ h _ ?_⟩
      rw [← image_singleton]
      exact ho.image_mem_nhds.mpr ((isOpen_singleton_nat n).mem_nhds rfl)
    | mad a =>
      refine ⟨j '' nhdSet a ∅, ?_, fun A h ↦ h _ (ho.image_mem_nhds.mpr
        ((isOpen_nhdSet a finite_empty).mem_nhds (Or.inl rfl)))⟩
      intro U hu
      obtain ⟨V, hV, hv, ha⟩ := mem_nhds_iff.mp
        (ho.continuous.continuousAt.preimage_mem_nhds (x := Psi.mad a) hu)
      have hfin : (a.val \ (Psi.nat ⁻¹' V)).Finite := hv a ha
      refine (hfin.image (j ∘ Psi.nat)).subset ?_
      rintro _ ⟨⟨w, hw, rfl⟩, hh⟩
      rcases hw with h | ⟨i, hi, rfl⟩
      · exact (hh (mem_singleton_iff.mp h ▸ hV ha)).elim
      exact ⟨i, ⟨hi.1, fun e ↦ hh (hV e)⟩, rfl⟩
  | infty =>
    let D := insert (OnePoint.infty : FranklinCompact.Space) (range (j ∘ Psi.mad))
    refine ⟨D, ?_, ?_⟩
    · intro U hu
      obtain ⟨V, hV, hv, ha⟩ := mem_nhds_iff.mp hu
      have hf := finite_inter_range_mad_of_isCompact ((OnePoint.isOpen_def.mp hv).1 ha)
      refine (hf.image (j ∘ Psi.mad)).subset ?_
      rintro _ ⟨(rfl | ⟨a, rfl⟩), hh⟩
      · exact (hh (hV ha)).elim
      exact ⟨a, fun e ↦ hh (hV e), rfl⟩
    intro A h
    let g := j ∘ Psi.nat
    have hf : (g ⁻¹' A).Finite := by
      by_contra hinf
      obtain ⟨a, ha, hi⟩ := isMaximalAlmostDisjoint_madFamily.meets_infinite _ hinf
      let b : madFamily := ⟨a, ha⟩
      have hc := (isCompact_nhdSet b ∅).image ho.continuous
      have hn : (OnePoint.infty : FranklinCompact.Space) ∉ j '' nhdSet b ∅ :=
        fun ⟨w, _, e⟩ ↦ OnePoint.coe_ne_infty w e
      have hsmall := h _ (hc.isClosed.isOpen_compl.mem_nhds hn)
      apply hi
      refine (hsmall.preimage (ho.injective.comp psi_nat_inj).injOn).subset ?_
      intro n hn'
      exact ⟨hn'.2, fun he ↦ he ⟨Psi.nat n, Or.inr ⟨n, ⟨hn'.1, id⟩, rfl⟩, rfl⟩⟩
    refine (hf.image g).subset ?_
    intro y hy
    cases y using OnePoint.rec with
    | infty => exact (hy.2 (Or.inl rfl)).elim
    | coe p =>
      cases p with
      | nat n => exact ⟨n, hy.1, rfl⟩
      | mad a => exact (hy.2 (Or.inr ⟨a, rfl⟩)).elim

end TopologyByExample.Alpha
