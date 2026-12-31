/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Limits
public import TopologyByExample.Theorems.SplittingCompacta.Supports

/-!
# Splitting at many nodes with one real

Suppose we have only `ℵ₁` splitting reals with supports. We can use the same real at many
nodes provided that homogeneous families of first differences off its support admit a countable
coloring bounding the levels within each color. Indeed, the nodes at which a real fails to split
a countable family have homogeneous first differences after fixing an eventual value and a
threshold. Hereditary separability of the earlier projections makes each color countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.SplittingCompacta

open OrdinalCombinatorics

namespace System

variable {S : System} {Y : Set Branch} {x z : Branch} {a δ d : OmegaOne}

/-- Every level at which another limit differs from a node occurs among the levels of
the approximating family at that node. -/
theorem level_mem_levels_of_infinite (hz : (S.levels Y δ z a).Infinite)
    (h : IsDiff x z d) (hd : d < a) : S.level x a d ∈ S.levels Y δ x a := by
  classical
  have hseq (n : ℕ) :
      ∃ y ∈ Y, ∃ e < δ, IsDiff z y e ∧ n < S.level z a e := by
    obtain ⟨_, ⟨y, hy, e, he, hzy, rfl⟩, hn⟩ := hz.exists_gt n
    exact ⟨y, hy, e, he, hzy, hn⟩
  choose y hy e he hzy hl using hseq
  let F : Filter S.Space := map y atTop
  have hF (b : OmegaOne) (hb : b < a) : nb S z b ∈ F :=
    (eventually_gt_atTop (S.index a b)).mono fun n hn ↦
      side_eq_of_index_lt (hzy n) hb (hn.trans (hl n))
  have hall : ∀ᶠ w in F, ∀ b ∈ {b | b < a ∧ S.index a b ≤ S.level x a d},
      S.side x b w = S.side x b z :=
    (eventually_all_finite (finite_index_le S a _)).mpr fun _ hb ↦
      eventually_side_of_nb (fun c hc ↦ hF c (hc.trans_lt hb.1)) x
  obtain ⟨n, hw, hn⟩ := ((eventually_map.mp hall).and
    (eventually_gt_atTop (S.level z a d))).exists
  obtain ⟨f, -, hxy, hf⟩ := exists_diff_level_eq h hd hw
  refine ⟨_, hy n, f, ?_, hxy, hf⟩
  by_contra! hle
  have hde : d = e n :=
    h.symm.unique ((hzy n).symm.congr ((he n).trans_le hle) hxy.1.symm).symm
  exact (hn.trans (hl n)).ne (congrArg (S.level z a) hde)

end System


/-- The level of the first difference of a pair of rows. -/
@[expose] def PairLevel (X L Z : Set (OmegaOne × OmegaOne)) (j a : OmegaOne) (n : ℕ) : Prop :=
  ∃ d < a, (d, num n) ∈ L ∧ ((j, d) ∈ X ↔ (j, d) ∉ Z) ∧
    ∀ b < d, ((j, b) ∈ X ↔ (j, b) ∈ Z)

/-- A homogeneous sequence of pairs of codes supported off `i` admits countably many colors
bounding the levels within each color. -/
@[expose] def BoundedPairs (r : OmegaOne → Set ℕ)
    (N : Set OmegaOne → Set (OmegaOne × OmegaOne) → Prop) : Prop :=
  ∀ (i j a : OmegaOne) (m : ℕ) (P : Prop) (X L : OmegaOne → Set (OmegaOne × OmegaOne)),
    (∀ t, ∃ C, N C (X t) ∧ i ∉ C) → (∀ t, ∃ C, N C (L t) ∧ i ∉ C) →
    (∀ t u n, PairLevel (X t) (L t) (X u) j a n → m < n → (n ∈ r i ↔ P)) →
    ∃ k c : OmegaOne → ℕ, ∀ t u n, k t = k u → c t = c u →
      PairLevel (X t) (L t) (X u) j a n → n ≤ k t

/-- Splitting reals indexed by `ω₁` with countable supports, with the additional requirement
that homogeneous sequences off the support admit a countable coloring bounding their levels. -/
@[expose] def RankedSplitting : Prop :=
  ∃ (r : OmegaOne → Set ℕ) (N : Set OmegaOne → Set (OmegaOne × OmegaOne) → Prop),
    HasSupports r N ∧ BoundedPairs r N

namespace RankedSplitting

open Coding SplittingCompacta.System

variable {S : System} {Y : Set Branch} {a δ : OmegaOne}

