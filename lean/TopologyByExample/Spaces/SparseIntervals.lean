/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Data.Nat.Nth
import Mathlib.Order.Interval.Set.Nat

/-!
# A small countably compact space failing sequential compactness

For a function f on the naturals call a set sparse if the sizes of its
intersections with [n, f(n)] are bounded. Every infinite set has an
infinite subset sparse for each member of a countable list of functions.
In contrast, only finite sets are sparse for every function in a dominating
family.

Index a dominating family by the countable ordinals. Add the ordinals to
the discrete naturals. An open set containing α contains all earlier
ordinals, and its omitted naturals must be sparse for each function up
to α. A countable open cover has a member containing all the ordinals,
hence missing only finitely many points. But no subsequence of the natural
enumeration can converge, by the countable thinning property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SparseIntervals

open CardinalCharacteristics

private def Sparse (f : ℕ → ℕ) (A : Set ℕ) : Prop :=
  ∃ k : ℕ, ∀ n, (A ∩ Icc n (f n)).ncard ≤ k

private theorem Sparse.mono {f : ℕ → ℕ} {A B : Set ℕ} (h : Sparse f B) (hs : A ⊆ B) :
    Sparse f A := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, fun n ↦ (ncard_le_ncard (inter_subset_inter hs Subset.rfl)
    ((finite_Icc n (f n)).subset inter_subset_right)).trans (hk n)⟩

private theorem Sparse.union {f : ℕ → ℕ} {A B : Set ℕ} (ha : Sparse f A) (hb : Sparse f B) :
    Sparse f (A ∪ B) := by
  obtain ⟨j, hj⟩ := ha
  obtain ⟨k, hk⟩ := hb
  refine ⟨j + k, fun n ↦ ?_⟩
  rw [union_inter_distrib_right]
  exact (ncard_union_le _ _).trans (Nat.add_le_add (hj n) (hk n))

private theorem finite_of_sparse {f : OmegaOne → ℕ → ℕ}
    (hd : ∀ g : ℕ → ℕ, ∃ a, ∀ᶠ n in atTop, g n < f a n)
    {A : Set ℕ} (ha : ∀ a, Sparse (f a) A) : A.Finite := by
  by_contra hi
  have hi' : A.Infinite := hi
  let u := Nat.nth (· ∈ A)
  have hu : StrictMono u := Nat.nth_strictMono hi'
  obtain ⟨a, ha'⟩ := hd fun n ↦ u (n + n)
  obtain ⟨k, hk⟩ := ha a
  obtain ⟨n, hn, hk'⟩ := (ha'.and (eventually_gt_atTop k)).exists
  have hs : u '' Icc n (n + n) ⊆ A ∩ Icc n (f a n) := by
    rintro _ ⟨m, hm, rfl⟩
    exact ⟨Nat.nth_mem_of_infinite hi' m, hm.1.trans (hu.id_le m),
      (hu.monotone hm.2).trans hn.le⟩
  have h := (ncard_le_ncard hs ((finite_Icc n _).subset inter_subset_right)).trans (hk n)
  rw [ncard_image_of_injective _ hu.injective, ncard_Icc_nat] at h
  omega

