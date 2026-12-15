/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RankedCube
import TopologyByExample.Cardinals.BranchCubeSize

/-!
# Size, density, weight, cellularity and character of the ranked cube

Any two basic neighbourhoods whose cube opens meet also meet in a common
layer. This transfers countable cellularity from the cube, even though
every dense set must meet arbitrarily late layers. The character remains
that of the cube, as witnessed by the all-zero point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

variable {κ : Cardinal.{0}} (s : Scheme κ)

/-- The additional layers already account for the full cardinality. -/
theorem mk_point (hκ : ℵ₀ ≤ κ) : #(Point s) = Order.succ κ := by
  have : Infinite s.J := aleph0_le_mk_iff.mp (hκ.trans_eq s.mk_j.symm)
  let e : Point s ≃ BranchCube.finSupp s.J ⊕ s.Z :=
    ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_sum, lift_id, lift_id, s.mk_z]
  exact Cardinal.add_eq_right (hκ.trans (Order.le_succ κ))
    (((BranchCube.mk_finSupp_le s.J).trans_eq s.mk_j).trans (Order.le_succ κ))

/-- A scheme on infinitely many coordinates gives an infinite space. -/
theorem infinite (hκ : ℵ₀ ≤ κ) : Infinite (Point s) :=
  aleph0_le_mk_iff.mp ((hκ.trans (Order.le_succ κ)).trans_eq (mk_point s hκ).symm)

/-- The floored size is the successor of the number of coordinates. -/
theorem card_eq (hκ : ℵ₀ ≤ κ) : card (Point s) = Order.succ κ := by
  have := infinite s hκ
  rw [card_eq_mk, mk_point s hκ]

/-- Replace the bottom rank with any fixed layer when taking upper bounds. -/
private noncomputable def layer (x : Point s) : SuccOrdIdx κ :=
  (rank x).unbotD (ofOrd κ.ord (ord_strictMono (Order.lt_succ κ)))

private theorem rank_le_layer (x : Point s) : rank x ≤ ↑(layer s x) :=
  WithBot.le_coe_unbotD _ _

/-- Every set of at most `κ` points misses a nonempty open tail. -/
theorem density_eq (hκ : ℵ₀ ≤ κ) : density (Point s) = Order.succ κ := by
  refine le_antisymm ((density_le_card _).trans_eq (card_eq s hκ)) ?_
  by_contra! hlt
  obtain ⟨D, hD, hcard⟩ := exists_dense_mk_le_density (Point s)
  have hsmall : #(layer s '' D) ≤ κ :=
    mk_image_le.trans (hcard.trans (Order.lt_succ_iff.mp hlt))
  obtain ⟨γ, hγ⟩ := exists_strict_upper_bound_succOrdIdx hκ hsmall
  obtain ⟨z, hz, _⟩ := s.hits univ isOpen_univ univ_nonempty γ
  obtain ⟨x, hx, hxD⟩ := dense_iff_inter_open.mp hD _
    (isOpen_tail_inter (s := s) γ isOpen_univ)
    ⟨⟨.inr z⟩, by simp [hz]⟩
  exact (not_lt.mpr (WithBot.coe_le_coe.mp (hx.1.trans (rank_le_layer s x))))
    (hγ _ ⟨x, hxD, rfl⟩)

