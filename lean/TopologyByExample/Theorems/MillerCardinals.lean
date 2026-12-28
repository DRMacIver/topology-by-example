/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.MillerProductPrinciples
public import TopologyByExample.Theorems.SparseTwin009

/-!
# The Miller principles and cardinal characteristics

Each of the three assumptions used for products of Menger spaces is compared with a cardinal
characteristic of the continuum. Reaping says `𝔯 = ℵ₁`, grouping says `ℵ₁ < 𝔤`, where `𝔤` is the
groupwise density number, and approximation implies `ℵ₁ < 𝔡`. Since `𝔤 ≤ 𝔡`, grouping also
implies `ℵ₁ < 𝔡`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample

namespace CardinalCharacteristics

/-- A family of infinite sets of naturals is *groupwise dense* if it is closed under infinite
almost subsets and, for every partition of a final segment of `ℕ` into finite intervals, contains
the union of infinitely many of the intervals. -/
@[expose] def GroupwiseDense (G : Set (Set ℕ)) : Prop :=
  (∀ A ∈ G, A.Infinite) ∧
  (∀ A ∈ G, ∀ B : Set ℕ, B.Infinite → (B \ A).Finite → B ∈ G) ∧
  ∀ f : ℕ → ℕ, StrictMono f →
    ∃ I : Set ℕ, I.Infinite ∧ (⋃ n ∈ I, Ico (f n) (f (n + 1))) ∈ G

