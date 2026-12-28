/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.GCH

/-!
# Countable levels which see that an ordinal is countable

Preparations for `♢*` in `L`. Every countable ordinal has an injection into `ω` in some countable
level, and the function which sends `α` to the subsets of `α` in the first such level is an element
of the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For a limit ordinal `lam > ω`, `skolemHull (lStage lam) (lOrder lam) X` is closed under
unordered pairs `{a, b}` (and hence Kuratowski ordered pairs `ZFSet.pair a b`). -/
theorem skolemHull_upair_mem {lam : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    (hOm : Ordinal.omega0.{u} < lam) {X a b : ZFSet.{u}}
    (ha : a ∈ skolemHull (lStage lam) (lOrder lam) X)
    (hb : b ∈ skolemHull (lStage lam) (lOrder lam) X) :
    ({a, b} : ZFSet.{u}) ∈ skolemHull (lStage lam) (lOrder lam) X := by
  let H := skolemHull (lStage lam) (lOrder lam) X
  have hWO := (lOrder_props lam).1
  have hTrans := isTransitive_lStage lam
  have hSatLam := satisfiesAxLProp_lStage_limit hOm
    (fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β))
  have haL : a ∈ lStage lam := skolemHull_subset_ambient ha
  have hbL : b ∈ lStage lam := skolemHull_subset_ambient hb
  obtain ⟨u₀, hu₀L, hu₀Eq⟩ := hSatLam.1 a haL b hbL
  -- Formula `∀ z, z ∈ v0 ↔ z = v1 ∨ z = v2` (indices: `0=z, 1=u, 2=a, 3=b`).
  let upairBody : ZFFormula :=
    ZFFormula.all ((ZFFormula.mem 0 1).iff ((ZFFormula.eq 0 2).or (ZFFormula.eq 0 3)))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | _ => b
  have hρ : ∀ i, ρ i ∈ H := fun i => by cases i <;> assumption
  have hExLam : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex upairBody) ρ := by
    refine ⟨u₀, hu₀L, ?_⟩
    simp only [upairBody, realize_all, realize_iff, realize_mem, realize_or, realize_eq,
      envCons_zero, envCons_succ, ρ, hu₀Eq, ZFSet.mem_pair]
    intro _ _; trivial
  obtain ⟨u, huH, huHSpec⟩ := (skolemHull_realize_iff hWO (ZFFormula.ex upairBody) ρ hρ).mpr hExLam
  have huLamSpec := (skolemHull_realize_iff hWO upairBody (envCons u ρ)
    (fun i => by cases i with | zero => exact huH | succ i => exact hρ i)).mp huHSpec
  have huEq : u = {a, b} := by
    ext z; rw [ZFSet.mem_pair]
    simp only [upairBody, realize_all, realize_iff, realize_mem, realize_or, realize_eq,
      envCons_zero, envCons_succ, ρ] at huLamSpec
    constructor
    · intro hzu
      exact (huLamSpec z (hTrans u (skolemHull_subset_ambient huH) hzu)).mp hzu
    · rintro (hza | hzb)
      · rw [hza]; exact (huLamSpec a haL).mpr (Or.inl rfl)
      · rw [hzb]; exact (huLamSpec b hbL).mpr (Or.inr rfl)
  exact huEq ▸ huH

