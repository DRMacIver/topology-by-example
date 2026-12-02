/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCarrier
public import TopologyByExample.Theorems.SeparatedRealSubsets

/-!
# The actual initial plane stage

At ordinal zero there is no inserted interval. The stage is an open unit square
in the long strip. We specify its topology and construct its plane chart directly,
so the transfinite construction has an explicit base case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.GoodManifold

/-- The horizontal interval of the zero stage. -/
abbrev InitialHorizontal := Ioo (⊥ : LongRay) (cut (next zero))

/-- The upper cut of the zero stage is the first successor ordinal. -/
theorem cut_next_zero : cut (next zero) = toLex (Order.succ (⊥ : TopologyByExample.OmegaOne),
    icoZero) := by
  simp only [cut, next, zero, OrderIso.apply_symm_apply, LongRay.ofOmegaOne]

/-- The usual unit interval inserted horizontally into the first long-ray band. -/
def initialHorizontalMap (t : Ioo (0 : ℝ) 1) : InitialHorizontal :=
  ⟨toLex (⊥, ⟨t.val, t.property.1.le, t.property.2⟩),
    toLex_lt_toLex.2 (Or.inr ⟨rfl, t.property.1⟩), by
      rw [cut_next_zero]
      exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ _))⟩

/-- The horizontal insertion is strictly increasing. -/
theorem strictMono_initialHorizontalMap : StrictMono initialHorizontalMap := by
  intro s t hst
  exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst⟩)

/-- Every point in the first long-ray band has zeroth ordinal coordinate. -/
theorem initialHorizontal_first (p : InitialHorizontal) : (ofLex p.val).1 = ⊥ := by
  have hp : p.val < toLex (Order.succ (⊥ : TopologyByExample.OmegaOne), icoZero) := by
    simpa only [cut_next_zero] using p.property.2
  obtain ⟨⟨a, t⟩, he⟩ := toLex.surjective p.val
  rw [← he] at hp ⊢
  rcases toLex_lt_toLex.1 hp with ha | ⟨_, ht⟩
  · exact le_antisymm (Order.lt_succ_iff.1 ha) bot_le
  · exact (not_lt_of_ge (icoZero_le t) ht).elim

/-- The first long-ray band is order-isomorphic to the open unit interval. -/
def initialHorizontalIso : Ioo (0 : ℝ) 1 ≃o InitialHorizontal :=
  StrictMono.orderIsoOfSurjective initialHorizontalMap strictMono_initialHorizontalMap (by
    intro p
    have hp0 : 0 < ((ofLex p.val).2 : ℝ) := by
      have hp := p.property.1
      obtain ⟨⟨a, t⟩, he⟩ := toLex.surjective p.val
      have ha : a = ⊥ := by simpa only [← he, ofLex_toLex] using initialHorizontal_first p
      rw [← he, ha] at hp ⊢
      rcases toLex_lt_toLex.1 hp with h | ⟨_, h⟩
      · exact (lt_irrefl _ h).elim
      · exact h
    refine ⟨⟨((ofLex p.val).2 : ℝ), hp0, (ofLex p.val).2.property.2⟩, ?_⟩
    apply Subtype.ext
    apply ofLex.injective
    apply Prod.ext
    · exact (initialHorizontal_first p).symm
    · exact Subtype.ext rfl)

/-- The open unit interval identified with the real line. -/
def openUnitHomeomorph : Ioo (0 : ℝ) 1 ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal 0 1 zero_lt_one

/-- The initial carrier with its explicitly specified topology. -/
def InitialStage := stage zero

/-- The initial carrier is exactly the product of its two open intervals. -/
def initialStageEquiv : InitialStage ≃ (InitialHorizontal × Ioo (0 : ℝ) 1) where
  toFun p := by
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p => exact (⟨p.1.val, p.1.property, hp⟩, p.2)
    | inr p => exact (not_le_of_gt p.1.property hp).elim
  invFun p := ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩
  left_inv p := by
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p => rfl
    | inr p => exact (not_le_of_gt p.1.property hp).elim
  right_inv p := rfl

instance : TopologicalSpace InitialStage :=
  TopologicalSpace.induced initialStageEquiv inferInstance

/-- The actual plane chart for the zero stage. -/
def initialChart : InitialStage ≃ₜ (ℝ × ℝ) :=
  (initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩).trans
    ((initialHorizontalIso.symm.toHomeomorph.trans openUnitHomeomorph).prodCongr openUnitHomeomorph)

/-- The horizontal first band as an open subspace of the open long ray. -/
def initialHorizontalInRay (p : InitialHorizontal) : OpenLongRay :=
  ⟨p.val, p.property.1⟩

/-- The initial horizontal topology is the existing long-ray topology. -/
theorem isOpenEmbedding_initialHorizontalInRay : IsOpenEmbedding initialHorizontalInRay :=
  IsOpenEmbedding.of_comp _ isOpen_Ioi.isOpenEmbedding_subtypeVal
    (show IsOpenEmbedding (Subtype.val : InitialHorizontal → LongRay) from
      isOpen_Ioo.isOpenEmbedding_subtypeVal)

/-- The initial stage's inclusion in the original strip. -/
def initialToStrip (p : InitialStage) : Strip :=
  (initialHorizontalInRay (initialStageEquiv p).1, (initialStageEquiv p).2)

/-- The specified initial topology agrees with the original open strip. -/
theorem isOpenEmbedding_initialToStrip : IsOpenEmbedding initialToStrip :=
  (isOpenEmbedding_initialHorizontalInRay.prodMap IsOpenEmbedding.id).comp
    (initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩).isOpenEmbedding

/-- The initial strip inclusion is the identity on the original carrier. -/
theorem stripPoint_initialToStrip (p : InitialStage) : stripPoint (initialToStrip p) = p.val := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => rfl
  | inr p => exact (not_le_of_gt p.1.property hp).elim

/-- The collapse map is continuous on the explicitly constructed initial stage. -/
theorem continuous_initialBlowdown : Continuous (fun p : InitialStage ↦ blowdown p.val) := by
  let f : Strip → LongRay × Ioc (0 : ℝ) 1 := fun p ↦
    (p.1.val, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩)
  have hf : Continuous f := (continuous_subtypeVal.comp continuous_fst).prodMk
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)
  convert hf.comp isOpenEmbedding_initialToStrip.continuous using 1
  funext p
  rw [← stripPoint_initialToStrip p]
  rfl

end TopologyByExample.GoodManifold
