/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Submodels.SkolemClub
public import TopologyByExample.Forcing.Constructible.StageInjections

/-!
# `♢*` in `L`

Jensen's theorem that `♢*` holds in every transitive model of the axiom of constructibility. For a
subset of `ω₁` the closure points of countable Skolem hulls form a club on which the set is guessed,
by condensation.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper for `diamondStarIn_of_satisfies_axL`: for any `X ∈ powersetIn M ω₁`, the club of
countable elementary hulls inside `lStage ω₂.rank` guarantees `X ∩ α ∈ lStage γ_min(α)`. -/
private theorem diamondStar_club_guess (hProp : SatisfiesAxLProp M)
    {X : ZFSet.{u}} (hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M)) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C, ∀ γ ∈ aleph1In M,
      (α ∈ lStage γ.rank ∧ ∃ f ∈ lStage γ.rank, IsInjection α ZFSet.omega.{u} f) →
      X ∩ α ∈ lStage γ.rank := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hω1Card : IsCardinalIn M (aleph1In M) := isCardinalIn_alephNatIn 1
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Card : IsCardinalIn M (aleph2In M) := isCardinalIn_alephNatIn 2
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  let lam := (aleph2In M).rank
  have hWω2 : ZFSet.omega.{u} ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hLamLim : Order.IsSuccLimit lam := isSuccLimit_rank_of_isCardinalIn hω2M hω2Card hWω2
  have hOmLt : Ordinal.omega0.{u} < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, omega0_toZFSet_eq_omega, hω2Card.1.toZFSet_rank_eq]
    exact alephNatIn_mem_of_lt (m := 0) (n := 2) (by omega)
  have hLamM : lam.toZFSet ∈ M := hω2Card.1.toZFSet_rank_eq.symm ▸ hω2M
  have hStageM : lStage lam ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 lam hLamM).2.2
  have hXL : X ∈ lStage lam :=
    powersetIn_subset_lStage_cardSucc hProp hω1M hω1Card (omega_subset_alephNatIn 1) hXP
  have hω1Lt : (aleph1In M).rank < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hω1Ord.toZFSet_rank_eq, hω2Card.1.toZFSet_rank_eq]
    exact alephNatIn_mem_succ 1
  have hω1L : aleph1In M ∈ lStage lam :=
    hω1Ord.toZFSet_rank_eq ▸ toZFSet_mem_lStage_of_lt hω1Lt
  have hXM : X ∈ M := TransitiveModel.trans hPow1M hXP
  have hXSubω1 : X ⊆ aleph1In M := ((TransitiveModel.mem_powersetIn hω1M).mp hXP).2
  have hBaseSub : ∀ α ∈ aleph1In M, insert X (insert (aleph1In M) α) ⊆ lStage lam :=
    fun α hα z hz => by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hXL
      · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzα
        · exact hω1L
        · exact (isTransitive_lStage lam) (aleph1In M) hω1L (hω1Ord.isTransitive _ hα hzα)
  let hull (α : ZFSet.{u}) : ZFSet.{u} :=
    skolemHull (lStage lam) (lOrder lam) (insert X (insert (aleph1In M) α))
  have hins (α : ZFSet.{u}) :
      ({X, aleph1In M} : ZFSet.{u}) ∪ α = insert X (insert (aleph1In M) α) := by
    ext z; simp [or_assoc]
  have hpM : ({X, aleph1In M} : ZFSet.{u}) ∈ M :=
    TransitiveModel.insert_mem hXM (TransitiveModel.singleton_mem hω1M)
  obtain ⟨hCM, hCClub⟩ := isClubInAt_skolemHull hStageM hOrdM (isStrictWellOrder_lOrder lam) hω1M
    isRegularUncountableIn_aleph1In (isTransitive_lStage lam _ hω1L) hpM (fun z hz ↦ by
      simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
      rcases hz with rfl | rfl <;> assumption) ⟨_, omega_mem_aleph1In,
        isCountableIn_of_isFiniteIn hpM (isFiniteIn_of_finite hpM
          ((Set.toFinite {X, aleph1In M}).subset fun z hz ↦ by simpa using hz))⟩
  simp only [hins] at hCM hCClub
  -- Finally prove guessing: for `α ∈ C`, collapse `hull α` to `lStage β` and show `β ≤ γ.rank`.
  refine ⟨_, hCM, hCClub, fun α hαC γ hγω1 ⟨_, fγ, hfγL, hfγInj⟩ => ?_⟩
  obtain ⟨hαω1, _, hWα, hHullInt⟩ := ZFSet.mem_sep.mp hαC
  have hαM : α ∈ M := TransitiveModel.trans hω1M hαω1
  have hαOrd : ZFSet.IsOrdinal α := hω1Ord.mem hαω1
  have hYM : insert X (insert (aleph1In M) α) ∈ M :=
    TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M hαM)
  have hYW : HasInjectionIn M (insert X (insert (aleph1In M) α)) ZFSet.omega.{u} := by
    have hWSub : ZFSet.omega.{u} ⊆ α := hαOrd.isTransitive _ hWα
    have h1 : HasInjectionIn M (insert (aleph1In M) α) α :=
      hasInjectionIn_insert_card hαM hWSub hω1M
    have h2 : HasInjectionIn M (insert X (insert (aleph1In M) α)) (insert (aleph1In M) α) :=
      hasInjectionIn_insert_card (TransitiveModel.insert_mem hω1M hαM)
        (fun z hz => ZFSet.mem_insert_of_mem _ (hWSub hz)) hXM
    exact hasInjectionIn_trans hYM hαM hW
      (hasInjectionIn_trans hYM (TransitiveModel.insert_mem hω1M hαM) hαM h2 h1)
      (hasInjectionIn_of_mem_cardSuccIn hW hαω1)
  obtain ⟨_, hYH, _, β, _, _, _, _, _, _, hFunc, hPair, _, _, hSurj⟩ :=
    condensation_skolemHull hProp hLamLim hOmLt hLamM
      hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
      hYM (hBaseSub α hαω1) ⟨X, ZFSet.mem_insert _ _⟩ hYW
  let H := hull α
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hαH : α ⊆ H := fun z hz => hYH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz))
  have hFixα : ∀ z ∈ α, π z = z := mostowskiCollapse_eq_self_of_transitive hαH hαOrd.isTransitive
  have hπW : π ZFSet.omega.{u} = ZFSet.omega.{u} := hFixα _ hWα
  have hπω1 : π (aleph1In M) = α := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, hwH, hwω1, rfl⟩
      have hwα : w ∈ α := (hHullInt w hwω1).mp hwH
      change π w ∈ α; rwa [hFixα w hwα]
    · intro hzα
      exact ⟨z, hαH hzα, hω1Ord.isTransitive _ hαω1 hzα, hFixα z hzα⟩
  have hπX : π X = X ∩ α := by
    ext z; rw [mem_mostowskiCollapse, ZFSet.mem_inter]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, hwH, hwX, rfl⟩
      have hwα : w ∈ α := (hHullInt w (hXSubω1 hwX)).mp hwH
      change π w ∈ X ∧ π w ∈ α; rw [hFixα w hwα]; exact ⟨hwX, hwα⟩
    · rintro ⟨hzX, hzα⟩
      exact ⟨z, hαH hzα, hzX, hFixα z hzα⟩
  have hXH : X ∈ H := hYH (ZFSet.mem_insert _ _)
  have hω1H : aleph1In M ∈ H := hYH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hWH : ZFSet.omega.{u} ∈ H := hαH hWα
  have hXαLβ : X ∩ α ∈ lStage β := by
    have h : π X ∈ lStage β := (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair X hXH))).2
    rwa [hπX] at h
  have hβLe : β ≤ γ.rank := by
    by_contra hnot
    have hγLt : γ.rank < β := lt_of_not_ge hnot
    have hfγLβ : fγ ∈ lStage β := lStage_mono (le_of_lt hγLt) hfγL
    obtain ⟨φInj, _, hφInj⟩ := PureDelta0.isInjection 1 2 0
    have hTransβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
      fun _ _ ha hb => isTransitive_lStage β _ ha hb
    have hTransLam : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
      fun _ _ ha hb => isTransitive_lStage lam _ ha hb
    let ρH : ℕ → ZFSet.{u} := fun | 0 => aleph1In M | _ => ZFSet.omega.{u}
    have hρH : ∀ i, ρH i ∈ H := fun i => by cases i <;> [exact hω1H; exact hWH]
    have hπρ : ∀ i, π (ρH i) ∈ lStage β := fun i =>
      (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair (ρH i) (hρH i)))).2
    have hExβ : Realize { z : ZFSet.{u} | z ∈ lStage β } (ZFFormula.ex φInj) (π ∘ ρH) := by
      refine ⟨fγ, hfγLβ, (hφInj _ hTransβ _ (fun i => by
        cases i with | zero => exact hfγLβ | succ i => exact hπρ i)).mpr ?_⟩
      simpa [envCons_zero, envCons_succ, Function.comp_apply, ρH, hπω1, hπW] using hfγInj
    have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
      skolemHull_isExtensionalIn (isTransitive_lStage lam) (lOrder_props lam).1
    have hImgEq : π '' { z : ZFSet.{u} | z ∈ H } = { z : ZFSet.{u} | z ∈ lStage β } := by
      ext z; simp only [Set.mem_image, Set.mem_ofPred_eq]
      exact ⟨fun ⟨x, hxH, h⟩ => h ▸ (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair x hxH))).2, hSurj z⟩
    have hExH : Realize { z : ZFSet.{u} | z ∈ H } (ZFFormula.ex φInj) ρH := by
      rw [← hImgEq] at hExβ
      exact (realize_mostowskiCollapse_image hHExt (ZFFormula.ex φInj) ρH hρH).mp hExβ
    have hExLam : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex φInj) ρH :=
      (skolemHull_realize_iff (lOrder_props lam).1 (ZFFormula.ex φInj) ρH hρH).mp hExH
    obtain ⟨f, hfLam, hfReal⟩ := hExLam
    have hfInj : IsInjection (aleph1In M) ZFSet.omega.{u} f := by
      have := (hφInj _ hTransLam _ (fun i => by
        cases i with
        | zero => exact hfLam
        | succ i => exact skolemHull_subset_ambient (hρH i))).mp hfReal
      simpa [envCons_zero, envCons_succ, ρH] using this
    exact not_hasInjectionIn_cardSuccIn hW ⟨f, TransitiveModel.trans hStageM hfLam, hfInj⟩
  exact lStage_mono hβLe hXαLβ

