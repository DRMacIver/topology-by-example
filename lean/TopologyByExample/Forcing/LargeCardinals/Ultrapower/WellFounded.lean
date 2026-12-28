/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Basic

/-!
# Well-foundedness of the ultrapower

The membership relation of the ultrapower is well-founded. The model peels off minimal elements by a
recursion, which gives a collapse function in the model for the functions with values in a fixed
set.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Peeling recursion step for the internal Mostowski collapse on `(D, R)`. -/
private def ultPeelStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (D R _x r : ZFSet.{u}) : ZFSet.{u} :=
  let prev := ZFSet.sUnion (ran r)
  ZFSet.sep (fun p => ∃ g ∈ D, (∀ h ∈ D, ZFSet.pair h g ∈ R → h ∈ dom prev) ∧
      ∃ W ∈ TransitiveModel.powersetIn M (ran prev), p = ZFSet.pair g W ∧
      ∀ w ∈ ran prev, w ∈ W ↔ ∃ h ∈ dom prev, ZFSet.pair h g ∈ R ∧ ZFSet.pair h w ∈ prev)
    (ZFSet.prod D (TransitiveModel.powersetIn M (ran prev)))

private theorem ultPeelStep_mem {D R x r : ZFSet.{u}}
    (hDM : D ∈ M) (hRM : R ∈ M) (hrM : r ∈ M) : ultPeelStep M D R x r ∈ M := by
  unfold ultPeelStep
  let prev := ZFSet.sUnion (ran r)
  have hprevM : prev ∈ M := TransitiveModel.sUnion_mem (ran_mem hrM)
  have hRanM : ran prev ∈ M := ran_mem hprevM
  have hPowM : TransitiveModel.powersetIn M (ran prev) ∈ M := TransitiveModel.powersetIn_mem hRanM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=D, 2=R, 3=prev, 4=P(ran prev), 5=ran prev`
      ∃ g ∈ ρ 1, (∀ h ∈ ρ 1, ZFSet.pair h g ∈ ρ 2 → h ∈ dom (ρ 3)) ∧
        ∃ W ∈ ρ 4, ρ 0 = ZFSet.pair g W ∧
        ∀ w ∈ ρ 5, w ∈ W ↔ ∃ h ∈ dom (ρ 3), ZFSet.pair h g ∈ ρ 2 ∧ ZFSet.pair h w ∈ ρ 3) :=
    PureDelta0.bex 1
      ((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.mem_dom 0 5))).and
        (PureDelta0.bex 5
          ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.ball 7
              ((PureDelta0.mem 0 1).iff
                (PureDelta0.bex_dom 6
                  ((PureDelta0.pair_mem 0 3 6).and (PureDelta0.pair_mem 0 1 7))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [D, R, prev,
      TransitiveModel.powersetIn M (ran prev), ran prev] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl) (TransitiveModel.prod_mem hDM hPowM)

private theorem definable3_ultPeelStep {D R : ZFSet.{u}} (hDM : D ∈ M) (hRM : R ∈ M) :
    Definable3 M (fun x r z => z = ultPeelStep M D R x r) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `prev = ⋃₀ (ran r)` is `Δ₀` definable; express `z = ultPeelStep M D R x r` using
  -- `∃ prev ∈ M, prev = ⋃₀ (ran r) ∧ ...`
  have hPrevDef : Definable2 M (fun r prev => prev = ZFSet.sUnion (ran r)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ a ∈ ρ 1, ∃ t ∈ ran (ρ 0), a ∈ t) ∧ (∀ t ∈ ran (ρ 0), t ⊆ ρ 1)) :=
      (PureDelta0.ball 1 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
        (PureDelta0.ball_ran 0 (PureDelta0.subset 0 2))
    refine (hRaw.toDefinablePred (M := M)).of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨h1, h2⟩; ext a; rw [ZFSet.mem_sUnion]
      exact ⟨h1 a, fun ⟨t, ht, hat⟩ => h2 t ht hat⟩
    · intro heq; rw [heq]
      exact ⟨fun a ha => ZFSet.mem_sUnion.mp ha, fun t ht a ha => ZFSet.mem_sUnion.mpr ⟨t, ht, ha⟩⟩
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=prev, 1=z, 2=D, 3=R`
      (∀ p ∈ ρ 1, ∃ g ∈ ρ 2, (∀ h ∈ ρ 2, ZFSet.pair h g ∈ ρ 3 → h ∈ dom (ρ 0)) ∧
        ∃ W, p = ZFSet.pair g W ∧ W ⊆ ran (ρ 0) ∧
          ∀ w ∈ ran (ρ 0), w ∈ W ↔ ∃ h ∈ dom (ρ 0), ZFSet.pair h g ∈ ρ 3 ∧ ZFSet.pair h w ∈ ρ 0) ∧
      (∀ g ∈ ρ 2, (∀ h ∈ ρ 2, ZFSet.pair h g ∈ ρ 3 → h ∈ dom (ρ 0)) →
        ∃ p ∈ ρ 1, ∃ a b, p = ZFSet.pair a b ∧ a = g)) := by
    have hInner : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=prev, 2=z, 3=D, 4=R`
        ∃ g ∈ ρ 3, (∀ h ∈ ρ 3, ZFSet.pair h g ∈ ρ 4 → h ∈ dom (ρ 1)) ∧
          ∃ a b, ρ 0 = ZFSet.pair a b ∧ a = g ∧
          (∀ w ∈ b, w ∈ ran (ρ 1)) ∧
          ∀ w ∈ ran (ρ 1), w ∈ b ↔ ∃ h ∈ dom (ρ 1), ZFSet.pair h g ∈ ρ 4 ∧ ZFSet.pair h w ∈ ρ 1) :=
      PureDelta0.bex 3
        ((PureDelta0.ball 4 ((PureDelta0.pair_mem 0 1 6).imp (PureDelta0.mem_dom 0 3))).and
          (PureDelta0.bex_pair 1
            ((PureDelta0.eq 1 2).and
              ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 5)).and
                (PureDelta0.ball_ran 4
                  ((PureDelta0.mem 0 1).iff
                    (PureDelta0.bex_dom 5
                      ((PureDelta0.pair_mem 0 4 9).and (PureDelta0.pair_mem 0 1 6)))))))))
    have hPart1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ p ∈ ρ 1, ∃ g ∈ ρ 2, (∀ h ∈ ρ 2, ZFSet.pair h g ∈ ρ 3 → h ∈ dom (ρ 0)) ∧
          ∃ W, p = ZFSet.pair g W ∧ W ⊆ ran (ρ 0) ∧
            ∀ w ∈ ran (ρ 0), w ∈ W ↔
              ∃ h ∈ dom (ρ 0), ZFSet.pair h g ∈ ρ 3 ∧ ZFSet.pair h w ∈ ρ 0) :=
      (PureDelta0.ball 1 hInner).of_iff fun ρ =>
        forall_congr' fun p => imp_congr_right fun _ =>
          exists_congr fun g => and_congr_right fun _ => and_congr_right fun _ =>
            ⟨fun ⟨a, b, hp, hag, hsub, hiff⟩ => ⟨b, hag ▸ hp, hsub, hiff⟩,
             fun ⟨W, hp, hsub, hiff⟩ => ⟨g, W, hp, rfl, hsub, hiff⟩⟩
    have hPart2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ g ∈ ρ 2, (∀ h ∈ ρ 2, ZFSet.pair h g ∈ ρ 3 → h ∈ dom (ρ 0)) →
          ∃ p ∈ ρ 1, ∃ a b, p = ZFSet.pair a b ∧ a = g) :=
      PureDelta0.ball 2
        ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp (PureDelta0.mem_dom 0 2))).imp
          (PureDelta0.bex 2 (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3))))
    exact hPart1.and hPart2
  have hStepDef := (((hStepRaw.toDefinablePred (M := M)).reindex
    (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1 | n => n)).spec hDM).spec hRM
  have hFull : DefinablePred M (fun ρ =>
      ∃ prev ∈ M, prev = ZFSet.sUnion (ran (ρ 1)) ∧
        (∀ p ∈ ρ 2, ∃ g ∈ D, (∀ h ∈ D, ZFSet.pair h g ∈ R → h ∈ dom prev) ∧
          ∃ W, p = ZFSet.pair g W ∧ W ⊆ ran prev ∧
            ∀ w ∈ ran prev, w ∈ W ↔
              ∃ h ∈ dom prev, ZFSet.pair h g ∈ R ∧ ZFSet.pair h w ∈ prev) ∧
        (∀ g ∈ D, (∀ h ∈ D, ZFSet.pair h g ∈ R → h ∈ dom prev) →
          ∃ p ∈ ρ 2, ∃ a b, p = ZFSet.pair a b ∧ a = g)) :=
    (DefinablePred.ex ((hPrevDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hStepDef.reindex (fun | 0 => 0 | 1 => 3 | n => n)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => ?_
  unfold ultPeelStep
  set prev := ZFSet.sUnion (ran (ρ 1))
  have hprevM : prev ∈ M := TransitiveModel.sUnion_mem (ran_mem (hρ 1))
  have hRanM : ran prev ∈ M := ran_mem hprevM
  constructor
  · rintro ⟨prev', _, rfl, h1, h2⟩
    ext p; rw [ZFSet.mem_sep]
    constructor
    · intro hpz
      obtain ⟨g, hgD, hready, W, rfl, hWsub, hWiff⟩ := h1 p hpz
      have hWM : W ∈ M := hT (hT (hρ 2) hpz) (ZFSet.mem_pair.mpr (Or.inr rfl)) |> fun h =>
        hT h (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hWP : W ∈ TransitiveModel.powersetIn M (ran prev) :=
        (TransitiveModel.mem_powersetIn hRanM).mpr ⟨hWM, hWsub⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hgD, hWP⟩, g, hgD, hready, W, hWP, rfl, hWiff⟩
    · rintro ⟨_, g, hgD, hready, W, hWP, rfl, hWiff⟩
      obtain ⟨p', hp'z, a, b, rfl, rfl⟩ := h2 g hgD hready
      obtain ⟨g', _, _, W', hpEq, hW'sub, hW'iff⟩ := h1 _ hp'z
      obtain ⟨rfl, hWb⟩ := ZFSet.pair_inj.mp hpEq
      subst hWb
      have hWEq : W = b := by
        have hWsub := ((TransitiveModel.mem_powersetIn hRanM).mp hWP).2
        ext w
        exact ⟨fun hw => (hW'iff w (hWsub hw)).mpr ((hWiff w (hWsub hw)).mp hw),
               fun hw => (hWiff w (hW'sub hw)).mpr ((hW'iff w (hW'sub hw)).mp hw)⟩
      exact hWEq ▸ hp'z
  · intro heq; rw [heq]
    refine ⟨prev, hprevM, rfl, fun p hp => ?_, fun g hgD hready => ?_⟩
    · obtain ⟨_, g, hgD, hready, W, hWP, rfl, hWiff⟩ := ZFSet.mem_sep.mp hp
      exact ⟨g, hgD, hready, W, rfl, ((TransitiveModel.mem_powersetIn hRanM).mp hWP).2, hWiff⟩
    · let W := ZFSet.sep (fun w =>
          ∃ h ∈ dom prev, ZFSet.pair h g ∈ R ∧ ZFSet.pair h w ∈ prev) (ran prev)
      have hWM : W ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ h ∈ dom (ρ 1), ZFSet.pair h (ρ 2) ∈ ρ 3 ∧ ZFSet.pair h (ρ 0) ∈ ρ 1) :=
          PureDelta0.bex_dom 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 2))
        have hD1 := hRaw.toDefinable1 (M := M) [prev, g, R] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hprevM
          · exact hT hDM hgD
          · exact hRM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hRanM
      have hWP : W ∈ TransitiveModel.powersetIn M (ran prev) :=
        (TransitiveModel.mem_powersetIn hRanM).mpr ⟨hWM, ZFSet.sep_subset⟩
      exact ⟨ZFSet.pair g W, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hgD, hWP⟩,
        g, hgD, hready, W, hWP, rfl, fun w hw => by
          have hw' : w ∈ ran prev := hw
          simp only [W, ZFSet.mem_sep, hw', true_and]; rfl⟩, g, W, rfl, rfl⟩

/-- Basic properties of the peeling sequence `peel ξ := wfRec (ultPeelStep M D R) ξ` on ordinals:
functionality, monotonicity, and the collapse equation on `dom (peel ξ)`. -/
private theorem ultPeel_props {D R : ZFSet.{u}} (hDM : D ∈ M) (hRM : R ∈ M)
    {ξ : ZFSet.{u}} (hξM : ξ ∈ M) (hξOrd : ZFSet.IsOrdinal ξ) :
    let peel := wfRec (ultPeelStep M D R)
    IsFunction (peel ξ) ∧ dom (peel ξ) ⊆ D ∧
    (∀ η ∈ ξ, peel η ⊆ peel ξ) ∧
    (∀ g ∈ dom (peel ξ),
      (∀ h ∈ D, ZFSet.pair h g ∈ R → ∃ η ∈ ξ, h ∈ dom (peel η)) ∧
      (∀ w, w ∈ apply (peel ξ) g ↔
        ∃ h ∈ D, ZFSet.pair h g ∈ R ∧ ∃ η ∈ ξ, h ∈ dom (peel η) ∧ w = apply (peel η) h)) := by
  induction ξ using ZFSet.inductionOn with
  | h ξ ih =>
    intro peel
    have hPeelEq : peel ξ = ultPeelStep M D R ξ (wfRecGraph (ultPeelStep M D R) ξ) :=
      wfRec_eq _ ξ
    let prev := ZFSet.sUnion (ran (wfRecGraph (ultPeelStep M D R) ξ))
    have hprevMem : ∀ p, p ∈ prev ↔ ∃ η ∈ ξ, p ∈ peel η := fun p => by
      simp only [prev, ZFSet.mem_sUnion, mem_ran, mem_wfRecGraph]
      constructor
      · rintro ⟨t, ⟨η, η', hη', hp⟩, hpt⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨η, hη', hpt⟩
      · rintro ⟨η, hη, hp⟩
        exact ⟨peel η, ⟨η, η, hη, rfl⟩, hp⟩
    have hprevFn : IsFunction prev := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
      · obtain ⟨η, hη, hpη⟩ := (hprevMem p).mp hp
        exact (ih η hη (TransitiveModel.trans hξM hη) (hξOrd.mem hη)).1.1 p hpη
      · obtain ⟨η₁, hη₁, hp₁⟩ := (hprevMem _).mp h1
        obtain ⟨η₂, hη₂, hp₂⟩ := (hprevMem _).mp h2
        rcases ZFSet.IsOrdinal.mem_trichotomous (hξOrd.mem hη₁) (hξOrd.mem hη₂) with hlt | rfl | hgt
        · have hsub := (ih η₂ hη₂ (TransitiveModel.trans hξM hη₂) (hξOrd.mem hη₂)).2.2.1 η₁ hlt
          exact (ih η₂ hη₂ (TransitiveModel.trans hξM hη₂) (hξOrd.mem hη₂)).1.2 a b₁ b₂
            (hsub hp₁) hp₂
        · exact (ih η₁ hη₁ (TransitiveModel.trans hξM hη₁) (hξOrd.mem hη₁)).1.2 a b₁ b₂ hp₁ hp₂
        · have hsub := (ih η₁ hη₁ (TransitiveModel.trans hξM hη₁) (hξOrd.mem hη₁)).2.2.1 η₂ hgt
          exact (ih η₁ hη₁ (TransitiveModel.trans hξM hη₁) (hξOrd.mem hη₁)).1.2 a b₁ b₂
            hp₁ (hsub hp₂)
    have hprevDom : ∀ h, h ∈ dom prev ↔ ∃ η ∈ ξ, h ∈ dom (peel η) := fun h => by
      simp only [mem_dom, hprevMem]
      exact ⟨fun ⟨w, η, hη, hp⟩ => ⟨η, hη, w, hp⟩, fun ⟨η, hη, w, hp⟩ => ⟨w, η, hη, hp⟩⟩
    have hprevM : prev ∈ M := TransitiveModel.sUnion_mem (ran_mem (wfRecGraph_mem
      (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM) hξM))
    have hFn : IsFunction (peel ξ) := by
      refine ⟨fun p hp => ?_, fun g W₁ W₂ h1 h2 => ?_⟩
      · rw [hPeelEq, ultPeelStep, ZFSet.mem_sep] at hp
        obtain ⟨_, g, _, _, W, _, rfl, _⟩ := hp
        exact ⟨g, W, rfl⟩
      · rw [hPeelEq, ultPeelStep, ZFSet.mem_sep] at h1 h2
        obtain ⟨h1prod, _, _, _, _, h1WP, hp1, hiff1⟩ := h1
        obtain ⟨h2prod, _, _, _, _, h2WP, hp2, hiff2⟩ := h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        have hW₁Sub := ((TransitiveModel.mem_powersetIn (ran_mem hprevM)).mp h1WP).2
        have hW₂Sub := ((TransitiveModel.mem_powersetIn (ran_mem hprevM)).mp h2WP).2
        ext w
        exact ⟨fun hw => (hiff2 w (hW₁Sub hw)).mpr ((hiff1 w (hW₁Sub hw)).mp hw),
               fun hw => (hiff1 w (hW₂Sub hw)).mpr ((hiff2 w (hW₂Sub hw)).mp hw)⟩
    have hDomSub : dom (peel ξ) ⊆ D := fun g hg => by
      obtain ⟨W, hgW⟩ := mem_dom.mp hg
      rw [hPeelEq, ultPeelStep, ZFSet.mem_sep] at hgW
      exact (ZFSet.pair_mem_prod.mp hgW.1).1
    have hMono : ∀ η ∈ ξ, peel η ⊆ peel ξ := fun η hη p hp => by
      have hηProps := ih η hη (TransitiveModel.trans hξM hη) (hξOrd.mem hη)
      obtain ⟨g, W, rfl⟩ := hηProps.1.1 p hp
      have hgDomη : g ∈ dom (peel η) := mem_dom.mpr ⟨W, hp⟩
      have hgD : g ∈ D := hηProps.2.1 hgDomη
      have hWEq : W = apply (peel η) g := (apply_eq_of_mem hηProps.1 hp).symm
      have hready : ∀ h ∈ D, ZFSet.pair h g ∈ R → h ∈ dom prev := fun h hhD hhg => by
        obtain ⟨ζ, hζη, hhζ⟩ := (hηProps.2.2.2 g hgDomη).1 h hhD hhg
        exact (hprevDom h).mpr ⟨ζ, hξOrd.isTransitive.mem_trans hζη hη, hhζ⟩
      have hWSub : W ⊆ ran prev := fun w hw => by
        obtain ⟨h, _, _, ζ, hζη, hhζ, rfl⟩ := ((hηProps.2.2.2 g hgDomη).2 w).mp (hWEq ▸ hw)
        have hζProps := ih ζ (hξOrd.isTransitive.mem_trans hζη hη)
          (TransitiveModel.trans hξM (hξOrd.isTransitive.mem_trans hζη hη))
          (hξOrd.mem (hξOrd.isTransitive.mem_trans hζη hη))
        exact mem_ran.mpr ⟨h, (hprevMem _).mpr ⟨ζ, hξOrd.isTransitive.mem_trans hζη hη,
          pair_apply_mem hζProps.1 hhζ⟩⟩
      have hWM : W ∈ M := TransitiveModel.trans (TransitiveModel.trans
        (wfRec_mem (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM)
          (TransitiveModel.trans hξM hη)) hp) (ZFSet.mem_pair.mpr (Or.inr rfl)) |> fun h =>
        TransitiveModel.trans h (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hWP : W ∈ TransitiveModel.powersetIn M (ran prev) :=
        (TransitiveModel.mem_powersetIn (ran_mem hprevM)).mpr ⟨hWM, hWSub⟩
      rw [hPeelEq, ultPeelStep, ZFSet.mem_sep]
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hgD, hWP⟩, g, hgD, hready, W, hWP, rfl, fun w _ => ?_⟩
      rw [hWEq, (hηProps.2.2.2 g hgDomη).2 w]
      constructor
      · rintro ⟨h, _, hhg, ζ, hζη, hhζ, rfl⟩
        have hζξ := hξOrd.isTransitive.mem_trans hζη hη
        have hζFn := (ih ζ hζξ (TransitiveModel.trans hξM hζξ) (hξOrd.mem hζξ)).1
        exact ⟨h, (hprevDom h).mpr ⟨ζ, hζξ, hhζ⟩, hhg,
          (hprevMem _).mpr ⟨ζ, hζξ, pair_apply_mem hζFn hhζ⟩⟩
      · rintro ⟨h, hhDom, hhg, hhw⟩
        obtain ⟨ζ, hζξ, hhζ⟩ := (hprevDom h).mp hhDom
        have hhD : h ∈ D := (ih ζ hζξ (TransitiveModel.trans hξM hζξ) (hξOrd.mem hζξ)).2.1 hhζ
        obtain ⟨ζ', hζ'η, hhζ'⟩ := (hηProps.2.2.2 g hgDomη).1 h hhD hhg
        have hζ'ξ := hξOrd.isTransitive.mem_trans hζ'η hη
        have hζ'Fn := (ih ζ' hζ'ξ (TransitiveModel.trans hξM hζ'ξ) (hξOrd.mem hζ'ξ)).1
        have hwEq : w = apply (peel ζ') h :=
          hprevFn.2 h w (apply (peel ζ') h) hhw
            ((hprevMem _).mpr ⟨ζ', hζ'ξ, pair_apply_mem hζ'Fn hhζ'⟩)
        exact ⟨h, hhD, hhg, ζ', hζ'η, hhζ', hwEq⟩
    refine ⟨hFn, hDomSub, hMono, fun g hg => ?_⟩
    have hpg := pair_apply_mem hFn hg
    have hpg' : ZFSet.pair g (apply (peel ξ) g) ∈
        ultPeelStep M D R ξ (wfRecGraph (ultPeelStep M D R) ξ) := hPeelEq ▸ hpg
    rw [ultPeelStep, ZFSet.mem_sep] at hpg'
    obtain ⟨hprod, _, _, hready, _, _, hpEq, hWiff⟩ := hpg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    have hWSub := ((TransitiveModel.mem_powersetIn (ran_mem hprevM)).mp
      (ZFSet.pair_mem_prod.mp hprod).2).2
    refine ⟨fun h hhD hhg => (hprevDom h).mp (hready h hhD hhg), fun w => ?_⟩
    constructor
    · intro hw
      obtain ⟨h, hhDom, hhg, hhw⟩ := (hWiff w (hWSub hw)).mp hw
      obtain ⟨η, hηξ, hhη⟩ := (hprevDom h).mp hhDom
      have hηProps := ih η hηξ (TransitiveModel.trans hξM hηξ) (hξOrd.mem hηξ)
      have hwEq : w = apply (peel η) h :=
        hprevFn.2 h w (apply (peel η) h) hhw
          ((hprevMem _).mpr ⟨η, hηξ, pair_apply_mem hηProps.1 hhη⟩)
      exact ⟨h, hηProps.2.1 hhη, hhg, η, hηξ, hhη, hwEq⟩
    · rintro ⟨h, _, hhg, η, hηξ, hhη, rfl⟩
      have hηFn := (ih η hηξ (TransitiveModel.trans hξM hηξ) (hξOrd.mem hηξ)).1
      have hhw : ZFSet.pair h (apply (peel η) h) ∈ prev :=
        (hprevMem _).mpr ⟨η, hηξ, pair_apply_mem hηFn hhη⟩
      exact (hWiff _ (mem_ran.mpr ⟨h, hhw⟩)).mpr ⟨h, (hprevDom h).mpr ⟨η, hηξ, hhη⟩, hhg, hhw⟩

/-- The peeling recursion stabilizes before `δ = cardSuccIn M (D ∪ ω)`. -/
private theorem ultPeel_stabilizes {D R : ZFSet.{u}} (hDM : D ∈ M) (hRM : R ∈ M) :
    let peel := wfRec (ultPeelStep M D R)
    let δ := cardSuccIn M (D ∪ ZFSet.omega.{u})
    ∃ ξ₀ ∈ δ, dom (peel (insert ξ₀ ξ₀)) ⊆ dom (peel ξ₀) := by
  intro peel δ
  have hpeelM : ∀ ξ ∈ M, peel ξ ∈ M := fun _ hξ =>
    wfRec_mem (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM) hξ
  have hpeelDef : Definable2 M (fun ξ f => f = peel ξ) :=
    wfRec_definable (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM)
  have hDWM : D ∪ ZFSet.omega.{u} ∈ M := TransitiveModel.union_mem hDM TransitiveModel.omega_mem
  have hδM : δ ∈ M := cardSuccIn_mem hDWM
  have hδCard : IsCardinalIn M δ := isCardinalIn_cardSuccIn hDWM
  have hWδ : ZFSet.omega.{u} ⊆ δ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hδCard.1 with hlt | heq | hgt
    · exact hδCard.1.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exact (not_hasInjectionIn_cardSuccIn hDWM
        (hasInjectionIn_trans hδM TransitiveModel.omega_mem hDWM
          (hasInjectionIn_of_subset hδM (isOrdinal_omega.isTransitive _ hgt))
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun z hz =>
            ZFSet.mem_union.mpr (Or.inr hz)))).elim
  have hδLim : IsLimitOrdinal δ := isLimitOrdinal_of_isCardinalIn hδM hδCard hWδ
  by_contra hno
  push Not at hno
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hDM
  let inj := ZFSet.sep (fun p => ∃ ξ ∈ δ, ∃ g ∈ D, p = ZFSet.pair ξ g ∧
      g ∈ dom (peel (insert ξ ξ)) ∧ g ∉ dom (peel ξ) ∧
      ∃ η ∈ γ, ZFSet.pair η g ∈ e ∧
        ∀ ζ ∈ η, ∀ g' ∈ D, ZFSet.pair ζ g' ∈ e →
          ¬ (g' ∈ dom (peel (insert ξ ξ)) ∧ g' ∉ dom (peel ξ))) (ZFSet.prod δ D)
  have hinjM : inj ∈ M := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hDiffDef : DefinablePred M (fun ρ => ρ 0 ∈ dom (ρ 2) ∧ ρ 0 ∉ dom (ρ 1)) :=
      ((Delta0Pred.mem_dom hT hNe 0 2).and (Delta0Pred.mem_dom hT hNe 0 1).not).toDefinable
    have hInner := DefinablePred.bex_const hT hγM
      ((Delta0Pred.pair_mem_const hT hNe heM 0 1).toDefinable.and
        (DefinablePred.ball hT 0
          (DefinablePred.ball_const hT hDM
            ((Delta0Pred.pair_mem_const hT hNe heM 1 0).toDefinable.imp
              (hDiffDef.reindex (fun | 0 => 0 | 1 => 5 | 2 => 4 | n => n)).not))))
    have hG := DefinablePred.bex_const hT hDM
      ((Delta0Pred.isPair hT hNe 4 0 5).toDefinable.and
        ((hDiffDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).and hInner))
    have hP : Definable1 M (fun p => ∃ ξ ∈ δ, ∃ s ∈ M, s = insert ξ ξ ∧
        ∃ f₁ ∈ M, f₁ = peel ξ ∧ ∃ f₂ ∈ M, f₂ = peel s ∧
        ∃ g ∈ D, p = ZFSet.pair ξ g ∧ g ∈ dom f₂ ∧ g ∉ dom f₁ ∧
        ∃ η ∈ γ, ZFSet.pair η g ∈ e ∧
          ∀ ζ ∈ η, ∀ g' ∈ D, ZFSet.pair ζ g' ∈ e → ¬ (g' ∈ dom f₂ ∧ g' ∉ dom f₁)) :=
      (DefinablePred.bex_const hT hδM
        (DefinablePred.ex
          ((Delta0Pred.isSucc hT hNe 1 0).toDefinable.and
            (DefinablePred.ex
              ((hpeelDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                (DefinablePred.ex
                  ((hpeelDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and hG))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
    refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hδM hDM)
    refine exists_congr fun ξ => and_congr_right fun hξ => ?_
    have hξM := hT hδM hξ
    have hsM := TransitiveModel.insert_mem hξM hξM
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, g, hgD, hrest⟩
      exact ⟨g, hgD, hrest⟩
    · rintro ⟨g, hgD, hrest⟩
      exact ⟨insert ξ ξ, hsM, rfl, peel ξ, hpeelM ξ hξM, rfl,
        peel (insert ξ ξ), hpeelM _ hsM, rfl, g, hgD, hrest⟩
  have hinj : IsInjection δ D inj := by
    refine ⟨⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ g _ h1 h2 => ?_⟩
    · have hnotSub := hno ξ hξ
      have hex : ∃ g ∈ D, g ∈ dom (peel (insert ξ ξ)) ∧ g ∉ dom (peel ξ) := by
        by_contra hnone; push Not at hnone
        apply hnotSub; intro g hg
        have hgD := (ultPeel_props hDM hRM (TransitiveModel.trans hδM (hδLim.2.2 ξ hξ))
          (hδCard.1.mem (hδLim.2.2 ξ hξ))).2.1 hg
        exact hnone g hgD hg
      obtain ⟨g₀, hg₀D, hg₀2, hg₀1⟩ := hex
      obtain ⟨η₀, hη₀γ, hη₀g₀⟩ := heSurj g₀ hg₀D
      let E : Set Ordinal.{u} := { rk | ∃ η ∈ γ, rk = η.rank ∧ ∃ g ∈ D,
        ZFSet.pair η g ∈ e ∧ g ∈ dom (peel (insert ξ ξ)) ∧ g ∉ dom (peel ξ) }
      obtain ⟨η, hηγ, hηr, g, hgD, hηg, hg2, hg1⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E
          ⟨η₀.rank, η₀, hη₀γ, rfl, g₀, hg₀D, hη₀g₀, hg₀2, hg₀1⟩
      have hMin : ∀ ζ ∈ η, ∀ g' ∈ D, ZFSet.pair ζ g' ∈ e →
          ¬ (g' ∈ dom (peel (insert ξ ξ)) ∧ g' ∉ dom (peel ξ)) :=
        fun ζ hζ g' hg' hζg' ⟨h2', h1'⟩ =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
            ⟨ζ, hγOrd.isTransitive.mem_trans hζ hηγ, rfl, g', hg', hζg', h2', h1'⟩
            (hηr ▸ ZFSet.rank_lt_of_mem hζ)
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hgD⟩,
        ξ, hξ, g, hgD, rfl, hg2, hg1, η, hηγ, hηg, hMin⟩, fun g₁ hg₁ => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hg₁2, hg₁1, η₁, hη₁γ, hη₁g₁, hMin₁⟩ := ZFSet.mem_sep.mp hg₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hg₁D : g₁ ∈ D := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hg₁)).2
      have hηEq : η₁ = η := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hη₁γ) (hγOrd.mem hηγ) with
          hlt | heq | hgt
        · exact (hMin η₁ hlt g₁ hg₁D hη₁g₁ ⟨hg₁2, hg₁1⟩).elim
        · exact heq
        · exact (hMin₁ η hgt g hgD hηg ⟨hg2, hg1⟩).elim
      subst hηEq
      exact (isFunction_of_isFunc heFunc).2 η₁ g₁ g hη₁g₁ hηg
    · obtain ⟨_, _, _, _, _, hp1, hg2_1, hg1_1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, hg2_2, hg1_2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδCard.1.mem hξ₁) (hδCard.1.mem hξ₂) with
        hlt | heq | hgt
      · exfalso
        have hsLe : insert ξ₁ ξ₁ ∈ ξ₂ ∨ insert ξ₁ ξ₁ = ξ₂ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδCard.1.mem hξ₁))
              (hδCard.1.mem hξ₂) with h | h | h
          · exact Or.inl h
          · exact Or.inr h
          · rcases ZFSet.mem_insert_iff.mp h with rfl | h'
            · exact (ZFSet.mem_irrefl _ hlt).elim
            · exact (ZFSet.mem_irrefl _ ((hδCard.1.mem hξ₂).isTransitive.mem_trans h' hlt)).elim
        rcases hsLe with hlt' | hEq'
        · have hsub := (ultPeel_props hDM hRM (TransitiveModel.trans hδM hξ₂)
            (hδCard.1.mem hξ₂)).2.2.1 (insert ξ₁ ξ₁) hlt'
          obtain ⟨w, hgw⟩ := mem_dom.mp hg2_1
          exact hg1_2 (mem_dom.mpr ⟨w, hsub hgw⟩)
        · exact hg1_2 (hEq' ▸ hg2_1)
      · exact heq
      · exfalso
        have hsLe : insert ξ₂ ξ₂ ∈ ξ₁ ∨ insert ξ₂ ξ₂ = ξ₁ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδCard.1.mem hξ₂))
              (hδCard.1.mem hξ₁) with h | h | h
          · exact Or.inl h
          · exact Or.inr h
          · rcases ZFSet.mem_insert_iff.mp h with rfl | h'
            · exact (ZFSet.mem_irrefl _ hgt).elim
            · exact (ZFSet.mem_irrefl _ ((hδCard.1.mem hξ₁).isTransitive.mem_trans h' hgt)).elim
        rcases hsLe with hlt' | hEq'
        · have hsub := (ultPeel_props hDM hRM (TransitiveModel.trans hδM hξ₁)
            (hδCard.1.mem hξ₁)).2.2.1 (insert ξ₂ ξ₂) hlt'
          obtain ⟨w, hgw⟩ := mem_dom.mp hg2_2
          exact hg1_1 (mem_dom.mpr ⟨w, hsub hgw⟩)
        · exact hg1_1 (hEq' ▸ hg2_2)
  exact not_hasInjectionIn_cardSuccIn hDWM (hasInjectionIn_trans hδM hDM hDWM ⟨inj, hinjM, hinj⟩
    (hasInjectionIn_of_subset hDM fun z hz => ZFSet.mem_union.mpr (Or.inl hz)))

/-- **Existence of Internal Collapse & Genuine Well-Foundedness on `D = funsIn M P V`**:
There exists an ordinal `δ ∈ M` such that the peeling recursion stabilizes before `δ` with full
domain `D`, yielding BOTH an internal Mostowski collapse `π ∈ M` satisfying `IsUltCollapseApprox`
AND genuine `WellFounded`ness of `ultRelOn P U D` in Lean. -/
theorem exists_ultCollapseApprox_and_wf {κ lam U V : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M) :
    let P := pKappaLambdaIn M κ lam
    let D := TransitiveModel.funsIn M P V
    (∃ π ∈ M, IsUltCollapseApprox P U D π) ∧
    WellFounded (fun h g : ZFSet.{u} => ZFSet.pair h g ∈ ultRelOn P U D) := by
  intro P D
  let R := ultRelOn P U D
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  have hRM := ultRelOn_mem hκM hlamM hU hVM
  let peel := wfRec (ultPeelStep M D R)
  have hpeelM : ∀ ξ ∈ M, peel ξ ∈ M := fun _ hξ =>
    wfRec_mem (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM) hξ
  let δ := cardSuccIn M (D ∪ ZFSet.omega.{u})
  have hDWM : D ∪ ZFSet.omega.{u} ∈ M := TransitiveModel.union_mem hDM TransitiveModel.omega_mem
  have hδM : δ ∈ M := cardSuccIn_mem hDWM
  have hδCard : IsCardinalIn M δ := isCardinalIn_cardSuccIn hDWM
  obtain ⟨ξ₀, hξ₀δ, hξ₀Stab⟩ := ultPeel_stabilizes (M := M) hDM hRM
  have hξ₀M := TransitiveModel.trans hδM hξ₀δ
  have hξ₀Ord := hδCard.1.mem hξ₀δ
  -- Prove `dom (peel ξ₀) = D` using `exists_minimal_ultRelOn`!
  have hDomFull : dom (peel ξ₀) = D := by
    have hProps := ultPeel_props hDM hRM hξ₀M hξ₀Ord
    refine ZFSet.ext fun g => ⟨fun hg => hProps.2.1 hg, fun hgD => ?_⟩
    by_contra hnot
    let X := D \ dom (peel ξ₀)
    have hXM : X ∈ M := TransitiveModel.sdiff_mem hDM (dom_mem (hpeelM ξ₀ hξ₀M))
    have hgX : g ∈ X := ZFSet.mem_sdiff.mpr ⟨hgD, hnot⟩
    obtain ⟨gmin, hgminX, hmin⟩ := exists_minimal_ultRelOn hκM hWκ hlamM hU hVM hXM
      (fun z hz => (ZFSet.mem_sdiff.mp hz).1) hgX
    have hgminD : gmin ∈ D := (ZFSet.mem_sdiff.mp hgminX).1
    have hgminNot : gmin ∉ dom (peel ξ₀) := (ZFSet.mem_sdiff.mp hgminX).2
    have hprevM : ZFSet.sUnion (ran (wfRecGraph (ultPeelStep M D R) (insert ξ₀ ξ₀))) ∈ M :=
      TransitiveModel.sUnion_mem (ran_mem (wfRecGraph_mem
        (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM)
        (TransitiveModel.insert_mem hξ₀M hξ₀M)))
    set prev := ZFSet.sUnion (ran (wfRecGraph (ultPeelStep M D R) (insert ξ₀ ξ₀)))
    have hSubPrev : peel ξ₀ ⊆ prev := fun p hp =>
      ZFSet.mem_sUnion.mpr ⟨peel ξ₀, mem_ran.mpr ⟨ξ₀,
        mem_wfRecGraph.mpr ⟨ξ₀, ZFSet.mem_insert ξ₀ ξ₀, rfl⟩⟩, hp⟩
    have hready : ∀ h ∈ D, ZFSet.pair h gmin ∈ R → h ∈ dom prev := fun h hhD hhg => by
      have hhDom : h ∈ dom (peel ξ₀) := by
        by_contra hnot'
        exact hmin h (ZFSet.mem_sdiff.mpr ⟨hhD, hnot'⟩) hhg
      obtain ⟨w, hhw⟩ := mem_dom.mp hhDom
      exact mem_dom.mpr ⟨w, hSubPrev hhw⟩
    let W := ZFSet.sep (fun w =>
        ∃ h ∈ dom prev, ZFSet.pair h gmin ∈ R ∧ ZFSet.pair h w ∈ prev) (ran prev)
    have hWM : W ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ h ∈ dom (ρ 1), ZFSet.pair h (ρ 2) ∈ ρ 3 ∧ ZFSet.pair h (ρ 0) ∈ ρ 1) :=
        PureDelta0.bex_dom 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 2))
      have hD1 := hRaw.toDefinable1 (M := M) [prev, gmin, R] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hprevM
        · exact TransitiveModel.trans hDM hgminD
        · exact hRM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (ran_mem hprevM)
    have hWP : W ∈ TransitiveModel.powersetIn M (ran prev) :=
      (TransitiveModel.mem_powersetIn (ran_mem hprevM)).mpr ⟨hWM, ZFSet.sep_subset⟩
    have hmemSucc : ZFSet.pair gmin W ∈ peel (insert ξ₀ ξ₀) := by
      rw [show peel (insert ξ₀ ξ₀) = ultPeelStep M D R (insert ξ₀ ξ₀)
        (wfRecGraph (ultPeelStep M D R) (insert ξ₀ ξ₀)) from wfRec_eq _ _]
      unfold ultPeelStep
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hgminD, hWP⟩,
        gmin, hgminD, hready, W, hWP, rfl, fun w hw => ?_⟩
      have hw' : w ∈ ran prev := hw
      simp only [W, ZFSet.mem_sep, hw', true_and]; rfl
    exact hgminNot (hξ₀Stab (mem_dom.mpr ⟨W, hmemSucc⟩))
  -- 1. `peel ξ₀` satisfies `IsUltCollapseApprox P U D (peel ξ₀)`!
  have hProps := ultPeel_props hDM hRM hξ₀M hξ₀Ord
  have hApprox : IsUltCollapseApprox P U D (peel ξ₀) := by
    refine ⟨hProps.1, hDomFull, fun g hgD w => ?_⟩
    rw [(hProps.2.2.2 g (hDomFull.symm ▸ hgD)).2 w]
    constructor
    · rintro ⟨h, hhD, hhg, η, hηξ₀, hhη, rfl⟩
      have hηProps := ultPeel_props hDM hRM (TransitiveModel.trans hξ₀M hηξ₀) (hξ₀Ord.mem hηξ₀)
      have hsub := hProps.2.2.1 η hηξ₀
      have heq : apply (peel η) h = apply (peel ξ₀) h :=
        (apply_eq_of_mem hProps.1 (hsub (pair_apply_mem hηProps.1 hhη))).symm
      exact ⟨h, hhD, (pair_mem_ultRelOn.mp hhg).2.2, heq⟩
    · rintro ⟨h, hhD, hMemU, rfl⟩
      have hhg : ZFSet.pair h g ∈ R := pair_mem_ultRelOn.mpr ⟨hhD, hgD, hMemU⟩
      obtain ⟨η, hηξ₀, hhη⟩ := (hProps.2.2.2 g (hDomFull.symm ▸ hgD)).1 h hhD hhg
      have hηProps := ultPeel_props hDM hRM (TransitiveModel.trans hξ₀M hηξ₀) (hξ₀Ord.mem hηξ₀)
      have hsub := hProps.2.2.1 η hηξ₀
      have heq : apply (peel ξ₀) h = apply (peel η) h :=
        apply_eq_of_mem hProps.1 (hsub (pair_apply_mem hηProps.1 hhη))
      exact ⟨h, hhD, hhg, η, hηξ₀, hhη, heq⟩
  -- 2. Well-foundedness of `R` via rank into `Ordinal.{u}`!
  have hWF : WellFounded (fun h g : ZFSet.{u} => ZFSet.pair h g ∈ R) := by
    classical
    let rk : ZFSet.{u} → Ordinal.{u} := fun g =>
      if hg : g ∈ D then
        WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
          { o | ∃ ξ ∈ insert ξ₀ ξ₀, o = ξ.rank ∧ g ∈ dom (peel ξ) }
          ⟨ξ₀.rank, ξ₀, ZFSet.mem_insert ξ₀ ξ₀, rfl, hDomFull.symm ▸ hg⟩
      else 0
    refine Subrelation.wf (r := InvImage (· < ·) rk) (fun {h g} hhg => ?_)
      (InvImage.wf rk wellFounded_lt)
    have hhD : h ∈ D := (pair_mem_ultRelOn.mp hhg).1
    have hgD : g ∈ D := (pair_mem_ultRelOn.mp hhg).2.1
    change rk h < rk g
    simp only [rk, hhD, hgD, ↓reduceDIte]
    obtain ⟨ξ, hξs, hξr, hgξ⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u}))
      { o | ∃ ξ ∈ insert ξ₀ ξ₀, o = ξ.rank ∧ g ∈ dom (peel ξ) }
      ⟨ξ₀.rank, ξ₀, ZFSet.mem_insert ξ₀ ξ₀, rfl, hDomFull.symm ▸ hgD⟩
    have hξM := TransitiveModel.trans (TransitiveModel.insert_mem hξ₀M hξ₀M) hξs
    have hξOrd := (ZFSet.isOrdinal_succ hξ₀Ord).mem hξs
    obtain ⟨η, hηξ, hhη⟩ := (ultPeel_props hDM hRM hξM hξOrd).2.2.2 g hgξ |>.1 h hhD hhg
    have hηs : η ∈ insert ξ₀ ξ₀ := (ZFSet.isOrdinal_succ hξ₀Ord).isTransitive.mem_trans hηξ hξs
    have hle : WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
        { o | ∃ ξ ∈ insert ξ₀ ξ₀, o = ξ.rank ∧ h ∈ dom (peel ξ) }
        ⟨ξ₀.rank, ξ₀, ZFSet.mem_insert ξ₀ ξ₀, rfl, hDomFull.symm ▸ hhD⟩ ≤ η.rank :=
      not_lt.mp (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u}))
        { o | ∃ ξ ∈ insert ξ₀ ξ₀, o = ξ.rank ∧ h ∈ dom (peel ξ) } ⟨η, hηs, rfl, hhη⟩)
    exact lt_of_le_of_lt hle (hξr ▸ ZFSet.rank_lt_of_mem hηξ)
  exact ⟨⟨peel ξ₀, hpeelM ξ₀ hξ₀M, hApprox⟩, hWF⟩

/-- Uniqueness of `IsUltCollapseApprox`: any two functions satisfying the collapse equation on
`D = funsIn M P V` are equal. -/
theorem isUltCollapseApprox_unique {κ lam U V π₁ π₂ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M)
    (h₁ : IsUltCollapseApprox (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) π₁)
    (h₂ : IsUltCollapseApprox (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) π₂) :
    π₁ = π₂ := by
  let P := pKappaLambdaIn M κ lam
  let D := TransitiveModel.funsIn M P V
  have hWF := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).2
  have hAppEq : ∀ g, g ∈ D → apply π₁ g = apply π₂ g := fun g => by
    induction g using hWF.induction with
    | h g ih =>
      intro hgD
      ext w
      rw [h₁.2.2 g hgD w, h₂.2.2 g hgD w]
      refine exists_congr fun h => and_congr_right fun hhD => and_congr_right fun hMemU => ?_
      rw [ih h (pair_mem_ultRelOn.mpr ⟨hhD, hgD, hMemU⟩) hhD]
  ext p
  constructor
  · intro hp
    obtain ⟨g, w, rfl⟩ := h₁.1.1 p hp
    have hgD : g ∈ D := by
      change g ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V
      rw [← h₁.2.1]; exact mem_dom.mpr ⟨w, hp⟩
    have hw : w = apply π₁ g := (apply_eq_of_mem h₁.1 hp).symm
    rw [hw, hAppEq g hgD]
    exact pair_apply_mem h₂.1 (by rw [h₂.2.1]; exact hgD)
  · intro hp
    obtain ⟨g, w, rfl⟩ := h₂.1.1 p hp
    have hgD : g ∈ D := by
      change g ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V
      rw [← h₂.2.1]; exact mem_dom.mpr ⟨w, hp⟩
    have hw : w = apply π₂ g := (apply_eq_of_mem h₂.1 hp).symm
    rw [hw, ← hAppEq g hgD]
    exact pair_apply_mem h₁.1 (by rw [h₁.2.1]; exact hgD)

/-- Modify a function `h : P → M` to take values in `V` (setting values outside `A` to `∅`),
preserving its `=_U`-class when `A ∈ U` and `h(x) ∈ V` for `x ∈ A`. -/
theorem exists_funsIn_equiv_of_mem_range {κ lam U V : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M)
    (h0V : (∅ : ZFSet.{u}) ∈ V) (h : UltFun M κ lam) {A : ZFSet.{u}} (hAU : A ∈ U)
    (hInV : ∀ x ∈ A, apply h.val x ∈ V) :
    ∃ h' : UltFun M κ lam, h'.val ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V ∧
      (ultSetoid M hκM hlamM hU).r h' h := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hAM := (hU.mem_subset_pKappaLambda hκM hlamM hAU).1
  let h' := ZFSet.sep (fun p => ∃ x ∈ P, ∃ y ∈ V, p = ZFSet.pair x y ∧
      ((x ∈ A ∧ ZFSet.pair x y ∈ h.val) ∨ (x ∉ A ∧ y = ∅))) (ZFSet.prod P V)
  have hh'M : h' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=P, 2=V, 3=A, 4=h`
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          ((x ∈ ρ 3 ∧ ZFSet.pair x y ∈ ρ 4) ∨ (x ∉ ρ 3 ∧ y = ∅))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.mem 1 5).and (PureDelta0.pair_mem 1 0 6)).or
            ((PureDelta0.mem 1 5).not.and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, V, A, h.val] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hPM
      · exact hVM
      · exact hAM
      · exact h.property.1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hPM hVM)
  have hh'Func : ZFSet.IsFunc P V h' := by
    refine ⟨ZFSet.sep_subset, fun x hxP => ?_⟩
    by_cases hxA : x ∈ A
    · refine ⟨apply h.val x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hInV x hxA⟩,
        x, hxP, apply h.val x, hInV x hxA, rfl, Or.inl ⟨hxA,
          pair_apply_mem h.property.2.1 (h.property.2.2.symm ▸ hxP)⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨_, hxy⟩ | ⟨hnot, _⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (apply_eq_of_mem h.property.2.1 hxy).symm
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (hnot hxA).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, h0V⟩,
        x, hxP, ∅, h0V, rfl, Or.inr ⟨hxA, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨hxA', _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (hxA hxA').elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rfl
  let hf' : UltFun M κ lam := ⟨h', hh'M, isFunction_of_isFunc hh'Func, dom_eq_of_isFunc hh'Func⟩
  refine ⟨hf', (TransitiveModel.mem_funsIn hPM hVM).mpr ⟨hh'M, hh'Func⟩, ?_⟩
  refine hU.mem_of_superset hκM hlamM hAU
    (ultEqSet_mem hκM hlamM hf'.property.1 hf'.property.2.1 hf'.property.2.2
      h.property.1 h.property.2.1 h.property.2.2) ZFSet.sep_subset fun x hxA => ?_
  have hxP := (hU.mem_subset_pKappaLambda hκM hlamM hAU).2 hxA
  refine ZFSet.mem_sep.mpr ⟨hxP, ?_⟩
  have hxP' : x ∈ P := hxP
  exact apply_eq_of_mem hf'.property.2.1
    (show ZFSet.pair x (apply h.val x) ∈ h' from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hxP', hInV x hxA⟩, x, hxP', apply h.val x, hInV x hxA, rfl,
      Or.inl ⟨hxA, pair_apply_mem h.property.2.1 (by rw [h.property.2.2]; exact hxP)⟩⟩)

