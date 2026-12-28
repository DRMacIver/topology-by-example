/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Principle
public import TopologyByExample.Forcing.EfimovTree.Stages
public import TopologyByExample.Theorems.SplittingCompacta.Limits

/-!
# Families of branches which differ below a countable ordinal

Consider an uncountable family of branches which differ below `δ`, but have only countably many
restrictions to each smaller ordinal. In a staged system all but countably many members have no
exceptional node of length at least `δ` above them, so that they are limits of the family in the
space. The proof is an induction on the stage of the exceptional nodes. If uncountably many of them
have one stage, or if their stages increase, then the family is replaced by an earlier one, for
which the induction hypothesis gives unbounded levels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

variable {S : System} {y : OmegaOne → Branch} {δ : OmegaOne}

/-- The restriction of the branch with number `u` to the ordinals at most `d`. -/
@[expose] def upTo (y : OmegaOne → Branch) (d : OmegaOne) (u : OmegaOne) : (Iio d → Bool) × Bool :=
  (fun b ↦ y u b, y u d)

theorem upTo_eq {d u v : OmegaOne} :
    upTo y d v = upTo y d u ↔ AgreeBelow (y u) (y v) d ∧ y u d = y v d := by
  refine Prod.ext_iff.trans (and_congr ⟨fun h b hb ↦ (congrFun h ⟨b, hb⟩).symm,
    fun h ↦ funext fun b ↦ (h b b.property).symm⟩ eq_comm)

theorem Thin.upTo {d : OmegaOne} (h : Thin y d) : (range (upTo y d)).Countable :=
  (h.prod (countable_univ (α := Bool))).mono (by
    rintro _ ⟨u, rfl⟩
    exact ⟨mem_range_self (f := fun u ↦ fun b : Iio d ↦ y u b) u, mem_univ _⟩)

theorem isDiff_of_upTo {x : Branch} {d u v : OmegaOne} (h : IsDiff x (y u) d)
    (he : upTo y d v = upTo y d u) : IsDiff x (y v) d :=
  have he := upTo_eq.mp he
  ⟨h.1.trans he.1, he.2 ▸ h.2⟩

theorem Thin.comp {a : OmegaOne} (h : Thin y a) (j : OmegaOne → OmegaOne) :
    Thin (y ∘ j) a :=
  h.mono (by rintro _ ⟨u, rfl⟩; exact ⟨j u, rfl⟩)

theorem Apart.comp {a : OmegaOne} (h : Apart y a) {j : OmegaOne → OmegaOne}
    (hj : Function.Injective j) : Apart (y ∘ j) a := fun _ _ huv ↦ h _ _ (hj.ne huv)

