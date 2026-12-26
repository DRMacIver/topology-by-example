/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Scheme

/-!
# Uniform presentation of the simultaneous ideal forcing

The formula quantifies over all adequate labellings of the family of
ladders. Each label occurs in a singleton condition, so that the rank
bound for the isomorphism condition is automatic.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel

open TreePoset StageChoice

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I g R C L : ZFSet.{u}}

/-- The finite omissions allowed on each finite support. -/
def Rules (V : Set ZFSet.{u}) [TransitiveModel V] (I g R : ZFSet.{u}) : Prop :=
  ∀ t ∈ V, t ∈ R ↔ ∃ u ∈ b3FinSubsetsIn V I, ∃ α ∈ aleph1In V,
    ∃ z ∈ powersetIn V (ZFSet.prod I (aleph1In V)), t = ZFSet.pair u (ZFSet.pair α z) ∧
    ∃ e ∈ b3FinSubsetsIn V (aleph1In V), ∀ i ∈ I, ∀ x ∈ aleph1In V,
      ZFSet.pair i x ∈ z ↔ i ∈ u ∧ (x ∈ e ∨ ZFSet.pair i (ZFSet.pair α x) ∉ g)

/-- The rule table is uniquely determined. -/
theorem rules_iff (T : ENS.Ladder V) (hr : R ∈ V) :
    Rules V T.I T.graph R ↔ T.rules = R := by
  have ht : Rules V T.I T.graph T.rules := by
    intro t _
    exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,
      fun ⟨u, hu, α, ha, z, hz, he, h⟩ ↦ ZFSet.mem_sep.mpr
        ⟨ZFSet.mem_prod.mpr ⟨u, hu, _, ZFSet.pair_mem_prod.mpr ⟨ha, hz⟩, he⟩,
          u, hu, α, ha, z, hz, he, h⟩⟩
  refine ⟨fun h ↦ ZFSet.ext fun t ↦ ?_, fun he ↦ he ▸ ht⟩
  by_cases hm : t ∈ V
  · exact (ht t hm).trans (h t hm).symm
  exact iff_of_false (fun h ↦ hm (trans T.rules_mem h)) (fun h ↦ hm (trans hr h))

/-- Description for a fixed pair of tables. -/
def Order (V : Set ZFSet.{u}) [TransitiveModel V] (I g R C L : ZFSet.{u}) : Prop :=
  Describes V (ZFSet.prod I (aleph1In V)) (b3FinSubsetsIn V I) R
    (ZFSet.pair (powersetIn V (ZFSet.prod I (aleph1In V))) (ZFSet.pair R (ZFSet.pair I g)))
    (fun t p ↦ ∃ i ∈ I, ∃ x ∈ aleph1In V, t = ZFSet.pair i x ∧
      ∃ α ∈ aleph1In V, ∃ e ∈ b3FinSubsetsIn V (aleph1In V),
        ∀ y ∈ aleph1In V, ZFSet.pair i y ∈ p → y ∈ e ∨ ZFSet.pair i (ZFSet.pair α y) ∈ g) C L

/-- The description with its tables existentially quantified. -/
def Code (V : Set ZFSet.{u}) [TransitiveModel V] (C L : ZFSet.{u}) : Prop :=
  ∃ I ∈ V, ∃ g ∈ V, Complete V I g ∧ ∃ R ∈ V, Rules V I g R ∧ Order V I g R C L

/-- The order can be specified independently of the ground model. -/
theorem uniform_code : Uniform.{u} fun V _ ρ ↦ Code V (ρ 1) (ρ 0) := by
  have hr : Uniform.{u} fun V _ ρ ↦ Rules V (ρ 2) (ρ 1) (ρ 0) := by
    unfold Rules
    udef
  have ho : Uniform.{u} fun V _ ρ ↦ Order V (ρ 2) (ρ 1) (ρ 0) (ρ 4) (ρ 3) := by
    unfold Order Describes
    udef
  unfold Code
  udef [uniform_complete 1 0, hr, ho]

/-- The interpretation of the formula consists exactly of full ladder posets. -/
theorem code_iff (hc : C ∈ V) (hl : L ∈ V) :
    Code V C L ↔ ∃ T : ENS.Ladder V, Full T ∧ T.poset.P = C ∧ T.poset.le = L := by
  constructor
  · rintro ⟨I, hi, g, hg, h, R, hr, hr', ho⟩
    obtain ⟨T, rfl, rfl, hf⟩ := h.decode hi hg
    obtain rfl := (rules_iff T hr).mp hr'
    exact ⟨T, hf, (describes_iff T.scheme hc hl).mp ho⟩
  rintro ⟨T, hf, ho⟩
  exact ⟨_, T.labels, _, T.mem, hf.complete, _, T.rules_mem,
    (rules_iff T T.rules_mem).mpr rfl, (describes_iff T.scheme hc hl).mpr ho⟩

/-- All the required conditions on the first iterand. -/
def Ideal (M : CTM.{u}) (Q : ForcingPoset M.carrier) : Prop :=
  Guard M Q ∧ RowHitting.TotallyProper M.carrier Q ∧ IdealStep M Q

/-- The simultaneous forcing admits a uniform presentation. -/
theorem ideal_presentation : Nonempty (Presentation Ideal.{u}) := by
  refine present Code uniform_code (fun N ↦ ?_) (fun N C L hc hl h ↦ ?_)
  · obtain ⟨T, ht⟩ := exists_full N.carrier
    exact ⟨_, T.poset.P_mem, _, T.poset.le_mem, (code_iff T.poset.P_mem T.poset.le_mem).mpr
      ⟨T, ht, rfl, rfl⟩⟩
  obtain ⟨T, ht, he, hu⟩ := (code_iff hc hl).mp h
  refine ⟨T.poset, he, hu, rfl, T.pic ?_, T.total, ht.idealStep⟩
  intro i hi
  have hm : ZFSet.pair i ZFSet.omega ∈ T.points :=
    ZFSet.pair_mem_prod.mpr ⟨hi, omega_mem_aleph1In⟩
  refine label_lt T.scheme (T.ord i hi) hm ?_
  exact T.small_insert (i := i) T.poset.one_mem_P omega_mem_aleph1In hm

end TopologyByExample.Forcing.Columns
