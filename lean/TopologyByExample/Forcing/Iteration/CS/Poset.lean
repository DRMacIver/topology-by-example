/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Countable support iterations

The poset of an iteration of given length, its conditions, their restriction to a shorter
length, and the iterand at a stage.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section CSIteration

/-- The forcing poset `P_α` at stage `α ≤ κ` (`α ∈ insert κ κ`) of the CS iteration. -/
def csIterPoset (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ForcingPoset M.carrier :=
  { P := csIterP M spec α
    le := csIterLe M spec α
    one := ∅
    P_mem := by
      have : TransitiveModel M.carrier := M.model
      exact csIterP_mem spec (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
        · exact spec.κ_mem
        · exact TransitiveModel.trans spec.κ_mem hακ)
    le_mem := by
      have : TransitiveModel M.carrier := M.model
      exact csIterLe_mem spec (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
        · exact spec.κ_mem
        · exact TransitiveModel.trans spec.κ_mem hακ)
    one_mem := TransitiveModel.empty_mem M.carrier
    one_mem_P := by
      have : TransitiveModel M.carrier := M.model
      exact empty_mem_csIterP spec (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
        · exact spec.κ_mem
        · exact TransitiveModel.trans spec.κ_mem hακ)
    le_subset := by unfold csIterLe csIterStepLe; exact ZFSet.sep_subset
    le_refl := (csIter_isPreorder_all spec α hα).1
    le_trans := fun _ _ _ => (csIter_isPreorder_all spec α hα).2 _ _ _
    le_one := fun p hp => by
      have : TransitiveModel M.carrier := M.model
      have hαM : α ∈ M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
        · exact spec.κ_mem
        · exact TransitiveModel.trans spec.κ_mem hακ
      exact (mem_csIterLe_raw spec hαM).mpr
        ⟨hp, empty_mem_csIterP spec hαM, fun z hz => by
          obtain ⟨v, hzv⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hzv).elim,
         fun z hz => by obtain ⟨v, hzv⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hzv).elim⟩ }

/-- Stage-`β` forced poset data `Q_β` over `P_β = csIterPoset M spec β` for `β ∈ κ`. -/
def csIterStageQ (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    ForcedPosetData M (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβ)) :=
  Classical.choose (spec.stage_forced β hβ (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβ)) rfl)