/-- A common layer witnesses every intersection of two underlying cube opens. -/
theorem cellularity_eq : cellularity (Point s) = ℵ₀ := by
  refine le_antisymm ((cellularity_le_iff le_rfl).mpr ?_) (aleph0_le_cellularity _)
  intro U hopen hdisj
  have hchoose : ∀ u : U, ∃ (α : SuccOrdIdx κ) (V : Set (s.J → Bool)),
      IsOpen V ∧ V.Nonempty ∧ ∀ z : s.Z, α ≤ s.stage z → s.code z ∈ V →
        (⟨.inr z⟩ : Point s) ∈ u.val := by
    intro u
    obtain ⟨x, hx⟩ := (hopen u.val u.property).2
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hopen u.val u.property).1 x hx
    exact ⟨layer s x, V, hV, ⟨eval x, hxV⟩, fun z hz h ↦
      hsub ⟨.inr z⟩ ((rank_le_layer s x).trans (WithBot.coe_le_coe.mpr hz)) h⟩
  choose α V hV hne hsub using hchoose
  have hd (u v : U) (huv : u ≠ v) : Disjoint (V u) (V v) := by
    refine Set.disjoint_left.mpr fun p hp hq ↦ ?_
    obtain ⟨z, hz, hzu, hzv⟩ :=
      s.hits _ ((hV u).inter (hV v)) ⟨p, hp, hq⟩ (max (α u) (α v))
    have h := hdisj u.property v.property (fun h ↦ huv (Subtype.ext h))
    exact Set.disjoint_left.mp h (hsub u z (hz ▸ le_max_left _ _) hzu)
      (hsub v z (hz ▸ le_max_right _ _) hzv)
  have hinj : Function.Injective V := by
    intro u v h
    by_contra huv
    obtain ⟨p, hp⟩ := hne u
    exact Set.disjoint_left.mp (hd u v huv) hp (h ▸ hp)
  have e : (s.J → Bool) ≃ₜ CantorCube (#s.J) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (outMkEquiv (α := s.J)).symm
  rw [← mk_range_eq V hinj, ← CantorCube.cellularity_eq (#s.J), ← cellularity_homeomorph e]
  refine mk_le_cellularity ?_ ?_
  · rintro _ ⟨u, rfl⟩
    exact ⟨hV u, hne u⟩
  · rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ h
    exact hd u v (fun he ↦ h (congrArg V he))

/-- Intersect a cube local base with the tail at the point. -/
theorem character_le (hκ : ℵ₀ ≤ κ) : character (Point s) ≤ κ := by
  have e : (s.J → Bool) ≃ₜ CantorCube (#s.J) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (outMkEquiv (α := s.J)).symm
  have hχ : character (s.J → Bool) = κ := by
    rw [character_homeomorph e, s.mk_j, CantorCube.character_eq hκ]
  rw [character_le_iff hκ]
  intro x
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (eval x)
  let f (b : Set (s.J → Bool)) := {y : Point s | rank x ≤ rank y ∧ eval y ∈ b}
  refine ⟨f '' B, ?_, ?_, mk_image_le.trans ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact ⟨isOpen_tail_inter _ (hopen b hb).1, le_rfl, (hopen b hb).2⟩
  · intro U hU hxU
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨b, hb, hbV⟩ := hbase V hV hxV
    exact ⟨f b, ⟨b, hb, rfl⟩, fun y hy ↦ hsub y hy.1 (hbV hy.2)⟩
  · exact hcard.le.trans ((localCharacter_le_character _).trans_eq hχ)

/-- Every local base at zero collectively controls every coordinate. -/
theorem character_eq (hκ : ℵ₀ ≤ κ) : character (Point s) = κ := by
  classical
  refine le_antisymm (character_le s hκ) ?_
  let x : Point s := ⟨.inl ⟨fun _ ↦ false, by simp [BranchCube.finSupp]⟩⟩
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have hcyl : ∀ b : B, ∃ F : Finset s.J, ∀ y : Point s,
      (∀ j ∈ F, eval y j = false) → y ∈ b.val := by
    intro b
    obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hopen b.val b.property).1 x
      (hopen b.val b.property).2
    obtain ⟨F, t, ht, hF⟩ := isOpen_pi_iff.mp hV (eval x) hxV
    refine ⟨F, fun y hy ↦ hsub y bot_le (hF fun j hj ↦ ?_)⟩
    rw [hy j hj]
    exact (ht j hj).2
  choose F hF using hcyl
  have hcov : (univ : Set s.J) ⊆ ⋃ b : B, (F b : Set s.J) := by
    intro i _
    have hU : IsOpen {y : Point s | eval y i = false} :=
      ((isOpen_discrete ({false} : Set Bool)).preimage
        (continuous_apply i : Continuous fun f : s.J → Bool ↦ f i)).preimage continuous_eval
    obtain ⟨b, hb, hsub⟩ := hbase _ hU rfl
    refine mem_iUnion.mpr ⟨⟨b, hb⟩, ?_⟩
    by_contra hi
    let y : Point s := ⟨.inl ⟨fun j ↦ decide (j = i), by simp [BranchCube.finSupp]⟩⟩
    have hy : y ∈ b := hF ⟨b, hb⟩ y fun j hj ↦ by
      have hji : j ≠ i := fun h ↦ hi (h ▸ hj)
      simp [y, hji]
    have hbad : eval y i = false := hsub hy
    simp [y] at hbad
  calc
    κ = #(univ : Set s.J) := by rw [mk_univ, s.mk_j]
    _ ≤ #(⋃ b : B, (F b : Set s.J)) := mk_le_mk_of_subset hcov
    _ ≤ #B * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun b ↦ (lt_aleph0_of_finite _).le))
    _ ≤ character (Point s) * ℵ₀ :=
      mul_le_mul' (hcard.le.trans (localCharacter_le_character x)) le_rfl
    _ = character (Point s) := Cardinal.mul_eq_left (aleph0_le_character _)
      (aleph0_le_character _) aleph0_ne_zero

/-- The lower bound from density coincides with the local-base upper bound. -/
theorem weight_eq (hκ : ℵ₀ ≤ κ) : weight (Point s) = Order.succ κ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq s hκ).ge.trans (density_le_weight _))
  rw [card_eq s hκ, character_eq s hκ, max_eq_left (Order.le_succ κ)]

end TopologyByExample.Cardinals.RankedCube
