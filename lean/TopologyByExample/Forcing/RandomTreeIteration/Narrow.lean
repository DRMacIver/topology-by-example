/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
public import Mathlib.Data.Set.Card
import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.Sacks.Tree

/-!
# Narrow sets

Let `L` be a relation between natural numbers which divides them into levels. A set `Y` of natural
numbers is narrow of width `k` if it has at most `k` elements in each level. The union of two
narrow sets is narrow, with the sum of the widths as its width. The limit of a sequence of sets of
width `k` along an ultrafilter has width `k`.

If the numbers code the finite binary sequences and the levels are given by the lengths, then no
narrow set contains the codes of all extensions of a given sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Narrow

open TransitiveModel Hechler

variable {L Y Z : ZFSet.{u}}

/-- The set `Y` has at most `k` elements in each of the levels given by `L`. -/
@[expose] def Thin (L k Y : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∃ g ∈ FS.{u}, ∀ i ∈ Y, ZFSet.pair i n ∈ L → ∃ j ∈ k, ZFSet.pair j i ∈ g

/-- A finite set of numbers is enumerated by a finite sequence. -/
private theorem exists_enum (k : ℕ) : ∀ A : Set ZFSet.{u}, (∀ a ∈ A, a ∈ ZFSet.omega.{u}) →
    A.encard ≤ k → ∃ g ∈ FS.{u}, dom g ⊆ zfNat.{u} k ∧ ∀ a ∈ A, ∃ j, ZFSet.pair j a ∈ g := by
  induction k with
  | zero =>
    intro A _ hA
    obtain rfl : A = ∅ := Set.encard_eq_zero.mp (le_antisymm (by simpa using hA) zero_le)
    refine ⟨∅, empty_mem_finSeqs_omega, fun i hi ↦ ?_, fun a ha ↦ ha.elim⟩
    obtain ⟨y, hy⟩ := mem_dom.mp hi
    exact (ZFSet.notMem_empty _ hy).elim
  | succ k ih =>
    intro A hAω hA
    by_cases h : A = ∅
    · subst h
      obtain ⟨g, hg, hd, -⟩ := ih ∅ (fun _ h ↦ h.elim) (by simp)
      exact ⟨g, hg, fun i hi ↦ zfNat_subset_iff.mpr k.le_succ (hd hi), fun a ha ↦ ha.elim⟩
    · obtain ⟨a, ha⟩ := Set.ne_empty_iff_nonempty.mp h
      have hc : (A \ {a}).encard ≤ k := by
        have := Set.encard_sdiff_singleton_add_one ha
        rw [← this] at hA
        push_cast at hA
        exact (ENat.add_le_add_iff_right ENat.one_ne_top).mp hA
      obtain ⟨g, hg, hd, hs⟩ := ih (A \ {a}) (fun b hb ↦ hAω b hb.1) hc
      refine ⟨snoc g a, snoc_mem_finSeqs hg (hAω a ha), fun i hi ↦ ?_, fun b hb ↦ ?_⟩
      · rw [dom_snoc hg (hAω a ha)] at hi
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hg)
          rw [hm] at hd ⊢
          exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hd))
        · exact zfNat_subset_iff.mpr k.le_succ (hd hi)
      · by_cases hba : b = a
        · exact ⟨dom g, mem_snoc.mpr (.inl (hba ▸ rfl))⟩
        · obtain ⟨j, hj⟩ := hs b ⟨hb, hba⟩
          exact ⟨j, subset_snoc _ _ hj⟩

