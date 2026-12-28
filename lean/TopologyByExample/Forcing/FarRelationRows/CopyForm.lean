/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
public import TopologyByExample.Forcing.FarRelationRows.ProperFormula
public import TopologyByExample.Forcing.FarRelationRows.SmallCode

/-!
# A formula for copies of a poset

One formula says that an order `r` is a copy of a poset, and that the copy satisfies the isomorphism
condition or is totally proper if the poset has this property. Each poset of small conditions has
such a copy on the pairs of ordinals below `ω₂` if `2^ℵ₁ ≤ ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration CanjarIteration NamedOrder RowHitting

/-- The set `R` is the field of the order `r`. -/
def FieldF (T : Set ZFSet.{u}) (r R : ZFSet.{u}) : Prop := ∀ x ∈ T, x ∈ R ↔ ZFSet.pair x x ∈ r

/-- The function `π` shows that the order `r` on `R` is a copy of the order `le` on `P`. -/
def MapsF (R r P le π : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc R P π ∧ (∀ q ∈ P, ∃ a ∈ R, ZFSet.pair a q ∈ π) ∧
    ∀ a ∈ R, ∀ b ∈ R, ∀ q ∈ P, ∀ q' ∈ P, ZFSet.pair a q ∈ π → ZFSet.pair b q' ∈ π →
      (ZFSet.pair a b ∈ r ↔ ZFSet.pair q q' ∈ le)

/-- The order `r` is a copy of the order `le` on `P`, which inherits two properties. -/
def CopyF (T : Set ZFSet.{u}) (r P le : ZFSet.{u}) : Prop :=
  ∃ R ∈ T, FieldF T r R ∧ (∃ π ∈ T, MapsF R r P le π) ∧ (PicF T P le → PicF T R r) ∧
    (TotF T P le → TotF T R r)

theorem pure_fieldF (r R : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ FieldF T (ρ r) (ρ R) := by
  unfold FieldF
  exact pure_all ((PureDelta0.mem 0 (R + 1)).toPureFormula.iff
    (PureDelta0.pair_mem 0 0 (r + 1)).toPureFormula)

/-- The formula for copies is uniform. -/
theorem pure_copyF (r P le : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ CopyF T (ρ r) (ρ P) (ρ le) := by
  unfold CopyF
  refine pure_ex (.and (pure_fieldF (r + 1) 0) (.and (pure_ex ?_) (.and
    ((pure_picF (P + 1) (le + 1)).imp (pure_picF 0 (r + 1)))
      ((pure_totF (P + 1) (le + 1)).imp (pure_totF 0 (r + 1))))))
  unfold MapsF
  refine .and (PureDelta0.isFunc 1 (P + 2) 0).toPureFormula (.and ?_ ?_)
  · pure_terms
  · exact pure_ball 1 (pure_ball 2 (pure_ball (P + 4) (pure_ball (P + 5) (.imp
      (PureDelta0.pair_mem 3 1 4).toPureFormula (.imp (PureDelta0.pair_mem 2 0 4).toPureFormula
        ((PureDelta0.pair_mem 3 2 (r + 6)).toPureFormula.iff
          (PureDelta0.pair_mem 1 0 (le + 6)).toPureFormula))))))

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X r R : ZFSet.{u}}

/-- The field of an order is the set of conditions of its poset. -/
theorem fieldF_iff (hX : X ∈ V) (hr : r ∈ V) (h : IsOrderOn X r) (hR : R ∈ V) :
    FieldF V r R ↔ R = (orderPoset hX hr h).P := by
  have hm {x : ZFSet.{u}} : x ∈ (orderPoset hX hr h).P ↔ ZFSet.pair x x ∈ r :=
    mem_orderPoset.trans (and_iff_right_of_imp fun h' ↦ (ZFSet.pair_mem_prod.mp (h.1 h')).1)
  constructor
  · exact fun h' ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ hm.mpr ((h' x (trans hR hx)).mp hx), fun hx ↦
      (h' x (trans (orderPoset hX hr h).P_mem hx)).mpr (hm.mp hx)⟩
  · rintro rfl x -
    exact hm

/-- **The meaning of the formula for copies.** -/
theorem copyF_iff (hX : X ∈ V) (hr : r ∈ V) (h : IsOrderOn X r) (Q : ForcingPoset V) :
    CopyF V r Q.P Q.le ↔ (∃ π, IsCopy (orderPoset hX hr h) Q π) ∧
      (IsPicIn V Q → IsPicIn V (orderPoset hX hr h)) ∧
        (TotallyProper V Q → TotallyProper V (orderPoset hX hr h)) := by
  let R := orderPoset hX hr h
  have hmaps : (∃ π ∈ V, MapsF R.P r Q.P Q.le π) ↔ ∃ π, IsCopy R Q π := by
    refine exists_congr fun π ↦ ?_
    constructor
    · rintro ⟨hπ, h1, h2, h3⟩
      have hf := isFunction_of_isFunc h1
      have hp {a} (ha : a ∈ R.P) := pair_apply_mem hf ((dom_eq_of_isFunc h1).symm ▸ ha)
      refine ⟨hπ, h1, fun q hq ↦ ?_, fun a ha b hb ↦ ?_⟩
      · obtain ⟨a, ha, h⟩ := h2 q hq
        exact ⟨a, ha, apply_eq_of_mem hf h⟩
      · exact h3 a ha b hb _ (apply_mem_codomain h1 ha) _ (apply_mem_codomain h1 hb) (hp ha) (hp hb)
    · refine fun C ↦ ⟨C.mem, C.func, fun q hq ↦ ?_, fun a ha b hb q _ q' _ h1 h2 ↦ ?_⟩
      · obtain ⟨a, ha, h⟩ := C.onto q hq
        exact ⟨a, ha, (C.pair_iff ha).mpr h⟩
      · obtain rfl := (C.pair_iff ha).mp h1
        obtain rfl := (C.pair_iff hb).mp h2
        exact C.le_iff a ha b hb
  unfold CopyF
  constructor
  · rintro ⟨R', hR', hf, h1, h2, h3⟩
    obtain rfl := (fieldF_iff hX hr h hR').mp hf
    exact ⟨hmaps.mp h1, fun hQ ↦ (picF_iff R).mp (h2 ((picF_iff Q).mpr hQ)),
      fun hQ ↦ (totF_iff R).mp (h3 ((totF_iff Q).mpr hQ))⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨R.P, R.P_mem, (fieldF_iff hX hr h R.P_mem).mpr rfl, hmaps.mpr h1,
      fun hQ ↦ (picF_iff R).mpr (h2 ((picF_iff Q).mp hQ)),
      fun hQ ↦ (totF_iff R).mpr (h3 ((totF_iff Q).mp hQ))⟩

/-- **Existence of small copies.** -/
theorem exists_copyF (hpw : PowerOneLeTwoIn V) (Q : ForcingPoset V)
    (hQ : Q.P ⊆ PartitionForcing.Small V) :
    ∃ r ∈ V, IsOrderOn (pairs (aleph2In V)) r ∧ CopyF V r Q.P Q.le := by
  obtain ⟨r, hr, ho, π, hπ, h1, h2⟩ := exists_copy Q (code_mem_hered hpw Q hQ)
  exact ⟨r, hr, ho, (copyF_iff _ hr ho Q).mpr ⟨⟨π, hπ⟩, h1, h2⟩⟩

end

end TopologyByExample.Forcing.FarRelationRows
