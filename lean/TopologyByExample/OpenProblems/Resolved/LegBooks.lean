/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NoIrreducible
public import TopologyByExample.OpenProblems.Resolved.BookCenters
import all TopologyByExample.OpenProblems.Resolved.BookCenters
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import TopologyByExample.OpenProblems.Resolved.TriodBooks
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# Books in symmetric products of fans

Consider disjoint finite fans in a space `X`, and the finite sets which lie in the union of the
fans. A set with `m + 1` points which contains the centre of a fan with at least three legs is
the centre of an `(m+1)`-dimensional book formed by such sets (`isBookCenter_legs`), and these sets
are dense in the family of all sets which contain the centre of the fan
(`exists_mem_nhds_ncard`). If `F_{m+1}(ℝ)` embeds in `ℝᵐ⁺¹`, then a set near the centres which does
not contain the centre of a fan with at least three legs is not the centre of such a book
(`not_isBookCenter_legs`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {m c : ℕ}

/-- The initial parts of the legs. -/
@[expose] public def shortLegs {k : Fin c → ℕ} (ℓ : ∀ j, Fin (k j) → ℝ → X) : Set X :=
  {y | ∃ j i t, 0 ≤ t ∧ t < 1 ∧ ℓ j i t = y}

/-- The closed initial parts of the legs. -/
@[expose] public def closedLegs {k : Fin c → ℕ} (ℓ : ∀ j, Fin (k j) → ℝ → X) : Set X :=
  {y | ∃ j i t, 0 ≤ t ∧ t ≤ 1 ∧ ℓ j i t = y}

/-- The parameter of an arc extends to a continuous function. -/
theorem exists_parameter [T2Space X] [NormalSpace X] {J : ℝ → X} (hJ : Continuous J)
    (hi : Function.Injective J) :
    ∃ φ : X → ℝ, Continuous φ ∧ ∀ t ∈ Icc (-1 : ℝ) 1, φ (J t) = t := by
  have : CompactSpace (Icc (-1 : ℝ) 1) := isCompact_iff_compactSpace.1 isCompact_Icc
  have h1 : IsClosedEmbedding fun t : Icc (-1 : ℝ) 1 ↦ J t :=
    (hJ.comp continuous_subtypeVal).isClosedEmbedding (hi.comp Subtype.val_injective)
  obtain ⟨φ, hφ⟩ := ContinuousMap.exists_extension h1 ⟨((↑) : Icc (-1 : ℝ) 1 → ℝ),
    continuous_subtypeVal⟩
  exact ⟨φ, φ.continuous, fun t ht ↦ DFunLike.congr_fun hφ ⟨t, ht⟩⟩

/-- Near a point which is not the centre of a fan with at least three legs the fans form an arc. -/
public theorem exists_leg_line [T2Space X] {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin c → X} (h : IsFanSystem ℓ x) {b : X} (hb : b ∈ shortLegs ℓ)
    (hbv : ∀ j, IsVertex (x j) → x j ≠ b) :
    ∃ (V : Set X) (J : ℝ → X), IsOpen V ∧ b ∈ V ∧ Continuous J ∧
      Function.Injective J ∧ closedLegs ℓ ∩ V ⊆ J '' Icc (-1) 1 := by
  obtain ⟨U, hU, hℓU, hd⟩ := h.sep
  have hclosed : ∀ j i, IsClosed (ℓ j i '' Icc 0 1) := fun j i ↦
    (isCompact_Icc.image ((h.fan j).continuous i)).isClosed
  obtain ⟨j, i, t, ht0, ht1, rfl⟩ := hb
  have hk := h.two j
  obtain ⟨i', hi'⟩ : ∃ i', i ≠ i' := by
    have : Nontrivial (Fin (k j)) := Fin.nontrivial_iff_two_le.2 hk
    obtain ⟨i', hi'⟩ := exists_ne i
    exact ⟨i', hi'.symm⟩
  have hJ := (h.fan j).isArcAt hi'
  have hpos : ∀ s, 0 ≤ s → s ≤ 1 → ℓ j i s ∈ fanArc (ℓ j) i i' '' Icc (-1) 1 := fun s hs hs1 ↦
    ⟨s, ⟨by linarith, hs1⟩, fanArc_of_nonneg hs⟩
  have hneg : ∀ s, 0 ≤ s → s ≤ 1 → ℓ j i' s ∈ fanArc (ℓ j) i i' '' Icc (-1) 1 := fun s hs hs1 ↦
    ⟨-s, ⟨by linarith, by linarith⟩, (h.fan j).fanArc_neg hs⟩
  rcases ht0.eq_or_lt with rfl | ht0
  · -- the centre of a fan with two legs
    have hk3 : ¬ 3 ≤ k j := fun hk3 ↦ hbv j ((h.fan j).isVertex hk3) ((h.fan j).zero i).symm
    refine ⟨U j, _, hU j, hℓU j i 0, hJ.continuous, hJ.inj, ?_⟩
    rintro _ ⟨⟨j', a, s, hs, hs1, rfl⟩, hy⟩
    have hjj : j' = j := by
      by_contra hjj
      exact disjoint_left.1 (hd j' j hjj) (hℓU j' a s) hy
    subst hjj
    by_cases ha : a = i
    · rw [ha]
      exact hpos s hs hs1
    · have ha' : a = i' := by
        have h1 : (a : ℕ) ≠ i := fun h ↦ ha (Fin.ext h)
        have h2 : (i : ℕ) ≠ i' := fun h ↦ hi' (Fin.ext h)
        have := a.isLt
        have := i.isLt
        have := i'.isLt
        ext
        omega
      rw [ha']
      exact hneg s hs hs1
  · -- an inner point of a leg
    refine ⟨U j ∩ (⋃ a ∈ {a | a ≠ i}, ℓ j a '' Icc 0 1)ᶜ, _, (hU j).inter
      ((toFinite {a | a ≠ i}).isClosed_biUnion fun a _ ↦ hclosed j a).isOpen_compl,
      ⟨hℓU j i t, ?_⟩, hJ.continuous, hJ.inj, ?_⟩
    · intro h1
      obtain ⟨a, ha, s, hs, hst⟩ := mem_iUnion₂.1 h1
      have h2 := (h.fan j).inj _ _ _ _ hs.1 ht0.le hst
      rcases h2.2 with h3 | h3
      · exact ha h3
      · linarith [h2.1]
    · rintro _ ⟨⟨j', a, s, hs, hs1, rfl⟩, hy, hy'⟩
      have hjj : j' = j := by
        by_contra hjj
        exact disjoint_left.1 (hd j' j hjj) (hℓU j' a s) hy
      subst hjj
      by_cases ha : a = i
      · rw [ha]
        exact hpos s hs hs1
      · exact (hy' (mem_iUnion₂.2 ⟨a, ha, s, ⟨hs, hs1⟩, rfl⟩)).elim

/-- Sets near the centres which do not contain vertices are not centres of books. -/
public theorem not_isBookCenter_legs [T2Space X] [NormalSpace X] (hR : LineEmbeds m)
    {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} {x : Fin c → X} (h : IsFanSystem ℓ x)
    {B : SymmetricProductSpace X (m + 1)} (hB : pts B ⊆ shortLegs ℓ)
    (hBv : ∀ j, IsVertex (x j) → x j ∉ pts B) :
    ¬ IsBookCenter m {B' | pts B' ⊆ closedLegs ℓ} B := by
  obtain ⟨O, hO, hOd⟩ := (pts_finite B).t2_separation
  have key : ∀ b : pts B, ∃ (V : Set X) (J : ℝ → X), IsOpen V ∧ b.val ∈ V ∧ Continuous J ∧
      Function.Injective J ∧ closedLegs ℓ ∩ V ⊆ J '' Icc (-1) 1 := fun b ↦
    exists_leg_line h (hB b.property) fun j hj hjb ↦ hBv j hj (hjb ▸ b.property)
  choose V J hV hbV hJ hJi hVJ using key
  choose φ hφ hφJ using fun b ↦ exists_parameter (hJ b) (hJi b)
  intro hbook
  have h1 : {B' : SymmetricProductSpace X (m + 1) | pts B' ⊆ ⋃ b : pts B, V b ∩ O b} ∈ 𝓝 B :=
    (isOpen_subset (isOpen_iUnion fun b : pts B ↦ (hV b).inter (hO b).2)).mem_nhds
      (show pts B ⊆ ⋃ b : pts B, V b ∩ O b from
        fun b hb ↦ mem_iUnion.2 ⟨⟨b, hb⟩, hbV ⟨b, hb⟩, (hO b).1⟩)
  refine not_isBookCenter_arcs hR (pts_finite B) (V := fun b ↦ V b ∩ O b)
    (J := fun b ↦ J b '' Icc (-1) 1) (φ := φ) (fun b ↦ (hV b).inter (hO b).2)
    (fun a b hab ↦ (hOd a.property b.property fun h ↦ hab (Subtype.ext h)).mono
      inter_subset_right inter_subset_right) hφ (fun b ↦ ?_) B ((hbook.inter_nhds h1).mono ?_)
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
    rw [hφJ b s hs, hφJ b t ht] at hst
    rw [hst]
  · rintro B' ⟨h2, h3⟩ y hy
    obtain ⟨b, hyb⟩ := mem_iUnion.1 (h3 hy)
    exact mem_iUnion.2 ⟨b, hVJ b ⟨h2 hy, hyb.1⟩, hyb⟩

/-- The sets with `m + 1` points which contain the centre of a fan with at least three legs are
centres of books. -/
public theorem isBookCenter_legs [T2Space X] {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin c → X} (h : IsFanSystem ℓ x) {j₀ : Fin c} (hv : IsVertex (x j₀))
    {B : SymmetricProductSpace X (m + 1)} (hB : pts B ⊆ ⋃ j, legs (ℓ j))
    (hBc : (pts B).ncard = m + 1) (hj : x j₀ ∈ pts B) :
    IsBookCenter m {B' | pts B' ⊆ ⋃ j, legs (ℓ j)} B := by
  classical
  let Z : Set X := ⋃ j, legs (ℓ j)
  have hmem : ∀ j i t, 0 ≤ t → ℓ j i t ∈ Z := fun j i t ht ↦ mem_iUnion.2 ⟨j, i, t, ht, rfl⟩
  have hk := h.three j₀ hv
  let r : Z := ⟨x j₀, hB hj⟩
  have hr : IsVertex r := by
    refine ⟨fun i s ↦ ⟨ℓ j₀ (Fin.castLE hk i) s, hmem _ _ _ s.property.1⟩, fun i ↦
      (((h.fan j₀).continuous _).comp continuous_subtypeVal).subtype_mk _, fun i s t hst ↦
      Subtype.ext ((h.fan j₀).inj _ _ _ _ s.property.1 t.property.1 (congrArg Subtype.val hst)).1,
      fun i ↦ Subtype.ext ((h.fan j₀).zero _), fun i j s t hst ↦
      (((h.fan j₀).inj _ _ _ _ s.property.1 t.property.1 (congrArg Subtype.val hst)).2).imp
        (fun h1 ↦ Fin.castLE_injective hk h1) fun h1 ↦ Subtype.ext h1⟩
  have hinner : ∀ z : Z, IsInner z := by
    rintro ⟨z, hz⟩
    obtain ⟨j, i, t, ht, rfl⟩ := mem_iUnion.1 hz
    rcases ht.eq_or_lt with rfl | ht'
    · obtain ⟨i', hi'⟩ : ∃ i', i ≠ i' := by
        have : Nontrivial (Fin (k j)) := Fin.nontrivial_iff_two_le.2 (h.two j)
        obtain ⟨i', hi'⟩ := exists_ne i
        exact ⟨i', hi'.symm⟩
      have hJ := (h.fan j).isArcAt hi'
      have hJZ : ∀ u, fanArc (ℓ j) i i' u ∈ Z := fun u ↦ by
        rcases le_total 0 u with hu | hu
        · rw [fanArc_of_nonneg hu]
          exact hmem _ _ _ hu
        · rw [← neg_neg u, (h.fan j).fanArc_neg (neg_nonneg.2 hu)]
          exact hmem _ _ _ (neg_nonneg.2 hu)
      exact ⟨fun u ↦ ⟨fanArc (ℓ j) i i' u, hJZ u⟩, hJ.continuous.subtype_mk _, fun u _ v _ huv ↦
        hJ.inj (congrArg Subtype.val huv), Subtype.ext (fanArc_of_nonneg le_rfl)⟩
    · have hc : Continuous fun u : ℝ ↦ ℓ j i |t * (1 + u / 2)| :=
        ((h.fan j).continuous i).comp (by fun_prop)
      refine ⟨fun u ↦ ⟨ℓ j i |t * (1 + u / 2)|, hmem _ _ _ (abs_nonneg _)⟩, hc.subtype_mk _,
        fun u hu v hv huv ↦ ?_, Subtype.ext ?_⟩
      · have h1 := ((h.fan j).inj _ _ _ _ (abs_nonneg _) (abs_nonneg _)
          (congrArg Subtype.val huv)).1
        have hpos : ∀ w ∈ Icc (-1 : ℝ) 1, 0 ≤ t * (1 + w / 2) := fun w hw ↦
          mul_nonneg ht (by linarith [hw.1])
        rw [abs_of_nonneg (hpos u hu), abs_of_nonneg (hpos v hv)] at h1
        linarith [mul_left_cancel₀ ht'.ne' h1]
      · dsimp only
        rw [zero_div, add_zero, mul_one, abs_of_pos ht']
  -- the other points
  have h1 : (pts B \ {x j₀}).ncard = m := by
    rw [ncard_sdiff_singleton_of_mem hj, hBc]
    rfl
  have := ((pts_finite B).subset (sdiff_subset (t := {x j₀}))).to_subtype
  obtain ⟨e⟩ : Nonempty (Fin m ≃ (pts B \ {x j₀} : Set X)) :=
    ⟨(Finite.equivFinOfCardEq (by rw [Nat.card_coe_set_eq, h1])).symm⟩
  have h2 := isBookCenter_tuple hr (x := fun i ↦ (⟨e i, hB (e i).property.1⟩ : Z))
    (fun i ↦ hinner _) (fun i i' hii ↦ e.injective (Subtype.ext (by
      have h3 := congrArg Subtype.val hii
      exact h3)))
    fun i hi ↦ (e i).property.2 (congrArg Subtype.val hi)
  have h3 := h2.map (ψ := fun C ↦ images C Subtype.val)
    (continuous_map continuous_subtypeVal).continuousOn fun C _ C' _ hCC ↦
      pts_injective (Subtype.val_injective.image_injective (congrArg pts hCC))
  have h4 : images (tuple (Fin.cons r fun i ↦ (⟨e i, hB (e i).property.1⟩ : Z) :
      Fin (m + 1) → Z)) Subtype.val = B := pts_injective (by
    rw [pts_images, pts_tuple, Fin.range_cons, image_insert_eq, ← range_comp]
    have h5 : range (Subtype.val ∘ fun i ↦ (⟨e i, hB (e i).property.1⟩ : Z)) =
        pts B \ {x j₀} := by
      change range (fun i ↦ (e i : X)) = _
      rw [range_comp' Subtype.val e, e.range_eq_univ, image_univ, Subtype.range_coe]
    rw [h5, insert_sdiff_singleton]
    exact insert_eq_of_mem hj)
  rw [h4] at h3
  refine h3.mono ?_
  rintro _ ⟨C, -, rfl⟩ y hy
  obtain ⟨z, -, rfl⟩ := hy
  exact z.property

/-- Every set which contains the centre of a fan is a limit of such sets with `m + 1` points. -/
public theorem exists_mem_nhds_ncard [T1Space X] {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin c → X} (h : IsFanSystem ℓ x) {j₀ : Fin c} {B : SymmetricProductSpace X (m + 1)}
    (hB : pts B ⊆ ⋃ j, legs (ℓ j)) (hj : x j₀ ∈ pts B) {N : Set (SymmetricProductSpace X (m + 1))}
    (hN : N ∈ 𝓝 B) : ∃ B' ∈ N, pts B' ⊆ ⋃ j, legs (ℓ j) ∧ x j₀ ∈ pts B' ∧
      (pts B').ncard = m + 1 := by
  classical
  obtain ⟨U, -, hℓU, hd⟩ := h.sep
  -- the other points
  obtain ⟨y, hy⟩ : ∃ y : Fin m → X, range (Fin.cons (x j₀) y : Fin (m + 1) → X) = pts B := by
    obtain ⟨v, hv⟩ := exists_range_eq (pts_finite B) (pts_nonempty B) (pts_ncard B)
    obtain ⟨i, hi⟩ := hv.symm.subset hj
    refine ⟨fun l ↦ (v ∘ Equiv.swap 0 i) l.succ, ?_⟩
    have h1 : (Fin.cons (x j₀) fun l ↦ (v ∘ Equiv.swap 0 i) l.succ : Fin (m + 1) → X) =
        v ∘ Equiv.swap 0 i := by
      funext l
      induction l using Fin.cases with
      | zero => simp [hi]
      | succ l => rfl
    rw [h1, (Equiv.swap 0 i).surjective.range_comp, hv]
  have hyB : ∀ l, y l ∈ pts B := fun l ↦ hy ▸ ⟨l.succ, rfl⟩
  choose a i t ht hyt using fun l ↦ mem_iUnion.1 (hB (hyB l))
  let p : ℝ → Fin m → ℝ := fun η l ↦ t l + ((l : ℕ) + 1) * η
  let w : ℝ → Fin (m + 1) → X := fun η ↦ Fin.cons (x j₀) fun l ↦ ℓ (a l) (i l) (p η l)
  have hw : Continuous w := continuous_pi fun l ↦ by
    induction l using Fin.cases with
    | zero => exact continuous_const
    | succ l => exact ((h.fan _).continuous _).comp (by fun_prop)
  have hw0 : tuple (w 0) = B := pts_injective (by
    have h1 : (fun l ↦ ℓ (a l) (i l) (p 0 l)) = y := funext fun l ↦ by
      rw [← hyt l]
      simp only [p, mul_zero, add_zero]
    rw [pts_tuple, ← hy, ← h1])
  have h1 : ∀ᶠ η in 𝓝[>] (0 : ℝ), tuple (w η) ∈ N := nhdsWithin_le_nhds
    ((continuous_tuple.comp hw).continuousAt.preimage_mem_nhds (by
      rw [Function.comp_apply, hw0]
      exact hN))
  have h2 : ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ l l', l ≠ l' → p η l ≠ p η l' := by
    refine eventually_all.2 fun l ↦ eventually_all.2 fun l' ↦ ?_
    by_cases hll : l = l'
    · exact Eventually.of_forall fun η h ↦ absurd hll h
    have hll' : ((l : ℕ) : ℝ) - (l' : ℕ) ≠ 0 := sub_ne_zero.2
      fun h ↦ hll (Fin.ext (Nat.cast_injective h))
    have h3 : ∀ᶠ η in 𝓝[>] (0 : ℝ), η ≠ (t l' - t l) / (((l : ℕ) : ℝ) - (l' : ℕ)) := by
      by_cases h4 : (t l' - t l) / (((l : ℕ) : ℝ) - (l' : ℕ)) = 0
      · rw [h4]
        filter_upwards [self_mem_nhdsWithin] with η hη
        exact (show (0 : ℝ) < η from hη).ne'
      · exact nhdsWithin_le_nhds (isOpen_ne.mem_nhds (Ne.symm h4))
    filter_upwards [h3] with η hη _ h4
    refine hη ((eq_div_iff hll').2 ?_)
    simp only [p] at h4
    linarith
  obtain ⟨η, ⟨h3, h4⟩, h5⟩ := ((h1.and h2).and self_mem_nhdsWithin).exists
  have hη : (0 : ℝ) < η := h5
  have hp : ∀ l, 0 < p η l := fun l ↦ by
    have := ht l
    change 0 < t l + ((l : ℕ) + 1) * η
    positivity
  have hinj : Function.Injective (w η) := by
    refine Fin.cons_injective_iff.2 ⟨?_, fun l l' hll ↦ ?_⟩
    · rintro ⟨l, hl⟩
      have h6 : a l = j₀ := by
        by_contra h6
        exact disjoint_left.1 (hd _ _ h6) (hℓU (a l) (i l) (p η l)) (by
          dsimp only at hl
          rw [hl, ← (h.fan j₀).zero ⟨0, by have := h.two j₀; omega⟩]
          exact hℓU _ _ _)
      dsimp only at hl
      rw [← h6, ← (h.fan (a l)).zero (i l)] at hl
      exact (hp l).ne' ((h.fan _).inj _ _ _ _ (hp l).le le_rfl hl).1
    · by_contra h6
      have h7 : a l = a l' := by
        by_contra h7
        exact disjoint_left.1 (hd _ _ h7) (hℓU (a l) (i l) (p η l)) (by
          dsimp only at hll
          rw [hll]
          exact hℓU _ _ _)
      dsimp only at hll
      have h8 : ∀ (j : Fin c) (i' : Fin (k j)), a l = j → ℓ (a l) (i l) (p η l) = ℓ j i' (p η l') →
          p η l = p η l' := by
        rintro j i' rfl h9
        exact ((h.fan _).inj _ _ _ _ (hp l).le (hp l').le h9).1
      exact h4 l l' h6 (h8 _ _ h7 hll)
  refine ⟨tuple (w η), h3, ?_, ⟨0, rfl⟩, ?_⟩
  · rw [pts_tuple]
    rintro _ ⟨l, rfl⟩
    induction l using Fin.cases with
    | zero => exact hB hj
    | succ l => exact mem_iUnion.2 ⟨a l, i l, p η l, (hp l).le, rfl⟩
  · rw [pts_tuple, ← image_univ, ncard_image_of_injective _ hinj, ncard_univ,
      Nat.card_eq_fintype_card, Fintype.card_fin]

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