theorem csIterStageQ_B {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    (csIterStageQ M spec hβ).B = spec.stageB β (csIterP M spec β) (csIterLe M spec β) :=
  (Classical.choose_spec (spec.stage_forced β hβ _ rfl)).1

theorem csIterStageQ_QP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    (csIterStageQ M spec hβ).qP = spec.stageQP β (csIterP M spec β) (csIterLe M spec β) :=
  (Classical.choose_spec (spec.stage_forced β hβ _ rfl)).2.1

theorem csIterStageQ_Qle {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    (csIterStageQ M spec hβ).qLe = spec.stageQle β (csIterP M spec β) (csIterLe M spec β) :=
  (Classical.choose_spec (spec.stage_forced β hβ _ rfl)).2.2.1

theorem csIterStageQ_Qone {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    (csIterStageQ M spec hβ).qOne = spec.stageQone β (csIterP M spec β) (csIterLe M spec β) :=
  (Classical.choose_spec (spec.stage_forced β hβ _ rfl)).2.2.2

theorem csIter_mem_M {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : α ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
  · exact spec.κ_mem
  · exact TransitiveModel.trans spec.κ_mem hακ

theorem csIter_isOrdinal {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ZFSet.IsOrdinal α := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
  · exact spec.κ_ord
  · exact spec.κ_ord.mem hακ

theorem csIter_subset_kappa {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : α ⊆ κ := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
  · exact fun _ h => h
  · exact spec.κ_ord.isTransitive α hακ

/-- `p ∈ P_α` iff `p ∈ M` is a function with countable domain included in `α` such that, for every
`β ∈ dom p`, `p(β)` is a name in the set `B` of the stage `β` and `p|_β` forces `p(β) ∈ Q_β`. -/
theorem mem_csIterP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p : ZFSet.{u}} (hα : α ∈ insert κ κ) :
    p ∈ (csIterPoset M spec hα).P ↔
      p ∈ M.carrier ∧ IsFunction p ∧ dom p ⊆ α ∧ IsCountableIn M.carrier (dom p) ∧
      ∀ β (hβα : β ∈ α), β ∈ dom p →
        let hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
        apply p β ∈ (csIterStageQ M spec hβκ).B ∧
        ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ))
          (restrict p β) (apply p β) (csIterStageQ M spec hβκ).qP := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα
  change p ∈ csIterP M spec α ↔ _
  rw [mem_csIterP_raw spec hαM]
  refine and_congr_right fun hpM => and_congr_right fun hpFn =>
    and_congr_right fun hDomSub => and_congr_right fun _ => ?_
  constructor
  · intro hAll β hβα hβd
    have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ)
    let Qβ := csIterStageQ M spec hβκ
    obtain ⟨hB, hUFM⟩ := hAll β hβd
    have hvB : apply p β ∈ Qβ.B := (csIterStageQ_B spec hβκ).symm ▸ hB
    have hvM : apply p β ∈ M.carrier := hTrans Qβ.B_mem hvB
    have hQPeq : Qβ.qP = spec.stageQP β Pβ.P Pβ.le := csIterStageQ_QP spec hβκ
    refine ⟨hvB, (uniformForcesMem_iff_forcesMem Pβ (restrict_mem hpM hβM) hvM Qβ.Q_P_mem).mp ?_⟩
    rw [hQPeq]; exact hUFM
  · intro hAll β hβd
    have hβα : β ∈ α := hDomSub hβd
    have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ)
    let Qβ := csIterStageQ M spec hβκ
    obtain ⟨hvB, hFM⟩ := hAll β hβα hβd
    have hvM : apply p β ∈ M.carrier := hTrans Qβ.B_mem hvB
    refine ⟨csIterStageQ_B spec hβκ ▸ hvB, ?_⟩
    rw [← csIterStageQ_QP spec hβκ]
    exact (uniformForcesMem_iff_forcesMem Pβ (restrict_mem hpM hβM) hvM Qβ.Q_P_mem).mpr hFM

/-- `p' ≤ p` in `P_α` iff both are conditions, `dom p ⊆ dom p'`, and `p'|_β` forces `p'(β) ≤ p(β)`
in `Q_β` for every `β ∈ dom p`. -/
theorem csIterPoset_le_iff {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p' p : ZFSet.{u}} (hα : α ∈ insert κ κ) :
    (csIterPoset M spec hα).Le p' p ↔
      p' ∈ (csIterPoset M spec hα).P ∧ p ∈ (csIterPoset M spec hα).P ∧ dom p ⊆ dom p' ∧
      ∀ β (hβα : β ∈ α), β ∈ dom p →
        let hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
        ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ))
          (restrict p' β) (opairName ∅ (apply p' β) (apply p β))
          (csIterStageQ M spec hβκ).qLe := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα
  change ZFSet.pair p' p ∈ csIterLe M spec α ↔ _
  rw [mem_csIterLe_raw spec hαM]
  refine and_congr_right fun hp' => and_congr_right fun hp =>
    and_congr_right fun hSub => ?_
  have hp'Spec := (mem_csIterP spec hα).mp hp'
  have hpSpec := (mem_csIterP spec hα).mp hp
  constructor
  · intro hAll β hβα hβd
    have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ)
    let Qβ := csIterStageQ M spec hβκ
    have hv'M := hTrans Qβ.B_mem (hp'Spec.2.2.2.2 β hβα (hSub hβd)).1
    have hvM := hTrans Qβ.B_mem (hpSpec.2.2.2.2 β hβα hβd).1
    refine (uniformForcesMem_iff_forcesMem Pβ (restrict_mem hp'Spec.1 hβM)
      (opairName_mem (TransitiveModel.empty_mem M.carrier) hv'M hvM) Qβ.Q_le_mem).mp ?_
    rw [csIterStageQ_Qle spec hβκ]; exact hAll β hβd
  · intro hAll β hβd
    have hβα : β ∈ α := hpSpec.2.2.1 hβd
    have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ)
    let Qβ := csIterStageQ M spec hβκ
    have hv'M := hTrans Qβ.B_mem (hp'Spec.2.2.2.2 β hβα (hSub hβd)).1
    have hvM := hTrans Qβ.B_mem (hpSpec.2.2.2.2 β hβα hβd).1
    rw [← csIterStageQ_Qle spec hβκ]
    exact (uniformForcesMem_iff_forcesMem Pβ (restrict_mem hp'Spec.1 hβM)
      (opairName_mem (TransitiveModel.empty_mem M.carrier) hv'M hvM) Qβ.Q_le_mem).mpr
      (hAll β hβα hβd)

theorem csIter_le_iff_of_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α p' p : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    (hp' : p' ∈ (csIterPoset M spec hβ).P) (hp : p ∈ (csIterPoset M spec hβ).P) :
    (csIterPoset M spec hα).Le p' p ↔ (csIterPoset M spec hβ).Le p' p := by
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  change ZFSet.pair p' p ∈ csIterLe M spec α ↔ ZFSet.pair p' p ∈ csIterLe M spec β
  rw [mem_csIterLe_raw spec hαM, mem_csIterLe_raw spec hβM]
  exact ⟨fun ⟨_, _, hSub, hAll⟩ => ⟨hp', hp, hSub, hAll⟩,
    fun ⟨_, _, hSub, hAll⟩ => ⟨csIterP_mono spec hβM hαM hβα hp',
      csIterP_mono spec hβM hαM hβα hp, hSub, hAll⟩⟩

theorem csIter_le_restrict {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α p' p : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (hLe : (csIterPoset M spec hα).Le p' p) :
    (csIterPoset M spec hβ).Le (restrict p' β) (restrict p β) := by
  have hβOrd := csIter_isOrdinal spec hβ
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  obtain ⟨hp', hp, hSub, hAll⟩ := (mem_csIterLe_raw spec hαM).mp hLe
  have hp'Fn := ((mem_csIterP_raw spec hαM).mp hp').2.1
  have hpFn := ((mem_csIterP_raw spec hαM).mp hp).2.1
  have hr' : restrict p' β ∈ csIterP M spec β := csIterP_restrict_mem spec hβOrd hβM hαM hp'
  have hr : restrict p β ∈ csIterP M spec β := csIterP_restrict_mem spec hβOrd hβM hαM hp
  refine (mem_csIterLe_raw spec hβM).mpr ⟨hr', hr, fun γ hγ => ?_, fun γ hγ => ?_⟩
  · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    obtain ⟨hγvP, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hγp' : γ ∈ dom p' := hSub (mem_dom.mpr ⟨v, hγvP⟩)
    exact mem_dom.mpr ⟨apply p' γ, mem_restrict.mpr
      ⟨pair_apply_mem hp'Fn hγp', γ, hγ'β, apply p' γ, rfl⟩⟩
  · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    obtain ⟨hγvP, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hγp : γ ∈ dom p := mem_dom.mpr ⟨v, hγvP⟩
    have hγp' : γ ∈ dom p' := hSub hγp
    have ha' : apply (restrict p' β) γ = apply p' γ :=
      apply_eq_of_mem ((mem_csIterP_raw spec hβM).mp hr').2.1
        (mem_restrict.mpr ⟨pair_apply_mem hp'Fn hγp', γ, hγ'β, apply p' γ, rfl⟩)
    have ha : apply (restrict p β) γ = apply p γ :=
      apply_eq_of_mem ((mem_csIterP_raw spec hβM).mp hr).2.1
        (mem_restrict.mpr ⟨pair_apply_mem hpFn hγp, γ, hγ'β, apply p γ, rfl⟩)
    rw [restrict_restrict_of_subset (hβOrd.isTransitive γ hγ'β), ha', ha]
    exact hAll γ hγp

theorem csIter_le_restrict_self {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α p : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    (hp : p ∈ (csIterPoset M spec hα).P) :
    (csIterPoset M spec hα).Le p (restrict p β) := by
  have hβOrd := csIter_isOrdinal spec hβ
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  have hr : restrict p β ∈ csIterP M spec β := csIterP_restrict_mem spec hβOrd hβM hαM hp
  have hRefl := (csIterPoset M spec hα).le_refl p hp
  obtain ⟨_, _, _, hAll⟩ := (mem_csIterLe_raw spec hαM).mp hRefl
  have hpFn := ((mem_csIterP_raw spec hαM).mp hp).2.1
  have hrFn := ((mem_csIterP_raw spec hβM).mp hr).2.1
  refine (mem_csIterLe_raw spec hαM).mpr ⟨hp, csIterP_mono spec hβM hαM hβα hr, fun γ hγ => ?_,
    fun γ hγ => ?_⟩
  · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    exact mem_dom.mpr ⟨v, (mem_restrict.mp hγv).1⟩
  · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    have hγvP := (mem_restrict.mp hγv).1
    have hγp : γ ∈ dom p := mem_dom.mpr ⟨v, hγvP⟩
    have ha : apply (restrict p β) γ = apply p γ :=
      (apply_eq_of_mem hrFn hγv).trans (apply_eq_of_mem hpFn hγvP).symm
    rw [ha]; exact hAll γ hγp

end CSIteration

end TopologyByExample.Forcing
