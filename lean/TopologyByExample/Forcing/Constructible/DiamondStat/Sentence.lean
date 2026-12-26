/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.ClubRegular

/-!
# The sentence for `♢` with stationary systems

A sentence which expresses Fleissner's version of `♢` for stationary systems on all regular
uncountable cardinals. A transitive model satisfies the sentence if and only if the principle holds
in it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem pureFormula_isRegularUncountable :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ZFSet.IsOrdinal (ρ 0) ∧
      (∀ β ∈ ρ 0, ∀ f ∈ T, ¬ IsInjection (ρ 0) β f) ∧
      (∃ w ∈ ρ 0, w = ZFSet.omega.{u}) ∧
      (∀ δ ∈ ρ 0, ∀ f ∈ T, ZFSet.IsFunc δ (ρ 0) f →
        ∃ β ∈ ρ 0, ∀ ξ ∈ δ, ∀ y ∈ ρ 0, ZFSet.pair ξ y ∈ f → y ∈ β)) := by
  have hCard : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ β ∈ ρ 0, ∀ f ∈ T, ¬ IsInjection (ρ 0) β f) :=
    PureFormula.ball 0 (PureFormula.all (PureDelta0.isInjection 2 1 0).not.toPureFormula)
  have hUnc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ w ∈ ρ 0, w = ZFSet.omega.{u}) :=
    PureDelta0.bex 0 (PureDelta0.isOmega 0)
  have hReg : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ δ ∈ ρ 0, ∀ f ∈ T, ZFSet.IsFunc δ (ρ 0) f →
        ∃ β ∈ ρ 0, ∀ ξ ∈ δ, ∀ y ∈ ρ 0, ZFSet.pair ξ y ∈ f → y ∈ β) :=
    PureFormula.ball 0 (PureFormula.all ((PureDelta0.isFunc 1 2 0).toPureFormula.imp
      (PureDelta0.bex 2 (PureDelta0.ball 2 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 2))))).toPureFormula))
  exact (PureDelta0.isOrdinal 0).toPureFormula.and (hCard.and (hUnc.toPureFormula.and hReg))

theorem pureFormula_isStationaryInAt (k s : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) => IsStationaryInAt T (ρ k) (ρ s)) :=
  ((PureDelta0.subset s k).toPureFormula.and
    (PureFormula.all ((pureDelta0_isClubInAt (k + 1) 0).toPureFormula.imp
      (PureDelta0.bex (s + 1) (PureDelta0.mem 0 1)).toPureFormula))).of_iff fun _ _ _ _ => by
    simp only [IsStationaryInAt, envCons_zero, envCons_succ]

