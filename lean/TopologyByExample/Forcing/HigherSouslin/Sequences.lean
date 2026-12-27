/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# Binary sequences of bounded length

The set of binary sequences of length less than `κ⁺`, extensions of a sequence by one digit, and
restrictions.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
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

/-- One-step binary extension of a sequence `u : β → 2` by `b ∈ 2`: adds `(dom u, b)` to `u`. -/
def extBin (u b : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (dom u) b) u

lemma extBin_mem {M : Set ZFSet.{u}} [TransitiveModel M] {u b : ZFSet.{u}}
    (hu : u ∈ M) (hb : b ∈ M) : extBin u b ∈ M :=
  TransitiveModel.insert_mem (TransitiveModel.pair_mem (dom_mem hu) hb) hu

lemma subset_extBin (u b : ZFSet.{u}) : u ⊆ extBin u b :=
  fun _ hz => ZFSet.mem_insert_iff.mpr (Or.inr hz)

lemma isFunc_extBin {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hb : b ∈ zfNat.{u} 2) :
    ZFSet.IsFunc (zfSucc β) (zfNat.{u} 2) (extBin u b) := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  refine ⟨fun z hz => ?_, fun x hx => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
    · rw [hdom]
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc_self β, hb⟩
    · obtain ⟨x, hx, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc.mpr (Or.inr hx), hc⟩
  · rcases mem_zfSucc.mp hx with rfl | hxβ
    · refine ⟨b, ZFSet.mem_insert_iff.mpr (Or.inl (by rw [hdom])), fun y hy => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hyu
      · exact (ZFSet.pair_inj.mp heq).2
      · exact (ZFSet.mem_irrefl x (ZFSet.pair_mem_prod.mp (hu.1 hyu)).1).elim
    · obtain ⟨y, hxy, huniq⟩ := hu.2 x hxβ
      refine ⟨y, ZFSet.mem_insert_iff.mpr (Or.inr hxy), fun y' hy' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with heq | hy'u
      · rw [hdom] at heq
        exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp heq).1 ▸ hxβ)).elim
      · exact huniq y' hy'u

lemma dom_extBin {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hb : b ∈ zfNat.{u} 2) :
    dom (extBin u b) = zfSucc β :=
  dom_eq_of_isFunc (isFunc_extBin hu hb)

lemma extBin_ne {β u : ZFSet.{u}} (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) :
    extBin u (∅ : ZFSet.{u}) ≠ extBin u ({∅} : ZFSet.{u}) := by
  intro heq
  have hmem : ZFSet.pair (dom u) ∅ ∈ extBin u {∅} := by
    rw [← heq]; exact ZFSet.mem_insert_iff.mpr (Or.inl rfl)
  rcases ZFSet.mem_insert_iff.mp hmem with hpair | hinu
  · have h01 : (∅ : ZFSet.{u}) = {∅} := (ZFSet.pair_inj.mp hpair).2
    have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [← h01] at h0
    exact ZFSet.notMem_empty ∅ h0
  · have hdom := dom_eq_of_isFunc hu
    rw [hdom] at hinu
    exact ZFSet.mem_irrefl β (ZFSet.pair_mem_prod.mp (hu.1 hinu)).1

lemma restrict_extBin_self {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) :
    restrict (extBin u b) β = u := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  ext z
  rw [mem_restrict]
  constructor
  · rintro ⟨hz, x, hxβ, y, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with heq | hzu
    · rw [hdom] at heq
      exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp heq).1 ▸ hxβ)).elim
    · exact hzu
  · intro hzu
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
    exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzu), x, hx, y, rfl⟩

lemma restrict_extBin_of_mem {β γ u b : ZFSet.{u}} (hβOrd : ZFSet.IsOrdinal β)
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hγβ : γ ∈ β) :
    restrict (extBin u b) γ = restrict u γ := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  ext z
  rw [mem_restrict, mem_restrict]
  constructor
  · rintro ⟨hz, x, hxγ, y, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with heq | hzu
    · rw [hdom] at heq
      exact (ZFSet.mem_irrefl β (hβOrd.isTransitive _ hγβ ((ZFSet.pair_inj.mp heq).1 ▸ hxγ))).elim
    · exact ⟨hzu, x, hxγ, y, rfl⟩
  · rintro ⟨hzu, x, hxγ, y, rfl⟩
    exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzu), x, hxγ, y, rfl⟩

lemma isFunc_restrict_bin {α β u : ZFSet.{u}}
    (hu : ZFSet.IsFunc α (zfNat.{u} 2) u) (hβα : β ⊆ α) :
    ZFSet.IsFunc β (zfNat.{u} 2) (restrict u β) := by
  refine ⟨fun z hz => ?_, fun x hx => ?_⟩
  · obtain ⟨hzu, x, hxβ, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hxβ, (ZFSet.pair_mem_prod.mp (hu.1 hzu)).2⟩
  · obtain ⟨y, hxy, huniq⟩ := hu.2 x (hβα hx)
    exact ⟨y, pair_mem_restrict.mpr ⟨hxy, hx⟩, fun y' hy' =>
      huniq y' (pair_mem_restrict.mp hy').1⟩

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
