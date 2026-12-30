/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.AlphaTransfers
import all TopologyByExample.Operators.AlphaTransfers
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.DomainTheorySpaces
import Mathlib.Topology.Instances.EReal.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Selection of convergent sets in products and via compact spaces

A compact first countable auxiliary space provides the diagonal selection for α₃
both on the binary tree and at infinity in the rational sequence compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

omit [TopologicalSpace X] in
private theorem frequent_preimages [CompactSpace Y] (f : X → Y)
    (s : ℕ → Set X) (hs : ∀ n, (s n).Infinite) :
    ∃ y : Y, ∀ U ∈ 𝓝 y, ∀ j : ℕ, ∃ n > j, (s n ∩ f ⁻¹' U).Infinite := by
  classical
  by_contra! h
  choose U hu j hj using h
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover U fun y _ ↦ hu y
  obtain ⟨m, hm⟩ := (t.finite_toSet.image j).bddAbove
  apply hs (m + 1)
  refine (t.finite_toSet.biUnion (t := fun y ↦ s (m + 1) ∩ f ⁻¹' U y) fun y hy ↦
    hj y _ (Nat.lt_succ_of_le (hm (mem_image_of_mem j hy)))).subset ?_
  intro z hz
  obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp (ht (mem_univ (f z)))
  exact mem_iUnion₂.mpr ⟨y, hy, hz, hzy⟩

/- Only points outside both neighbourhoods need to be finite. The early selected
sets can have infinitely many points outside a given auxiliary neighbourhood. -/
private theorem select_three [CompactSpace Y] [FirstCountableTopology Y] (f : X → Y)
    (x : X) (s : ℕ → Set X)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n))
    (h : ∀ y : Y, ∃ V ∈ 𝓝 x, ∀ A ⊆ V, A ⊆ ⋃ i, s i →
      (∀ U ∈ 𝓝 y, ∀ W ∈ 𝓝 x, ((A \ f ⁻¹' U) \ W).Finite) → Converges x A) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A .three := by
  obtain ⟨y, hy⟩ := frequent_preimages f s fun n ↦ (hs n).2.1
  obtain ⟨V, hv, hV⟩ := h y
  obtain ⟨U, hu⟩ := (𝓝 y).exists_antitone_basis
  choose n hn hi using fun j ↦ hy _ (hu.mem j) j
  let t (j : ℕ) := (s (n j) ∩ f ⁻¹' U j) ∩ V
  have ht (j : ℕ) : (t j).Infinite := by
    have h := (hi j).sdiff ((hs (n j)).2.2 V hv)
    apply h.mono
    intro z hz
    refine ⟨hz.1, ?_⟩
    exact Classical.byContradiction fun h ↦ hz.2 ⟨hz.1.1, h⟩
  have hsub (j : ℕ) : t j ⊆ s (n j) := fun _ hz ↦ hz.1.1
  have hts : (⋃ j, t j) ⊆ ⋃ i, s i := iUnion_subset fun j ↦ (hsub j).trans (subset_iUnion s _)
  refine ⟨⋃ j, t j, hts,
    countable_iUnion fun j ↦ (hs (n j)).1.mono (hsub j),
    (ht 0).mono (subset_iUnion t _), hV _ (iUnion_subset fun _ ↦ inter_subset_right) hts ?_, ?_⟩
  · intro W hw Z hz
    obtain ⟨m, hm⟩ := hu.mem_iff.mp hw
    refine ((finite_Iio m).biUnion (t := fun j ↦ s (n j) \ Z) fun j _ ↦
      (hs (n j)).2.2 Z hz).subset ?_
    intro z hz
    obtain ⟨j, hj⟩ := mem_iUnion.mp hz.1.1
    exact mem_iUnion₂.mpr ⟨j, lt_of_not_ge (fun e ↦ hz.1.2 (hm (hu.antitone e hj.1.2))),
      hj.1.1, hz.2⟩
  exact infinite_of_forall_exists_gt fun j ↦
    ⟨n j, (ht j).mono (subset_inter (hsub j) (subset_iUnion t _)), hn j⟩

open _root_.OnePoint RationalSequence in
/-- The rational sequence compactification has α₃ at all points, including infinity. -/
theorem rationalSequence_three : Space .three (OnePoint RationalSequence) := by
  constructor
  intro x s hs hp
  cases x with
  | coe x =>
    exact amalgamate OnePoint.isOpenEmbedding_coe (two_three (one_two firstCountable)) x s hs hp
  | infty =>
    let g (p : RationalSequence) := (toReal p : EReal)
    have hg : Continuous g := continuous_coe_real_ereal.comp continuous_toReal
    have hi : Function.Injective g := EReal.coe_injective.comp toReal.injective
    apply select_three (fun z : OnePoint RationalSequence ↦ z.elim ⊤ g) ∞ s hs
    intro r
    have hex : ∃ K : Set RationalSequence, IsCompact K ∧ IsOpen K ∧ ∀ p, g p = r → p ∈ K := by
      by_cases hr : r ∈ range g
      · obtain ⟨p, rfl⟩ := hr
        exact ⟨basicNhd p 0, isCompact_basicNhd p 0, isOpen_basicNhd p 0,
          fun q hq ↦ (hi hq).symm ▸ mem_basicNhd_self p 0⟩
      exact ⟨∅, isCompact_empty, isOpen_empty, fun q hq ↦ (hr ⟨q, hq⟩).elim⟩
    obtain ⟨K, hk, ho, hr⟩ := hex
    refine ⟨((↑) '' K)ᶜ, (isOpen_compl_image_coe.mpr ⟨hk.isClosed, hk⟩).mem_nhds
      infty_notMem_image_coe, ?_⟩
    intro A ha _ hA W hw
    obtain ⟨C, hc, hcw⟩ := hasBasis_nhds_infty.mem_iff.mp hw
    rw [← compl_image_coe] at hcw
    have hm : r ∉ g '' (C ∩ Kᶜ) := by
      rintro ⟨p, ⟨_, hpk⟩, hp⟩
      exact hpk (hr p hp)
    have hu := ((hc.2.inter_right ho.isClosed_compl).image hg).isClosed.isOpen_compl.mem_nhds hm
    refine (hA _ hu W hw).subset fun z hz ↦ ⟨⟨hz.1, ?_⟩, hz.2⟩
    obtain ⟨p, hp, rfl⟩ := not_not.mp (mt (@hcw z) hz.2)
    exact fun h ↦ h ⟨p, ⟨hp, fun hpk ↦ ha hz.1 ⟨p, hpk, rfl⟩⟩, rfl⟩

private theorem one_allow_finite (h : Space .one X) (x : X) (t : ℕ → Set X)
    (ht : ∀ n, (t n).Countable ∧ Converges x (t n)) :
    ∃ A : Set X, A.Countable ∧ Converges x A ∧ ∀ n, (t n \ A).Finite := by
  classical
  by_cases he : ∃ n, (t n).Infinite
  · obtain ⟨m, hm⟩ := he
    let i (n : ℕ) := if (t n).Infinite then n else m
    have hi (n : ℕ) : (t (i n)).Infinite := by
      unfold i
      split
      · assumption
      exact hm
    obtain ⟨A, -, hc, -, ha, hk⟩ := h.out x (fun n ↦ t (i n))
      (fun n ↦ ⟨(ht _).1, hi n, (ht _).2⟩) (by simp)
    refine ⟨A, hc, ha, fun n ↦ ?_⟩
    by_cases hn : (t n).Infinite
    · simpa only [i, ite_eq_left hn] using hk n
    exact (not_infinite.mp hn).sdiff
  push Not at he
  exact ⟨∅, countable_empty, fun _ _ ↦ finite_empty.sdiff, fun n ↦ (he n).sdiff⟩

/- A coordinate value omitted by a neighbourhood has a finite fibre within every
input set. Remove the unwanted values and a growing finite list of the others. -/
private theorem trim_coordinate {f : X → Y} (hf : Continuous f) (h : Space .one Y)
    (x : X) (s : ℕ → Set X) (hs : ∀ n, (s n).Countable ∧ Converges x (s n)) :
    ∃ t : ℕ → Set X, (∀ n, (s n \ t n).Finite) ∧
      ∀ U ∈ 𝓝 (f x), ((⋃ n, t n) \ f ⁻¹' U).Finite := by
  have hp (n : ℕ) : (f '' s n).Countable ∧ Converges (f x) (f '' s n) := by
    refine ⟨(hs n).1.image _, fun U hu ↦ ?_⟩
    refine (((hs n).2 _ (hf.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hu⟩
    exact ⟨z, ⟨hz, hu⟩, rfl⟩
  obtain ⟨A, hc, ha, hk⟩ := one_allow_finite h (f x) _ hp
  obtain ⟨i, hi⟩ := countable_iff_exists_injOn.mp hc
  let t (n : ℕ) := {z ∈ s n | ∀ U ∈ 𝓝 (f x), f z ∉ U → f z ∈ A ∧ n < i (f z)}
  refine ⟨t, fun n ↦ ?_, fun U hu ↦ ?_⟩
  · let D := {y | ∃ U ∈ 𝓝 (f x), y ∉ U}
    let F := ((f '' s n \ A) ∪ (A ∩ i ⁻¹' Iic n)) ∩ D
    have hF : F.Finite := by
      have hm : (A ∩ i ⁻¹' Iic n).Finite :=
        Set.Finite.of_injOn (f := i) (fun _ hy ↦ hy.2) (hi.mono inter_subset_left) (finite_Iic n)
      exact ((hk n).union hm).subset inter_subset_left
    have he (y : Y) (hy : y ∈ F) : {z ∈ s n | f z = y}.Finite := by
      obtain ⟨W, hw, hyw⟩ := hy.2
      exact ((hs n).2 _ (hf.continuousAt.preimage_mem_nhds hw)).subset fun z hz ↦
        ⟨hz.1, fun h ↦ hyw (hz.2 ▸ (show f z ∈ W from h))⟩
    refine (hF.biUnion he).subset fun z hz ↦ ?_
    have hbad : ¬∀ U ∈ 𝓝 (f x), f z ∉ U → f z ∈ A ∧ n < i (f z) :=
      fun e ↦ hz.2 ⟨hz.1, e⟩
    push Not at hbad
    obtain ⟨W, hw, hzw, hle⟩ := hbad
    refine mem_iUnion₂.mpr ⟨f z, ⟨?_, W, hw, hzw⟩, hz.1, rfl⟩
    by_cases hzA : f z ∈ A
    · exact Or.inr ⟨hzA, hle hzA⟩
    exact Or.inl ⟨mem_image_of_mem _ hz.1, hzA⟩
  obtain ⟨m, hm⟩ := ((ha U hu).image i).bddAbove
  refine ((finite_Iio m).biUnion (t := fun n ↦ s n \ f ⁻¹' U) fun n _ ↦
    (hs n).2 _ (hf.continuousAt.preimage_mem_nhds hu)).subset ?_
  intro z hz
  obtain ⟨n, hn, hn'⟩ := mem_iUnion.mp hz.1
  obtain ⟨hzA, hlt⟩ := hn' U hu hz.2
  exact mem_iUnion₂.mpr ⟨n, hlt.trans_le (hm ⟨_, ⟨hzA, hz.2⟩, rfl⟩), hn, hz.2⟩

/-- Binary products preserve α₁ without a separation assumption. -/
theorem one_prod [hX : Space .one X] [hY : Space .one Y] : Space .one (X × Y) := by
  constructor
  intro x s hs _
  have hc (n : ℕ) := And.intro (hs n).1 (hs n).2.2
  obtain ⟨t, ht, hU⟩ := trim_coordinate continuous_fst hX x s hc
  obtain ⟨u, hu, hV⟩ := trim_coordinate continuous_snd hY x s hc
  let A := (⋃ n, s n) ∩ ((⋃ n, t n) ∩ ⋃ n, u n)
  have hk (n : ℕ) : (s n \ A).Finite := by
    refine ((ht n).union (hu n)).subset fun z hz ↦ ?_
    by_cases h : z ∈ t n
    · exact Or.inr ⟨hz.1, fun e ↦ hz.2 ⟨subset_iUnion s n hz.1,
        subset_iUnion t n h, subset_iUnion u n e⟩⟩
    exact Or.inl ⟨hz.1, h⟩
  have hi : A.Infinite := by
    apply ((hs 0).2.1.sdiff (hk 0)).mono
    exact fun _ hz ↦ Classical.byContradiction fun e ↦ hz.2 ⟨hz.1, e⟩
  refine ⟨A, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    hi, ?_, hk⟩
  intro W hw
  obtain ⟨U, hu, V, hv, hw⟩ := mem_nhds_prod_iff.mp hw
  refine ((hU U hu).union (hV V hv)).subset fun z hz ↦ ?_
  by_cases h : z.1 ∈ U
  · exact Or.inr ⟨hz.1.2.2, fun e ↦ hz.2 (hw ⟨h, e⟩)⟩
  exact Or.inl ⟨hz.1.2.1, h⟩

open AlmostDisjointNoetherianNat in
/-- The branch-closed Noetherian topology on the binary tree has α₃. -/
theorem branch_three : Space .three AlmostDisjointNoetherianNat := by
  constructor
  intro x s hs _
  let f (z : AlmostDisjointNoetherianNat) (k : ℕ) := z.val[k]?.getD false
  apply select_three f x s hs
  intro r
  have hclosed (b : ℕ → Bool) : IsClosed (branch b) :=
    AlmostDisjointNoetherianNat.isClosed_iff.mpr (Or.inr ⟨∅, {b}, finite_empty, by simp⟩)
  have hex : ∃ V ∈ 𝓝 x, x ∉ branch r → V ⊆ (branch r)ᶜ := by
    by_cases hx : x ∈ branch r
    · exact ⟨univ, univ_mem, fun h ↦ (h hx).elim⟩
    exact ⟨_, (hclosed r).isOpen_compl.mem_nhds hx, fun _ ↦ Subset.rfl⟩
  obtain ⟨V, hv, hr⟩ := hex
  refine ⟨V, hv, ?_⟩
  intro A ha _ hA W hw
  have hfin (b : ℕ → Bool) (hb : x ∉ branch b) : (A ∩ branch b).Finite := by
    by_cases he : r = b
    · subst b
      exact finite_empty.subset fun z hz ↦ (hr hb (ha hz.1) hz.2).elim
    obtain ⟨k, hk⟩ := Function.ne_iff.mp he
    let U := {a : ℕ → Bool | a k = r k}
    have hu : U ∈ 𝓝 r := (continuous_apply k).continuousAt.preimage_mem_nhds
      (isOpen_discrete ({r k} : Set Bool) |>.mem_nhds rfl)
    have h₁ := hA _ hu _ ((hclosed b).isOpen_compl.mem_nhds hb)
    have h₂ := (finite_Iic k).image
      (fun n : ℕ ↦ (⟨List.ofFn fun i : Fin n ↦ b i⟩ : AlmostDisjointNoetherianNat))
    refine (h₁.union h₂).subset ?_
    rintro _ ⟨hz, ⟨n, rfl⟩⟩
    rcases le_or_gt n k with hn | hn
    · exact Or.inr ⟨n, hn, rfl⟩
    refine Or.inl ⟨⟨hz, ?_⟩, fun h ↦ h ⟨n, rfl⟩⟩
    change ¬f ⟨List.ofFn fun i : Fin n ↦ b i⟩ k = r k
    simp [f, hn, hk.symm]
  obtain ⟨O, how, ho, hxo⟩ := mem_nhds_iff.mp hw
  have hxo' : x ∉ Oᶜ := not_not.mpr hxo
  rcases AlmostDisjointNoetherianNat.isClosed_iff.mp ho.isClosed_compl with
    h | ⟨F, S, hF, h⟩
  · exact (hxo' (h.symm ▸ mem_univ _)).elim
  rw [h] at hxo'
  have hm : (A ∩ Oᶜ).Finite := by
    rw [h, inter_union_distrib_left, inter_iUnion₂]
    exact (hF.subset inter_subset_right).union
      (S.finite_toSet.biUnion fun b hb ↦ hfin b fun e ↦
        hxo' (Or.inr (mem_iUnion₂.mpr ⟨b, hb, e⟩)))
  exact hm.subset fun z hz ↦ ⟨hz.1, fun e ↦ hz.2 (how e)⟩

/-- An open extension has α₃ exactly when the original space does. -/
theorem three_openExtension_iff : Space .three (OpenExtension X) ↔ Space .three X := by
  constructor
  · intro h
    exact of_embedding OpenExtension.isEmbedding_some
  intro h
  constructor
  intro x s hs hp
  cases x with
  | coe x => exact amalgamate OpenExtension.isOpenEmbedding_some h x s hs hp
  | point =>
    refine ⟨_, Subset.rfl, countable_iUnion (fun n ↦ (hs n).1),
      (hs 0).2.1.mono (subset_iUnion s 0), ?_, ?_⟩
    · intro U hu
      rw [OpenExtension.mem_nhds_point.mp hu]
      simp
    exact infinite_univ.mono fun n _ ↦
      (hs n).2.1.mono (subset_inter Subset.rfl (subset_iUnion s n))

end TopologyByExample.Alpha
