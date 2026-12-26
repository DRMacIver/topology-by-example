/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Continuum
public import TopologyByExample.Forcing.ProperIteration.Souslin
import TopologyByExample.Forcing.Constructible.Axioms

/-!
# Alternating two kinds of iterands

Two definable iterands give a countable support iteration which uses the first at the stages in a
given set and the second at the other stages. With the set of even ordinals the two iterands
alternate.

Over a model of the continuum hypothesis, let both iterands satisfy the isomorphism condition, let
the first add reals and let the second destroy all Souslin trees. Then the last model has the same
alephs as the ground model, `𝔠 = ℵ₂` and no Souslin tree, and `2^ℵ₁ > 𝔠` if `2^ℵ₁ > ℵ₂` in the
ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- Whatever forcing precedes the iterand, its value in the generic extension satisfies `Φ`. -/
def Supplies (A : CSIterSpec M κ) (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ β ∈ κ, ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ Q : ForcedPosetData M P,
    Q.qP = A.stageQP β P.P P.le → Q.qLe = A.stageQle β P.P P.le →
    Q.qOne = A.stageQone β P.P P.le → ∀ K (hK : IsGeneric P K), Φ (M.extend P hK) (Q.eval hK)

/-- Two properties supplied by an iterand are supplied together. -/
theorem Supplies.and {A : CSIterSpec M κ} {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies A Φ) (h' : Supplies A Ψ) : Supplies A fun N Q ↦ Φ N Q ∧ Ψ N Q :=
  fun β hβ P ho Q h₁ h₂ h₃ K hK ↦
    ⟨h β hβ P ho Q h₁ h₂ h₃ K hK, h' β hβ P ho Q h₁ h₂ h₃ K hK⟩

/-- A supplied property may be weakened. -/
theorem Supplies.mono {A : CSIterSpec M κ} {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies A Φ) (hi : ∀ N Q, Φ N Q → Ψ N Q) : Supplies A Ψ :=
  fun β hβ P ho Q h₁ h₂ h₃ K hK ↦ hi _ _ (h β hβ P ho Q h₁ h₂ h₃ K hK)

/-- What an iterand supplies holds at each stage of the iteration. -/
theorem Supplies.stage {A : CSIterSpec M κ} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies A Φ) (γ : ZFSet.{u}) (hγ : γ ∈ κ) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M A (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M A hγ).eval hK) :=
  h γ hγ _ rfl _ (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ) K hK

section Mix

variable (A B : CSIterSpec M κ) {S : ZFSet.{u}} (hS : S ∈ M.carrier)

open Classical in
/-- A definable choice between two definable operations. -/
theorem definable_ite {F G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hS : S ∈ M.carrier) (hF : DefinablePred M.carrier fun ρ ↦ ρ 3 = F (ρ 0) (ρ 1) (ρ 2))
    (hG : DefinablePred M.carrier fun ρ ↦ ρ 3 = G (ρ 0) (ρ 1) (ρ 2)) :
    DefinablePred M.carrier fun ρ ↦
      ρ 3 = (if ρ 0 ∈ S then F else G) (ρ 0) (ρ 1) (ρ 2) := by
  have hm : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ S :=
    ((PureDelta0.mem 0 1).toDefinable1 (M := M.carrier) [S] (by simp [hS])).of_iff
      fun _ _ ↦ Iff.rfl
  refine ((hm.and hF).or (hm.not.and hG)).of_iff fun ρ _ ↦ ?_
  by_cases h : ρ 0 ∈ S <;> simp [h]

