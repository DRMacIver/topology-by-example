/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TowerTreeCompactum
import Mathlib.Data.Nat.Nth

/-!
# Random readings of sets of naturals

A system of *random readings* describes the sets of naturals in an extension by many random reals.
Each reading `s` has a countable support in a linear order `I`, and it reads three sets of
naturals. For `γ` in `I` the reading has a type at `γ`, which records the part of the support below
`γ`. There are fewer than `𝔠` types at `γ`. The part of the support above `γ` carries a random
real, whose initial segments form the infinite set `trace γ s`. The set `large γ s k` consists of
the `n` which belong to the first set read for at least half of the random reals extending the
`k`-th string.

Suppose that `𝔠 > ℵ₁`, that `2 ^ κ ≤ 𝔠` for `κ < 𝔠`, and that there is a system of random readings.
Then every separable sequentially compact compact Hausdorff space has at most `𝔠` points. Choose an
ultrafilter converging to each point along a dense sequence. If two points `p`, `q` have
ultrafilters which agree about enough of the sets `large γ s k`, separate them by an open set and
read this set by some `s`. A maximal family of readings of the same type, with supports which are
disjoint above `γ`, gives an independent family of `𝔠` pairs with disjoint closures. There is no
such family in a sequentially compact space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology TopologicalSpace

open scoped Ordinal

universe w

namespace TopologyByExample

/-- A family of pairs of sets of naturals is independent if finitely many first members and finitely
many second members of other pairs always have a common element. -/
@[expose] def IndependentPairs (K : Set (Set ℕ × Set ℕ)) : Prop :=
  ∀ I J : Finset (Set ℕ × Set ℕ), ↑I ⊆ K → ↑J ⊆ K → Disjoint I J →
    ∃ n, (∀ p ∈ I, n ∈ p.1) ∧ ∀ p ∈ J, n ∈ p.2

/-- Every other element of an infinite set of naturals. -/
private def half (M : Set ℕ) : Set ℕ := {n | ∃ k, n = Nat.nth (fun m ↦ m ∈ M) (2 * k)}

