/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingSubfamilies
public import TopologyByExample.Theorems.UniverseProperties.AlphaHittingFamilies
import TopologyByExample.Theorems.PseudoIntersectionCompactness
import TopologyByExample.Theorems.TowerPerfectlyNormal

/-!
# Towers and hitting families

If `ℵ₁ < 𝔱` then there is an `ω`-hitting family of at most `𝔡` sets which has no hitting subfamily
of size less than `𝔟`. So some countable space has the property `α₂` but not `α₁`.

The family consists of sets of nodes. A node is a finite set `T` of binary strings of one length
`l`. We fix `ℵ₁` points `x` of the Cantor space. For a point `x` and a function `e` we take the
set of the nodes for which `x|l ∈ T` implies `l ≤ e (card T)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Filter

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace StringNode

/-- A length and a finite set of binary strings of this length. -/
private abbrev Node : Type := Σ l : ℕ, Finset (Fin l → Bool)

/-- The initial segment of length `l`. -/
private def seg (x : ℕ → Bool) (l : ℕ) : Fin l → Bool := fun k ↦ x k

/-- The nodes whose length is small if the point `x` passes through them. -/
private def short (x : ℕ → Bool) (e : ℕ → ℕ) : Set Node :=
  {t | seg x t.1 ∈ t.2 → t.1 ≤ e t.2.card}

private theorem eventually_seg_ne {x y : ℕ → Bool} (h : x ≠ y) :
    ∀ᶠ l in atTop, seg x l ≠ seg y l := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp h
  filter_upwards [eventually_gt_atTop k] with l hl he
  exact hk (congrFun he ⟨k, hl⟩)

private theorem finite_length_lt (L : ℕ) : {t : Node | t.1 < L}.Finite := by
  refine (Set.finite_iUnion fun l : Fin L ↦
    Set.finite_range (Sigma.mk (β := fun l : ℕ ↦ Finset (Fin l → Bool)) l)).subset ?_
  rintro ⟨l, T⟩ hl
  exact mem_iUnion.mpr ⟨⟨l, hl⟩, T, rfl⟩

/-- Only finitely many points pass through almost all members of an infinite set of nodes of one
size. -/
private theorem finite_through {S : Set Node} (hS : S.Infinite) {j : ℕ}
    (hj : ∀ t ∈ S, t.2.card = j) : {x : ℕ → Bool | {t ∈ S | seg x t.1 ∉ t.2}.Finite}.Finite := by
  by_contra h
  obtain ⟨J, hJ, hc⟩ := Set.Infinite.exists_subset_card_eq h (j + 1)
  have hsep : ∀ᶠ l in atTop, ∀ x ∈ J, ∀ y ∈ J, x ≠ y → seg x l ≠ seg y l := by
    refine (Finset.eventually_all J).mpr fun x _ ↦ (Finset.eventually_all J).mpr fun y _ ↦ ?_
    by_cases hxy : x = y
    · exact .of_forall fun _ hn ↦ (hn hxy).elim
    · exact (eventually_seg_ne hxy).mono fun _ hl _ ↦ hl
  obtain ⟨L, hL⟩ := eventually_atTop.mp hsep
  obtain ⟨t, ht, hn⟩ := (hS.sdiff ((finite_length_lt L).union
    (J.finite_toSet.biUnion fun x hx ↦ hJ hx))).nonempty
  simp only [mem_union, mem_ofPred_eq, not_or, not_lt, mem_iUnion, not_exists, not_and,
    not_not] at hn
  have h1 : J.card ≤ t.2.card := Finset.card_le_card_of_injOn (fun x ↦ seg x t.1)
    (fun x hx ↦ hn.2 x hx ht) fun x hx y hy hxy ↦ by_contra fun hne ↦ hL _ hn.1 x hx y hy hne hxy
  rw [hj t ht, hc] at h1
  lia

/-- Countably many infinite sets of nodes are hit by one set `short x e`. -/
private theorem exists_short {X : Set (ℕ → Bool)} (hX : ¬X.Countable) (Y : ℕ → Set Node)
    (hY : ∀ m, (Y m).Infinite) :
    ∃ x ∈ X, ∃ g : ℕ → ℕ, ∀ e, g ≤ᶠ[atTop] e → ∀ m, (Y m ∩ short x e).Infinite := by
  classical
  let col (m j : ℕ) : Set Node := {t ∈ Y m | t.2.card = j}
  -- The points which pass through almost all nodes of an infinite column.
  let bad : Set (ℕ → Bool) :=
    ⋃ p : {p : ℕ × ℕ // (col p.1 p.2).Infinite},
      {x | {t ∈ col p.val.1 p.val.2 | seg x t.1 ∉ t.2}.Finite}
  have hbad : bad.Countable := countable_iUnion fun p ↦
    (finite_through p.property fun _ ht ↦ ht.2).countable
  obtain ⟨x, hx, hxb⟩ : ∃ x ∈ X, x ∉ bad := not_subset.mp fun h ↦ hX (hbad.mono h)
  -- A bound for the lengths in the finite columns.
  have hf (m j : ℕ) : ∃ b, (col m j).Finite → ∀ t ∈ col m j, t.1 ≤ b := by
    by_cases h : (col m j).Finite
    · obtain ⟨b, hb⟩ := (h.image Sigma.fst).bddAbove
      exact ⟨b, fun _ t ht ↦ hb (mem_image_of_mem _ ht)⟩
    · exact ⟨0, fun h' ↦ (h h').elim⟩
  choose f hf using hf
  obtain ⟨g, hg⟩ := exists_bound_sequence f
  refine ⟨x, hx, g, fun e he m ↦ ?_⟩
  by_cases h : ∃ j, (col m j).Infinite
  · obtain ⟨j, hj⟩ := h
    have h1 : {t ∈ col m j | seg x t.1 ∉ t.2}.Infinite := fun hfin ↦
      hxb (mem_iUnion.mpr ⟨⟨(m, j), hj⟩, hfin⟩)
    refine h1.mono ?_
    exact fun t ht ↦ ⟨ht.1.1, fun hs ↦ (ht.2 hs).elim⟩
  · push Not at h
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((hg m).trans he)
    refine ((hY m).sdiff ((finite_Iio N).biUnion fun j _ ↦ h j)).mono ?_
    refine fun t ht ↦ ⟨ht.1, fun _ ↦ ?_⟩
    have hlt : N ≤ t.2.card := le_of_not_gt fun hlt ↦
      ht.2 (mem_iUnion₂.mpr ⟨_, hlt, ht.1, rfl⟩)
    exact (hf m _ (h _) t ⟨ht.1, rfl⟩).trans (hN _ hlt)

/-- If `ℵ₁ < 𝔭` then `ℵ₁` points and a function `g` have an infinite set of nodes which is almost
disjoint from `short x e` for all these points `x` and all `e` almost below `g`. -/
private theorem exists_infinite_long {X : Set (ℕ → Bool)} (hX : #X = ℵ₁)
    (hp : ℵ₁ < pseudoIntersectionNumber) (g : ℕ → ℕ) :
    ∃ A : Set Node, A.Infinite ∧ ∀ x ∈ X, ∀ e, e ≤ᶠ[atTop] g → (A ∩ short x e).Finite := by
  classical
  have hι : #(X ⊕ ℕ) < pseudoIntersectionNumber := by
    rw [mk_sum, lift_id, lift_id, hX, mk_nat, add_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1)]
    exact hp
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber hι
    (Sum.elim (fun (x : X) (t : Node) ↦ seg x t.1 ∈ t.2 ∧ g t.2.card < t.1)
      fun m t ↦ m ≤ t.2.card) fun J ↦ by
    -- One node of large size contains finitely many given points.
    let F : Finset (ℕ → Bool) := J.toLeft.image Subtype.val
    let M : ℕ := F.card + J.toRight.sup id
    let l : ℕ := M + g M + 1
    have hM : M ≤ Fintype.card (Fin l → Bool) := by
      rw [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
      exact (Nat.lt_two_pow_self).le.trans (Nat.pow_le_pow_right two_pos (by lia))
    obtain ⟨T, hT, hc⟩ := Finset.exists_superset_card_eq (s := F.image fun x ↦ seg x l)
      (Finset.card_image_le.trans (Nat.le_add_right _ _)) hM
    refine ⟨⟨l, T⟩, ?_⟩
    rintro (x | m) hi
    · refine ⟨hT (Finset.mem_image_of_mem _ (Finset.mem_image_of_mem _
        (Finset.mem_toLeft.mpr hi))), ?_⟩
      change g T.card < l
      rw [hc]
      lia
    · change m ≤ T.card
      rw [hc]
      exact (Finset.le_sup (f := id) (Finset.mem_toRight.mpr hi)).trans (Nat.le_add_left _ _)
  have ht : Tendsto (fun n ↦ (u n).2.card) atTop atTop := tendsto_atTop.mpr fun m ↦ hu (.inr m)
  refine ⟨range u, fun hfin ↦ ?_, fun x hx e he ↦ ?_⟩
  · obtain ⟨b, hb⟩ := (hfin.image fun t : Node ↦ t.2.card).bddAbove
    obtain ⟨n, hn⟩ := (ht.eventually_gt_atTop b).exists
    exact hn.not_ge (hb (mem_image_of_mem _ (mem_range_self n)))
  · have h1 : ∀ᶠ n in atTop, u n ∉ short x e := by
      filter_upwards [hu (.inl ⟨x, hx⟩), ht.eventually he] with n h1 h2 h3
      exact (h2.trans_lt h1.2).not_ge (h3 h1.1)
    obtain ⟨N, hN⟩ := eventually_atTop.mp h1
    refine ((finite_Iio N).image u).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact mem_image_of_mem _ (lt_of_not_ge fun h ↦ hN n h hn)

end StringNode

open StringNode in
/-- **Towers and hitting families.** If `ℵ₁ < 𝔱` then some `ω`-hitting family of at most `𝔡` sets of
naturals has no hitting subfamily of size less than `𝔟`. -/
theorem exists_omegaHitting_forall_not_hitting (h : ℵ₁ < towerNumber) :
    ∃ H : Set (Set ℕ), #H ≤ dominatingNumber ∧ OmegaHitting H ∧
      ∀ G ⊆ H, #G < boundingNumber → ¬Hitting G := by
  have hp := aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber h
  obtain ⟨X, hX⟩ : ∃ X : Set (ℕ → Bool), #X = ℵ₁ :=
    le_mk_iff_exists_set.mp (by simpa using aleph_one_le_continuum)
  have hXc : ¬X.Countable := fun hc ↦ by
    have := le_aleph0_iff_set_countable.mpr hc
    rw [hX] at this
    exact (aleph0_lt_aleph_one.trans_le this).false
  obtain ⟨D, hD, hDc⟩ := exists_dominating_cardinal_eq
  obtain ⟨φ⟩ : Nonempty (ℕ ≃ Node) := nonempty_equiv_of_countable
  let E (p : X × D) : Set ℕ := φ ⁻¹' short p.1 p.2
  refine ⟨range E, mk_range_le.trans ?_, fun Y hY ↦ ?_, fun G hG hGc hh ↦ ?_⟩
  · rw [mk_prod, lift_id, lift_id, hX, hDc]
    exact mul_le_of_le (aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber)
      (aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber) le_rfl
  · obtain ⟨x, hx, g, hg⟩ := exists_short hXc (fun m ↦ φ '' Y m) fun m ↦
      (hY m).image φ.injective.injOn
    obtain ⟨e, he, hge⟩ := hD g
    refine ⟨_, ⟨(⟨x, hx⟩, ⟨e, he⟩), rfl⟩, fun m ↦ ?_⟩
    refine Infinite.of_image φ ?_
    rw [image_inter_preimage]
    exact hg e hge m
  · choose p hp' using fun B : G ↦ hG B.property
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
      (mk_range_le.trans_lt hGc : #(range fun B : G ↦ ((p B).2 : ℕ → ℕ)) < _)
    obtain ⟨A, hA, hAs⟩ := exists_infinite_long hX hp g
    obtain ⟨B, hB, hAB⟩ := hh (φ ⁻¹' A) (hA.preimage (by simp))
    refine hAB ?_
    have h1 := hAs _ (p ⟨B, hB⟩).1.property _ (hg _ ⟨⟨B, hB⟩, rfl⟩)
    have h2 : E (p ⟨B, hB⟩) = B := hp' ⟨B, hB⟩
    rw [← h2, ← preimage_inter]
    exact h1.preimage φ.injective.injOn

/-- If `𝔟 = 𝔡` and some `ω`-hitting family of at most `𝔟` sets has no hitting subfamily of size
less than `𝔟`, then some countable space has the property `α₂` but not `α₁`. -/
theorem exists_two_not_one_of_omegaHitting (hbd : boundingNumber = dominatingNumber)
    {H : Set (Set ℕ)} (hc : #H ≤ boundingNumber) (hω : OmegaHitting H)
    (hG : ∀ G ⊆ H, #G < boundingNumber → ¬Hitting G) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  obtain ⟨B₀, hB₀, -⟩ := hω (fun _ ↦ univ) fun _ ↦ infinite_univ
  have : Nonempty H := ⟨⟨B₀, hB₀⟩⟩
  obtain ⟨f, hf⟩ : ∃ f : BoundingIndex → H, Function.Surjective f := by
    obtain ⟨g⟩ := hc.trans_eq cardinal_boundingIndex.symm
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  refine exists_two_not_one_of_hitting_list hbd (fun b ↦ f b) (fun Y hY ↦ ?_) fun a ↦ ?_
  · obtain ⟨B, hB, h⟩ := hω Y hY
    obtain ⟨b, hb⟩ := hf ⟨B, hB⟩
    exact ⟨b, fun i ↦ by simpa only [hb] using h i⟩
  · have := hG ((fun b ↦ (f b : Set ℕ)) '' Iio a) (by rintro _ ⟨b, -, rfl⟩; exact (f b).property)
      (mk_image_le.trans_lt (cardinal_initial_boundingIndex a))
    unfold Hitting at this
    push Not at this
    obtain ⟨A, hA, h⟩ := this
    exact ⟨A, hA, fun b hb ↦ not_infinite.mp fun hi ↦ by simpa [hi] using h _ ⟨b, hb, rfl⟩⟩

/-- **If `ℵ₁ < 𝔱` then some countable space has the property `α₂` but not `α₁`.** -/
theorem exists_two_not_one_of_lt_towerNumber (h : ℵ₁ < towerNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with hbd | hlt
  · obtain ⟨H, hc, hω, hG⟩ := exists_omegaHitting_forall_not_hitting h
    exact exists_two_not_one_of_omegaHitting hbd (hc.trans hbd.ge) hω hG
  · exact exists_two_not_one_of_boundingNumber_lt hlt

end TopologyByExample.Alpha