private theorem thin (f : OmegaOne → ℕ → ℕ) (a : OmegaOne) (s : ℕ → ℕ) (hs : StrictMono s) :
    ∃ u : ℕ → ℕ, (∀ k, k ≤ u k) ∧ ∀ b ≤ a, Sparse (f b) (range (s ∘ u)) := by
  have := (OmegaOne.countable_Iic a).to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Iic a)
  have step (k r : ℕ) : ∃ m > r, ∀ b : Iic a, e b ≤ k →
      ∀ n ≤ s r, f b n < s m := by
    have hb := (finite_Iic k).preimage he.injOn
    obtain ⟨v, hv⟩ := ((hb.prod (finite_Iic (s r))).image
      (fun p : Iic a × ℕ ↦ f p.1 p.2)).bddAbove
    refine ⟨max r v + 1, by omega, fun b h n hn ↦ ?_⟩
    have : f b n ≤ v := hv (mem_image_of_mem _ (show (b, n) ∈
      (e ⁻¹' Iic k) ×ˢ Iic (s r) from ⟨h, hn⟩))
    exact lt_of_lt_of_le (Nat.lt_succ_of_le (this.trans (le_max_right r v))) (hs.id_le _)
  choose next hnext hf using step
  let u (n : ℕ) : ℕ := Nat.rec 0 next n
  have hu : StrictMono u := strictMono_nat_of_lt_succ fun n ↦ hnext n (u n)
  refine ⟨u, hu.id_le, fun b hb ↦ ?_⟩
  let j : Iic a := ⟨b, hb⟩
  let v := s ∘ u
  refine ⟨e j + 1, fun n ↦ ?_⟩
  let T := v '' Ici (e j) ∩ Icc n (f b n)
  have ht : T.Finite := (finite_Icc n _).subset inter_subset_right
  have hle (i k : ℕ) (hi : e j ≤ i) (hni : n ≤ v i) (hk : v k ≤ f b n) : k ≤ i := by
    by_contra! hl
    have hh : f b n < v (i + 1) := hf i (u i) j hi n hni
    exact hh.not_ge (((hs.comp hu).monotone hl).trans hk)
  have hT : T.ncard ≤ 1 := by
    apply (ncard_le_one ht).mpr
    rintro _ ⟨⟨i, hi, rfl⟩, hni, hif⟩ _ ⟨⟨k, hk, rfl⟩, hnk, hkf⟩
    exact congrArg v (le_antisymm (hle k i hk hnk hif) (hle i k hi hni hkf))
  have hsub : range v ∩ Icc n (f b n) ⊆ v '' Iio (e j) ∪ T := by
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    rcases lt_or_ge i (e j) with h | h
    · exact Or.inl ⟨i, h, rfl⟩
    exact Or.inr ⟨⟨i, h, rfl⟩, hi⟩
  refine (ncard_le_ncard hsub (((finite_Iio _).image _).union ht)).trans
    ((ncard_union_le _ _).trans (Nat.add_le_add ?_ hT))
  exact (ncard_image_le (finite_Iio _)).trans_eq (ncard_Iio_nat _)

@[instance_reducible]
private def topology (f : OmegaOne → ℕ → ℕ) : TopologicalSpace (ℕ ⊕ OmegaOne) where
  IsOpen U := ∀ a, Sum.inr a ∈ U → ∀ b ≤ a,
    Sum.inr b ∈ U ∧ Sparse (f b) (Sum.inl ⁻¹' Uᶜ)
  isOpen_univ := fun _ _ _ _ ↦ ⟨trivial, 0, fun _ ↦ by simp⟩
  isOpen_inter U V hu hv a ha b hb := by
    obtain ⟨hm, hs⟩ := hu a ha.1 b hb
    obtain ⟨hn, ht⟩ := hv a ha.2 b hb
    exact ⟨⟨hm, hn⟩, (hs.union ht).mono fun _ h ↦ not_and_or.mp h⟩
  isOpen_sUnion S hu a ha b hb := by
    obtain ⟨U, hU, h⟩ := mem_sUnion.mp ha
    obtain ⟨hm, hs⟩ := hu U hU a h b hb
    exact ⟨mem_sUnion.mpr ⟨U, hU, hm⟩,
      hs.mono (preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU)))⟩

private theorem countablyCompact {f : OmegaOne → ℕ → ℕ}
    (hd : ∀ g : ℕ → ℕ, ∃ a, ∀ᶠ n in atTop, g n < f a n) :
    @CountablyCompactSpace (ℕ ⊕ OmegaOne) (topology f) := by
  classical
  let : TopologicalSpace (ℕ ⊕ OmegaOne) := topology f
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc ↦ ?_⟩
  have h : ∃ k, ∀ a, Sum.inr a ∈ U k := by
    by_contra! hn
    choose a ha using hn
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hc (mem_univ (Sum.inr b)))
    exact ha k ((ho k) b hk (a k) (hb (mem_range_self k))).1
  obtain ⟨k, hk⟩ := h
  have hf : (Sum.inl ⁻¹' (U k)ᶜ : Set ℕ).Finite :=
    finite_of_sparse hd fun a ↦ ((ho k) a (hk a) a le_rfl).2
  obtain ⟨t, ht⟩ := (hf.image Sum.inl).isCompact.elim_finite_subcover U ho
    (fun y _ ↦ hc (mem_univ y))
  refine ⟨insert k t, fun y _ ↦ ?_⟩
  by_cases hy : y ∈ U k
  · exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_self _ _, hy⟩
  cases y with
  | inl n =>
    obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ hy))
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hn⟩
  | inr a => exact (hy (hk a)).elim