open Classical in
/-- The iteration which uses the iterand of `A` at the stages in `S` and that of `B` at the other
stages. -/
noncomputable def mix : CSIterSpec M κ where
  κ_mem := A.κ_mem
  κ_ord := A.κ_ord
  stageB β := (if β ∈ S then A.stageB else B.stageB) β
  stageQP β := (if β ∈ S then A.stageQP else B.stageQP) β
  stageQle β := (if β ∈ S then A.stageQle else B.stageQle) β
  stageQone β := (if β ∈ S then A.stageQone else B.stageQone) β
  stageB_mem β P le h₁ h₂ h₃ := by
    split_ifs
    exacts [A.stageB_mem β P le h₁ h₂ h₃, B.stageB_mem β P le h₁ h₂ h₃]
  stageQP_mem β P le h₁ h₂ h₃ := by
    split_ifs
    exacts [A.stageQP_mem β P le h₁ h₂ h₃, B.stageQP_mem β P le h₁ h₂ h₃]
  stageQle_mem β P le h₁ h₂ h₃ := by
    split_ifs
    exacts [A.stageQle_mem β P le h₁ h₂ h₃, B.stageQle_mem β P le h₁ h₂ h₃]
  stageQone_mem β P le h₁ h₂ h₃ := by
    split_ifs
    exacts [A.stageQone_mem β P le h₁ h₂ h₃, B.stageQone_mem β P le h₁ h₂ h₃]
  stageB_def := definable_ite hS A.stageB_def B.stageB_def
  stageQP_def := definable_ite hS A.stageQP_def B.stageQP_def
  stageQle_def := definable_ite hS A.stageQle_def B.stageQle_def
  stage_forced β hβ P ho := by
    split_ifs
    exacts [A.stage_forced β hβ P ho, B.stage_forced β hβ P ho]

variable {A B} {β : ZFSet.{u}} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- At the stages in `S` the iterand has the properties supplied by `A`. -/
theorem mix_of_mem (h : Supplies A Φ) (hβ : β ∈ κ) (hs : β ∈ S) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (mix A B hS) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (mix A B hS) hβ).eval hK) := by
  refine h β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [mix, ite_eq_left hs]; rfl)

/-- At the stages outside `S` the iterand has the properties supplied by `B`. -/
theorem mix_of_notMem (h : Supplies B Φ) (hβ : β ∈ κ) (hs : β ∉ S) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (mix A B hS) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (mix A B hS) hβ).eval hK) := by
  refine h β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [mix, ite_eq_right hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [mix, ite_eq_right hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [mix, ite_eq_right hs]; rfl)

/-- If both iterands satisfy the isomorphism condition, then so do all iterands of the
iteration. -/
theorem allPic_mix (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) : AllPic (mix A B hS) := by
  intro γ hγ G hG
  by_cases hs : γ ∈ S
  exacts [mix_of_mem hS hA hγ hs hG, mix_of_notMem hS hB hγ hs hG]

/-- If both iterands are proper, then so are all iterands of the iteration. -/
theorem allProper_mix (hA : Supplies A fun N Q ↦ IsProperIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsProperIn N.carrier Q) : CSIterAllProper M (mix A B hS) := by
  intro γ hγ G hG
  by_cases hs : γ ∈ S
  exacts [mix_of_mem hS hA hγ hs hG, mix_of_notMem hS hB hγ hs hG]

end Mix

/-- One step of the definition of the parity of an ordinal: `{∅}` if the predecessor, when there
is one, has the value `∅`, and `∅` otherwise. -/
noncomputable def parityStep (x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∀ y ∈ x, (∀ w ∈ x, w = y ∨ w ∈ y) → ZFSet.pair y e ∈ r) {∅}

private theorem singleton_empty_mem {V : Set ZFSet.{u}} [TransitiveModel V] :
    ({∅} : ZFSet.{u}) ∈ V := singleton_mem (empty_mem V)

private theorem pureDelta0_step : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ∀ y ∈ ρ 1, (∀ w ∈ ρ 1, w = y ∨ w ∈ y) → ZFSet.pair y (ρ 0) ∈ ρ 2 :=
  .ball 1 ((PureDelta0.ball 2 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).imp
    (PureDelta0.pair_mem 0 1 3))

private theorem parityStep_mem {V : Set ZFSet.{u}} [TransitiveModel V] {x r : ZFSet.{u}}
    (hx : x ∈ V) (hr : r ∈ V) : parityStep x r ∈ V :=
  sep_mem_of_definable ((pureDelta0_step.toDefinable1 (M := V) [x, r] (by simp [hx, hr])).of_iff
    fun _ _ ↦ Iff.rfl) singleton_empty_mem

private theorem definable_parityStep {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable3 V fun x r y ↦ y = parityStep x r := by
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ e ∈ ρ 2, e ∈ ρ 3 ∧ ∀ y ∈ ρ 0, (∀ w ∈ ρ 0, w = y ∨ w ∈ y) → ZFSet.pair y e ∈ ρ 1) ∧
      ∀ e ∈ ρ 3, (∀ y ∈ ρ 0, (∀ w ∈ ρ 0, w = y ∨ w ∈ y) → ZFSet.pair y e ∈ ρ 1) → e ∈ ρ 2 := by
    have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ y ∈ ρ 1, (∀ w ∈ ρ 1, w = y ∨ w ∈ y) → ZFSet.pair y (ρ 0) ∈ ρ 2 := pureDelta0_step
    exact (PureDelta0.ball 2 ((PureDelta0.mem 0 4).and h)).and
      (PureDelta0.ball 3 (h.imp (PureDelta0.mem 0 3)))
  refine ((hR.toDefinablePred (M := V)).reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0) |>.spec
    (singleton_empty_mem (V := V))).of_iff fun ρ _ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h₁, h₂⟩
    ext e
    rw [parityStep, ZFSet.mem_sep]
    exact ⟨h₁ e, fun h ↦ h₂ e h.1 h.2⟩
  · intro h
    rw [h]
    exact ⟨fun e he ↦ ZFSet.mem_sep.mp he, fun e he h ↦ ZFSet.mem_sep.mpr ⟨he, h⟩⟩