theorem thin_congr {a b : OmegaOne} {y' : OmegaOne → Branch} (hb : b ≤ a)
    (h : ∀ u, AgreeBelow (y u) (y' u) a) (hy : Thin y b) : Thin y' b := by
  have he : (fun u ↦ fun c : Iio b ↦ y u c) = fun u ↦ fun c : Iio b ↦ y' u c :=
    funext fun u ↦ funext fun c ↦ h u c (c.property.trans_le hb)
  unfold Thin at hy ⊢
  rwa [← he]

/-- In a thin family with different members all but countably many members are limits. -/
private theorem countable_not_isLimitAt (hy : ∀ b < δ, Thin y b) (hd : Apart y δ) :
    {u | ¬ S.IsLimitAt (range y) (y u) δ}.Countable := by
  have hne : ∃ b, b < δ := by
    by_contra! h
    obtain ⟨c, hc⟩ := exists_gt' δ
    exact hd δ c hc.ne fun b hb ↦ ((h b).not_gt hb).elim
  refine Countable.mono (s₂ := ⋃ d ∈ Iio δ, {u | {v | upTo y d v = upTo y d u}.Countable}) ?_
    ((countable_Iio δ).biUnion fun d hd ↦ countable_small _ (hy d hd).upTo)
  intro u hu
  by_contra hn
  refine hu fun t ht ↦ ?_
  obtain ⟨b₀, hb₀⟩ := hne
  obtain ⟨m, hm, hle⟩ : ∃ m < δ, ∀ b ∈ t, b ≤ m :=
    ⟨(insert b₀ t).max' (Finset.insert_nonempty _ _), (Finset.max'_lt_iff _ _).mpr fun b hb ↦
      (Finset.mem_insert.mp hb).elim (fun h ↦ h ▸ hb₀) (ht b),
      fun b hb ↦ Finset.le_max' _ b (Finset.mem_insert_of_mem hb)⟩
  obtain ⟨v, hv, hvu⟩ : ∃ v, upTo y m v = upTo y m u ∧ v ≠ u := by
    by_contra! h
    exact hn (mem_biUnion (mem_Iio.mpr hm) ((countable_singleton u).mono fun v hv ↦ h v hv))
  obtain ⟨h₁, h₂⟩ := upTo_eq.mp hv
  refine ⟨_, ⟨v, rfl⟩, hd u v hvu.symm, fun b hb ↦ ?_⟩
  refine (side_of_agree (h₁.mono (hle b hb))).trans ?_
  rcases (hle b hb).eq_or_lt with rfl | hlt
  · exact h₂.symm
  · exact (h₁ b hlt).symm

/-- If there are no exceptional nodes between `a` and `c`, limits at `a` are limits at `c`. -/
theorem isLimitAt_of_good {Y : Set Branch} {x : Branch} {a c : OmegaOne}
    (h : S.IsLimitAt Y x a) (hδ : ∀ z ∈ Y, ¬ AgreeBelow x z δ) (hδa : δ ≤ a)
    (hg : ∀ b, a ≤ b → b < c → S.GoodAt Y δ x b) (hac : a ≤ c) : S.IsLimitAt Y x c := by
  induction c using WellFoundedLT.induction with
  | ind c ih =>
    intro t ht
    have hex : ∃ z ∈ Y, ∀ b ∈ t, z ∈ nb S x b := by
      by_cases hta : ∀ b ∈ t, b < a
      · obtain ⟨z, hz, -, h⟩ := h t hta
        exact ⟨z, hz, h⟩
      push Not at hta
      obtain ⟨b, hb, hab⟩ := hta
      have hne : t.Nonempty := ⟨b, hb⟩
      have hm := hab.trans (t.le_max' b hb)
      have hmc := ht _ (t.max'_mem hne)
      exact (ih _ hmc (fun b h₁ h₂ ↦ hg b h₁ (h₂.trans hmc)) hm).step hδ (hg _ hm hmc)
        (hδa.trans hm) t fun b hb ↦ t.le_max' b hb
    obtain ⟨z, hz, h⟩ := hex
    exact ⟨z, hz, fun hz' ↦ hδ z hz (hz'.mono (hδa.trans hac)), h⟩

/-- A limit member of a family remains a limit of the other members up to `c`, if there are no
exceptional nodes before. -/
private theorem isLimitAt_others (hd : Apart y δ) {u c : OmegaOne} {x : Branch}
    (hx : AgreeBelow (y u) x δ) (h : S.IsLimitAt (range y) (y u) δ)
    (hg : ∀ b, δ ≤ b → b < c → S.GoodAt (range y) δ x b) (hc : δ ≤ c) :
    S.IsLimitAt {z ∈ range y | ¬ AgreeBelow x z δ} x c := by
  refine isLimitAt_of_good ((h.congr hx).sep ?_) (fun z hz ↦ hz.2) le_rfl
    (fun b h₁ h₂ ↦ (goodAt_sep b).mpr (hg b h₁ h₂)) hc
  rintro _ ⟨v, rfl⟩ _ ⟨w, rfl⟩ hv hw
  by_contra hne
  exact hd v w (fun h ↦ hne (h ▸ rfl)) (hv.symm.trans hw)

/-! ### The main lemma -/

section Main

variable {L : Type*} [LinearOrder L] {stage : OmegaOne → Branch → L}

/-- The indices of the members of the family with an exceptional node above them at which `P`
holds. -/
private def bad (S : System) (y : OmegaOne → Branch) (δ : OmegaOne)
    (P : OmegaOne → Branch → Prop) : Set OmegaOne :=
  {u | ∃ x a, δ ≤ a ∧ AgreeBelow (y u) x δ ∧ P a x ∧ ¬ S.GoodAt (range y) δ x a}

/-- For each family there are only countably many exceptional nodes of stage less than `e`. -/
private def Fine (S : System) (stage : OmegaOne → Branch → L) (δ : OmegaOne) (e : L) : Prop :=
  ∀ y : OmegaOne → Branch, (∀ b < δ, Thin y b) → Apart y δ →
    (bad S y δ fun a x ↦ stage a x < e).Countable

/-- If there are no exceptional nodes below a node, then the levels at the node are unbounded. -/
private theorem infinite_levels (hd : Apart y δ) {u a : OmegaOne} (ha : δ ≤ a)
    (hlim : S.IsLimitAt (range y) (y u) δ)
    (hg : ∀ b, δ ≤ b → b < a → S.GoodAt (range y) δ (y u) b) :
    (S.levels (range y) δ (y u) a).Infinite :=
  levels_sep (S := S) ▸
    (isLimitAt_others hd (.refl _ _) hlim hg ha).infinite_levels (fun _ hz ↦ hz.2) ha

private theorem countable_bad_of_fine (hS : IsStaged S stage) {P : OmegaOne → Branch → Prop}
    (hP : ∀ a x, P a x → Fine S stage δ (stage a x)) (hy : ∀ b < δ, Thin y b)
    (hd : Apart y δ) : (bad S y δ P).Countable := by
  have : Nonempty Branch := ⟨fun _ ↦ false⟩
  have : Nonempty OmegaOne := ⟨δ⟩
  by_contra hU
  have hw (u) (hu : u ∈ bad S y δ P) : ∃ x a, δ ≤ a ∧ AgreeBelow (y u) x δ ∧ P a x ∧
      ¬ S.GoodAt (range y) δ x a ∧ ∃ (v : Bool) (m : ℕ), ∀ n ∈ S.levels (range y) δ x a,
        S.real a x n = v → n < m := by
    obtain ⟨x, a, ha, hx, he, hg⟩ := hu
    refine ⟨x, a, ha, hx, he, hg, ?_⟩
    simp only [GoodAt, Splits, not_forall, not_infinite] at hg
    obtain ⟨-, v, hv⟩ := hg
    obtain ⟨n, hn⟩ := hv.bddAbove
    exact ⟨v, n + 1, fun k hk hkv ↦ Nat.lt_succ_of_le (hn ⟨hk, hkv⟩)⟩
  choose! x a ha hx he hg v m hp using hw
  obtain ⟨q, hq⟩ : ∃ q, ¬ {u ∈ bad S y δ P | (v u, m u) = q}.Countable := by
    by_contra! h
    refine hU (Countable.mono (fun u hu ↦ ?_) (countable_iUnion h))
    exact mem_iUnion.mpr ⟨(v u, m u), hu, rfl⟩
  -- The part of the family given by an uncountable set of indices.
  have part {U : Set OmegaOne} (hU : ¬ U.Countable)
      (hs : U ⊆ {u ∈ bad S y δ P | (v u, m u) = q}) : ∃ j : OmegaOne → OmegaOne,
      Function.Injective j ∧ (∀ u, j u ∈ U) ∧ (∀ u, δ ≤ (a ∘ j) u) ∧
        (∀ b < δ, Thin (x ∘ j) b) ∧ Apart (x ∘ j) δ ∧
        ∀ u w, ∀ d < δ, IsDiff ((x ∘ j) u) ((x ∘ j) w) d →
          q.2 ≤ S.level ((x ∘ j) u) ((a ∘ j) u) d →
          S.real ((a ∘ j) u) ((x ∘ j) u) (S.level ((x ∘ j) u) ((a ∘ j) u) d) ≠ q.1 := by
    obtain ⟨j, hj, hjU⟩ := exists_enumeration hU
    have hag (u) : AgreeBelow (y (j u)) (x (j u)) δ := hx _ (hs (hjU u)).1
    refine ⟨j, hj, hjU, fun u ↦ ha _ (hs (hjU u)).1,
      fun b hb ↦ thin_congr (y := y ∘ j) hb.le hag ((hy b hb).comp j), fun u w huw h ↦
        hd _ _ (hj.ne huw) ((hag u).trans (h.trans (hag w).symm)), fun u w d hdδ huw hn hv ↦ ?_⟩
    have hq' := (hs (hjU u)).2
    refine (hp _ (hs (hjU u)).1 _ ⟨_, ⟨j w, rfl⟩, d, hdδ, ?_, rfl⟩ ?_).not_ge ?_
    · exact (huw.symm.congr hdδ (hag w).symm).symm
    · exact hv.trans (congrArg Prod.fst hq').symm
    · exact (congrArg Prod.snd hq').trans_le hn
  let s (u : OmegaOne) : L := stage (a u) (x u)
  by_cases hone : ∃ e, ¬ {u ∈ {u ∈ bad S y δ P | (v u, m u) = q} | s u = e}.Countable
  · obtain ⟨e, he'⟩ := hone
    obtain ⟨j, hj, hjU, h₁, h₂, h₃, h₄⟩ := part he' (sep_subset _ _)
    have hf : Fine S stage δ e := (hjU δ).2 ▸ hP _ _ (he _ (hjU δ).1.1)
    obtain ⟨a', x', k, ha', he', hthin, hd', hk⟩ :=
      hS.reflect e δ q.2 q.1 _ _ h₁ (fun u ↦ (hjU u).2) h₂ h₃ h₄
    obtain ⟨u, hu⟩ : ∃ u, u ∉ (bad S x' δ fun a x ↦ stage a x < e) ∪
        {u | ¬ S.IsLimitAt (range x') (x' u) δ} := by
      by_contra! h
      exact not_countable (((hf x' hthin hd').union
        (countable_not_isLimitAt hthin hd')).mono fun u _ ↦ h u)
    rw [mem_union, not_or] at hu
    refine infinite_levels hd' (ha' u) (not_not.mp hu.2) (fun b h₁ h₂ ↦ ?_)
      ((finite_Iio k).subset ?_)
    · by_contra hb
      exact hu.1 ⟨x' u, b, h₁, .refl _ _, he' u ▸ hS.strict (x' u) h₂, hb⟩
    · rintro _ ⟨_, ⟨w, rfl⟩, d, hdδ, hdw, rfl⟩
      exact hk u w d hdδ hdw
  push Not at hone
  obtain ⟨j, hj, hjU, h₁, h₂, h₃, h₄⟩ := part hq subset_rfl
  have hle (w) : {u | s (j u) ≤ s (j w)}.Countable := by
    refine (countable_preimage hj ((hP _ _ (he _ (hjU w).1) y hy hd).union
      (hone (s (j w))))).mono fun u hu ↦ ?_
    rcases (show s (j u) ≤ s (j w) from hu).lt_or_eq with h | h
    · exact .inl ⟨_, _, ha _ (hjU u).1, hx _ (hjU u).1, h, hg _ (hjU u).1⟩
    · exact .inr ⟨hjU u, h⟩
  obtain ⟨a', x', e, ha', ⟨u₀, hu₀⟩, hlow, hgood, hthin, hd', hbad⟩ :=
    hS.climb δ q.2 q.1 _ _ h₁ hle h₂ h₃ h₄
  obtain ⟨u, hu⟩ : ∃ u, u ∉ ((bad S x' δ fun a x ↦ stage a x < e) ∪
      {u | ¬ S.IsLimitAt (range x') (x' u) δ}) ∪ {u | stage (a' u) (x' u) < e} := by
    by_contra! h
    refine not_countable ((((hP _ _ (he _ (hjU u₀).1) x' hthin hd').mono ?_).union
      (countable_not_isLimitAt hthin hd')).union hlow |>.mono fun u _ ↦ h u)
    rintro u ⟨x, a, ha, hx, hlt, hg⟩
    exact ⟨x, a, ha, hx, hlt.trans_le hu₀, hg⟩
  rw [mem_union, not_or, mem_union, not_or] at hu
  have hinf := infinite_levels hd' (ha' u) (not_not.mp hu.1.2) fun b h₁ h₂ ↦ by
    by_cases hb : stage b (x' u) < e
    · by_contra hg
      exact hu.1.1 ⟨x' u, b, h₁, .refl _ _, hb, hg⟩
    · exact hgood b h₁ _ (not_lt.mp hb)
  obtain ⟨_, ⟨⟨_, ⟨w, rfl⟩, d, hdδ, hdw, rfl⟩, hv⟩, hn⟩ :=
    (hgood _ (ha' u) _ (not_lt.mp hu.2) hinf q.1).exists_gt q.2
  exact hbad u w d hdδ hdw hn.le hv

variable [WellFoundedLT L]

private theorem fine (hS : IsStaged S stage) (e : L) : Fine S stage δ e := by
  induction e using WellFoundedLT.induction with
  | ind e ih => exact fun y hy hd ↦ countable_bad_of_fine hS (fun a x h ↦ ih _ h) hy hd

/-- Above all but countably many members of the family there are no exceptional nodes. -/
private theorem countable_not_good (hS : IsStaged S stage) (hy : ∀ b < δ, Thin y b)
    (hd : Apart y δ) : (bad S y δ fun _ _ ↦ True).Countable :=
  countable_bad_of_fine hS (fun _ _ _ ↦ fine hS _) hy hd

/-- The side of a branch depends only on the place where it leaves. -/
theorem side_congr_of_isDiff {x z z' : Branch} {d b : OmegaOne} (h : IsDiff x z d)
    (h' : IsDiff x z' d) : S.side x b z = S.side x b z' := by
  rcases lt_or_ge d b with hb | hb
  · rw [side_of_isDiff h hb, side_of_isDiff h' hb]
  · rw [side_of_agree (h.1.mono hb), side_of_agree (h'.1.mono hb)]
    rcases hb.eq_or_lt with rfl | hb
    · have h₁ := h.2
      have h₂ := h'.2
      revert h₁ h₂
      cases x b <;> cases z b <;> cases z' b <;> simp
    · exact (h.1 b hb).symm.trans (h'.1 b hb)

/-- All neighbourhoods of all but countably many members of the family contain all branches which
leave the member at some place below `δ` in the direction of another member. -/
theorem exists_isDiff_hood (hS : IsStaged S stage) (hy : ∀ b < δ, Thin y b)
    (hd : Apart y δ) : ∃ N : Set OmegaOne, N.Countable ∧ ∀ u ∉ N, ∀ F : Finset OmegaOne,
      ∃ v, ∃ d < δ, IsDiff (y u) (y v) d ∧
        ∀ z : Branch, IsDiff (y u) z d → z ∈ hood S (y u) F := by
  refine ⟨_, (countable_not_good hS hy hd).union (countable_not_isLimitAt (S := S) hy hd),
    fun u hu F ↦ ?_⟩
  rw [mem_union, not_or] at hu
  obtain ⟨c, hc⟩ := exists_forall_lt (F.countable_toSet.insert δ)
  have hlim := isLimitAt_others hd (.refl _ _) (not_not.mp hu.2) (c := c) (fun b h₁ _ ↦ by
    by_contra hg
    exact hu.1 ⟨y u, b, h₁, .refl _ _, trivial, hg⟩) (hc δ (mem_insert _ _)).le
  obtain ⟨_, ⟨⟨v, rfl⟩, hv⟩, -, hF⟩ := hlim F fun b hb ↦ hc b (mem_insert_of_mem _ hb)
  obtain ⟨d, hdδ, hdv⟩ := not_agreeBelow_iff.mp hv
  exact ⟨v, d, hdδ, hdv, fun z hz b hb ↦ (side_congr_of_isDiff hz hdv).trans (hF b hb)⟩

/-- A family which is not thin has an uncountable part whose members first differ at one limit. -/
theorem exists_apart {a : OmegaOne} (h : ¬ Thin y a) :
    ∃ δ, (∀ b < δ, Thin y b) ∧ ∃ j : OmegaOne → OmegaOne, Function.Injective j ∧
      Apart (y ∘ j) δ := by
  have hw := wellFounded_lt (α := OmegaOne)
  let δ := hw.min {b | ¬ Thin y b} ⟨a, h⟩
  have hδ : ¬ Thin y δ := hw.min_mem {b | ¬ Thin y b} ⟨a, h⟩
  refine ⟨δ, fun b hb ↦ not_not.mp fun hn ↦ hw.not_lt_min {b | ¬ Thin y b} hn hb, ?_⟩
  let φ : OmegaOne → Iio δ → Bool := fun u b ↦ y u b
  let U : Set OmegaOne := range fun r : range φ ↦ r.property.choose
  have hU : ¬ U.Countable := fun hU ↦ hδ ((hU.image φ).mono (by
    rintro r hr
    exact ⟨_, ⟨⟨r, hr⟩, rfl⟩, hr.choose_spec⟩))
  obtain ⟨j, hj, hjU⟩ := exists_enumeration hU
  refine ⟨j, hj, fun u v huv hagree ↦ huv (hj ?_)⟩
  obtain ⟨r, hr⟩ := hjU u
  obtain ⟨s, hs⟩ := hjU v
  have he : φ (j u) = φ (j v) := funext fun b ↦ hagree b b.property
  have hrs : r = s := Subtype.ext (by
    rw [← r.property.choose_spec, ← s.property.choose_spec]
    exact (congrArg φ hr).trans (he.trans (congrArg φ hs).symm))
  rw [← hr, ← hs, hrs]

end Main

end TopologyByExample.EfimovTree
