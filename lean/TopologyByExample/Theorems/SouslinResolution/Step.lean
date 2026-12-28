/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinResolution.Labels
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import TopologyByExample.Theorems.SouslinResolution.Extension

/-!
# The resolution of one point

We construct the map which resolves a given point `x` of a countable stage as the tree requires. The
function takes the value `q` on the limits of a branch below the node `q`, for each node `q` of the
level, the value `0` on the limits of a branch below the node which is alive, and all values on many
cells close to `x`. By the description of the limits of a branch these sets are disjoint if the
branches begin on sufficiently high levels. So a continuous function with these values exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SouslinResolution

variable {Ω : Type*} [LinearOrder Ω] {x y z : Ω → ℕ∞} {a b c d e h g : Ω} {p q t : ℕ}

theorem splitAt_of_mem_cell (ht : node t ≠ x d) (hy : y ∈ cell x d (node t)) : SplitAt x y d :=
  ⟨hy.1, fun h ↦ ht (hy.2.symm.trans h.symm)⟩

/-- A finite set below `g` has a bound below `g`. -/
private theorem exists_bound (hg : ∃ a, a < g) {s : Set Ω} (hs : s.Finite) (h : ∀ a ∈ s, a < g) :
    ∃ e < g, ∀ a ∈ s, a ≤ e := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨hg.choose, hg.choose_spec, by simp⟩
  | insert _ _ ih =>
    rename_i a s _ _
    obtain ⟨e, he, hse⟩ := ih fun b hb ↦ h b (mem_insert_of_mem _ hb)
    refine ⟨max a e, max_lt (h a (mem_insert _ _)) he, ?_⟩
    rintro b (rfl | hb)
    exacts [le_max_left _ _, (hse b hb).trans (le_max_right _ _)]

/-- Nodes of bounded levels die on a bounded set of levels. -/
private theorem exists_death (x : Ω → ℕ∞) {s : Ω} (hs : s < g) :
    ∃ b < g, s ≤ b ∧ ∀ c, b < c → c < g → ∀ d ≤ s, ∀ p, AliveAt x c d p → x c = 0 := by
  by_cases h : ∃ c, s < c ∧ c < g ∧ x c ≠ 0
  · obtain ⟨c, hsc, hcg, hx⟩ := h
    exact ⟨c, hcg, le_of_lt hsc, fun a hca _ d hd p ha ↦
      (hx (ha.2.2 c (hd.trans_lt hsc) hca)).elim⟩
  · push Not at h
    exact ⟨s, hs, le_rfl, fun c hsc hcg _ _ _ _ ↦ h c hsc hcg⟩

namespace Levels

variable {T : Levels Ω} {F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞} [WellFoundedLT Ω]