/-- The width of a set bounds the number of elements in each level. -/
theorem thin_iff {k : ℕ} (hY : Y ⊆ ZFSet.omega) : Thin L (zfNat.{u} k) Y ↔
    ∀ n ∈ ZFSet.omega.{u}, {i | i ∈ Y ∧ ZFSet.pair i n ∈ L}.encard ≤ k := by
  refine forall₂_congr fun n hn ↦ ⟨fun ⟨g, hg, h⟩ ↦ ?_, fun h ↦ ?_⟩
  · have hsub : {i | i ∈ Y ∧ ZFSet.pair i n ∈ L} ⊆
        (fun j : ℕ ↦ apply g (zfNat.{u} j)) '' (Finset.range k : Set ℕ) := by
      rintro i ⟨hi, hin⟩
      obtain ⟨j, hj, hji⟩ := h i hi hin
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj)
      exact ⟨j, by simpa using zfNat_mem_iff.mp hj, apply_eq_of_mem (finSeqs_isFunction hg) hji⟩
    refine (Set.encard_le_encard hsub).trans ((Set.encard_image_le _ _).trans ?_)
    rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
  · obtain ⟨g, hg, hd, hs⟩ := exists_enum k {i | i ∈ Y ∧ ZFSet.pair i n ∈ L} (fun i hi ↦ hY hi.1) h
    refine ⟨g, hg, fun i hi hin ↦ ?_⟩
    obtain ⟨j, hj⟩ := hs i ⟨hi, hin⟩
    exact ⟨j, hd (mem_dom.mpr ⟨i, hj⟩), hj⟩

/-- The widths of two sets add up to a width of the union. -/
theorem Thin.union {k l : ℕ} (hYω : Y ⊆ ZFSet.omega) (hZω : Z ⊆ ZFSet.omega)
    (hY : Thin L (zfNat.{u} k) Y) (hZ : Thin L (zfNat.{u} l) Z) :
    Thin L (zfNat.{u} (k + l)) (Y ∪ Z) := by
  rw [thin_iff (fun i hi ↦ (ZFSet.mem_union.mp hi).elim (hYω ·) (hZω ·))]
  intro n hn
  have : {i | i ∈ Y ∪ Z ∧ ZFSet.pair i n ∈ L} =
      {i | i ∈ Y ∧ ZFSet.pair i n ∈ L} ∪ {i | i ∈ Z ∧ ZFSet.pair i n ∈ L} := by
    ext i
    simp only [Set.mem_ofPred_eq, Set.mem_union, ZFSet.mem_union]
    tauto
  rw [this]
  refine (Set.encard_union_le _ _).trans ?_
  push_cast
  exact add_le_add ((thin_iff hYω).mp hY n hn) ((thin_iff hZω).mp hZ n hn)

/-- A nonprincipal ultrafilter of the model `N`. -/
structure IsUltra (N : Set ZFSet.{u}) [TransitiveModel N] (U : ZFSet.{u}) : Prop where
  top : ZFSet.omega.{u} ∈ U
  sub : U ⊆ powersetIn N ZFSet.omega
  unbounded : ∀ A ∈ U, ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, n ∈ m ∧ m ∈ A
  inter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  ultra : ∀ A ∈ powersetIn N ZFSet.omega.{u}, A ∈ U ∨ ZFSet.omega \ A ∈ U

/-- Finitely many members of an ultrafilter have arbitrarily large common elements. -/
theorem IsUltra.exists_common {N : Set ZFSet.{u}} [TransitiveModel N] {U : ZFSet.{u}}
    (h : IsUltra N U) {A : Set ZFSet.{u}} (hA : A.Finite) {S : ZFSet.{u} → ZFSet.{u}}
    (hS : ∀ a ∈ A, S a ∈ U) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) :
    ∃ j ∈ ZFSet.omega.{u}, k ∈ j ∧ ∀ a ∈ A, j ∈ S a := by
  have : ∃ X ∈ U, ∀ a ∈ A, X ⊆ S a := by
    induction A, hA using Set.Finite.induction_on with
    | empty => exact ⟨_, h.top, fun _ h ↦ h.elim⟩
    | @insert a A _ _ ih =>
      obtain ⟨X, hX, hs⟩ := ih fun b hb ↦ hS b (Set.mem_insert_of_mem _ hb)
      refine ⟨_, h.inter X hX _ (hS a (Set.mem_insert _ _)), fun b hb i hi ↦ ?_⟩
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hi
      rcases hb with rfl | hb
      exacts [h2, hs b hb h1]
  obtain ⟨X, hX, hs⟩ := this
  obtain ⟨j, hj, hkj, hjX⟩ := h.unbounded X hX k hk
  exact ⟨j, hj, hkj, fun a ha ↦ hs a ha hjX⟩