private theorem pureFormula_isStationarySystemRaw :
    -- `0=S, 1=κ`
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      (∀ p ∈ ρ 0, ∃ f y, p = ZFSet.pair f y ∧ ZFSet.IsFunc (ρ 1) (ρ 1) f ∧ y ⊆ ρ 1) ∧
      (∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f →
        ∃ y ∈ T, y ⊆ ρ 1 ∧ ZFSet.pair f y ∈ ρ 0 ∧ ∀ y' ∈ T, ZFSet.pair f y' ∈ ρ 0 → y' = y) ∧
      (∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f →
        ∀ y ∈ T, ZFSet.pair f y ∈ ρ 0 → IsStationaryInAt T (ρ 1) y) ∧
      (∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f → ∀ g ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) g →
        ∀ y₁ ∈ T, ZFSet.pair f y₁ ∈ ρ 0 → ∀ y₂ ∈ T, ZFSet.pair g y₂ ∈ ρ 0 →
        ∀ α ∈ ρ 1, (∀ β ∈ α, ∀ u ∈ ρ 1, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) →
          (α ∈ y₁ ↔ α ∈ y₂))) := by
  have hDom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 0, ∃ f y, p = ZFSet.pair f y ∧ ZFSet.IsFunc (ρ 1) (ρ 1) f ∧ y ⊆ ρ 1) :=
    PureDelta0.ball 0 (PureDelta0.bex_pair 0
      ((PureDelta0.isFunc 4 4 1).and (PureDelta0.subset 0 4)))
  have hTot : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f →
        ∃ y ∈ T, y ⊆ ρ 1 ∧ ZFSet.pair f y ∈ ρ 0 ∧ ∀ y' ∈ T, ZFSet.pair f y' ∈ ρ 0 → y' = y) :=
    PureFormula.all ((PureDelta0.isFunc 2 2 0).toPureFormula.imp
      (PureFormula.ex ((PureDelta0.subset 0 3).toPureFormula.and
        ((PureDelta0.pair_mem 1 0 2).toPureFormula.and
          (PureFormula.all ((PureDelta0.pair_mem 2 0 3).toPureFormula.imp
            (PureDelta0.eq 0 1).toPureFormula))))))
  have hStat : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f →
        ∀ y ∈ T, ZFSet.pair f y ∈ ρ 0 → IsStationaryInAt T (ρ 1) y) :=
    PureFormula.all ((PureDelta0.isFunc 2 2 0).toPureFormula.imp
      (PureFormula.all ((PureDelta0.pair_mem 1 0 2).toPureFormula.imp
        (pureFormula_isStationaryInAt 3 0))))
  -- Inside `all f (+1), all g (+2), all y₁ (+3), all y₂ (+4), ball κ α (+5)`:
  -- `0=α, 1=y₂, 2=y₁, 3=g, 4=f, 5=S, 6=κ`
  have hAgree : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ β ∈ ρ 0, ∀ u ∈ ρ 6, ZFSet.pair β u ∈ ρ 4 ↔ ZFSet.pair β u ∈ ρ 3) :=
    PureDelta0.ball 0 (PureDelta0.ball 7
      ((PureDelta0.pair_mem 1 0 6).iff (PureDelta0.pair_mem 1 0 5)))
  have hCoh : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ f ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) f → ∀ g ∈ T, ZFSet.IsFunc (ρ 1) (ρ 1) g →
        ∀ y₁ ∈ T, ZFSet.pair f y₁ ∈ ρ 0 → ∀ y₂ ∈ T, ZFSet.pair g y₂ ∈ ρ 0 →
        ∀ α ∈ ρ 1, (∀ β ∈ α, ∀ u ∈ ρ 1, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) →
          (α ∈ y₁ ↔ α ∈ y₂)) := by
    have hInner := PureDelta0.ball 5
      (hAgree.imp ((PureDelta0.mem 0 2).iff (PureDelta0.mem 0 1)))
    exact PureFormula.all ((PureDelta0.isFunc 2 2 0).toPureFormula.imp
      (PureFormula.all ((PureDelta0.isFunc 3 3 0).toPureFormula.imp
        (PureFormula.all ((PureDelta0.pair_mem 2 0 3).toPureFormula.imp
          (PureFormula.all ((PureDelta0.pair_mem 2 0 4).toPureFormula.imp
            hInner.toPureFormula)))))))
  exact hDom.toPureFormula.and (hTot.and (hStat.and hCoh))