/-- **Many cells are close to a point.** In a neighbourhood of `x`, almost all levels above `b` have
at least `N` cells which belong to successors of a given node of the level `b`. -/
theorem finite_cells {S : Set Ω} (hS : IsLowerSet S) (hF : ∀ d ∈ S, T.IsStep F d (F d))
    (x : Ω → ℕ∞) (b : Ω) (n N : ℕ) {O : Set (Ω → ℕ∞)} (hO : O ∈ nhdsAt F S x) :
    {d | d ∈ S ∧ b < d ∧ ¬ (N : ℕ∞) ≤ {t | T.res b d t = n ∧ node t ≠ x d ∧
      cell x d (node t) ⊆ O}.encard}.Finite := by
  have hF' : ∀ d ∈ S, IsResolving F d (F d) := fun d hd ↦ (hF d hd).toIsResolving
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨d₀, hd₀, h⟩ := exists_mem_nhdsAt_Iic hS hF' hne hO
  have h' := h
  rw [nhdsAt_Iic hS hF' hd₀] at h
  obtain ⟨O₁, h1, O₂, ⟨V, hV, h2⟩, rfl⟩ := mem_inf_iff.mp h
  have hfin : {d | d < d₀ ∧ b < d ∧ ¬ (N : ℕ∞) ≤ {t | T.res b d t = n ∧ node t ≠ x d ∧
      cell x d (node t) ⊆ O₁ ∧ ∀ y ∈ cell x d (node t), F d₀ x y = x d₀}.encard}.Finite := by
    by_cases hb : b < d₀
    · exact (hF d₀ hd₀).finite x b hb n (x d₀) N O₁ h1
    · exact finite_empty.subset fun d hd ↦ hb (hd.2.1.trans hd.1)
  refine (hfin.union (finite_singleton d₀)).subset fun d ⟨hd, hbd, hn⟩ ↦ ?_
  rcases lt_trichotomy d d₀ with hlt | rfl | hlt
  · refine Or.inl ⟨hlt, hbd, fun hle ↦ hn (hle.trans (encard_le_encard ?_))⟩
    rintro t ⟨ht1, ht2, ht3, ht4⟩
    refine ⟨ht1, ht2, fun y hy ↦ ⟨ht3 hy, h2 ?_⟩⟩
    rw [mem_preimage, coord_of_not_eqOn ((splitAt_of_mem_cell ht2 hy).not_eqOn hlt), ht4 y hy]
    exact mem_of_mem_nhds hV
  · exact Or.inr rfl
  · refine (hn ?_).elim
    have hinf : ({t | T.res b d t = n} \ {t | node t = x d}).Infinite :=
      (T.infinite n hbd).sdiff ((finite_singleton (x d)).preimage node_injective.injOn)
    have hinf' : {t | T.res b d t = n ∧ node t ≠ x d ∧ cell x d (node t) ⊆ O₁ ∩ O₂}.Infinite := by
      refine Set.Infinite.mono ?_ hinf
      rintro t ⟨ht1, ht2⟩
      refine ⟨ht1, ht2, fun y hy ↦ ?_⟩
      exact mem_of_eqOn (IsLowerSet.Iic d₀) (fun e he ↦ hF' e (hS he hd₀)) h'
        (hy.1.mono (Iic_subset_Iio.mpr hlt))
    rw [hinf'.encard_eq]
    exact le_top

/-- The label of a limit of a branch. -/
private theorem label_of_mem_closure (hF : ∀ d < g, T.IsStep F d (F d))
    (hz : z ∈ @closure _ (stage F (Iio g)) (T.branch x h q e)) (hhg : h ≤ g) (hcg : c < g)
    (hc : SplitAt x z c) :
    (e < c ∧ c ≤ h ∧ T.label x c (z c) = T.res c h q) ∨
      (z c = 0 ∧ ∃ d, e < d ∧ d ≤ h ∧ AliveAt x c d (T.res d h q)) := by
  let _ := stage F (Iio g)
  obtain ⟨𝓕, h1, h2⟩ := mem_closure_iff_ultrafilter.mp hz
  exact split_of_le_nhdsAt hhg hF h2 h1 hcg hc

/-- The label of a limit of the branch below the node which is alive. -/
private theorem label_of_alive (hF : ∀ d < g, T.IsStep F d (F d))
    (hz : z ∈ @closure _ (stage F (Iio g)) (T.branch x h p e)) (ha : AliveAt x g h p)
    (hcg : c < g) (hc : SplitAt x z c) :
    c ≤ h ∧ (z c ≠ 0 → T.label x c (z c) = T.res c h p) := by
  rcases label_of_mem_closure hF hz (le_of_lt ha.1) hcg hc with ⟨-, h1, h2⟩ | ⟨h0, -⟩
  · exact ⟨h1, fun _ ↦ h2⟩
  · exact ⟨not_lt.mp fun hlt ↦ hc.2 ((ha.2.2 c hlt hcg).trans h0.symm), fun hn ↦ (hn h0).elim⟩

/-- The set of the limits of a branch below the node which is alive, if there is one. -/
private theorem exists_aliveSet (hg : ∃ a, a < g) (hF : ∀ d < g, T.IsStep F d (F d))
    (x : Ω → ℕ∞) : ∃ (W : Set (Ω → ℕ∞)) (h₀ : Ω), h₀ < g ∧ IsClosed[stage F (Iio g)] W ∧
      (∀ h p, AliveAt x g h p → (∃ a, a < h) → ∃ a < h, T.branch x h p a ⊆ W) ∧
      (∀ z ∈ W, ∀ c < g, SplitAt x z c → ∃ h p, AliveAt x g h p ∧ h ≤ h₀ ∧ c ≤ h ∧
        (z c ≠ 0 → T.label x c (z c) = T.res c h p)) := by
  let _ := stage F (Iio g)
  by_cases hal : ∃ h p, AliveAt x g h p ∧ ∃ a, a < h
  · obtain ⟨h, p, ha, a, hah⟩ := hal
    refine ⟨closure (T.branch x h p a), h, ha.1, isClosed_closure, fun h' p' h1 _ ↦ ?_,
      fun z hz c hcg hc ↦ ⟨h, p, ha, le_rfl, label_of_alive hF hz ha hcg hc⟩⟩
    obtain ⟨rfl, rfl⟩ := ha.unique h1
    exact ⟨a, hah, subset_closure⟩
  · exact ⟨∅, hg.choose, hg.choose_spec, isClosed_empty,
      fun h p h1 h2 ↦ (hal ⟨h, p, h1, h2⟩).elim, fun z hz ↦ hz.elim⟩

omit [WellFoundedLT Ω] in
private theorem exists_finset_alive (T : Levels Ω) (x : Ω → ℕ∞) (g d : Ω) :
    ∃ G : Finset ℕ, G.card ≤ 1 ∧ ∀ h p, AliveAt x g h p → T.res d h p ∈ G := by
  by_cases hal : ∃ h p, AliveAt x g h p
  · obtain ⟨h, p, ha⟩ := hal
    refine ⟨{T.res d h p}, by simp, fun h' p' h1 ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ha.unique h1
    exact Finset.mem_singleton_self _
  · exact ⟨∅, by simp, fun h p h1 ↦ (hal ⟨h, p, h1⟩).elim⟩

/-- What is required of the map which resolves the point `x`. -/
private structure IsStepAt (T : Levels Ω) (F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) (c : Ω) (x : Ω → ℕ∞)
    (f : (Ω → ℕ∞) → ℕ∞) : Prop where
  continuousAt : ∀ z, ¬ EqOn x z (Iio c) → Tendsto f (nhdsAt F (Iio c) z) (𝓝 (f z))
  eq_node : (∃ a, a < c) → ∀ q, ∃ a < c, ∀ y ∈ T.branch x c q a, f y = node q
  eq_zero : ∀ h p, AliveAt x c h p → (∃ a, a < h) → ∃ a < h, ∀ y ∈ T.branch x h p a, f y = 0
  finite : ∀ b < c, ∀ n m, ∀ N : ℕ, ∀ O ∈ nhdsAt F (Iio c) x,
    {d | d < c ∧ b < d ∧ ¬ (N : ℕ∞) ≤ {t | T.res b d t = n ∧ node t ≠ x d ∧
      cell x d (node t) ⊆ O ∧ ∀ y ∈ cell x d (node t), f y = m}.encard}.Finite

/-- **The levels on which the branches begin, and the choice of the cells.** -/
private theorem exists_choice (hg : ∃ a, a < g) (hc : (Iio g).Countable)
    (hF : ∀ d < g, T.IsStep F d (F d)) (x : Ω → ℕ∞) {O : ℕ → Set (Ω → ℕ∞)}
    (hO : ∀ k, O k ∈ nhdsAt F (Iio g) x) {h₀ : Ω} (hh₀ : h₀ < g) :
    ∃ (e : ℕ → Ω) (l : Ω → ℕ) (v : Ω → ℕ → Option ℕ∞),
      (∀ j, e j < g ∧ h₀ ≤ e j ∧ (∀ y, EqOn x y (Iic (e j)) → y ∈ O j) ∧
        (∀ d < g, l d ≤ j → d ≤ e j) ∧ ∀ i < j, ∃ s ≤ e j,
          (∀ d, s < d → d ≤ g → T.res d g i ≠ T.res d g j) ∧
          ∀ c, e j < c → c < g → ∀ d ≤ s, ∀ p, AliveAt x c d p → x c = 0) ∧
      (∀ k, {d | d < g ∧ l d ≤ k}.Finite) ∧
      (∀ d < g, {t | v d t ≠ none}.Finite) ∧
      (∀ d < g, ∀ t, v d t ≠ none → node t ≠ x d ∧
        cell x d (node t) ⊆ O (l d - 1) ∧ 0 < l d ∧ (∀ j < l d, t ≠ T.res d g j) ∧
        ∀ h p, AliveAt x g h p → t ≠ T.res d h p) ∧
      ∀ b < g, ∀ n m, ∀ N : ℕ, ∃ i, ∀ d < g, b < d → i < l d →
        (N : ℕ∞) ≤ {t | T.res b d t = n ∧ v d t = some m}.encard := by
  classical
  have hg' := hg
  obtain ⟨a₀, ha₀⟩ := hg
  -- the list of the requirements
  have hct : {p : Ω × ℕ × ℕ∞ × ℕ | p.1 < g}.Countable := by
    have : {p : Ω × ℕ × ℕ∞ × ℕ | p.1 < g} = Iio g ×ˢ univ := by ext; simp
    rw [this]
    exact hc.prod countable_univ
  obtain ⟨τ, hτ⟩ := hct.exists_eq_range ⟨(a₀, 0, 0, 0), ha₀⟩
  have hτg (i : ℕ) : (τ i).1 < g := hτ.symm.subset (mem_range_self i)
  let N (i : ℕ) : ℕ := (τ i).2.2.2
  let B (k : ℕ) : ℕ := (k + 2) + ∑ i ∈ Finset.range (k + 1), N i
  let A (k : ℕ) (d : Ω) (i : ℕ) : Set ℕ :=
    {t | T.res (τ i).1 d t = (τ i).2.1 ∧ node t ≠ x d ∧ cell x d (node t) ⊆ O k}
  obtain ⟨l, hl, hlf⟩ := exists_level hc
    (bad := fun k ↦ {d | ∃ i ∈ Iic k, (τ i).1 < d ∧ ¬ (B k : ℕ∞) ≤ (A k d i).encard}) fun k ↦ by
      refine ((finite_Iic k).biUnion fun i _ ↦ finite_cells (IsLowerSet.Iio g) hF x (τ i).1
        (τ i).2.1 (B k) (hO k)).subset ?_
      rintro d ⟨hd, i, hi, h1, h2⟩
      exact mem_iUnion₂.mpr ⟨i, hi, hd, h1, h2⟩
  -- the levels on which the branches begin
  have he (j : ℕ) : ∃ e < g, h₀ ≤ e ∧ (∀ y, EqOn x y (Iic e) → y ∈ O j) ∧
      (∀ d < g, l d ≤ j → d ≤ e) ∧ ∀ i < j, ∃ s ≤ e,
        (∀ d, s < d → d ≤ g → T.res d g i ≠ T.res d g j) ∧
        ∀ c, e < c → c < g → ∀ d ≤ s, ∀ p, AliveAt x c d p → x c = 0 := by
    obtain ⟨b, hb, hbO⟩ := exists_forall_eqOn_mem (IsLowerSet.Iio g)
      (fun d hd ↦ (hF d hd).toIsResolving) ⟨a₀, ha₀⟩ (hO j)
    have hs (i : ℕ) : ∃ s b, b < g ∧ s ≤ b ∧ (i < j →
        (∀ d, s < d → d ≤ g → T.res d g i ≠ T.res d g j) ∧
        ∀ c, b < c → c < g → ∀ d ≤ s, ∀ p, AliveAt x c d p → x c = 0) := by
      by_cases hij : i < j
      · obtain ⟨s, hs, h1⟩ := T.exists_ne g i j hij.ne hg'
        obtain ⟨b, hb, hsb, h2⟩ := exists_death x hs
        exact ⟨s, b, hb, hsb, fun _ ↦ ⟨h1, h2⟩⟩
      · exact ⟨a₀, a₀, ha₀, le_rfl, fun h ↦ (hij h).elim⟩
    choose s u hu hsu hsep using hs
    obtain ⟨e, heg, hle⟩ := exists_bound hg'
      (((hlf j).union ((finite_Iio j).image u)).union (toFinite {h₀, b})) (by
        rintro a ((ha | ⟨i, -, rfl⟩) | rfl | rfl)
        exacts [ha.1, hu i, hh₀, hb])
    refine ⟨e, heg, hle _ (Or.inr (Or.inl rfl)), fun y hy ↦ hbO y (hy.mono
      (Iic_subset_Iic.mpr (hle _ (Or.inr (Or.inr rfl))))),
      fun d hd h1 ↦ hle _ (Or.inl (Or.inl ⟨hd, h1⟩)), fun i hi ↦ ?_⟩
    have hue : u i ≤ e := hle _ (Or.inl (Or.inr ⟨i, hi, rfl⟩))
    exact ⟨s i, (hsu i).trans hue, (hsep i hi).1, fun c h1 ↦ (hsep i hi).2 c (hue.trans_lt h1)⟩
  -- the cells
  have hv (d : Ω) : ∃ v : ℕ → Option ℕ∞, d < g → {t | v t ≠ none}.Finite ∧
      (∀ t, v t ≠ none → node t ≠ x d ∧ cell x d (node t) ⊆ O (l d - 1) ∧ 0 < l d ∧
        (∀ j < l d, t ≠ T.res d g j) ∧ ∀ h p, AliveAt x g h p → t ≠ T.res d h p) ∧
      ∀ i < l d, (τ i).1 < d → (N i : ℕ∞) ≤
        {t ∈ A (l d - 1) d i | v t = some (τ i).2.2.1}.encard := by
    by_cases hd : d < g
    swap
    · exact ⟨fun _ ↦ none, fun h ↦ (hd h).elim⟩
    rcases Nat.eq_zero_or_pos (l d) with h0 | hpos
    · exact ⟨fun _ ↦ none, fun _ ↦ ⟨by simp, by simp, by simp [h0]⟩⟩
    obtain ⟨G, hG, hGa⟩ := exists_finset_alive T x g d
    let k := l d - 1
    have hk : k + 1 = l d := Nat.succ_pred_eq_of_pos hpos
    let s := (Finset.range (k + 1)).filter fun i ↦ (τ i).1 < d
    let G' := (Finset.range (k + 1)).image (fun j ↦ T.res d g j) ∪ G
    have hG' : G'.card ≤ k + 2 := by
      have h1 : G'.card ≤ _ + _ :=
        Finset.card_union_le ((Finset.range (k + 1)).image fun j ↦ T.res d g j) G
      have h2 := (Finset.range (k + 1)).card_image_le (f := fun j ↦ T.res d g j)
      rw [Finset.card_range] at h2
      omega
    obtain ⟨v, h1, h2, h3⟩ := exists_colour s (A k d) N (fun i ↦ (τ i).2.2.1) G' fun i hi ↦ by
      obtain ⟨hik, hid⟩ := Finset.mem_filter.mp hi
      have hgood := hl d hd k (hk ▸ Nat.lt_succ_self k)
      have hle : (B k : ℕ∞) ≤ (A k d i).encard := by
        by_contra hn
        exact hgood ⟨i, Nat.lt_succ_iff.mp (Finset.mem_range.mp hik), hid, hn⟩
      refine le_trans ?_ hle
      exact_mod_cast Nat.add_le_add hG'
        (Finset.sum_le_sum_of_subset (Finset.filter_subset _ _))
    refine ⟨v, fun _ ↦ ⟨h1, fun t ht ↦ ?_, fun i hi hid ↦ h3 i (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (hk ▸ hi), hid⟩)⟩⟩
    obtain ⟨h4, i, -, h5⟩ := h2 t ht
    exact ⟨h5.2.1, h5.2.2, hpos, fun j hj hjt ↦ h4 (Finset.mem_union_left _
      (Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr (hk ▸ hj), hjt.symm⟩)),
      fun h p ha hht ↦ h4 (Finset.mem_union_right _ (hht ▸ hGa h p ha))⟩
  choose e he using he
  choose v hv using hv
  refine ⟨e, l, v, he, hlf, fun d hd ↦ (hv d hd).1, fun d hd ↦ (hv d hd).2.1, fun b hb n m M ↦ ?_⟩
  obtain ⟨i, hi⟩ := hτ.subset (show (b, n, m, M) ∈ {p : Ω × ℕ × ℕ∞ × ℕ | p.1 < g} from hb)
  refine ⟨i, fun d hd hbd hid ↦ ?_⟩
  have := (hv d hd).2.2 i hid (by rw [hi]; exact hbd)
  simp only [N, A, hi] at this
  exact this.trans (encard_le_encard fun t ht ↦ ⟨ht.1.1, ht.2⟩)

/-- **The resolution of one point.** -/
private theorem exists_isStepAt (hc : (Iio g).Countable) (hF : ∀ d < g, T.IsStep F d (F d))
    (x : Ω → ℕ∞) : ∃ f, IsStepAt T F g x f := by
  classical
  by_cases hg : ∃ a, a < g
  swap
  · have hn (a : Ω) : ¬ a < g := fun h ↦ hg ⟨a, h⟩
    exact ⟨0, fun z hz ↦ (hz fun a ha ↦ (hn a ha).elim).elim, fun h ↦ (hg h).elim,
      fun h p ha ↦ (hn h ha.1).elim, fun b hb ↦ (hn b hb).elim⟩
  have hS := IsLowerSet.Iio g
  have hF' : ∀ d ∈ Iio g, IsResolving F d (F d) := fun d hd ↦ (hF d hd).toIsResolving
  obtain ⟨O, hanti, h0, hclop, hO, hbase⟩ := exists_antitone_isClopen hS hF' hc x
  obtain ⟨W, h₀, hh₀, hW, hW1, hW2⟩ := exists_aliveSet hg hF x
  obtain ⟨e, l, v, he, hlf, hvf, hv, htask⟩ := exists_choice hg hc hF x hO hh₀
  let _ := stage F (Iio g)
  have := compactSpace_stage hS hF'
  let C : Option ℕ ⊕ (Ω × ℕ) → Set (Ω → ℕ∞)
    | .inl none => W
    | .inl (some j) => closure (T.branch x g j (e j))
    | .inr (d, t) => {y | d < g ∧ v d t ≠ none ∧ y ∈ cell x d (node t)}
  let w : Option ℕ ⊕ (Ω × ℕ) → ℕ∞
    | .inl none => 0
    | .inl (some j) => node j
    | .inr (d, t) => (v d t).getD 0
  -- the closed sets are disjoint
  have hlab {z : Ω → ℕ∞} {c : Ω} {j : ℕ} (hz : z ∈ closure (T.branch x g j (e j))) (hcg : c < g)
      (hs : SplitAt x z c) : ∃ d, e j < d ∧ d ≤ c ∧ T.res d c (T.label x c (z c)) = T.res d g j ∧
        (z c ≠ 0 → d = c) ∧ (d < c → z c = 0 ∧ ∃ p, AliveAt x c d p) := by
    rcases label_of_mem_closure hF hz le_rfl hcg hs with ⟨h1, -, h2⟩ | ⟨h1, d, h2, -, h3⟩
    · exact ⟨c, h1, le_rfl, by rw [T.res_self, h2], fun _ ↦ rfl, fun h ↦ (lt_irrefl _ h).elim⟩
    · exact ⟨d, h2, le_of_lt h3.1, by rw [h1, T.label_zero h3], fun h ↦ (h h1).elim,
        fun _ ↦ ⟨h1, _, h3⟩⟩
  have hsome {z : Ω → ℕ∞} {c : Ω} {i j : ℕ} (hij : i < j) (hcg : c < g) (hs : SplitAt x z c)
      (hi : z ∈ closure (T.branch x g i (e i))) (hj : z ∈ closure (T.branch x g j (e j))) :
      False := by
    obtain ⟨a, ha1, ha2, ha3, -, ha4⟩ := hlab hi hcg hs
    obtain ⟨b, hb1, hb2, hb3, -, -⟩ := hlab hj hcg hs
    obtain ⟨s, hsj, hs1, hs2⟩ := (he j).2.2.2.2 i hij
    by_cases has : a ≤ s
    · obtain ⟨h1, p, hp⟩ := ha4 ((has.trans hsj).trans_lt (hb1.trans_le hb2))
      exact hs.2 ((hs2 c (hb1.trans_le hb2) hcg a has p hp).trans h1.symm)
    · have hag := ha2.trans (le_of_lt hcg)
      have hbg := hb2.trans (le_of_lt hcg)
      refine hs1 (min a b) (lt_min (not_le.mp has) (hsj.trans_lt hb1))
        ((min_le_left _ _).trans hag) ?_
      rw [← T.res_res i (min_le_left a b) hag, ← ha3, T.res_res _ (min_le_left a b) ha2,
        ← T.res_res j (min_le_right a b) hbg, ← hb3, T.res_res _ (min_le_right a b) hb2]
  have hWj {z : Ω → ℕ∞} {c : Ω} {j : ℕ} (hcg : c < g) (hs : SplitAt x z c)
      (hz : z ∈ W) (hj : z ∈ closure (T.branch x g j (e j))) : False := by
    obtain ⟨h, p, -, h1, h2, -⟩ := hW2 z hz c hcg hs
    obtain ⟨b, hb1, hb2, -⟩ := hlab hj hcg hs
    exact ((h2.trans h1).trans (he j).2.1).not_gt (hb1.trans_le hb2)
  have hWc {z : Ω → ℕ∞} {d : Ω} {t : ℕ} (hz : z ∈ W) (hzc : z ∈ C (.inr (d, t))) : False := by
    obtain ⟨hd, hvt, hzc⟩ := hzc
    obtain ⟨h1, -, -, -, h2⟩ := hv d hd t hvt
    obtain ⟨h, p, ha, -, -, h3⟩ := hW2 z hz d hd (splitAt_of_mem_cell h1 hzc)
    rw [hzc.2, T.label_node] at h3
    exact h2 h p ha (h3 (node_ne_zero t))
  have hjc {z : Ω → ℕ∞} {d : Ω} {t j : ℕ} (hj : z ∈ closure (T.branch x g j (e j)))
      (hzc : z ∈ C (.inr (d, t))) : False := by
    obtain ⟨hd, hvt, hzc⟩ := hzc
    obtain ⟨h1, -, -, h2, -⟩ := hv d hd t hvt
    obtain ⟨b, hb1, -, hb3, hb4, -⟩ := hlab hj hd (splitAt_of_mem_cell h1 hzc)
    rw [hzc.2, T.label_node] at hb3
    obtain rfl := hb4 (hzc.2 ▸ node_ne_zero t)
    rw [T.res_self] at hb3
    exact h2 j (not_le.mp fun hl ↦ ((he j).2.2.2.1 b hd hl).not_gt hb1) hb3
  have hcc {z : Ω → ℕ∞} {d d' : Ω} {t t' : ℕ} (h1 : z ∈ C (.inr (d, t)))
      (h2 : z ∈ C (.inr (d', t'))) : (d, t) = (d', t') := by
    obtain ⟨hd, hvt, h1⟩ := h1
    obtain ⟨hd', hvt', h2⟩ := h2
    obtain rfl := (splitAt_of_mem_cell (hv d hd t hvt).1 h1).unique
      (splitAt_of_mem_cell (hv d' hd' t' hvt').1 h2)
    rw [node_injective (h1.2.symm.trans h2.2)]
  have hsplit {k : ℕ} {z : Ω → ℕ∞} (hz : z ∉ O k) : ∃ c < g, SplitAt x z c :=
    exists_splitAt hS fun h ↦ hz (mem_of_eqOn hS hF' (hO k) h)
  have hCc : ∀ i, IsClosed (C i) := by
    rintro ((_ | j) | ⟨d, t⟩)
    · exact hW
    · exact isClosed_closure
    · by_cases h : d < g ∧ v d t ≠ none
      · have : C (.inr (d, t)) = cell x d (node t) := by
          ext y
          exact ⟨fun hy ↦ hy.2.2, fun hy ↦ ⟨h.1, h.2, hy⟩⟩
        rw [this]
        exact isClosed_cell hS h.1 x _
      · have : C (.inr (d, t)) = ∅ := eq_empty_of_forall_notMem fun y hy ↦ h ⟨hy.1, hy.2.1⟩
        rw [this]
        exact isClosed_empty
  have hCd : ∀ i j, i ≠ j → ∀ k, ∀ y ∉ O k, y ∈ C i → y ∉ C j := by
    intro i j hij k z hzk hi hj
    obtain ⟨c, hcg, hs⟩ := hsplit hzk
    rcases i with (_ | i) | ⟨d, t⟩ <;> rcases j with (_ | j) | ⟨d', t'⟩
    · exact hij rfl
    · exact hWj hcg hs hi hj
    · exact hWc hi hj
    · exact hWj hcg hs hj hi
    · rcases lt_trichotomy i j with h | rfl | h
      exacts [hsome h hcg hs hi hj, hij rfl, hsome h hcg hs hj hi]
    · exact hjc hi hj
    · exact hWc hj hi
    · exact hjc hj hi
    · exact hij (congrArg Sum.inr (hcc hi hj))
  have hCf : ∀ k, {i | ¬ C i ⊆ O k}.Finite := by
    intro k
    have h1 : (⋃ d ∈ {d | d < g ∧ l d ≤ k}, Prod.mk d '' {t | v d t ≠ none}).Finite :=
      (hlf k).biUnion fun d hd ↦ (hvf d hd.1).image _
    refine ((((finite_Iio k).image some).insert none).image Sum.inl |>.union
      (h1.image Sum.inr)).subset ?_
    rintro ((_ | j) | ⟨d, t⟩) hi
    · exact Or.inl ⟨none, Or.inl rfl, rfl⟩
    · refine Or.inl ⟨some j, Or.inr ⟨j, mem_Iio.mpr (not_le.mp fun hkj ↦ hi ?_), rfl⟩, rfl⟩
      refine (closure_minimal ?_ (hclop j).isClosed).trans (hanti hkj)
      rintro y ⟨d, hd, -, hs, -⟩
      exact (he j).2.2.1 y (hs.1.mono (Iic_subset_Iio.mpr hd))
    · by_cases h : d < g ∧ v d t ≠ none
      · refine Or.inr ⟨(d, t), mem_iUnion₂.mpr ⟨d, ⟨h.1, not_lt.mp fun hkl ↦ hi ?_⟩, t, h.2, rfl⟩,
          rfl⟩
        exact fun y hy ↦ hanti (Nat.le_sub_one_of_lt hkl) ((hv d h.1 t h.2).2.1 hy.2.2)
      · exact (hi fun y hy ↦ (h ⟨hy.1, hy.2.1⟩).elim).elim
  obtain ⟨f, hf⟩ := exists_continuousAt_eq (fun z U hU ↦ exists_isClopen_stage hS hF' hU) hclop
    hanti h0 C w hCc hCd hCf
  have hout {z : Ω → ℕ∞} (hz : ¬ EqOn x z (Iio g)) : ∃ k, z ∉ O k := by
    obtain ⟨k, hk⟩ := hbase {y | EqOn z y (Iio g)}ᶜ
      ((isClosed_eqOn (F := F) hS z).isOpen_compl.mem_nhds fun h ↦ hz (EqOn.symm h))
    exact ⟨k, fun h ↦ hk h (eqOn_refl z _)⟩
  have hval {z : Ω → ℕ∞} (hz : ¬ EqOn x z (Iio g)) (i) (hi : z ∈ C i) : f z = w i := by
    obtain ⟨k, hk⟩ := hout hz
    exact (hf k z hk).2 i hi
  refine ⟨f, fun z hz ↦ ?_, fun _ q ↦ ⟨e q, (he q).1, fun y hy ↦ ?_⟩, fun h p ha hh ↦ ?_,
    fun b hb n m N U hU ↦ ?_⟩
  · obtain ⟨k, hk⟩ := hout hz
    exact (hf k z hk).1
  · have hy' := hy
    obtain ⟨d, -, hd, hs, -⟩ := hy
    exact hval (hs.not_eqOn hd) (.inl (some q)) (subset_closure hy')
  · obtain ⟨a, hah, haW⟩ := hW1 h p ha hh
    refine ⟨a, hah, fun y hy ↦ ?_⟩
    have hy' := haW hy
    obtain ⟨d, -, hd, hs, -⟩ := hy
    exact hval (hs.not_eqOn (hd.trans ha.1)) (.inl none) hy'
  · obtain ⟨k, hk⟩ := hbase U hU
    obtain ⟨i, hi⟩ := htask b hb n m N
    refine (hlf (max k i)).subset fun d ⟨hd, hbd, hn⟩ ↦ ⟨hd, not_lt.mp fun hlt ↦ hn ?_⟩
    refine (hi d hd hbd ((le_max_right k i).trans_lt hlt)).trans (encard_le_encard ?_)
    rintro t ⟨ht1, ht2⟩
    have hvt : v d t ≠ none := by simp [ht2]
    obtain ⟨h1, h2, -⟩ := hv d hd t hvt
    refine ⟨ht1, h1, h2.trans ((hanti (Nat.le_sub_one_of_lt
      ((le_max_left k i).trans_lt hlt))).trans hk), fun y hy ↦ ?_⟩
    rw [hval ((splitAt_of_mem_cell h1 hy).not_eqOn hd) (.inr (d, t)) ⟨hd, hvt, hy⟩]
    simp [w, ht2]

/-- **One step of the construction.** -/
theorem exists_isStep (hc : (Iio g).Countable) (hF : ∀ d < g, T.IsStep F d (F d)) :
    ∃ f, T.IsStep F g f := by
  classical
  choose f hf using exists_isStepAt hc hF
  -- the map depends only on the values below `g`
  let r (x : Ω → ℕ∞) : Ω → ℕ∞ := fun d ↦ if d < g then x d else 0
  have hr (x : Ω → ℕ∞) : EqOn (r x) x (Iio g) := fun d hd ↦ ite_eq_left hd
  have hF' : ∀ d ∈ Iio g, IsResolving F d (F d) := fun d hd ↦ (hF d hd).toIsResolving
  refine ⟨fun x ↦ f (r x), ⟨fun x x' h ↦ ?_, fun x z hz ↦ ?_⟩, fun hg x q ↦ ?_,
    fun x h p ha hh ↦ ?_, fun x b hb n m N O hO ↦ ?_⟩
  · have : r x = r x' := by
      funext d
      by_cases hd : d < g
      · simp only [r, hd, ite_true]
        exact h hd
      · simp only [r, hd, ite_false]
    simp only [this]
  · exact (hf (r x)).continuousAt z fun h ↦ hz ((hr x).symm.trans h)
  · simp only [← T.branch_congr (hr x)]
    exact (hf (r x)).eq_node hg q
  · simp only [← T.branch_congr ((hr x).mono (Iio_subset_Iio (le_of_lt ha.1)))]
    exact (hf (r x)).eq_zero h p (ha.congr (hr x).symm) hh
  · have hO' : O ∈ nhdsAt F (Iio g) (r x) := by
      let _ := stage F (Iio g)
      obtain ⟨U, hUO, hU, hx⟩ := mem_nhds_iff.mp hO
      exact mem_of_superset (hU.mem_nhds (mem_of_eqOn (IsLowerSet.Iio g) hF' (hU.mem_nhds hx)
        (hr x).symm)) hUO
    refine ((hf (r x)).finite b hb n m N O hO').subset fun d ⟨hd, hbd, hn⟩ ↦ ⟨hd, hbd, ?_⟩
    have hcell (t : ℕ∞) : cell (r x) d t = cell x d t := by
      have h' : EqOn (r x) x (Iio d) := (hr x).mono (Iio_subset_Iio (le_of_lt hd))
      ext y
      exact and_congr_left' ⟨fun h ↦ h'.symm.trans h, fun h ↦ h'.trans h⟩
    simpa only [hcell, hr x hd] using hn

end Levels

end TopologyByExample.SouslinResolution