/-- **Genuine Well-Foundedness of the Ultrapower Membership Relation `ultMem`** for any
`[TransitiveModel M]` (including countable transitive models). -/
theorem wf_ultMem {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    WellFounded (ultMem hκM hlamM hU) := by
  refine ⟨fun q => ?_⟩
  induction q using Quotient.inductionOn with
  | _ g =>
    let α := insert (ran g.val).rank.toZFSet (ran g.val).rank.toZFSet
    have hαM : α ∈ M :=
      TransitiveModel.insert_mem (rank_toZFSet_mem (ran_mem g.property.1))
        (rank_toZFSet_mem (ran_mem g.property.1))
    have hαOrd : ZFSet.IsOrdinal α := ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)
    let V := vStageIn M α
    have hVM : V ∈ M := vStageIn_mem hαM
    have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hαM hαOrd).mpr
      ⟨TransitiveModel.empty_mem M, by
        rw [ZFSet.rank_empty]
        have hpos : (∅ : ZFSet.{u}) ∈ α := by
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | h | h
          · exact h
          · exfalso
            have hmem : (ran g.val).rank.toZFSet ∈ α := ZFSet.mem_insert _ _
            rw [← h] at hmem
            exact ZFSet.notMem_empty _ hmem
          · exact (ZFSet.notMem_empty _ h).elim
        exact ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem hpos⟩
    have hVTrans : V.IsTransitive := fun a ha b hba => by
      obtain ⟨haM, hark⟩ := (mem_vStageIn_iff hαM hαOrd).mp ha
      exact (mem_vStageIn_iff hαM hαOrd).mpr
        ⟨TransitiveModel.trans haM hba, (ZFSet.rank_lt_of_mem hba).trans hark⟩
    let P := pKappaLambdaIn M κ lam
    let D := TransitiveModel.funsIn M P V
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    have hWF := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).2
    have hAccD : ∀ f : ZFSet.{u}, ∀ hf : f ∈ D,
        Acc (ultMem hκM hlamM hU) (Quotient.mk (ultSetoid M hκM hlamM hU)
          ⟨f, ((TransitiveModel.mem_funsIn hPM hVM).mp hf).1,
            isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hf).2,
            dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hf).2⟩) := fun f => by
      induction f using hWF.induction with
      | h f ih =>
        intro hfD
        refine Acc.intro _ fun q' hq' => ?_
        induction q' using Quotient.inductionOn with
        | _ h =>
          have hAU : ultMemSet M κ lam h.val f ∈ U := hq'
          have hfF := ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).2
          have hInV : ∀ x ∈ ultMemSet M κ lam h.val f, apply h.val x ∈ V := fun x hx =>
            hVTrans (apply f x) (apply_mem_codomain hfF (ZFSet.mem_sep.mp hx).1)
              (ZFSet.mem_sep.mp hx).2
          obtain ⟨h', hh'D, hh'Eq⟩ :=
            exists_funsIn_equiv_of_mem_range hκM hlamM hU hVM h0V h hAU hInV
          have hQuotEq : Quotient.mk (ultSetoid M hκM hlamM hU) h =
              Quotient.mk (ultSetoid M hκM hlamM hU)
                ⟨h'.val, ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).1,
                  isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).2,
                  dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).2⟩ :=
            (Quotient.sound hh'Eq).symm
          rw [hQuotEq]
          rw [hQuotEq] at hq'
          exact ih h'.val (pair_mem_ultRelOn.mpr ⟨hh'D, hfD, hq'⟩) hh'D
    have hgD : g.val ∈ D := (TransitiveModel.mem_funsIn hPM hVM).mpr ⟨g.property.1,
      ⟨fun p hp => by
        obtain ⟨x, y, rfl⟩ := g.property.2.1.1 p hp
        have hxP : x ∈ P := by
          change x ∈ pKappaLambdaIn M κ lam
          rw [← g.property.2.2]; exact mem_dom.mpr ⟨y, hp⟩
        have hyRan : y ∈ ran g.val := mem_ran.mpr ⟨x, hp⟩
        have hyrk : y.rank < α.rank := by
          have h1 : y.rank < (ran g.val).rank := ZFSet.rank_lt_of_mem hyRan
          have h2 : (ran g.val).rank < α.rank := by
            have := ZFSet.rank_lt_of_mem (ZFSet.mem_insert (ran g.val).rank.toZFSet
              (ran g.val).rank.toZFSet)
            rwa [Ordinal.rank_toZFSet] at this
          exact h1.trans h2
        exact ZFSet.pair_mem_prod.mpr ⟨hxP, (mem_vStageIn_iff hαM hαOrd).mpr
          ⟨TransitiveModel.trans (ran_mem g.property.1) hyRan, hyrk⟩⟩,
       fun x hxP => ⟨apply g.val x, pair_apply_mem g.property.2.1
         (by rw [g.property.2.2]; exact hxP),
         fun y hy => (apply_eq_of_mem g.property.2.1 hy).symm⟩⟩⟩
    exact hAccD g.val hgD

end TopologyByExample.Forcing