/-- The *groupwise density number* `𝔤`: the least number of groupwise dense families with no
common member. -/
@[expose] noncomputable def groupwiseDensityNumber : Cardinal.{0} :=
  sInf {κ | ∃ C : Set (Set (Set ℕ)), (∀ G ∈ C, GroupwiseDense G) ∧ ⋂₀ C = ∅ ∧ #C = κ}

/-- The sets missing `[n, f n]` for infinitely many `n` form a groupwise dense family. -/
theorem groupwiseDense_missing (f : ℕ → ℕ) :
    GroupwiseDense {X | X.Infinite ∧ ∀ k, ∃ n ≥ k, Disjoint X (Icc n (f n))} := by
  refine ⟨fun _ h ↦ h.1, fun A hA B hB hBA ↦ ⟨hB, fun k ↦ ?_⟩, fun e he ↦ ?_⟩
  · obtain ⟨m, hm⟩ := hBA.bddAbove
    obtain ⟨n, hn, hd⟩ := hA.2 (max k (m + 1))
    refine ⟨n, (le_max_left _ _).trans hn, disjoint_left.mpr fun x hx hI ↦ ?_⟩
    by_cases hxA : x ∈ A
    · exact disjoint_left.mp hd hxA hI
    · have := hm ⟨hx, hxA⟩
      have := (le_max_right k (m + 1)).trans hn
      have := hI.1
      lia
  · -- Choose the intervals sparsely: `s (k + 1)` starts beyond `f (e (s k + 1))`.
    let g (i : ℕ) : ℕ := max (i + 1) (f (e (i + 1)) + 1)
    let s (k : ℕ) : ℕ := g^[k] 0
    have hs (k : ℕ) : s (k + 1) = g (s k) := Function.iterate_succ_apply' g k 0
    have hmono : StrictMono s := strictMono_nat_of_lt_succ fun k ↦ by
      rw [hs]; exact (Nat.lt_succ_self _).trans_le (le_max_left _ _)
    refine ⟨range s, infinite_range_of_injective hmono.injective, ?_, fun k ↦ ?_⟩
    · refine infinite_of_forall_exists_gt fun k ↦ ⟨e (s (k + 1)), ?_, ?_⟩
      · exact mem_iUnion₂.mpr ⟨s (k + 1), ⟨k + 1, rfl⟩, le_rfl, he (Nat.lt_succ_self _)⟩
      · exact (Nat.lt_succ_self k).trans_le (hmono.le_apply.trans he.le_apply)
    · refine ⟨e (s k + 1), ?_, disjoint_left.mpr fun x hx hI ↦ ?_⟩
      · exact (hmono.le_apply.trans (Nat.le_succ _)).trans he.le_apply
      · obtain ⟨_, ⟨j, rfl⟩, hj⟩ := mem_iUnion₂.mp hx
        have hkj : s k < s j := by
          have := he.lt_iff_lt.mp (hI.1.trans_lt hj.2)
          lia
        have h1 : s (k + 1) ≤ s j := hmono.monotone (hmono.lt_iff_lt.mp hkj)
        rw [hs] at h1
        have h2 : f (e (s k + 1)) + 1 ≤ s j := (le_max_right _ _).trans h1
        have h3 : s j ≤ e (s j) := he.le_apply
        have := hj.1
        have := hI.2
        lia

/-- For a dominating family of functions `f`, the families of sets missing `[n, f n]` infinitely
often have no common member. -/
theorem sInter_missing_eq_empty {D : Set (ℕ → ℕ)} (hD : IsDominating D) :
    ⋂₀ ((fun f : ℕ → ℕ ↦ {X : Set ℕ | X.Infinite ∧ ∀ k, ∃ n ≥ k, Disjoint X (Icc n (f n))}) ''
      D) = ∅ := by
  refine eq_empty_of_forall_notMem fun X hX ↦ ?_
  obtain ⟨f₀, hf₀, -⟩ := hD 0
  have hinf : X.Infinite := (hX _ ⟨f₀, hf₀, rfl⟩).1
  choose g hgX hg using fun n ↦ hinf.exists_gt n
  obtain ⟨f, hf, hgf⟩ := hD g
  obtain ⟨k, hk⟩ := eventually_atTop.mp hgf
  obtain ⟨n, hn, hd⟩ := (hX _ ⟨f, hf, rfl⟩).2 k
  exact disjoint_left.mp hd (hgX n) ⟨(hg n).le, hk n hn⟩

/-- The minimum defining `𝔤` is attained. -/
theorem exists_groupwiseDensityNumber :
    ∃ C : Set (Set (Set ℕ)),
      (∀ G ∈ C, GroupwiseDense G) ∧ ⋂₀ C = ∅ ∧ #C = groupwiseDensityNumber := by
  change groupwiseDensityNumber ∈
    {κ | ∃ C : Set (Set (Set ℕ)), (∀ G ∈ C, GroupwiseDense G) ∧ ⋂₀ C = ∅ ∧ #C = κ}
  refine csInf_mem ⟨_, _, ?_, sInter_missing_eq_empty isDominating_univ, rfl⟩
  rintro _ ⟨f, -, rfl⟩
  exact groupwiseDense_missing f

/-- Fewer than `𝔤` groupwise dense families have a common member. -/
theorem nonempty_sInter_of_lt_groupwiseDensityNumber {C : Set (Set (Set ℕ))}
    (hC : ∀ G ∈ C, GroupwiseDense G) (h : #C < groupwiseDensityNumber) : (⋂₀ C).Nonempty := by
  by_contra hn
  exact h.not_ge (csInf_le' ⟨C, hC, not_nonempty_iff_eq_empty.mp hn, rfl⟩)

/-- The groupwise density number is at most the dominating number. -/
theorem groupwiseDensityNumber_le_dominatingNumber :
    groupwiseDensityNumber ≤ dominatingNumber := by
  obtain ⟨D, hD, hc⟩ := exists_dominating_cardinal_eq
  rw [← hc]
  refine le_trans (csInf_le' ⟨_, ?_, sInter_missing_eq_empty hD, rfl⟩) mk_image_le
  rintro _ ⟨f, -, rfl⟩
  exact groupwiseDense_missing f

end CardinalCharacteristics

namespace SelectionPrinciples

open CardinalCharacteristics

/-- The reaping assumption holds if and only if the reaping number is `ℵ₁`. -/
theorem millerReaping_iff : MillerReaping ↔ reapingNumber = ℵ₁ := by
  classical
  constructor
  · rintro ⟨B, hB, hinf, h⟩
    refine le_antisymm (le_trans (reapingNumber_le_of_witness ⟨hinf, ?_⟩) hB)
      aleph_one_le_reapingNumber
    rintro ⟨x, -, hx⟩
    obtain ⟨b, hb, hbx | hbx⟩ := h x
    · exact (hx b hb).2 (by rw [sdiff_eq_empty.mpr hbx]; exact finite_empty)
    · exact (hx b hb).1 (by rw [hbx.inter_eq]; exact finite_empty)
  · intro hr
    obtain ⟨R, ⟨hinf, hR⟩, hc⟩ := reapingNumber_exists_witness
    refine ⟨range fun p : R × Finset ℕ ↦ p.1.val \ p.2, ?_, ?_, fun x ↦ ?_⟩
    · refine mk_range_le.trans ?_
      rw [mk_prod, lift_id, lift_id, hc, hr, mk_finset_of_infinite, mk_nat]
      exact (mul_le_max_of_aleph0_le_left aleph0_lt_aleph_one.le).trans
        (max_le le_rfl aleph0_lt_aleph_one.le)
    · rintro _ ⟨⟨y, F⟩, rfl⟩
      exact (hinf y y.property).sdiff F.finite_toSet
    · have key {y : Set ℕ} (hy : y ∈ R) (hs : ¬((y ∩ x).Infinite ∧ (y \ x).Infinite)) :
          ∃ b ∈ range (fun p : R × Finset ℕ ↦ p.1.val \ (p.2 : Set ℕ)), b ⊆ x ∨ Disjoint b x := by
        rw [not_and_or, not_infinite, not_infinite] at hs
        rcases hs with hs | hs
        · refine ⟨_, ⟨(⟨y, hy⟩, hs.toFinset), rfl⟩, Or.inr (disjoint_left.mpr ?_)⟩
          exact fun n hn hx ↦ hn.2 (hs.mem_toFinset.mpr ⟨hn.1, hx⟩)
        · refine ⟨_, ⟨(⟨y, hy⟩, hs.toFinset), rfl⟩, Or.inl fun n hn ↦ ?_⟩
          by_contra hx
          exact hn.2 (hs.mem_toFinset.mpr ⟨hn.1, hx⟩)
      rcases x.finite_or_infinite with hx | hx
      · obtain ⟨y, hy⟩ : R.Nonempty := by
          by_contra hn
          rw [not_nonempty_iff_eq_empty] at hn
          exact hR ⟨univ, infinite_univ, by simp [hn]⟩
        exact key hy fun h ↦ h.1 (hx.subset inter_subset_right)
      · push Not at hR
        obtain ⟨y, hy, hs⟩ := hR x hx
        exact key hy hs

/-- A set containing `[n, e (n + 1)]` for arbitrarily large `n` contains infinitely many of the
intervals `[e i, e (i + 1))`. -/
private theorem infinite_intervals {e : ℕ → ℕ} (he : StrictMono e) {a : Set ℕ}
    (ha : ∀ k, ∃ n ≥ k, Icc n (e (n + 1)) ⊆ a) :
    {i | Ico (e i) (e (i + 1)) ⊆ a}.Infinite := by
  classical
  refine infinite_of_forall_exists_gt fun m ↦ ?_
  obtain ⟨n, hn, hI⟩ := ha (e (m + 1))
  have hex : ∃ i, n ≤ e i := ⟨n, he.le_apply⟩
  refine ⟨Nat.find hex, fun x hx ↦ hI ⟨(Nat.find_spec hex).trans hx.1, ?_⟩, ?_⟩
  · refine hx.2.le.trans (he.monotone (Nat.succ_le_succ (Nat.find_min' hex he.le_apply)))
  · exact Nat.lt_of_succ_le (he.le_iff_le.mp (hn.trans (Nat.find_spec hex)))

/-- The grouping assumption holds if and only if any at most `ℵ₁` groupwise dense families have a
common member. -/
theorem millerGrouping_iff :
    MillerGrouping ↔ ∀ C : Set (Set (Set ℕ)), #C ≤ ℵ₁ → (∀ G ∈ C, GroupwiseDense G) →
      ∃ b : Set ℕ, b.Infinite ∧ ∀ G ∈ C, b ∈ G := by
  constructor
  · intro h C hC hG
    obtain ⟨b, hb, hbG⟩ := h C hC fun G hGC f ↦ by
      -- A partition with `f (e i) < e (i + 1)`.
      let g (i : ℕ) : ℕ := max (i + 1) (f i + 1)
      let e (k : ℕ) : ℕ := g^[k] 0
      have hs (k : ℕ) : e (k + 1) = g (e k) := Function.iterate_succ_apply' g k 0
      have he : StrictMono e := strictMono_nat_of_lt_succ fun k ↦ by
        rw [hs]; exact (Nat.lt_succ_self _).trans_le (le_max_left _ _)
      obtain ⟨I, hI, hmem⟩ := (hG G hGC).2.2 e he
      refine ⟨_, hmem, fun k ↦ ?_⟩
      obtain ⟨i, hi, hki⟩ := hI.exists_gt k
      refine ⟨e i, hki.le.trans he.le_apply, fun x hx ↦ mem_iUnion₂.mpr ⟨i, hi, hx.1, ?_⟩⟩
      rw [hs]
      exact (Nat.lt_succ_of_le hx.2).trans_le (le_max_right _ _)
    refine ⟨b, hb, fun G hGC ↦ ?_⟩
    obtain ⟨a, ha, k, hk⟩ := hbG G hGC
    refine (hG G hGC).2.1 a ha b hb ((finite_Iio k).subset fun n hn ↦ ?_)
    exact lt_of_not_ge fun hkn ↦ hn.2 (hk n hn.1 hkn)
  · intro h D hD hDf
    let Γ (d : Set (Set ℕ)) : Set (Set ℕ) := {b | b.Infinite ∧ ∃ a ∈ d, (b \ a).Finite}
    obtain ⟨b, hb, hbG⟩ := h (Γ '' D) (mk_image_le.trans hD) (by
      rintro _ ⟨d, hd, rfl⟩
      refine ⟨fun _ h ↦ h.1, ?_, fun e he ↦ ?_⟩
      · rintro A ⟨-, a, ha, hAa⟩ B hB hBA
        refine ⟨hB, a, ha, (hBA.union hAa).subset fun x hx ↦ ?_⟩
        by_cases hxA : x ∈ A
        · exact Or.inr ⟨hxA, hx.2⟩
        · exact Or.inl ⟨hx.1, hxA⟩
      · obtain ⟨a, ha, haI⟩ := hDf d hd fun n ↦ e (n + 1)
        have hI := infinite_intervals he haI
        refine ⟨_, hI, ?_, a, ha, ?_⟩
        · refine (hI.image he.injective.injOn).mono ?_
          rintro _ ⟨i, hi, rfl⟩
          exact mem_iUnion₂.mpr ⟨i, hi, le_rfl, he (Nat.lt_succ_self _)⟩
        · have hsub : (⋃ n ∈ {i | Ico (e i) (e (i + 1)) ⊆ a}, Ico (e n) (e (n + 1))) ⊆ a :=
            iUnion₂_subset fun i hi ↦ hi
          rw [sdiff_eq_empty.mpr hsub]
          exact finite_empty)
    refine ⟨b, hb, fun d hd ↦ ?_⟩
    obtain ⟨-, a, ha, hba⟩ := hbG _ ⟨d, hd, rfl⟩
    obtain ⟨k, hk⟩ := hba.bddAbove
    refine ⟨a, ha, k + 1, fun n hn hkn ↦ ?_⟩
    by_contra hna
    exact (hk ⟨hn, hna⟩).not_gt hkn

/-- The grouping assumption holds if and only if the groupwise density number exceeds `ℵ₁`. -/
theorem millerGrouping_iff_lt_groupwiseDensityNumber :
    MillerGrouping ↔ ℵ₁ < groupwiseDensityNumber := by
  rw [millerGrouping_iff]
  constructor
  · intro h
    by_contra! hle
    obtain ⟨C, hC, he, hc⟩ := exists_groupwiseDensityNumber
    obtain ⟨b, -, hb⟩ := h C (hc.trans_le hle) hC
    exact notMem_empty b (he ▸ mem_sInter.mpr hb)
  · intro h C hC hG
    rcases C.eq_empty_or_nonempty with rfl | ⟨G, hGC⟩
    · exact ⟨univ, infinite_univ, fun _ h ↦ h.elim⟩
    · obtain ⟨b, hb⟩ := nonempty_sInter_of_lt_groupwiseDensityNumber hG (hC.trans_lt h)
      exact ⟨b, (hG G hGC).1 b (hb G hGC), fun G hG ↦ hb G hG⟩

/-- The grouping assumption implies that the dominating number exceeds `ℵ₁`. -/
theorem MillerGrouping.lt_dominatingNumber (h : MillerGrouping) : ℵ₁ < dominatingNumber :=
  (millerGrouping_iff_lt_groupwiseDensityNumber.mp h).trans_le
    groupwiseDensityNumber_le_dominatingNumber

/-- The approximation assumption implies that the dominating number exceeds `ℵ₁`. -/
theorem MillerApproximation.lt_dominatingNumber (h : MillerApproximation) :
    ℵ₁ < dominatingNumber := by
  by_contra! hle
  obtain ⟨D, hD, hc⟩ := exists_dominating_cardinal_eq
  -- Adding constants gives a family of size at most `ℵ₁` which dominates everywhere.
  let E : Set (ℕ → ℕ) := range fun p : D × ℕ ↦ fun n ↦ p.1.val n + p.2
  have hE : #E ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, hc, mk_nat]
    exact (mul_le_max _ _).trans (max_le (max_le hle aleph0_lt_aleph_one.le)
      aleph0_lt_aleph_one.le)
  obtain ⟨d, hd⟩ := h (fun _ ↦ E) fun _ ↦ hE
  obtain ⟨a, ha⟩ := hd ∅
  obtain ⟨b, hb, hdb⟩ := hD d
  obtain ⟨N, hN⟩ := eventually_atTop.mp hdb
  obtain ⟨n, hn, -⟩ := ha _ ⟨(⟨b, hb⟩, (Finset.range N).sup d), rfl⟩
  dsimp only at hn
  rcases lt_or_ge n N with h' | h'
  · have := Finset.le_sup (f := d) (Finset.mem_range.mpr h')
    lia
  · have := hN n h'
    lia

end SelectionPrinciples

end TopologyByExample
