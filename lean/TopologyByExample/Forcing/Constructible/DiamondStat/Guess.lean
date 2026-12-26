/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.UniformOrder

/-!
# The guessing sequence for `♢` with stationary systems

The recursion which chooses at each `α < κ` the least counterexample to the guesses made so far, in
the canonical order of `L`. The resulting sequence is an element of the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Candidate counterexample pair `q = (h, D)` at stage `α` relative to earlier guesses `r`:
`h : α → α`, `D ⊆ α` club, and `h ↾ β ≠ r(β)` for every `β ∈ D ∩ S(zeroExt κ α h)`. -/
def IsCandAt (κ S α r q : ZFSet.{u}) : Prop :=
  ∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
    ∀ β ∈ D, β ∈ apply S (zeroExt κ α h) → restrict h β ≠ apply r β

/-- `PureDelta0` version of `IsCandAt` using bounded parameters
`[κ, S, funsIn M κ κ, powersetIn M κ]`. -/
private theorem pureDelta0_isCandAt :
    -- `0=q, 1=α, 2=r, 3=κ, 4=S, 5=F, 6=P`
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ h D, ρ 0 = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
        ∀ β ∈ D,
          (∃ f ∈ ρ 5, (∀ p ∈ h, p ∈ f) ∧
              (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ ρ 3, ξ ∉ ρ 1 ∧ ∃ z ∈ ρ 3, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
              ∃ y ∈ ρ 6, ZFSet.pair f y ∈ ρ 4 ∧ β ∈ y) →
          ∃ h' ∈ ran (ρ 2), ZFSet.pair β h' ∈ ρ 2 ∧
            ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u) → p ∈ h') ∧
               (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u))) := by
  -- Inside `bex_pair 0` (+2: `0=D, 1=h, 2=q, 3=α, 4=r, 5=κ, 6=S, 7=F, 8=P`):
  -- Inside `ball 0` (`β ∈ D`, +1: `0=β, 1=D, 2=h, 3=q, 4=α, 5=r, 6=κ, 7=S, 8=F, 9=P`):
  have hZeroExtF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=f, 1=β, 2=D, 3=h, 4=q, 5=α, 6=r, 7=κ, 8=S, 9=F, 10=P`
      (∀ p ∈ ρ 3, p ∈ ρ 0) ∧
      (∀ p ∈ ρ 0, p ∈ ρ 3 ∨
        ∃ ξ ∈ ρ 7, ξ ∉ ρ 5 ∧ ∃ z ∈ ρ 7, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
      ∃ y ∈ ρ 10, ZFSet.pair (ρ 0) y ∈ ρ 8 ∧ ρ 1 ∈ y) :=
    (PureDelta0.ball 3 (PureDelta0.mem 0 1)).and
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 4).or
        (PureDelta0.bex 8 ((PureDelta0.mem 0 7).not.and
          (PureDelta0.bex 9 ((PureDelta0.isEmpty 0).and (PureDelta0.isPair 1 0 2))))))).and
       (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.mem 2 0))))
  -- Inside `bex_ran 5` (`h' ∈ ran r`, +1: `0=h', 1=β, 2=D, 3=h, 4=q, 5=α, 6=r, 7=κ, ...`):
  have hRestrEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ p ∈ ρ 3, (∃ ξ ∈ ρ 1, ∃ u ∈ ρ 5, p = ZFSet.pair ξ u) → p ∈ ρ 0) ∧
      (∀ p ∈ ρ 0, p ∈ ρ 3 ∧ ∃ ξ ∈ ρ 1, ∃ u ∈ ρ 5, p = ZFSet.pair ξ u)) :=
    (PureDelta0.ball 3 ((PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1))).and
      (PureDelta0.ball 0 ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2)))))
  exact PureDelta0.bex_pair 0
    ((PureDelta0.isFunc 3 3 1).and ((pureDelta0_isClubInAt 3 0).and
      (PureDelta0.ball 0 ((PureDelta0.bex 8 hZeroExtF).imp
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and hRestrEq.not))))))

/-- Equivalence between `IsCandAt` and its bounded `PureDelta0` formulation when `r` is a function
with `α ⊆ dom r`. -/
private theorem isCandAt_iff_raw {κ S α r q : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hSys : IsStationarySystemIn M κ S) (hακ : α ∈ κ)
    (hrFunc : IsFunction r) (hrDom : α ⊆ dom r) (hqM : q ∈ M) :
    IsCandAt κ S α r q ↔
      ∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
        ∀ β ∈ D,
          (∃ f ∈ funsIn M κ κ, (∀ p ∈ h, p ∈ f) ∧
              (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
              ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) →
          ∃ h' ∈ ran r, ZFSet.pair β h' ∈ r ∧
            ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p = ZFSet.pair ξ u) → p ∈ h') ∧
               (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p = ZFSet.pair ξ u)) := by
  have hT := TransitiveModel.trans (M := M)
  have hRestrChar : ∀ {h β h' : ZFSet.{u}}, ZFSet.IsFunc α α h → β ∈ α →
      (restrict h β = h' ↔
        (∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p = ZFSet.pair ξ u) → p ∈ h') ∧
        (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p = ZFSet.pair ξ u)) := fun hhF _ => by
    constructor
    · rintro rfl
      refine ⟨fun p hp ⟨ξ, hξ, u, _, hpEq⟩ =>
          mem_restrict.mpr ⟨hp, ξ, hξ, u, hpEq⟩,
        fun p hp => ?_⟩
      obtain ⟨hph, ξ, hξ, u, rfl⟩ := mem_restrict.mp hp
      exact ⟨hph, ξ, hξ, u, (ZFSet.pair_mem_prod.mp (hhF.1 hph)).2, rfl⟩
    · rintro ⟨h1, h2⟩; ext p; rw [mem_restrict]
      constructor
      · rintro ⟨hph, ξ, hξ, u, rfl⟩
        exact h1 _ hph ⟨ξ, hξ, u, (ZFSet.pair_mem_prod.mp (hhF.1 hph)).2, rfl⟩
      · intro hph'
        obtain ⟨hph, ξ, hξ, u, _, rfl⟩ := h2 p hph'
        exact ⟨hph, ξ, hξ, u, rfl⟩
  have hExtChar : ∀ {h β : ZFSet.{u}}, h ∈ M → ZFSet.IsFunc α α h →
      (β ∈ apply S (zeroExt κ α h) ↔
        ∃ f ∈ funsIn M κ κ, (∀ p ∈ h, p ∈ f) ∧
          (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
          ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) := by
    intro h β hhM hhF
    obtain ⟨hExtFuns, _, hExtUniq⟩ := zeroExt_props hκM hκOrd h0κ hακ hhM hhF
    constructor
    · intro hβS
      have hpS := pair_apply_mem (isFunction_of_isFunc hSys.1)
        ((dom_eq_of_isFunc hSys.1).symm ▸ hExtFuns)
      have hyP := (ZFSet.pair_mem_prod.mp (hSys.1.1 hpS)).2
      obtain ⟨_, h1, h2⟩ := (hExtUniq (zeroExt κ α h)).mp rfl
      exact ⟨zeroExt κ α h, hExtFuns, h1, fun p hp => (h2 p hp).imp id fun ⟨ξ, hξ, hξn, hp'⟩ =>
        ⟨ξ, hξ, hξn, ∅, h0κ, rfl, hp'⟩, apply S (zeroExt κ α h), hyP, hpS, hβS⟩
    · rintro ⟨f, hfFuns, h1, h2, y, _, hfy, hβy⟩
      have hfEq : f = zeroExt κ α h := (hExtUniq f).mpr ⟨((mem_funsIn hκM hκM).mp hfFuns).2, h1,
        fun p hp => (h2 p hp).imp id fun ⟨ξ, hξ, hξn, _, _, rfl, hp'⟩ => ⟨ξ, hξ, hξn, hp'⟩⟩
      subst hfEq
      have hyEq : y = apply S (zeroExt κ α h) :=
        (apply_eq_of_mem (isFunction_of_isFunc hSys.1) hfy).symm
      exact hyEq ▸ hβy
  refine exists_congr fun h => exists_congr fun D => and_congr_right fun hqEq => ?_
  have hhM : h ∈ M := hT (hT (hqEq ▸ hqM) (ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
  refine and_congr_right fun hhF => and_congr_right fun hDClub =>
    forall_congr' fun β => imp_congr_right fun hβD => ?_
  rw [hExtChar hhM hhF]
  refine imp_congr_right fun _ => ?_
  have hβdom : β ∈ dom r := hrDom (hDClub.1 hβD)
  have hβp : ZFSet.pair β (apply r β) ∈ r := pair_apply_mem hrFunc hβdom
  constructor
  · intro hne
    exact ⟨apply r β, mem_ran.mpr ⟨β, hβp⟩, hβp,
      fun heq => hne ((hRestrChar hhF (hDClub.1 hβD)).mpr heq)⟩
  · rintro ⟨h', _, hβh', hne⟩ heq
    have hh'Eq : h' = apply r β := (apply_eq_of_mem hrFunc hβh').symm
    exact hne ((hRestrChar hhF (hDClub.1 hβD)).mp (heq.trans hh'Eq.symm))

/-- `PureDelta0` predicate for the transfinite recursion step defining the guessing sequence `g`. -/
private theorem pureDelta0_guessStep :
    -- `0=p, 1=α, 2=r, 3=κ, 4=S, 5=F, 6=P, 7=Lθ, 8=Oθ`
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∃ q ∈ ρ 7,
        (∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
          ∀ β ∈ D,
            (∃ f ∈ ρ 5, (∀ p ∈ h, p ∈ f) ∧
                (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ ρ 3, ξ ∉ ρ 1 ∧ ∃ z ∈ ρ 3, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
                ∃ y ∈ ρ 6, ZFSet.pair f y ∈ ρ 4 ∧ β ∈ y) →
            ∃ h' ∈ ran (ρ 2), ZFSet.pair β h' ∈ ρ 2 ∧
              ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u) → p ∈ h') ∧
                 (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u))) ∧
        (∀ q' ∈ ρ 7, ZFSet.pair q' q ∈ ρ 8 →
          ¬ (∃ h D, q' = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
            ∀ β ∈ D,
              (∃ f ∈ ρ 5, (∀ p ∈ h, p ∈ f) ∧
                  (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ ρ 3, ξ ∉ ρ 1 ∧ ∃ z ∈ ρ 3, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
                  ∃ y ∈ ρ 6, ZFSet.pair f y ∈ ρ 4 ∧ β ∈ y) →
              ∃ h' ∈ ran (ρ 2), ZFSet.pair β h' ∈ ρ 2 ∧
                ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u) → p ∈ h') ∧
                   (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u)))) ∧
        ∃ h D, q = ZFSet.pair h D ∧ ρ 0 ∈ h) ∨
      ((∀ q ∈ ρ 7,
        ¬ (∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
          ∀ β ∈ D,
            (∃ f ∈ ρ 5, (∀ p ∈ h, p ∈ f) ∧
                (∀ p ∈ f, p ∈ h ∨ ∃ ξ ∈ ρ 3, ξ ∉ ρ 1 ∧ ∃ z ∈ ρ 3, z = ∅ ∧ p = ZFSet.pair ξ z) ∧
                ∃ y ∈ ρ 6, ZFSet.pair f y ∈ ρ 4 ∧ β ∈ y) →
            ∃ h' ∈ ran (ρ 2), ZFSet.pair β h' ∈ ρ 2 ∧
              ¬ ((∀ p ∈ h, (∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u) → p ∈ h') ∧
                 (∀ p ∈ h', p ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ ρ 1, p = ZFSet.pair ξ u)))) ∧
       ∃ ξ ∈ ρ 1, ∃ z ∈ ρ 3, z = ∅ ∧ ρ 0 = ZFSet.pair ξ z)) := by
  let shCand : ℕ → ℕ
    | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | _ => 7
  let shCand' : ℕ → ℕ
    | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | _ => 8
  have hCandRaw := pureDelta0_isCandAt.reindex shCand
  have hCandRaw' := pureDelta0_isCandAt.reindex shCand'
  have hMinCand := PureDelta0.bex 7 (hCandRaw.and
    ((PureDelta0.ball 8 ((PureDelta0.pair_mem 0 1 10).imp hCandRaw'.not)).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 3 1))))
  have hNoCand := (PureDelta0.ball 7 hCandRaw.not).and
    (PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isEmpty 0).and (PureDelta0.isPair 1 0 2))))
  exact hMinCand.or hNoCand

/-- Existence of the `<_L`-minimal guessing sequence `g ∈ M` along `κ` using a stage `lStage θ₀`
containing `κ, S, funsIn M κ κ, powersetIn M κ, powersetIn M (prod κ κ)`. -/
theorem diamondStat_guess_exists (hProp : SatisfiesAxLProp M)
    {κ S : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ)
    (hSM : S ∈ M) (hSys : IsStationarySystemIn M κ S) :
    ∃ (θ₀ : Ordinal.{u}) (g : ZFSet.{u}),
      Order.IsSuccLimit θ₀ ∧ Ordinal.omega0.{u} < θ₀ ∧
      θ₀.toZFSet ∈ M ∧ lStage θ₀ ∈ M ∧ lOrder θ₀ ∈ M ∧
      κ ∈ lStage θ₀ ∧ S ∈ lStage θ₀ ∧ funsIn M κ κ ∈ lStage θ₀ ∧
      TransitiveModel.powersetIn M κ ∈ lStage θ₀ ∧
      TransitiveModel.powersetIn M (ZFSet.prod κ κ) ∈ lStage θ₀ ∧
      g ∈ M ∧
      ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g ∧
      (∀ α ∈ κ, ZFSet.IsFunc α α (apply g α)) ∧
      (∀ α ∈ κ, ∀ h D, ZFSet.pair h D ∈ lStage θ₀ →
        IsCandAt κ S α (restrict g α) (ZFSet.pair h D) →
        (∀ q' ∈ lStage θ₀, ZFSet.pair q' (ZFSet.pair h D) ∈ lOrder θ₀ →
          ¬ IsCandAt κ S α (restrict g α) q') →
        apply g α = h) := by
  have hT := TransitiveModel.trans (M := M)
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hκOrd.isTransitive _ hReg.2.1 ZFSet.omega_zero
  have hFunsM : funsIn M κ κ ∈ M := funsIn_mem hκM hκM
  have hPowκM : TransitiveModel.powersetIn M κ ∈ M := TransitiveModel.powersetIn_mem hκM
  have hProdM : ZFSet.prod κ κ ∈ M := TransitiveModel.prod_mem hκM hκM
  have hPowProdM : TransitiveModel.powersetIn M (ZFSet.prod κ κ) ∈ M :=
    TransitiveModel.powersetIn_mem hProdM
  let A₀ := insert κ (insert S (insert (funsIn M κ κ)
    (insert (TransitiveModel.powersetIn M κ)
      (insert (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) (∅ : ZFSet.{u})))))
  have hA₀M : A₀ ∈ M := TransitiveModel.insert_mem hκM (TransitiveModel.insert_mem hSM
    (TransitiveModel.insert_mem hFunsM (TransitiveModel.insert_mem hPowκM
      (TransitiveModel.insert_mem hPowProdM (TransitiveModel.empty_mem M)))))
  obtain ⟨θ₀, hθ₀Lim, hθ₀Om, hθ₀M, hLθ₀M, hOθ₀M, hA₀L⟩ := exists_limit_lStage_mem hProp hA₀M
  have hTr := isTransitive_lStage θ₀
  have hκL : κ ∈ lStage θ₀ := hTr _ hA₀L (ZFSet.mem_insert _ _)
  have hSL : S ∈ lStage θ₀ := hTr _ hA₀L (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hFunsL : funsIn M κ κ ∈ lStage θ₀ := hTr _ hA₀L
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have hPowκL : TransitiveModel.powersetIn M κ ∈ lStage θ₀ := hTr _ hA₀L
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hPowProdL : TransitiveModel.powersetIn M (ZFSet.prod κ κ) ∈ lStage θ₀ := hTr _ hA₀L
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  let l := [κ, S, funsIn M κ κ, TransitiveModel.powersetIn M κ, lStage θ₀, lOrder θ₀]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_guessStep hProdM l hl
  let G (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun p =>
      (∃ q ∈ lStage θ₀,
        (∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
          ∀ β ∈ D,
            (∃ f ∈ funsIn M κ κ, (∀ p' ∈ h, p' ∈ f) ∧
                (∀ p' ∈ f, p' ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p' = ZFSet.pair ξ z) ∧
                ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) →
            ∃ h' ∈ ran r, ZFSet.pair β h' ∈ r ∧
              ¬ ((∀ p' ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u) → p' ∈ h') ∧
                 (∀ p' ∈ h', p' ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u))) ∧
        (∀ q' ∈ lStage θ₀, ZFSet.pair q' q ∈ lOrder θ₀ →
          ¬ (∃ h D, q' = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
            ∀ β ∈ D,
              (∃ f ∈ funsIn M κ κ, (∀ p' ∈ h, p' ∈ f) ∧
                  (∀ p' ∈ f, p' ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p' = ZFSet.pair ξ z) ∧
                  ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) →
              ∃ h' ∈ ran r, ZFSet.pair β h' ∈ r ∧
                ¬ ((∀ p' ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u) → p' ∈ h') ∧
                   (∀ p' ∈ h', p' ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u)))) ∧
        ∃ h D, q = ZFSet.pair h D ∧ p ∈ h) ∨
      ((∀ q ∈ lStage θ₀,
        ¬ (∃ h D, q = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
          ∀ β ∈ D,
            (∃ f ∈ funsIn M κ κ, (∀ p' ∈ h, p' ∈ f) ∧
                (∀ p' ∈ f, p' ∈ h ∨ ∃ ξ ∈ κ, ξ ∉ α ∧ ∃ z ∈ κ, z = ∅ ∧ p' = ZFSet.pair ξ z) ∧
                ∃ y ∈ TransitiveModel.powersetIn M κ, ZFSet.pair f y ∈ S ∧ β ∈ y) →
            ∃ h' ∈ ran r, ZFSet.pair β h' ∈ r ∧
              ¬ ((∀ p' ∈ h, (∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u) → p' ∈ h') ∧
                 (∀ p' ∈ h', p' ∈ h ∧ ∃ ξ ∈ β, ∃ u ∈ α, p' = ZFSet.pair ξ u)))) ∧
       ∃ ξ ∈ α, ∃ z ∈ κ, z = ∅ ∧ p = ZFSet.pair ξ z)) (ZFSet.prod κ κ)
  let g := wfRecGraph G κ
  have hgM : g ∈ M := wfRecGraph_mem hGM hGDef hκM
  have hgFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M (ZFSet.prod κ κ)) g := by
    refine ⟨fun p hp => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
      have hValM : wfRec G α ∈ M := wfRec_mem hGM hGDef (hT hκM hα)
      have hValSub : wfRec G α ⊆ ZFSet.prod κ κ := by
        rw [wfRec_eq]; exact fun _ hx => (ZFSet.mem_sep.mp hx).1
      exact ZFSet.pair_mem_prod.mpr
        ⟨hα, (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hValM, hValSub⟩⟩
    · refine ⟨wfRec G α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  have hgApp (α : ZFSet.{u}) (hα : α ∈ κ) : apply g α = wfRec G α :=
    apply_eq_of_mem (isFunction_of_isFunc hgFunc) (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  have hRestrEq (α : ZFSet.{u}) (hα : α ∈ κ) : restrict g α = wfRecGraph G α := by
    ext p
    constructor
    · intro hp
      obtain ⟨hpg, x, hxα, y, rfl⟩ := mem_restrict.mp hp
      obtain ⟨_, _, hpEq⟩ := mem_wfRecGraph.mp hpg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      exact mem_wfRecGraph.mpr ⟨x, hxα, rfl⟩
    · intro hp
      obtain ⟨x, hxα, rfl⟩ := mem_wfRecGraph.mp hp
      exact mem_restrict.mpr
        ⟨mem_wfRecGraph.mpr ⟨x, hκOrd.isTransitive _ hα hxα, rfl⟩, x, hxα, wfRec G x, rfl⟩
  have hWO : IsStrictWellOrder (lStage θ₀) (lOrder θ₀) := isStrictWellOrder_lOrder θ₀
  have hGSpec : ∀ α ∈ κ,
      (∃ h D, ZFSet.pair h D ∈ lStage θ₀ ∧ IsCandAt κ S α (restrict g α) (ZFSet.pair h D) ∧
        (∀ q' ∈ lStage θ₀, ZFSet.pair q' (ZFSet.pair h D) ∈ lOrder θ₀ →
          ¬ IsCandAt κ S α (restrict g α) q') ∧
        apply g α = h) ∨
      ((∀ q ∈ lStage θ₀, ¬ IsCandAt κ S α (restrict g α) q) ∧ apply g α = constZero α) := by
    intro α hα
    have hrFunc : IsFunction (restrict g α) := isFunction_restrict (isFunction_of_isFunc hgFunc)
    have hrDom : α ⊆ dom (restrict g α) := by
      rw [dom_restrict, dom_eq_of_isFunc hgFunc]
      exact fun x hx => ZFSet.mem_inter.mpr ⟨hκOrd.isTransitive _ hα hx, hx⟩
    by_cases hex : ∃ q ∈ lStage θ₀, IsCandAt κ S α (restrict g α) q
    · -- Take the `lOrder θ₀`-least candidate `q₀ ∈ lStage θ₀`.
      let SSub : Set { x // x ∈ lStage θ₀ } := { x | IsCandAt κ S α (restrict g α) x.val }
      have hne : SSub.Nonempty := let ⟨q, h1, h2⟩ := hex; ⟨⟨q, h1⟩, h2⟩
      let q₀Sub := hWO.2.2.2.2.min SSub hne
      have hq₀L : q₀Sub.val ∈ lStage θ₀ := q₀Sub.property
      have hq₀C : IsCandAt κ S α (restrict g α) q₀Sub.val := hWO.2.2.2.2.min_mem SSub hne
      have hq₀Min : ∀ q' ∈ lStage θ₀, IsCandAt κ S α (restrict g α) q' →
          ZFSet.pair q' q₀Sub.val ∉ lOrder θ₀ := fun q' hq'L hq'C =>
        hWO.2.2.2.2.not_lt_min SSub (x := ⟨q', hq'L⟩) hq'C
      obtain ⟨h₀, D₀, hq₀Eq, hh₀F, hD₀C, hCand₀⟩ := hq₀C
      have hp₀L : ZFSet.pair h₀ D₀ ∈ lStage θ₀ := hq₀Eq ▸ hq₀L
      have hp₀Min : ∀ q' ∈ lStage θ₀, IsCandAt κ S α (restrict g α) q' →
          ZFSet.pair q' (ZFSet.pair h₀ D₀) ∉ lOrder θ₀ := fun q' hq'L hq'C =>
        hq₀Eq ▸ hq₀Min q' hq'L hq'C
      left
      refine ⟨h₀, D₀, hp₀L, ⟨h₀, D₀, rfl, hh₀F, hD₀C, hCand₀⟩,
        fun q' hq'L hlt hq'C => hp₀Min q' hq'L hq'C hlt, ?_⟩
      rw [hgApp α hα, wfRec_eq, ← hRestrEq α hα]
      ext p; simp only [G, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, ⟨q, hqL, hqRaw, hqMinRaw, h, D, hqEq, hph⟩ | ⟨hNone, _⟩⟩
        · have hqC : IsCandAt κ S α (restrict g α) q :=
            (isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom (hT hLθ₀M hqL)).mpr hqRaw
          have hqEq0 : q = ZFSet.pair h₀ D₀ := by
            by_contra hne'
            rcases hWO.2.2.2.1 q hqL (ZFSet.pair h₀ D₀) hp₀L with hlt | heq | hgt
            · exact hp₀Min q hqL hqC hlt
            · exact hne' heq
            · exact hqMinRaw _ hp₀L hgt ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom
                (hT hLθ₀M hp₀L)).mp ⟨h₀, D₀, rfl, hh₀F, hD₀C, hCand₀⟩)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqEq.symm.trans hqEq0)
          exact hph
        · exact (hNone _ hp₀L ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom
            (hT hLθ₀M hp₀L)).mp ⟨h₀, D₀, rfl, hh₀F, hD₀C, hCand₀⟩)).elim
      · intro hph₀
        have hpProd : p ∈ ZFSet.prod κ κ := by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hh₀F.1 hph₀)
          exact ZFSet.pair_mem_prod.mpr ⟨hκOrd.isTransitive _ hα ha, hκOrd.isTransitive _ hα hb⟩
        refine ⟨hpProd, Or.inl ⟨ZFSet.pair h₀ D₀, hp₀L,
          (isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom (hT hLθ₀M hp₀L)).mp
            ⟨h₀, D₀, rfl, hh₀F, hD₀C, hCand₀⟩,
          fun q' hq'L hlt hq'Raw => hp₀Min q' hq'L
            ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom (hT hLθ₀M hq'L)).mpr hq'Raw) hlt,
          h₀, D₀, rfl, hph₀⟩⟩
    · right
      have hNone : ∀ q ∈ lStage θ₀, ¬ IsCandAt κ S α (restrict g α) q := fun q hqL hqC =>
        hex ⟨q, hqL, hqC⟩
      refine ⟨hNone, ?_⟩
      rw [hgApp α hα, wfRec_eq, ← hRestrEq α hα]
      ext p; simp only [G, constZero, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, ⟨q, hqL, hqRaw, _⟩ | ⟨_, ξ, hξα, _, _, rfl, rfl⟩⟩
        · exact (hNone q hqL ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom
            (hT hLθ₀M hqL)).mpr hqRaw)).elim
        · have h0α : (∅ : ZFSet.{u}) ∈ α := by
            have h0Ord : ZFSet.IsOrdinal (∅ : ZFSet.{u}) :=
              Ordinal.toZFSet_zero ▸ ZFSet.isOrdinal_toZFSet 0
            rcases ZFSet.IsOrdinal.mem_trichotomous h0Ord (hκOrd.mem hα) with hlt | heq | hgt
            · exact hlt
            · exact (ZFSet.notMem_empty ξ (heq ▸ hξα)).elim
            · exact (ZFSet.notMem_empty _ hgt).elim
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξα, h0α⟩, ξ, hξα, rfl⟩
      · rintro ⟨_, ξ, hξα, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hκOrd.isTransitive _ hα hξα, h0κ⟩,
          Or.inr ⟨fun q hqL hqRaw => hNone q hqL
            ((isCandAt_iff_raw hκM hκOrd h0κ hSys hα hrFunc hrDom (hT hLθ₀M hqL)).mpr hqRaw),
            ξ, hξα, ∅, h0κ, rfl, rfl⟩⟩
  refine ⟨θ₀, g, hθ₀Lim, hθ₀Om, hθ₀M, hLθ₀M, hOθ₀M, hκL, hSL, hFunsL, hPowκL, hPowProdL,
    hgM, hgFunc, fun α hα => ?_, fun α hα h D hqL hCand hMin => ?_⟩
  · rcases hGSpec α hα with ⟨h, D, _, ⟨h', D', hp, hhF, _⟩, _, hEq⟩ | ⟨_, hEq⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq ▸ hhF
    · exact hEq ▸ isFunc_constZero (hκOrd.mem hα)
  · rcases hGSpec α hα with ⟨h', D', hq'L, hCand', hMin', hEq⟩ | ⟨hNone, _⟩
    · have hqEq : ZFSet.pair h' D' = ZFSet.pair h D := by
        by_contra hne
        rcases hWO.2.2.2.1 _ hq'L _ hqL with hlt | heq | hgt
        · exact hMin _ hq'L hlt hCand'
        · exact hne heq
        · exact hMin' _ hqL hgt hCand
      exact hEq.trans (ZFSet.pair_inj.mp hqEq).1
    · exact (hNone _ hqL hCand).elim

end TopologyByExample.Forcing