/-- The indices `j` for which the section of `T` at `j` contains `i`. -/
@[expose] noncomputable def hits (T i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun j ↦ ZFSet.pair j i ∈ T) ZFSet.omega

/-- The limit of the sections of `T` along `U`. -/
@[expose] noncomputable def lim (U T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ hits T i ∈ U) ZFSet.omega

/-- A limit of sets of width `k` has width `k`. -/
theorem IsUltra.thin_lim {N : Set ZFSet.{u}} [TransitiveModel N] {U T : ZFSet.{u}}
    (h : IsUltra N U) {k : ℕ} (hT : ∀ j ∈ ZFSet.omega.{u}, ∃ Y, Y ⊆ ZFSet.omega ∧
      Thin L (zfNat.{u} k) Y ∧ ∀ i, ZFSet.pair j i ∈ T → i ∈ Y) :
    Thin L (zfNat.{u} k) (lim U T) := by
  rw [thin_iff (show lim U T ⊆ ZFSet.omega from ZFSet.sep_subset)]
  intro n hn
  by_contra! hlt
  obtain ⟨A, hA, hAc⟩ := Set.exists_subset_encard_eq (Order.add_one_le_of_lt hlt)
  have hAf : A.Finite := Set.finite_of_encard_eq_coe (k := k + 1) (by simpa using hAc)
  obtain ⟨j, hj, -, hjA⟩ := h.exists_common hAf (S := hits T)
    (fun a ha ↦ (ZFSet.mem_sep.mp (hA ha).1).2) ZFSet.omega_zero
  obtain ⟨Y, hYω, hY, hTY⟩ := hT j hj
  have := Set.encard_le_encard (show A ⊆ {i | i ∈ Y ∧ ZFSet.pair i n ∈ L} from fun a ha ↦
    ⟨hTY a (ZFSet.mem_sep.mp (hjA a ha)).2, (hA ha).2⟩)
  rw [hAc] at this
  exact absurd (this.trans ((thin_iff hYω).mp hY n hn)) (by
    rw [not_le]
    exact_mod_cast Nat.lt_succ_self k)

/-! ### Codes of binary sequences -/

/-- The level of the code of a binary sequence is the length of the sequence. -/
@[expose] noncomputable def levels (J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i n ↦ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair t i ∈ J ∧ (∀ m ∈ n, m ∈ dom t) ∧
    ∀ m ∈ dom t, m ∈ n) ZFSet.omega ZFSet.omega

/-- The level of a code. -/
theorem mem_levels {J t i : ZFSet.{u}} (hJ : ZFSet.IsFunc rndBinSeqs ZFSet.omega J)
    (ht : t ∈ rndBinSeqs.{u}) (hi : ZFSet.pair t i ∈ J) : ZFSet.pair i (dom t) ∈ levels J :=
  Filling.pair_mem_pairSep.mpr ⟨(ZFSet.pair_mem_prod.mp (hJ.1 hi)).2,
    finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs ht), t, ht, hi, fun _ h ↦ h, fun _ h ↦ h⟩

