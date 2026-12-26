/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanPresentations
public import TopologyByExample.OpenProblems.Resolved.KurepaGuessing

/-!
# A presentation of the ordinal fan of large cofinality

If every set is constructible, then there are `2 ^ ℵ₁` functions from `ω₁` to the natural numbers
such that the value at `a` determines all earlier values: the value records the last element `δ` of
a club up to `a` and the initial parts below `δ` of a set and its club. Hence the restrictions of
these functions to each countable ordinal form a countable family, and recursion gives a
presentation of the ordinal fan which dominates all of them. No threshold lies above infinitely many
of the functions, so the threshold cofinality is `2 ^ ℵ₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Order Cardinal
open TopologyByExample.Cardinals.Standard TopologyByExample.Cardinals.Standard.OrdinalFanOrder

namespace TopologyByExample.OpenProblems.Resolved.FanCofinalities

open OmegaOne

/-- A nonempty bounded part of a club has a greatest element. -/
theorem exists_last {C : Set OmegaOne} (hC : IsClub C) {a b : OmegaOne} (hb : b ∈ C)
    (hab : b ≤ a) : ∃ c ∈ C, c ≤ a ∧ ∀ d ∈ C, d ≤ a → d ≤ c := by
  obtain ⟨c, hc, hmin⟩ := wellFounded_lt.has_min {u | ∀ d ∈ C, d ≤ a → d ≤ u}
    ⟨a, fun _ _ h ↦ h⟩
  have hca : c ≤ a := not_lt.mp (hmin a fun _ _ h ↦ h)
  refine ⟨c, hC.dirSupClosed (d := {d | d ∈ C ∧ d ≤ a}) (fun _ h ↦ h.1) ⟨b, hb, hab⟩
    (fun x hx y hy ↦ (le_total x y).elim (fun h ↦ ⟨y, hy, h, le_rfl⟩)
      fun h ↦ ⟨x, hx, le_rfl, h⟩) ⟨fun d hd ↦ hc d hd.1 hd.2, fun u hu ↦
      not_lt.mp (hmin u fun d hd h ↦ hu ⟨hd, h⟩)⟩, hca, hc⟩

/-- There is a function to the natural numbers for each subset of `ω₁`, different for different
subsets, such that each value determines all earlier values. -/
theorem exists_tree_functions (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    ∃ G : Set OmegaOne → OmegaOne → ℕ, (∀ D E μ, G D μ = G E μ → ∀ a ≤ μ, G D a = G E a) ∧
      ∀ D E, D ≠ E → ∃ a, G D a ≠ G E a := by
  classical
  obtain ⟨A, hA, hAC⟩ := KurepaPairs.exists_pairs hL
  choose C hC hCA using hAC
  let Last (D : Set OmegaOne) (a c : OmegaOne) : Prop := c ∈ C D ∧ c ≤ a ∧ ∀ d ∈ C D, d ≤ a → d ≤ c
  have hlast {D : Set OmegaOne} {a b : OmegaOne} (hb : b ∈ C D) (hab : b ≤ a) :
      ∃ c, Last D a c := by
    obtain ⟨c, h1, h2⟩ := exists_last (hC D) hb hab
    exact ⟨c, h1, h2⟩
  let b (D : Set OmegaOne) (a : OmegaOne) : Option (OmegaOne × Set OmegaOne × Set OmegaOne) :=
    if h : ∃ c, Last D a c then some (h.choose, D ∩ Iio h.choose, C D ∩ Iio h.choose) else none
  have hb1 {D : Set OmegaOne} {a c : OmegaOne} (h : Last D a c) :
      b D a = some (c, D ∩ Iio c, C D ∩ Iio c) := by
    have h' : ∃ c, Last D a c := ⟨c, h⟩
    have he : h'.choose = c := (h.2.2 _ h'.choose_spec.1 h'.choose_spec.2.1).antisymm
      (h'.choose_spec.2.2 _ h.1 h.2.1)
    simp only [b, dite_eq_left h', he]
  have hb2 {D : Set OmegaOne} {a : OmegaOne} (h : ¬∃ c, Last D a c) : b D a = none :=
    dite_eq_right h
  have hcount (a : OmegaOne) : (range fun D ↦ b D a).Countable := by
    have h1 : (⋃ c ∈ Iic a, (fun q ↦ some (c, q)) '' A c).Countable :=
      (countable_Iic a).biUnion fun c _ ↦ (hA c).image _
    refine (h1.insert none).mono ?_
    rintro _ ⟨D, rfl⟩
    by_cases h : ∃ c, Last D a c
    · obtain ⟨c, h⟩ := h
      refine .inr (mem_biUnion h.2.1 ⟨_, hCA D c h.1, ?_⟩)
      exact (hb1 h).symm
    · exact .inl (hb2 h)
  have htree {D E : Set OmegaOne} {μ : OmegaOne} (h : b D μ = b E μ) {a : OmegaOne} (ha : a ≤ μ) :
      b D a = b E a := by
    by_cases hD : ∃ c, Last D μ c
    · obtain ⟨c, hD⟩ := hD
      rw [hb1 hD] at h
      by_cases hE : ∃ c, Last E μ c
      swap
      · rw [hb2 hE] at h
        cases h
      obtain ⟨c', hE⟩ := hE
      rw [hb1 hE] at h
      obtain ⟨rfl, h⟩ := Prod.ext_iff.mp (Option.some.inj h)
      obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
      dsimp only at h1 h2
      rcases le_or_gt c a with hca | hac
      · rw [hb1 (c := c) ⟨hD.1, hca, fun d hd hda ↦ hD.2.2 d hd (hda.trans ha)⟩,
          hb1 (c := c) ⟨hE.1, hca, fun d hd hda ↦ hE.2.2 d hd (hda.trans ha)⟩, h1, h2]
      have hiff (d : OmegaOne) (hd : d ≤ a) : d ∈ C D ↔ d ∈ C E := by
        have h3 := Set.ext_iff.mp h2 d
        have hdc : d ∈ Iio c := hd.trans_lt hac
        exact ⟨fun h ↦ (h3.mp ⟨h, hdc⟩).1, fun h ↦ (h3.mpr ⟨h, hdc⟩).1⟩
      have hl (d : OmegaOne) : Last D a d ↔ Last E a d :=
        ⟨fun h ↦ ⟨(hiff d h.2.1).mp h.1, h.2.1, fun x hx hxa ↦ h.2.2 x ((hiff x hxa).mpr hx) hxa⟩,
          fun h ↦ ⟨(hiff d h.2.1).mpr h.1, h.2.1, fun x hx hxa ↦ h.2.2 x ((hiff x hxa).mp hx) hxa⟩⟩
      by_cases h4 : ∃ d, Last D a d
      · obtain ⟨d, h4⟩ := h4
        have hdc : Iio d ⊆ Iio c := Iio_subset_Iio (h4.2.1.trans hac.le)
        have hr {X Y : Set OmegaOne} (h : X ∩ Iio c = Y ∩ Iio c) : X ∩ Iio d = Y ∩ Iio d := by
          rw [← inter_eq_right.mpr hdc, ← inter_assoc, ← inter_assoc, h]
        rw [hb1 h4, hb1 ((hl d).mp h4), hr h1, hr h2]
      · rw [hb2 h4, hb2 fun ⟨d, h⟩ ↦ h4 ⟨d, (hl d).mpr h⟩]
    · by_cases hE : ∃ c, Last E μ c
      · obtain ⟨c, hE⟩ := hE
        rw [hb2 hD, hb1 hE] at h
        cases h
      · rw [hb2 fun ⟨c, h⟩ ↦ hD (hlast h.1 (h.2.1.trans ha)),
          hb2 fun ⟨c, h⟩ ↦ hE (hlast h.1 (h.2.1.trans ha))]
  have hdiff {D E : Set OmegaOne} (h : ∀ a, b D a = b E a) : D = E := by
    ext x
    obtain ⟨y, hy, hxy⟩ := (hC D).isCofinal (succ x)
    obtain ⟨c, hc⟩ := hlast hy le_rfl
    obtain rfl : c = y := hc.2.1.antisymm (hc.2.2 _ hy le_rfl)
    have h1 := h c
    rw [hb1 hc] at h1
    by_cases hE : ∃ d, Last E c d
    swap
    · rw [hb2 hE] at h1
      cases h1
    obtain ⟨d, hE⟩ := hE
    rw [hb1 hE] at h1
    obtain ⟨rfl, h1⟩ := Prod.ext_iff.mp (Option.some.inj h1)
    have h2 := Set.ext_iff.mp (Prod.ext_iff.mp h1).1 x
    have hxc : x ∈ Iio c := (lt_succ x).trans_le hxy
    exact ⟨fun h ↦ (h2.mp ⟨h, hxc⟩).1, fun h ↦ (h2.mpr ⟨h, hxc⟩).1⟩
  have hinj (a : OmegaOne) : ∃ k : Option (OmegaOne × Set OmegaOne × Set OmegaOne) → ℕ,
      InjOn k (range fun D ↦ b D a) := countable_iff_exists_injOn.mp (hcount a)
  choose k hk using hinj
  have hG (D E : Set OmegaOne) (a : OmegaOne) : k a (b D a) = k a (b E a) ↔ b D a = b E a :=
    (hk a).eq_iff (mem_range_self D) (mem_range_self E)
  refine ⟨fun D a ↦ k a (b D a), fun D E μ h a ha ↦ ?_, fun D E hne ↦ ?_⟩
  · exact (hG D E a).mpr (htree ((hG D E μ).mp h) ha)
  · by_contra! h
    exact hne (hdiff fun a ↦ (hG D E a).mp (h a))

/-- The recursion step: one enumeration takes care of all the functions. -/
theorem exists_dominating_enumeration {G : Set OmegaOne → OmegaOne → ℕ}
    (hG : ∀ D E μ, G D μ = G E μ → ∀ a ≤ μ, G D a = G E a) {μ : OmegaOne} (hμ : ⊥ < μ)
    (F : OmegaOne → OmegaOne → ℕ) : ∃ e : ℕ → OmegaOne, range e = Iio μ ∧
      ((∀ D, ∀ ν < μ, {a | a < ν ∧ F ν a < G D a}.Finite) →
        ∀ D, {a | a < μ ∧ step e F a < G D a}.Finite) := by
  classical
  obtain ⟨v, hv⟩ := (countable_Iio μ).exists_eq_range ⟨⊥, hμ⟩
  have hvμ (n : ℕ) : v n < μ := by
    have : v n ∈ Iio μ := hv ▸ mem_range_self n
    exact this
  let m (n : ℕ) : OmegaOne := (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one v
  have hm : Monotone m := fun i j hij ↦ Finset.sup'_mono _
    (Finset.range_mono (Nat.add_le_add_right hij 1)) _
  have hmμ (n : ℕ) : m n < μ := (Finset.sup'_lt_iff _).mpr fun i _ ↦ hvμ i
  have hcof (a : OmegaOne) (ha : a < μ) : ∃ k, a ≤ m k := by
    obtain ⟨n, rfl⟩ : a ∈ range v := hv ▸ ha
    exact ⟨n, Finset.le_sup' v (Finset.self_mem_range_succ n)⟩
  by_cases hF : ∀ D, ∀ ν < μ, {a | a < ν ∧ F ν a < G D a}.Finite
  swap
  · obtain ⟨e, he, -⟩ := exists_enumeration hμ hm hmμ hcof (J := fun k ↦ 2 * k) rfl
      fun k ↦ by omega
    exact ⟨e, he, fun h ↦ (hF h).elim⟩
  -- representatives of the countably many restrictions
  let r (i : ℕ) : Set OmegaOne := if h : ∃ D, G D μ = i then h.choose else ∅
  have hr (D : Set OmegaOne) {a : OmegaOne} (ha : a ≤ μ) : G (r (G D μ)) a = G D a := by
    have h : ∃ E, G E μ = G D μ := ⟨D, rfl⟩
    refine hG _ _ μ ?_ a ha
    simp only [r, dite_eq_left h]
    exact h.choose_spec
  have hbound (k : ℕ) : ∃ B, ∀ i ≤ k, ∀ a, (a = m k ∨ a < m k ∧ F (m k) a < G (r i) a) →
      G (r i) a ≤ B := by
    have hfin : (⋃ i ∈ Iic k, G (r i) '' ({m k} ∪ {a | a < m k ∧ F (m k) a < G (r i) a})).Finite :=
      (finite_Iic k).biUnion fun i _ ↦ ((finite_singleton _).union (hF _ _ (hmμ k))).image _
    obtain ⟨B, hB⟩ := hfin.bddAbove
    exact ⟨B, fun i hi a ha ↦ hB (mem_biUnion (mem_Iic.mpr hi) ⟨a, ha, rfl⟩)⟩
  choose B hB using hbound
  let J (k : ℕ) : ℕ := k.rec 0 fun k j ↦ j + 2 + B (k + 1)
  have hJ (k : ℕ) : J (k + 1) = J k + 2 + B (k + 1) := rfl
  obtain ⟨e, he, hstep⟩ := exists_enumeration hμ hm hmμ hcof (J := J) rfl
    fun k ↦ by rw [hJ]; omega
  refine ⟨e, he, fun _ D ↦ ?_⟩
  refine ((finite_Iic (G D μ)).biUnion (t := fun k ↦ {m k} ∪ {a | a < m k ∧ F (m k) a < G D a})
    fun k _ ↦ (finite_singleton _).union (hF D _ (hmμ k))).subset ?_
  rintro a ⟨ha, hlt⟩
  have hex := hcof a ha
  have hk := Nat.find_spec hex
  have hmin (i : ℕ) (hi : i < Nat.find hex) : m i < a := not_le.mp (Nat.find_min hex hi)
  generalize Nat.find hex = k at hk hmin
  rw [hstep a k hk hmin, max_lt_iff] at hlt
  have hcase : a = m k ∨ a < m k ∧ F (m k) a < G D a := hk.eq_or_lt.imp id fun h ↦ ⟨h, hlt.2⟩
  refine mem_biUnion (x := k) (mem_Iic.mpr (not_lt.mp fun hki ↦ ?_)) hcase
  have h1 := hB k (G D μ) hki.le a (by rwa [hr D ha.le])
  rw [hr D ha.le] at h1
  rcases k with - | k
  · omega
  · have := hJ k
    omega

/-- A presentation whose threshold cofinality is `2 ^ ℵ₁`. -/
theorem admits_large (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    AdmitsOrdinalFanCof (2 ^ (ℵ₁ : Cardinal.{0})) := by
  classical
  obtain ⟨G, hG, hne⟩ := exists_tree_functions hL
  obtain ⟨e, f, h, hQ, hf⟩ := exists_presentation _ fun μ hμ F ↦
    exists_dominating_enumeration hG hμ F
  have hfin (μ : OmegaOne) : ∀ D, {a | a < μ ∧ f μ a < G D a}.Finite := by
    induction μ using WellFoundedLT.induction with
    | ind μ ih =>
    intro D
    rcases (bot_le (a := μ)).eq_or_lt with rfl | hμ
    · exact finite_empty.subset fun a ha ↦ (not_lt_bot ha.1).elim
    refine (hQ μ hμ (fun D ν hν ↦ (ih ν hν D).subset fun a ha ↦ ?_) D).subset fun a ha ↦ ?_
    · refine ⟨ha.1, ?_⟩
      have h1 := ha.2
      rwa [cut, ite_eq_left hν] at h1
    · exact ⟨ha.1, (hf μ a ha.1).symm.trans_lt ha.2⟩
  let g (D : Set OmegaOne) : PosetFor f := ⟨fun j ↦ G D j.val, fun μ ↦
    (hfin μ D).preimage Subtype.val_injective.injOn⟩
  -- no threshold is above infinitely many of the functions
  have hdom (t : PosetFor f) : {D | g D ≤ t}.Finite := by
    by_contra hinf
    let s := Set.Infinite.natEmbedding _ hinf
    have hs (i j : ℕ) (hij : i ≠ j) : ∃ a, G (s i).val a ≠ G (s j).val a :=
      hne _ _ fun he ↦ hij (s.injective (Subtype.ext he))
    choose! x hx using hs
    obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range fun p : ℕ × ℕ ↦ x p.1 p.2)
    obtain ⟨j, hj⟩ := exists_column b
    have hinj : Function.Injective fun i ↦ G (s i).val j.val := fun i i' he ↦ by
      by_contra hii
      exact hx i i' hii (hG _ _ _ he _ ((hb ⟨(i, i'), rfl⟩).trans hj.le))
    refine not_injOn_infinite_finite_image (s := univ) infinite_univ
      ((finite_Iic (t.val j)).subset ?_) hinj.injOn
    rintro _ ⟨i, -, rfl⟩
    exact (s i).property j
  refine ⟨e, f, h, le_antisymm ?_ ?_⟩
  · refine (Order.cof_le_cardinalMk _).trans ((mk_subtype_le _).trans ?_)
    rw [← power_def, mk_nat, mk_column, power_eq_two_power aleph0_lt_aleph_one.le
      (natCast_lt_aleph0 (n := 2)).le aleph0_lt_aleph_one.le]
  · rw [Order.le_cof_iff]
    intro S hS
    have h1 : #(Set OmegaOne) ≤ max #S ℵ₀ := by
      choose c hcS hc using fun D ↦ hS (g D)
      refine (mk_le_of_injective (β := Σ t : S, {D | g D ≤ t.val})
        (f := fun D ↦ ⟨⟨c D, hcS D⟩, D, hc D⟩) fun D E he ↦ ?_).trans ?_
      · exact congrArg (fun q : Σ t : S, {D | g D ≤ t.val} ↦ q.2.val) he
      · rw [mk_sigma]
        refine (sum_le_sum _ (fun _ : S ↦ ℵ₀) fun t ↦ (hdom t.val).lt_aleph0.le).trans ?_
        rw [sum_const, lift_id, lift_id]
        exact mul_le_max_of_aleph0_le_right le_rfl
    have h2 : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1).ToType = _
      rw [mk_toType, Ordinal.card_omega]
    rw [mk_set, h2] at h1
    rcases le_max_iff.mp h1 with h1 | h1
    · exact h1
    · exact (h1.not_gt (aleph0_lt_aleph_one.trans (cantor _))).elim

end TopologyByExample.OpenProblems.Resolved.FanCofinalities
