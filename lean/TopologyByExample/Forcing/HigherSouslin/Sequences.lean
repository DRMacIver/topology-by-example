/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
public import TopologyByExample.Forcing.Sequence.Append
import Mathlib.Tactic.Lemma

/-!
# Binary sequences of bounded length

The set of binary sequences of length less than `κ⁺`, extensions of a sequence by one digit, and
restrictions.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
The extension lemmas were generalised in `Sequence.Append` by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Binary sequences -/

section HigherSouslinPoset

lemma zfSucc_mem_of_isCard {M : Set ZFSet.{u}} [TransitiveModel M] {κ α : ZFSet.{u}}
    (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) (hα : α ∈ κ) :
    zfSucc α ∈ κ :=
  (isLimitOrdinal_of_isCardinalIn hκM hκCard hWκ).2.2 α hα

/-- The set of all binary sequences `u : β → 2` with `β ∈ κp` inside `M`. -/
def binSeqsLtIn (M : Set ZFSet.{u}) [TransitiveModel M] (κp : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u => ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u)
    (TransitiveModel.powersetIn M (ZFSet.prod κp (zfNat.{u} 2)))

lemma delta0Pred_isFunc_var {M : Set ZFSet.{u}} [TransitiveModel M] :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ 0) (ρ 1) (ρ 2)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hMain : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 2, ∃ x ∈ ρ 0, ∃ y ∈ ρ 1, z = ZFSet.pair x y) ∧
      (∀ x ∈ ρ 0, ∃ y ∈ ρ 1, ZFSet.pair x y ∈ ρ 2 ∧
        ∀ y' ∈ ρ 1, ZFSet.pair x y' ∈ ρ 2 → y' = y)) :=
    (Delta0Pred.ball hT 2 (Delta0Pred.bex hT 1 (Delta0Pred.bex hT 3
      (Delta0Pred.isPair hT hNe 1 0 2)))).and
    (Delta0Pred.ball hT 0 (Delta0Pred.bex hT 2
      ((Delta0Pred.pair_mem hT hNe 1 0 4).and
        (Delta0Pred.ball hT 3
          ((Delta0Pred.pair_mem hT hNe 2 0 5).imp (Delta0Pred.eq hNe 0 1))))))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := hsub z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨y, _, hxy, huniq⟩ := htot x hx
      refine ⟨y, hxy, fun y' hxy' => ?_⟩
      obtain ⟨x', _, y'', hy'', hp⟩ := hsub _ hxy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact huniq y' hy'' hxy'
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨y, hxy, huniq⟩ := htot x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hsub hxy)).2, hxy, fun y' _ hxy' => huniq y' hxy'⟩

lemma binSeqsLtIn_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κp : ZFSet.{u}} (hκpM : κp ∈ M) : binSeqsLtIn M κp ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hP : Definable1 M (fun u => ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u) :=
    (Delta0Pred.bex_const hT hκpM (delta0Pred_isFunc h2M)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκpM h2M))

lemma mem_binSeqsLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {κp u : ZFSet.{u}} (hκpM : κp ∈ M) (hκpOrd : ZFSet.IsOrdinal κp) :
    u ∈ binSeqsLtIn M κp ↔ u ∈ M ∧ ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u := by
  have h2M : zfNat.{u} 2 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  unfold binSeqsLtIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκpM h2M)]
  constructor
  · rintro ⟨⟨huM, _⟩, hex⟩; exact ⟨huM, hex⟩
  · rintro ⟨huM, β, hβ, hFunc⟩
    refine ⟨⟨huM, fun z hz => ?_⟩, β, hβ, hFunc⟩
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hFunc.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hκpOrd.isTransitive _ hβ hx, hb⟩

/-- Under `GCHIn M`, for any infinite cardinal `κ ∈ M`, `|binSeqsLtIn M κ⁺| ≤ κ⁺`. -/
lemma hasInjectionIn_binSeqsLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (binSeqsLtIn M (cardSuccIn M κ)) (cardSuccIn M κ) := by
  have hκp := cardSuccIn_mem hκM
  have hc := isCardinalIn_cardSuccIn hκM
  have hκκp := mem_cardSuccIn_of_isOrdinal hκM hκCard.1
  have h2 : zfNat.{u} 2 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hB := binSeqsLtIn_mem hκp
  refine hasInjectionIn_of_cover hκp hc (hWκ.trans (hc.1.isTransitive _ hκκp)) hB hκp
    (hasInjectionIn_refl hκp) (R := fun β u ↦ u ∈ TransitiveModel.funsIn M β (zfNat.{u} 2))
    (by zfdef) (fun u hu ↦ ?_) fun β hβ ↦ ?_
  · obtain ⟨huM, β, hβ, hu⟩ := (mem_binSeqsLtIn hκp hc.1).mp hu
    exact ⟨β, hβ, (TransitiveModel.mem_funsIn (TransitiveModel.trans hκp hβ) h2).mpr ⟨huM, hu⟩⟩
  · have hβM := TransitiveModel.trans hκp hβ
    have hS := TransitiveModel.sep_mem_of_definable (M := M)
      (P := fun u ↦ u ∈ TransitiveModel.funsIn M β (zfNat.{u} 2)) (by zfdef) hB
    exact hasInjectionIn_trans hS (TransitiveModel.funsIn_mem hβM h2) hκp
      (hasInjectionIn_of_subset hS fun u hu ↦ (ZFSet.mem_sep.mp hu).2)
      (hasInjectionIn_funsIn_of_gch hGCH hκM hκCard hWκ hβM h2
        (hasInjectionIn_of_mem_cardSuccIn hκM hβ) (hasInjectionIn_of_subset h2 fun x hx ↦
          hWκ (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)))

lemma restrict_subset_self {f a : ZFSet.{u}} : restrict f a ⊆ f :=
  fun _ hz => (mem_restrict.mp hz).1

lemma restrict_eq_self_of_isFunc {α c u : ZFSet.{u}} (hu : ZFSet.IsFunc α c u) :
    restrict u α = u := by
  ext z; rw [mem_restrict]
  exact ⟨fun h => h.1, fun hz => by
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hz)
    exact ⟨hz, x, hx, y, rfl⟩⟩

lemma restrict_eq_of_subset_isFunc {α β c u v : ZFSet.{u}}
    (hu : ZFSet.IsFunc α c u) (hv : ZFSet.IsFunc β c v) (huv : u ⊆ v) :
    restrict v α = u := by
  ext z; rw [mem_restrict]
  constructor
  · rintro ⟨hzv, x, hxα, y, rfl⟩
    obtain ⟨y', hxy', _⟩ := hu.2 x hxα
    have hyEq : y = y' := (isFunction_of_isFunc hv).2 x y y' hzv (huv hxy')
    exact hyEq ▸ hxy'
  · intro hzu
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
    exact ⟨huv hzu, x, hx, y, rfl⟩

end HigherSouslinPoset

end TopologyByExample.Forcing
