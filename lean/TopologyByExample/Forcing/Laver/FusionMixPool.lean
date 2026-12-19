/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Laver.FusionMixName

/-!
# Definability of the uniform mixing requirement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverIterMix

/-- The allowed entry on branch `a` at coordinate `ξ`. -/
def Pick (f ξ a σ : ZFSet.{u}) : Prop :=
  ∃ p ∈ ran f, ZFSet.pair a p ∈ f ∧ Entry p ξ σ

private theorem definable_pick {N : Set ZFSet.{u}} [TransitiveModel N]
    {f : ZFSet.{u}} (hf : f ∈ N) (i j k : ℕ) :
    DefinablePred N (fun ρ => Pick f (ρ i) (ρ j) (ρ k)) := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  exact (DefinablePred.bex_const ht (ran_mem hf)
    ((Delta0Pred.pair_mem_const ht hn hf (j + 1) 0).toDefinable.and
      (definable_entry 0 (i + 1) (k + 1)))).of_iff fun _ _ => Iff.rfl

/-- One formula, uniform in the stage, for the mixing requirement.
The iteration graph supplies the correct stage poset and its name pool. -/
def Mixed (M : CTM.{u}) (A f ξ τ : ZFSet.{u}) : Prop :=
  ∃ P ∈ M.carrier, ∃ le ∈ M.carrier, ∃ t ∈ M.carrier, ∃ B ∈ M.carrier,
    t = ZFSet.pair P le ∧ ZFSet.pair ξ t ∈ csIterGraph M (laverIterSpec M) ∧
    B = laverNiceB M.carrier P le ∧ τ ∈ B ∧
    ∀ a ∈ A, ∀ σ ∈ B, Pick f ξ a σ → UniformForcesEq M.carrier P le a τ σ

/-- The relation expressing agreement on all branches is definable over the model. -/
theorem definable_mixed (M : CTM.{u}) {A f : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hf : f ∈ M.carrier) :
    Definable2 M.carrier (Mixed M A f) := by
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hg := csIterGraph_mem (laverIterSpec M)
  have hB := (definable_laverNiceB M.carrier).reindex (fun | 0 => 3 | 1 => 2 | _ => 0)
  have hEq := (definable5_uniformForcesEq (M := M.carrier)).reindex
    (fun | 0 => 5 | 1 => 4 | 2 => 1 | 3 => 7 | _ => 0)
  have hAll := DefinablePred.ball_const ht hA (DefinablePred.ball ht 1
    ((definable_pick hf 6 1 0).imp hEq))
  have h := (Delta0Pred.isPair ht hn 3 2 1).toDefinable.and
    ((Delta0Pred.pair_mem_const ht hn hg 4 1).toDefinable.and
      (hB.and ((Delta0Pred.mem hn 5 0).toDefinable.and hAll)))
  exact (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    (DefinablePred.ex h)))).of_iff fun _ _ => by
      simp only [Mixed, Function.comp_apply, envCons_zero, envCons_succ]

/-- Recover the stage-wise interpretation of the uniform mixing relation. -/
theorem mixed_iff (M : CTM.{u}) {A f ξ τ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
    (hA : A ∈ M.carrier) :
    let P := csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hξ)
    let Q := csIterStageQ M (laverIterSpec M) hξ
    Mixed M A f ξ τ ↔ τ ∈ Q.B ∧
      ∀ a ∈ A, ∀ σ ∈ Q.B, Pick f ξ a σ → ForcesEq P a τ σ := by
  let S := laverIterSpec M
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
  let B := laverNiceB M.carrier P.P P.le
  have hB := laverNiceB_mem P.P_mem P.le_mem
  have hEq (a) (ha : a ∈ A) (σ) (hσ : σ ∈ B) (hτ : τ ∈ B) :=
    uniformForcesEq_iff_forcesEq P (M.model.trans hA ha) (M.model.trans hB hτ)
      (M.model.trans hB hσ)
  dsimp only
  rw [csIterStageQ_B]
  constructor
  · rintro ⟨Y, _, le, _, t, _, D, _, rfl, hpair, rfl, hτ, hall⟩
    obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp hpair
    exact ⟨hτ, fun a ha σ hσ hp => (hEq a ha σ hσ hτ).mp (hall a ha σ hσ hp)⟩
  · rintro ⟨hτ, hall⟩
    exact ⟨P.P, P.P_mem, P.le, P.le_mem, _, TransitiveModel.pair_mem P.P_mem P.le_mem,
      B, hB, rfl, (pair_mem_wfRecGraph_csIter S).mpr ⟨ZFSet.mem_insert_of_mem _ hξ, rfl, rfl⟩,
      rfl, hτ, fun a ha σ hσ hp => (hEq a ha σ hσ hτ).mpr (hall a ha σ hσ hp)⟩