private theorem pairLevel_iff (x z : Branch) (n : ℕ) :
    PairLevel (nodeSet (node a x)) (levelSet a (S.level x a)) (nodeSet (node a z)) (num 0) a n ↔
      ∃ d < a, IsDiff x z d ∧ S.level x a d = n := by
  have hX {x : Branch} {b : OmegaOne} (hb : b < a) :
      (num 0, b) ∈ nodeSet (node a x) ↔ x b = true :=
    ⟨fun ⟨_, _, h⟩ ↦ h, fun h ↦ ⟨rfl, hb, h⟩⟩
  refine exists_congr fun d ↦ and_congr_right fun hd ↦ ?_
  have hdiff : ((num 0, d) ∈ nodeSet (node a x) ↔ (num 0, d) ∉ nodeSet (node a z)) ↔
      x d ≠ z d := by
    rw [hX hd, hX hd]
    cases x d <;> cases z d <;> simp
  rw [hdiff]
  constructor
  · rintro ⟨⟨-, hn⟩, hne, h⟩
    refine ⟨⟨fun b hb ↦ Bool.eq_iff_iff.mpr ?_, hne⟩, (num_injective hn).symm⟩
    exact (hX (hb.trans hd)).symm.trans ((h b hb).trans (hX (hb.trans hd)))
  · rintro ⟨⟨h, hne⟩, rfl⟩
    exact ⟨⟨hd, rfl⟩, hne, fun b hb ↦ by rw [hX (hb.trans hd), hX (hb.trans hd), h b hb]⟩

private theorem countable_of_bounded (hS : ∀ b < a, S.CountableAt b) (n : ℕ)
    (h : ∀ x ∈ Y, ∀ z ∈ Y, ∀ d < a, IsDiff x z d → S.level x a d ≤ n) :
    (node a '' Y).Countable := by
  classical
  obtain ⟨D, hDY, hDc, hD⟩ := exists_countable_adherent_of_countableAt hS Y
  refine (hDc.image (node a)).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  rcases hD x hx with hl | ⟨y, hy, hxy⟩
  · obtain ⟨z, hz, hxz, hnb⟩ := hl (finite_index_le S a n).toFinset fun b hb ↦
      ((finite_index_le S a n).mem_toFinset.mp hb).1
    obtain ⟨d, hd, hdiff⟩ := not_agreeBelow_iff.mp hxz
    obtain ⟨b, hb, he, hne⟩ := exists_index_eq_level (S := S) hdiff hd
    exact (hne (hnb b ((finite_index_le S a n).mem_toFinset.mpr
      ⟨hb, he.trans_le (h x hx z (hDY hz) d hd hdiff)⟩))).elim
  · exact ⟨y, hy, node_eq_iff.mpr ⟨rfl, hxy.symm⟩⟩

private theorem countable_of_coloring (hS : ∀ b < a, S.CountableAt b)
    (h : ∀ x : OmegaOne → Branch, (∀ t, x t ∈ Y) → ∃ k c : OmegaOne → ℕ,
      ∀ t u, k t = k u → c t = c u → ∀ d < a, IsDiff (x t) (x u) d →
        S.level (x t) a d ≤ k t) :
    (node a '' Y).Countable := by
  classical
  by_contra hunc
  obtain ⟨e⟩ : #OmegaOne ≤ #(node a '' Y) := by
    change #(Ordinal.omega _).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add, aleph_one_le_iff, ← not_le,
      le_aleph0_iff_set_countable]
    exact hunc
  choose x hx hxe using fun t ↦ (e t).property
  obtain ⟨k, c, hcol⟩ := h x hx
  let E (p : ℕ × ℕ) := x '' {t | k t = p.1 ∧ c t = p.2}
  have hcount : (⋃ p, node a '' E p).Countable := by
    refine countable_iUnion fun p ↦ countable_of_bounded hS p.1 ?_
    rintro _ ⟨t, ht, rfl⟩ _ ⟨u, hu, rfl⟩ d hd hdif
    exact (hcol t u (ht.1.trans hu.1.symm) (ht.2.trans hu.2.symm) d hd hdif).trans_eq ht.1
  have hΩ : (univ : Set OmegaOne).Countable := by
    apply countable_of_injective_of_countable_image
      (f := fun t ↦ (e t).val) (Subtype.val_injective.comp e.injective).injOn
    refine hcount.mono ?_
    rintro _ ⟨t, -, rfl⟩
    exact mem_iUnion.mpr ⟨(k t, c t), x t, ⟨t, ⟨rfl, rfl⟩, rfl⟩, hxe t⟩
  obtain ⟨b, hb⟩ := exists_forall_lt hΩ
  exact (hb b (mem_univ _)).false

