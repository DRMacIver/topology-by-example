/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# A nonselective P-point under CH

Build a decreasing tower modulo finite differences. Every member has
arbitrarily large finite subsets within single rows of arbitrarily high
index. No member can be constant or injective for the row projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function

namespace TopologyByExample.IdealForcing

open UltrafilterProperties

noncomputable section

private def row (x : ℕ) : ℕ := (Nat.unpair x).1

private def Wide (A : Set ℕ) : Prop :=
  ∀ k : ℕ, ∃ i > k, ∃ t : Finset ℕ, k < t.card ∧ ∀ x ∈ t, x ∈ A ∧ row x = i

private theorem wide_univ : Wide univ := by
  intro k
  refine ⟨k + 1, k.lt_succ_self, (Finset.range (k + 1)).image (Nat.pair (k + 1)), ?_, ?_⟩
  · rw [Finset.card_image_of_injective _ (fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2),
      Finset.card_range]
    exact k.lt_succ_self
  · intro x hx
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hx
    simp [row]

private theorem Wide.mono {A B : Set ℕ} (ha : Wide A) (h : A ⊆ B) : Wide B := by
  intro k
  obtain ⟨i, hi, t, ht, hx⟩ := ha k
  exact ⟨i, hi, t, ht, fun x h' ↦ ⟨h (hx x h').1, (hx x h').2⟩⟩

private theorem Wide.remove {A B : Set ℕ} (ha : Wide A) (hb : B.Finite) : Wide (A \ B) := by
  obtain ⟨n, hn⟩ := (hb.image row).bddAbove
  intro k
  obtain ⟨i, hi, t, ht, hx⟩ := ha (max k n)
  refine ⟨i, (le_max_left _ _).trans_lt hi, t, (le_max_left _ _).trans_lt ht, fun x h ↦ ?_⟩
  obtain ⟨hA, he⟩ := hx x h
  exact ⟨⟨hA, fun hB ↦ hi.not_ge (he ▸ (hn (mem_image_of_mem row hB)).trans
    (le_max_right k n))⟩, he⟩

private theorem Wide.chooseSide {A : Set ℕ} (ha : Wide A) (B : Set ℕ) :
    Wide (A ∩ B) ∨ Wide (A \ B) := by
  classical
  by_contra h
  obtain ⟨hu, hv⟩ := not_or.mp h
  unfold Wide at hu hv
  push Not at hu hv
  obtain ⟨m, hm⟩ := hu
  obtain ⟨n, hn⟩ := hv
  obtain ⟨i, hi, t, ht, hx⟩ := ha (m + n)
  have h1 : (t.filter fun x ↦ x ∈ B).card ≤ m := by
    by_contra! h'
    obtain ⟨x, hxt, he⟩ := hm i (by omega) _ h'
    obtain ⟨hxt, hxb⟩ := Finset.mem_filter.mp hxt
    exact (he ⟨(hx x hxt).1, hxb⟩) (hx x hxt).2
  have h2 : (t.filter fun x ↦ x ∉ B).card ≤ n := by
    by_contra! h'
    obtain ⟨x, hxt, he⟩ := hn i (by omega) _ h'
    obtain ⟨hxt, hxb⟩ := Finset.mem_filter.mp hxt
    exact (he ⟨(hx x hxt).1, hxb⟩) (hx x hxt).2
  exact ht.not_ge ((Finset.card_filter_add_card_filter_not (s := t) (· ∈ B)).symm.trans_le
    (Nat.add_le_add h1 h2))

private theorem Wide.not_select {A : Set ℕ} (ha : Wide A) :
    ¬((∃ k, ∀ n ∈ A, row n = k) ∨ InjOn row A) := by
  rintro (⟨k, hk⟩ | hinj)
  · obtain ⟨i, hi, t, ht, hx⟩ := ha k
    obtain ⟨x, hxt⟩ := Finset.card_pos.mp ((Nat.zero_le k).trans_lt ht)
    exact hi.ne ((hk x (hx x hxt).1).symm.trans (hx x hxt).2)
  · obtain ⟨i, _, t, ht, hx⟩ := ha 1
    obtain ⟨x, hxt, y, hyt, hn⟩ := Finset.one_lt_card.mp ht
    exact hn (hinj (hx x hxt).1 (hx y hyt).1 ((hx x hxt).2.trans (hx y hyt).2.symm))

private theorem diagonal {I : Type} [Countable I] [LinearOrder I] (p : I → Set ℕ)
    (hw : ∀ i, Wide (p i)) (hm : ∀ i j, i < j → (p j \ p i).Finite) :
    ∃ A, Wide A ∧ ∀ i, (A \ p i).Finite := by
  classical
  cases isEmpty_or_nonempty I with
  | inl h => exact ⟨univ, wide_univ, isEmptyElim⟩
  | inr h =>
    obtain ⟨e, he⟩ := exists_surjective_nat I
    let F (n : ℕ) := (Finset.range (n + 1)).image e
    have hn (n) : (F n).Nonempty :=
      ⟨e n, Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_self n))⟩
    have hw' (n) : Wide (⋂ i ∈ F n, p i) := by
      let j := (F n).max' (hn n)
      have hf : (⋃ i ∈ F n, p j \ p i).Finite := by
        apply (F n).finite_toSet.biUnion
        intro i hi
        rcases (show i ≤ j from Finset.le_max' _ _ hi).eq_or_lt with rfl | hlt
        · simp
        exact hm i j hlt
      apply ((hw j).remove hf).mono
      intro x hx
      exact mem_iInter₂.mpr fun i hi ↦ by_contra fun h' ↦
        hx.2 (mem_iUnion₂.mpr ⟨i, hi, hx.1, h'⟩)
    choose i hi t ht hx using fun n ↦ hw' n n
    refine ⟨⋃ n, (t n : Set ℕ), fun k ↦ ⟨i k, hi k, t k, ht k, fun x h' ↦
      ⟨mem_iUnion.mpr ⟨k, h'⟩, (hx k x h').2⟩⟩, ?_⟩
    intro a
    obtain ⟨n, rfl⟩ := he a
    apply ((finite_Iio n).biUnion fun m _ ↦ (t m).finite_toSet).subset
    rintro x ⟨hx', hne⟩
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hx'
    refine mem_iUnion₂.mpr ⟨m, ?_, hm'⟩
    change m < n
    by_contra! hn'
    exact hne (mem_iInter₂.mp (hx m x hm').1 (e n)
      (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hn'))))

private def Good (q : Set ℕ) {I : Type} (p : I → Set ℕ) (d : Set ℕ) : Prop :=
  Wide q ∧ (∀ i, (q \ p i).Finite) ∧ (q ⊆ d ∨ q ⊆ dᶜ)

private theorem step (a : OmegaOne) (p : Iio a → Set ℕ) (d : Set ℕ) :
    ∃ q, (∀ i, Wide (p i)) → (∀ i j, i < j → (p j \ p i).Finite) → Good q p d := by
  classical
  have : Countable (Iio a) := OmegaOne.countable_Iio a
  by_cases h : (∀ i, Wide (p i)) ∧ (∀ i j, i < j → (p j \ p i).Finite)
  · obtain ⟨A, ha, hp⟩ := diagonal p h.1 h.2
    rcases ha.chooseSide d with hd | hd
    · exact ⟨_, fun _ _ ↦ ⟨hd, fun i ↦ (hp i).subset fun _ hx ↦ ⟨hx.1.1, hx.2⟩,
        .inl inter_subset_right⟩⟩
    exact ⟨_, fun _ _ ↦ ⟨hd, fun i ↦ (hp i).subset fun _ hx ↦ ⟨hx.1.1, hx.2⟩,
      .inr fun _ hx ↦ hx.2⟩⟩
  exact ⟨∅, fun hw hm ↦ (h ⟨hw, hm⟩).elim⟩

private def build (d : OmegaOne → Set ℕ) : OmegaOne → Set ℕ :=
  wellFounded_lt.fix fun a p ↦ (step a (fun i ↦ p i.val i.property) (d a)).choose

private theorem spec (d : OmegaOne → Set ℕ) (a : OmegaOne) :
    Good (build d a) (fun i : Iio a ↦ build d i.val) (d a) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rw [build, WellFounded.fix_eq]
    exact (step a _ _).choose_spec (fun i ↦ (ih i i.property).1)
      (fun i j h ↦ (ih j j.property).2.1 ⟨i, h⟩)

private theorem enumerate (hc : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ d : OmegaOne → Set ℕ, Surjective d := by
  have h : Cardinal.mk (Set ℕ) ≤ Cardinal.mk OmegaOne := by
    rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0,
      OrdinalCardinalities.omegaOne, hc]
  obtain ⟨e⟩ := h
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

private theorem almost_trans {a b c : Set ℕ} (h : (a \ b).Finite) (h' : (b \ c).Finite) :
    (a \ c).Finite := by
  apply (h.union h').subset
  intro x hx
  exact (em (x ∈ b)).symm.imp (And.intro hx.1) (fun hb ↦ ⟨hb, hx.2⟩)

/-- Under CH there is a P-point which fails the constant-or-injective test. -/
theorem exists_nonselective_p_point (hc : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ U : Ultrafilter ℕ, SetTheory.IsPPointUltrafilter U ∧ ¬IsSelective U := by
  classical
  obtain ⟨d, hd⟩ := enumerate hc
  obtain ⟨a₀, _⟩ := hd ∅
  let p := build d
  have hm {a b : OmegaOne} (h : a ≤ b) : (p b \ p a).Finite := by
    rcases h.eq_or_lt with rfl | h'
    · simp
    exact (spec d b).2.1 ⟨a, h'⟩
  let F : Filter ℕ := {
    sets := {A | ∃ a, (p a \ A).Finite}
    univ_sets := ⟨a₀, by simp⟩
    sets_of_superset := by
      rintro A B ⟨a, ha⟩ h
      exact ⟨a, ha.subset fun _ hx ↦ ⟨hx.1, fun h' ↦ hx.2 (h h')⟩⟩
    inter_sets := by
      rintro A B ⟨a, ha⟩ ⟨b, hb⟩
      refine ⟨max a b, ?_⟩
      apply ((almost_trans (hm (le_max_left a b)) ha).union
        (almost_trans (hm (le_max_right a b)) hb)).subset
      rintro x ⟨hx, hab⟩
      by_cases h : x ∈ A
      · exact .inr ⟨hx, fun h' ↦ hab ⟨h, h'⟩⟩
      exact .inl ⟨hx, h⟩ }
  have hwide (A : Set ℕ) (ha : A ∈ F) : Wide A := by
    obtain ⟨a, ha⟩ := ha
    exact ((spec d a).1.remove ha).mono fun _ hx ↦ by_contra fun h ↦ hx.2 ⟨hx.1, h⟩
  have : F.NeBot := by
    apply neBot_iff.mpr
    intro h
    exact (hwide ∅ (by rw [h]; trivial)).not_select (.inr (injOn_empty row))
  let U := Ultrafilter.of F
  have hU : (U : Filter ℕ) ≤ F := Ultrafilter.of_le F
  have hbase {A : Set ℕ} (ha : A ∈ U) : ∃ a, (p a \ A).Finite := by
    obtain ⟨a, rfl⟩ := hd A
    rcases (spec d a).2.2 with hx | hx
    · exact ⟨a, by rw [sdiff_eq_empty.mpr hx]; exact finite_empty⟩
    have hmem : (d a)ᶜ ∈ F := ⟨a, by rw [sdiff_eq_empty.mpr hx]; exact finite_empty⟩
    exact (Ultrafilter.compl_notMem_iff.mpr ha (hU hmem)).elim
  refine ⟨U, ⟨?_, ?_⟩, fun hs ↦ ?_⟩
  · intro A hA
    exact hU (show A ∈ F from ⟨a₀, (mem_cofinite.mp hA).subset fun _ hx ↦ hx.2⟩)
  · intro w hw
    by_cases h : ∃ n, w n ∈ U
    · obtain ⟨n, hn⟩ := h
      refine .inl ⟨n, hn, fun m hm' ↦ by_contra fun he ↦ ?_⟩
      exact U.ne_empty_of_mem (inter_mem hm' hn) (hw.2 m n he)
    apply Or.inr
    push Not at h
    choose a ha using fun n ↦ hbase (Ultrafilter.compl_mem_iff_notMem.mpr (h n))
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    refine ⟨p b, hU (show p b ∈ F from ⟨b, by simp⟩), fun n ↦ ?_⟩
    simpa only [Set.sdiff_compl] using almost_trans (hm (hb (mem_range_self n))) (ha n)
  · obtain ⟨A, ha, hs'⟩ := hs row
    exact (hwide _ (hbase ha)).not_select hs'

end

end TopologyByExample.IdealForcing