/-- Restricting to a set containing the whole domain leaves a function unchanged. -/
theorem restrict_self {p α : ZFSet.{u}} (hp : IsFunction p) (hs : dom p ⊆ α) :
    restrict p α = p := by
  ext z
  rw [mem_restrict]
  refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
  obtain ⟨x, y, rfl⟩ := hp.1 z h
  exact ⟨x, hs (mem_dom.mpr ⟨y, h⟩), y, rfl⟩

variable {M : CTM.{u}} {κ δ β : ZFSet.{u}} (S : CSIterSpec M κ)

include S in
/-- A stage outside a given initial segment is at least as long as that segment. -/
theorem ordinal_subset {ξ : ZFSet.{u}} (hδ : δ ∈ insert κ κ) (hξ : ξ ∈ κ)
    (hne : ξ ∉ δ) : δ ⊆ ξ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hδ)
    (S.κ_ord.mem hξ) with h | h | h
  · exact (S.κ_ord.mem hξ).isTransitive _ h
  · exact h ▸ fun _ hx => hx
  exact (hne h).elim

/-- An antichain in an initial segment stays an antichain at later stages. -/
theorem antichain_mono (hδ : δ ∈ insert κ κ) (hβ : β ∈ insert κ κ) (hsub : δ ⊆ β)
    {A : ZFSet.{u}} (ha : (csIterPoset M S hδ).IsAntichain A) :
    (csIterPoset M S hβ).IsAntichain A := by
  refine ⟨fun _ h => csIterP_mono S (csIter_mem_M S hδ) (csIter_mem_M S hβ) hsub (ha.1 h),
    fun a haA b hbA hne hc => ?_⟩
  obtain ⟨w, _, hwa, hwb⟩ := hc
  have hres (c) (hc : c ∈ A) : restrict c δ = c := by
    have hs := (mem_csIterP S hδ).mp (ha.1 hc)
    exact restrict_self hs.2.1 hs.2.2.1
  have h₁ := csIter_le_restrict S hδ hβ hwa
  have h₂ := csIter_le_restrict S hδ hβ hwb
  rw [hres a haA] at h₁
  rw [hres b hbA] at h₂
  exact ha.2 a haA b hbA hne ⟨_, h₁.mem_left, h₁, h₂⟩

/-- There is a mixed name at every coordinate beyond the chosen prefix. -/
theorem exists_mixed (M : CTM.{u}) {δ β A f ξ : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hA : A ∈ M.carrier) (ha : (csIterPoset M (laverIterSpec M) hδ).IsAntichain A)
    (hf : f ∈ M.carrier) (hfun : ZFSet.IsFunc A (csIterPoset M (laverIterSpec M) hβ).P f)
    (hξ : ξ ∈ aleph2In M.carrier) (hne : ξ ∉ δ) :
    ∃ τ ∈ M.carrier, Mixed M A f ξ τ := by
  let S := laverIterSpec M
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
  have haP := antichain_mono S hδ (ZFSet.mem_insert_of_mem _ hξ)
    (ordinal_subset S hδ hξ hne) ha
  have hdef : Definable2 M.carrier (Pick f ξ) :=
    ((definable_pick hf 0 1 2).spec (M.model.trans S.κ_mem hξ)).of_iff fun _ _ => Iff.rfl
  have hu (a) (_ : a ∈ A) (σ τ) (hs : Pick f ξ a σ) (ht : Pick f ξ a τ) : σ = τ := by
    obtain ⟨p, _, hp, hσ⟩ := hs
    obtain ⟨q, _, hq, hτ⟩ := ht
    obtain rfl := (isFunction_of_isFunc hfun).2 a p q hp hq
    have hpP := (ZFSet.pair_mem_prod.mp (hfun.1 hp)).2
    exact Entry.unique ((mem_csIterP S hβ).mp hpP).2.1 hσ hτ
  obtain ⟨τ, hτ, hτall⟩ := mixName M P rfl hA haP hdef hu
  refine ⟨τ, M.model.trans (laverNiceB_mem P.P_mem P.le_mem) hτ,
    (mixed_iff M hξ hA).mpr ?_⟩
  rw [csIterStageQ_B]
  exact ⟨hτ, hτall⟩

end TopologyByExample.Forcing.LaverIterMix