/-- Every countable ordinal `α ∈ ω₁^M` has an injection `α ↪ ω` inside some countable stage
`lStage γ.rank` with `γ ∈ ω₁^M` and `α ∈ lStage γ.rank`. -/
theorem exists_stage_injection_omega (hAx : SatisfiesAxLProp M) {α : ZFSet.{u}}
    (hα : α ∈ aleph1In M) :
    ∃ γ ∈ aleph1In M, α ∈ lStage γ.rank ∧ ∃ f ∈ lStage γ.rank, IsInjection α ZFSet.omega.{u} f := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hαM : α ∈ M := TransitiveModel.trans hω1M hα
  have hαOrd : ZFSet.IsOrdinal α := (isOrdinal_alephNatIn (M := M) 1).mem hα
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_of_mem_cardSuccIn hW hα
  obtain ⟨β₁, hβ₁M, hαL⟩ := (condensation_class TransitiveModel.trans hAx).2.2.2.2.2 α |>.mp hαM
  obtain ⟨β₂, hβ₂M, hfL⟩ := (condensation_class TransitiveModel.trans hAx).2.2.2.2.2 f |>.mp hfM
  let baseOrd := max β₁ (max β₂ (max α.rank Ordinal.omega0.{u}))
  let base := baseOrd.toZFSet
  have hBaseM : base ∈ M := by
    dsimp only [base, baseOrd]
    rcases le_total β₁ (max β₂ (max α.rank Ordinal.omega0.{u})) with h1 | h1
    · rw [max_eq_right h1]
      rcases le_total β₂ (max α.rank Ordinal.omega0.{u}) with h2 | h2
      · rw [max_eq_right h2]
        rcases le_total α.rank Ordinal.omega0.{u} with h3 | h3
        · rw [max_eq_right h3, omega0_toZFSet_eq_omega]; exact hW
        · rw [max_eq_left h3, hαOrd.toZFSet_rank_eq]; exact hαM
      · rw [max_eq_left h2]; exact hβ₂M
    · rw [max_eq_left h1]; exact hβ₁M
  let lamZ := cardSuccIn M base
  have hLamZM : lamZ ∈ M := cardSuccIn_mem hBaseM
  have hLamCard : IsCardinalIn M lamZ := isCardinalIn_cardSuccIn hBaseM
  let lam := lamZ.rank
  have hBaseLt : baseOrd < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hLamCard.1.toZFSet_rank_eq]
    exact mem_cardSuccIn_of_isOrdinal hBaseM (ZFSet.isOrdinal_toZFSet baseOrd)
  have hOmLt : Ordinal.omega0.{u} < lam :=
    lt_of_le_of_lt (le_trans (le_max_right _ _)
      (le_trans (le_max_right _ _) (le_max_right _ _))) hBaseLt
  have hβ₁Lt : β₁ < lam := lt_of_le_of_lt (le_max_left _ _) hBaseLt
  have hβ₂Lt : β₂ < lam :=
    lt_of_le_of_lt (le_trans (le_max_left _ _) (le_max_right _ _)) hBaseLt
  have hαLt : α.rank < lam :=
    lt_of_le_of_lt (le_trans (le_max_left _ _)
      (le_trans (le_max_right _ _) (le_max_right _ _))) hBaseLt
  have hWlam : ZFSet.omega.{u} ⊆ lamZ := by
    rw [← omega0_toZFSet_eq_omega, ← hLamCard.1.toZFSet_rank_eq]
    exact (ZFSet.isOrdinal_toZFSet lam).isTransitive _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hOmLt)
  have hLamLim : Order.IsSuccLimit lam := isSuccLimit_rank_of_isCardinalIn hLamZM hLamCard hWlam
  -- Take `T = max α ω` (an ordinal `∈ M` injecting into `ω` with `α ⊆ T` and `ω ⊆ T`).
  let T := (max α.rank Ordinal.omega0.{u}).toZFSet
  have hTM : T ∈ M := by
    dsimp only [T]
    rcases le_total α.rank Ordinal.omega0.{u} with h | h
    · rw [max_eq_right h, omega0_toZFSet_eq_omega]; exact hW
    · rw [max_eq_left h, hαOrd.toZFSet_rank_eq]; exact hαM
  have hTSubα : α ⊆ T := fun z hz => by
    have hzOrd := hαOrd.mem hz
    have hlt : z.rank < max α.rank Ordinal.omega0.{u} := lt_of_lt_of_le
      (by rw [← Ordinal.toZFSet_mem_toZFSet_iff, hzOrd.toZFSet_rank_eq, hαOrd.toZFSet_rank_eq]
          exact hz) (le_max_left _ _)
    rw [← hzOrd.toZFSet_rank_eq]; exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hTSubW : ZFSet.omega.{u} ⊆ T := fun z hz => by
    have hzOrd := isOrdinal_omega.mem hz
    have hlt : z.rank < max α.rank Ordinal.omega0.{u} := lt_of_lt_of_le
      (by rw [← Ordinal.toZFSet_mem_toZFSet_iff, hzOrd.toZFSet_rank_eq, omega0_toZFSet_eq_omega]
          exact hz) (le_max_right _ _)
    rw [← hzOrd.toZFSet_rank_eq]; exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hTW : HasInjectionIn M T ZFSet.omega.{u} := by
    dsimp only [T]
    rcases le_total α.rank Ordinal.omega0.{u} with h | h
    · rw [max_eq_right h, omega0_toZFSet_eq_omega]; exact hasInjectionIn_refl hW
    · rw [max_eq_left h, hαOrd.toZFSet_rank_eq]; exact ⟨f, hfM, hfInj⟩
  let X := insert f (insert α T)
  have hXM : X ∈ M := TransitiveModel.insert_mem hfM (TransitiveModel.insert_mem hαM hTM)
  have hXSub : X ⊆ lStage lam := fun z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact lStage_mono (le_of_lt hβ₂Lt) hfL
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzT
      · exact lStage_mono (le_of_lt hβ₁Lt) hαL
      · have hzOrd := (ZFSet.isOrdinal_toZFSet (max α.rank Ordinal.omega0.{u})).mem hzT
        have hlt : z.rank < lam := lt_trans
          (by rw [← Ordinal.toZFSet_mem_toZFSet_iff, hzOrd.toZFSet_rank_eq]; exact hzT)
          (max_lt hαLt hOmLt)
        rw [← hzOrd.toZFSet_rank_eq]; exact toZFSet_mem_lStage_of_lt hlt
  have hXW : HasInjectionIn M X ZFSet.omega.{u} := by
    have h1 : HasInjectionIn M (insert α T) T := hasInjectionIn_insert_card hTM hTSubW hαM
    have h2 : HasInjectionIn M X (insert α T) :=
      hasInjectionIn_insert_card (TransitiveModel.insert_mem hαM hTM)
        (fun z hz => ZFSet.mem_insert_of_mem _ (hTSubW hz)) hfM
    exact hasInjectionIn_trans hXM hTM hW
      (hasInjectionIn_trans hXM (TransitiveModel.insert_mem hαM hTM) hTM h2 h1) hTW
  obtain ⟨_, hXH, _, β, _, _, _, _, hβω1, _, hFunc, hPair, _, _, _⟩ :=
    condensation_skolemHull hAx hLamLim hOmLt (hLamCard.1.toZFSet_rank_eq.symm ▸ hLamZM)
      hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hXM hXSub ⟨f, ZFSet.mem_insert _ _⟩ hXW
  let H := skolemHull (lStage lam) (lOrder lam) X
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hTH : T ⊆ H := fun z hz => hXH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz))
  have hFixT : ∀ z ∈ T, π z = z :=
    mostowskiCollapse_eq_self_of_transitive hTH (ZFSet.isOrdinal_toZFSet _).isTransitive
  have hFixUpair : ∀ a b, a ∈ H → b ∈ H → π a = a → π b = b →
      ({a, b} : ZFSet.{u}) ∈ H ∧ π {a, b} = {a, b} := by
    intro a b haH hbH hpa hpb
    refine ⟨skolemHull_upair_mem hLamLim hOmLt haH hbH, ?_⟩
    ext z; rw [mem_mostowskiCollapse, ZFSet.mem_pair]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, _, hwp, rfl⟩
      rcases ZFSet.mem_pair.mp hwp with rfl | rfl
      · exact Or.inl hpa
      · exact Or.inr hpb
    · rintro (hza | hzb)
      · rw [hza]; exact ⟨a, haH, ZFSet.mem_pair.mpr (Or.inl rfl), hpa⟩
      · rw [hzb]; exact ⟨b, hbH, ZFSet.mem_pair.mpr (Or.inr rfl), hpb⟩
  have hFixPair : ∀ a b, a ∈ H → b ∈ H → π a = a → π b = b →
      ZFSet.pair a b ∈ H ∧ π (ZFSet.pair a b) = ZFSet.pair a b := fun a b haH hbH hpa hpb => by
    have h1 := hFixUpair a a haH haH hpa hpa
    have h2 := hFixUpair a b haH hbH hpa hpb
    have hEqSing : ({a, a} : ZFSet.{u}) = {a} := by ext z; simp only [ZFSet.pair_eq_singleton,
        ZFSet.mem_singleton]
    rw [hEqSing] at h1
    simpa only [ZFSet.pair] using hFixUpair { a } { a, b } h1.1 h2.1 h1.2 h2.2
  have hFixα : π α = α := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, _, hwα, rfl⟩; change π w ∈ α; rwa [hFixT w (hTSubα hwα)]
    · intro hzα; exact ⟨z, hTH (hTSubα hzα), hzα, hFixT z (hTSubα hzα)⟩
  have hFixf : π f = f := by
    ext p; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨q, _, hqf, rfl⟩
      obtain ⟨ξ, hξα, n, hnW, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hqf)
      change π (ZFSet.pair ξ n) ∈ f
      rw [(hFixPair ξ n (hTH (hTSubα hξα)) (hTH (hTSubW hnW))
        (hFixT ξ (hTSubα hξα)) (hFixT n (hTSubW hnW))).2]; exact hqf
    · intro hpf
      obtain ⟨ξ, hξα, n, hnW, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpf)
      have hp := hFixPair ξ n (hTH (hTSubα hξα)) (hTH (hTSubW hnW))
        (hFixT ξ (hTSubα hξα)) (hFixT n (hTSubW hnW))
      exact ⟨ZFSet.pair ξ n, hp.1, hpf, hp.2⟩
  have hαH : α ∈ H := hXH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hfH : f ∈ H := hXH (ZFSet.mem_insert _ _)
  have hαLβ : α ∈ lStage β := by
    have h : π α ∈ lStage β := (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair α hαH))).2
    rwa [hFixα] at h
  have hfLβ : f ∈ lStage β := by
    have h : π f ∈ lStage β := (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair f hfH))).2
    rwa [hFixf] at h
  exact ⟨β.toZFSet, hβω1, by rw [toZFSet_rank_self]; exact hαLβ, f,
    by rw [toZFSet_rank_self]; exact hfLβ, hfInj⟩