/-- A binary sequence has arbitrarily many extensions of the same length. -/
private theorem exists_many {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (k : ℕ) :
    ∃ n ∈ ZFSet.omega.{u}, ∃ A : Set ZFSet.{u}, (∀ t ∈ A, t ∈ rndBinSeqs.{u} ∧ s ⊆ t ∧ dom t = n) ∧
      A.encard = k + 1 := by
  induction k with
  | zero => exact ⟨dom s, finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs), {s}, by
      rintro t rfl; exact ⟨hs, fun _ h ↦ h, rfl⟩, by simp⟩
  | succ k ih =>
    obtain ⟨n, hn, A, hA, hc⟩ := ih
    have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega.{u} := ZFSet.omega_zero
    have h1 := zfNat_mem_omega.{u} 1
    have hF {t : ZFSet.{u}} (ht : t ∈ A) := rndBinSeqs_subset_finSeqs (hA t ht).1
    obtain ⟨t₀, ht₀⟩ : A.Nonempty := Set.encard_ne_zero.mp (by rw [hc]; simp)
    refine ⟨insert n n, ZFSet.omega_succ hn, insert (snoc t₀ (zfNat 1)) ((snoc · ∅) '' A),
      ?_, ?_⟩
    · rintro t (rfl | ⟨t, ht, rfl⟩)
      · obtain ⟨h2, h3, h4⟩ := hA t₀ ht₀
        exact ⟨snoc_mem_rndBinSeqs h2 one_mem_zfNat_two, fun _ h ↦ subset_snoc _ _ (h3 h),
          by rw [dom_snoc (hF ht₀) h1, h4]⟩
      · obtain ⟨h2, h3, h4⟩ := hA t ht
        exact ⟨snoc_mem_rndBinSeqs h2 empty_mem_zfNat_two, fun _ h ↦ subset_snoc _ _ (h3 h),
          by simp only [dom_snoc (hF ht) h0, h4]⟩
    · rw [Set.encard_insert_of_notMem, Set.InjOn.encard_image, hc]
      · push_cast
        rfl
      · exact fun t ht r hr h ↦ snoc_left_inj (hF ht) (hF hr) h0 h0 h
      · rintro ⟨t, ht, h⟩
        obtain rfl := snoc_left_inj (hF ht) (hF ht₀) h0 h1 h
        exact empty_ne_zfNat_one (snoc_inj (hF ht) h0 h1 h)

/-- A narrow set does not contain the codes of all extensions of a binary sequence. -/
theorem exists_notMem {J s : ZFSet.{u}} (hJ : IsInjection rndBinSeqs ZFSet.omega J)
    (hs : s ∈ rndBinSeqs.{u}) {k : ℕ} (hYω : Y ⊆ ZFSet.omega)
    (hY : Thin (levels J) (zfNat.{u} k) Y) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair t i ∈ J ∧ i ∉ Y := by
  obtain ⟨n, hn, A, hA, hc⟩ := exists_many hs k
  by_contra! hno
  have hp {t : ZFSet.{u}} (ht : t ∈ A) : ZFSet.pair t (apply J t) ∈ J :=
    pair_apply_mem (isFunction_of_isFunc hJ.1) ((dom_eq_of_isFunc hJ.1).symm ▸ (hA t ht).1)
  have hsub : apply J '' A ⊆ {i | i ∈ Y ∧ ZFSet.pair i n ∈ levels J} := by
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨h1, h2, h3⟩ := hA t ht
    exact ⟨hno t h1 h2 _ (apply_mem_codomain hJ.1 h1) (hp ht), h3 ▸ mem_levels hJ.1 h1 (hp ht)⟩
  have := (Set.encard_le_encard hsub).trans ((thin_iff hYω).mp hY n hn)
  rw [Set.InjOn.encard_image (fun t ht r hr (h : apply J t = apply J r) ↦
    hJ.2 t (hA t ht).1 r (hA r hr).1 _
      (apply_mem_codomain hJ.1 (hA t ht).1) (hp ht) (h ▸ hp hr)), hc] at this
  exact absurd this (by rw [not_le]; exact_mod_cast Nat.lt_succ_self k)

end TopologyByExample.Forcing.Narrow
