/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.Tower
public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# The length of a tower has uncountable cofinality

No countable set is cofinal in the length of a tower. If there is a tower whose length has size at
most `ℵ₁`, then there is a tower of length `ω₁`. So if there is no tower of length `ω₁` and
`𝔠 ≤ ℵ₂`, then `𝔱 = 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section TowerCofinality

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Given `c : ω → κ` and a tower `T` of length `κ`, for any `n, B ∈ ω` there exists `x ∈ ω` above
`B` belonging to `apply T (apply c j)` for all `j ∈ insert n n`. -/
private theorem tower_cofinal_step_bound {κ T c : ZFSet.{u}}
    (hT : IsTowerIn M κ T) (hcFunc : ZFSet.IsFunc ZFSet.omega.{u} κ c)
    {n B : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hB : B ∈ ZFSet.omega.{u}) :
    ∃ x ∈ ZFSet.omega.{u}, B ∈ x ∧ ∀ j ∈ insert n n, x ∈ apply T (apply c j) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  -- Find `jStar ≤ k` maximizing `apply c j` over `j ≤ k`.
  have hMax : ∀ m : ℕ, ∃ js : ℕ, js ≤ m ∧ ∀ j : ℕ, j ≤ m →
      apply c (zfNat j) = apply c (zfNat js) ∨ apply c (zfNat j) ∈ apply c (zfNat js) := by
    intro m; induction m with
    | zero => exact ⟨0, le_rfl, fun j hj => Or.inl (by rw [Nat.le_zero.mp hj])⟩
    | succ m ih =>
      obtain ⟨js, hjs, hAll⟩ := ih
      have h1 : apply c (zfNat js) ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega js)
      have h2 : apply c (zfNat (m + 1)) ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega (m + 1))
      rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem h1) (hT.1.mem h2) with hlt | heq | hgt
      · refine ⟨m + 1, le_rfl, fun j hj => ?_⟩
        rcases Nat.lt_or_eq_of_le hj with hltj | rfl
        · rcases hAll j (by omega) with hEq | hMem
          · exact Or.inr (hEq ▸ hlt)
          · exact Or.inr ((hT.1.mem h2).isTransitive.mem_trans hMem hlt)
        · exact Or.inl rfl
      · refine ⟨js, by omega, fun j hj => ?_⟩
        rcases Nat.lt_or_eq_of_le hj with hltj | rfl
        · exact hAll j (by omega)
        · exact Or.inl heq.symm
      · refine ⟨js, by omega, fun j hj => ?_⟩
        rcases Nat.lt_or_eq_of_le hj with hltj | rfl
        · exact hAll j (by omega)
        · exact Or.inr hgt
  obtain ⟨js, hjs, hMaxSpec⟩ := hMax k
  let α₀ := apply c (zfNat js)
  have hα₀ : α₀ ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega js)
  -- Find `N ∈ ω` above `B` such that `∀ j ≤ k, ∀ x ∈ T(α₀), N ∈ x → x ∈ T(c(j))`.
  have hThresh : ∀ m : ℕ, m ≤ k → ∃ N ∈ ZFSet.omega.{u}, B ⊆ N ∧
      ∀ j : ℕ, j ≤ m → ∀ x ∈ apply T α₀, N ∈ x → x ∈ apply T (apply c (zfNat j)) := by
    intro m hmk; induction m with
    | zero =>
      have h0 : apply c (zfNat 0) ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega 0)
      rcases hMaxSpec 0 (Nat.zero_le k) with hEq | hLt
      · exact ⟨B, hB, fun _ h => h, fun j hj x hx _ => by
          rw [Nat.le_zero.mp hj, hEq]; exact hx⟩
      · obtain ⟨N₀, hN₀, hAS⟩ := (hT.2.2.2.1 _ h0 α₀ hα₀ hLt).1
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hB
        obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hN₀
        refine ⟨zfNat (max b n₀), zfNat_mem_omega _, fun z hz => ?_, fun j hj x hx hNx => ?_⟩
        · obtain ⟨r, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega b) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_left _ _))
        · rw [Nat.le_zero.mp hj]
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀).1 hx)
          exact hAS _ hx
            (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_right _ _) (zfNat_mem_iff.mp hNx)))
    | succ m ih =>
      obtain ⟨N₁, hN₁, hBN₁, h1⟩ := ih (by omega)
      have hm1 : apply c (zfNat (m + 1)) ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega (m + 1))
      have hN2 : ∃ N₂ ∈ ZFSet.omega.{u},
          ∀ x ∈ apply T α₀, N₂ ∈ x → x ∈ apply T (apply c (zfNat (m + 1))) := by
        rcases hMaxSpec (m + 1) hmk with hEq | hLt
        · exact ⟨∅, ZFSet.omega_zero, fun _ hx _ => hEq ▸ hx⟩
        · exact (hT.2.2.2.1 _ hm1 α₀ hα₀ hLt).1
      obtain ⟨N₂, hN₂, h2⟩ := hN2
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
      refine ⟨zfNat (max n₁ n₂), zfNat_mem_omega _, fun z hz => ?_, fun j hj x hx hNx => ?_⟩
      · have hz1 := hBN₁ hz
        obtain ⟨r, rfl⟩ :=
          mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₁) hz1)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz1) (le_max_left _ _))
      · obtain ⟨r, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀).1 hx)
        have hrgt := zfNat_mem_iff.mp hNx
        rcases Nat.lt_or_eq_of_le hj with hltj | rfl
        · exact h1 j (by omega) _ hx (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_left _ _) hrgt))
        · exact h2 _ hx (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_right _ _) hrgt))
  obtain ⟨N, hNW, hBN, hNSpec⟩ := hThresh k le_rfl
  obtain ⟨x, hxT, hNx⟩ := (hT.2.2.1 α₀ hα₀).2 N hNW
  have hxW : x ∈ ZFSet.omega := (hT.2.2.1 α₀ hα₀).1 hxT
  refine ⟨x, hxW, ?_, fun j hj => ?_⟩
  · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hB) (isOrdinal_omega.mem hNW) with
      hlt | rfl | hgt
    · exact (isOrdinal_omega.mem hxW).isTransitive.mem_trans hlt hNx
    · exact hNx
    · exact (ZFSet.mem_irrefl _ (hBN hgt)).elim
  · obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hj)
    have hrle : r ≤ k := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)
    exact hNSpec r hrle x hxT hNx

/-- Definability of the `wfRec` step picking the `∈`-least ordinal in `α` satisfying a
`PureDelta0` predicate `P(x, n, r, params)`. -/
private theorem definable3_leastOrd_wfStep {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α)
    {params : List ZFSet.{u}} (hParams : ∀ z ∈ params, z ∈ M)
    {Praw : (ℕ → ZFSet.{u}) → Prop} (hPraw : PureDelta0 Praw)
    {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hGoodIff : ∀ n r x, Good n r x ↔
      x ∈ α ∧ Praw (envCons x (envCons n (envCons r (envOfList params))))) :
    ∃ step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u},
      (∀ n r, (∃ x ∈ α, Good n r x) → Good n r (step n r) ∧ ∀ x' ∈ step n r, ¬ Good n r x') ∧
      (∀ n ∈ M, ∀ r ∈ M, step n r ∈ M) ∧
      Definable3 M (fun n r y => y = step n r) := by
  let step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if h : ∃ x ∈ α, Good n r x then
      let R : Set Ordinal.{u} := { rk | ∃ x ∈ α, rk = x.rank ∧ Good n r x }
      have hRne : R.Nonempty := let ⟨x, hx, hG⟩ := h; ⟨x.rank, x, hx, rfl, hG⟩
      (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    else ∅
  have hSpec : ∀ n r, (∃ x ∈ α, Good n r x) →
      Good n r (step n r) ∧ ∀ x' ∈ step n r, ¬ Good n r x' := by
    intro n r hex
    let R : Set Ordinal.{u} := { rk | ∃ x ∈ α, rk = x.rank ∧ Good n r x }
    have hRne : R.Nonempty := let ⟨x, hx, hG⟩ := hex; ⟨x.rank, x, hx, rfl, hG⟩
    obtain ⟨x₀, hx₀, hx₀r, hx₀G⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hEq : step n r = x₀ := by
      dsimp only [step]; split_ifs
      rw [hx₀r, (hαOrd.mem hx₀).toZFSet_rank_eq]
    rw [hEq]
    exact ⟨hx₀G, fun x' hx' hG' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
      ⟨x', (hGoodIff n r x').mp hG' |>.1, rfl, hG'⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hx')⟩
  have hMem : ∀ n ∈ M, ∀ r ∈ M, step n r ∈ M := fun n _ r _ => by
    by_cases hex : ∃ x ∈ α, Good n r x
    · exact TransitiveModel.trans hαM ((hGoodIff n r _).mp (hSpec n r hex).1).1
    · dsimp only [step]; split_ifs; exact TransitiveModel.empty_mem M
  have hDef : Definable3 M (fun n r y => y = step n r) := by
    let shY : ℕ → ℕ | 0 => 2 | 1 => 0 | 2 => 1 | k => k + 1
    let shZ : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 2 | k => k + 2
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((ρ 2 ∈ ρ 3 ∧ Praw (ρ ∘ shY)) ∧ ∀ z ∈ ρ 2, ¬ (z ∈ ρ 3 ∧ Praw (envCons z ρ ∘ shZ))) ∨
        ((∀ z ∈ ρ 3, ¬ (z ∈ ρ 3 ∧ Praw (envCons z ρ ∘ shZ))) ∧ ρ 2 = ∅)) :=
      (((PureDelta0.mem 2 3).and (hPraw.reindex shY)).and
        (PureDelta0.ball 2 ((PureDelta0.mem 0 4).and (hPraw.reindex shZ)).not)).or
       ((PureDelta0.ball 3 ((PureDelta0.mem 0 4).and (hPraw.reindex shZ)).not).and
        (PureDelta0.isEmpty 2))
    have hD3 := hRaw.toDefinable3 (M := M) (α :: params) (fun z hz => by
      rcases List.mem_cons.mp hz with rfl | hz'
      · exact hαM
      · exact hParams z hz')
    have hEnvY : ∀ (n r y : ZFSet.{u}),
        (envCons n (envCons r (envCons y (envOfList (α :: params)))) ∘ shY) =
        envCons y (envCons n (envCons r (envOfList params))) := by
      intro n r y; funext k; rcases k with _ | _ | _ | k <;> rfl
    have hEnvZ : ∀ (z n r y : ZFSet.{u}),
        (envCons z (envCons n (envCons r (envCons y (envOfList (α :: params))))) ∘ shZ) =
        envCons z (envCons n (envCons r (envOfList params))) := by
      intro z n r y; funext k; rcases k with _ | _ | _ | k <;> rfl
    refine hD3.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, hEnvY, hEnvZ]
    simp only [← hGoodIff]
    by_cases hex : ∃ x ∈ α, Good (ρ 0) (ρ 1) x
    · obtain ⟨hSG, hSMin⟩ := hSpec (ρ 0) (ρ 1) hex
      have hSG1 : step (ρ 0) (ρ 1) ∈ α := ((hGoodIff _ _ _).mp hSG).1
      constructor
      · rintro (⟨hG2, hMin2⟩ | ⟨hNo, _⟩)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem ((hGoodIff _ _ _).mp hG2).1)
              (hαOrd.mem hSG1) with hlt | heq | hgt
          · exact (hSMin (ρ 2) hlt hG2).elim
          · exact heq
          · exact (hMin2 _ hgt hSG).elim
        · exact (hNo _ hSG1 hSG).elim
      · intro hEq; rw [hEq]; exact Or.inl ⟨hSG, hSMin⟩
    · have h0 : step (ρ 0) (ρ 1) = ∅ := by dsimp only [step]; split_ifs; rfl
      rw [h0]
      exact ⟨fun h => h.elim (fun ⟨hG, _⟩ => (hex ⟨ρ 2, ((hGoodIff _ _ _).mp hG).1, hG⟩).elim)
          (fun ⟨_, h⟩ => h),
        fun h => Or.inr ⟨fun z hz hG => hex ⟨z, hz, hG⟩, h⟩⟩
  exact ⟨step, hSpec, hMem, hDef⟩

/-- No countable subset `C ∈ M` of `κ` can be cofinal in the length `κ` of a tower `T ∈ M`. -/
theorem tower_no_countable_cofinal {κ T C : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (hT : IsTowerIn M κ T)
    (hCM : C ∈ M) (hCSub : C ⊆ κ) (hCCnt : IsCountableIn M C) :
    ∃ β ∈ κ, ∀ γ ∈ C, γ ∈ β := by
  by_contra hCof; push Not at hCof
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCNe : ∃ γ₀, γ₀ ∈ C := by
    by_contra hEmpty; push Not at hEmpty
    have hκ0 : κ = ∅ := ZFSet.ext fun β =>
      ⟨fun hβ => let ⟨γ, hγC, _⟩ := hCof β hβ; (hEmpty γ hγC).elim,
       fun h => (ZFSet.notMem_empty _ h).elim⟩
    exact not_isCountableIn_of_isTowerIn hκM hTM hT (hκ0 ▸ isCountableIn_empty)
  obtain ⟨γ₀, hγ₀C⟩ := hCNe
  obtain ⟨c, hcFuns, hcRan⟩ := exists_funsIn_ran_eq_of_isCountableIn hCM hκM hCSub hCCnt hγ₀C
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hW hκM).mp hcFuns
  have hPraw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ y ∈ ran (ρ 2), y ∈ ρ 0) ∧
        ∀ j ∈ ρ 3, j ⊆ ρ 1 → ∀ γ ∈ ρ 4, ZFSet.pair j γ ∈ ρ 5 →
          ∀ a ∈ ρ 6, ZFSet.pair γ a ∈ ρ 7 → ρ 0 ∈ a) :=
    (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and
      (PureDelta0.ball 3 ((PureDelta0.subset 0 2).imp (PureDelta0.ball 5
        ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.ball 8
          ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.mem 3 0)))))))
  let params := [ZFSet.omega.{u}, κ, c, TransitiveModel.powersetIn M ZFSet.omega.{u}, T]
  have hParams : ∀ z ∈ params, z ∈ M := fun z hz => by
    simp only [params, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact hW
    · exact hκM
    · exact hcM
    · exact TransitiveModel.powersetIn_mem hW
    · exact hTM
  let Good (n r x : ZFSet.{u}) : Prop :=
    x ∈ ZFSet.omega.{u} ∧ (∀ y ∈ ran r, y ∈ x) ∧
      ∀ j ∈ ZFSet.omega.{u}, j ⊆ n → ∀ γ ∈ κ, ZFSet.pair j γ ∈ c →
        ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega.{u}, ZFSet.pair γ a ∈ T → x ∈ a
  obtain ⟨step, hStepSpec, hStepMem, hStepDef⟩ :=
    definable3_leastOrd_wfStep hW isOrdinal_omega hParams hPraw (Good := Good) (fun n r x => by
      simp only [Good, params, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
  obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hStepMem hStepDef hW
  let s := restrict f ZFSet.omega
  have hsM : s ∈ M := restrict_mem hfM hW
  have hs_app : ∀ n ∈ ZFSet.omega.{u}, apply s n = step n (restrict s n) := by
    intro n hnW
    have hndom : n ∈ dom f := haf.2.1.mem_trans hnW hdom
    have hEq1 : apply s n = apply f n := apply_eq_of_mem (isFunction_restrict haf.1)
      (mem_restrict.mpr ⟨pair_apply_mem haf.1 hndom, n, hnW, apply f n, rfl⟩)
    have hEq2 : restrict s n = restrict f n := by
      ext z; rw [mem_restrict, mem_restrict, mem_restrict]
      exact ⟨fun ⟨⟨hzf, _⟩, a, ha, b, h⟩ => ⟨hzf, a, ha, b, h⟩,
        fun ⟨hzf, a, ha, b, h⟩ => ⟨⟨hzf, a, isOrdinal_omega.isTransitive _ hnW ha, b, h⟩,
          a, ha, b, h⟩⟩
    rw [hEq1, hEq2, haf.2.2 n hndom]
  have hsProps : ∀ k : ℕ, apply s (zfNat k) ∈ ZFSet.omega.{u} ∧
      (∀ j : ℕ, j < k → apply s (zfNat j) ∈ apply s (zfNat k)) ∧
      (∀ j : ℕ, j ≤ k → apply s (zfNat k) ∈ apply T (apply c (zfNat j))) := by
    intro k; induction k using Nat.strong_induction_on with
    | ind k ih =>
      have hB : ∃ B ∈ ZFSet.omega.{u}, ∀ y ∈ ran (restrict s (zfNat k)), y ∈ insert B B := by
        cases k with
        | zero =>
          exact ⟨∅, ZFSet.omega_zero, fun y hy => by
            obtain ⟨a, ha⟩ := mem_ran.mp hy
            obtain ⟨_, _, ha0, _, hp⟩ := mem_restrict.mp ha
            exact (ZFSet.notMem_empty _ ((ZFSet.pair_inj.mp hp).1 ▸ ha0)).elim⟩
        | succ k =>
          refine ⟨apply s (zfNat k), (ih k (Nat.lt_succ_self k)).1, fun y hy => ?_⟩
          obtain ⟨a, ha⟩ := mem_ran.mp hy
          obtain ⟨has, _, hak, _, hp⟩ := mem_restrict.mp ha
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hak)
          have hjk : j ≤ k := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hak)
          have hyEq : y = apply s (zfNat j) :=
            (apply_eq_of_mem (isFunction_restrict haf.1) has).symm
          rw [hyEq]
          rcases Nat.lt_or_eq_of_le hjk with hlt | rfl
          · exact ZFSet.mem_insert_of_mem _ ((ih k (Nat.lt_succ_self k)).2.1 j hlt)
          · exact ZFSet.mem_insert _ _
      obtain ⟨B, hBW, hBAll⟩ := hB
      obtain ⟨x, hxW, hBx, hxT⟩ := tower_cofinal_step_bound hT hcFunc (zfNat_mem_omega k) hBW
      have hGoodX : Good (zfNat k) (restrict s (zfNat k)) x := by
        refine ⟨hxW, fun y hy => ?_, fun j hjW hjk γ _ hjγ a _ hγa => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp (hBAll y hy) with rfl | hlt
          · exact hBx
          · exact (isOrdinal_omega.mem hxW).isTransitive.mem_trans hlt hBx
        · obtain ⟨r, rfl⟩ := mem_omega_iff.mp hjW
          have hrle : r ≤ k := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hjk (zfNat_mem_iff.mpr (by omega : k < r)))
          have hγEq : γ = apply c (zfNat r) :=
            (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hjγ).symm
          have haEq : a = apply T (apply c (zfNat r)) :=
            (apply_eq_of_mem (isFunction_of_isFunc hT.2.1) (hγEq ▸ hγa)).symm
          exact haEq ▸ hxT (zfNat r) (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hrle))
      have hG := (hStepSpec (zfNat k) (restrict s (zfNat k)) ⟨x, hxW, hGoodX⟩).1
      rw [hs_app (zfNat k) (zfNat_mem_omega k)]
      refine ⟨hG.1, fun j hjk => ?_, fun j hjk => ?_⟩
      · have hjIn : apply s (zfNat j) ∈ ran (restrict s (zfNat k)) := by
          have hjdom : zfNat.{u} j ∈ dom f :=
            haf.2.1.mem_trans (zfNat_mem_omega j) hdom
          have hjp : ZFSet.pair (zfNat j) (apply s (zfNat j)) ∈ s := by
            have hEq : apply s (zfNat j) = apply f (zfNat j) := apply_eq_of_mem
              (isFunction_restrict haf.1) (mem_restrict.mpr
                ⟨pair_apply_mem haf.1 hjdom, zfNat j, zfNat_mem_omega j, apply f (zfNat j), rfl⟩)
            exact hEq ▸ mem_restrict.mpr
              ⟨pair_apply_mem haf.1 hjdom, zfNat j, zfNat_mem_omega j, apply f (zfNat j), rfl⟩
          exact mem_ran.mpr ⟨zfNat j, mem_restrict.mpr
            ⟨hjp, zfNat j, zfNat_mem_iff.mpr hjk, apply s (zfNat j), rfl⟩⟩
        exact hG.2.1 _ hjIn
      · have hSub : zfNat.{u} j ⊆ zfNat.{u} k := fun z hz => by
          obtain ⟨r, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hjk)
        have hjc := pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega j)
        have hcγ := apply_mem_codomain hcFunc (zfNat_mem_omega j)
        have hγT := pair_apply_mem (isFunction_of_isFunc hT.2.1)
          ((dom_eq_of_isFunc hT.2.1).symm ▸ hcγ)
        exact hG.2.2 (zfNat j) (zfNat_mem_omega j) hSub _ hcγ hjc _
          (apply_mem_codomain hT.2.1 hcγ) hγT
  -- `S = ran s` is an infinite subset of `ω` in `M` almost contained in every `T(β)` (`β ∈ κ`).
  let S := ran s
  have hSM : S ∈ M := ran_mem hsM
  have hSSub : S ⊆ ZFSet.omega.{u} := fun z hz => by
    obtain ⟨n, hns⟩ := mem_ran.mp hz
    obtain ⟨_, _, hnW, _, hp⟩ := mem_restrict.mp hns
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    rw [← apply_eq_of_mem (isFunction_restrict haf.1) hns]
    exact (hsProps k).1
  have hSInf : IsInfiniteSubOmega S := by
    refine ⟨hSSub, fun N hNW => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
    -- By induction on `j`, `zfNat j ⊆ apply s (zfNat j)`, so `zfNat k ∈ apply s (zfNat (k + 1))`.
    have hGe : ∀ j : ℕ, zfNat.{u} j ⊆ apply s (zfNat j) := by
      intro j; induction j with
      | zero => exact ZFSet.empty_subset _
      | succ j ih =>
        have hlt := (hsProps (j + 1)).2.1 j (Nat.lt_succ_self j)
        intro z hz
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega j))
              (isOrdinal_omega.mem (hsProps j).1) with h1 | heq | h2
          · exact (isOrdinal_omega.mem (hsProps (j + 1)).1).isTransitive.mem_trans h1 hlt
          · rw [heq]; exact hlt
          · exact (ZFSet.mem_irrefl _ (ih h2)).elim
        · exact (isOrdinal_omega.mem (hsProps (j + 1)).1).isTransitive.mem_trans (ih hz') hlt
    have hk1dom : zfNat.{u} (k + 1) ∈ dom f := haf.2.1.mem_trans (zfNat_mem_omega (k + 1)) hdom
    have hk1S : apply s (zfNat (k + 1)) ∈ S := by
      have hEq : apply s (zfNat (k + 1)) = apply f (zfNat (k + 1)) := apply_eq_of_mem
        (isFunction_restrict haf.1) (mem_restrict.mpr
          ⟨pair_apply_mem haf.1 hk1dom, zfNat (k + 1), zfNat_mem_omega (k + 1),
           apply f (zfNat (k + 1)), rfl⟩)
      exact mem_ran.mpr ⟨zfNat (k + 1), hEq ▸ mem_restrict.mpr
        ⟨pair_apply_mem haf.1 hk1dom, zfNat (k + 1), zfNat_mem_omega (k + 1),
         apply f (zfNat (k + 1)), rfl⟩⟩
    exact ⟨apply s (zfNat (k + 1)), hk1S, hGe (k + 1) (ZFSet.mem_insert _ _)⟩
  obtain ⟨β, hβκ, hNotAS⟩ :=
    hT.2.2.2.2 S ((TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, hSSub⟩) hSInf
  obtain ⟨γ, hγC, hNotMem⟩ := hCof β hβκ
  obtain ⟨jW, hjγ⟩ := mem_ran.mp (hcRan.symm ▸ hγC)
  have hjWMem : jW ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hcFunc.1 hjγ)).1
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjWMem
  have hγEq : γ = apply c (zfNat j) := (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hjγ).symm
  -- `S ⊆* T(γ)` (above `s(j)`), and `T(γ) ⊆* T(β)` (since `β = γ` or `β ∈ γ`).
  have hS_AS_γ : AlmostSubset S (apply T γ) := by
    refine ⟨apply s (zfNat j), (hsProps j).1, fun x hxS hgt => ?_⟩
    obtain ⟨nW, hnx⟩ := mem_ran.mp hxS
    obtain ⟨_, _, hnW, _, hp⟩ := mem_restrict.mp hnx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    have hxEq : x = apply s (zfNat n) := (apply_eq_of_mem (isFunction_restrict haf.1) hnx).symm
    have hjn : j ≤ n := by
      by_contra hlt; push Not at hlt
      exact ZFSet.mem_asymm (hxEq ▸ hgt) ((hsProps j).2.1 n hlt)
    exact hxEq ▸ hγEq ▸ (hsProps n).2.2 j hjn
  apply hNotAS
  rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem (hCSub hγC)) (hT.1.mem hβκ) with hlt | heq | hgt
  · exact (hNotMem hlt).elim
  · exact heq ▸ hS_AS_γ
  · obtain ⟨N₁, hN₁, hAS1⟩ := hS_AS_γ
    obtain ⟨N₂, hN₂, hAS2⟩ := (hT.2.2.2.1 β hβκ γ (hCSub hγC) hgt).1
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
    obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
    refine ⟨zfNat (max n₁ n₂), zfNat_mem_omega _, fun x hxS hNx => ?_⟩
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (hSSub hxS)
    have hr := zfNat_mem_iff.mp hNx
    exact hAS2 _ (hAS1 _ hxS (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_left _ _) hr)))
      (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_right _ _) hr))

/-- If `κ ∈ M` is an ordinal with `κ ↪ ω₁^M` and there exists a tower of length `κ` in `M`, then
there exists a tower of length `ω₁^M` in `M` (`TowerNumberEqAleph1In M`). -/
theorem exists_omega1_tower_of_tower_le_aleph1 {κ T : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (hT : IsTowerIn M κ T)
    (hκInj : HasInjectionIn M κ (aleph1In M)) :
    TowerNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨e, heM, heInj⟩ := hκInj
  have hPraw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ y ∈ ran (ρ 2), y ∈ ρ 0) ∧ ∀ γ ∈ ρ 3, ∀ η ∈ ρ 1, ZFSet.pair γ η ∈ ρ 4 → γ ∈ ρ 0) :=
    (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and
      (PureDelta0.ball 3 (PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem 1 2))))
  have hParams : ∀ z ∈ [κ, e], z ∈ M := fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption
  let Above (α r β : ZFSet.{u}) : Prop :=
    β ∈ κ ∧ (∀ y ∈ ran r, y ∈ β) ∧ ∀ γ ∈ κ, ∀ η ∈ α, ZFSet.pair γ η ∈ e → γ ∈ β
  obtain ⟨gStep, hgSpec, hgMem, hgDef⟩ :=
    definable3_leastOrd_wfStep hκM hT.1 hParams hPraw (Good := Above) (fun α r β => by
      simp only [Above, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
  obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hgMem hgDef h1M
  let g := restrict f (aleph1In M)
  have hgM : g ∈ M := restrict_mem hfM h1M
  have hg_app : ∀ α ∈ aleph1In M, apply g α = gStep α (restrict g α) := by
    intro α hα1
    have hαdom : α ∈ dom f := haf.2.1.mem_trans hα1 hdom
    have hEq1 : apply g α = apply f α := apply_eq_of_mem (isFunction_restrict haf.1)
      (mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩)
    have hEq2 : restrict g α = restrict f α := by
      ext z; rw [mem_restrict, mem_restrict, mem_restrict]
      exact ⟨fun ⟨⟨hzf, _⟩, a, ha, b, h⟩ => ⟨hzf, a, ha, b, h⟩,
        fun ⟨hzf, a, ha, b, h⟩ => ⟨⟨hzf, a, isOrdinal_aleph1In.isTransitive _ hα1 ha, b, h⟩,
          a, ha, b, h⟩⟩
    rw [hEq1, hEq2, haf.2.2 α hαdom]
  -- By `∈`-induction on `α ∈ ω₁`, `g(α) ∈ κ`, `g` increases, and `e(γ) ∈ α → γ ∈ g(α)`.
  have hgProps : ∀ α ∈ aleph1In M, Above α (restrict g α) (apply g α) := by
    intro α
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα1
      have hαM : α ∈ M := hTrans h1M hα1
      have hαCnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα1
      let C₁ := ran (restrict g α)
      have hC₁M : C₁ ∈ M := ran_mem (restrict_mem hgM hαM)
      have hC₁Sub : C₁ ⊆ κ := fun y hy => by
        obtain ⟨ξ, hξy⟩ := mem_ran.mp hy
        obtain ⟨hξg, _, hξα, _, hp⟩ := mem_restrict.mp hξy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [← apply_eq_of_mem (isFunction_restrict haf.1) hξg]
        exact (ih ξ hξα (isOrdinal_aleph1In.isTransitive _ hα1 hξα)).1
      have hC₁Cnt : IsCountableIn M C₁ := by
        refine isCountableIn_of_hasSurjectionIn hC₁M hαM ⟨restrict g α, restrict_mem hgM hαM,
          ⟨fun z hz => ?_, fun ξ hξα => ?_⟩, fun y hy => ?_⟩ hαCnt
        · obtain ⟨_, ξ, hξα, y, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hξα, mem_ran.mpr ⟨ξ, hz⟩⟩
        · have hξdom : ξ ∈ dom f :=
            haf.2.1.mem_trans (isOrdinal_aleph1In.isTransitive _ hα1 hξα) hdom
          have hξg : ZFSet.pair ξ (apply f ξ) ∈ g := mem_restrict.mpr
            ⟨pair_apply_mem haf.1 hξdom, ξ, isOrdinal_aleph1In.isTransitive _ hα1 hξα,
             apply f ξ, rfl⟩
          exact ⟨apply f ξ, mem_restrict.mpr ⟨hξg, ξ, hξα, apply f ξ, rfl⟩,
            fun y' hy' => (isFunction_restrict haf.1).2 ξ y' _ (mem_restrict.mp hy').1 hξg⟩
        · obtain ⟨ξ, hξy⟩ := mem_ran.mp hy
          obtain ⟨_, ξ', hξ'α, _, hp⟩ := mem_restrict.mp hξy
          exact ⟨ξ, (ZFSet.pair_inj.mp hp).1 ▸ hξ'α, hξy⟩
      let C₂ := ZFSet.sep (fun γ => ∃ η ∈ α, ZFSet.pair γ η ∈ e) κ
      have hC₂M : C₂ ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ η ∈ ρ 1, ZFSet.pair (ρ 0) η ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
        have hD1 := hRaw.toDefinable1 (M := M) [α, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hκM
      have hC₂Cnt : IsCountableIn M C₂ := by
        refine isCountableIn_of_hasInjectionIn hC₂M hαM ⟨restrict e C₂, restrict_mem heM hC₂M,
          ⟨fun z hz => ?_, fun γ hγ => ?_⟩, fun γ₁ hγ₁ γ₂ hγ₂ η _ h1 h2 =>
            heInj.2 γ₁ (ZFSet.sep_subset hγ₁) γ₂ (ZFSet.sep_subset hγ₂) η
              (ZFSet.pair_mem_prod.mp (heInj.1.1 (mem_restrict.mp h1).1)).2
              (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩ hαCnt
        · obtain ⟨hze, γ, hγC₂, η, rfl⟩ := mem_restrict.mp hz
          obtain ⟨_, η', hη'α, hγη'⟩ := ZFSet.mem_sep.mp hγC₂
          have hηEq : η = η' := (isFunction_of_isFunc heInj.1).2 γ η η' hze hγη'
          exact ZFSet.pair_mem_prod.mpr ⟨hγC₂, hηEq ▸ hη'α⟩
        · obtain ⟨_, η, _, hγη⟩ := ZFSet.mem_sep.mp hγ
          exact ⟨η, mem_restrict.mpr ⟨hγη, γ, hγ, η, rfl⟩,
            fun η' hη' => (isFunction_of_isFunc heInj.1).2 γ η' η (mem_restrict.mp hη').1 hγη⟩
      obtain ⟨β, hβκ, hβAbove⟩ := tower_no_countable_cofinal hκM hTM hT
        (TransitiveModel.union_mem hC₁M hC₂M)
        (fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hC₁Sub h) (fun h => ZFSet.sep_subset h))
        (isCountableIn_union hC₁M hC₂M hC₁Cnt hC₂Cnt)
      have hAbβ : Above α (restrict g α) β := ⟨hβκ,
        fun y hy => hβAbove y (ZFSet.mem_union.mpr (Or.inl hy)),
        fun γ hγκ η hηα hγη => hβAbove γ (ZFSet.mem_union.mpr (Or.inr
          (ZFSet.mem_sep.mpr ⟨hγκ, η, hηα, hγη⟩)))⟩
      rw [hg_app α hα1]
      exact (hgSpec α (restrict g α) ⟨β, hβκ, hAbβ⟩).1
  -- Compose `T' = T ∘ g : ω₁ → 𝒫^M(ω)`!
  let T' := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M,
      ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega.{u}, pr = ZFSet.pair α a ∧
        ∃ β ∈ κ, ZFSet.pair α β ∈ g ∧ ZFSet.pair β a ∈ T)
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega.{u}))
  have hT'M : T' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair α a ∧
          ∃ β ∈ ρ 3, ZFSet.pair α β ∈ ρ 4 ∧ ZFSet.pair β a ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M ZFSet.omega, κ, g, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact TransitiveModel.powersetIn_mem hW
        · exact hκM
        · exact hgM
        · exact hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M (TransitiveModel.powersetIn_mem hW))
  have hT'Func : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega.{u}) T' := by
    refine ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩
    have hαdom : α ∈ dom f := haf.2.1.mem_trans hα1 hdom
    have hαg : ZFSet.pair α (apply g α) ∈ g := by
      have hEq : apply g α = apply f α := apply_eq_of_mem (isFunction_restrict haf.1)
        (mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩)
      exact hEq ▸ mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩
    have hgακ : apply g α ∈ κ := (hgProps α hα1).1
    obtain ⟨a, hga, hU⟩ := hT.2.1.2 (apply g α) hgακ
    have haP := (ZFSet.pair_mem_prod.mp (hT.2.1.1 hga)).2
    refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, haP⟩, α, hα1, a, haP, rfl,
      apply g α, hgακ, hαg, hga⟩, fun a' ha' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, β', _, hαβ', hβa'⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hβEq : β' = apply g α := (isFunction_restrict haf.1).2 α β' _ hαβ' hαg
    exact hU a' (hβEq ▸ hβa')
  have hT'App : ∀ α ∈ aleph1In M, apply T' α = apply T (apply g α) := by
    intro α hα1
    have hαdom : α ∈ dom f := haf.2.1.mem_trans hα1 hdom
    have hαg : ZFSet.pair α (apply g α) ∈ g := by
      have hEq : apply g α = apply f α := apply_eq_of_mem (isFunction_restrict haf.1)
        (mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩)
      exact hEq ▸ mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩
    have hgακ : apply g α ∈ κ := (hgProps α hα1).1
    have hPairT := pair_apply_mem (isFunction_of_isFunc hT.2.1)
      ((dom_eq_of_isFunc hT.2.1).symm ▸ hgακ)
    exact apply_eq_of_mem (isFunction_of_isFunc hT'Func) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, apply_mem_codomain hT.2.1 hgακ⟩, α, hα1,
       apply T (apply g α), apply_mem_codomain hT.2.1 hgακ, rfl, apply g α, hgακ, hαg, hPairT⟩)
  have hgMono : ∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M, α ∈ β → apply g α ∈ apply g β := by
    intro α hα1 β hβ1 hαβ
    have hαdom : α ∈ dom f := haf.2.1.mem_trans hα1 hdom
    have hαg : ZFSet.pair α (apply g α) ∈ g := by
      have hEq : apply g α = apply f α := apply_eq_of_mem (isFunction_restrict haf.1)
        (mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩)
      exact hEq ▸ mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩
    exact (hgProps β hβ1).2.1 (apply g α) (mem_ran.mpr ⟨α, mem_restrict.mpr
      ⟨hαg, α, hαβ, apply g α, rfl⟩⟩)
  refine ⟨T', hT'M, isOrdinal_aleph1In, hT'Func,
    fun α hα1 => hT'App α hα1 ▸ hT.2.2.1 (apply g α) (hgProps α hα1).1,
    fun α hα1 β hβ1 hαβ => by
      rw [hT'App α hα1, hT'App β hβ1]
      exact hT.2.2.2.1 (apply g α) (hgProps α hα1).1 (apply g β) (hgProps β hβ1).1
        (hgMono α hα1 β hβ1 hαβ),
    fun S hSP hSInf => ?_⟩
  obtain ⟨γ, hγκ, hNotAS⟩ := hT.2.2.2.2 S hSP hSInf
  obtain ⟨η, hγη, _⟩ := heInj.1.2 γ hγκ
  have hη1 : η ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heInj.1.1 hγη)).2
  let α := insert η η
  have hα1 : α ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 η hη1
  have hγLt : γ ∈ apply g α := (hgProps α hα1).2.2 γ hγκ η (ZFSet.mem_insert _ _) hγη
  refine ⟨α, hα1, fun hAS => hNotAS ?_⟩
  rw [hT'App α hα1] at hAS
  obtain ⟨N₁, hN₁, h1⟩ := hAS
  obtain ⟨N₂, hN₂, h2⟩ := (hT.2.2.2.1 γ hγκ (apply g α) (hgProps α hα1).1 hγLt).1
  obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
  obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
  refine ⟨zfNat (max n₁ n₂), zfNat_mem_omega _, fun x hxS hNx => ?_⟩
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp (hSInf.1 hxS)
  have hr := zfNat_mem_iff.mp hNx
  exact h2 _ (h1 _ hxS (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_left _ _) hr)))
    (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_right _ _) hr))

/-- `¬ (𝔱 = ℵ₁)` together with `𝔠 ≤ ℵ₂` implies `𝔱 = 𝔠`. -/
theorem towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2
    (hNotT1 : ¬ TowerNumberEqAleph1In M)
    (hCLe2 : HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph2In M)) :
    TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  have hNotLe1 : ¬ HasInjectionIn M κ (aleph1In M) := fun hInj =>
    hNotT1 (exists_omega1_tower_of_tower_le_aleph1 hκM hTM hT hInj)
  have h2Toκ : HasInjectionIn M (aleph2In M) κ :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hκM aleph1In_mem hNotLe1
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph2In_mem hκM hCLe2 h2Toκ

end TowerCofinality

end TopologyByExample.Forcing
