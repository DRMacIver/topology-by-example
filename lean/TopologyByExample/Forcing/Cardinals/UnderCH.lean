/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Support
public import TopologyByExample.Forcing.Combinatorics.TowerOfCH
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions

/-!
# Small characteristics under CH

CH implies `𝔰 = ℵ₁`, `𝔭 = 𝔠` and Martin's axiom for `σ`-centred posets, and it refutes Martin's
axiom for `ℵ₁` dense sets. Also `𝔭 = 𝔠` implies `𝔱 = 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Pure ZFC Implications Between the Cardinal Characteristics and Martin's Axioms -/

/-- `CH` implies `𝔰 = ℵ₁` (the family of all infinite subsets of `ω` has size `ℵ₁` and splits
every infinite subset of `ω`). -/
theorem chIn_implies_splittingNumberEqAleph1In (hCH : CHIn M) : SplittingNumberEqAleph1In M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  let 𝒮 := ZFSet.sep IsInfiniteSubOmega (TransitiveModel.powersetIn M ZFSet.omega)
  have h𝒮M : 𝒮 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∧ ∀ N ∈ ρ 1, ∃ n ∈ ρ 0, N ∈ n) :=
      (PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega] (by simp [hW])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]; rfl) hPW
  refine ⟨𝒮, h𝒮M, fun S hS => (ZFSet.mem_sep.mp hS).2,
    hasInjectionIn_trans h𝒮M hPW aleph1In_mem (hasInjectionIn_of_subset h𝒮M ZFSet.sep_subset) hCH,
    fun A hAP hAInf => ?_⟩
  obtain ⟨S, hSP, hSA, hSInf, hASInf⟩ :=
    exists_split_of_isInfiniteSubOmega (TransitiveModel.trans hPW hAP) hAInf
  have hInter : A ∩ S = S := ZFSet.ext fun z =>
    ⟨fun hz => (ZFSet.mem_inter.mp hz).2, fun hz => ZFSet.mem_inter.mpr ⟨hSA hz, hz⟩⟩
  exact ⟨S, ZFSet.mem_sep.mpr ⟨hSP, hSInf⟩, by rw [hInter]; exact hSInf, hASInf⟩

/-- Diagonal sequence `seq : ω → ω` for a countably enumerated SFIP family `ℱ`. -/
private theorem diag_sfip_seq {ℱ e : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hSFIP : HasSFIPIn M ℱ) (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc ZFSet.omega ℱ e) :
    ∃ seq ∈ M, IsFunction seq ∧ dom seq = ZFSet.omega ∧
      ∀ n : ℕ, apply seq (zfNat.{u} n) ∈ ZFSet.omega ∧
        (∀ k < n, apply seq (zfNat.{u} k) ∈ apply seq (zfNat.{u} n)) ∧
        (∀ k ≤ n, apply seq (zfNat.{u} n) ∈ apply e (zfNat.{u} k)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let pickStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    let P (x : ZFSet.{u}) : Prop := x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
      ∀ k ∈ ZFSet.omega, k ⊆ n → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X
    if h : ∃ x, P x then
      let S : Set Ordinal.{u} := { γ | ∃ x, P x ∧ γ = x.rank }
      (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S
        (let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩)).toZFSet
    else ∅
  have hStepDef : Definable3 M (fun n r x => x = pickStep n r) := by
    let Ppred (ix in_ ir iw iF ie : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ ix ∈ ρ iw ∧ (∀ y ∈ ran (ρ ir), y ∈ ρ ix) ∧
        ∀ k ∈ ρ iw, k ⊆ ρ in_ → ∀ X ∈ ρ iF, ZFSet.pair k X ∈ ρ ie →
          ρ ix ∈ X) :=
      (PureDelta0.mem ix iw).and ((PureDelta0.ball_ran ir (PureDelta0.mem 0 (ix + 1))).and
        (PureDelta0.ball iw ((PureDelta0.subset 0 (in_ + 1)).imp
          (PureDelta0.ball (iF + 1) ((PureDelta0.pair_mem 1 0 (ie + 2)).imp
            (PureDelta0.mem (ix + 2) 0))))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((ρ 2 ∈ ρ 3 ∧ (∀ y ∈ ran (ρ 1), y ∈ ρ 2) ∧
          ∀ k ∈ ρ 3, k ⊆ ρ 0 → ∀ X ∈ ρ 4, ZFSet.pair k X ∈ ρ 5 → ρ 2 ∈ X) ∧
          ∀ z ∈ ρ 2, ¬ (z ∈ ρ 3 ∧ (∀ y ∈ ran (ρ 1), y ∈ z) ∧
            ∀ k ∈ ρ 3, k ⊆ ρ 0 → ∀ X ∈ ρ 4, ZFSet.pair k X ∈ ρ 5 → z ∈ X)) ∨
        ((∀ z ∈ ρ 3, ¬ (z ∈ ρ 3 ∧ (∀ y ∈ ran (ρ 1), y ∈ z) ∧
            ∀ k ∈ ρ 3, k ⊆ ρ 0 → ∀ X ∈ ρ 4, ZFSet.pair k X ∈ ρ 5 → z ∈ X)) ∧
          ρ 2 = ∅)) :=
      ((Ppred 2 0 1 3 4 5).and (PureDelta0.ball 2 (Ppred 0 1 2 4 5 6).not)).or
        ((PureDelta0.ball 3 (Ppred 0 1 2 4 5 6).not).and (PureDelta0.isEmpty 2))
    have hD := hRaw.toDefinable3 (M := M) [ZFSet.omega, ℱ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    dsimp only [pickStep]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (ρ 1), y ∈ x) ∧
          ∀ k ∈ ZFSet.omega, k ⊆ ρ 0 → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
      rw [hMinEq]
      constructor
      · rintro (⟨hP2, hlt2⟩ | ⟨hno, _⟩)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hP2.1)
            (isOrdinal_omega.mem hx₀P.1) with hlt | heq | hgt
          · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨ρ 2, hP2, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
          · exact heq
          · exact (hlt2 x₀ hgt hx₀P).elim
        · exact (hno x₀ hx₀P.1 hx₀P).elim
      · rintro rfl
        exact Or.inl ⟨hx₀P, fun z hz hPz =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u}))
            S ⟨z, hPz, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hz)⟩
    · constructor
      · rintro (⟨hP2, _⟩ | ⟨_, h0⟩)
        · exact (h ⟨ρ 2, hP2⟩).elim
        · exact h0
      · intro h0; exact Or.inr ⟨fun z _ hPz => h ⟨z, hPz⟩, h0⟩
  have hStepMem : ∀ n ∈ M, ∀ r ∈ M, pickStep n r ∈ M := fun n _ r _ => by
    dsimp only [pickStep]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
          ∀ k ∈ ZFSet.omega, k ⊆ n → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
      exact hMinEq ▸ TransitiveModel.trans hW hx₀P.1
    · exact TransitiveModel.empty_mem M
  let seq := wfRecGraph pickStep ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hStepMem hStepDef hW
  have hSeqFn : IsFunction seq := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl
  have hSeqDom : dom seq = ZFSet.omega := by
    ext n; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      obtain ⟨n', hn', hp⟩ := mem_wfRecGraph.mp hy
      exact (ZFSet.pair_inj.mp hp).1 ▸ hn'
    · intro hn; exact ⟨wfRec pickStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩
  have hSeqApp : ∀ n : ℕ, apply seq (zfNat.{u} n) = wfRec pickStep (zfNat.{u} n) := fun n =>
    apply_eq_of_mem hSeqFn (mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩)
  refine ⟨seq, hSeqM, hSeqFn, hSeqDom, fun n => ?_⟩
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have hB : ∃ B ∈ ZFSet.omega, ∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ B := by
      cases n with
      | zero =>
        refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
        obtain ⟨k, hky⟩ := mem_ran.mp hy; obtain ⟨_, hk, _⟩ := mem_wfRecGraph.mp hky
        exact (ZFSet.notMem_empty _ hk).elim
      | succ m =>
        have hm := ih m (Nat.lt_succ_self m)
        refine ⟨insert (apply seq (zfNat m)) (apply seq (zfNat m)), ZFSet.omega_succ hm.1,
          fun y hy => ?_⟩
        obtain ⟨k, hky⟩ := mem_ran.mp hy; obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hky
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hk')
        rw [← hSeqApp j]
        rcases Nat.lt_succ_iff_lt_or_eq.mp (zfNat_mem_iff.mp hk') with hlt | rfl
        · exact ZFSet.mem_insert_of_mem _ (hm.2.1 j hlt)
        · exact ZFSet.mem_insert _ _
    obtain ⟨B, hBW, hBgt⟩ := hB
    have hn1M : zfNat.{u} (n + 1) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (n + 1))
    let en := restrict e (zfNat.{u} (n + 1))
    have henM : en ∈ M := restrict_mem heM hn1M
    have henFunc : ZFSet.IsFunc (zfNat.{u} (n + 1)) ℱ en := by
      refine ⟨fun pr hpr => ?_, fun i hi => ?_⟩
      · obtain ⟨hpre, i, hi, X, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (heFunc.1 hpre)).2⟩
      · obtain ⟨X, hiX, hu⟩ := heFunc.2 i
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hi)
        exact ⟨X, mem_restrict.mpr ⟨hiX, i, hi, X, rfl⟩,
          fun X' hX' => hu X' (mem_restrict.mp hX').1⟩
    let Fn := ran en
    have hFnM : Fn ∈ M := ran_mem henM
    have hFnSub : Fn ⊆ ℱ := fun X hX =>
      let ⟨i, hiX⟩ := mem_ran.mp hX; (ZFSet.pair_mem_prod.mp (henFunc.1 hiX)).2
    have hFnNe : Fn ≠ ∅ := fun h0 => by
      obtain ⟨X, h0X, _⟩ := henFunc.2 (zfNat 0) (zfNat_mem_iff.mpr (by omega))
      exact ZFSet.notMem_empty X (h0 ▸ mem_ran.mpr ⟨zfNat 0, h0X⟩)
    have hFnFin : IsFiniteIn M Fn := isFiniteIn_ran_of_finSeq henM henFunc
    obtain ⟨x₁, hx₁W, hx₁B, hx₁Fn⟩ := hSFIP.2.2 Fn hFnM hFnSub hFnNe hFnFin B hBW
    have hex : ∃ x, x ∈ ZFSet.omega ∧
        (∀ y ∈ ran (wfRecGraph pickStep (zfNat n)), y ∈ x) ∧
        ∀ k ∈ ZFSet.omega, k ⊆ zfNat n → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X := by
      refine ⟨x₁, hx₁W,
        fun y hy => (isOrdinal_omega.mem hx₁W).isTransitive _ hx₁B (hBgt y hy),
        fun k hkW hkn X _ hkX => ?_⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkW
      have hjn : j ≤ n := by
        by_contra hgt
        exact ZFSet.mem_irrefl _ (hkn (zfNat_mem_iff.mpr (by omega : n < j)))
      have hXFn : X ∈ Fn := mem_ran.mpr ⟨zfNat j, mem_restrict.mpr
        ⟨hkX, zfNat j, zfNat_mem_iff.mpr (by omega), X, rfl⟩⟩
      exact hx₁Fn X hXFn
    rw [hSeqApp n, wfRec_eq]; dsimp only [pickStep]; split_ifs with hcond
    swap; · exact (hcond hex).elim
    let S : Set Ordinal.{u} :=
      { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (wfRecGraph pickStep (zfNat n)), y ∈ x) ∧
        ∀ k ∈ ZFSet.omega, k ⊆ zfNat n → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X) ∧
        γ = x.rank }
    have hSne : S.Nonempty := let ⟨x, hx⟩ := hcond; ⟨x.rank, x, hx, rfl⟩
    obtain ⟨x₀, hx₀P, hx₀r⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMinEq :
        (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
      rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
    rw [hMinEq]
    refine ⟨hx₀P.1, fun k hkn => hSeqApp k ▸ hx₀P.2.1 _ (mem_ran.mpr ⟨zfNat k,
        mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_iff.mpr hkn, rfl⟩⟩),
      fun k hkn => hx₀P.2.2 (zfNat k) (zfNat_mem_omega k) (fun z hz => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hz)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hkn))
        (apply e (zfNat k)) (apply_mem_codomain heFunc (zfNat_mem_omega k))
        (pair_apply_mem (isFunction_of_isFunc heFunc)
          ((dom_eq_of_isFunc heFunc).symm ▸ zfNat_mem_omega k))⟩

/-- `CH` implies `𝔭 = 𝔠` (every family of size `< 𝔠 = ℵ₁` is countable, and any countable
SFIP family has an infinite pseudo-intersection by diagonalization). -/
theorem chIn_implies_pseudoIntersectionNumberEqContinuumIn (hCH : CHIn M) :
    PseudoIntersectionNumberEqContinuumIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  intro κ hκM hκOrd hκLt ℱ hℱM hℱκ hSFIP
  have hκ1 : κ ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_aleph1In (M := M)) with
      hlt | rfl | hgt
    · exact hlt
    · exact (hκLt hCH).elim
    · exact (hκLt (hasInjectionIn_trans hPW aleph1In_mem hκM hCH
        (hasInjectionIn_of_subset aleph1In_mem (hκOrd.isTransitive _ hgt)))).elim
  have hℱCnt : IsCountableIn M ℱ :=
    isCountableIn_of_hasInjectionIn hℱM hκM hℱκ (isCountableIn_of_mem_aleph1In hκ1)
  obtain ⟨X₀, hX₀ℱ⟩ : ∃ X₀, X₀ ∈ ℱ := by
    by_contra hNo; push Not at hNo
    exact hSFIP.2.1 (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨e, heFuns, heRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hℱM hℱM (fun _ h => h) hℱCnt hX₀ℱ
  obtain ⟨heM, heFunc⟩ := (TransitiveModel.mem_funsIn hW hℱM).mp heFuns
  obtain ⟨seq, hSeqM, hSeqFn, hSeqDom, hSeqProps⟩ :=
    diag_sfip_seq hℱM hSFIP heM heFunc
  have hRanSub : ran seq ⊆ ZFSet.omega := fun x hx => by
    obtain ⟨w, hwx⟩ := mem_ran.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hSeqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
    rw [← apply_eq_of_mem hSeqFn hwx]; exact (hSeqProps n).1
  have hGe : ∀ n : ℕ, zfNat.{u} n ⊆ apply seq (zfNat.{u} n) := by
    intro n; induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      have hlt := (hSeqProps (n + 1)).2.1 n (Nat.lt_succ_self n)
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · have hord := isOrdinal_omega.mem (hSeqProps (n + 1)).1
        have hordn := isOrdinal_omega.mem (hSeqProps n).1
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega n)) hordn
          with h1 | heq | h2
        · exact hord.isTransitive _ hlt h1
        · rwa [heq]
        · exact (ZFSet.mem_irrefl _ (ih h2)).elim
      · exact (isOrdinal_omega.mem (hSeqProps (n + 1)).1).isTransitive _ hlt (ih hzn)
  refine ⟨ran seq, (TransitiveModel.mem_powersetIn hW).mpr ⟨ran_mem hSeqM, hRanSub⟩,
    ⟨hRanSub, fun N hNW => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
      exact ⟨apply seq (zfNat (k + 1)),
        mem_ran.mpr ⟨zfNat (k + 1),
          pair_apply_mem hSeqFn (hSeqDom ▸ zfNat_mem_omega (k + 1))⟩,
        hGe (k + 1) (ZFSet.mem_insert _ _)⟩⟩,
    fun X hXℱ => ?_⟩
  obtain ⟨mW, hmX⟩ := mem_ran.mp (heRan.symm ▸ hXℱ)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heFunc.1 hmX)).1
  have hXEq : apply e (zfNat m) = X := apply_eq_of_mem (isFunction_of_isFunc heFunc) hmX
  refine ⟨apply seq (zfNat m), (hSeqProps m).1, fun x hx hgt => ?_⟩
  obtain ⟨w, hwx⟩ := mem_ran.mp hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hSeqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
  have hxeq : x = apply seq (zfNat n) := (apply_eq_of_mem hSeqFn hwx).symm
  rw [hxeq] at hgt ⊢
  have hmn : m < n := by
    by_contra hle
    rcases Nat.lt_or_eq_of_le (Nat.not_lt.mp hle) with hlt | rfl
    · exact ZFSet.mem_asymm hgt ((hSeqProps m).2.1 n hlt)
    · exact ZFSet.mem_irrefl _ hgt
  exact hXEq ▸ (hSeqProps n).2.2 m (Nat.le_of_lt hmn)

/-- Internal Rasiowa–Sikorski lemma inside `M`: for any forcing poset `poset` and any countable
family `𝒟 ∈ M` of dense sets, there exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
theorem exists_filter_of_isCountableIn (poset : ForcingPoset M) {𝒟 : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Cnt : IsCountableIn M 𝒟) (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
      (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  by_cases h𝒟Empty : 𝒟 = ∅
  · let H0 := ZFSet.sep (fun q => poset.Le poset.one q) poset.P
    have hH0M : H0 ∈ M := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M) [poset.one, poset.le]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact poset.one_mem
          · exact poset.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
    exact ⟨H0, hH0M, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
      fun p hp q hq hle => ZFSet.mem_sep.mpr ⟨hq, poset.le_trans (ZFSet.mem_sep.mp hp).2 hle⟩,
      fun p hp q hq => ⟨poset.one,
        ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp).2, (ZFSet.mem_sep.mp hq).2⟩,
      fun D hD => (ZFSet.notMem_empty D (h𝒟Empty ▸ hD)).elim⟩
  obtain ⟨D₀, hD₀⟩ : ∃ D₀, D₀ ∈ 𝒟 := by
    by_contra hNo; push Not at hNo
    exact h𝒟Empty (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨e, heFuns, heRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn h𝒟M h𝒟M (fun _ h => h) h𝒟Cnt hD₀
  obtain ⟨heM, heFunc⟩ := (TransitiveModel.mem_funsIn hW h𝒟M).mp heFuns
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n prev y =>
    poset.Le y prev ∧ ∃ D ∈ 𝒟, ZFSet.pair n D ∈ e ∧ y ∈ D
  have hStepDef : Definable3 M Step :=
    ((poset.delta0_le 2 1).and (Delta0Pred.bex_const hTrans h𝒟M
      ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and (Delta0Pred.mem hNe 3 0)))).toDefinable
  obtain ⟨f, hfFuns, hf0, hfStep⟩ := exists_omega_chain_of_step poset.P_mem poset.one_mem_P hStepDef
    (fun n hnW prev hprevP => by
      have hnD := pair_apply_mem (isFunction_of_isFunc heFunc)
        ((dom_eq_of_isFunc heFunc).symm ▸ hnW)
      have hD𝒟 : apply e n ∈ 𝒟 := apply_mem_codomain heFunc hnW
      obtain ⟨y, hyD, hyLe⟩ := h𝒟Dense _ hD𝒟 prev hprevP
      exact ⟨y, hyLe.mem_left, hyLe, apply e n, hD𝒟, hnD, hyD⟩)
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW poset.P_mem).mp hfFuns
  have hfMono : ∀ m n : ℕ, n ≤ m → poset.Le (apply f (zfNat.{u} m)) (apply f (zfNat.{u} n)) := by
    intro m; induction m with
    | zero =>
      intro n hn; have h0 : n = 0 := by omega
      subst h0; exact poset.le_refl _ (apply_mem_codomain hfFunc (zfNat_mem_omega 0))
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact poset.le_refl _ (apply_mem_codomain hfFunc (zfNat_mem_omega (m + 1)))
      · exact poset.le_trans (hfStep m).1 (ih n (Nat.lt_succ_iff.mp hlt))
  let H := ZFSet.sep (fun q => ∃ p ∈ ran f, poset.Le p q) poset.P
  have hHM : H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ran (ρ 1), ZFSet.pair p (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex_ran 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [f, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hfM
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  refine ⟨H, hHM, ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.one,
      mem_ran.mpr ⟨∅, hf0 ▸ pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ ZFSet.omega_zero)⟩, poset.le_refl _ poset.one_mem_P⟩,
    fun p hp q hq hle => let ⟨_, p', hp', hp'p⟩ := ZFSet.mem_sep.mp hp
      ZFSet.mem_sep.mpr ⟨hq, p', hp', poset.le_trans hp'p hle⟩,
    fun p hp q hq => ?_, fun D hD𝒟 => ?_⟩
  · obtain ⟨_, p₁, hp₁Ran, hp₁p⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨_, p₂, hp₂Ran, hp₂q⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨n₁W, hn₁⟩ := mem_ran.mp hp₁Ran
    obtain ⟨n₂W, hn₂⟩ := mem_ran.mp hp₂Ran
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfFunc.1 hn₁)).1
    obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfFunc.1 hn₂)).1
    have hp₁Eq : p₁ = apply f (zfNat n₁) := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hn₁).symm
    have hp₂Eq : p₂ = apply f (zfNat n₂) := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hn₂).symm
    let m := max n₁ n₂
    have hmP := apply_mem_codomain hfFunc (zfNat_mem_omega m)
    have hmRan : apply f (zfNat m) ∈ ran f := mem_ran.mpr ⟨zfNat m,
      pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ zfNat_mem_omega m)⟩
    exact ⟨apply f (zfNat m),
      ZFSet.mem_sep.mpr ⟨hmP, apply f (zfNat m), hmRan, poset.le_refl _ hmP⟩,
      poset.le_trans (hfMono m n₁ (le_max_left _ _)) (hp₁Eq ▸ hp₁p),
      poset.le_trans (hfMono m n₂ (le_max_right _ _)) (hp₂Eq ▸ hp₂q)⟩
  · obtain ⟨nW, hnD⟩ := mem_ran.mp (heRan.symm ▸ hD𝒟)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heFunc.1 hnD)).1
    obtain ⟨_, D', _, hnD', hfn1D'⟩ := hfStep n
    have hDEq : D' = D := (isFunction_of_isFunc heFunc).2 (zfNat n) D' D hnD' hnD
    have hpP := apply_mem_codomain hfFunc (zfNat_mem_omega (n + 1))
    have hpRan : apply f (zfNat (n + 1)) ∈ ran f := mem_ran.mpr ⟨zfNat (n + 1),
      pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ zfNat_mem_omega (n + 1))⟩
    exact ⟨apply f (zfNat (n + 1)),
      ZFSet.mem_sep.mpr ⟨hpP, apply f (zfNat (n + 1)), hpRan, poset.le_refl _ hpP⟩,
      hDEq ▸ hfn1D'⟩

/-- `CH` implies `MA(σ-centred)`: a family of fewer than `𝔠 = ℵ₁` dense sets is countable, and in
every poset some filter meets all members of a countable family of dense sets. -/
theorem chIn_implies_martinAxiomSigmaCentredIn (hCH : CHIn M) : MartinAxiomSigmaCentredIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  intro poset _ 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  have h𝒟Cnt : IsCountableIn M 𝒟 := by
    by_contra hUnc
    have h1Inj : HasInjectionIn M (aleph1In M) 𝒟 :=
      hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟M hW hUnc
    exact h𝒟Lt (hasInjectionIn_trans hPW aleph1In_mem h𝒟M hCH h1Inj)
  exact exists_filter_of_isCountableIn poset h𝒟M h𝒟Cnt h𝒟Dense

/-- `CH` implies `¬ MA(ℵ₁)`. -/
theorem chIn_implies_not_martinAxiomAleph1In (hCH : CHIn M) : ¬ MartinAxiomAleph1In M :=
  fun hMA => martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
    (chIn_implies_towerNumberEqAleph1In hCH)

theorem tower_fin_almostBound {κ T : ZFSet.{u}} (hT : IsTowerIn M κ T)
    (m : ℕ) (S g : ZFSet.{u}) (hSM : S ∈ M) (hSSub : S ⊆ ran T) (hSNe : S ≠ ∅)
    (hgM : g ∈ M) (hgBij : IsBijection (zfNat.{u} m) S g) :
    ∃ α ∈ κ, ∃ N₀ ∈ ZFSet.omega, ∀ x ∈ apply T α, N₀ ∈ x → ∀ X ∈ S, x ∈ X := by
  induction m generalizing S g with
  | zero =>
    exfalso; apply hSNe; ext X; simp only [ZFSet.notMem_empty, iff_false]
    intro hX; obtain ⟨i, hi, _⟩ := hgBij.2.2 X hX; exact ZFSet.notMem_empty _ hi
  | succ k ih =>
    obtain ⟨X₀, hX₀S, hS'M, hg'M, hg'Bij⟩ := isBijection_sdiff_singleton hSM hgM hgBij
    obtain ⟨α₀, hα₀X₀⟩ := mem_ran.mp (hSSub hX₀S)
    have hα₀κ : α₀ ∈ κ := (ZFSet.pair_mem_prod.mp (hT.2.1.1 hα₀X₀)).1
    have hX₀Eq : apply T α₀ = X₀ := apply_eq_of_mem (isFunction_of_isFunc hT.2.1) hα₀X₀
    by_cases hS'0 : S \ {X₀} = ∅
    · refine ⟨α₀, hα₀κ, ∅, ZFSet.omega_zero, fun x hx _ X hXS => ?_⟩
      have hXEq : X = X₀ := by
        by_contra hne
        exact ZFSet.notMem_empty X
          (hS'0 ▸ ZFSet.mem_sdiff.mpr ⟨hXS, fun h => hne (ZFSet.mem_singleton.mp h)⟩)
      rw [hXEq, ← hX₀Eq]; exact hx
    · obtain ⟨α₁, hα₁κ, N₁, hN₁W, hN₁⟩ :=
        ih (S \ {X₀}) (restrict g (zfNat k)) hS'M (fun X hX => hSSub (ZFSet.mem_sdiff.mp hX).1)
          hS'0 hg'M hg'Bij
      obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hN₁W
      rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem hα₀κ) (hT.1.mem hα₁κ) with
        hlt | rfl | hgt
      · obtain ⟨N₂, hN₂W, hAS⟩ := (hT.2.2.2.1 α₀ hα₀κ α₁ hα₁κ hlt).1
        obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hN₂W
        refine ⟨α₁, hα₁κ, zfNat (max k₁ k₂), zfNat_mem_omega _, fun x hx hMax X hXS => ?_⟩
        obtain ⟨kx, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₁ hα₁κ).1 hx)
        have hkx : max k₁ k₂ < kx := zfNat_mem_iff.mp hMax
        by_cases hXEq : X = X₀
        · rw [hXEq, ← hX₀Eq]; exact hAS (zfNat kx) hx (zfNat_mem_iff.mpr (by omega))
        · exact hN₁ (zfNat kx) hx (zfNat_mem_iff.mpr (by omega)) X
            (ZFSet.mem_sdiff.mpr ⟨hXS, fun h => hXEq (ZFSet.mem_singleton.mp h)⟩)
      · refine ⟨α₀, hα₀κ, zfNat k₁, zfNat_mem_omega k₁, fun x hx hgt X hXS => ?_⟩
        by_cases hXEq : X = X₀
        · rw [hXEq, ← hX₀Eq]; exact hx
        · exact hN₁ x hx hgt X
            (ZFSet.mem_sdiff.mpr ⟨hXS, fun h => hXEq (ZFSet.mem_singleton.mp h)⟩)
      · obtain ⟨N₂, hN₂W, hAS⟩ := (hT.2.2.2.1 α₁ hα₁κ α₀ hα₀κ hgt).1
        obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hN₂W
        refine ⟨α₀, hα₀κ, zfNat (max k₁ k₂), zfNat_mem_omega _, fun x hx hMax X hXS => ?_⟩
        obtain ⟨kx, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀κ).1 hx)
        have hkx : max k₁ k₂ < kx := zfNat_mem_iff.mp hMax
        by_cases hXEq : X = X₀
        · rw [hXEq, ← hX₀Eq]; exact hx
        · exact hN₁ (zfNat kx) (hAS (zfNat kx) hx (zfNat_mem_iff.mpr (by omega)))
            (zfNat_mem_iff.mpr (by omega)) X
            (ZFSet.mem_sdiff.mpr ⟨hXS, fun h => hXEq (ZFSet.mem_singleton.mp h)⟩)

/-- `𝔭 = 𝔠` implies `𝔱 = 𝔠`: any tower has the strong finite intersection property, so if its
length were `< 𝔠` it would admit an infinite pseudo-intersection, contradicting maximality. -/
theorem pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
    (hP : PseudoIntersectionNumberEqContinuumIn M) : TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  by_contra hκLt
  have hℱM : ran T ∈ M := ran_mem hTM
  have hℱSub : ran T ⊆ TransitiveModel.powersetIn M ZFSet.omega := fun X hX =>
    let ⟨α, hαX⟩ := mem_ran.mp hX; (ZFSet.pair_mem_prod.mp (hT.2.1.1 hαX)).2
  have hκNe : κ ≠ ∅ := by
    intro h0
    have hCnt : IsCountableIn M κ := by rw [h0]; exact isCountableIn_empty
    exact not_isCountableIn_of_isTowerIn hκM hTM hT hCnt
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hκOrd with h | h | h
    · exact h
    · exact (hκNe h.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  have h0Dom : (∅ : ZFSet.{u}) ∈ dom T := by rw [dom_eq_of_isFunc hT.2.1]; exact h0κ
  have hℱNe : ran T ≠ ∅ := by
    intro h0
    have hMem : apply T ∅ ∈ ran T :=
      mem_ran.mpr ⟨∅, pair_apply_mem (isFunction_of_isFunc hT.2.1) h0Dom⟩
    rw [h0] at hMem
    exact ZFSet.notMem_empty _ hMem
  have hℱInjκ : HasInjectionIn M (ran T) κ := by
    refine hasInjectionIn_of_hasSurjectionIn hℱM hκM ⟨T, hTM, ⟨fun p hp => ?_, hT.2.1.2⟩,
      fun X hX => let ⟨α, hαX⟩ := mem_ran.mp hX
        ⟨α, (ZFSet.pair_mem_prod.mp (hT.2.1.1 hαX)).1, hαX⟩⟩
    obtain ⟨α, hα, X, _, rfl⟩ := ZFSet.mem_prod.mp (hT.2.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hp⟩⟩
  have hSFIP : HasSFIPIn M (ran T) := by
    refine ⟨hℱSub, hℱNe, fun F hFM hFSub hFNe ⟨n, f, hfM, hfBij⟩ N hNW => ?_⟩
    obtain ⟨α, hακ, N₀, hN₀W, hN₀⟩ := tower_fin_almostBound hT n F f hFM hFSub hFNe hfM hfBij
    obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hN₀W
    obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW
    obtain ⟨x, hxT, hxGt⟩ := (hT.2.2.1 α hακ).2 (zfNat (max k₀ kN)) (zfNat_mem_omega _)
    obtain ⟨kx, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α hακ).1 hxT)
    have hkx : max k₀ kN < kx := zfNat_mem_iff.mp hxGt
    exact ⟨zfNat kx, zfNat_mem_omega kx, zfNat_mem_iff.mpr (by omega),
      hN₀ (zfNat kx) hxT (zfNat_mem_iff.mpr (by omega))⟩
  obtain ⟨P, hPP, hPInf, hPAS⟩ := hP κ hκM hκOrd hκLt (ran T) hℱM hℱInjκ hSFIP
  obtain ⟨α, hακ, hNotAS⟩ := hT.2.2.2.2 P hPP hPInf
  have hαDom : α ∈ dom T := by rw [dom_eq_of_isFunc hT.2.1]; exact hακ
  exact hNotAS (hPAS (apply T α) (mem_ran.mpr ⟨α,
    pair_apply_mem (isFunction_of_isFunc hT.2.1) hαDom⟩))

end

end TopologyByExample.Forcing