/-- The even ordinals below `κ`: limit ordinals are even, and a successor is even if its
predecessor is not. -/
noncomputable def evens (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∅ ∈ wfRec parityStep β) κ

/-- The set of even ordinals belongs to every model containing `κ`. -/
theorem evens_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hκ : κ ∈ V) : evens κ ∈ V := by
  have hg : wfRecGraph parityStep κ ∈ V :=
    wfRecGraph_mem (fun _ hx _ hr ↦ parityStep_mem hx hr) definable_parityStep hκ
  have he : evens κ = ZFSet.sep (fun β ↦ ∃ v ∈ ran (wfRecGraph parityStep κ),
      ZFSet.pair β v ∈ wfRecGraph parityStep κ ∧ ∅ ∈ v) κ := by
    ext β
    rw [evens, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hβ ↦ ⟨fun h ↦ ?_, ?_⟩
    · have hp : ZFSet.pair β (wfRec parityStep β) ∈ wfRecGraph parityStep κ :=
        mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩
      exact ⟨_, mem_ran.mpr ⟨β, hp⟩, hp, h⟩
    · rintro ⟨v, -, hv, h⟩
      obtain ⟨_, -, hp⟩ := mem_wfRecGraph.mp hv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact h
  rw [he]
  exact sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
    (PureDelta0.mem 4 0))).toDefinable1 (M := V)
      [ran (wfRecGraph parityStep κ), wfRecGraph parityStep κ, ∅]
      (by simp [ran_mem hg, hg, empty_mem V])).of_iff fun _ _ ↦ Iff.rfl) hκ