/-- `PureDelta0` predicate: `lStage γ.rank` (read from `L₁`) contains `α` and an injection `α ↪ ω`
(`0=γ, 1=α, 2=L₁, 3=w`). -/
private theorem pureDelta0_hasStageInj :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ q ∈ ran (ρ 2), ZFSet.pair (ρ 0) q ∈ ρ 2 ∧ ∃ Y R, q = ZFSet.pair Y R ∧
        ρ 1 ∈ Y ∧ ∃ f ∈ Y, IsInjection (ρ 1) (ρ 3) f) :=
  PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
    (PureDelta0.bex_pair 0 ((PureDelta0.mem 4 1).and
      (PureDelta0.bex 1 (PureDelta0.isInjection 5 7 0)))))

/-- `PureDelta0` predicate defining the `♢*`-guessing function `A : ω₁ → 𝒫(𝒫(ω₁))`
(`0=p, 1=ω₁, 2=L₁, 3=w`). -/
theorem pureDelta0_diamondStarGraph :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α S, ρ 0 = ZFSet.pair α S ∧ α ∈ ρ 1 ∧
        ∃ γ ∈ ρ 1,
          (∃ q ∈ ran (ρ 2), ZFSet.pair γ q ∈ ρ 2 ∧ ∃ Y R, q = ZFSet.pair Y R ∧
            α ∈ Y ∧ ∃ f ∈ Y, IsInjection α (ρ 3) f) ∧
          (∀ γ' ∈ γ, ¬ (∃ q ∈ ran (ρ 2), ZFSet.pair γ' q ∈ ρ 2 ∧ ∃ Y R, q = ZFSet.pair Y R ∧
            α ∈ Y ∧ ∃ f ∈ Y, IsInjection α (ρ 3) f)) ∧
          ∃ q ∈ ran (ρ 2), ZFSet.pair γ q ∈ ρ 2 ∧ ∃ Y R, q = ZFSet.pair Y R ∧
            (∀ s ∈ S, s ∈ Y ∧ s ⊆ α) ∧ (∀ s ∈ Y, s ⊆ α → s ∈ S)) := by
  let sh0 : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 5 | _ => 6
  let sh1 : ℕ → ℕ | 0 => 0 | 1 => 3 | 2 => 6 | _ => 7
  exact PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
    (PureDelta0.bex 3 ((pureDelta0_hasStageInj.reindex sh0).and
      ((PureDelta0.ball 0 (pureDelta0_hasStageInj.reindex sh1).not).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
          (PureDelta0.bex_pair 0
            ((PureDelta0.ball 4 ((PureDelta0.mem 0 2).and (PureDelta0.subset 0 6))).and
              (PureDelta0.ball 1 ((PureDelta0.subset 0 6).imp (PureDelta0.mem 0 5)))))))))))