private theorem countable_failures (hS : ∀ b < a, S.CountableAt b)
    {r : OmegaOne → Set ℕ} {N : Set OmegaOne → Set (OmegaOne × OmegaOne) → Prop}
    (hb : BoundedPairs r N) (j : Branch → OmegaOne)
    (hr : ∀ x n, S.real a x n = true ↔ n ∈ r (j x))
    (hx : ∀ x, ∃ C, N C (nodeSet (node a x)) ∧ j x ∉ C)
    (hl : ∀ x, ∃ C, N C (levelSet a (S.level x a)) ∧ j x ∉ C)
    {C : Set OmegaOne} (hC : C.Countable) (hg : ∀ x, j x ∉ C → S.GoodAt Y δ x a) :
    ∃ E : Set Branch, E.Countable ∧ ∀ y, (∀ z ∈ E, ¬ AgreeBelow z y a) → S.GoodAt Y δ y a := by
  classical
  let F (i : OmegaOne) (v : Bool) (m : ℕ) := {x : Branch | j x = i ∧
    (S.levels Y δ x a).Infinite ∧ ∀ n ∈ S.levels Y δ x a, m < n → S.real a x n ≠ v}
  have hF (i v m) : (node a '' F i v m).Countable := by
    refine countable_of_coloring hS fun x h ↦ ?_
    have hi (t) : j (x t) = i := (h t).1
    obtain ⟨k, c, hkc⟩ := hb i (num 0) a m (v = false)
      (fun t ↦ nodeSet (node a (x t))) (fun t ↦ levelSet a (S.level (x t) a))
      (fun t ↦ hi t ▸ hx (x t)) (fun t ↦ hi t ▸ hl (x t)) fun t u n htu hmn ↦ by
        obtain ⟨d, hd, hdiff, rfl⟩ := (pairLevel_iff _ _ _).mp htu
        have hne := (h t).2.2 _ (level_mem_levels_of_infinite (h u).2.1 hdiff hd) hmn
        rw [← hi t, ← hr]
        cases v <;> simpa using hne
    exact ⟨k, c, fun t u hk hc d hd hdiff ↦ hkc t u _ hk hc
      ((pairLevel_iff _ _ _).mpr ⟨d, hd, hdiff, rfl⟩)⟩
  let X := {x | ¬ S.GoodAt Y δ x a}
  have hX : (node a '' X).Countable := by
    refine Countable.mono ?_ (hC.biUnion fun i _ ↦
      countable_iUnion fun v ↦ countable_iUnion (hF i v))
    rintro _ ⟨x, h, rfl⟩
    have hi : j x ∈ C := by_contra fun hj ↦ h (hg x hj)
    change ¬ S.GoodAt Y δ x a at h
    obtain ⟨hinf, hsplit⟩ := not_imp.mp h
    obtain ⟨v, hv⟩ := not_forall.mp hsplit
    obtain ⟨m, hm⟩ := (not_infinite.mp hv).bddAbove
    exact mem_iUnion₂.mpr ⟨j x, hi, mem_iUnion.mpr ⟨v, mem_iUnion.mpr
      ⟨m, x, ⟨rfl, hinf, fun n hn hmn he ↦ hmn.not_ge (hm ⟨hn, he⟩)⟩, rfl⟩⟩⟩
  have : Nonempty Branch := ⟨fun _ ↦ false⟩
  let z := Function.invFun (node a)
  refine ⟨z '' (node a '' X), hX.image _, fun y hy ↦ by_contra fun h ↦ ?_⟩
  exact hy _ ⟨_, ⟨y, h, rfl⟩, rfl⟩
    (node_eq_iff.mp (Function.invFun_eq (f := node a) (mem_range_self y))).2