private theorem pureFormula_diamondStatGuessRaw :
    -- `0=g, 1=S, 2=κ`
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      (∀ p ∈ ρ 0, ∃ α h, p = ZFSet.pair α h ∧ α ∈ ρ 2 ∧ ZFSet.IsFunc α (ρ 2) h) ∧
      (∀ α ∈ ρ 2, ∃ h ∈ T, ZFSet.pair α h ∈ ρ 0 ∧ ∀ h' ∈ T, ZFSet.pair α h' ∈ ρ 0 → h' = h) ∧
      (∀ f ∈ T, ZFSet.IsFunc (ρ 2) (ρ 2) f → ∀ y ∈ T, ZFSet.pair f y ∈ ρ 1 →
        ∀ C ∈ T, IsClubInAt (ρ 2) C →
          ∃ α ∈ C, α ∈ y ∧ ∃ h ∈ T, ZFSet.pair α h ∈ ρ 0 ∧
            ∀ β ∈ α, ∀ u ∈ ρ 2, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ h)) := by
  have hDom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 0, ∃ α h, p = ZFSet.pair α h ∧ α ∈ ρ 2 ∧ ZFSet.IsFunc α (ρ 2) h) :=
    PureDelta0.ball 0 (PureDelta0.bex_pair 0
      ((PureDelta0.mem 1 5).and (PureDelta0.isFunc 1 5 0)))
  have hTot : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ α ∈ ρ 2, ∃ h ∈ T, ZFSet.pair α h ∈ ρ 0 ∧ ∀ h' ∈ T, ZFSet.pair α h' ∈ ρ 0 → h' = h) :=
    PureFormula.ball 2 (PureFormula.ex ((PureDelta0.pair_mem 1 0 2).toPureFormula.and
      (PureFormula.all ((PureDelta0.pair_mem 2 0 3).toPureFormula.imp
        (PureDelta0.eq 0 1).toPureFormula))))
  -- Inside `all f (+1), all y (+2), all C (+3), bex C α (+4), ex h (+5)`:
  -- `0=h, 1=α, 2=C, 3=y, 4=f, 5=g, 6=S, 7=κ`
  have hRestr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ β ∈ ρ 1, ∀ u ∈ ρ 7, ZFSet.pair β u ∈ ρ 4 ↔ ZFSet.pair β u ∈ ρ 0) :=
    PureDelta0.ball 1 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 1 0 6).iff (PureDelta0.pair_mem 1 0 2)))
  have hHit : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ f ∈ T, ZFSet.IsFunc (ρ 2) (ρ 2) f → ∀ y ∈ T, ZFSet.pair f y ∈ ρ 1 →
        ∀ C ∈ T, IsClubInAt (ρ 2) C →
          ∃ α ∈ C, α ∈ y ∧ ∃ h ∈ T, ZFSet.pair α h ∈ ρ 0 ∧
            ∀ β ∈ α, ∀ u ∈ ρ 2, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ h) :=
    PureFormula.all ((PureDelta0.isFunc 3 3 0).toPureFormula.imp
      (PureFormula.all ((PureDelta0.pair_mem 1 0 3).toPureFormula.imp
        (PureFormula.all ((pureDelta0_isClubInAt 5 0).toPureFormula.imp
          (PureFormula.bex 0 ((PureDelta0.mem 0 2).toPureFormula.and
            (PureFormula.ex ((PureDelta0.pair_mem 1 0 5).toPureFormula.and
              hRestr.toPureFormula)))))))))
  exact hDom.toPureFormula.and (hTot.and hHit)