/-- Helper: membership and definability of the `ω`-recursion step `G` for
`diamondStar_club_unbounded`. -/
theorem diamondStar_unbounded_step_mem_def {X β₀ : ZFSet.{u}}
    (hβ₀M : β₀ ∈ M)
    (hHullDef : Definable2 M (fun α H =>
      insert X (insert (aleph1In M) α) ⊆ lStage (aleph2In M).rank ∧
      H = skolemHull (lStage (aleph2In M).rank) (lOrder (aleph2In M).rank)
        (insert X (insert (aleph1In M) α)))) :
    let lam := (aleph2In M).rank
    let hull (α : ZFSet.{u}) : ZFSet.{u} :=
      skolemHull (lStage lam) (lOrder lam) (insert X (insert (aleph1In M) α))
    let P (n r z : ZFSet.{u}) : Prop :=
      (n = ∅ ∧ z ∈ β₀) ∨
      (∃ m ∈ M, ∃ β ∈ M, ∃ H ∈ M,
        (m ∈ n ∧ n = insert m m ∧ ZFSet.pair m β ∈ r ∧ β ∈ aleph1In M) ∧
        (insert X (insert (aleph1In M) β) ⊆ lStage lam ∧ H = hull β) ∧
        ∃ ξ ∈ H, ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ))
    let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r => ZFSet.sep (P n r) (aleph1In M)
    (∀ n ∈ M, ∀ r ∈ M, G n r ∈ M) ∧ Definable3 M (fun n r y => y = G n r) := by
  intro lam hull P G
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPDef : Definable3 M P := by
    have hP1 : Definable3 M (fun n _ z => n = ∅ ∧ z ∈ β₀) :=
      (((PureDelta0.isEmpty 0).and (PureDelta0.mem 2 3)).toDefinable3 (M := M) [β₀]
        (by simp [hβ₀M])).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hSuccPair : Definable3 M (fun m n β => m ∈ n ∧ n = insert m m ∧ β ∈ aleph1In M) :=
      (((PureDelta0.mem 0 1).and ((PureDelta0.isSucc 0 1).and
        (PureDelta0.mem 2 3))).toDefinable3 (M := M) [aleph1In M] (by simp [hω1M])).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hPMem : Definable3 M (fun m β r => ZFSet.pair m β ∈ r) :=
      ((PureDelta0.pair_mem 0 1 2).toDefinable3 (M := M) [] (by simp)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hExWit : Definable2 M (fun H z => ∃ ξ ∈ H, ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ)) :=
      ((PureDelta0.bex 0 ((PureDelta0.mem 0 3).and
        ((PureDelta0.eq 2 0).or (PureDelta0.mem 2 0)))).toDefinable2 (M := M) [aleph1In M]
        (by simp [hω1M])).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hBody : DefinablePred M (fun ρ =>
        (ρ 2 ∈ ρ 3 ∧ ρ 3 = insert (ρ 2) (ρ 2) ∧ ZFSet.pair (ρ 2) (ρ 1) ∈ ρ 4 ∧ ρ 1 ∈ aleph1In M) ∧
        (insert X (insert (aleph1In M) (ρ 1)) ⊆ lStage lam ∧ ρ 0 = hull (ρ 1)) ∧
        ∃ ξ ∈ ρ 0, ξ ∈ aleph1In M ∧ (ρ 5 = ξ ∨ ρ 5 ∈ ξ)) :=
      (((hSuccPair.reindex (fun | 0 => 2 | 1 => 3 | 2 => 1 | n => n)).and
        (hPMem.reindex (fun | 0 => 2 | 1 => 1 | 2 => 4 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply]; tauto).and
      ((hHullDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hExWit.reindex (fun | 0 => 0 | 1 => 5 | n => n)))
    have hP2 : Definable3 M (fun n r z => ∃ m ∈ M, ∃ β ∈ M, ∃ H ∈ M,
        (m ∈ n ∧ n = insert m m ∧ ZFSet.pair m β ∈ r ∧ β ∈ aleph1In M) ∧
        (insert X (insert (aleph1In M) β) ⊆ lStage lam ∧ H = hull β) ∧
        ∃ ξ ∈ H, ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ)) :=
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex hBody))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact hP1.or hP2
  have hGM : ∀ n ∈ M, ∀ r ∈ M, G n r ∈ M := fun n hn r hr => by
    obtain ⟨φ, σ, hσM, hφ⟩ := hPDef
    have hP1 : Definable1 M (fun z => P n r z) := by
      let σ' : ℕ → ZFSet.{u} := fun | 0 => n | 1 => r | k + 2 => σ k
      have hσ'M : ∀ i, σ' i ∈ M := fun i => by
        rcases i with _ | _ | k <;> [exact hn; exact hr; exact hσM k]
      let re : ℕ → ℕ
        | 0 => 1 | 2 => 3 | k => if k % 2 = 0 then 0 else k + 4
      refine ⟨φ.reindex re, σ', hσ'M, fun ρ hρ => ?_⟩
      rw [realize_reindex]
      have hInt : interleave ρ σ' ∘ re = interleave (fun | 0 => n | 1 => r | _ => ρ 0) σ := by
        funext i
        rcases i with _ | _ | _ | _ | i
        · simp only [Function.comp_apply, interleave, Nat.mod_succ, one_ne_zero, ↓reduceIte,
            Nat.reduceDiv, Nat.zero_mod, Nat.zero_div, σ', re]
        · simp only [zero_add, Function.comp_apply, interleave, Nat.mod_succ, one_ne_zero,
            ↓reduceIte, Nat.reduceAdd, Nat.reduceMod, Nat.reduceDiv, σ', re]
        · simp only [zero_add, Nat.reduceAdd, Function.comp_apply, interleave, Nat.reduceMod,
            one_ne_zero, ↓reduceIte, Nat.reduceDiv, Nat.mod_self, Order.lt_two_iff, zero_le,
            Nat.div_self, σ', re]
        · simp only [zero_add, Nat.reduceAdd, Function.comp_apply, interleave, Nat.reduceMod,
            one_ne_zero, ↓reduceIte, Nat.reduceDiv, σ', re]
        · simp only [Function.comp_apply, re]
          split_ifs with he
          · have hdiv : (i + 4) / 2 ≥ 2 := by omega
            simp only [interleave, he, ↓reduceIte]
            match h : (i + 4) / 2 with
            | 0 => omega
            | 1 => omega
            | _ + 2 => rfl
          · have hodd : (i + 4 + 4) % 2 ≠ 0 := by omega
            have hdiv : (i + 4 + 4) / 2 = (i + 4) / 2 + 2 := by omega
            simp only [interleave, he, hodd, ↓reduceIte, hdiv, σ']
      rw [hInt]
      exact hφ (fun | 0 => n | 1 => r | _ => ρ 0)
        (fun i => by rcases i with _ | _ | _ <;> [exact hn; exact hr; exact hρ 0])
    exact TransitiveModel.sep_mem_of_definable hP1 hω1M
  have hGDef : Definable3 M (fun n r y => y = G n r) := by
    have hMemW : Definable1 M (fun z => z ∈ aleph1In M) :=
      ((PureDelta0.mem 0 1).toDefinable1 (M := M) [aleph1In M] (by simp [hω1M])).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hDir1 : Definable3 M (fun n r y => ∀ z ∈ y, z ∈ aleph1In M ∧ P n r z) :=
      (DefinablePred.ball TransitiveModel.trans 2
        ((hMemW.reindex (fun _ => 0)).and
          (hPDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hDir2 : Definable3 M (fun n r y => ∀ z ∈ aleph1In M, P n r z → z ∈ y) := by
      have hAll : DefinablePred M (fun ρ =>
          ∀ z ∈ M, z ∈ aleph1In M → P (ρ 0) (ρ 1) z → z ∈ ρ 2) :=
        (DefinablePred.all
          ((hMemW.reindex (fun _ => 0)).imp
            ((hPDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).imp
              (Delta0Pred.mem TransitiveModel.nonempty 0 3).toDefinable))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine hAll.of_iff fun ρ _ => ?_
      exact ⟨fun h z hz => h z (TransitiveModel.trans hω1M hz) hz, fun h z _ hz => h z hz⟩
    refine (hDir1.and hDir2).of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sep]
      exact ⟨fun hz => h1 z hz, fun ⟨hz, hP⟩ => h2 z hz hP⟩
    · intro h; rw [h]
      exact ⟨fun z hz => ZFSet.mem_sep.mp hz, fun z hz hP => ZFSet.mem_sep.mpr ⟨hz, hP⟩⟩
  exact ⟨hGM, hGDef⟩

end TopologyByExample.Forcing