/-- A successor is even exactly if its predecessor is not. -/
theorem succ_mem_evens {β : ZFSet.{u}} (hβ : β ∈ κ) (hs : insert β β ∈ κ) :
    insert β β ∈ evens κ ↔ β ∉ evens κ := by
  have h0 (x : ZFSet.{u}) : wfRec parityStep x ⊆ {∅} := by
    rw [wfRec_eq]; exact ZFSet.sep_subset
  have he : ∅ ∈ wfRec parityStep (insert β β) ↔ wfRec parityStep β = ∅ := by
    rw [wfRec_eq, parityStep, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, h⟩
      obtain ⟨_, -, hp⟩ := mem_wfRecGraph.mp
        (h β (ZFSet.mem_insert _ _) fun w hw ↦ ZFSet.mem_insert_iff.mp hw)
      obtain ⟨rfl, h⟩ := ZFSet.pair_inj.mp hp
      exact h.symm
    · refine fun h ↦ ⟨ZFSet.mem_singleton.mpr rfl, fun y hy hm ↦ ?_⟩
      have hy' : y = β := by
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
        · rfl
        · rcases hm β (ZFSet.mem_insert _ _) with h | h
          · exact h.symm
          · exact (ZFSet.mem_asymm h hy).elim
      subst hy'
      exact mem_wfRecGraph.mpr ⟨y, ZFSet.mem_insert _ _, by rw [h]⟩
  rw [evens, ZFSet.mem_sep, ZFSet.mem_sep, he]
  constructor
  · rintro ⟨-, h⟩ ⟨-, h'⟩
    exact ZFSet.notMem_empty _ (h ▸ h')
  · intro h
    refine ⟨hs, (ZFSet.eq_empty _).mpr fun e hee ↦ h ⟨hβ, ?_⟩⟩
    exact ZFSet.mem_singleton.mp (h0 β hee) ▸ hee

/-- The iteration of length `ω₂` which uses the iterand of `A` at even stages and that of `B` at
odd stages. -/
noncomputable def alternate (A B : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix A B (evens_mem A.κ_mem)

/-- There are even and odd stages above each stage. -/
theorem exists_even_odd {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    (∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ evens (aleph2In M.carrier)) ∧
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∉ evens (aleph2In M.carrier) := by
  have hs : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have h := succ_mem_evens hα hs
  have h' : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  by_cases he : α ∈ evens (aleph2In M.carrier)
  · exact ⟨⟨α, hα, fun _ h ↦ h, he⟩, _, hs, h', fun hi ↦ h.mp hi he⟩
  · exact ⟨⟨_, hs, h', h.mpr he⟩, α, hα, fun _ h ↦ h, he⟩

variable {A B : CSIterSpec M (aleph2In M.carrier)}

/-- If both iterands satisfy the isomorphism condition, then so do all iterands of the alternating
iteration. -/
theorem allPic_alternate (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) : AllPic (alternate A B) :=
  allPic_mix _ hA hB

/-- **The alternating iteration.** Over a model of the continuum hypothesis, let two iterands
satisfy the isomorphism condition, let the first add reals and let the second destroy all Souslin
trees of the models with the same `ω₁` as the ground model. The countable support iteration of
length `ω₂` which alternates them preserves alephs and forces `𝔠 = ℵ₂` and that there is no Souslin
tree. If `2^ℵ₁ > ℵ₂` in the ground model, then `2^ℵ₁ > 𝔠` in the last model. -/
theorem alternate_spec (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAr : Supplies A AddsReal)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hBd : Supplies B fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier → DestroysSouslinTrees N Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M (alternate A B) (ZFSet.mem_insert _ _)) G) :
    (∀ n, alephNatIn (M.extend _ hG).carrier n = alephNatIn M.carrier n) ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
      (¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
          (aleph2In M.carrier) → ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier) := by
  have h := allPic_alternate hA hB
  refine ⟨h.alephNatIn_eq hCH hG, h.continuumEqAleph2In hCH hG fun α hα ↦ ?_,
    h.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ ?_, h.not_powerAleph1EqContinuumIn hCH hG⟩
  · obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).1
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_mem _ hAr hβ he hK⟩
  · obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).2
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_notMem _ hBd hβ he hK
      (iter_aleph1 h.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩

end TopologyByExample.Forcing.ProperIteration