private theorem not_seqCompact (f : OmegaOne → ℕ → ℕ) :
    ¬ @SeqCompactSpace (ℕ ⊕ OmegaOne) (topology f) := by
  let : TopologicalSpace (ℕ ⊕ OmegaOne) := topology f
  intro _
  obtain ⟨x, s, hs, ht⟩ := SeqCompactSpace.tendsto_subseq
    (Sum.inl : ℕ → ℕ ⊕ OmegaOne)
  cases x with
  | inl n =>
    have ho : IsOpen ({Sum.inl n} : Set (ℕ ⊕ OmegaOne)) := by
      intro a h
      simp at h
    obtain ⟨k, hk, hn⟩ := ((ht.eventually (ho.mem_nhds rfl)).and
      (eventually_gt_atTop n)).exists
    exact (hn.trans_le (hs.id_le k)).ne' (Sum.inl.inj hk)
  | inr a =>
    obtain ⟨u, hu, hf⟩ := thin f a s hs
    let V : Set (ℕ ⊕ OmegaOne) := Sum.inl '' (range (s ∘ u))ᶜ ∪ Sum.inr '' Iic a
    have ho : IsOpen V := by
      intro b hb c hc
      have hba : b ≤ a := by simpa [V] using hb
      refine ⟨Or.inr ⟨c, hc.trans hba, rfl⟩, (hf c (hc.trans hba)).mono ?_⟩
      exact fun n hn ↦ Classical.byContradiction fun hm ↦ hn (Or.inl ⟨n, hm, rfl⟩)
    obtain ⟨k, hk⟩ := eventually_atTop.mp
      (ht.eventually (ho.mem_nhds (Or.inr ⟨a, mem_Iic.mpr le_rfl, rfl⟩)))
    have hm : Sum.inl (s (u k)) ∈ V := hk (u k) (hu k)
    rcases hm with ⟨m, hm, he⟩ | ⟨b, _, he⟩
    · exact hm ⟨k, (Sum.inl.inj he).symm⟩
    · cases he

/-- If the dominating number is ℵ₁ there is a countably compact space of
cardinality ℵ₁ which is not sequentially compact. -/
public theorem exists_example (hd : dominatingNumber = aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X), #X = aleph 1 ∧ CountablyCompactSpace X ∧
      ¬ SeqCompactSpace X := by
  have hm : #OmegaOne = aleph 1 := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = aleph 1
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨D, hD, hcard⟩ := exists_dominating_cardinal_eq
  obtain ⟨e⟩ := Cardinal.eq.mp (hm.trans (hcard.trans hd).symm)
  let f (a : OmegaOne) := (e a).val
  refine ⟨ℕ ⊕ OmegaOne, topology f, ?_, countablyCompact ?_, not_seqCompact f⟩
  · rw [mk_sum, mk_nat, lift_id, lift_id, hm]
    exact add_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le
  · intro g
    obtain ⟨v, hv, h⟩ := isDominating_iff_eventuallyLT.mp hD g
    obtain ⟨a, ha⟩ := e.surjective ⟨v, hv⟩
    refine ⟨a, ?_⟩
    simpa [f, ha] using h

end TopologyByExample.SparseIntervals