/-- **Jensen's `♢*` in `L`**: every `[TransitiveModel M]` satisfying `axL` satisfies
`DiamondStarIn M`. -/
theorem diamondStarIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : DiamondStarIn M := by
  have hProp : SatisfiesAxLProp M :=
    (satisfies_axL_iff TransitiveModel.trans (TransitiveModel.empty_mem M)).mp hAx
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hL1M : lOrderSeq (aleph1In M).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (aleph1In M).rank
      (hω1Ord.toZFSet_rank_eq.symm ▸ hω1M)).1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  have hPow2M : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) ∈ M :=
    TransitiveModel.powersetIn_mem hPow1M
  let HasStage (γ α : ZFSet.{u}) : Prop :=
    ∃ q ∈ ran (lOrderSeq (aleph1In M).rank), ZFSet.pair γ q ∈ lOrderSeq (aleph1In M).rank ∧
      ∃ Y R, q = ZFSet.pair Y R ∧ α ∈ Y ∧ ∃ f ∈ Y, IsInjection α ZFSet.omega.{u} f
  have hHasStageIff : ∀ γ ∈ aleph1In M, ∀ α,
      HasStage γ α ↔ α ∈ lStage γ.rank ∧ ∃ f ∈ lStage γ.rank, IsInjection α ZFSet.omega.{u} f := by
    intro γ hγω1 α
    have hγOrd := hω1Ord.mem hγω1
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    constructor
    · rintro ⟨q, _, hLq, Y, R, rfl, hαY, f, hfY, hfInj⟩
      rw [← hγOrd.toZFSet_rank_eq] at hLq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
      exact ⟨hαY, f, hfY, hfInj⟩
    · rintro ⟨hαL, f, hfL, hfInj⟩
      have hLq : ZFSet.pair γ (ZFSet.pair (lStage γ.rank) (lOrder γ.rank)) ∈
          lOrderSeq (aleph1In M).rank := by
        have h := (pair_mem_lOrderSeq hγLe).mpr rfl
        rwa [hγOrd.toZFSet_rank_eq] at h
      exact ⟨_, mem_ran.mpr ⟨_, hLq⟩, hLq, lStage γ.rank, lOrder γ.rank, rfl, hαL, f, hfL, hfInj⟩
  let A := ZFSet.sep (fun p => ∃ α S, p = ZFSet.pair α S ∧ α ∈ aleph1In M ∧
      ∃ γ ∈ aleph1In M, HasStage γ α ∧ (∀ γ' ∈ γ, ¬ HasStage γ' α) ∧
        ∃ q ∈ ran (lOrderSeq (aleph1In M).rank), ZFSet.pair γ q ∈ lOrderSeq (aleph1In M).rank ∧
        ∃ Y R, q = ZFSet.pair Y R ∧ (∀ s ∈ S, s ∈ Y ∧ s ⊆ α) ∧ (∀ s ∈ Y, s ⊆ α → s ∈ S))
    (ZFSet.prod (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))))
  have hAM : A ∈ M := by
    have hD1 := pureDelta0_diamondStarGraph.toDefinable1 (M := M)
      [aleph1In M, lOrderSeq (aleph1In M).rank, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [HasStage, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hPow2M)
  have hAFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))) A := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun α hα => ?_⟩
    obtain ⟨γ₀, hγ₀ω1, hαL0, f₀, hf₀L, hf₀Inj⟩ := exists_stage_injection_omega hProp hα
    have hne : { γ | γ ∈ aleph1In M ∧ HasStage γ α }.Nonempty :=
      ⟨γ₀, hγ₀ω1, (hHasStageIff γ₀ hγ₀ω1 α).mpr ⟨hαL0, f₀, hf₀L, hf₀Inj⟩⟩
    let γ := ZFSet.mem_wf.min _ hne
    obtain ⟨hγω1, hHas⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ γ' ∈ γ, ¬ HasStage γ' α := fun γ' hγ' hH =>
      ZFSet.mem_wf.not_lt_min { γ | γ ∈ aleph1In M ∧ HasStage γ α }
        ⟨hω1Ord.isTransitive _ hγω1 hγ', hH⟩ hγ'
    have hγOrd := hω1Ord.mem hγω1
    have hγM : γ ∈ M := TransitiveModel.trans hω1M hγω1
    have hLγM : lStage γ.rank ∈ M :=
      ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 γ.rank
        (hγOrd.toZFSet_rank_eq.symm ▸ hγM)).2.1
    let S := ZFSet.sep (fun s => s ⊆ α) (lStage γ.rank)
    have hSM : S ∈ M := TransitiveModel.sep_mem_of_definable
      ((PureDelta0.subset 0 1).toDefinable1 (M := M) [α] (by simp [TransitiveModel.trans hω1M hα])
        |>.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hLγM
    have hSPow : S ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) := by
      refine (TransitiveModel.mem_powersetIn hPow1M).mpr ⟨hSM, fun s hs => ?_⟩
      obtain ⟨hsL, hsα⟩ := ZFSet.mem_sep.mp hs
      exact (TransitiveModel.mem_powersetIn hω1M).mpr
        ⟨TransitiveModel.trans hLγM hsL, fun z hz => hω1Ord.isTransitive _ hα (hsα hz)⟩
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    have hLq : ZFSet.pair γ (ZFSet.pair (lStage γ.rank) (lOrder γ.rank)) ∈
        lOrderSeq (aleph1In M).rank := by
      have h := (pair_mem_lOrderSeq hγLe).mpr rfl
      rwa [hγOrd.toZFSet_rank_eq] at h
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hSPow⟩, α, S, rfl, hα, γ, hγω1,
        hHas, hMin, _, mem_ran.mpr ⟨_, hLq⟩, hLq, lStage γ.rank, lOrder γ.rank, rfl,
        fun s hs => ZFSet.mem_sep.mp hs, fun s hsL hsα => ZFSet.mem_sep.mpr ⟨hsL, hsα⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, _, _, hp, _, γ', hγ'ω1, hHas', hMin', q', _, hLq', Y', R', rfl, h1, h2⟩ :=
      ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hγeq : γ' = γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem hγ'ω1) (hω1Ord.mem hγω1) with
        hlt | heq | hgt
      · exact (hMin γ' hlt hHas').elim
      · exact heq
      · exact (hMin' γ hgt hHas).elim
    subst hγeq
    have hLq'' : ZFSet.pair γ.rank.toZFSet (ZFSet.pair Y' R') ∈ lOrderSeq (aleph1In M).rank := by
      rwa [hγOrd.toZFSet_rank_eq]
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq'')
    ext s; rw [ZFSet.mem_sep]
    exact ⟨fun hs => h1 s hs, fun ⟨hsL, hsα⟩ => h2 s hsL hsα⟩
  have hACount : ∀ α ∈ aleph1In M, IsCountableIn M (apply A α) ∧ ∀ s ∈ apply A α, s ⊆ α := by
    intro α hα
    have hmem : ZFSet.pair α (apply A α) ∈ A :=
      pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα)
    obtain ⟨_, _, _, hp, _, γ, hγω1, _, _, q, _, hLq, Y, R, rfl, h1, _⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hγOrd := hω1Ord.mem hγω1
    have hγM : γ ∈ M := TransitiveModel.trans hω1M hγω1
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    rw [← hγOrd.toZFSet_rank_eq] at hLq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
    have hLγM : lStage γ.rank ∈ M :=
      ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 γ.rank
        (hγOrd.toZFSet_rank_eq.symm ▸ hγM)).2.1
    have hAppM : apply A α ∈ M := apply_mem hAM (TransitiveModel.trans hω1M hα)
    refine ⟨hasInjectionIn_trans hAppM hLγM hW
      (hasInjectionIn_of_subset hAppM fun s hs => (h1 s hs).1)
      (hasInjectionIn_lStage_card hProp hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hγM hγOrd
        (hasInjectionIn_of_mem_cardSuccIn hW hγω1)), fun s hs => (h1 s hs).2⟩
  refine ⟨A, hAM, hAFunc, hACount, fun X hXP => ?_⟩
  obtain ⟨C, hCM, hCClub, hGuess⟩ := diamondStar_club_guess hProp hXP
  refine ⟨C, hCM, hCClub, fun α hαC => ?_⟩
  have hαω1 : α ∈ aleph1In M := hCClub.1 hαC
  have hmem : ZFSet.pair α (apply A α) ∈ A :=
    pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hαω1)
  obtain ⟨_, _, _, hp, _, γ, hγω1, hHas, _, q, _, hLq, Y, R, rfl, _, h2⟩ := ZFSet.mem_sep.mp hmem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hγOrd := hω1Ord.mem hγω1
  have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
    exact hγω1)
  rw [← hγOrd.toZFSet_rank_eq] at hLq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
  exact h2 (X ∩ α) (hGuess α hαC γ hγω1 ((hHasStageIff γ hγω1 α).mp hHas))
    (fun z hz => (ZFSet.mem_inter.mp hz).2)

end TopologyByExample.Forcing