/-- In a sequentially compact compact space, an independent family of pairs of subsets of a sequence
with disjoint closures has fewer than `𝔠` members. -/
theorem IndependentPairs.mk_lt_continuum {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [SeqCompactSpace X] (d : ℕ → X) {K : Set (Set ℕ × Set ℕ)} (hK : IndependentPairs K)
    (hd : ∀ p ∈ K, Disjoint (closure (d '' p.1)) (closure (d '' p.2))) : #K < 𝔠 := by
  classical
  by_contra! hc
  rw [← two_power_aleph0, ← mk_nat, ← mk_set] at hc
  obtain ⟨e⟩ := hc
  let S (n : ℕ) (M : Set ℕ) : Set X :=
    closure (d '' if n ∈ half M then (e M).val.1 else (e M).val.2)
  have hS (n : ℕ) : (⋂ M, S n M).Nonempty := by
    refine CompactSpace.iInter_nonempty (fun M ↦ isClosed_closure) fun t ↦ ?_
    let v (M : Set ℕ) : Set ℕ × Set ℕ := (e M).val
    have hv : Function.Injective v := Subtype.val_injective.comp e.injective
    have hsub (s : Finset (Set ℕ)) : ↑(s.image v) ⊆ K := fun p hp ↦ by
      obtain ⟨M, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hp)
      exact (e M).property
    obtain ⟨k, h1, h2⟩ := hK ((t.filter (n ∈ half ·)).image v) ((t.filter (n ∉ half ·)).image v)
      (hsub _) (hsub _) (by
        rw [Finset.disjoint_image hv]
        exact Finset.disjoint_filter_filter_not _ _ _)
    refine ⟨d k, mem_iInter₂.mpr fun M hM ↦ subset_closure (mem_image_of_mem d ?_)⟩
    split_ifs with h
    · exact h1 _ (Finset.mem_image_of_mem v (Finset.mem_filter.mpr ⟨hM, h⟩))
    · exact h2 _ (Finset.mem_image_of_mem v (Finset.mem_filter.mpr ⟨hM, h⟩))
  choose z hz using hS
  obtain ⟨y, -, φ, hφ, hy⟩ := isSeqCompact_univ (x := z) fun _ ↦ mem_univ _
  let M := range φ
  have hM : M.Infinite := infinite_range_of_injective hφ.injective
  have hnth (k : ℕ) : Nat.nth (fun m ↦ m ∈ M) k = φ k := by
    have h := Nat.nth_comp_of_strictMono (p := (· ∈ M)) hφ (fun _ h ↦ h) (n := k)
      fun hf ↦ (hM hf).elim
    rw [← h]
    have : (fun i ↦ φ i ∈ M) = fun _ ↦ True := funext fun i ↦ eq_true (mem_range_self i)
    rw [this, Nat.nth_true]
  have hhalf (k : ℕ) : φ k ∈ half M ↔ ∃ l, k = 2 * l := by
    simp only [half, hnth, mem_ofPred, hφ.injective.eq_iff]
  have h1 : y ∈ closure (d '' (e M).val.1) := by
    refine isClosed_closure.mem_of_tendsto (b := atTop) (hy.comp
      (tendsto_id.const_mul_atTop' (by norm_num : 0 < 2))) (.of_forall fun k ↦ ?_)
    have h := mem_iInter.mp (hz (φ (2 * k))) M
    simp only [S, ite_eq_left ((hhalf _).mpr ⟨k, rfl⟩)] at h
    exact h
  have h2 : y ∈ closure (d '' (e M).val.2) := by
    refine isClosed_closure.mem_of_tendsto (b := atTop) (f := fun k ↦ z (φ (2 * k + 1)))
      (hy.comp (tendsto_atTop_mono (fun k ↦ (by omega : k ≤ 2 * k + 1)) tendsto_id))
      (.of_forall fun k ↦ ?_)
    have h := mem_iInter.mp (hz (φ (2 * k + 1))) M
    have hn : φ (2 * k + 1) ∉ half M := fun h ↦ by
      obtain ⟨l, hl⟩ := (hhalf _).mp h
      omega
    simp only [S, ite_eq_right hn] at h
    exact h
  exact disjoint_left.mp (hd _ (e M).property) h1 h2

/-- The set `A` or its complement. -/
@[expose] def signed (ε : Bool) (A : Set ℕ) : Set ℕ := if ε then A else Aᶜ

/-- A system of random readings of sets of naturals. -/
structure RandomReadings (I S T : Type w) [LinearOrder I] where
  /-- The support of a reading. -/
  supp : S → Set I
  /-- The three sets of naturals which are read. -/
  col : Fin 3 → S → Set ℕ
  /-- The type of a reading at a point of the order. -/
  type : I → S → T
  /-- The strings on which the first set read is large. -/
  large : I → S → ℕ → Set ℕ
  /-- The initial segments of the random real above a point of the order. -/
  trace : I → S → Set ℕ
  mk_le : #I ≤ 𝔠
  bounded (X : Set I) : #X < 𝔠 → ∃ β, ∀ ξ ∈ X, ξ < β
  exists_read (R : Fin 3 → Set ℕ) : ∃ s, ∀ j, col j s = R j
  countable_supp (s : S) : (supp s).Countable
  small (γ : I) : #(range (type γ)) < 𝔠
  large_eq {γ : I} {s s' : S} : type γ s = type γ s' → large γ s = large γ s'
  local_eq {γ β : I} {s : S} : γ ≤ β → supp s ∩ Iio β ⊆ Iio γ →
    type β s = type γ s ∧ large β s = large γ s ∧ trace β s = trace γ s
  infinite_trace (γ : I) (s : S) : (trace γ s).Infinite
  exists_proj (s : S) (j : Fin 3) : ∃ t, supp t ⊆ supp s ∧ col 0 t = col j s
  exists_inter (s s' : S) : ∃ t, supp t ⊆ supp s ∪ supp s' ∧ col 0 t = col 0 s ∩ col 0 s'
  exists_compl (s : S) : ∃ t, supp t ⊆ supp s ∧ col 0 t = (col 0 s)ᶜ
  exists_large (γ : I) (s : S) (k : ℕ) : ∃ t, supp t ⊆ Iio γ ∧ col 0 t = large γ s k
  meets {γ : I} {s h : S} (ε : Bool) : supp h ∩ supp s ⊆ Iio γ →
    (trace γ s ∩ {k | (col 0 h ∩ signed ε (large γ s k)).Nonempty}).Infinite →
    (col 0 h ∩ signed ε (col 0 s)).Nonempty

namespace RandomReadings

variable {I S T : Type w} [LinearOrder I] (R : RandomReadings I S T)

/-- The sets of naturals read with support in `W`. -/
private def Rd (W : Set I) (A : Set ℕ) : Prop := ∃ s, R.supp s ⊆ W ∧ R.col 0 s = A

private theorem Rd.mono {W W' : Set I} {A : Set ℕ} (h : R.Rd W A) (hW : W ⊆ W') : R.Rd W' A :=
  let ⟨s, hs, hA⟩ := h
  ⟨s, hs.trans hW, hA⟩

private theorem Rd.inter {W : Set I} {A B : Set ℕ} (hA : R.Rd W A) (hB : R.Rd W B) :
    R.Rd W (A ∩ B) := by
  obtain ⟨s, hs, rfl⟩ := hA
  obtain ⟨s', hs', rfl⟩ := hB
  obtain ⟨t, ht, h⟩ := R.exists_inter s s'
  exact ⟨t, ht.trans (union_subset hs hs'), h⟩

private theorem rd_col (s : S) (j : Fin 3) : R.Rd (R.supp s) (R.col j s) := R.exists_proj s j

private theorem Rd.signed {W : Set I} {A : Set ℕ} (hA : R.Rd W A) (ε : Bool) :
    R.Rd W (signed ε A) := by
  cases ε
  · obtain ⟨s, hs, rfl⟩ := hA
    obtain ⟨t, ht, h⟩ := R.exists_compl s
    exact ⟨t, ht.trans hs, h⟩
  · exact hA

/-- Readings of the same type, with supports which are pairwise disjoint above `γ`, read independent
sets. -/
private theorem inter_nonempty {γ : I} {s₀ : S} {Y : Set ℕ} {ε : Bool} (J : Finset S)
    (hJ : ∀ s ∈ J, R.type γ s = R.type γ s₀ ∧ (R.trace γ s ∩ Y).Infinite)
    (hd : ∀ s ∈ J, ∀ s' ∈ J, s ≠ s' → R.supp s ∩ R.supp s' ⊆ Iio γ) {W : Set I} {H : Set ℕ}
    (hH : R.Rd W H) (hW : ∀ s ∈ J, W ∩ R.supp s ⊆ Iio γ)
    (hc : ∀ F : Finset ℕ, ↑F ⊆ Y →
      (H ∩ ⋂ k ∈ F, signed ε (R.large γ s₀ k)).Nonempty) :
    ∃ n ∈ H, ∀ s ∈ J, n ∈ signed ε (R.col 0 s) := by
  classical
  induction J using Finset.induction_on generalizing W H with
  | empty =>
    obtain ⟨n, hn⟩ := hc ∅ (by simp)
    exact ⟨n, hn.1, by simp⟩
  | insert s J hs ih =>
    have hsJ := Finset.mem_insert_self s J
    obtain ⟨n, hn, h⟩ := ih (fun t ht ↦ hJ t (Finset.mem_insert_of_mem ht))
      (fun t ht t' ht' ↦ hd t (Finset.mem_insert_of_mem ht) t' (Finset.mem_insert_of_mem ht'))
      (W := W ∪ R.supp s) (H := H ∩ signed ε (R.col 0 s))
      ((hH.mono R subset_union_left).inter R
        (((R.rd_col s 0).signed R ε).mono R subset_union_right))
      (fun t ht ↦ by
        rw [union_inter_distrib_right]
        exact union_subset (hW t (Finset.mem_insert_of_mem ht)) (hd s hsJ t
          (Finset.mem_insert_of_mem ht) fun h ↦ hs (h ▸ ht)))
      fun F hF ↦ by
        have hF' : R.Rd (W ∪ Iio γ) (H ∩ ⋂ k ∈ F, signed ε (R.large γ s₀ k)) := by
          clear hc hF
          induction F using Finset.induction_on with
          | empty => simpa using hH.mono R subset_union_left
          | insert k F _ ihF =>
            obtain ⟨t, ht, htk⟩ := R.exists_large γ s₀ k
            have hk : R.Rd (W ∪ Iio γ) (R.large γ s₀ k) := ⟨t, ht.trans subset_union_right, htk⟩
            have := ihF.inter R (hk.signed R ε)
            rw [Finset.set_biInter_insert]
            rwa [inter_assoc, inter_comm (⋂ k ∈ F, _)] at this
        obtain ⟨h, hh, hhF⟩ := hF'
        have hi : (R.trace γ s ∩
            {k | (R.col 0 h ∩ signed ε (R.large γ s k)).Nonempty}).Infinite := by
          refine (hJ s hsJ).2.mono (inter_subset_inter_right _ fun k hk ↦ ?_)
          rw [mem_ofPred, hhF, R.large_eq (hJ s hsJ).1]
          obtain ⟨n, hn⟩ := hc (insert k F) (by
            rw [Finset.coe_insert]
            exact insert_subset hk hF)
          rw [Finset.set_biInter_insert] at hn
          exact ⟨n, ⟨hn.1, hn.2.2⟩, hn.2.1⟩
        obtain ⟨n, hn, hns⟩ := R.meets ε (fun x hx ↦
          (hh hx.1).elim (fun h ↦ hW s hsJ ⟨h, hx.2⟩) id) hi
        rw [hhF] at hn
        exact ⟨n, ⟨hn.1, hns⟩, hn.2⟩
    refine ⟨n, hn.1, fun t ht ↦ ?_⟩
    rcases Finset.mem_insert.mp ht with rfl | ht
    · exact hn.2
    · exact h t ht

/-- The reading `s` reads a pair of the family `K` whose first member lies in the ultrafilter. -/
private def Good (K : Set (Set ℕ × Set ℕ)) (L : Ultrafilter ℕ) (ε : Bool) (s : S) : Prop :=
  (R.col (if ε then 2 else 1) s, signed ε (R.col 0 s)) ∈ K ∧ R.col (if ε then 2 else 1) s ∈ L

/-- If good readings of one type have supports with arbitrarily late parts above `γ`, there is an
independent family of `𝔠` pairs. -/
private theorem exists_independent {K : Set (Set ℕ × Set ℕ)} (hK : ∀ p ∈ K, Disjoint p.1 p.2)
    {L : Ultrafilter ℕ} {ε : Bool} {γ : I} {s₀ : S} {Y : Set ℕ}
    (hL : ∀ k ∈ Y, signed ε (R.large γ s₀ k) ∈ L)
    (h : ∀ β, ∃ s, R.Good K L ε s ∧ R.type γ s = R.type γ s₀ ∧
      (R.trace γ s ∩ Y).Infinite ∧ R.supp s ∩ Iio β ⊆ Iio γ) :
    ∃ K' ⊆ K, IndependentPairs K' ∧ 𝔠 ≤ #K' := by
  classical
  let 𝒮 : Set (Set S) := {F | (∀ s ∈ F, R.Good K L ε s ∧ R.type γ s = R.type γ s₀ ∧
    (R.trace γ s ∩ Y).Infinite) ∧ F.Pairwise fun s s' ↦ R.supp s ∩ R.supp s' ⊆ Iio γ}
  obtain ⟨F, hF⟩ : ∃ F, Maximal (· ∈ 𝒮) F := by
    refine zorn_subset 𝒮 fun c hc hch ↦ ⟨⋃₀ c, ⟨fun s ⟨F, hF, hs⟩ ↦ (hc hF).1 s hs, ?_⟩,
      fun F hF ↦ subset_sUnion_of_mem hF⟩
    exact (pairwise_sUnion hch.directedOn).mpr fun F hF ↦ (hc hF).2
  obtain ⟨hF₁, hF₂⟩ := hF.prop
  let f (s : S) : Set ℕ × Set ℕ := (R.col (if ε then 2 else 1) s, signed ε (R.col 0 s))
  have key (P Q : Finset S) (hP : ↑P ⊆ F) (hQ : ↑Q ⊆ F) (hd : Disjoint P Q) :
      ∃ n, (∀ s ∈ P, n ∈ (f s).1) ∧ ∀ s ∈ Q, n ∈ (f s).2 := by
    have hPr : R.Rd (Iio γ ∪ ⋃ s ∈ P, R.supp s) (⋂ s ∈ P, (f s).1) := by
      clear hP hd
      induction P using Finset.induction_on with
      | empty =>
        obtain ⟨t, ht, -⟩ := R.exists_large γ s₀ 0
        obtain ⟨t', ht', h'⟩ := R.exists_compl t
        obtain ⟨t₂, ht₂, h₂⟩ := R.exists_inter t t'
        obtain ⟨t₃, ht₃, h₃⟩ := R.exists_compl t₂
        refine ⟨t₃, ht₃.trans (ht₂.trans (union_subset ht (ht'.trans ht))) |>.trans
          subset_union_left, ?_⟩
        rw [h₃, h₂, h']
        simp
      | insert s P _ ih =>
        rw [Finset.set_biInter_insert, Finset.set_biUnion_insert]
        refine Rd.inter R ((R.rd_col s _).mono R fun x hx ↦ .inr (.inl hx)) (ih.mono R ?_)
        exact union_subset_union_right _ subset_union_right
    obtain ⟨n, hn, h⟩ := R.inter_nonempty (s₀ := s₀) (Y := Y) (ε := ε) Q
      (fun s hs ↦ (hF₁ s (hQ hs)).2)
      (fun s hs s' hs' hne ↦ hF₂ (hQ hs) (hQ hs') hne) hPr (fun s hs ↦ by
        rintro x ⟨hx | hx, hxs⟩
        · exact hx
        · obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp hx
          exact hF₂ (hP ht) (hQ hs) (fun h ↦ Finset.disjoint_left.mp hd ht (h ▸ hs)) ⟨hxt, hxs⟩)
      fun G hG ↦ by
        refine L.nonempty_of_mem (inter_mem ?_ ?_)
        · exact (biInter_finset_mem P).mpr fun s hs ↦ (hF₁ s (hP hs)).1.2
        · exact (biInter_finset_mem G).mpr fun k hk ↦ hL k (hG hk)
    exact ⟨n, fun s hs ↦ mem_iInter₂.mp hn s hs, h⟩
  have hf : InjOn f F := by
    intro s hs s' hs' he
    by_contra hne
    obtain ⟨n, h₁, h₂⟩ := key {s} {s'} (by simpa using hs) (by simpa using hs') (by simpa using hne)
    have h₂ := h₂ s' (by simp)
    rw [← he] at h₂
    exact disjoint_left.mp (hK _ (hF₁ s hs).1.1) (h₁ s (by simp)) h₂
  refine ⟨f '' F, ?_, ?_, ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact (hF₁ s hs).1.1
  · intro P Q hP hQ hd
    obtain ⟨P', hP', rfl⟩ := Finset.subset_set_image_iff.mp hP
    obtain ⟨Q', hQ', rfl⟩ := Finset.subset_set_image_iff.mp hQ
    obtain ⟨n, h₁, h₂⟩ := key P' Q' hP' hQ' (Finset.disjoint_left.mpr fun s h₁ h₂ ↦
      Finset.disjoint_left.mp hd (Finset.mem_image_of_mem f h₁) (Finset.mem_image_of_mem f h₂))
    refine ⟨n, fun p hp ↦ ?_, fun p hp ↦ ?_⟩
    · obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hp
      exact h₁ s hs
    · obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hp
      exact h₂ s hs
  · by_contra! hlt
    have hFc : #F < 𝔠 := by
      have := lift_lt.{0, w}.mpr hlt
      rw [mk_image_eq_of_injOn_lift f F hf, lift_continuum] at this
      simpa using this
    obtain ⟨β, hβ⟩ := R.bounded (⋃ s ∈ F, R.supp s) (by
      rw [biUnion_eq_iUnion]
      refine (mk_iUnion_le_sum_mk.trans (sum_le_mk_mul_iSup _)).trans_lt ?_
      refine mul_lt_of_lt aleph0_le_continuum hFc ((ciSup_le' fun s ↦ ?_).trans_lt
        aleph0_lt_continuum)
      exact le_aleph0_iff_set_countable.mpr (R.countable_supp _))
    obtain ⟨s, hs, hst, hsi, hsβ⟩ := h β
    have hsF : s ∈ F := by
      refine hF.le_of_ge (y := insert s F) ⟨?_, ?_⟩ (subset_insert s F) (mem_insert s F)
      · rintro t (rfl | ht)
        exacts [⟨hs, hst, hsi⟩, hF₁ t ht]
      · refine hF₂.insert fun t ht _ ↦ ?_
        have h : R.supp s ∩ R.supp t ⊆ Iio γ := fun x hx ↦
          hsβ ⟨hx.1, hβ x (mem_biUnion ht hx.2)⟩
        exact ⟨h, inter_comm (R.supp s) _ ▸ h⟩
    have hsγ : R.supp s ⊆ Iio γ := fun x hx ↦ hsβ ⟨hx, hβ x (mem_biUnion hsF hx)⟩
    obtain ⟨u, hu, huA⟩ := R.rd_col s (if ε then 2 else 1)
    have hi : (R.trace γ s ∩
        {k | (R.col 0 u ∩ signed ε (R.large γ s k)).Nonempty}).Infinite := by
      refine hsi.mono (inter_subset_inter_right _ fun k hk ↦ ?_)
      rw [mem_ofPred, huA, R.large_eq hst]
      exact L.nonempty_of_mem (inter_mem hs.2 (hL k hk))
    obtain ⟨n, h₁, h₂⟩ := R.meets ε (inter_subset_right.trans hsγ) hi
    exact disjoint_left.mp (hK _ hs.1) (huA ▸ h₁) h₂

include R in
/-- Fewer than `𝔠` countable sets are contained in an initial segment. -/
private theorem exists_bound {A : Type w} (hA : #A < 𝔠) (f : A → Set I)
    (hf : ∀ a, (f a).Countable) : ∃ β, ∀ a, f a ⊆ Iio β := by
  obtain ⟨β, hβ⟩ := R.bounded (⋃ a, f a) (by
    refine (mk_iUnion_le_sum_mk.trans (sum_le_mk_mul_iSup _)).trans_lt ?_
    exact mul_lt_of_lt aleph0_le_continuum hA ((ciSup_le' fun a ↦
      le_aleph0_iff_set_countable.mpr (hf a)).trans_lt aleph0_lt_continuum))
  exact ⟨β, fun a x hx ↦ hβ x (mem_iUnion_of_mem a hx)⟩

/-- If a family has no independent subfamily of size `𝔠`, good readings on whose trace the sets
`signed ε (large γ s k)` often lie in the ultrafilter are excluded by a later point. -/
private theorem exists_step {K : Set (Set ℕ × Set ℕ)} (hK : ∀ p ∈ K, Disjoint p.1 p.2)
    (hi : ∀ K' ⊆ K, IndependentPairs K' → #K' < 𝔠) (L : Ultrafilter ℕ) (γ : I) :
    ∃ δ, γ ≤ δ ∧ ∀ ε s, R.supp s ∩ Iio δ ⊆ Iio γ →
      (R.trace γ s ∩ {k | signed ε (R.large γ s k) ∈ L}).Infinite → ¬ R.Good K L ε s := by
  let A := Bool × range (R.type γ)
  have hA : #A < 𝔠 := by
    simp only [A, mk_prod, lift_uzero, mk_bool]
    refine mul_lt_of_lt aleph0_le_continuum ?_ (R.small γ)
    rw [lift_two]
    exact (natCast_lt_aleph0 (n := 2)).trans aleph0_lt_continuum
  have h (a : A) : ∃ δ, ∀ s, R.type γ s = a.2 → R.supp s ∩ Iio δ ⊆ Iio γ →
      (R.trace γ s ∩ {k | signed a.1 (R.large γ s k) ∈ L}).Infinite → ¬ R.Good K L a.1 s := by
    obtain ⟨ε, ⟨_, s₀, rfl⟩⟩ := a
    by_contra! hno
    obtain ⟨K', hK', hK'i, hc⟩ := R.exists_independent hK (γ := γ) (s₀ := s₀) (ε := ε)
      (Y := {k | signed ε (R.large γ s₀ k) ∈ L}) (fun _ hk ↦ hk) fun δ ↦ by
        obtain ⟨s, hs, hsδ, hT, hG⟩ := hno δ
        exact ⟨s, hG, hs, R.large_eq hs ▸ hT, hsδ⟩
    exact (hi K' hK' hK'i).not_ge hc
  choose δ hδ using h
  obtain ⟨δ', hδ'⟩ := R.exists_bound hA (fun a ↦ {δ a}) fun _ ↦ countable_singleton _
  refine ⟨max δ' γ, le_max_right _ _, fun ε s hs ↦ hδ (ε, ⟨_, s, rfl⟩) s rfl
    ((inter_subset_inter_right _ (Iio_subset_Iio ?_)).trans hs)⟩
  exact (hδ' _ rfl).le.trans (le_max_left _ _)

include R in
/-- A sequence of length `ω₁` closed under the steps. -/
private theorem exists_seq (f : I → I) :
    ∃ g : (ω₁ : Ordinal.{0}).ToType → I, ∀ a b, a < b → f (g a) ≤ g b := by
  have h (b : (ω₁ : Ordinal.{0}).ToType) (g : ∀ a, a < b → I) :
      ∃ β, ∀ a (h : a < b), f (g a h) ≤ β := by
    have hc : (Iio b).Countable := by
      rw [← le_aleph0_iff_set_countable, ← Order.lt_succ_iff, succ_aleph0]
      exact (mk_Iio_lt b (by simp)).trans_eq (by simp)
    have := hc.to_subtype
    obtain ⟨β, hβ⟩ := R.bounded (range fun a : Iio b ↦ f (g a a.property))
      ((le_aleph0_iff_set_countable.mpr (countable_range _)).trans_lt aleph0_lt_continuum)
    exact ⟨β, fun a h ↦ (hβ _ ⟨⟨a, h⟩, rfl⟩).le⟩
  choose β hβ using h
  let g : (ω₁ : Ordinal.{0}).ToType → I := wellFounded_lt.fix β
  refine ⟨g, fun a b hab ↦ ?_⟩
  have : g b = β b fun a _ ↦ g a := wellFounded_lt.fix_eq _ _
  rw [this]
  exact hβ b (fun a _ ↦ g a) a hab

/-- A countable set misses some block of a sequence of length `ω₁`. -/
private theorem exists_block {g : (ω₁ : Ordinal.{0}).ToType → I} (hg : Monotone g) {A : Set I}
    (hA : A.Countable) : ∃ a b, a < b ∧ A ∩ Iio (g b) ⊆ Iio (g a) := by
  have hunc : ¬ (univ : Set (ω₁ : Ordinal.{0}).ToType).Countable := by
    rw [← le_aleph0_iff_set_countable, mk_univ, not_le]
    simp
  have hlt (a : (ω₁ : Ordinal.{0}).ToType) : ∃ b, a < b ∧ ∀ c, a < c → b ≤ c := by
    have hne : {b | a < b}.Nonempty := by
      by_contra h
      refine hunc ?_
      have hu : (univ : Set (ω₁ : Ordinal.{0}).ToType) = insert a (Iio a) := by
        ext c
        rw [insert_Iio, mem_Iic]
        exact iff_of_true trivial (not_lt.mp fun hc ↦ h ⟨c, hc⟩)
      rw [hu]
      refine Countable.insert _ ?_
      rw [← le_aleph0_iff_set_countable, ← Order.lt_succ_iff, succ_aleph0]
      exact (mk_Iio_lt a (by simp)).trans_eq (by simp)
    obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min _ hne
    exact ⟨b, hb, fun c hc ↦ not_lt.mp (hmin c hc)⟩
  choose b hb hmin using hlt
  by_contra! hno
  choose x hx using fun a ↦ not_subset.mp (hno a (b a) (hb a))
  have hlt {a a'} (h : a < a') : x a < x a' :=
    (hx a).1.2.trans_le ((hg (hmin a a' h)).trans (not_lt.mp (hx a').2))
  refine hunc (MapsTo.countable_of_injOn (f := x) (fun a _ ↦ (hx a).1.1) ?_ hA)
  exact (StrictMono.injective fun _ _ h ↦ hlt h).injOn

include R in
/-- If `𝔠 > ℵ₁` and `2 ^ κ ≤ 𝔠` for `κ < 𝔠`, a system of random readings implies that every
separable sequentially compact compact Hausdorff space has at most `𝔠` points. -/
theorem separableSeqCompactCardinality (hc : ℵ₁ < (𝔠 : Cardinal.{w}))
    (hp : ∀ κ < (𝔠 : Cardinal.{w}), 2 ^ κ ≤ (𝔠 : Cardinal.{w})) :
    SeparableSeqCompactCardinality := by
  classical
  intro X _ _ _ _ _
  rcases isEmpty_or_nonempty X with hE | hne
  · simp
  obtain ⟨d, hd⟩ := exists_dense_seq X
  let L₀ (x : X) : Filter ℕ := comap d (𝓝 x)
  have hne (x : X) : (L₀ x).NeBot := comap_neBot fun U hU ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hy⟩ := hd.inter_nhds_nonempty hU
    exact ⟨n, hy⟩
  let L (x : X) : Ultrafilter ℕ := @Ultrafilter.of ℕ (L₀ x) (hne x)
  have hL (x : X) {V : Set X} (hV : V ∈ 𝓝 x) : d ⁻¹' V ∈ L x :=
    @Ultrafilter.of_le ℕ (L₀ x) (hne x) _ (preimage_mem_comap hV)
  let K : Set (Set ℕ × Set ℕ) := {p | Disjoint (closure (d '' p.1)) (closure (d '' p.2))}
  have hK (p) (hp : p ∈ K) : Disjoint p.1 p.2 := disjoint_left.mpr fun n h1 h2 ↦
    disjoint_left.mp hp (subset_closure (mem_image_of_mem d h1))
      (subset_closure (mem_image_of_mem d h2))
  choose f hf hfK using fun x ↦ R.exists_step hK
    (fun K' hK' hi ↦ hi.mk_lt_continuum d fun p hp ↦ hK' hp) (L x)
  choose g hg using fun x ↦ R.exists_seq (f x)
  -- The sequence and the traces of the ultrafilter along it determine the point.
  let Z (γ : I) : Type w := {A : Set (S × ℕ) // ∃ B : Set (range (R.type γ) × ℕ),
    A = {q | (⟨_, q.1, rfl⟩, q.2) ∈ B}}
  let Φ (x : X) (a : (ω₁ : Ordinal.{0}).ToType) : Σ γ, Z γ :=
    ⟨g x a, {q | R.large (g x a) q.1 q.2 ∈ L x}, {q | ∃ s, R.type (g x a) s = q.1 ∧
      R.large (g x a) s q.2 ∈ L x}, by
        ext q
        exact ⟨fun h ↦ ⟨q.1, rfl, h⟩, fun ⟨s, hs, h⟩ ↦ by
          rw [R.large_eq hs] at h
          exact h⟩⟩
  have hΦ : Function.Injective Φ := by
    intro x y hxy
    by_contra hne
    have hgg : g x = g y := funext fun a ↦ congrArg Sigma.fst (congrFun hxy a)
    have hLL (a) (s : S) (k : ℕ) : R.large (g x a) s k ∈ L x ↔ R.large (g x a) s k ∈ L y := by
      have h (p q : Σ γ, Z γ) (h : p = q) : p.2.val = q.2.val := h ▸ rfl
      have h := Set.ext_iff.mp (h _ _ (congrFun hxy a)) (s, k)
      change R.large (g x a) s k ∈ L x ↔ R.large (g y a) s k ∈ L y at h
      rwa [← hgg] at h
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
    have hyU : y ∉ closure U := fun h ↦ disjoint_left.mp (hUV.closure_left hV) h hyV
    obtain ⟨A, hA, hAc, hAU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hxU)
    obtain ⟨B, hB, hBc, hBU⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds hyU)
    obtain ⟨s, hs⟩ := R.exists_read ![d ⁻¹' U, d ⁻¹' A, d ⁻¹' B]
    have h0 : R.col 0 s = d ⁻¹' U := hs 0
    have h1 : R.col 1 s = d ⁻¹' A := hs 1
    have h2 : R.col 2 s = d ⁻¹' B := hs 2
    have hGx : R.Good K (L x) false s := by
      simp only [Good, h0, h1, signed, Bool.false_eq_true, ite_false]
      refine ⟨disjoint_left.mpr fun z h1 h2 ↦ hU.isClosed_compl.closure_subset_iff.mpr
        (?_ : d '' (d ⁻¹' U)ᶜ ⊆ Uᶜ) h2 (hAU
          (hAc.closure_subset_iff.mpr (image_preimage_subset d A) h1)), hL x hA⟩
      rintro _ ⟨n, hn, rfl⟩
      exact hn
    have hGy : R.Good K (L y) true s := by
      simp only [Good, h0, h2, signed, ite_true]
      exact ⟨disjoint_left.mpr fun z h1 h2 ↦ hBU
        (hBc.closure_subset_iff.mpr (image_preimage_subset d B) h1)
          (closure_mono (image_preimage_subset d U) h2), hL y hB⟩
    have hgm : Monotone (g x) := fun a b hab ↦ by
      rcases hab.eq_or_lt with rfl | hab
      · exact le_rfl
      · exact (hf x _).trans (hg x a b hab)
    obtain ⟨a, b, hab, hsab⟩ := exists_block hgm (R.countable_supp s)
    have hsx := hfK x (g x a) false s ((inter_subset_inter_right _ (Iio_subset_Iio
      (hg x a b hab))).trans hsab)
    have hsy := hfK y (g x a) true s ((inter_subset_inter_right _ (Iio_subset_Iio
      (hgg ▸ hg y a b hab))).trans hsab)
    refine R.infinite_trace (g x a) s ?_
    rw [← inter_union_compl (R.trace (g x a) s) {k | R.large (g x a) s k ∈ L x}]
    refine .union ?_ ?_
    · by_contra hi
      refine hsy ?_ hGy
      have h : {k | signed true (R.large (g x a) s k) ∈ L y} = {k | R.large (g x a) s k ∈ L x} :=
        Set.ext fun k ↦ (hLL a s k).symm
      rwa [h]
    · by_contra hi
      refine hsx ?_ hGx
      have h : {k | signed false (R.large (g x a) s k) ∈ L x} =
          {k | R.large (g x a) s k ∈ L x}ᶜ := Set.ext fun k ↦ Ultrafilter.compl_mem_iff_notMem
      rwa [h]
  have hZ (γ : I) : #(Z γ) ≤ 𝔠 := by
    have : #(Z γ) ≤ #(Set (range (R.type γ) × ℕ)) := by
      refine mk_le_of_surjective (f := fun B ↦ ⟨{q | (⟨_, q.1, rfl⟩, q.2) ∈ B}, B, rfl⟩) ?_
      rintro ⟨A, B, rfl⟩
      exact ⟨B, rfl⟩
    refine this.trans ?_
    rw [mk_set]
    refine hp _ ?_
    simp only [mk_prod, lift_uzero, mk_nat, lift_aleph0]
    exact mul_lt_of_lt aleph0_le_continuum (R.small γ) aleph0_lt_continuum
  have hS : #(Σ γ, Z γ) ≤ 𝔠 := by
    rw [mk_sigma]
    exact ((sum_le_mk_mul_iSup _).trans (mul_le_mul' R.mk_le (ciSup_le' hZ))).trans
      (mul_eq_self aleph0_le_continuum).le
  have hF := mk_le_of_injective (f := fun x : ULift.{w} X ↦ Φ x.down)
    (hΦ.comp ULift.down_injective)
  rw [mk_uLift, mk_pi, prod_const, lift_id'.{0, w}] at hF
  rw [← Cardinal.lift_le.{w}, lift_continuum]
  refine hF.trans ((power_le_power_right hS).trans ?_)
  rw [← two_power_aleph0, ← power_mul]
  refine hp _ (mul_lt_of_lt aleph0_le_continuum aleph0_lt_continuum ?_)
  simpa using hc

end RandomReadings

end TopologyByExample