/-- Splitting reals with supports and the coloring property yield a splitting system. -/
theorem splittingPrinciple (h : RankedSplitting) : SplittingPrinciple := by
  classical
  obtain ⟨r, N, ⟨hsupp, hsplit, hseq⟩, hb⟩ := h
  choose! A hAc hA using hsupp
  let X (t : Node) := A (nodeSet t)
  let L (a : OmegaOne) (l : OmegaOne → ℕ) := A (levelSet a l)
  have key (t : Node) (l : OmegaOne → ℕ) : ∃ i, ∀ k ∈ insert t.1 (X t ∪ L t.1 l), k < i :=
    exists_forall_lt (((hAc _ (countable_nodeSet t)).union
      (hAc _ (countable_levelSet _ l))).insert t.1)
  choose i hi using key
  obtain ⟨S, hS⟩ := exists_system r i
  let j (a : OmegaOne) (x : Branch) := i (node a x) (S.level x a)
  have ha (a x) : a < j a x := hi _ _ _ (mem_insert _ _)
  have hx (a x) : j a x ∉ X (node a x) := fun hm ↦
    (hi (node a x) (S.level x a) _ (mem_insert_of_mem _ (.inl hm))).false
  have hl (a x) : j a x ∉ L a (S.level x a) := fun hm ↦
    (hi (node a x) (S.level x a) _ (mem_insert_of_mem _ (.inr hm))).false
  have hgood {Z : Set (OmegaOne × OmegaOne)} {C : Set OmegaOne} {a γ δ : OmegaOne}
      (hC : N C Z) (hδ : δ ≤ a) (x : Branch) (hj : j a x ∉ C) (y : OmegaOne → Branch)
      (hZ : ∀ k < γ, ∀ b < δ, ((k, b) ∈ Z ↔ y k b = true)) :
      S.GoodAt (y '' Iio γ) δ x a := by
    intro hinf
    rw [hS a x]
    rw [← firstDiffs_eq S hδ x y hZ] at hinf ⊢
    exact splits_of_splitsSet (hsplit _ _ _ _ _ _ (hA _ (countable_nodeSet _))
      (hA _ (countable_levelSet a _)) hC _ (hx a x) (hl a x) hj _ _ _ hinf)
  have hsmall (Y : Set Branch) (hY : Y.Countable) (δ : OmegaOne) :
      ∃ C : Set OmegaOne, C.Countable ∧ ∀ a, δ ≤ a → ∀ x, j a x ∉ C → S.GoodAt Y δ x a := by
    rcases Y.eq_empty_or_nonempty with rfl | hne
    · refine ⟨∅, countable_empty, fun a _ x _ h ↦ (h ?_).elim⟩
      convert finite_empty
      exact eq_empty_of_forall_notMem fun _ ⟨_, h, _⟩ ↦ h
    obtain ⟨y, γ, Z, hy, hZ, hmem⟩ := exists_rows hY hne δ
    rw [← hy]
    exact ⟨A Z, hAc _ hZ, fun a hδ x hj ↦ hgood (hA _ hZ) hδ x hj y hmem⟩
  have hcount (a : OmegaOne) : S.CountableAt a := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro Y hY δ hδ
      obtain ⟨C, hC, hg⟩ := hsmall Y hY δ
      exact countable_failures ih hb (j a) (fun x n ↦ by simp [hS, j])
        (fun x ↦ ⟨_, hA _ (countable_nodeSet _), hx a x⟩)
        (fun x ↦ ⟨_, hA _ (countable_levelSet _ _), hl a x⟩) hC (hg _ hδ)
  refine ⟨S, fun Y hY δ ↦ ?_, fun y f ↦ ?_⟩
  · obtain ⟨C, hC, hg⟩ := hsmall Y hY δ
    obtain ⟨b, hb⟩ := exists_forall_lt hC
    choose! E hE h using fun a hδ ↦ hcount a Y hY δ hδ
    have hc : {a | a < b ∧ δ ≤ a}.Countable :=
      (countable_Iio b).mono fun _ h ↦ h.1
    refine ⟨⋃ a ∈ {a | a < b ∧ δ ≤ a}, (fun x ↦ (a, x)) '' E a,
      hc.biUnion fun a ha ↦ (hE a ha.2).image _, fun a hδ x hn ↦ ?_⟩
    by_cases hj : j a x ∈ C
    · exact h a hδ x fun z hz ↦ hn (a, z) (mem_iUnion₂.mpr
        ⟨a, ⟨(ha a x).trans (hb _ hj), hδ⟩, z, hz, rfl⟩) rfl
    · exact hg a hδ x hj
  · obtain ⟨c, hc⟩ := hseq {p | y p.1 p.2 = true}
    obtain ⟨δ, hne, hδ, C, E, hN, hC, hE⟩ := hc fun ξ ↦ max (f ξ) (c ξ)
    refine ⟨δ, hne, fun ξ hξ ↦ (le_max_left _ _).trans_lt (hδ ξ hξ), fun a hδa x ↦ ?_⟩
    refine hgood hN hδa x (fun hmem ↦ ?_) y fun k hk b hb ↦ hE k hk b hb
    obtain ⟨ξ, hξ, he⟩ := hC _ hmem
    have hlt := (le_max_right _ _).trans_lt (hδ ξ hξ)
    exact (he ▸ hlt : j a x < δ).not_ge (hδa.trans (ha a x).le)

end RankedSplitting

end TopologyByExample.SplittingCompacta