theorem pureFormula_diamondStatSentence :
    PureFormula (fun T (_ : ℕ → ZFSet.{u}) =>
      ∀ κ ∈ T,
        (ZFSet.IsOrdinal κ ∧
          (∀ β ∈ κ, ∀ f ∈ T, ¬ IsInjection κ β f) ∧
          (∃ w ∈ κ, w = ZFSet.omega.{u}) ∧
          (∀ δ ∈ κ, ∀ f ∈ T, ZFSet.IsFunc δ κ f →
            ∃ β ∈ κ, ∀ ξ ∈ δ, ∀ y ∈ κ, ZFSet.pair ξ y ∈ f → y ∈ β)) →
        ∀ S ∈ T,
          ((∀ p ∈ S, ∃ f y, p = ZFSet.pair f y ∧ ZFSet.IsFunc κ κ f ∧ y ⊆ κ) ∧
           (∀ f ∈ T, ZFSet.IsFunc κ κ f →
             ∃ y ∈ T, y ⊆ κ ∧ ZFSet.pair f y ∈ S ∧ ∀ y' ∈ T, ZFSet.pair f y' ∈ S → y' = y) ∧
           (∀ f ∈ T, ZFSet.IsFunc κ κ f → ∀ y ∈ T, ZFSet.pair f y ∈ S → IsStationaryInAt T κ y) ∧
           (∀ f ∈ T, ZFSet.IsFunc κ κ f → ∀ g ∈ T, ZFSet.IsFunc κ κ g →
             ∀ y₁ ∈ T, ZFSet.pair f y₁ ∈ S → ∀ y₂ ∈ T, ZFSet.pair g y₂ ∈ S →
             ∀ α ∈ κ, (∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) →
               (α ∈ y₁ ↔ α ∈ y₂))) →
          ∃ g ∈ T,
            (∀ p ∈ g, ∃ α h, p = ZFSet.pair α h ∧ α ∈ κ ∧ ZFSet.IsFunc α κ h) ∧
            (∀ α ∈ κ, ∃ h ∈ T, ZFSet.pair α h ∈ g ∧ ∀ h' ∈ T, ZFSet.pair α h' ∈ g → h' = h) ∧
            (∀ f ∈ T, ZFSet.IsFunc κ κ f → ∀ y ∈ T, ZFSet.pair f y ∈ S →
              ∀ C ∈ T, IsClubInAt κ C →
                ∃ α ∈ C, α ∈ y ∧ ∃ h ∈ T, ZFSet.pair α h ∈ g ∧
                  ∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ h)) :=
  PureFormula.all (pureFormula_isRegularUncountable.imp
    (PureFormula.all (pureFormula_isStationarySystemRaw.imp
      (PureFormula.ex pureFormula_diamondStatGuessRaw))))

/-- The closed first-order sentence `diamondStatSentence : ZFFormula` expressing
`DiamondStatIn M`. -/
def diamondStatSentence.{v} : ZFFormula :=
  let φ := pureFormula_diamondStatSentence.{v}.exists_formula.choose
  closeAll φ.freeBound φ

theorem isSentence_diamondStatSentence : diamondStatSentence.{u}.IsSentence :=
  isSentence_closeAll _

/-- In any transitive model `M` of ZFC, `Satisfies M diamondStatSentence` holds iff
`DiamondStatIn M` holds. -/
theorem satisfies_diamondStatSentence_iff :
    Satisfies M diamondStatSentence.{u} ↔ DiamondStatIn M := by
  have hT := TransitiveModel.trans (M := M)
  have h0 : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  unfold Satisfies diamondStatSentence
  rw [realize_closeAll ⟨∅, h0⟩ _ _ _
    (fun ρ hρ => pureFormula_diamondStatSentence.{u}.exists_formula.choose_spec M hT ρ hρ)
    (fun _ => ∅) (fun _ => h0)]
  have hRegIff : ∀ κ ∈ M,
      (ZFSet.IsOrdinal κ ∧
        (∀ β ∈ κ, ∀ f ∈ M, ¬ IsInjection κ β f) ∧
        (∃ w ∈ κ, w = ZFSet.omega.{u}) ∧
        (∀ δ ∈ κ, ∀ f ∈ M, ZFSet.IsFunc δ κ f →
          ∃ β ∈ κ, ∀ ξ ∈ δ, ∀ y ∈ κ, ZFSet.pair ξ y ∈ f → y ∈ β)) ↔
      IsRegularUncountableIn M κ := fun κ hκM => by
    unfold IsRegularUncountableIn IsCardinalIn HasInjectionIn
    refine ⟨fun ⟨hOrd, hCard, ⟨_, hw, rfl⟩, hReg⟩ =>
      ⟨⟨hOrd, fun β hβ ⟨f, hfM, hfInj⟩ => hCard β hβ f hfM hfInj⟩, hw, fun δ hδ f hfM hfF => ?_⟩,
      fun ⟨⟨hOrd, hCard⟩, hw, hReg⟩ =>
      ⟨hOrd, fun β hβ f hfM hfInj => hCard β hβ ⟨f, hfM, hfInj⟩, ⟨_, hw, rfl⟩,
        fun δ hδ f hfM hfF => ?_⟩⟩
    · obtain ⟨β, hβκ, hbd⟩ := hReg δ hδ f hfM hfF
      refine ⟨β, hβκ, fun ξ hξ => hbd ξ hξ (apply f ξ) (apply_mem_codomain hfF hξ)
        (pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hξ))⟩
    · obtain ⟨β, hβκ, hbd⟩ := hReg δ hδ f hfM hfF
      refine ⟨β, hβκ, fun ξ hξ y _ hxy => ?_⟩
      have hyEq : y = apply f ξ := (apply_eq_of_mem (isFunction_of_isFunc hfF) hxy).symm
      exact hyEq ▸ hbd ξ hξ
  have hFuncAgree : ∀ {κ α f g : ZFSet.{u}}, α ⊆ κ →
      ZFSet.IsFunc κ κ f → ZFSet.IsFunc κ κ g →
      ((∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) ↔
        ∀ β ∈ α, apply f β = apply g β) := fun {κ α f g} hsub hf hg => by
    constructor
    · intro h β hβ
      have h1 := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hsub hβ)
      have h2 := (h β hβ (apply f β) (apply_mem_codomain hf (hsub hβ))).mp h1
      exact (apply_eq_of_mem (isFunction_of_isFunc hg) h2).symm
    · intro h β hβ u _
      have h1 : ZFSet.pair β u ∈ f ↔ u = apply f β :=
        ⟨fun hp => (apply_eq_of_mem (isFunction_of_isFunc hf) hp).symm,
         fun heq => heq ▸ pair_apply_mem (isFunction_of_isFunc hf)
           ((dom_eq_of_isFunc hf).symm ▸ hsub hβ)⟩
      have h2 : ZFSet.pair β u ∈ g ↔ u = apply g β :=
        ⟨fun hp => (apply_eq_of_mem (isFunction_of_isFunc hg) hp).symm,
         fun heq => heq ▸ pair_apply_mem (isFunction_of_isFunc hg)
           ((dom_eq_of_isFunc hg).symm ▸ hsub hβ)⟩
      rw [h1, h2, h β hβ]
  have hRestrIff : ∀ {κ α f h : ZFSet.{u}}, α ⊆ κ →
      ZFSet.IsFunc κ κ f → ZFSet.IsFunc α κ h →
      ((∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ h) ↔
        restrict f α = h) := fun hsub hf hh => by
    constructor
    · intro heq; ext p; rw [mem_restrict]
      constructor
      · rintro ⟨hpf, x, hxα, y, rfl⟩
        exact (heq x hxα y (ZFSet.pair_mem_prod.mp (hf.1 hpf)).2).mp hpf
      · intro hph
        obtain ⟨x, hxα, y, hyκ, rfl⟩ := ZFSet.mem_prod.mp (hh.1 hph)
        exact ⟨(heq x hxα y hyκ).mpr hph, x, hxα, y, rfl⟩
    · intro heq β hβ u _
      rw [← heq, pair_mem_restrict]
      exact ⟨fun h1 => ⟨h1, hβ⟩, fun h1 => h1.1⟩
  refine forall_congr' fun κ => imp_congr_right fun hκM => ?_
  rw [hRegIff κ hκM]
  refine imp_congr_right fun hReg => forall_congr' fun S => imp_congr_right fun hSM => ?_
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have hFunsM : funsIn M κ κ ∈ M := funsIn_mem hκM hκM
  have hPowκM : TransitiveModel.powersetIn M κ ∈ M := TransitiveModel.powersetIn_mem hκM
  have hPowProdM : TransitiveModel.powersetIn M (ZFSet.prod κ κ) ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM)
  have hSysIff :
      ((∀ p ∈ S, ∃ f y, p = ZFSet.pair f y ∧ ZFSet.IsFunc κ κ f ∧ y ⊆ κ) ∧
       (∀ f ∈ M, ZFSet.IsFunc κ κ f →
         ∃ y ∈ M, y ⊆ κ ∧ ZFSet.pair f y ∈ S ∧ ∀ y' ∈ M, ZFSet.pair f y' ∈ S → y' = y) ∧
       (∀ f ∈ M, ZFSet.IsFunc κ κ f → ∀ y ∈ M, ZFSet.pair f y ∈ S → IsStationaryInAt M κ y) ∧
       (∀ f ∈ M, ZFSet.IsFunc κ κ f → ∀ g ∈ M, ZFSet.IsFunc κ κ g →
         ∀ y₁ ∈ M, ZFSet.pair f y₁ ∈ S → ∀ y₂ ∈ M, ZFSet.pair g y₂ ∈ S →
         ∀ α ∈ κ, (∀ β ∈ α, ∀ u ∈ κ, ZFSet.pair β u ∈ f ↔ ZFSet.pair β u ∈ g) →
           (α ∈ y₁ ↔ α ∈ y₂))) ↔
      IsStationarySystemIn M κ S := by
    unfold IsStationarySystemIn
    constructor
    · rintro ⟨hDom, hTot, hStat, hCoh⟩
      have hSFunc : ZFSet.IsFunc (funsIn M κ κ) (TransitiveModel.powersetIn M κ) S := by
        refine ⟨fun p hp => ?_, fun f hf => ?_⟩
        · obtain ⟨f, y, rfl, hfF, hySub⟩ := hDom p hp
          have hfM : f ∈ M :=
            hT (hT (hT hSM hp) (ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
          have hyM : y ∈ M :=
            hT (hT (hT hSM hp) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          exact ZFSet.pair_mem_prod.mpr ⟨(mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩,
            (TransitiveModel.mem_powersetIn hκM).mpr ⟨hyM, hySub⟩⟩
        · obtain ⟨hfM, hfF⟩ := (mem_funsIn hκM hκM).mp hf
          obtain ⟨y, hyM, hySub, hfy, huniq⟩ := hTot f hfM hfF
          exact ⟨y, hfy, fun y' hy' => huniq y' (hT (hT (hT hSM hy') (ZFSet.mem_insert_of_mem _
            (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _
            (ZFSet.mem_singleton.mpr rfl))) hy'⟩
      refine ⟨hSFunc, fun f hf => ?_, fun f hf g hg α hα hAg => ?_⟩
      · obtain ⟨hfM, hfF⟩ := (mem_funsIn hκM hκM).mp hf
        have hfy := pair_apply_mem (isFunction_of_isFunc hSFunc)
          ((dom_eq_of_isFunc hSFunc).symm ▸ hf)
        exact hStat f hfM hfF _ (apply_mem hSM hfM) hfy
      · obtain ⟨hfM, hfF⟩ := (mem_funsIn hκM hκM).mp hf
        obtain ⟨hgM, hgF⟩ := (mem_funsIn hκM hκM).mp hg
        have hfy := pair_apply_mem (isFunction_of_isFunc hSFunc)
          ((dom_eq_of_isFunc hSFunc).symm ▸ hf)
        have hgy := pair_apply_mem (isFunction_of_isFunc hSFunc)
          ((dom_eq_of_isFunc hSFunc).symm ▸ hg)
        exact hCoh f hfM hfF g hgM hgF _ (apply_mem hSM hfM) hfy _ (apply_mem hSM hgM) hgy
          α hα ((hFuncAgree (hκOrd.isTransitive _ hα) hfF hgF).mpr hAg)
    · rintro ⟨hSFunc, hStat, hCoh⟩
      refine ⟨fun p hp => ?_, fun f hfM hfF => ?_, fun f hfM hfF y _ hfy => ?_,
        fun f hfM hfF g hgM hgF y₁ _ hfy₁ y₂ _ hgy₂ α hα hAg => ?_⟩
      · obtain ⟨f, hf, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hSFunc.1 hp)
        exact ⟨f, y, rfl, ((mem_funsIn hκM hκM).mp hf).2,
          ((TransitiveModel.mem_powersetIn hκM).mp hy).2⟩
      · have hf : f ∈ funsIn M κ κ := (mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩
        obtain ⟨y, hfy, huniq⟩ := hSFunc.2 f hf
        have hyP := (ZFSet.pair_mem_prod.mp (hSFunc.1 hfy)).2
        obtain ⟨hyM, hySub⟩ := (TransitiveModel.mem_powersetIn hκM).mp hyP
        exact ⟨y, hyM, hySub, hfy, fun y' _ hy' => huniq y' hy'⟩
      · have hyEq : y = apply S f := (apply_eq_of_mem (isFunction_of_isFunc hSFunc) hfy).symm
        exact hyEq ▸ hStat f ((mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩)
      · have hy1Eq : y₁ = apply S f := (apply_eq_of_mem (isFunction_of_isFunc hSFunc) hfy₁).symm
        have hy2Eq : y₂ = apply S g := (apply_eq_of_mem (isFunction_of_isFunc hSFunc) hgy₂).symm
        rw [hy1Eq, hy2Eq]
        exact hCoh f ((mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩) g ((mem_funsIn hκM hκM).mpr ⟨hgM, hgF⟩)
          α hα ((hFuncAgree (hκOrd.isTransitive _ hα) hfF hgF).mp hAg)
  rw [hSysIff]
  refine imp_congr_right fun hSys => exists_congr fun g => and_congr_right fun hgM => ?_
  constructor
  · rintro ⟨hDom, hTot, hHit⟩
    have hgFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g := by
      refine ⟨fun p hp => ?_, fun α hα => ?_⟩
      · obtain ⟨α, h, rfl, hακ, hhF⟩ := hDom p hp
        have hhM : h ∈ M := hT (hT (hT hgM hp) (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        have hhSub : h ⊆ ZFSet.prod κ κ := fun q hq => by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hhF.1 hq)
          exact ZFSet.pair_mem_prod.mpr ⟨hκOrd.isTransitive _ hακ ha, hb⟩
        exact ZFSet.pair_mem_prod.mpr ⟨hακ,
          (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hhM, hhSub⟩⟩
      · obtain ⟨h, _, hαh, huniq⟩ := hTot α hα
        exact ⟨h, hαh, fun h' hh' => huniq h' (hT (hT (hT hgM hh') (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _
          (ZFSet.mem_singleton.mpr rfl))) hh'⟩
    have hgApp : ∀ α ∈ κ, ZFSet.IsFunc α κ (apply g α) := fun α hα => by
      have hp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hα)
      obtain ⟨α', h, hEq, _, hhF⟩ := hDom _ hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hhF
    refine ⟨hgFunc, hgApp, fun f hf => ⟨fun _ hx => (ZFSet.mem_sep.mp hx).1, fun C hCM hC => ?_⟩⟩
    obtain ⟨hfM, hfF⟩ := (mem_funsIn hκM hκM).mp hf
    have hfy := pair_apply_mem (isFunction_of_isFunc hSys.1) ((dom_eq_of_isFunc hSys.1).symm ▸ hf)
    obtain ⟨α, hαC, hαy, h, _, hαh, hAg⟩ :=
      hHit f hfM hfF (apply S f) (apply_mem hSM hfM) hfy C hCM hC
    have hhEq : h = apply g α := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hαh).symm
    exact ⟨α, ZFSet.mem_sep.mpr ⟨hC.1 hαC, hαy,
      (hRestrIff (hκOrd.isTransitive _ (hC.1 hαC)) hfF (hgApp α (hC.1 hαC))).mp
        (hhEq ▸ hAg)⟩, hαC⟩
  · rintro ⟨hgFunc, hgApp, hStat⟩
    refine ⟨fun p hp => ?_, fun α hα => ?_, fun f hfM hfF y _ hfy C hCM hC => ?_⟩
    · obtain ⟨α, hακ, h, _, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
      have hhEq : h = apply g α := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hp).symm
      exact ⟨α, h, rfl, hακ, hhEq ▸ hgApp α hακ⟩
    · obtain ⟨h, hαh, huniq⟩ := hgFunc.2 α hα
      have hhM : h ∈ M := hT (hT (hT hgM hαh) (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact ⟨h, hhM, hαh, fun h' _ hh' => huniq h' hh'⟩
    · have hf : f ∈ funsIn M κ κ := (mem_funsIn hκM hκM).mpr ⟨hfM, hfF⟩
      have hyEq : y = apply S f := (apply_eq_of_mem (isFunction_of_isFunc hSys.1) hfy).symm
      obtain ⟨α, hαSep, hαC⟩ := (hStat f hf).2 C hCM hC
      obtain ⟨hακ, hαS, hEq⟩ := ZFSet.mem_sep.mp hαSep
      refine ⟨α, hαC, hyEq ▸ hαS, apply g α, apply_mem hgM (hT hκM hακ),
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hακ),
        (hRestrIff (hκOrd.isTransitive _ hακ) hfF (hgApp α hακ)).mpr hEq⟩

end TopologyByExample.Forcing
