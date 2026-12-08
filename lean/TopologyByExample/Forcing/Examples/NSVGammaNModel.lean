/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AxiomConsistency

/-!
# Model 6: Nyikos–Soukup–Veličković `MA(ℵ₁)` + Hereditarily Normal `γN`-Tower

This file formalizes the combinatorial NSV tower property `ExistsNSVTowerIn`, its closed
first-order sentence `existsNSVTowerSentence`, the general ccc club-containment lemma
`ccc_club_contains_ground_club`, and **Model 6** (Nyikos–Soukup–Veličković 1995, Theorem 0.6):
a countable transitive model of `ZFC + MA(ℵ₁) + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠 + ExistsNSVTowerIn` (and
hence `¬ CH`, `¬ (𝔟 = ℵ₁)`, `¬ (𝔱 = ℵ₁)`, `𝔱 = 𝔠`, `¬ ∃` binary Souslin tree, `¬ ♣*`),
constructed by a 3-step ccc forcing over `L`:

1. **Step 1 (`Add(ω, 1)`):** Add a single Cohen real `c` over `M_L ⊨ GCH` and intersect a
   ground-model increasing `ω₁`-tower `B` with `c` to obtain `A(α) = B(α) ∩ c` in `M₁ = M_L[c]`.
2. **Step 2 (`nsvProdPoset` — NSV Lemma 2.2):** Prove in `M₁` that the finite-support product `ℚ`
   of `ω`-many copies of `nsvPoset M₁ A C₀` across all ground-model clubs `C₀ ∈ M_L` has the ccc
   (via `Δ`-system + low-part / initial-segment stabilization + finite Cohen extension), and force
   with `ℚ` to obtain `M₂ = M₁[H]` where `2^{ℵ₁} = ℵ₂` still holds and every `nsvPoset M₂ A C₀`
   (`C₀ ∈ M_L` club) is `σ`-centred.
3. **Step 3 (Solovay–Tennenbaum length-`ω₂` finite-support ccc iteration over `M₂`):** Run
   `fsIterPoset` over `M₂` (using bookkeeping from `2^{ℵ₁} = ℵ₂`) to obtain `M₆ ⊨ MA(ℵ₁) + 𝔠 = ℵ₂`.
   Every club `C ∈ M₆` contains a ground-model club `C₀ ∈ M_L` by `ccc_club_contains_ground_club`,
   so `nsvPoset M₆ A C` embeds into `nsvPoset M₆ A C₀`, which remains `σ`-centred (hence ccc) in
   `M₆`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Section 1: Finite Subsets, Countability Helpers, and `2^{ℵ₁} = ℵ₂` Bookkeeping -/

section HelpersAndBookkeeping

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of finite subsets of `A` inside `M`. -/
def nsvFinSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => IsFiniteIn M s) (TransitiveModel.powersetIn M A)

theorem mem_nsvFinSubsetsIn {A s : ZFSet.{u}} (hA : A ∈ M) :
    s ∈ nsvFinSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold nsvFinSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hA]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem nsvFinSubsetsIn_mem {A : ZFSet.{u}} (hA : A ∈ M) : nsvFinSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hA)

/-- Every `zfNat k` is finite in `M`. -/
theorem isFiniteIn_zfNat (k : ℕ) : IsFiniteIn M (zfNat.{u} k) :=
  ⟨k, idFunc (zfNat k), idFunc_mem (TransitiveModel.trans TransitiveModel.omega_mem
    (zfNat_mem_omega k)), isBijection_idFunc (zfNat k)⟩

/-- If `F ∈ M` injects into `zfNat k` in `M`, then `F` is finite in `M`. -/
theorem isFiniteIn_of_hasInjectionIn_zfNat {F : ZFSet.{u}} {k : ℕ} (hFM : F ∈ M)
    (hInj : HasInjectionIn M F (zfNat.{u} k)) : IsFiniteIn M F := by
  obtain ⟨e, heM, heInj⟩ := hInj
  have hRanM : ran e ∈ M := ran_mem heM
  have hkM : zfNat.{u} k ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
  have hRanSub : ran e ⊆ zfNat.{u} k := fun y hy => by
    obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
  obtain ⟨m, g, hgM, hgBij⟩ := isFiniteIn_of_subset hRanM hkM hRanSub (isFiniteIn_zfNat k)
  have heBij : HasBijectionIn M F (ran e) :=
    ⟨e, heM, ⟨⟨fun p hp => by
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩, heInj.1.2⟩,
      fun x₁ hx₁ x₂ hx₂ y _ h1 h2 =>
        heInj.2 x₁ hx₁ x₂ hx₂ y (hRanSub (mem_ran.mpr ⟨x₁, h1⟩)) h1 h2⟩,
     ⟨fun p hp => by
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩, heInj.1.2⟩,
     fun y hy => let ⟨x, hxy⟩ := mem_ran.mp hy
       ⟨x, (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).1, hxy⟩⟩
  have hmM : zfNat.{u} m ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega m)
  exact ⟨m, hasBijectionIn_trans hmM hRanM hFM ⟨g, hgM, hgBij⟩
    (hasBijectionIn_symm hFM hRanM heBij)⟩

/-- `IsFiniteIn M F` iff `F` injects into some `n ∈ ω` inside `M`. -/
theorem isFiniteIn_iff_exists_hasInjectionIn_omega {F : ZFSet.{u}} (hFM : F ∈ M) :
    IsFiniteIn M F ↔ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn M F n := by
  constructor
  · rintro ⟨k, hBij⟩
    have hkM : zfNat.{u} k ∈ M :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
    obtain ⟨f, hfM, hfInj, _⟩ := hasBijectionIn_symm hkM hFM hBij
    exact ⟨zfNat k, zfNat_mem_omega k, f, hfM, hfInj⟩
  · rintro ⟨n, hnW, hInj⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    exact isFiniteIn_of_hasInjectionIn_zfNat hFM hInj

/-- `finSeqs A` surjects onto `nsvFinSubsetsIn M A` inside `M` via `s ↦ ran s`. -/
theorem hasSurjectionIn_finSeqs_nsvFinSubsetsIn {A : ZFSet.{u}} (hA : A ∈ M) :
    HasSurjectionIn M (finSeqs A) (nsvFinSubsetsIn M A) := by
  have hFM := finSeqs_mem_of_mem (M := M) hA
  have hSM := nsvFinSubsetsIn_mem (M := M) hA
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ finSeqs A, ∃ F ∈ nsvFinSubsetsIn M A,
      pr = ZFSet.pair s F ∧ (∀ z ∈ F, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ F))
    (ZFSet.prod (finSeqs A) (nsvFinSubsetsIn M A))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧
          (∀ z ∈ F, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ F)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
         (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs A, nsvFinSubsetsIn M A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFM hSM)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun F hF => ?_⟩
  · obtain ⟨n, hnW, hsFunc⟩ := mem_finSeqs.mp hs
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    have hsM : s ∈ M := TransitiveModel.trans hFM hs
    have hRanM : ran s ∈ M := ran_mem hsM
    have hRanSub : ran s ⊆ A := fun z hz => by
      obtain ⟨i, hiz⟩ := mem_ran.mp hz
      exact (ZFSet.pair_mem_prod.mp (hsFunc.1 hiz)).2
    have hRanSurj : HasSurjectionIn M (zfNat.{u} k) (ran s) :=
      ⟨s, hsM, ⟨fun p hp => by
        obtain ⟨i, hi, z, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hp⟩⟩, hsFunc.2⟩,
       fun z hz => let ⟨i, hiz⟩ := mem_ran.mp hz
        ⟨i, (ZFSet.pair_mem_prod.mp (hsFunc.1 hiz)).1, hiz⟩⟩
    have hRanFin : IsFiniteIn M (ran s) :=
      isFiniteIn_of_hasInjectionIn_zfNat hRanM
        (hasInjectionIn_of_hasSurjectionIn hRanM
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)) hRanSurj)
    have hRanIn : ran s ∈ nsvFinSubsetsIn M A :=
      (mem_nsvFinSubsetsIn hA).mpr ⟨hRanM, hRanSub, hRanFin⟩
    refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hRanIn⟩, s, hs, ran s, hRanIn,
      rfl, fun _ h => h, fun _ h => h⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.ext fun z => ⟨h1 z, h2 z⟩
  · obtain ⟨_, hFSub, k, f, hfM, hfBij⟩ := (mem_nsvFinSubsetsIn hA).mp hF
    have hfIn : f ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k,
      fun p hp => by
        obtain ⟨i, hi, z, hzF, rfl⟩ := ZFSet.mem_prod.mp (hfBij.1.1.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hFSub hzF⟩, hfBij.1.1.2⟩
    have hRanEq : ran f = F := by
      ext z; rw [mem_ran]
      exact ⟨fun ⟨i, hiz⟩ => (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hiz)).2,
        fun hzF => let ⟨i, _, hiz⟩ := hfBij.2.2 z hzF; ⟨i, hiz⟩⟩
    exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hF⟩,
      f, hfIn, F, hF, rfl, fun z hz => hRanEq.symm ▸ hz, fun z hz => hRanEq ▸ hz⟩⟩

/-- If `A ∈ M` injects into an infinite cardinal `κ ∈ M`, then `nsvFinSubsetsIn M A ↪ κ`. -/
theorem hasInjectionIn_nsvFinSubsetsIn {A κ : ZFSet.{u}} (hA : A ∈ M) (hκ : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) (hInj : HasInjectionIn M A κ) :
    HasInjectionIn M (nsvFinSubsetsIn M A) κ :=
  hasInjectionIn_trans (nsvFinSubsetsIn_mem hA) (finSeqs_mem_of_mem hA) hκ
    (hasInjectionIn_of_hasSurjectionIn (nsvFinSubsetsIn_mem hA) (finSeqs_mem_of_mem hA)
      (hasSurjectionIn_finSeqs_nsvFinSubsetsIn hA))
    (hasInjectionIn_trans (finSeqs_mem_of_mem hA) (finSeqs_mem_of_mem hκ) hκ
      (hasInjectionIn_finSeqs_map hA hκ hInj)
      (hasInjectionIn_finSeqs_card hκ hκCard hWκ (finSeqs_mem_of_mem hκ)))

/-- If `A ∈ M` is countable in `M`, then `nsvFinSubsetsIn M A` is countable in `M`. -/
theorem isCountableIn_nsvFinSubsetsIn {A : ZFSet.{u}} (hA : A ∈ M) (hACnt : IsCountableIn M A) :
    IsCountableIn M (nsvFinSubsetsIn M A) :=
  hasInjectionIn_nsvFinSubsetsIn hA TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h => h) hACnt

/-- The product of two countable sets in `M` is countable in `M`. -/
theorem isCountableIn_prod {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (haC : IsCountableIn M a) (hbC : IsCountableIn M b) :
    IsCountableIn M (ZFSet.prod a b) :=
  hasInjectionIn_trans (TransitiveModel.prod_mem ha hb)
    (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)
    TransitiveModel.omega_mem
    (hasInjectionIn_prod_map ha hb TransitiveModel.omega_mem TransitiveModel.omega_mem haC hbC)
    hasInjectionIn_omega_prod_omega

/-- If `R ∈ M` is finite and `C ∈ M` is countable, then `funsIn M R C` is countable in `M`. -/
theorem isCountableIn_funsIn_of_isFiniteIn {R C : ZFSet.{u}} (hRM : R ∈ M) (hCM : C ∈ M)
    (hRFin : IsFiniteIn M R) (hCCnt : IsCountableIn M C) :
    IsCountableIn M (TransitiveModel.funsIn M R C) := by
  obtain ⟨k, e, heM, heBij⟩ := hRFin
  have hkM : zfNat.{u} k ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
  have hFRC := TransitiveModel.funsIn_mem hRM hCM
  have hFkC := TransitiveModel.funsIn_mem hkM hCM
  -- Map `f ∈ funsIn M R C` to `compFunc (zfNat k) R C e f ∈ finSeqs C`.
  let Φ := ZFSet.sep (fun pr => ∃ f ∈ TransitiveModel.funsIn M R C,
      ∃ s ∈ finSeqs C, pr = ZFSet.pair f s ∧
        (∀ p ∈ s, ∃ i ∈ zfNat.{u} k, ∃ y ∈ C, p = ZFSet.pair i y ∧
          ∃ x ∈ R, ZFSet.pair i x ∈ e ∧ ZFSet.pair x y ∈ f) ∧
        (∀ i ∈ zfNat.{u} k, ∀ x ∈ R, ZFSet.pair i x ∈ e →
          ∀ y ∈ C, ZFSet.pair x y ∈ f → ZFSet.pair i y ∈ s))
    (ZFSet.prod (TransitiveModel.funsIn M R C) (finSeqs C))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=FRC, 2=finSeqs C, 3=k, 4=C, 5=R, 6=e`
        ∃ f ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair f s ∧
          (∀ p ∈ s, ∃ i ∈ ρ 3, ∃ y ∈ ρ 4, p = ZFSet.pair i y ∧
            ∃ x ∈ ρ 5, ZFSet.pair i x ∈ ρ 6 ∧ ZFSet.pair x y ∈ f) ∧
          (∀ i ∈ ρ 3, ∀ x ∈ ρ 5, ZFSet.pair i x ∈ ρ 6 →
            ∀ y ∈ ρ 4, ZFSet.pair x y ∈ f → ZFSet.pair i y ∈ s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 10 ((PureDelta0.pair_mem 2 0 12).and
            (PureDelta0.pair_mem 0 1 5))))))).and
         (PureDelta0.ball 5 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 10).imp
          (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 4).imp
            (PureDelta0.pair_mem 2 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M R C, finSeqs C, zfNat k, C, R, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hFRC
        · exact finSeqs_mem_of_mem hCM
        · exact hkM
        · exact hCM
        · exact hRM
        · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFRC (finSeqs_mem_of_mem hCM))
  have hToFin : HasInjectionIn M (TransitiveModel.funsIn M R C) (finSeqs C) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ s _ h1 h2 => ?_⟩
    · obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hRM hCM).mp hf
      let s := compFunc (zfNat.{u} k) R C e f
      have hsIn : s ∈ finSeqs C :=
        mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, isFunc_compFunc heBij.1.1 hfFunc⟩
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hsIn⟩, f, hf, s, hsIn, rfl,
        fun p hp => by
          obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_compFunc heBij.1.1 hfFunc).1 hp)
          obtain ⟨_, _, x, hxR, hix, hxy⟩ := pair_mem_compFunc.mp hp
          exact ⟨i, hi, y, hy, rfl, x, hxR, hix, hxy⟩,
        fun i hi x hx hix y hy hxy => pair_mem_compFunc.mpr ⟨hi, hy, x, hx, hix, hxy⟩⟩,
        fun s' hs' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext p; constructor
      · intro hp'
        obtain ⟨i, hi, y, hy, rfl, x, hx, hix, hxy⟩ := h1 p hp'
        exact pair_mem_compFunc.mpr ⟨hi, hy, x, hx, hix, hxy⟩
      · intro hp'
        obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_compFunc heBij.1.1 hfFunc).1 hp')
        obtain ⟨_, _, x, hx, hix, hxy⟩ := pair_mem_compFunc.mp hp'
        exact h2 i hi x hx hix y hy hxy
    · obtain ⟨_, _, _, _, _, hp1, _, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, _, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hsF : IsFunction s := by
        obtain ⟨_, _, hsFunc⟩ := mem_finSeqs.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
        exact isFunction_of_isFunc hsFunc
      have hf1F := ((TransitiveModel.mem_funsIn hRM hCM).mp hf₁).2
      have hf2F := ((TransitiveModel.mem_funsIn hRM hCM).mp hf₂).2
      ext p; constructor
      · intro hp
        obtain ⟨x, hxR, y₁, hy₁C, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hp)
        obtain ⟨i, hi, hix⟩ := heBij.2.2 x hxR
        obtain ⟨y₂, hxy₂, _⟩ := hf2F.2 x hxR
        have hy₂C := (ZFSet.pair_mem_prod.mp (hf2F.1 hxy₂)).2
        have hEq := hsF.2 i y₁ y₂ (h1b i hi x hxR hix y₁ hy₁C hp) (h2b i hi x hxR hix y₂ hy₂C hxy₂)
        exact hEq ▸ hxy₂
      · intro hp
        obtain ⟨x, hxR, y₂, hy₂C, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hp)
        obtain ⟨i, hi, hix⟩ := heBij.2.2 x hxR
        obtain ⟨y₁, hxy₁, _⟩ := hf1F.2 x hxR
        have hy₁C := (ZFSet.pair_mem_prod.mp (hf1F.1 hxy₁)).2
        have hEq := hsF.2 i y₂ y₁ (h2b i hi x hxR hix y₂ hy₂C hp) (h1b i hi x hxR hix y₁ hy₁C hxy₁)
        exact hEq ▸ hxy₁
  exact hasInjectionIn_trans hFRC (finSeqs_mem_of_mem hCM) TransitiveModel.omega_mem hToFin
    (hasInjectionIn_trans (finSeqs_mem_of_mem hCM) (finSeqs_mem_of_mem TransitiveModel.omega_mem)
      TransitiveModel.omega_mem (hasInjectionIn_finSeqs_map hCM TransitiveModel.omega_mem hCCnt)
      (hasInjectionIn_finSeqs_card TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
        (fun _ h => h) (finSeqs_mem_of_mem TransitiveModel.omega_mem)))

/-- Pigeonhole principle in `M`: if `f : W → C` maps an uncountable set `W ∈ M` into a countable
set `C ∈ M`, then some fiber `{ γ ∈ W | (γ, c) ∈ f }` is uncountable in `M`. -/
theorem pigeonhole_uncountable_to_countable {W C f : ZFSet.{u}}
    (hWM : W ∈ M) (hCM : C ∈ M) (hfM : f ∈ M)
    (hWUnc : ¬ IsCountableIn M W) (hCCnt : IsCountableIn M C)
    (hfFunc : ZFSet.IsFunc W C f) :
    ∃ c ∈ C, ¬ IsCountableIn M (ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W) := by
  by_contra hAll; push Not at hAll
  let Fibs := ZFSet.sep (fun S => ∃ c ∈ C,
      (∀ γ ∈ S, γ ∈ W ∧ ZFSet.pair γ c ∈ f) ∧ (∀ γ ∈ W, ZFSet.pair γ c ∈ f → γ ∈ S))
    (TransitiveModel.powersetIn M W)
  have hFibsM : Fibs ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ ρ 2 ∧ ZFSet.pair γ c ∈ ρ 3) ∧
          (∀ γ ∈ ρ 2, ZFSet.pair γ c ∈ ρ 3 → γ ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and
        (PureDelta0.pair_mem 0 1 5))).and
        (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, W, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.powersetIn_mem hWM)
  have hMemFibs : ∀ S, S ∈ Fibs ↔ ∃ c ∈ C, S = ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W := by
    intro S; simp only [Fibs, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hWM]
    constructor
    · rintro ⟨_, c, hcC, h1, h2⟩
      exact ⟨c, hcC, ZFSet.ext fun γ => by
        rw [ZFSet.mem_sep]; exact ⟨h1 γ, fun ⟨hW, hfc⟩ => h2 γ hW hfc⟩⟩
    · rintro ⟨c, hcC, rfl⟩
      have hSepM : ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W ∈ M := by
        have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [c, f] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact TransitiveModel.trans hCM hcC
          · exact hfM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hWM
      exact ⟨⟨hSepM, ZFSet.sep_subset⟩, c, hcC,
        fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩
  let surj := ZFSet.sep (fun pr => ∃ c ∈ C, ∃ S ∈ Fibs, pr = ZFSet.pair c S ∧
      (∀ γ ∈ S, γ ∈ W ∧ ZFSet.pair γ c ∈ f) ∧ (∀ γ ∈ W, ZFSet.pair γ c ∈ f → γ ∈ S))
    (ZFSet.prod C Fibs)
  have hSurjM : surj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair c S ∧
          (∀ γ ∈ S, γ ∈ ρ 3 ∧ ZFSet.pair γ c ∈ ρ 4) ∧
          (∀ γ ∈ ρ 3, ZFSet.pair γ c ∈ ρ 4 → γ ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 0 2 7))).and
         (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 2 7).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, Fibs, W, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCM hFibsM)
  have hFibsCnt : IsCountableIn M Fibs :=
    isCountableIn_of_hasSurjectionIn hFibsM hCM ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun c hc => by
      have hSF := (hMemFibs _).mpr ⟨c, hc, rfl⟩
      refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hSF⟩, c, hc, _, hSF, rfl,
        fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun γ => by rw [ZFSet.mem_sep]; exact ⟨h1 γ, fun ⟨hW, hfc⟩ => h2 γ hW hfc⟩⟩,
      fun S hS => by
        obtain ⟨c, hc, rfl⟩ := (hMemFibs S).mp hS
        exact ⟨c, hc, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hS⟩, c, hc, _, hS, rfl,
          fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩⟩⟩ hCCnt
  have hWSub : W ⊆ ZFSet.sUnion Fibs := fun γ hγW => by
    obtain ⟨c, hγc, _⟩ := hfFunc.2 γ hγW
    have hcC := (ZFSet.pair_mem_prod.mp (hfFunc.1 hγc)).2
    exact ZFSet.mem_sUnion.mpr ⟨_, (hMemFibs _).mpr ⟨c, hcC, rfl⟩, ZFSet.mem_sep.mpr ⟨hγW, hγc⟩⟩
  exact hWUnc (isCountableIn_of_subset hWM (TransitiveModel.sUnion_mem hFibsM) hWSub
    (isCountableIn_sUnion_of_isCountableIn hFibsM hFibsCnt fun S hS => by
      obtain ⟨c, hcC, rfl⟩ := (hMemFibs S).mp hS; exact hAll c hcC))

/-- **Uncountable `Δ`-System Helper:** given an uncountable `W ∈ M` and a function `F : W → Fin(U)`
in `M`, there exist an uncountable `W' ⊆ W` (`W' ∈ M`) and a finite root `R ∈ M` such that
`apply F γ₁ ∩ apply F γ₂ = R` for all distinct `γ₁, γ₂ ∈ W'`. -/
theorem exists_uncountable_delta_subset {W U F : ZFSet.{u}}
    (hWM : W ∈ M) (hUM : U ∈ M) (hFM : F ∈ M) (hWUnc : ¬ IsCountableIn M W)
    (hFFunc : ZFSet.IsFunc W (nsvFinSubsetsIn M U) F) :
    ∃ W' ∈ M, W' ⊆ W ∧ ¬ IsCountableIn M W' ∧
      ∃ R ∈ M, IsFiniteIn M R ∧ R ⊆ U ∧
        ∀ γ₁ ∈ W', ∀ γ₂ ∈ W', γ₁ ≠ γ₂ → apply F γ₁ ∩ apply F γ₂ = R := by
  let A := ran F
  have hAM : A ∈ M := ran_mem hFM
  have hAFin : ∀ d ∈ A, IsFiniteIn M d := fun d hd => by
    obtain ⟨γ, hγd⟩ := mem_ran.mp hd
    exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).2).2.2
  by_cases hACnt : IsCountableIn M A
  · have hFToA : ZFSet.IsFunc W A F :=
      ⟨fun p hp => by
        obtain ⟨γ, hγ, d, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hγ, mem_ran.mpr ⟨γ, hp⟩⟩, hFFunc.2⟩
    obtain ⟨R, hRA, hFibUnc⟩ := pigeonhole_uncountable_to_countable hWM hAM hFM hWUnc hACnt hFToA
    have hRM : R ∈ M := TransitiveModel.trans hAM hRA
    have hRSub : R ⊆ U := by
      obtain ⟨γ, hγR⟩ := mem_ran.mp hRA
      exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγR)).2).2.1
    have hFibM : ZFSet.sep (fun γ => ZFSet.pair γ R ∈ F) W ∈ M := by
      have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [R, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hWM
    refine ⟨ZFSet.sep (fun γ => ZFSet.pair γ R ∈ F) W, hFibM, ZFSet.sep_subset, hFibUnc,
      R, hRM, hAFin R hRA, hRSub, fun γ₁ h₁ γ₂ h₂ _ => ?_⟩
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hFFunc) (ZFSet.mem_sep.mp h₁).2
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hFFunc) (ZFSet.mem_sep.mp h₂).2
    rw [h1, h2]; ext x; simp
  · obtain ⟨B, hBM, hBSubA, hBUnc, R, hRM, hDelta⟩ := delta_system_lemma hAM hACnt hAFin
    obtain ⟨θ, hθM, hθOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hWM
    let W' := ZFSet.sep (fun γ => ∃ d ∈ B, ZFSet.pair γ d ∈ F ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ γ ∈ e ∧
          ∀ ξ' ∈ ξ, ∀ γ' ∈ W, ZFSet.pair ξ' γ' ∈ e → ZFSet.pair γ' d ∉ F) W
    have hW'M : W' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1, ZFSet.pair (ρ 0) d ∈ ρ 2 ∧ ∃ ξ ∈ ρ 3, ZFSet.pair ξ (ρ 0) ∈ ρ 4 ∧
            ∀ ξ' ∈ ξ, ∀ γ' ∈ ρ 5, ZFSet.pair ξ' γ' ∈ ρ 4 → ZFSet.pair γ' d ∉ ρ 2) :=
        PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 4
          ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.ball 0 (PureDelta0.ball 8
            ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.pair_mem 0 3 6).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [B, F, θ, e, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hWM
    have hFInjOnW' : HasInjectionIn M B W' := by
      let g := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ γ ∈ W', pr = ZFSet.pair d γ ∧ ZFSet.pair γ d ∈ F)
        (ZFSet.prod B W')
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ d ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair d γ ∧ ZFSet.pair γ d ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.pair_mem 0 1 5)))
        have hD1 := hRaw.toDefinable1 (M := M) [B, W', F] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hW'M)
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun d hdB => ?_⟩, fun d₁ _ d₂ _ γ _ h1 h2 => ?_⟩
      · let S : Set Ordinal.{u} :=
          { o | ∃ ξ ∈ θ, o = ξ.rank ∧ ∃ γ ∈ W, ZFSet.pair ξ γ ∈ e ∧ ZFSet.pair γ d ∈ F }
        have hSne : S.Nonempty := by
          obtain ⟨γ, hγd⟩ := mem_ran.mp (hBSubA hdB)
          have hγW := (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).1
          obtain ⟨ξ, hξθ, hξγ⟩ := heSurj γ hγW
          exact ⟨ξ.rank, ξ, hξθ, rfl, γ, hγW, hξγ, hγd⟩
        obtain ⟨ξ₀, hξ₀θ, hξ₀r, γ₀, hγ₀W, hξ₀γ₀, hγ₀d⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
        have hMin : ∀ ξ' ∈ ξ₀, ∀ γ' ∈ W, ZFSet.pair ξ' γ' ∈ e → ZFSet.pair γ' d ∉ F :=
          fun ξ' hξ' γ' hγ' hξ'γ' hγ'd =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨ξ', hθOrd.isTransitive _ hξ₀θ hξ', rfl, γ', hγ', hξ'γ', hγ'd⟩
              (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
        have hγ₀W' : γ₀ ∈ W' :=
          ZFSet.mem_sep.mpr ⟨hγ₀W, d, hdB, hγ₀d, ξ₀, hξ₀θ, hξ₀γ₀, hMin⟩
        refine ⟨γ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdB, hγ₀W'⟩, d, hdB, γ₀, hγ₀W',
          rfl, hγ₀d⟩, fun γ₁ hγ₁ => ?_⟩
        obtain ⟨_, _, _, _, hγ₁W', hp, hγ₁d⟩ := ZFSet.mem_sep.mp hγ₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨hγ₁W, d', _, hγ₁d', ξ₁, hξ₁θ, hξ₁γ₁, hMin₁⟩ := ZFSet.mem_sep.mp hγ₁W'
        have hdEq : d' = d := (isFunction_of_isFunc hFFunc).2 γ₁ d' d hγ₁d' hγ₁d
        subst hdEq
        have hξEq : ξ₁ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₀θ) with
            hlt | heq | hgt
          · exact (hMin ξ₁ hlt γ₁ hγ₁W hξ₁γ₁ hγ₁d).elim
          · exact heq
          · exact (hMin₁ ξ₀ hgt γ₀ hγ₀W hξ₀γ₀ hγ₀d).elim
        exact (isFunction_of_isFunc heFunc).2 ξ₀ γ₁ γ₀ (hξEq ▸ hξ₁γ₁) hξ₀γ₀
      · obtain ⟨_, _, _, _, _, hp1, h1F⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, h2F⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        exact (isFunction_of_isFunc hFFunc).2 γ d₁ d₂ h1F h2F
    have hW'Unc : ¬ IsCountableIn M W' := fun hCnt =>
      hBUnc (isCountableIn_of_hasInjectionIn hBM hW'M hFInjOnW' hCnt)
    -- `B` has at least two elements (since it is uncountable), so `R ⊆ d₀ ∈ B ⊆ A`.
    have hBNonempty : ∃ d₀ ∈ B, ∃ d₁ ∈ B, d₀ ≠ d₁ := by
      by_contra hNo; push Not at hNo
      by_cases hE : ∃ d₀, d₀ ∈ B
      · obtain ⟨d₀, hd₀B⟩ := hE
        exact hBUnc (isCountableIn_of_subset hBM
          (TransitiveModel.singleton_mem (TransitiveModel.trans hBM hd₀B))
          (fun d hd => ZFSet.mem_singleton.mpr (hNo d₀ hd₀B d hd).symm)
          (isCountableIn_singleton (TransitiveModel.trans hBM hd₀B)))
      · push Not at hE
        exact hBUnc (isCountableIn_of_subset hBM (TransitiveModel.empty_mem M)
          (fun d hd => (hE d hd).elim) isCountableIn_empty)
    obtain ⟨d₀, hd₀B, d₁, hd₁B, hdne⟩ := hBNonempty
    have hRSubD₀ : R ⊆ d₀ := fun x hx =>
      (ZFSet.mem_inter.mp ((hDelta d₀ hd₀B d₁ hd₁B hdne).symm ▸ hx)).1
    have hD₀SubU : d₀ ⊆ U := by
      obtain ⟨γ, hγd⟩ := mem_ran.mp (hBSubA hd₀B)
      exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).2).2.1
    refine ⟨W', hW'M, ZFSet.sep_subset, hW'Unc, R, hRM,
      isFiniteIn_of_subset hRM (TransitiveModel.trans hBM hd₀B) hRSubD₀ (hAFin d₀ (hBSubA hd₀B)),
      fun x hx => hD₀SubU (hRSubD₀ hx), fun γ₁ h₁ γ₂ h₂ hne => ?_⟩
    obtain ⟨hγ₁W, d₁', hd₁'B, hγ₁d₁', ξ₁, hξ₁θ, hξ₁γ₁, hMin₁⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨hγ₂W, d₂', hd₂'B, hγ₂d₂', ξ₂, hξ₂θ, hξ₂γ₂, hMin₂⟩ := ZFSet.mem_sep.mp h₂
    have h1Eq := apply_eq_of_mem (isFunction_of_isFunc hFFunc) hγ₁d₁'
    have h2Eq := apply_eq_of_mem (isFunction_of_isFunc hFFunc) hγ₂d₂'
    rw [h1Eq, h2Eq]
    refine hDelta d₁' hd₁'B d₂' hd₂'B fun hEq => hne ?_
    subst hEq
    have hξEq : ξ₁ = ξ₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₂θ) with
        hlt | heq | hgt
      · exact (hMin₂ ξ₁ hlt γ₁ hγ₁W hξ₁γ₁ hγ₁d₁').elim
      · exact heq
      · exact (hMin₁ ξ₂ hgt γ₂ hγ₂W hξ₂γ₂ hγ₂d₂').elim
    exact (isFunction_of_isFunc heFunc).2 ξ₁ γ₁ γ₂ hξ₁γ₁ (hξEq ▸ hξ₂γ₂)

/-! #### Generalized Cardinal Bounds and Bookkeeping from `2^{ℵ₁} = ℵ₂` -/

/-- Pure ZFC: `ω₂^M ↪ 𝒫^M(ω₁^M)` (by Cantor's theorem `𝒫(ω₁) ⇮ ω₁`). -/
theorem hasInjectionIn_aleph2_powersetIn_aleph1 :
    HasInjectionIn M (aleph2In M) (TransitiveModel.powersetIn M (aleph1In M)) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPow1M := TransitiveModel.powersetIn_mem (M := M) hω1M
  have hNot : ¬ HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph1In M) := by
    intro hInj
    have h0P : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M (aleph1In M) :=
      (TransitiveModel.mem_powersetIn hω1M).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
    exact not_hasSurjectionIn_powersetIn hω1M
      (hasSurjectionIn_of_hasInjectionIn hPow1M hω1M h0P hInj)
  exact hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hPow1M hω1M hNot

/-- Under `2^{ℵ₁} = ℵ₂` (`𝒫^M(ω₁^M) ↪ ω₂^M`), `funsIn M ω₁^M ω₂^M ↪ ω₂^M`. -/
theorem hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hPow1M := TransitiveModel.powersetIn_mem (M := M) hω1M
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hω1M hω2M)
    (TransitiveModel.funsIn_mem hω1M hPow1M) hω2M
    (hasInjectionIn_funsIn_of_codomain hω1M hω2M hPow1M hasInjectionIn_aleph2_powersetIn_aleph1)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hω1M hPow1M)
      (TransitiveModel.powersetIn_mem hP11M) hω2M
      (hasInjectionIn_funsIn_powersetIn hω1M hω1M)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hP11M) hPow1M hω2M
        (hasInjectionIn_powersetIn_of_hasInjectionIn hP11M hω1M
          (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
        hPow1To2))

/-- Under `2^{ℵ₁} = ℵ₂`, `funsIn M ω ω₂^M ↪ ω₂^M`. -/
theorem hasInjectionIn_funsIn_omega_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph2In M)) (aleph2In M) :=
  hasInjectionIn_trans (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem)
    (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_domain_inj TransitiveModel.omega_mem aleph1In_mem aleph2In_mem
      (omega_subset_alephNatIn 2 ZFSet.omega_zero)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In))
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2)

/-- Under `2^{ℵ₁} = ℵ₂`, `cntSubsetsIn M P ↪ ω₂^M` for any nonempty `P ∈ M` with `P ↪ ω₂^M`. -/
theorem hasInjectionIn_cntSubsets_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M))
    {P p₀ : ZFSet.{u}} (hPM : P ∈ M) (hp₀ : p₀ ∈ P)
    (hPInj : HasInjectionIn M P (aleph2In M)) :
    HasInjectionIn M (cntSubsetsIn M P) (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hCntM := cntSubsetsIn_mem hPM
  have hFPM := TransitiveModel.funsIn_mem hW hPM
  have hFunsPTo2 : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) (aleph2In M) :=
    hasInjectionIn_trans hFPM (TransitiveModel.funsIn_mem hW hω2M) hω2M
      (hasInjectionIn_funsIn_of_codomain hW hPM hω2M hPInj)
      (hasInjectionIn_funsIn_omega_aleph2_of_pow1To2 hPow1To2)
  let NonemptyCnt := cntSubsetsIn M P \ {∅}
  have hNCM : NonemptyCnt ∈ M := TransitiveModel.sdiff_mem hCntM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  have hp₀M := TransitiveModel.trans hPM hp₀
  let s0 : ZFSet.{u} := {p₀}
  have hs0NC : s0 ∈ NonemptyCnt := ZFSet.mem_sdiff.mpr
    ⟨(mem_cntSubsetsIn hPM).mpr ⟨TransitiveModel.singleton_mem hp₀M,
      fun q hq => (ZFSet.mem_singleton.mp hq) ▸ hp₀, isCountableIn_singleton hp₀M⟩,
     fun h => ZFSet.notMem_empty p₀ ((ZFSet.mem_singleton.mp h) ▸ ZFSet.mem_singleton.mpr rfl)⟩
  have hs0M := TransitiveModel.trans hNCM hs0NC
  let Φ := ZFSet.sep (fun pr => ∃ f A, pr = ZFSet.pair f A ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} P ∧ A ∈ NonemptyCnt ∧
      ((ran f ∈ NonemptyCnt ∧ A = ran f) ∨ (ran f ∉ NonemptyCnt ∧ A = s0)))
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} P) NonemptyCnt)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f A, ρ 0 = ZFSet.pair f A ∧ f ∈ ρ 1 ∧ A ∈ ρ 2 ∧
          ((∃ B ∈ ρ 2, (∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B) ∧ A = B) ∨
           ((∀ B ∈ ρ 2, ¬ ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B))) ∧ A = ρ 3))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.eq 0 5)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega.{u} P, NonemptyCnt, s0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun f => exists_congr fun A => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ B, ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B)) ↔ B = ran f := fun B =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨B, hB, h1, h2, hAB⟩ => by rw [hAB, ← (hEqRan B).mp ⟨h1, h2⟩]; exact ⟨hB, rfl⟩,
         fun ⟨hB, hAB⟩ => ⟨ran f, hB, fun _ h => h, fun _ h => h, hAB⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hr => hall (ran f) hr ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot B hB hiff => hnot ((hEqRan B).mp hiff ▸ hB)⟩))
      (TransitiveModel.prod_mem hFPM hNCM)
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) NonemptyCnt := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩, fun A hA => ?_⟩
    · by_cases hrNC : ran f ∈ NonemptyCnt
      · refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hrNC⟩,
          f, ran f, rfl, hf, hrNC, Or.inl ⟨hrNC, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrNC).elim
      · refine ⟨s0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hs0NC⟩,
          f, s0, rfl, hf, hs0NC, Or.inr ⟨hrNC, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrNC hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hACnt, hAne⟩ := ZFSet.mem_sdiff.mp hA
      obtain ⟨hAM, hAP, hCnt⟩ := (mem_cntSubsetsIn hPM).mp hACnt
      rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨x₀, hx₀⟩
      · exact (hAne (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨f, hfFP, hran⟩ := exists_funsIn_ran_eq_of_isCountableIn hAM hPM hAP hCnt hx₀
        exact ⟨f, hfFP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfFP, hA⟩,
          f, A, rfl, hfFP, hA, Or.inl ⟨hran.symm ▸ hA, hran.symm⟩⟩⟩
  have hNCTo2 : HasInjectionIn M NonemptyCnt (aleph2In M) :=
    hasInjectionIn_trans hNCM hFPM hω2M
      (hasInjectionIn_of_hasSurjectionIn hNCM hFPM hSurj) hFunsPTo2
  obtain ⟨eNC, heNCM, heNCInj⟩ := hNCTo2
  let eAll := insert (ZFSet.pair ∅ (aleph2In M)) eNC
  have hIns2M := TransitiveModel.insert_mem hω2M hω2M
  have heAllInj : HasInjectionIn M (insert ∅ NonemptyCnt) (insert (aleph2In M) (aleph2In M)) := by
    refine ⟨eAll, TransitiveModel.insert_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hω2M) heNCM,
      ⟨fun p hp => ?_, fun A hA => ?_⟩, fun A₁ _ A₂ _ y _ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | h'
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨A, hA, y, hy, rfl⟩ := ZFSet.mem_prod.mp (heNCInj.1.1 h')
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hA, ZFSet.mem_insert_of_mem _ hy⟩
    · rcases ZFSet.mem_insert_iff.mp hA with rfl | hA'
      · refine ⟨aleph2In M, ZFSet.mem_insert _ _, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact (ZFSet.pair_inj.mp hp).2
        · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h')).1).2
            (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨y, hAy, hU⟩ := heNCInj.1.2 A hA'
        refine ⟨y, ZFSet.mem_insert_of_mem _ hAy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact ((ZFSet.mem_sdiff.mp hA').2 (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp hp).1)).elim
        · exact hU y' h'
    · rcases ZFSet.mem_insert_iff.mp h1 with hp1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with hp2 | h2'
      · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
      · exact (ZFSet.mem_irrefl (aleph2In M)
          ((ZFSet.pair_inj.mp hp1).2 ▸ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h2')).2)).elim
      · exact (ZFSet.mem_irrefl (aleph2In M)
          ((ZFSet.pair_inj.mp hp2).2 ▸ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).2)).elim
      · exact heNCInj.2 A₁ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).1
          A₂ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h2')).1 y
          (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).2 h1' h2'
  have hSubIns : cntSubsetsIn M P ⊆ insert ∅ NonemptyCnt := fun A hA => by
    by_cases h0 : A = ∅
    · exact h0 ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sdiff.mpr ⟨hA, fun h => h0 (ZFSet.mem_singleton.mp h)⟩)
  exact hasInjectionIn_trans hCntM (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNCM)
    hω2M (hasInjectionIn_of_subset hCntM hSubIns)
    (hasInjectionIn_trans (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNCM)
      hIns2M hω2M heAllInj (hasInjectionIn_insert_card hω2M (omega_subset_alephNatIn 2) hω2M))

/-- Under `2^{ℵ₁} = ℵ₂`, `fsNicePreorders M ↪ ω₂^M`. -/
theorem hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (fsNicePreorders M) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  have hDomM := fsDomain_mem (M := M) hω2M
  have hCntM := cntSubsetsIn_mem hDomM
  have hCntInj := hasInjectionIn_cntSubsets_aleph2_of_pow1To2 hPow1To2 hDomM
    (empty_mem_fsDomain hω2M) hasInjectionIn_fsDomain_aleph2
  have h0ω2 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have h1 := hasInjectionIn_funsIn_of_codomain hP11M hCntM hω2M hCntInj
  have h2 := hasInjectionIn_funsIn_of_domain_inj hP11M hω1M hω2M h0ω2
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  exact hasInjectionIn_trans fsNicePreorders_mem (TransitiveModel.funsIn_mem hP11M hω2M) hω2M h1
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hP11M hω2M)
      (TransitiveModel.funsIn_mem hω1M hω2M) hω2M h2
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2))

/-- Under `2^{ℵ₁} = ℵ₂`, there exists a Solovay–Tennenbaum bookkeeping function
`book : ω₂^M → fsNicePreorders M` in `M` hitting every `F ∈ fsNicePreorders M` cofinally. -/
theorem exists_fsBookkeeping_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hNiceM := fsNicePreorders_mem (M := M)
  let F₀ := ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅}
  have hF₀In : F₀ ∈ fsNicePreorders M := by
    have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
      (mem_cntSubsetsIn (fsDomain_mem hω2M)).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩
    refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (cntSubsetsIn_mem (fsDomain_mem hω2M))).mpr
      ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M)
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun p hp => by
        obtain ⟨u, hu, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hu, (ZFSet.mem_singleton.mp hy) ▸ h0Cnt⟩,
       fun u hu => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mpr rfl⟩,
        fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
  obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hNiceM hω2M hF₀In
    (hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2 hPow1To2)
  have h0ω2 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  obtain ⟨π, hπM, hπFunc, hπSurj⟩ := hasSurjectionIn_of_hasInjectionIn
    (TransitiveModel.prod_mem hω2M hω2M) hω2M (ZFSet.pair_mem_prod.mpr ⟨h0ω2, h0ω2⟩)
    (hasInjectionIn_card_prod_self hω2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  let book := ZFSet.sep (fun pr => ∃ α F, pr = ZFSet.pair α F ∧ α ∈ aleph2In M ∧
      F ∈ fsNicePreorders M ∧ ∃ γ ∈ aleph2In M, ∃ δ ∈ aleph2In M,
        ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∧ ZFSet.pair γ F ∈ s)
    (ZFSet.prod (aleph2In M) (fsNicePreorders M))
  have hBookM : book ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α F, ρ 0 = ZFSet.pair α F ∧ α ∈ ρ 1 ∧ F ∈ ρ 2 ∧
          ∃ γ ∈ ρ 1, ∃ δ ∈ ρ 1, ZFSet.pair α (ZFSet.pair γ δ) ∈ ρ 3 ∧ ZFSet.pair γ F ∈ ρ 4) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((hPairMem 3 1 0 7).and (PureDelta0.pair_mem 1 2 8))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, fsNicePreorders M, π, s] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω2M hNiceM)
  have hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book := by
    refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun α hα => ?_⟩
    obtain ⟨q, hαq, _⟩ := hπFunc.2 α hα
    obtain ⟨γ, hγ, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hπFunc.1 hαq)).2
    obtain ⟨F, hγF, _⟩ := hsFunc.2 γ hγ
    have hFN := (ZFSet.pair_mem_prod.mp (hsFunc.1 hγF)).2
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩,
      α, F, rfl, hα, hFN, γ, hγ, δ, hδ, hαq, hγF⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, hp, _, _, γ', _, δ', _, hαq', hγ'F'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hqEq := (isFunction_of_isFunc hπFunc).2 α _ _ hαq' hαq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hqEq
    exact (isFunction_of_isFunc hsFunc).2 γ' F' F hγ'F' hγF
  refine ⟨book, hBookM, hBookFunc, fun F hFN α₀ hα₀ => ?_⟩
  obtain ⟨γ, hγ, hγF⟩ := hsSurj F hFN
  by_contra hNo; push Not at hNo
  have hα₀M := TransitiveModel.trans hω2M hα₀
  have hInsM := TransitiveModel.insert_mem hα₀M hα₀M
  let g := ZFSet.sep (fun pr => ∃ α δ, pr = ZFSet.pair α δ ∧ α ∈ insert α₀ α₀ ∧ δ ∈ aleph2In M ∧
      (ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∨
       ((∀ δ' ∈ aleph2In M, ZFSet.pair α (ZFSet.pair γ δ') ∉ π) ∧ δ = ∅)))
    (ZFSet.prod (insert α₀ α₀) (aleph2In M))
  have hgM : g ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α δ, ρ 0 = ZFSet.pair α δ ∧ α ∈ ρ 1 ∧ δ ∈ ρ 2 ∧
          (ZFSet.pair α (ZFSet.pair (ρ 3) δ) ∈ ρ 4 ∨
           ((∀ δ' ∈ ρ 2, ZFSet.pair α (ZFSet.pair (ρ 3) δ') ∉ ρ 4) ∧ δ = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((hPairMem 1 5 0 6).or
          ((PureDelta0.ball 4 (hPairMem 2 6 0 7).not).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [insert α₀ α₀, aleph2In M, γ, π] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hInsM
      · exact hω2M
      · exact TransitiveModel.trans hω2M hγ
      · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hInsM hω2M)
  have hSurj2 : HasSurjectionIn M (insert α₀ α₀) (aleph2In M) := by
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun δ hδ => ?_⟩
    · by_cases hHit : ∃ δ ∈ aleph2In M, ZFSet.pair α (ZFSet.pair γ δ) ∈ π
      · obtain ⟨δ, hδ, hαp⟩ := hHit
        refine ⟨δ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hδ⟩, α, δ, rfl, hα, hδ,
          Or.inl hαp⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, hαp' | ⟨hNo', _⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hπFunc).2 α _ _ hαp' hαp)).2
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hNo' δ hδ hαp).elim
      · push Not at hHit
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, h0ω2⟩, α, ∅, rfl, hα, h0ω2,
          Or.inr ⟨hHit, rfl⟩⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, hδ'2, hαp' | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hHit δ' hδ'2 hαp').elim
        · exact (ZFSet.pair_inj.mp hp).2
    · obtain ⟨α, hα2, hαp⟩ := hπSurj (ZFSet.pair γ δ) (ZFSet.pair_mem_prod.mpr ⟨hγ, hδ⟩)
      have hαLe : α ∈ insert α₀ α₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem hα2) (hω2Ord.mem hα₀) with
          hlt | rfl | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · exact ZFSet.mem_insert _ _
        · have hBookPair : ZFSet.pair α F ∈ book :=
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hFN⟩,
              α, F, rfl, hα2, hFN, γ, hγ, δ, hδ, hαp, hγF⟩
          exact (hNo α hα2 hgt (apply_eq_of_mem (isFunction_of_isFunc hBookFunc) hBookPair)).elim
      exact ⟨α, hαLe, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαLe, hδ⟩, α, δ, rfl, hαLe, hδ,
        Or.inl hαp⟩⟩
  have hIns2 : insert α₀ α₀ ∈ aleph2In M := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α₀.rank < (aleph2In M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (hω2Ord.mem hα₀).toZFSet_rank_eq,
        hω2Ord.toZFSet_rank_eq]; exact hα₀
    rw [← hω2Ord.toZFSet_rank_eq, ← (hω2Ord.mem hα₀).toZFSet_rank_eq, ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  exact isCardinalIn_aleph2In.2 (insert α₀ α₀) hIns2
    (hasInjectionIn_of_hasSurjectionIn hω2M hInsM hSurj2)

/-- Forcing over any CTM `M` satisfying `2^{ℵ₁} = ℵ₂` with any ccc poset of size `≤ ℵ₂`
preserves `𝒫(ω) ↪ ω₂` and `𝒫(ω₁) ↪ ω₂`. -/
theorem ccc_aleph2_poset_pow1To2_of_pow1To2 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset)
    (hPInj : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    (hPow1To2 : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) ∧
    HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) := by
  let MG := (M.extend poset hG).carrier
  obtain ⟨fW, hfWM, hfWInj, f1, hf1M, hf1Inj, hFWM, hF1M⟩ :
      ∃ (fW : ZFSet.{u}), fW ∈ M.carrier ∧
        IsInjection (TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset))
          (aleph2In M.carrier) fW ∧
      ∃ (f1 : ZFSet.{u}), f1 ∈ M.carrier ∧
        IsInjection (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
          (antichainsIn M.carrier poset)) (aleph2In M.carrier) f1 ∧
      TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset) ∈ M.carrier ∧
      TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (antichainsIn M.carrier poset) ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hAntTo2 : HasInjectionIn M.carrier (antichainsIn M.carrier poset) (aleph2In M.carrier) :=
      hasInjectionIn_trans (antichainsIn_mem poset) (cntSubsetsIn_mem poset.P_mem) aleph2In_mem
        (hasInjectionIn_of_subset (antichainsIn_mem poset) fun A hA =>
          let ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hA
          (mem_cntSubsetsIn poset.P_mem).mpr ⟨hAM, hAnti.1, hccc A hAM hAnti⟩)
        (hasInjectionIn_cntSubsets_aleph2_of_pow1To2 hPow1To2 poset.P_mem poset.one_mem_P hPInj)
    have hFWM := TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset)
    have hF1M := TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem poset)
    obtain ⟨fW, hfWM, hfWInj⟩ := hasInjectionIn_trans hFWM
      (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem) aleph2In_mem
      (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem poset)
        aleph2In_mem hAntTo2)
      (hasInjectionIn_funsIn_omega_aleph2_of_pow1To2 hPow1To2)
    obtain ⟨f1, hf1M, hf1Inj⟩ := hasInjectionIn_trans hF1M
      (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
      (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem poset)
        aleph2In_mem hAntTo2)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2)
    exact ⟨fW, hfWM, hfWInj, f1, hf1M, hf1Inj, hFWM, hF1M⟩
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M poset hccc hG
  have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG
    (TransitiveModel.omega_mem (M := M.carrier))
  have h2 := ccc_powersetIn_injects_funsIn_antichains M poset hG (aleph1In_mem (M := M.carrier))
  have : TransitiveModel MG := (M.extend poset hG).model
  have hPowWMG := TransitiveModel.powersetIn_mem (M := MG) TransitiveModel.omega_mem
  have hPow1MG := TransitiveModel.powersetIn_mem (M := MG) aleph1In_mem
  refine ⟨hasInjectionIn_trans hPowWMG (subset_genericExtension poset hG.one_mem hFWM) aleph2In_mem
    h1 ⟨fW, subset_genericExtension poset hG.one_mem hfWM, by rw [h2Eq]; exact hfWInj⟩, ?_⟩
  have hPow1M' : TransitiveModel.powersetIn MG (aleph1In M.carrier) ∈ MG := by
    rw [← h1Eq]; exact hPow1MG
  rw [h1Eq]
  exact hasInjectionIn_trans hPow1M' (subset_genericExtension poset hG.one_mem hF1M) aleph2In_mem h2
    ⟨f1, subset_genericExtension poset hG.one_mem hf1M, by rw [h2Eq]; exact hf1Inj⟩

end HelpersAndBookkeeping

/-! ### Section 2: NSV Tower, `nsvPoset`, `ExistsNSVTowerIn`, and `existsNSVTowerSentence` -/

section NSVDefinitions

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An increasing `ω₁`-tower `A : ω₁^M → 𝒫^M(ω)` inside `M`: each `A(α)` is an infinite subset
of `ω`, and for `α < β < ω₁^M`, `A(α) \ A(β)` is finite (`AlmostSubset (A α) (A β)`) while
`A(β) \ A(α)` is infinite (`¬ AlmostSubset (A β) (A α)`). -/
def IsIncOmega1TowerIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) A ∧
  (∀ α ∈ aleph1In M, IsInfiniteSubOmega (apply A α)) ∧
  (∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M, α ∈ β →
    AlmostSubset (apply A α) (apply A β) ∧ ¬ AlmostSubset (apply A β) (apply A α))

/-- Basic integer set `u_A(ξ, α, k) = (A(α) \ A(ξ)) \ k` for a triple `(ξ, α, k)`. -/
def nsvBasicSet (A ξ α k : ZFSet.{u}) : ZFSet.{u} :=
  (apply A α \ apply A ξ) \ k

/-- The set `S(C)` of triples `((ξ, α), k) ∈ (ω₁^M × ω₁^M) × ω` with `ξ < α` and
`(ξ, α] ∩ C = ∅` (Nyikos–Soukup–Veličković 1995, p. 15). -/
def nsvTriplesIn (M : Set ZFSet.{u}) [TransitiveModel M] (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ ξ ∈ aleph1In M, ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
      t = ZFSet.pair (ZFSet.pair ξ α) k ∧ ξ ∈ α ∧
      ∀ β ∈ C, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α)))
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ZFSet.omega)

theorem mem_nsvTriplesIn {C t : ZFSet.{u}} :
    t ∈ nsvTriplesIn M C ↔
      ∃ ξ ∈ aleph1In M, ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
        t = ZFSet.pair (ZFSet.pair ξ α) k ∧ ξ ∈ α ∧
        ∀ β ∈ C, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α)) := by
  unfold nsvTriplesIn
  rw [ZFSet.mem_sep]
  constructor
  · exact And.right
  · rintro ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩,
      ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩

theorem nsvTriplesIn_mem {C : ZFSet.{u}} (hCM : C ∈ M) : nsvTriplesIn M C ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ ξ ∈ ρ 1, ∃ α ∈ ρ 1, ∃ k ∈ ρ 2,
        (∃ p ∈ ρ 0, ∃ u ∈ p, ρ 0 = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ∧
        ξ ∈ α ∧ ∀ β ∈ ρ 3, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α))) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
       ((PureDelta0.mem 2 1).and (PureDelta0.ball 6
         ((PureDelta0.mem 3 0).and ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).not)))))
  have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega, C] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ =>
      exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ Iff.rfl
    · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
    · intro hp
      exact ⟨{ZFSet.pair ξ α}, hp ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α,
        ZFSet.mem_singleton.mpr rfl, hp, rfl⟩)
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) hW)

theorem nsvTriplesIn_anti {C₀ C : ZFSet.{u}} (hSub : C₀ ⊆ C) :
    nsvTriplesIn M C ⊆ nsvTriplesIn M C₀ := fun t ht => by
  obtain ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩ := mem_nsvTriplesIn.mp ht
  exact mem_nsvTriplesIn.mpr ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, fun β hβ => hDisj β (hSub hβ)⟩

/-- Pairwise disjointness of the basic sets indexed by `F₀` and `F₁`:
`(⋃_{t ∈ F₀} u_A(t)) ∩ (⋃_{t ∈ F₁} u_A(t)) = ∅`. -/
def NSVDisjoint (A F₀ F₁ : ZFSet.{u}) : Prop :=
  ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁,
    ∀ ξ₀ α₀ k₀, t₀ = ZFSet.pair (ZFSet.pair ξ₀ α₀) k₀ →
    ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ →
    ∀ n, n ∈ nsvBasicSet A ξ₀ α₀ k₀ → n ∉ nsvBasicSet A ξ₁ α₁ k₁

theorem nsvBasicSet_mem_iff {A ξ α k n : ZFSet.{u}} :
    n ∈ nsvBasicSet A ξ α k ↔ n ∈ apply A α ∧ n ∉ apply A ξ ∧ n ∉ k := by
  simp only [nsvBasicSet, ZFSet.mem_sdiff, and_assoc]

/-- Underlying set of conditions of `nsvPoset M A C`. -/
def nsvPosetP (M : Set ZFSet.{u}) [TransitiveModel M] (A C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p =>
      ∃ F₀ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C),
      ∃ F₁ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C),
        p = ZFSet.pair F₀ F₁ ∧ NSVDisjoint A F₀ F₁)
    (ZFSet.prod (nsvFinSubsetsIn M (nsvTriplesIn M C)) (nsvFinSubsetsIn M (nsvTriplesIn M C)))

theorem nsvPosetP_mem {A C : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M) :
    nsvPosetP M A C ∈ M := by
  have hSM := nsvTriplesIn_mem (M := M) hCM
  have hFinM := nsvFinSubsetsIn_mem (M := M) hSM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hUM : ZFSet.sUnion (ran A) ∈ M := TransitiveModel.sUnion_mem (ran_mem hAM)
  have hMemApp (nI αI AI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ran (ρ AI), ZFSet.pair (ρ αI) a ∈ ρ AI ∧ ρ nI ∈ a) :=
    PureDelta0.bex_ran AI ((PureDelta0.pair_mem (αI + 1) 0 (AI + 1)).and
      (PureDelta0.mem (nI + 1) 0))
  have hIsTriple (tI ξI αI kI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p ∈ ρ tI, ∃ u ∈ p, ρ tI = ZFSet.pair u (ρ kI) ∧ u = ZFSet.pair (ρ ξI) (ρ αI)) :=
    PureDelta0.bex tI (PureDelta0.bex 0
      ((PureDelta0.isPair 0 (kI + 2) (tI + 2)).and (PureDelta0.isPair (ξI + 2) (αI + 2) 0)))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ F₀ ∈ ρ 1, ∃ F₁ ∈ ρ 1, ρ 0 = ZFSet.pair F₀ F₁ ∧
        ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁,
          ∀ ξ₀ ∈ ρ 2, ∀ α₀ ∈ ρ 2, ∀ k₀ ∈ ρ 3,
            (∃ q ∈ t₀, ∃ u ∈ q, t₀ = ZFSet.pair u k₀ ∧ u = ZFSet.pair ξ₀ α₀) →
          ∀ ξ₁ ∈ ρ 2, ∀ α₁ ∈ ρ 2, ∀ k₁ ∈ ρ 3,
            (∃ q ∈ t₁, ∃ u ∈ q, t₁ = ZFSet.pair u k₁ ∧ u = ZFSet.pair ξ₁ α₁) →
          ∀ n ∈ ρ 5,
            ((∃ a ∈ ran (ρ 4), ZFSet.pair α₀ a ∈ ρ 4 ∧ n ∈ a) ∧
             ¬ (∃ a ∈ ran (ρ 4), ZFSet.pair ξ₀ a ∈ ρ 4 ∧ n ∈ a) ∧ n ∉ k₀) →
            ¬ ((∃ a ∈ ran (ρ 4), ZFSet.pair α₁ a ∈ ρ 4 ∧ n ∈ a) ∧
               ¬ (∃ a ∈ ran (ρ 4), ZFSet.pair ξ₁ a ∈ ρ 4 ∧ n ∈ a) ∧ n ∉ k₁)) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 1 (PureDelta0.ball 1
        (PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 9
          ((hIsTriple 4 2 1 0).imp
            (PureDelta0.ball 9 (PureDelta0.ball 10 (PureDelta0.ball 12
              ((hIsTriple 6 2 1 0).imp
                (PureDelta0.ball 15
                  (((hMemApp 0 5 15).and
                    ((hMemApp 0 6 15).not.and (PureDelta0.mem 0 4).not)).imp
                   ((hMemApp 0 2 15).and ((hMemApp 0 3 15).not.and
                     (PureDelta0.mem 0 1).not)).not))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [nsvFinSubsetsIn M (nsvTriplesIn M C), aleph1In M, ZFSet.omega, A, ZFSet.sUnion (ran A)]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hAppIff : ∀ α n, (∃ a ∈ ran A, ZFSet.pair α a ∈ A ∧ n ∈ a) ↔ n ∈ apply A α :=
      fun α n => by
        simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
        exact ⟨fun ⟨a, ha, hαa, hna⟩ => ⟨a, ⟨ha, hαa⟩, hna⟩,
          fun ⟨a, ⟨ha, hαa⟩, hna⟩ => ⟨a, ha, hαa, hna⟩⟩
    have hTrIff : ∀ t ξ α k, (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ↔
        t = ZFSet.pair (ZFSet.pair ξ α) k := fun t ξ α k =>
      ⟨fun ⟨_, _, u, _, ht, hu⟩ => hu ▸ ht,
       fun ht => ⟨{ZFSet.pair ξ α}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl),
         ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩
    refine exists_congr fun F₀ => and_congr_right fun hF₀ =>
      exists_congr fun F₁ => and_congr_right fun hF₁ => and_congr_right fun _ => ?_
    have hF₀Sub := ((mem_nsvFinSubsetsIn hSM).mp hF₀).2.1
    have hF₁Sub := ((mem_nsvFinSubsetsIn hSM).mp hF₁).2.1
    simp only [hAppIff, NSVDisjoint, nsvBasicSet_mem_iff]
    constructor
    · intro h t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n hn₀ hn₁
      obtain ⟨ξ₀', hξ₀', α₀', hα₀', k₀', hk₀', ht₀', _, _⟩ := mem_nsvTriplesIn.mp (hF₀Sub ht₀)
      obtain ⟨ξ₁', hξ₁', α₁', hα₁', k₁', hk₁', ht₁', _, _⟩ := mem_nsvTriplesIn.mp (hF₁Sub ht₁)
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans ht₀')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      obtain ⟨h11, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans ht₁')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h11
      have hnU : n ∈ ZFSet.sUnion (ran A) := by
        obtain ⟨a, ha, hna⟩ := ZFSet.mem_sUnion.mp hn₀.1
        exact ZFSet.mem_sUnion.mpr ⟨a, (ZFSet.mem_sep.mp ha).1, hna⟩
      exact h t₀ ht₀ t₁ ht₁ ξ₀ hξ₀' α₀ hα₀' k₀ hk₀' ((hTrIff t₀ ξ₀ α₀ k₀).mpr ht₀Eq)
        ξ₁ hξ₁' α₁ hα₁' k₁ hk₁' ((hTrIff t₁ ξ₁ α₁ k₁).mpr ht₁Eq) n hnU hn₀ hn₁
    · intro h t₀ ht₀ t₁ ht₁ ξ₀ _ α₀ _ k₀ _ ht₀Eq ξ₁ _ α₁ _ k₁ _ ht₁Eq n _ hn₀ hn₁
      exact h t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ((hTrIff t₀ ξ₀ α₀ k₀).mp ht₀Eq)
        ξ₁ α₁ k₁ ((hTrIff t₁ ξ₁ α₁ k₁).mp ht₁Eq) n hn₀ hn₁)
    (TransitiveModel.prod_mem hFinM hFinM)

/-- The NSV forcing poset `P(A, C)` inside `M` (Nyikos–Soukup–Veličković 1995, p. 15):
conditions are pairs `(F₀, F₁)` of finite subsets of `S(C)` with `NSVDisjoint A F₀ F₁`,
ordered by coordinatewise reverse inclusion (`(F₀, F₁) ≤ (G₀, G₁) ↔ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁`),
with top element `(∅, ∅)`. -/
def nsvPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C : ZFSet.{u}) (hAM : A ∈ M) (hCM : C ∈ M) : ForcingPoset M where
  P := nsvPosetP M A C
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ nsvPosetP M A C, ∃ q ∈ nsvPosetP M A C, pr = ZFSet.pair p q ∧
        ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ G₀ G₁, q = ZFSet.pair G₀ G₁ ∧ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁)
    (ZFSet.prod (nsvPosetP M A C) (nsvPosetP M A C))
  one := ZFSet.pair ∅ ∅
  P_mem := nsvPosetP_mem hAM hCM
  le_mem := by
    have hPM := nsvPosetP_mem (M := M) hAM hCM
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ρ 0 = ZFSet.pair p q ∧
          ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ G₀ G₁, q = ZFSet.pair G₀ G₁ ∧ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2
          ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))))
    have hD1 := hRaw.toDefinable1 (M := M) [nsvPosetP M A C]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := by
    have h0Fin : (∅ : ZFSet.{u}) ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
      (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0Fin, h0Fin⟩, ∅, h0Fin, ∅, h0Fin, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp => by
    obtain ⟨_, F₀, _, F₁, _, rfl, _⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, _, hp, _, hp, rfl,
      F₀, F₁, rfl, F₀, F₁, rfl, fun _ h => h, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, _, hp, _, _, h1, F₀, F₁, rfl, G₀, G₁, rfl, hGF₀, hGF₁⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨_, _, _, _, hr, h2, G₀', G₁', hGeq, H₀, H₁, rfl, hHG₀, hHG₁⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hGeq
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, _, hp, _, hr, rfl,
      F₀, F₁, rfl, H₀, H₁, rfl, fun x hx => hGF₀ (hHG₀ hx), fun x hx => hGF₁ (hHG₁ hx)⟩
  le_one := fun p hp => by
    have h0Fin : (∅ : ZFSet.{u}) ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
      (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    have hOneP : ZFSet.pair (∅ : ZFSet.{u}) ∅ ∈ nsvPosetP M A C :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0Fin, h0Fin⟩, ∅, h0Fin, ∅, h0Fin,
        rfl, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨_, F₀, _, F₁, _, rfl, _⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hOneP⟩, _, hp, _, hOneP, rfl,
      F₀, F₁, rfl, ∅, ∅, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _⟩

theorem mem_nsvPoset_P {A C p : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M) :
    p ∈ (nsvPoset M A C hAM hCM).P ↔
      ∃ F₀ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C),
      ∃ F₁ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C),
        p = ZFSet.pair F₀ F₁ ∧ NSVDisjoint A F₀ F₁ := by
  dsimp only [nsvPoset, nsvPosetP]
  rw [ZFSet.mem_sep]
  exact ⟨And.right, fun ⟨F₀, h0, F₁, h1, hp, hd⟩ =>
    ⟨hp ▸ ZFSet.pair_mem_prod.mpr ⟨h0, h1⟩, F₀, h0, F₁, h1, hp, hd⟩⟩

theorem nsvPoset_le_iff {A C F₀ F₁ G₀ G₁ : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M)
    (hp : ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P)
    (hq : ZFSet.pair G₀ G₁ ∈ (nsvPoset M A C hAM hCM).P) :
    (nsvPoset M A C hAM hCM).Le (ZFSet.pair F₀ F₁) (ZFSet.pair G₀ G₁) ↔
      G₀ ⊆ F₀ ∧ G₁ ⊆ F₁ := by
  change ZFSet.pair (ZFSet.pair F₀ F₁) (ZFSet.pair G₀ G₁) ∈ (nsvPoset M A C hAM hCM).le ↔ _
  dsimp only [nsvPoset]
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, _, _, _, _, heq, F₀', F₁', hF, G₀', G₁', hG, h0, h1⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hG
    exact ⟨h0, h1⟩
  · rintro ⟨h0, h1⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, _, hp, _, hq, rfl, F₀, F₁, rfl, G₀, G₁, rfl, h0, h1⟩

theorem nsvPoset_compat_iff {A C F₀ F₁ G₀ G₁ : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M)
    (hp : ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P)
    (hq : ZFSet.pair G₀ G₁ ∈ (nsvPoset M A C hAM hCM).P) :
    (nsvPoset M A C hAM hCM).Compat (ZFSet.pair F₀ F₁) (ZFSet.pair G₀ G₁) ↔
      NSVDisjoint A F₀ G₁ ∧ NSVDisjoint A G₀ F₁ := by
  obtain ⟨F₀', hF₀, F₁', hF₁, hpeq, hDisjP⟩ := (mem_nsvPoset_P hAM hCM).mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  obtain ⟨G₀', hG₀, G₁', hG₁, hqeq, hDisjQ⟩ := (mem_nsvPoset_P hAM hCM).mp hq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqeq
  constructor
  · rintro ⟨r, hrP, hrp, hrq⟩
    obtain ⟨H₀, _, H₁, _, rfl, hDisjH⟩ := (mem_nsvPoset_P hAM hCM).mp hrP
    obtain ⟨hFH₀, hFH₁⟩ := (nsvPoset_le_iff hAM hCM hrP hp).mp hrp
    obtain ⟨hGH₀, hGH₁⟩ := (nsvPoset_le_iff hAM hCM hrP hq).mp hrq
    exact ⟨fun t₀ ht₀ t₁ ht₁ => hDisjH t₀ (hFH₀ ht₀) t₁ (hGH₁ ht₁),
      fun t₀ ht₀ t₁ ht₁ => hDisjH t₀ (hGH₀ ht₀) t₁ (hFH₁ ht₁)⟩
  · rintro ⟨hFG, hGF⟩
    have hSM := nsvTriplesIn_mem (M := M) hCM
    obtain ⟨hF₀M, hF₀S, hF₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₀
    obtain ⟨hF₁M, hF₁S, hF₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₁
    obtain ⟨hG₀M, hG₀S, hG₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hG₀
    obtain ⟨hG₁M, hG₁S, hG₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hG₁
    have hU0 : F₀ ∪ G₀ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
      (mem_nsvFinSubsetsIn hSM).mpr ⟨TransitiveModel.union_mem hF₀M hG₀M,
        fun t ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₀S h) (fun h => hG₀S h),
        isFiniteIn_union hF₀M hG₀M hF₀Fin hG₀Fin⟩
    have hU1 : F₁ ∪ G₁ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
      (mem_nsvFinSubsetsIn hSM).mpr ⟨TransitiveModel.union_mem hF₁M hG₁M,
        fun t ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₁S h) (fun h => hG₁S h),
        isFiniteIn_union hF₁M hG₁M hF₁Fin hG₁Fin⟩
    have hrP : ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁) ∈ (nsvPoset M A C hAM hCM).P :=
      (mem_nsvPoset_P hAM hCM).mpr ⟨F₀ ∪ G₀, hU0, F₁ ∪ G₁, hU1, rfl, fun t₀ ht₀ t₁ ht₁ => by
        rcases ZFSet.mem_union.mp ht₀ with h0 | h0 <;>
          rcases ZFSet.mem_union.mp ht₁ with h1 | h1
        · exact hDisjP t₀ h0 t₁ h1
        · exact hFG t₀ h0 t₁ h1
        · exact hGF t₀ h0 t₁ h1
        · exact hDisjQ t₀ h0 t₁ h1⟩
    exact ⟨ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁), hrP,
      (nsvPoset_le_iff hAM hCM hrP hp).mpr ⟨fun _ h => ZFSet.mem_union.mpr (Or.inl h),
        fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩,
      (nsvPoset_le_iff hAM hCM hrP hq).mpr ⟨fun _ h => ZFSet.mem_union.mpr (Or.inr h),
        fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩

/-- Anti-monotonicity of ccc for `nsvPoset`: if `C₀ ⊆ C` and `nsvPoset M A C₀` has ccc, then
`nsvPoset M A C` has ccc. -/
theorem nsvPoset_hasCCC_of_subset {A C₀ C : ZFSet.{u}} (hAM : A ∈ M) (hC₀M : C₀ ∈ M) (hCM : C ∈ M)
    (hSub : C₀ ⊆ C) (hCCC₀ : HasCCC M (nsvPoset M A C₀ hAM hC₀M)) :
    HasCCC M (nsvPoset M A C hAM hCM) := by
  intro U hUM hAnti
  have hPSub : (nsvPoset M A C hAM hCM).P ⊆ (nsvPoset M A C₀ hAM hC₀M).P := fun p hp => by
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl, hDisj⟩ := (mem_nsvPoset_P hAM hCM).mp hp
    obtain ⟨hF₀M, hF₀S, hF₀Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₀
    obtain ⟨hF₁M, hF₁S, hF₁Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₁
    exact (mem_nsvPoset_P hAM hC₀M).mpr
      ⟨F₀, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M)).mpr
        ⟨hF₀M, fun t ht => nsvTriplesIn_anti hSub (hF₀S ht), hF₀Fin⟩,
       F₁, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M)).mpr
        ⟨hF₁M, fun t ht => nsvTriplesIn_anti hSub (hF₁S ht), hF₁Fin⟩, rfl, hDisj⟩
  refine hCCC₀ U hUM ⟨fun p hp => hPSub (hAnti.1 hp), fun p hp q hq hne hComp => ?_⟩
  obtain ⟨F₀, _, F₁, _, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hAnti.1 hp)
  obtain ⟨G₀, _, G₁, _, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hAnti.1 hq)
  exact hAnti.2 _ hp _ hq hne
    ((nsvPoset_compat_iff hAM hCM (hAnti.1 hp) (hAnti.1 hq)).mpr
      ((nsvPoset_compat_iff hAM hC₀M (hPSub (hAnti.1 hp)) (hPSub (hAnti.1 hq))).mp hComp))

/-- `σ`-centredness of a forcing poset inside `M`: `poset.P` admits a map `f : P → ω` in `M`
whose fibers are centred (every finite subset of a fiber has a common lower bound in `poset.P`). -/
def nsvIsSigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∃ f ∈ M, ZFSet.IsFunc poset.P ZFSet.omega f ∧
    ∀ n ∈ ZFSet.omega, ∀ F ∈ nsvFinSubsetsIn M poset.P,
      (∀ p ∈ F, ZFSet.pair p n ∈ f) → ∃ r ∈ poset.P, ∀ p ∈ F, poset.Le r p

/-- Every `σ`-centred forcing poset in `M` satisfies the countable chain condition in `M`. -/
theorem nsvIsSigmaCentredIn_implies_hasCCC {poset : ForcingPoset M}
    (hSC : nsvIsSigmaCentredIn M poset) : HasCCC M poset := by
  obtain ⟨f, hfM, hfFunc, hCent⟩ := hSC
  intro A hAM hAnti
  let g := ZFSet.sep (fun pr => ∃ p ∈ A, ∃ n ∈ ZFSet.omega, pr = ZFSet.pair p n ∧ pr ∈ f)
    (ZFSet.prod A ZFSet.omega)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair p n ∧ ρ 0 ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 2 5)))
    have hD1 := hRaw.toDefinable1 (M := M) [A, ZFSet.omega, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hAM
      · exact TransitiveModel.omega_mem
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM TransitiveModel.omega_mem)
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ n hnW h1 h2 => ?_⟩
  · obtain ⟨n, hpn, hU⟩ := hfFunc.2 p (hAnti.1 hp)
    have hnW := (ZFSet.pair_mem_prod.mp (hfFunc.1 hpn)).2
    refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hnW⟩, p, hp, n, hnW, rfl, hpn⟩,
      fun n' hn' => by
        obtain ⟨_, _, _, _, _, _, hpf'⟩ := ZFSet.mem_sep.mp hn'
        exact hU n' hpf'⟩
  · by_contra hne
    obtain ⟨_, _, _, _, _, _, h1f⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, _, h2f⟩ := ZFSet.mem_sep.mp h2
    have hp₁M := TransitiveModel.trans hAM hp₁
    have hp₂M := TransitiveModel.trans hAM hp₂
    have hPairFin : ({p₁, p₂} : ZFSet.{u}) ∈ nsvFinSubsetsIn M poset.P :=
      (mem_nsvFinSubsetsIn poset.P_mem).mpr
        ⟨TransitiveModel.upair_mem hp₁M hp₂M,
         fun p hp => (ZFSet.mem_pair.mp hp).elim (fun h => h ▸ hAnti.1 hp₁)
           (fun h => h ▸ hAnti.1 hp₂),
         isFiniteIn_insert hp₁M (TransitiveModel.singleton_mem hp₂M)
           (isFiniteIn_insert hp₂M (TransitiveModel.empty_mem M) isFiniteIn_empty)⟩
    obtain ⟨r, hrP, hrLe⟩ := hCent n hnW {p₁, p₂} hPairFin fun p hp =>
      (ZFSet.mem_pair.mp hp).elim (fun h => h ▸ h1f) (fun h => h ▸ h2f)
    exact hAnti.2 p₁ hp₁ p₂ hp₂ hne
      ⟨r, hrP, hrLe p₁ (ZFSet.mem_pair.mpr (Or.inl rfl)),
        hrLe p₂ (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

/-- Predicate expressing that `XSeq(n)` separates condition `p = (F₀, F₁)` in `nsvPoset M A C`. -/
private def NSVSepGood (A XSeq p n : ZFSet.{u}) : Prop :=
  ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
    (∀ t ∈ F₀, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
      ∀ m ∈ nsvBasicSet A ξ α k, m ∈ apply XSeq n) ∧
    (∀ t ∈ F₁, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
      ∀ m ∈ nsvBasicSet A ξ α k, m ∉ apply XSeq n)

private theorem nsvSepMap_mem {A C XSeq : ZFSet.{u}}
    (hAM : A ∈ M) (hCM : C ∈ M) (hXM : XSeq ∈ M) :
    ZFSet.sep (fun pr => ∃ p ∈ (nsvPoset M A C hAM hCM).P, ∃ n ∈ ZFSet.omega,
        pr = ZFSet.pair p n ∧ NSVSepGood A XSeq p n ∧ ∀ n' ∈ n, ¬ NSVSepGood A XSeq p n')
      (ZFSet.prod (nsvPoset M A C hAM hCM).P ZFSet.omega) ∈ M := by
  let P := (nsvPoset M A C hAM hCM).P
  have hPM : P ∈ M := (nsvPoset M A C hAM hCM).P_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hUM : ZFSet.sUnion (ran A) ∈ M := TransitiveModel.sUnion_mem (ran_mem hAM)
  have hMemApp (nI αI AI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ran (ρ AI), ZFSet.pair (ρ αI) a ∈ ρ AI ∧ ρ nI ∈ a) :=
    PureDelta0.bex_ran AI ((PureDelta0.pair_mem (αI + 1) 0 (AI + 1)).and
      (PureDelta0.mem (nI + 1) 0))
  have hIsTriple (tI ξI αI kI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ q ∈ ρ tI, ∃ u ∈ q, ρ tI = ZFSet.pair u (ρ kI) ∧ u = ZFSet.pair (ρ ξI) (ρ αI)) :=
    PureDelta0.bex tI (PureDelta0.bex 0
      ((PureDelta0.isPair 0 (kI + 2) (tI + 2)).and (PureDelta0.isPair (ξI + 2) (αI + 2) 0)))
  have hGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ F₀ F₁, ρ 0 = ZFSet.pair F₀ F₁ ∧
        (∀ t ∈ F₀, ∀ ξ ∈ ρ 2, ∀ α ∈ ρ 2, ∀ k ∈ ρ 3,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) →
          ∀ m ∈ ρ 5,
            ((∃ a ∈ ran (ρ 4), ZFSet.pair α a ∈ ρ 4 ∧ m ∈ a) ∧
             ¬ (∃ a ∈ ran (ρ 4), ZFSet.pair ξ a ∈ ρ 4 ∧ m ∈ a) ∧ m ∉ k) →
            ∃ x ∈ ran (ρ 6), ZFSet.pair (ρ 1) x ∈ ρ 6 ∧ m ∈ x) ∧
        (∀ t ∈ F₁, ∀ ξ ∈ ρ 2, ∀ α ∈ ρ 2, ∀ k ∈ ρ 3,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) →
          ∀ m ∈ ρ 5,
            ((∃ a ∈ ran (ρ 4), ZFSet.pair α a ∈ ρ 4 ∧ m ∈ a) ∧
             ¬ (∃ a ∈ ran (ρ 4), ZFSet.pair ξ a ∈ ρ 4 ∧ m ∈ a) ∧ m ∉ k) →
            ¬ ∃ x ∈ ran (ρ 6), ZFSet.pair (ρ 1) x ∈ ρ 6 ∧ m ∈ x)) :=
    PureDelta0.bex_pair 0
      ((PureDelta0.ball 1 (PureDelta0.ball 5 (PureDelta0.ball 6 (PureDelta0.ball 8
        ((hIsTriple 3 2 1 0).imp (PureDelta0.ball 11
          (((hMemApp 0 2 11).and ((hMemApp 0 3 11).not.and (PureDelta0.mem 0 1).not)).imp
            (hMemApp 0 8 13)))))))).and
       (PureDelta0.ball 0 (PureDelta0.ball 5 (PureDelta0.ball 6 (PureDelta0.ball 8
        ((hIsTriple 3 2 1 0).imp (PureDelta0.ball 11
          (((hMemApp 0 2 11).and ((hMemApp 0 3 11).not.and (PureDelta0.mem 0 1).not)).imp
            (hMemApp 0 8 13).not))))))))
  let idx1 : ℕ → ℕ | 0 => 1 | 1 => 0 | 2 => 5 | 3 => 4 | 4 => 6 | 5 => 7 | _ => 8
  let idx2 : ℕ → ℕ | 0 => 2 | 1 => 0 | 2 => 6 | 3 => 5 | 4 => 7 | 5 => 8 | _ => 9
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((hGoodRaw.reindex idx1).and (PureDelta0.ball 0 (hGoodRaw.reindex idx2).not))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [P, ZFSet.omega, aleph1In M, A, ZFSet.sUnion (ran A), XSeq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hGoodIff : ∀ p ∈ P, ∀ n,
      (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
        (∀ t ∈ F₀, ∀ ξ ∈ aleph1In M, ∀ α ∈ aleph1In M, ∀ k ∈ ZFSet.omega,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) →
          ∀ m ∈ ZFSet.sUnion (ran A),
            ((∃ a ∈ ran A, ZFSet.pair α a ∈ A ∧ m ∈ a) ∧
             ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ m ∈ a) ∧ m ∉ k) →
            ∃ x ∈ ran XSeq, ZFSet.pair n x ∈ XSeq ∧ m ∈ x) ∧
        (∀ t ∈ F₁, ∀ ξ ∈ aleph1In M, ∀ α ∈ aleph1In M, ∀ k ∈ ZFSet.omega,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) →
          ∀ m ∈ ZFSet.sUnion (ran A),
            ((∃ a ∈ ran A, ZFSet.pair α a ∈ A ∧ m ∈ a) ∧
             ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ m ∈ a) ∧ m ∉ k) →
            ¬ ∃ x ∈ ran XSeq, ZFSet.pair n x ∈ XSeq ∧ m ∈ x)) ↔ NSVSepGood A XSeq p n := by
    intro p hpP n
    obtain ⟨F₀', hF₀', F₁', hF₁', hpEq, _⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
    have hF₀Sub := ((mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₀').2.1
    have hF₁Sub := ((mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₁').2.1
    have hAppIff : ∀ B α m, (∃ a ∈ ran B, ZFSet.pair α a ∈ B ∧ m ∈ a) ↔ m ∈ apply B α :=
      fun B α m => by
        simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
        exact ⟨fun ⟨a, ha, hαa, hma⟩ => ⟨a, ⟨ha, hαa⟩, hma⟩,
          fun ⟨a, ⟨ha, hαa⟩, hma⟩ => ⟨a, ha, hαa, hma⟩⟩
    have hTrIff : ∀ t ξ α k, (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ↔
        t = ZFSet.pair (ZFSet.pair ξ α) k := fun t ξ α k =>
      ⟨fun ⟨_, _, u, _, ht, hu⟩ => hu ▸ ht,
       fun ht => ⟨{ZFSet.pair ξ α}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl),
         ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩
    simp only [NSVSepGood, nsvBasicSet_mem_iff]
    refine exists_congr fun F₀ => exists_congr fun F₁ => and_congr_right fun hEq => ?_
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hpEq)
    refine and_congr
      ⟨fun h t ht ξ α k htEq m hm => ?_,
       fun h t ht ξ _ α _ k _ htEq m _ hm => (hAppIff XSeq n m).mpr
         (h t ht ξ α k ((hTrIff t ξ α k).mp htEq) m
           ⟨(hAppIff A α m).mp hm.1, fun h' => hm.2.1 ((hAppIff A ξ m).mpr h'), hm.2.2⟩)⟩
      ⟨fun h t ht ξ α k htEq m hm => ?_,
       fun h t ht ξ _ α _ k _ htEq m _ hm hx =>
         h t ht ξ α k ((hTrIff t ξ α k).mp htEq) m
           ⟨(hAppIff A α m).mp hm.1, fun h' => hm.2.1 ((hAppIff A ξ m).mpr h'), hm.2.2⟩
           ((hAppIff XSeq n m).mp hx)⟩
    · obtain ⟨ξ', hξ', α', hα', k', hk', ht', _, _⟩ := mem_nsvTriplesIn.mp (hF₀Sub ht)
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans ht')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      have hmU : m ∈ ZFSet.sUnion (ran A) := by
        obtain ⟨a, ha, hma⟩ := ZFSet.mem_sUnion.mp hm.1
        exact ZFSet.mem_sUnion.mpr ⟨a, (ZFSet.mem_sep.mp ha).1, hma⟩
      exact (hAppIff XSeq n m).mp (h t ht ξ hξ' α hα' k hk' ((hTrIff t ξ α k).mpr htEq) m hmU
        ⟨(hAppIff A α m).mpr hm.1, fun h' => hm.2.1 ((hAppIff A ξ m).mp h'), hm.2.2⟩)
    · obtain ⟨ξ', hξ', α', hα', k', hk', ht', _, _⟩ := mem_nsvTriplesIn.mp (hF₁Sub ht)
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans ht')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      have hmU : m ∈ ZFSet.sUnion (ran A) := by
        obtain ⟨a, ha, hma⟩ := ZFSet.mem_sUnion.mp hm.1
        exact ZFSet.mem_sUnion.mpr ⟨a, (ZFSet.mem_sep.mp ha).1, hma⟩
      exact fun hx => h t ht ξ hξ' α hα' k hk' ((hTrIff t ξ α k).mpr htEq) m hmU
        ⟨(hAppIff A α m).mpr hm.1, fun h' => hm.2.1 ((hAppIff A ξ m).mp h'), hm.2.2⟩
        ((hAppIff XSeq n m).mpr hx)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      Function.comp_apply, idx1, idx2]
    exact exists_congr fun p => and_congr_right fun hpP => exists_congr fun n =>
      and_congr_right fun _ => and_congr_right fun _ =>
      and_congr (hGoodIff p hpP n)
        (forall_congr' fun n' => imp_congr_right fun _ => not_congr (hGoodIff p hpP n')))
    (TransitiveModel.prod_mem hPM hW)

/-- If `XSeq ∈ M` is a sequence `ω → 𝒫^M(ω)` separating every condition `(F₀, F₁) ∈ P(A, C)`
(i.e. some `XSeq(n)` contains all `u_A(t)` for `t ∈ F₀` and is disjoint from all `u_A(t)` for
`t ∈ F₁`), then `nsvPoset M A C` is `σ`-centred (hence ccc) in `M`. -/
theorem nsvPoset_isSigmaCentredIn_of_separating_seq {A C XSeq : ZFSet.{u}}
    (hAM : A ∈ M) (hCM : C ∈ M) (hXM : XSeq ∈ M)
    (hSep : ∀ F₀ F₁, ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P →
      ∃ n ∈ ZFSet.omega,
        (∀ t ∈ F₀, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
          ∀ m ∈ nsvBasicSet A ξ α k, m ∈ apply XSeq n) ∧
        (∀ t ∈ F₁, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
          ∀ m ∈ nsvBasicSet A ξ α k, m ∉ apply XSeq n)) :
    nsvIsSigmaCentredIn M (nsvPoset M A C hAM hCM) := by
  let P := (nsvPoset M A C hAM hCM).P
  have hPM : P ∈ M := (nsvPoset M A C hAM hCM).P_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let f := ZFSet.sep (fun pr => ∃ p ∈ P, ∃ n ∈ ZFSet.omega, pr = ZFSet.pair p n ∧
      NSVSepGood A XSeq p n ∧ ∀ n' ∈ n, ¬ NSVSepGood A XSeq p n') (ZFSet.prod P ZFSet.omega)
  have hfM : f ∈ M := nsvSepMap_mem hAM hCM hXM
  refine ⟨f, hfM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun n _ F hFFin hAllF => ?_⟩
  · obtain ⟨F₀, _, F₁, _, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp hp
    let S : Set Ordinal.{u} :=
      { o | ∃ n ∈ ZFSet.omega, o = n.rank ∧ NSVSepGood A XSeq (ZFSet.pair F₀ F₁) n }
    have hSne : S.Nonempty := by
      obtain ⟨n, hnW, h0, h1⟩ := hSep F₀ F₁ hp
      exact ⟨n.rank, n, hnW, rfl, F₀, F₁, rfl, h0, h1⟩
    obtain ⟨n₀, hn₀W, hn₀r, hG₀⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ n' ∈ n₀, ¬ NSVSepGood A XSeq (ZFSet.pair F₀ F₁) n' := fun n' hn' hGn' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨n', isOrdinal_omega.isTransitive _ hn₀W hn', rfl, hGn'⟩
        (hn₀r ▸ ZFSet.rank_lt_of_mem hn')
    refine ⟨n₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hn₀W⟩, _, hp, n₀, hn₀W, rfl,
      hG₀, hMin⟩, fun n₁ hn₁ => ?_⟩
    obtain ⟨_, _, _, _, hn₁W, hpEq, hG₁, hMin₁⟩ := ZFSet.mem_sep.mp hn₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁W)
        (isOrdinal_omega.mem hn₀W) with hlt | heq | hgt
    · exact (hMin n₁ hlt hG₁).elim
    · exact heq
    · exact (hMin₁ n₀ hgt hG₀).elim
  · -- Take coordinatewise union over the finite set `F ⊆ P`!
    obtain ⟨hFM, hFSub, k, g, hgM, hgBij⟩ := (mem_nsvFinSubsetsIn hPM).mp hFFin
    have hSM := nsvTriplesIn_mem (M := M) hCM
    let U₀ := ZFSet.sep (fun t => ∃ p ∈ F, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ t ∈ F₀)
      (nsvTriplesIn M C)
    let U₁ := ZFSet.sep (fun t => ∃ p ∈ F, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ t ∈ F₁)
      (nsvTriplesIn M C)
    have hU₀M : U₀ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ρ 0 ∈ F₀) :=
        PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 1))
      have hD1 := hRaw.toDefinable1 (M := M) [F] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ hFM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hSM
    have hU₁M : U₁ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ρ 0 ∈ F₁) :=
        PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 0))
      have hD1 := hRaw.toDefinable1 (M := M) [F] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ hFM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hSM
    -- Prove `U₀` and `U₁` are finite by induction on `k : ℕ` (enumerating `F`).
    have hFinInd : ∀ m : ℕ, m ≤ k →
        IsFiniteIn M (ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
          ∃ F₀ F₁, ZFSet.pair j (ZFSet.pair F₀ F₁) ∈ g ∧ t ∈ F₀) (nsvTriplesIn M C)) ∧
        IsFiniteIn M (ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
          ∃ F₀ F₁, ZFSet.pair j (ZFSet.pair F₀ F₁) ∈ g ∧ t ∈ F₁) (nsvTriplesIn M C)) := by
      intro m hm; induction m with
      | zero =>
        have hE : ∀ Q : ZFSet.{u} → ZFSet.{u} → Prop,
            ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} 0, Q t j) (nsvTriplesIn M C) = ∅ := fun _ => by
          ext t; simp [zfNat]
        exact ⟨by rw [hE (fun t j => ∃ F₀ F₁, ZFSet.pair j (ZFSet.pair F₀ F₁) ∈ g ∧ t ∈ F₀)]
                  exact isFiniteIn_empty,
               by rw [hE (fun t j => ∃ F₀ F₁, ZFSet.pair j (ZFSet.pair F₀ F₁) ∈ g ∧ t ∈ F₁)]
                  exact isFiniteIn_empty⟩
      | succ m ih =>
        obtain ⟨ih0, ih1⟩ := ih (by omega)
        have hmMem : zfNat.{u} m ∈ zfNat.{u} k := zfNat_mem_iff.mpr (by omega)
        obtain ⟨p, hmp, _⟩ := hgBij.1.1.2 (zfNat m) hmMem
        have hpF : p ∈ F := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hmp)).2
        obtain ⟨F₀, hF₀, F₁, hF₁, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hFSub hpF)
        obtain ⟨hF₀M, hF₀S, hF₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₀
        obtain ⟨hF₁M, hF₁S, hF₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₁
        have hEq0 : ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} (m + 1),
              ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₀) (nsvTriplesIn M C) =
            ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
              ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₀) (nsvTriplesIn M C) ∪ F₀ := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_union, zfNat, ZFSet.mem_insert_iff]
          constructor
          · rintro ⟨htS, j, rfl | hj, G₀, G₁, hjg, htG⟩
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
                ((isFunction_of_isFunc hgBij.1.1).2 (zfNat m) _ _ hjg hmp)
              exact Or.inr htG
            · exact Or.inl ⟨htS, j, hj, G₀, G₁, hjg, htG⟩
          · rintro (⟨htS, j, hj, G₀, G₁, hjg, htG⟩ | htF)
            · exact ⟨htS, j, Or.inr hj, G₀, G₁, hjg, htG⟩
            · exact ⟨hF₀S htF, zfNat m, Or.inl rfl, F₀, F₁, hmp, htF⟩
        have hEq1 : ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} (m + 1),
              ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₁) (nsvTriplesIn M C) =
            ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
              ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₁) (nsvTriplesIn M C) ∪ F₁ := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_union, zfNat, ZFSet.mem_insert_iff]
          constructor
          · rintro ⟨htS, j, rfl | hj, G₀, G₁, hjg, htG⟩
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
                ((isFunction_of_isFunc hgBij.1.1).2 (zfNat m) _ _ hjg hmp)
              exact Or.inr htG
            · exact Or.inl ⟨htS, j, hj, G₀, G₁, hjg, htG⟩
          · rintro (⟨htS, j, hj, G₀, G₁, hjg, htG⟩ | htF)
            · exact ⟨htS, j, Or.inr hj, G₀, G₁, hjg, htG⟩
            · exact ⟨hF₁S htF, zfNat m, Or.inl rfl, F₀, F₁, hmp, htF⟩
        have hSepM0 : ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
            ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₀) (nsvTriplesIn M C) ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ j ∈ ρ 1, ∃ p ∈ ran (ρ 2), ZFSet.pair j p ∈ ρ 2 ∧
                ∃ G₀ G₁, p = ZFSet.pair G₀ G₁ ∧ ρ 0 ∈ G₀) :=
            PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              (PureDelta0.bex_pair 0 (PureDelta0.mem 4 1))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat m, g] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega m)
            · exact hgM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]
            exact exists_congr fun j => and_congr_right fun _ =>
              ⟨fun ⟨p, _, hjp, G₀, G₁, hp, ht⟩ => ⟨G₀, G₁, hp ▸ hjp, ht⟩,
               fun ⟨G₀, G₁, hjp, ht⟩ => ⟨ZFSet.pair G₀ G₁, mem_ran.mpr ⟨j, hjp⟩, hjp,
                 G₀, G₁, rfl, ht⟩⟩) hSM
        have hSepM1 : ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
            ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₁) (nsvTriplesIn M C) ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ j ∈ ρ 1, ∃ p ∈ ran (ρ 2), ZFSet.pair j p ∈ ρ 2 ∧
                ∃ G₀ G₁, p = ZFSet.pair G₀ G₁ ∧ ρ 0 ∈ G₁) :=
            PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat m, g] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega m)
            · exact hgM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]
            exact exists_congr fun j => and_congr_right fun _ =>
              ⟨fun ⟨p, _, hjp, G₀, G₁, hp, ht⟩ => ⟨G₀, G₁, hp ▸ hjp, ht⟩,
               fun ⟨G₀, G₁, hjp, ht⟩ => ⟨ZFSet.pair G₀ G₁, mem_ran.mpr ⟨j, hjp⟩, hjp,
                 G₀, G₁, rfl, ht⟩⟩) hSM
        rw [hEq0, hEq1]
        exact ⟨isFiniteIn_union hSepM0 hF₀M ih0 hF₀Fin, isFiniteIn_union hSepM1 hF₁M ih1 hF₁Fin⟩
    have hU₀Eq : U₀ = ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} k,
        ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₀) (nsvTriplesIn M C) := by
      ext t; simp only [U₀, ZFSet.mem_sep]
      refine and_congr_right fun _ => ⟨?_, fun ⟨j, _, G₀, G₁, hjg, ht⟩ =>
          ⟨ZFSet.pair G₀ G₁, (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hjg)).2, G₀, G₁, rfl, ht⟩⟩
      rintro ⟨p, hpF, G₀, G₁, rfl, ht⟩
      obtain ⟨j, hj, hjp⟩ := hgBij.2.2 _ hpF
      exact ⟨j, hj, G₀, G₁, hjp, ht⟩
    have hU₁Eq : U₁ = ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} k,
        ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₁) (nsvTriplesIn M C) := by
      ext t; simp only [U₁, ZFSet.mem_sep]
      refine and_congr_right fun _ => ⟨?_, fun ⟨j, _, G₀, G₁, hjg, ht⟩ =>
          ⟨ZFSet.pair G₀ G₁, (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hjg)).2, G₀, G₁, rfl, ht⟩⟩
      rintro ⟨p, hpF, G₀, G₁, rfl, ht⟩
      obtain ⟨j, hj, hjp⟩ := hgBij.2.2 _ hpF
      exact ⟨j, hj, G₀, G₁, hjp, ht⟩
    obtain ⟨hU₀Fin, hU₁Fin⟩ := hFinInd k le_rfl
    have hrP : ZFSet.pair U₀ U₁ ∈ P := (mem_nsvPoset_P hAM hCM).mpr
      ⟨U₀, (mem_nsvFinSubsetsIn hSM).mpr ⟨hU₀M, ZFSet.sep_subset, hU₀Eq ▸ hU₀Fin⟩,
       U₁, (mem_nsvFinSubsetsIn hSM).mpr ⟨hU₁M, ZFSet.sep_subset, hU₁Eq ▸ hU₁Fin⟩, rfl,
       fun t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq m hm₀ hm₁ => by
        obtain ⟨_, p₀, hp₀F, F₀, F₁, hp₀Eq, ht₀F⟩ := ZFSet.mem_sep.mp ht₀
        obtain ⟨_, p₁, hp₁F, G₀, G₁, hp₁Eq, ht₁G⟩ := ZFSet.mem_sep.mp ht₁
        obtain ⟨_, _, _, _, _, hEq0, ⟨F₀', F₁', hP0, h0Good, _⟩, _⟩ :=
          ZFSet.mem_sep.mp (hAllF p₀ hp₀F)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq0
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hP0.symm.trans hp₀Eq)
        obtain ⟨_, _, _, _, _, hEq1, ⟨G₀', G₁', hP1, _, h1Good⟩, _⟩ :=
          ZFSet.mem_sep.mp (hAllF p₁ hp₁F)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hP1.symm.trans hp₁Eq)
        exact h1Good t₁ ht₁G ξ₁ α₁ k₁ ht₁Eq m hm₁ (h0Good t₀ ht₀F ξ₀ α₀ k₀ ht₀Eq m hm₀)⟩
    refine ⟨ZFSet.pair U₀ U₁, hrP, fun p hpF => ?_⟩
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hFSub hpF)
    have hF₀S := ((mem_nsvFinSubsetsIn hSM).mp hF₀).2.1
    have hF₁S := ((mem_nsvFinSubsetsIn hSM).mp hF₁).2.1
    exact (nsvPoset_le_iff hAM hCM hrP (hFSub hpF)).mpr
      ⟨fun t ht => ZFSet.mem_sep.mpr ⟨hF₀S ht, ZFSet.pair F₀ F₁, hpF, F₀, F₁, rfl, ht⟩,
       fun t ht => ZFSet.mem_sep.mpr ⟨hF₁S ht, ZFSet.pair F₀ F₁, hpF, F₀, F₁, rfl, ht⟩⟩

/-- **Existence of an NSV Tower inside `M`** (Nyikos–Soukup–Veličković 1995, Lemma 2.1(d)):
there exists an increasing `ω₁`-tower `A ∈ M` such that for every club `C ⊆ ω₁^M` in `M`,
the NSV poset `nsvPoset M A C` satisfies the countable chain condition in `M`. -/
def ExistsNSVTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ (A : ZFSet.{u}) (hAM : A ∈ M), IsIncOmega1TowerIn M A ∧
    ∀ (C : ZFSet.{u}) (hCM : C ∈ M), IsClubIn M C →
      HasCCC M (nsvPoset M A C hAM hCM)

/-! #### First-Order Sentence `existsNSVTowerSentence` -/

/-- `IsIncOmega1TowerIn M v_A` (assuming `ρ w = ω`, `ρ pw = 𝒫^M(ω)`, `ρ w1 = ω₁^M`). -/
def ZFFormula.isIncOmega1TowerF (w pw w1 A : ℕ) : ZFFormula :=
  .and (isFunc w1 pw A)
    (.and (ball w1 (ball (pw + 1) ((pairMemF 1 0 (A + 2)).imp (isInfSubOmegaF (w + 2) 0))))
      (ball w1 (ball (w1 + 1) ((ZFFormula.mem 1 0).imp
        (ball (pw + 2) ((pairMemF 2 0 (A + 3)).imp
          (ball (pw + 3) ((pairMemF 2 0 (A + 4)).imp
            (.and (almostSubsetF (w + 4) 1 0) (.not (almostSubsetF (w + 4) 0 1)))))))))))

theorem realize_isIncOmega1TowerF {w pw w1 A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hAM : ρ A ∈ M) :
    Realize M (isIncOmega1TowerF w pw w1 A) ρ ↔ IsIncOmega1TowerIn M (ρ A) := by
  have hT := TransitiveModel.trans (M := M)
  have hpwM : ρ pw ∈ M := hpw ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [isIncOmega1TowerF, realize_and, realize_and, realize_isFunc hT hw1M hpwM hAM,
    IsIncOmega1TowerIn, hw1, hpw]
  refine and_congr_right fun hAF => ?_
  have hAppMem : ∀ α ∈ aleph1In M, apply (ρ A) α ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    fun α hα => (ZFSet.pair_mem_prod.mp (hAF.1 (pair_apply_mem (isFunction_of_isFunc hAF)
      ((dom_eq_of_isFunc hAF).symm ▸ hα)))).2
  have hAppPair : ∀ α ∈ aleph1In M, ZFSet.pair α (apply (ρ A) α) ∈ ρ A := fun α hα =>
    pair_apply_mem (isFunction_of_isFunc hAF) ((dom_eq_of_isFunc hAF).symm ▸ hα)
  refine and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT hw1M, hw1]
    refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    constructor
    · intro h
      have h1 := h (apply (ρ A) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hAM),
        realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ hAppMem α hα))] at h1
      exact h1 (hAppPair α hα)
    · intro hInf a ha
      rw [realize_imp, realize_pairMemF (by simpa using hAM),
        realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ ha))]
      intro hαa
      exact (apply_eq_of_mem (isFunction_of_isFunc hAF) hαa).symm ▸ hInf
  · rw [realize_ball_of_transitive hT hw1M, hw1]
    refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    refine forall_congr' fun β => imp_congr_right fun hβ => ?_
    rw [realize_imp, realize_mem, realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    refine imp_congr_right fun _ => ?_
    constructor
    · intro h
      have h1 := h (apply (ρ A) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hAM),
        realize_ball_of_transitive hT (by simpa using hpwM)] at h1
      simp only [envCons_succ, hpw] at h1
      have h2 := h1 (hAppPair α hα) (apply (ρ A) β) (hAppMem β hβ)
      rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_and, realize_not,
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ hAppMem α hα)),
        realize_almostSubsetF (by simpa using hw) (hT hpwM (hpw ▸ hAppMem β hβ))] at h2
      exact h2 (hAppPair β hβ)
    · intro hInc a ha
      rw [realize_imp, realize_pairMemF (by simpa using hAM),
        realize_ball_of_transitive hT (by simpa using hpwM)]
      intro hαa b hb
      rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_and, realize_not,
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ ha)),
        realize_almostSubsetF (by simpa using hw) (hT hpwM hb)]
      intro hβb
      have hae : a = apply (ρ A) α := (apply_eq_of_mem (isFunction_of_isFunc hAF) hαa).symm
      have hbe : b = apply (ρ A) β := (apply_eq_of_mem (isFunction_of_isFunc hAF) hβb).symm
      exact hae ▸ hbe ▸ hInc

/-- `v_t = ZFSet.pair (ZFSet.pair v_ξ v_α) v_k`. -/
def ZFFormula.isTripleF (ξ α k t : ℕ) : ZFFormula :=
  bex t (bex 0 (.and (isPair 0 (k + 2) (t + 2)) (isPair (ξ + 2) (α + 2) 0)))

theorem realize_isTripleF {ξ α k t : ℕ} {ρ : ℕ → ZFSet.{u}} (ht : ρ t ∈ M) :
    Realize M (isTripleF ξ α k t) ρ ↔ ρ t = ZFSet.pair (ZFSet.pair (ρ ξ) (ρ α)) (ρ k) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isTripleF, realize_bex_of_transitive hT ht]
  constructor
  · rintro ⟨q, hqt, hq⟩
    rw [realize_bex_of_transitive hT (hT ht hqt)] at hq
    obtain ⟨u, huq, hu⟩ := hq
    rw [realize_and, realize_isPair hT (by simpa using ht),
      realize_isPair hT (hT (hT ht hqt) huq)] at hu
    simp only [envCons_zero, envCons_succ] at hu
    exact hu.2 ▸ hu.1
  · intro heq
    refine ⟨{ZFSet.pair (ρ ξ) (ρ α)}, heq ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ?_⟩
    rw [realize_bex_of_transitive hT (hT ht (heq ▸ ZFSet.mem_pair.mpr (Or.inl rfl)))]
    refine ⟨ZFSet.pair (ρ ξ) (ρ α), ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_and, realize_isPair hT (by simpa using ht),
      realize_isPair hT (hT (hT ht (heq ▸ ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl))]
    exact ⟨heq, rfl⟩

/-- `v_t ∈ nsvTriplesIn M v_C` (assuming `ρ w = ω`, `ρ w1 = ω₁^M`, `ρ C ∈ M`, `ρ t ∈ M`). -/
def ZFFormula.memNSVTriplesF (w w1 C t : ℕ) : ZFFormula :=
  bex w1 (bex (w1 + 1) (bex (w + 2)
    (.and (isTripleF 2 1 0 (t + 3))
      (.and (.mem 2 1)
        (ball (C + 3) (.not (.and (.mem 3 0) (.or (.mem 0 2) (.eq 0 2)))))))))

theorem realize_memNSVTriplesF {w w1 C t : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hw1 : ρ w1 = aleph1In M) (hCM : ρ C ∈ M) (htM : ρ t ∈ M) :
    Realize M (memNSVTriplesF w w1 C t) ρ ↔ ρ t ∈ nsvTriplesIn M (ρ C) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [memNSVTriplesF, mem_nsvTriplesIn, realize_bex_of_transitive hT hw1M, hw1]
  refine exists_congr fun ξ => and_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa using hw1M)]
  simp only [envCons_succ, hw1]
  refine exists_congr fun α => and_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa using hwM)]
  simp only [envCons_succ, hw]
  refine exists_congr fun k => and_congr_right fun _ => ?_
  rw [realize_and, realize_and, realize_isTripleF (by simpa using htM), realize_mem,
    realize_ball_of_transitive hT (by simpa using hCM)]
  simp only [realize_not, realize_and, realize_or, realize_mem, realize_eq,
    envCons_zero, envCons_succ]

/-- `v_n ∈ nsvBasicSet v_A v_ξ v_α v_k` (assuming `A : ω₁ → 𝒫(ω)` and `ξ, α ∈ ω₁`). -/
def ZFFormula.memNSVBasicF (pw A ξ α k n : ℕ) : ZFFormula :=
  .and (bex pw (.and (pairMemF (α + 1) 0 (A + 1)) (.mem (n + 1) 0)))
    (.and (ball pw ((pairMemF (ξ + 1) 0 (A + 1)).imp (.not (.mem (n + 1) 0))))
      (.not (.mem n k)))

theorem realize_memNSVBasicF {pw A ξ α k n : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega) (hAM : ρ A ∈ M)
    (hAF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) (ρ A))
    (hξ : ρ ξ ∈ aleph1In M) (hα : ρ α ∈ aleph1In M) :
    Realize M (memNSVBasicF pw A ξ α k n) ρ ↔
      ρ n ∈ nsvBasicSet (ρ A) (ρ ξ) (ρ α) (ρ k) := by
  have hT := TransitiveModel.trans (M := M)
  have hpwM : ρ pw ∈ M := hpw ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hαp := pair_apply_mem (isFunction_of_isFunc hAF) ((dom_eq_of_isFunc hAF).symm ▸ hα)
  have hξp := pair_apply_mem (isFunction_of_isFunc hAF) ((dom_eq_of_isFunc hAF).symm ▸ hξ)
  rw [memNSVBasicF, nsvBasicSet_mem_iff, realize_and, realize_and,
    realize_bex_of_transitive hT hpwM, realize_ball_of_transitive hT hpwM, realize_not,
    realize_mem, hpw]
  refine and_congr ?_ (and_congr ?_ Iff.rfl)
  · constructor
    · rintro ⟨a, _, ha⟩
      rw [realize_and, realize_pairMemF (by simpa using hAM), realize_mem] at ha
      exact (apply_eq_of_mem (isFunction_of_isFunc hAF) ha.1).symm ▸ ha.2
    · intro hn
      refine ⟨apply (ρ A) (ρ α), (ZFSet.pair_mem_prod.mp (hAF.1 hαp)).2, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using hAM), realize_mem]
      exact ⟨hαp, hn⟩
  · constructor
    · intro h
      have h1 := h (apply (ρ A) (ρ ξ)) (ZFSet.pair_mem_prod.mp (hAF.1 hξp)).2
      rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_not, realize_mem] at h1
      exact h1 hξp
    · intro hNot a _
      rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_not, realize_mem]
      intro hξa
      exact (apply_eq_of_mem (isFunction_of_isFunc hAF) hξa).symm ▸ hNot

/-- `NSVDisjoint v_A v_F0 v_F1` (assuming `F₀, F₁ ⊆ nsvTriplesIn M C`, `A : ω₁ → 𝒫(ω)`). -/
def ZFFormula.nsvDisjointF (w pw w1 A F0 F1 : ℕ) : ZFFormula :=
  ball F0 (ball (F1 + 1)
    (ball (w1 + 2) (ball (w1 + 3) (ball (w + 4) ((isTripleF 2 1 0 4).imp
      (ball (w1 + 5) (ball (w1 + 6) (ball (w + 7) ((isTripleF 2 1 0 6).imp
        (ball (w + 8) ((memNSVBasicF (pw + 9) (A + 9) 6 5 4 0).imp
          (.not (memNSVBasicF (pw + 9) (A + 9) 3 2 1 0)))))))))))))

theorem realize_nsvDisjointF {w pw w1 A F0 F1 : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hAM : ρ A ∈ M) (hF0M : ρ F0 ∈ M) (hF1M : ρ F1 ∈ M)
    (hAF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) (ρ A))
    {C : ZFSet.{u}} (hF0Sub : ρ F0 ⊆ nsvTriplesIn M C) (hF1Sub : ρ F1 ⊆ nsvTriplesIn M C) :
    Realize M (nsvDisjointF w pw w1 A F0 F1) ρ ↔ NSVDisjoint (ρ A) (ρ F0) (ρ F1) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [nsvDisjointF, realize_ball_of_transitive hT hF0M, NSVDisjoint]
  refine forall_congr' fun t₀ => imp_congr_right fun ht₀ => ?_
  rw [realize_ball_of_transitive hT (by simpa using hF1M)]
  refine forall_congr' fun t₁ => imp_congr_right fun ht₁ => ?_
  obtain ⟨ξ₀', hξ₀', α₀', hα₀', k₀', hk₀', ht₀', _, _⟩ := mem_nsvTriplesIn.mp (hF0Sub ht₀)
  obtain ⟨ξ₁', hξ₁', α₁', hα₁', k₁', hk₁', ht₁', _, _⟩ := mem_nsvTriplesIn.mp (hF1Sub ht₁)
  rw [realize_ball_of_transitive hT (by simpa using hw1M)]
  simp only [envCons_succ, hw1]
  constructor
  · intro h ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n hn₀ hn₁
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans ht₀')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    obtain ⟨h11, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans ht₁')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h11
    have h1 := h ξ₀ hξ₀'
    rw [realize_ball_of_transitive hT (by simpa using hw1M)] at h1
    have h2 := h1 α₀ (by simpa [hw1] using hα₀')
    rw [realize_ball_of_transitive hT (by simpa using hwM)] at h2
    have h3 := h2 k₀ (by simpa [hw] using hk₀')
    rw [realize_imp, realize_isTripleF (by simpa using hT hF0M ht₀),
      realize_ball_of_transitive hT (by simpa using hw1M)] at h3
    have h4 := h3 ht₀Eq ξ₁ (by simpa [hw1] using hξ₁')
    rw [realize_ball_of_transitive hT (by simpa using hw1M)] at h4
    have h5 := h4 α₁ (by simpa [hw1] using hα₁')
    rw [realize_ball_of_transitive hT (by simpa using hwM)] at h5
    have h6 := h5 k₁ (by simpa [hw] using hk₁')
    rw [realize_imp, realize_isTripleF (by simpa using hT hF1M ht₁),
      realize_ball_of_transitive hT (by simpa using hwM)] at h6
    have hnW : n ∈ ZFSet.omega := by
      have hαp := pair_apply_mem (isFunction_of_isFunc hAF) ((dom_eq_of_isFunc hAF).symm ▸ hα₀')
      exact ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp
        (ZFSet.pair_mem_prod.mp (hAF.1 hαp)).2).2 (nsvBasicSet_mem_iff.mp hn₀).1
    have h7 := h6 ht₁Eq n (by simpa [hw] using hnW)
    rw [realize_imp, realize_not,
      realize_memNSVBasicF (by simpa using hpw) (by simpa using hAM) (by simpa using hAF)
        (by simpa using hξ₀') (by simpa using hα₀'),
      realize_memNSVBasicF (by simpa using hpw) (by simpa using hAM) (by simpa using hAF)
        (by simpa using hξ₁') (by simpa using hα₁')] at h7
    exact h7 hn₀ hn₁
  · intro h ξ₀ hξ₀
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    intro α₀ hα₀
    rw [realize_ball_of_transitive hT (by simpa using hwM)]
    intro k₀ _
    rw [realize_imp, realize_isTripleF (by simpa using hT hF0M ht₀),
      realize_ball_of_transitive hT (by simpa using hw1M)]
    intro ht₀Eq ξ₁ hξ₁
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    intro α₁ hα₁
    rw [realize_ball_of_transitive hT (by simpa using hwM)]
    intro k₁ _
    rw [realize_imp, realize_isTripleF (by simpa using hT hF1M ht₁),
      realize_ball_of_transitive hT (by simpa using hwM)]
    intro ht₁Eq n _
    rw [realize_imp, realize_not,
      realize_memNSVBasicF (by simpa using hpw) (by simpa using hAM) (by simpa using hAF)
        (by simpa using hξ₀) (by simpa using (hw1 ▸ hα₀)),
      realize_memNSVBasicF (by simpa using hpw) (by simpa using hAM) (by simpa using hAF)
        (by simpa using (hw1 ▸ hξ₁)) (by simpa using (hw1 ▸ hα₁))]
    exact h ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n

/-- `IsFiniteIn M v_F` (assuming `ρ w = ω`). -/
def ZFFormula.nsvIsFiniteF (w F : ℕ) : ZFFormula :=
  bex w (hasInjectionF (F + 1) 0)

theorem realize_nsvIsFiniteF {w F : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hFM : ρ F ∈ M) :
    Realize M (nsvIsFiniteF w F) ρ ↔ IsFiniteIn M (ρ F) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [nsvIsFiniteF, realize_bex_of_transitive hT hwM,
    isFiniteIn_iff_exists_hasInjectionIn_omega hFM, hw]
  refine exists_congr fun n => and_congr_right fun hn => ?_
  rw [realize_hasInjectionF hT (by simpa using hFM) (hT TransitiveModel.omega_mem hn)]
  rfl

/-- `v_p ∈ (nsvPoset M v_A v_C).P`. -/
def ZFFormula.memNSVPosetPF (w pw w1 A C p : ℕ) : ZFFormula :=
  bex p (bex (p + 1) (bex 1 (bex 1
    (.and (isPair 1 0 (p + 4))
      (.and (ball 1 (memNSVTriplesF (w + 5) (w1 + 5) (C + 5) 0))
        (.and (ball 0 (memNSVTriplesF (w + 5) (w1 + 5) (C + 5) 0))
          (.and (nsvIsFiniteF (w + 4) 1)
            (.and (nsvIsFiniteF (w + 4) 0)
              (nsvDisjointF (w + 4) (pw + 4) (w1 + 4) (A + 4) 1 0)))))))))

theorem realize_memNSVPosetPF {w pw w1 A C p : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hAM : ρ A ∈ M) (hCM : ρ C ∈ M) (hpM : ρ p ∈ M)
    (hAF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) (ρ A)) :
    Realize M (memNSVPosetPF w pw w1 A C p) ρ ↔
      ρ p ∈ (nsvPoset M (ρ A) (ρ C) hAM hCM).P := by
  have hT := TransitiveModel.trans (M := M)
  rw [memNSVPosetPF, mem_nsvPoset_P hAM hCM, realize_bex_of_transitive hT hpM]
  constructor
  · rintro ⟨a, hap, ha⟩
    rw [realize_bex_of_transitive hT (by simpa using hpM)] at ha
    obtain ⟨b, hbp, hb⟩ := ha
    rw [realize_bex_of_transitive hT (by simpa using hT hpM hap)] at hb
    obtain ⟨F₀, hF₀a, hF₀⟩ := hb
    rw [realize_bex_of_transitive hT (by simpa using hT hpM hbp)] at hF₀
    obtain ⟨F₁, hF₁b, hF₁⟩ := hF₀
    have hF₀M : F₀ ∈ M := hT (hT hpM hap) hF₀a
    have hF₁M : F₁ ∈ M := hT (hT hpM hbp) hF₁b
    rw [realize_and, realize_and, realize_and, realize_and, realize_and,
      realize_isPair hT (by simpa using hpM),
      realize_ball_of_transitive hT (by simpa using hF₀M),
      realize_ball_of_transitive hT hF₁M,
      realize_nsvIsFiniteF (by simpa using hw) (by simpa using hF₀M),
      realize_nsvIsFiniteF (by simpa using hw) hF₁M] at hF₁
    obtain ⟨hpEq, h0S, h1S, h0Fin, h1Fin, hDisj⟩ := hF₁
    have h0Sub : F₀ ⊆ nsvTriplesIn M (ρ C) := fun t ht =>
      (realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1) (by simpa using hCM)
        (hT hF₀M ht)).mp (h0S t ht)
    have h1Sub : F₁ ⊆ nsvTriplesIn M (ρ C) := fun t ht =>
      (realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1) (by simpa using hCM)
        (hT hF₁M ht)).mp (h1S t ht)
    rw [realize_nsvDisjointF (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
      (by simpa using hAM) (by simpa using hF₀M) hF₁M (by simpa using hAF) h0Sub h1Sub] at hDisj
    exact ⟨F₀, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mpr ⟨hF₀M, h0Sub, h0Fin⟩,
      F₁, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mpr ⟨hF₁M, h1Sub, h1Fin⟩, hpEq, hDisj⟩
  · rintro ⟨F₀, hF₀, F₁, hF₁, hpEq, hDisj⟩
    obtain ⟨hF₀M, h0Sub, h0Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₀
    obtain ⟨hF₁M, h1Sub, h1Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₁
    have haP : ({F₀} : ZFSet.{u}) ∈ ρ p := hpEq ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    have hbP : ({F₀, F₁} : ZFSet.{u}) ∈ ρ p := hpEq ▸ ZFSet.mem_pair.mpr (Or.inr rfl)
    refine ⟨{F₀}, haP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hpM)]
    refine ⟨{F₀, F₁}, hbP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hpM haP)]
    refine ⟨F₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hpM hbP)]
    refine ⟨F₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_and, realize_and, realize_and, realize_and,
      realize_isPair hT (by simpa using hpM),
      realize_ball_of_transitive hT (by simpa using hF₀M),
      realize_ball_of_transitive hT hF₁M,
      realize_nsvIsFiniteF (by simpa using hw) (by simpa using hF₀M),
      realize_nsvIsFiniteF (by simpa using hw) hF₁M,
      realize_nsvDisjointF (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
        (by simpa using hAM) (by simpa using hF₀M) hF₁M (by simpa using hAF) h0Sub h1Sub]
    exact ⟨hpEq,
      fun t ht => (realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1)
        (by simpa using hCM) (hT hF₀M ht)).mpr (h0Sub ht),
      fun t ht => (realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1)
        (by simpa using hCM) (hT hF₁M ht)).mpr (h1Sub ht),
      h0Fin, h1Fin, hDisj⟩

/-- Compatibility of `v_p` and `v_q` in `nsvPoset M v_A v_C` (assuming `p, q ∈ P`). -/
def ZFFormula.nsvCompatF (w pw w1 A p q : ℕ) : ZFFormula :=
  bex p (bex (p + 1) (bex 1 (bex 1 (.and (isPair 1 0 (p + 4))
    (bex (q + 4) (bex (q + 5) (bex 1 (bex 1 (.and (isPair 1 0 (q + 8))
      (.and (nsvDisjointF (w + 8) (pw + 8) (w1 + 8) (A + 8) 5 0)
        (nsvDisjointF (w + 8) (pw + 8) (w1 + 8) (A + 8) 1 4)))))))))))

theorem realize_nsvCompatF {w pw w1 A p q : ℕ} {ρ : ℕ → ZFSet.{u}}
    {A₀ C p₀ q₀ : ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hA : ρ A = A₀) (hp : ρ p = p₀) (hq : ρ q = q₀)
    (hAM : A₀ ∈ M) (hCM : C ∈ M)
    (hAF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) A₀)
    (hpP : p₀ ∈ (nsvPoset M A₀ C hAM hCM).P)
    (hqP : q₀ ∈ (nsvPoset M A₀ C hAM hCM).P) :
    Realize M (nsvCompatF w pw w1 A p q) ρ ↔
      (nsvPoset M A₀ C hAM hCM).Compat p₀ q₀ := by
  have hT := TransitiveModel.trans (M := M)
  have hpM : p₀ ∈ M := hT (nsvPoset M A₀ C hAM hCM).P_mem hpP
  have hqM : q₀ ∈ M := hT (nsvPoset M A₀ C hAM hCM).P_mem hqP
  have hpM' : ρ p ∈ M := hp ▸ hpM
  have hqM' : ρ q ∈ M := hq ▸ hqM
  obtain ⟨F₀, hF₀, F₁, hF₁, hpEq, _⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨G₀, hG₀, G₁, hG₁, hqEq, _⟩ := (mem_nsvPoset_P hAM hCM).mp hqP
  obtain ⟨hF₀M, hF₀S, _⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₀
  obtain ⟨hF₁M, hF₁S, _⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₁
  obtain ⟨hG₀M, hG₀S, _⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hG₀
  obtain ⟨hG₁M, hG₁S, _⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hG₁
  have hCompatRhs : (nsvPoset M A₀ C hAM hCM).Compat p₀ q₀ ↔
      NSVDisjoint A₀ F₀ G₁ ∧ NSVDisjoint A₀ G₀ F₁ := by
    rw [hpEq, hqEq]
    exact nsvPoset_compat_iff hAM hCM (hpEq ▸ hpP) (hqEq ▸ hqP)
  rw [hCompatRhs, nsvCompatF, realize_bex_of_transitive hT hpM']
  constructor
  · rintro ⟨a, hap, ha⟩
    rw [realize_bex_of_transitive hT (by simpa using hpM')] at ha
    obtain ⟨b, hbp, hb⟩ := ha
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hap)] at hb
    obtain ⟨F₀', hF₀'a, hF₀'⟩ := hb
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hbp)] at hF₀'
    obtain ⟨F₁', hF₁'b, hF₁'⟩ := hF₀'
    rw [realize_and, realize_isPair hT (by simpa using hpM'),
      realize_bex_of_transitive hT (by simpa using hqM')] at hF₁'
    obtain ⟨hpEq', c, hcq, hc⟩ := hF₁'
    simp only [envCons_zero, envCons_succ, hp] at hpEq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpEq'.symm.trans hpEq)
    rw [realize_bex_of_transitive hT (by simpa using hqM')] at hc
    obtain ⟨d, hdq, hd⟩ := hc
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hcq)] at hd
    obtain ⟨G₀', hG₀'c, hG₀'⟩ := hd
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hdq)] at hG₀'
    obtain ⟨G₁', hG₁'d, hG₁'⟩ := hG₀'
    rw [realize_and, realize_isPair hT (by simpa using hqM'), realize_and] at hG₁'
    obtain ⟨hqEq', hD1, hD2⟩ := hG₁'
    simp only [envCons_zero, envCons_succ, hq] at hqEq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqEq'.symm.trans hqEq)
    rw [realize_nsvDisjointF (w := w + 8) (pw := pw + 8) (w1 := w1 + 8) (A := A + 8)
      (F0 := 5) (F1 := 0) (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
      (by simpa [hA] using hAM) (by simpa using hF₀M) hG₁M (by simpa [hA] using hAF) hF₀S hG₁S]
      at hD1
    rw [realize_nsvDisjointF (w := w + 8) (pw := pw + 8) (w1 := w1 + 8) (A := A + 8)
      (F0 := 1) (F1 := 4) (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
      (by simpa [hA] using hAM) (by simpa using hG₀M) (by simpa using hF₁M)
      (by simpa [hA] using hAF) hG₀S hF₁S] at hD2
    simp only [envCons_zero, envCons_succ, hA] at hD1 hD2
    exact ⟨hD1, hD2⟩
  · rintro ⟨hD1, hD2⟩
    have haP : ({F₀} : ZFSet.{u}) ∈ ρ p := (hp.trans hpEq) ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    have hbP : ({F₀, F₁} : ZFSet.{u}) ∈ ρ p := (hp.trans hpEq) ▸ ZFSet.mem_pair.mpr (Or.inr rfl)
    have hcQ : ({G₀} : ZFSet.{u}) ∈ ρ q := (hq.trans hqEq) ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    have hdQ : ({G₀, G₁} : ZFSet.{u}) ∈ ρ q := (hq.trans hqEq) ▸ ZFSet.mem_pair.mpr (Or.inr rfl)
    refine ⟨{F₀}, haP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hpM')]
    refine ⟨{F₀, F₁}, hbP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' haP)]
    refine ⟨F₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hbP)]
    refine ⟨F₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_isPair hT (by simpa using hpM'),
      realize_bex_of_transitive hT (by simpa using hqM')]
    refine ⟨by simpa [hp] using hpEq, {G₀}, hcQ, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hqM')]
    refine ⟨{G₀, G₁}, hdQ, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hcQ)]
    refine ⟨G₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hdQ)]
    refine ⟨G₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_isPair hT (by simpa using hqM'), realize_and,
      realize_nsvDisjointF (w := w + 8) (pw := pw + 8) (w1 := w1 + 8) (A := A + 8)
        (F0 := 5) (F1 := 0) (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
        (by simpa [hA] using hAM) (by simpa using hF₀M) hG₁M (by simpa [hA] using hAF) hF₀S hG₁S,
      realize_nsvDisjointF (w := w + 8) (pw := pw + 8) (w1 := w1 + 8) (A := A + 8)
        (F0 := 1) (F1 := 4) (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
        (by simpa [hA] using hAM) (by simpa using hG₀M) (by simpa using hF₁M)
        (by simpa [hA] using hAF) hG₀S hF₁S]
    simp only [envCons_zero, envCons_succ, hA, hq]
    exact ⟨hqEq, hD1, hD2⟩

/-- Closed first-order ZF sentence asserting `ExistsNSVTowerIn`. -/
def existsNSVTowerSentence : ZFFormula :=
  -- `3=w, 2=w1, 1=pw, 0=A`; inside `∀ C, ...`: `4=w, 3=w1, 2=pw, 1=A, 0=C`;
  -- inside `∀ U, ...`: `5=w, 4=w1, 3=pw, 2=A, 1=C, 0=U`.
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 2 0)
        (.ex (.and (isIncOmega1TowerF 3 1 2 0)
          (.all ((isClubF 3 0).imp
            (.all ((ZFFormula.and (ball 0 (memNSVPosetPF 6 4 5 3 2 0))
              (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
                (.not (nsvCompatF 7 5 6 4 1 0)))))).imp
              (hasInjectionF 0 5))))))))))))

theorem isSentence_existsNSVTowerSentence : existsNSVTowerSentence.IsSentence := by
  have h0 : (isOmega 0).freeBound ≤ 1 := by decide
  have h1 : (isCardSuccF 1 0).freeBound ≤ 2 := by decide
  have h2 : (isPowersetF 2 0).freeBound ≤ 3 := by decide
  have h3 : (isIncOmega1TowerF 3 1 2 0).freeBound ≤ 4 := by decide
  have h4 : (isClubF 3 0).freeBound ≤ 5 := by decide
  have h5 : (memNSVPosetPF 6 4 5 3 2 0).freeBound ≤ 7 := by decide
  have h6 : (nsvCompatF 7 5 6 4 1 0).freeBound ≤ 8 := by decide
  have h7 : (hasInjectionF 0 5).freeBound ≤ 6 := by decide
  unfold IsSentence existsNSVTowerSentence
  simp only [ZFFormula.all, ZFFormula.imp, ZFFormula.ball, ZFFormula.bex, freeBound]
  omega

theorem satisfies_existsNSVTowerSentence {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M existsNSVTowerSentence ↔ ExistsNSVTowerIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies existsNSVTowerSentence ExistsNSVTowerIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, pw, hpwM, hPW', A, hAM, hTower, hAllC⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hPW'
    simp only [envCons_zero, envCons_succ] at hPW'; subst hPW'
    rw [realize_isIncOmega1TowerF (w := 3) (pw := 1) (w1 := 2) (A := 0) rfl rfl rfl hAM] at hTower
    rw [realize_all] at hAllC
    refine ⟨A, hAM, hTower, fun C hCM hClub U hUM hAnti => ?_⟩
    have hC := hAllC C hCM
    rw [realize_imp, realize_isClubF (w1 := 3) (C := 0) rfl hCM, realize_all] at hC
    have hU := hC hClub U hUM
    rw [realize_imp, realize_and, realize_ball_of_transitive hT hUM,
      realize_ball_of_transitive hT hUM,
      realize_hasInjectionF hT hUM (by simpa using hW)] at hU
    refine hU ⟨fun p hp => (realize_memNSVPosetPF (w := 6) (pw := 4) (w1 := 5) (A := 3) (C := 2)
        (p := 0) rfl rfl rfl hAM hCM (hT hUM hp) hTower.1).mpr (hAnti.1 hp), fun p hp => ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using hUM)]
    intro q hq
    rw [realize_imp, realize_not, realize_eq, realize_not]
    have hComp := realize_nsvCompatF (M := M) (w := 7) (pw := 5) (w1 := 6) (A := 4) (p := 1)
      (q := 0) (ρ := envCons q (envCons p (envCons U (envCons C (envCons A
        (envCons (TransitiveModel.powersetIn M ZFSet.omega)
          (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅)))))))))
      (A₀ := A) (C := C) (p₀ := p) (q₀ := q)
      rfl rfl rfl rfl rfl rfl hAM hCM hTower.1 (hAnti.1 hp) (hAnti.1 hq)
    rw [hComp]
    exact fun hne => hAnti.2 p hp q hq hne
  · rintro ⟨A, hAM, hTower, hAllC⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      A, hAM,
      (realize_isIncOmega1TowerF (w := 3) (pw := 1) (w1 := 2) (A := 0) rfl rfl rfl hAM).mpr hTower,
      ?_⟩
    rw [realize_all]
    intro C hCM
    rw [realize_imp, realize_isClubF (w1 := 3) (C := 0) rfl hCM, realize_all]
    intro hClub U hUM
    rw [realize_imp, realize_and, realize_ball_of_transitive hT hUM,
      realize_ball_of_transitive hT hUM,
      realize_hasInjectionF hT hUM (by simpa using hW)]
    rintro ⟨hSub, hIncomp⟩
    have hSubP : U ⊆ (nsvPoset M A C hAM hCM).P := fun p hp =>
      (realize_memNSVPosetPF (M := M) (w := 6) (pw := 4) (w1 := 5) (A := 3) (C := 2) (p := 0)
        (ρ := envCons p (envCons U (envCons C (envCons A
          (envCons (TransitiveModel.powersetIn M ZFSet.omega)
            (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅))))))))
        rfl rfl rfl hAM hCM (hT hUM hp) hTower.1).mp (hSub p hp)
    refine hAllC C hCM hClub U hUM ⟨hSubP, fun p hp q hq hne => ?_⟩
    have h1 := hIncomp p hp
    rw [realize_ball_of_transitive hT (by simpa using hUM)] at h1
    have h2 := h1 q hq
    rw [realize_imp, realize_not, realize_eq, realize_not] at h2
    have hComp := realize_nsvCompatF (M := M) (w := 7) (pw := 5) (w1 := 6) (A := 4) (p := 1)
      (q := 0) (ρ := envCons q (envCons p (envCons U (envCons C (envCons A
        (envCons (TransitiveModel.powersetIn M ZFSet.omega)
          (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅)))))))))
      (A₀ := A) (C := C) (p₀ := p) (q₀ := q)
      rfl rfl rfl rfl rfl rfl hAM hCM hTower.1 (hSubP hp) (hSubP hq)
    rw [hComp] at h2
    exact h2 hne

end NSVDefinitions

/-! ### Section 3: General CCC Club-Containment Lemma (`ccc_club_contains_ground_club`) -/

section CCCClubContainment

/-- Helper: `Orbits` of finite iterations of `h` starting at `β₀` lies in `M`. -/
private theorem closedOrd_orbits_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {h β₀ : ZFSet.{u}} (hM : h ∈ M) (hβ₀ : β₀ ∈ aleph1In M) :
    ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega, ZFSet.IsFunc (insert n n) (aleph1In M) s ∧
        ZFSet.pair ∅ β₀ ∈ s ∧
        ∀ j ∈ n, ∀ x ∈ aleph1In M, ZFSet.pair j x ∈ s →
          ∀ y ∈ aleph1In M, ZFSet.pair (insert j j) y ∈ s → ZFSet.pair x y ∈ h)
      (finSeqs (aleph1In M)) ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ∃ m ∈ ρ 1, m = insert n n ∧ ZFSet.IsFunc m (ρ 2) (ρ 0) ∧
        ZFSet.pair (ρ 3) (ρ 4) ∈ ρ 0 ∧
        ∀ j ∈ n, ∀ j' ∈ ρ 1, j' = insert j j →
          ∀ x ∈ ρ 2, ZFSet.pair j x ∈ ρ 0 →
            ∀ y ∈ ρ 2, ZFSet.pair j' y ∈ ρ 0 → ZFSet.pair x y ∈ ρ 5) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isSucc 1 0).and
      ((PureDelta0.isFunc 0 4 2).and ((PureDelta0.pair_mem 5 6 2).and
        (PureDelta0.ball 1 (PureDelta0.ball 4 ((PureDelta0.isSucc 1 0).imp
          (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 5).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 2 0 6).imp
              (PureDelta0.pair_mem 1 0 11))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, ∅, β₀, h] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact hW
    · exact h1M
    · exact TransitiveModel.empty_mem M
    · exact TransitiveModel.trans h1M hβ₀
    · exact hM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => ⟨?_, ?_⟩
    · rintro ⟨m, _, rfl, hf, h0, hstep⟩
      exact ⟨hf, h0, fun j hj x hx hjx y hy hjy =>
        hstep j hj (insert j j) (ZFSet.omega_succ (isOrdinal_omega.isTransitive _ hn hj))
          rfl x hx hjx y hy hjy⟩
    · rintro ⟨hf, h0, hstep⟩
      exact ⟨insert n n, ZFSet.omega_succ hn, rfl, hf, h0, fun j hj j' _ hj' x hx hjx y hy hjy =>
        hstep j hj x hx hjx y hy (hj' ▸ hjy)⟩) (finSeqs_mem_of_mem h1M)

/-- Construct the `ω`-orbit `seq : ω → ω₁^M` in `M` with `seq(0) = β₀` and
`seq(k + 1) = h(seq(k))`. -/
private theorem closedOrd_seq_exists {M : Set ZFSet.{u}} [TransitiveModel M]
    {h β₀ : ZFSet.{u}} (hM : h ∈ M) (hFunc : ZFSet.IsFunc (aleph1In M) (aleph1In M) h)
    (hβ₀ : β₀ ∈ aleph1In M) :
    ∃ seq ∈ M, ZFSet.IsFunc ZFSet.omega (aleph1In M) seq ∧
      apply seq (zfNat 0) = β₀ ∧
      ∀ k : ℕ, apply seq (zfNat (k + 1)) = apply h (apply seq (zfNat k)) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let Orbits := ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega, ZFSet.IsFunc (insert n n) (aleph1In M) s ∧
      ZFSet.pair ∅ β₀ ∈ s ∧
      ∀ j ∈ n, ∀ x ∈ aleph1In M, ZFSet.pair j x ∈ s →
        ∀ y ∈ aleph1In M, ZFSet.pair (insert j j) y ∈ s → ZFSet.pair x y ∈ h)
    (finSeqs (aleph1In M))
  have hOrbitsM : Orbits ∈ M := closedOrd_orbits_mem hM hβ₀
  have hOrbUnique : ∀ s₁ ∈ Orbits, ∀ s₂ ∈ Orbits, ∀ k : ℕ,
      ∀ x₁ x₂, ZFSet.pair (zfNat k) x₁ ∈ s₁ → ZFSet.pair (zfNat k) x₂ ∈ s₂ → x₁ = x₂ := by
    intro s₁ hs₁ s₂ hs₂ k
    obtain ⟨_, n₁, hn₁, hf₁, h0₁, hst₁⟩ := ZFSet.mem_sep.mp hs₁
    obtain ⟨_, n₂, hn₂, hf₂, h0₂, hst₂⟩ := ZFSet.mem_sep.mp hs₂
    induction k with
    | zero =>
      intro x₁ x₂ h1 h2
      have e1 := (isFunction_of_isFunc hf₁).2 ∅ x₁ β₀ h1 h0₁
      have e2 := (isFunction_of_isFunc hf₂).2 ∅ x₂ β₀ h2 h0₂
      exact e1.trans e2.symm
    | succ k ih =>
      intro x₁ x₂ h1 h2
      have hk1 : zfNat k ∈ n₁ := by
        have hm := (ZFSet.pair_mem_prod.mp (hf₁.1 h1)).1
        obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
        exact zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hm))
      have hk2 : zfNat k ∈ n₂ := by
        have hm := (ZFSet.pair_mem_prod.mp (hf₂.1 h2)).1
        obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
        exact zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hm))
      obtain ⟨y₁, hy₁, _⟩ := hf₁.2 (zfNat k) (ZFSet.mem_insert_of_mem _ hk1)
      obtain ⟨y₂, hy₂, _⟩ := hf₂.2 (zfNat k) (ZFSet.mem_insert_of_mem _ hk2)
      have hyEq : y₁ = y₂ := ih y₁ y₂ hy₁ hy₂
      have hp1 := hst₁ (zfNat k) hk1 y₁ (ZFSet.pair_mem_prod.mp (hf₁.1 hy₁)).2 hy₁
        x₁ (ZFSet.pair_mem_prod.mp (hf₁.1 h1)).2 h1
      have hp2 := hst₂ (zfNat k) hk2 y₂ (ZFSet.pair_mem_prod.mp (hf₂.1 hy₂)).2 hy₂
        x₂ (ZFSet.pair_mem_prod.mp (hf₂.1 h2)).2 h2
      exact (isFunction_of_isFunc hFunc).2 y₁ x₁ x₂ hp1 (hyEq ▸ hp2)
  have hOrbExists : ∀ k : ℕ, ∃ s ∈ Orbits, ZFSet.IsFunc (zfNat (k + 1)) (aleph1In M) s := by
    intro k; induction k with
    | zero =>
      let s0 : ZFSet.{u} := {ZFSet.pair ∅ β₀}
      have hs0F : ZFSet.IsFunc (zfNat 1) (aleph1In M) s0 := by
        refine ⟨fun p hp => by
          rw [ZFSet.mem_singleton.mp hp]
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hβ₀⟩, fun j hj => ?_⟩
        have hj0 : j = ∅ := by
          rcases ZFSet.mem_insert_iff.mp hj with rfl | h
          · rfl
          · exact (ZFSet.notMem_empty _ h).elim
        subst hj0
        exact ⟨β₀, ZFSet.mem_singleton.mpr rfl, fun y hy => (ZFSet.pair_inj.mp
          (ZFSet.mem_singleton.mp hy)).2⟩
      exact ⟨s0, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat 1, zfNat_mem_omega 1, hs0F⟩,
        zfNat 0, zfNat_mem_omega 0, hs0F, ZFSet.mem_singleton.mpr rfl,
        fun _ hj => (ZFSet.notMem_empty _ hj).elim⟩, hs0F⟩
    | succ k ih =>
      obtain ⟨s, hsO, hsF⟩ := ih
      obtain ⟨_, n, hnW, hsF', h0s, hst⟩ := ZFSet.mem_sep.mp hsO
      have hkn : zfNat.{u} k ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr (by omega)
      obtain ⟨xk, hkxk, _⟩ := hsF.2 (zfNat k) hkn
      have hxk1 : xk ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hsF.1 hkxk)).2
      let yk := apply h xk
      have hyk1 : yk ∈ aleph1In M := apply_mem_codomain hFunc hxk1
      have hxyh : ZFSet.pair xk yk ∈ h :=
        pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ hxk1)
      let s' := insert (ZFSet.pair (zfNat (k + 1)) yk) s
      have hs'F : ZFSet.IsFunc (zfNat (k + 2)) (aleph1In M) s' := by
        refine ⟨fun p hp => (ZFSet.mem_insert_iff.mp hp).elim
          (fun hEq => hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hyk1⟩)
          (fun hp' => let ⟨j, hj, y, hy, hEq⟩ := ZFSet.mem_prod.mp (hsF.1 hp')
            hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hj, hy⟩), fun j hj => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
        · refine ⟨yk, ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hEq | hIn
          · exact (ZFSet.pair_inj.mp hEq).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hIn)).1).elim
        · obtain ⟨y, hjy, hU⟩ := hsF.2 j hjOld
          refine ⟨y, ZFSet.mem_insert_of_mem _ hjy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hEq | hIn
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hEq).1 ▸ hjOld)).elim
          · exact hU y' hIn
      have hnEq : n = zfNat k := by
        have hDomEq : insert n n = zfNat (k + 1) :=
          (dom_eq_of_isFunc hsF').symm.trans (dom_eq_of_isFunc hsF)
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
        exact congrArg zfNat (Nat.succ.inj (zfNat_injective hDomEq))
      subst hnEq
      refine ⟨s', ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat (k + 2), zfNat_mem_omega (k + 2), hs'F⟩,
        zfNat (k + 1), zfNat_mem_omega (k + 1), hs'F, ZFSet.mem_insert_of_mem _ h0s,
        fun j hj x hx hjx y hy hjy => ?_⟩, hs'F⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
      · have hjx' : ZFSet.pair (zfNat k) x ∈ s := by
          rcases ZFSet.mem_insert_iff.mp hjx with hEq | hIn
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hEq).1 ▸ hkn)).elim
          · exact hIn
        have hxEq : x = xk := (isFunction_of_isFunc hsF).2 (zfNat k) x xk hjx' hkxk
        have hyEq : y = yk := by
          rcases ZFSet.mem_insert_iff.mp hjy with hEq | hIn
          · exact (ZFSet.pair_inj.mp hEq).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hIn)).1).elim
        exact hxEq ▸ hyEq ▸ hxyh
      · have hjx' : ZFSet.pair j x ∈ s := by
          rcases ZFSet.mem_insert_iff.mp hjx with hEq | hIn
          · have h1 := (ZFSet.pair_inj.mp hEq).1
            exact (ZFSet.mem_asymm (zfNat_mem_iff.mpr (by omega : k < k + 1)) (h1 ▸ hjOld)).elim
          · exact hIn
        have hjy' : ZFSet.pair (insert j j) y ∈ s := by
          rcases ZFSet.mem_insert_iff.mp hjy with hEq | hIn
          · obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjOld)
            have h1 := zfNat_injective (show zfNat.{u} (m + 1) = zfNat (k + 1) from
              (ZFSet.pair_inj.mp hEq).1)
            have h2 := zfNat_mem_iff.mp hjOld
            omega
          · exact hIn
        exact hst j hjOld x hx hjx' y hy hjy'
  let seq := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ x ∈ aleph1In M, pr = ZFSet.pair n x ∧
      ∃ s ∈ Orbits, ZFSet.pair n x ∈ s) (ZFSet.prod ZFSet.omega (aleph1In M))
  have hSeqM : seq ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair n x ∧ ∃ s ∈ ρ 3, ZFSet.pair n x ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.pair_mem 2 1 0))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, Orbits] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW h1M)
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega (aleph1In M) seq := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨s, hsO, hsF⟩ := hOrbExists k
    obtain ⟨x, hkx, _⟩ := hsF.2 (zfNat k) (zfNat_mem_iff.mpr (by omega))
    have hx1 := (ZFSet.pair_mem_prod.mp (hsF.1 hkx)).2
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hx1⟩,
      zfNat k, zfNat_mem_omega k, x, hx1, rfl, s, hsO, hkx⟩, fun x' hx' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, s', hs'O, hkx'⟩ := ZFSet.mem_sep.mp hx'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hOrbUnique s' hs'O s hsO k x' x hkx' hkx
  refine ⟨seq, hSeqM, hSeqFunc, ?_, fun k => ?_⟩
  · obtain ⟨s, hsO, _⟩ := hOrbExists 0
    obtain ⟨_, _, _, _, h0s, _⟩ := ZFSet.mem_sep.mp hsO
    exact apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, hβ₀⟩,
        ∅, ZFSet.omega_zero, β₀, hβ₀, rfl, s, hsO, h0s⟩)
  · obtain ⟨s, hsO, hsF⟩ := hOrbExists (k + 1)
    obtain ⟨_, n, hn, hsF', _, hst⟩ := ZFSet.mem_sep.mp hsO
    have hnEq : n = zfNat (k + 1) := by
      have hDomEq : insert n n = zfNat (k + 2) :=
        (dom_eq_of_isFunc hsF').symm.trans (dom_eq_of_isFunc hsF)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact congrArg zfNat (Nat.succ.inj (zfNat_injective hDomEq))
    subst hnEq
    obtain ⟨x, hkx, _⟩ := hsF.2 (zfNat k) (zfNat_mem_iff.mpr (by omega))
    obtain ⟨y, hk1y, _⟩ := hsF.2 (zfNat (k + 1)) (zfNat_mem_iff.mpr (by omega))
    have hx1 := (ZFSet.pair_mem_prod.mp (hsF.1 hkx)).2
    have hy1 := (ZFSet.pair_mem_prod.mp (hsF.1 hk1y)).2
    have hxSeq : apply seq (zfNat k) = x :=
      apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hx1⟩,
          zfNat k, zfNat_mem_omega k, x, hx1, rfl, s, hsO, hkx⟩)
    have hySeq : apply seq (zfNat (k + 1)) = y :=
      apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega (k + 1), hy1⟩,
          zfNat (k + 1), zfNat_mem_omega (k + 1), y, hy1, rfl, s, hsO, hk1y⟩)
    rw [hxSeq, hySeq]
    exact (apply_eq_of_mem (isFunction_of_isFunc hFunc)
      (hst (zfNat k) (zfNat_mem_iff.mpr (by omega)) x hx1 hkx y hy1 hk1y)).symm

/-- Given `h : ω₁^M → ω₁^M` in `M` with `∀ β ∈ ω₁^M, β ∈ h(β)` and `β₀ ∈ ω₁^M`, there exists
`δ ∈ ω₁^M` with `β₀ ∈ δ` such that every `α ∈ δ` lies below some `b ∈ δ` with `apply h b ∈ δ`. -/
private theorem exists_closed_ordinal_above {M : Set ZFSet.{u}} [TransitiveModel M]
    {h β₀ : ZFSet.{u}} (hM : h ∈ M) (hFunc : ZFSet.IsFunc (aleph1In M) (aleph1In M) h)
    (hInc : ∀ β ∈ aleph1In M, β ∈ apply h β) (hβ₀ : β₀ ∈ aleph1In M) :
    ∃ δ ∈ aleph1In M, β₀ ∈ δ ∧ ∀ α ∈ δ, ∃ b ∈ δ, α ∈ b ∧ apply h b ∈ δ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  obtain ⟨seq, hSeqM, hSeqFunc, hSeq0, hSeqStep⟩ := closedOrd_seq_exists hM hFunc hβ₀
  let B := ran seq
  have hBM : B ∈ M := ran_mem hSeqM
  have hBSub : B ⊆ aleph1In M := fun x hx => by
    obtain ⟨n, hnx⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnx)).2
  have hBCnt : IsCountableIn M B :=
    isCountableIn_of_hasSurjectionIn hBM hW
      ⟨seq, hSeqM, ⟨fun p hp => by
        obtain ⟨n, hn, x, _, rfl⟩ := ZFSet.mem_prod.mp (hSeqFunc.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hp⟩⟩, hSeqFunc.2⟩,
       fun x hx => let ⟨n, hnx⟩ := mem_ran.mp hx
        ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnx)).1, hnx⟩⟩ isCountableIn_omega
  obtain ⟨γ, hγ1, hγBound⟩ := exists_bound_of_isCountableIn_aleph1 hBM hBSub hBCnt
  let δ := ZFSet.sUnion B
  have hδOrd : ZFSet.IsOrdinal δ := by
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr ⟨b, hbB, (h1Ord.mem (hBSub hbB)).isTransitive _ hxb hy⟩
    · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
      exact (h1Ord.mem (hBSub hbB)).mem hxb
  have hδSub : δ ⊆ γ := fun x hx => by
    obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
    exact (h1Ord.mem hγ1).isTransitive _ (hγBound b hbB) hxb
  have hδ1 : δ ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hδOrd (h1Ord.mem hγ1) with hlt | rfl | hgt
    · exact h1Ord.isTransitive _ hγ1 hlt
    · exact hγ1
    · exact (ZFSet.mem_irrefl γ (hδSub hgt)).elim
  have hSeqMemB : ∀ k : ℕ, apply seq (zfNat k) ∈ B := fun k =>
    mem_ran.mpr ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega k)⟩
  refine ⟨δ, hδ1, ZFSet.mem_sUnion.mpr ⟨apply seq (zfNat 1), hSeqMemB 1, ?_⟩, fun α hα => ?_⟩
  · rw [hSeqStep 0, hSeq0]; exact hInc β₀ hβ₀
  · obtain ⟨b, hbB, hαb⟩ := ZFSet.mem_sUnion.mp hα
    obtain ⟨n, hnb⟩ := mem_ran.mp hbB
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnb)).1
    have hbEq : b = apply seq (zfNat k) :=
      (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnb).symm
    subst hbEq
    have hbδ : apply seq (zfNat k) ∈ δ := ZFSet.mem_sUnion.mpr ⟨apply seq (zfNat (k + 1)),
      hSeqMemB (k + 1), by rw [hSeqStep k]; exact hInc _ (hBSub (hSeqMemB k))⟩
    have hhbδ : apply h (apply seq (zfNat k)) ∈ δ := ZFSet.mem_sUnion.mpr
      ⟨apply seq (zfNat (k + 2)), hSeqMemB (k + 2), by
        rw [hSeqStep (k + 1), ← hSeqStep k]; exact hInc _ (hBSub (hSeqMemB (k + 1)))⟩
    exact ⟨apply seq (zfNat k), hbδ, hαb, hhbδ⟩

/-- **General CCC Club-Containment Lemma (`ccc_club_contains_ground_club`):**
for any CTM `M`, any ccc forcing poset `poset` in `M`, any `M`-generic filter `G`, and any club
`C ⊆ ω₁^{M[G]}` in `M[G]`, there exists a ground-model club `C₀ ∈ M` with `C₀ ⊆ C`. -/
theorem ccc_club_contains_ground_club (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {C : ZFSet.{u}} (hCMG : C ∈ (M.extend poset hG).carrier)
    (hClub : IsClubIn (M.extend poset hG).carrier C) :
    ∃ C₀ ∈ M.carrier, IsClubIn M.carrier C₀ ∧ C₀ ⊆ C := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1MG : aleph1In M.carrier ∈ MG := subset_genericExtension poset hG.one_mem h1M
  have h1Ord : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  have hCSub : C ⊆ aleph1In M.carrier := h1Eq ▸ hClub.1
  -- In `MG`, define `f : ω₁^M → ω₁^M` picking the least `β ∈ C` strictly above `α`.
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier, ∃ β ∈ C, pr = ZFSet.pair α β ∧
      α ∈ β ∧ ∀ γ ∈ C, α ∈ γ → β ⊆ γ) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hfMG : f ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ β ∈ ρ 2, ρ 0 = ZFSet.pair α β ∧ α ∈ β ∧ ∀ γ ∈ ρ 2, α ∈ γ → β ⊆ γ) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.mem 1 0).and (PureDelta0.ball 4 ((PureDelta0.mem 2 0).imp
          (PureDelta0.subset 1 0))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, C] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1MG h1MG)
  have hfFunc : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    let S : Set Ordinal.{u} := { o | ∃ β ∈ C, o = β.rank ∧ α ∈ β }
    have hSne : S.Nonempty := by
      obtain ⟨β, hβC, hαβ⟩ := hClub.2.1 α (h1Eq.symm ▸ hα)
      exact ⟨β.rank, β, hβC, rfl, hαβ⟩
    obtain ⟨β₀, hβ₀C, hβ₀r, hαβ₀⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ γ ∈ C, α ∈ γ → β₀ ⊆ γ := fun γ hγC hαγ => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem (hCSub hβ₀C)) (h1Ord.mem (hCSub hγC)) with
        hlt | rfl | hgt
      · exact (h1Ord.mem (hCSub hγC)).isTransitive _ hlt
      · exact fun _ h => h
      · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨γ, hγC, rfl, hαγ⟩ (hβ₀r ▸ ZFSet.rank_lt_of_mem hgt)).elim
    refine ⟨β₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hCSub hβ₀C⟩,
      α, hα, β₀, hβ₀C, rfl, hαβ₀, hMin⟩, fun β₁ hβ₁ => ?_⟩
    obtain ⟨_, _, _, _, hβ₁C, hp, hαβ₁, hMin₁⟩ := ZFSet.mem_sep.mp hβ₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.ext fun x => ⟨fun hx => hMin₁ β₀ hβ₀C hαβ₀ hx, fun hx => hMin β₁ hβ₁C hαβ₁ hx⟩
  have hfProp : ∀ α ∈ aleph1In M.carrier, apply f α ∈ C ∧ α ∈ apply f α := fun α hα => by
    have hp := pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hα)
    obtain ⟨_, _, _, β, hβC, hEq, hαβ, _⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨hβC, hαβ⟩
  -- Apply `ccc_countable_approx` to get a ground-model countable covering `F ∈ M.carrier`.
  obtain ⟨F, hFM, hFFn, hFdom, hFCnt, hFCov⟩ :=
    ccc_countable_approx M poset hccc hG h1M h1M hfMG hfFunc
  -- Build the ground-model club `C₀ := { δ ∈ ω₁^M | δ ≠ ∅ ∧ ∀ α ∈ δ, F(α) ⊆ δ } ∈ M.carrier`.
  let C₀ := ZFSet.sep (fun δ => δ ≠ ∅ ∧
      ∀ α ∈ δ, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ δ) (aleph1In M.carrier)
  have hC₀M : C₀ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ≠ ∅ ∧ ∀ α ∈ ρ 0, ∀ S ∈ ran (ρ 1), ZFSet.pair α S ∈ ρ 1 → ∀ γ ∈ S, γ ∈ ρ 0) :=
      (PureDelta0.isEmpty 0).not.and
        (PureDelta0.ball 0 (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.ball 0 (PureDelta0.mem 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [F] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) h1M
  -- To prove `C₀` is unbounded in `ω₁^M`, build the step function `h : ω₁^M → ω₁^M` in `M.carrier`.
  let h := ZFSet.sep (fun pr => ∃ β ∈ aleph1In M.carrier, ∃ β' ∈ aleph1In M.carrier,
      pr = ZFSet.pair β β' ∧ β ∈ β' ∧
      (∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ β') ∧
      ∀ η ∈ β', ¬ (β ∈ η ∧ ∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ η))
    (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hhM : h ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ∃ β' ∈ ρ 1, ρ 0 = ZFSet.pair β β' ∧ β ∈ β' ∧
          (∀ α ∈ β, ∀ S ∈ ran (ρ 2), ZFSet.pair α S ∈ ρ 2 → ∀ γ ∈ S, γ ∈ β') ∧
          ∀ η ∈ β', ¬ (β ∈ η ∧ ∀ α ∈ β, ∀ S ∈ ran (ρ 2), ZFSet.pair α S ∈ ρ 2 →
            ∀ γ ∈ S, γ ∈ η)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.mem 1 0).and
          ((PureDelta0.ball 1 (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
            (PureDelta0.ball 0 (PureDelta0.mem 0 3))))).and
           (PureDelta0.ball 0 ((PureDelta0.mem 2 0).and
            (PureDelta0.ball 2 (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 0 (PureDelta0.mem 0 3)))))).not)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  have hhFunc : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) h := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    -- For each `β ∈ ω₁^M`, `⋃_{α ∈ β} F(α)` is countable in `M.carrier`, bounded below `ω₁^M`.
    have hβM : β ∈ M.carrier := TransitiveModel.trans h1M hβ
    have hβCnt : IsCountableIn M.carrier β := hasInjectionIn_of_mem_cardSuccIn
      TransitiveModel.omega_mem hβ
    let Fβ := ZFSet.sep (fun S => ∃ α ∈ β, ZFSet.pair α S ∈ F) (ran F)
    have hFβM : Fβ ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ α ∈ ρ 1, ZFSet.pair α (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [β, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (ran_mem hFM)
    have hFβCnt : IsCountableIn M.carrier Fβ := by
      let sur := restrict F β
      have hSurM : sur ∈ M.carrier := restrict_mem hFM hβM
      refine isCountableIn_of_hasSurjectionIn hFβM hβM ⟨sur, hSurM,
        ⟨fun p hp => ?_, fun α hα => ?_⟩, fun S hS => ?_⟩ hβCnt
      · obtain ⟨hpF, α, hαβ, S, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hαβ, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨α, hpF⟩, α, hαβ, hpF⟩⟩
      · have hα1 := h1Ord.isTransitive _ hβ hα
        have hpF := pair_apply_mem hFFn (hFdom.symm ▸ hα1)
        refine ⟨apply F α, mem_restrict.mpr ⟨hpF, α, hα, apply F α, rfl⟩, fun S hS =>
          hFFn.2 α S _ (mem_restrict.mp hS).1 hpF⟩
      · obtain ⟨_, α, hαβ, hαS⟩ := ZFSet.mem_sep.mp hS
        exact ⟨α, hαβ, mem_restrict.mpr ⟨hαS, α, hαβ, S, rfl⟩⟩
    have hUM : ZFSet.sUnion Fβ ∈ M.carrier := TransitiveModel.sUnion_mem hFβM
    have hUCnt : IsCountableIn M.carrier (ZFSet.sUnion Fβ) :=
      isCountableIn_sUnion_of_isCountableIn hFβM hFβCnt fun S hS => by
        obtain ⟨_, α, hαβ, hαS⟩ := ZFSet.mem_sep.mp hS
        have hEq := apply_eq_of_mem hFFn hαS
        exact hEq ▸ (hFCnt α (h1Ord.isTransitive _ hβ hαβ)).2
    have hUSub : ZFSet.sUnion Fβ ⊆ aleph1In M.carrier := fun γ hγ => by
      obtain ⟨S, hSFβ, hγS⟩ := ZFSet.mem_sUnion.mp hγ
      obtain ⟨_, α, hαβ, hαS⟩ := ZFSet.mem_sep.mp hSFβ
      have hEq := apply_eq_of_mem hFFn hαS
      exact (hFCnt α (h1Ord.isTransitive _ hβ hαβ)).1 (hEq.symm ▸ hγS)
    obtain ⟨β₁, hβ₁1, hBound⟩ := exists_bound_of_isCountableIn_aleph1
      (TransitiveModel.insert_mem hβM hUM)
      (fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (fun hE => hE ▸ hβ) (fun hE => hUSub hE))
      (isCountableIn_insert hβM hUM hUCnt)
    let Q : Set Ordinal.{u} := { o | ∃ η ∈ aleph1In M.carrier, o = η.rank ∧ β ∈ η ∧
      ∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ η }
    have hQne : Q.Nonempty := ⟨β₁.rank, β₁, hβ₁1, rfl, hBound β (ZFSet.mem_insert _ _),
      fun α hαβ S hS hαS γ hγS => hBound γ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sUnion.mpr ⟨S, ZFSet.mem_sep.mpr ⟨hS, α, hαβ, hαS⟩, hγS⟩))⟩
    obtain ⟨β', hβ'1, hβ'r, hββ', hCl⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q hQne
    have hMin : ∀ η ∈ β', ¬ (β ∈ η ∧
        ∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ η) :=
      fun η hη hGood => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
        ⟨η, h1Ord.isTransitive _ hβ'1 hη, rfl, hGood⟩ (hβ'r ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨β', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hβ'1⟩,
      β, hβ, β', hβ'1, rfl, hββ', hCl, hMin⟩, fun β'' hβ'' => ?_⟩
    obtain ⟨_, _, _, _, hβ''1, hp, hββ'', hCl'', hMin''⟩ := ZFSet.mem_sep.mp hβ''
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hβ''1) (h1Ord.mem hβ'1) with
      hlt | heq | hgt
    · exact (hMin β'' hlt ⟨hββ'', hCl''⟩).elim
    · exact heq
    · exact (hMin'' β' hgt ⟨hββ', hCl⟩).elim
  have hhSpec : ∀ β ∈ aleph1In M.carrier, β ∈ apply h β ∧
      ∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ apply h β := fun β hβ => by
    have hp := pair_apply_mem (isFunction_of_isFunc hhFunc) ((dom_eq_of_isFunc hhFunc).symm ▸ hβ)
    obtain ⟨_, _, _, _, _, hEq, h1, h2, _⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨h1, h2⟩
  refine ⟨C₀, hC₀M, ⟨ZFSet.sep_subset, fun β₀ hβ₀ => ?_, fun δ hδ1 hδNe hLim => ?_⟩,
    fun δ hδC₀ => ?_⟩
  · -- Unboundedness of `C₀`: apply `exists_closed_ordinal_above` to `h`!
    obtain ⟨δ, hδ1, hβ₀δ, hδCl⟩ :=
      exists_closed_ordinal_above hhM hhFunc (fun β hβ => (hhSpec β hβ).1) hβ₀
    refine ⟨δ, ZFSet.mem_sep.mpr ⟨hδ1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hβ₀δ),
      fun α hαδ S hS hαS γ hγS => ?_⟩, hβ₀δ⟩
    obtain ⟨b, hbδ, hαb, hhbδ⟩ := hδCl α hαδ
    have hb1 := h1Ord.isTransitive _ hδ1 hbδ
    exact (h1Ord.mem hδ1).isTransitive _ hhbδ ((hhSpec b hb1).2 α hαb S hS hαS γ hγS)
  · -- Closure of `C₀`:
    refine ZFSet.mem_sep.mpr ⟨hδ1, hδNe, fun α hαδ S hS hαS γ hγS => ?_⟩
    obtain ⟨η, hηC₀, hαη, hηδ⟩ := hLim α hαδ
    exact (h1Ord.mem hδ1).isTransitive _ hηδ ((ZFSet.mem_sep.mp hηC₀).2.2 α hαη S hS hαS γ hγS)
  · -- `C₀ ⊆ C`: every `δ ∈ C₀` is a nonzero limit of `C` in `MG`!
    obtain ⟨hδ1, hδNe, hδCl⟩ := ZFSet.mem_sep.mp hδC₀
    refine hClub.2.2 δ (h1Eq.symm ▸ hδ1) hδNe fun α hαδ => ?_
    have hα1 := h1Ord.isTransitive _ hδ1 hαδ
    have hpF := pair_apply_mem hFFn (hFdom.symm ▸ hα1)
    exact ⟨apply f α, (hfProp α hα1).1, (hfProp α hα1).2,
      hδCl α hαδ (apply F α) (mem_ran.mpr ⟨α, hpF⟩) hpF (apply f α) (hFCov α hα1)⟩

end CCCClubContainment

/-! ### Section 4: Step 1 — Ground-Model Increasing Tower and Single Cohen Real `M₁ = M_L[c]` -/

section Step1CohenTower

/-- From `CHIn M`, construct an increasing `ω₁`-tower `B ∈ M` by taking `B(α) = ω \ T(α + 1)`
where `T` is the decreasing `ω₁`-tower from `chIn_implies_towerNumberEqAleph1In`. -/
theorem exists_incOmega1Tower_of_ch {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M) :
    ∃ B ∈ M, IsIncOmega1TowerIn M B := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  obtain ⟨T, hTM, _, hTFunc, hTInf, hTDec, _⟩ := chIn_implies_towerNumberEqAleph1In hCH
  have hSucc1 : ∀ α ∈ aleph1In M, insert α α ∈ aleph1In M := fun α hα => by
    have hLim := isSuccLimit_rank_of_isCardinalIn h1M isCardinalIn_aleph1In omega_subset_aleph1In
    have hLt : α.rank < (aleph1In M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (h1Ord.mem hα).toZFSet_rank_eq,
        h1Ord.toZFSet_rank_eq]; exact hα
    rw [← h1Ord.toZFSet_rank_eq, ← (h1Ord.mem hα).toZFSet_rank_eq, ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  let B := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega,
      pr = ZFSet.pair α a ∧ ∃ α' ∈ aleph1In M, α' = insert α α ∧
        ∃ t ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α' t ∈ T ∧
          (∀ n ∈ a, n ∈ ZFSet.omega ∧ n ∉ t) ∧ (∀ n ∈ ZFSet.omega, n ∉ t → n ∈ a))
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
  have hBM : B ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω₁, 2=𝒫(ω), 3=T, 4=ω`
        ∃ α ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair α a ∧ ∃ α' ∈ ρ 1, α' = insert α α ∧
          ∃ t ∈ ρ 2, ZFSet.pair α' t ∈ ρ 3 ∧
            (∀ n ∈ a, n ∈ ρ 4 ∧ n ∉ t) ∧ (∀ n ∈ ρ 4, n ∉ t → n ∈ a)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 ((PureDelta0.isSucc 2 0).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
            ((PureDelta0.ball 2 ((PureDelta0.mem 0 9).and (PureDelta0.mem 0 1).not)).and
             (PureDelta0.ball 8 ((PureDelta0.mem 0 1).not.imp (PureDelta0.mem 0 3))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M ZFSet.omega, T, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hPW)
  have hBFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) B := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    have hα' := hSucc1 α hα
    obtain ⟨t, hα't, _⟩ := hTFunc.2 (insert α α) hα'
    have htPW := (ZFSet.pair_mem_prod.mp (hTFunc.1 hα't)).2
    have htM := TransitiveModel.trans hPW htPW
    have haPW : ZFSet.omega \ t ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr
        ⟨TransitiveModel.sdiff_mem hW htM, fun n hn => (ZFSet.mem_sdiff.mp hn).1⟩
    refine ⟨ZFSet.omega \ t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, haPW⟩,
      α, hα, ZFSet.omega \ t, haPW, rfl, insert α α, hα', rfl, t, htPW, hα't,
      fun n hn => ZFSet.mem_sdiff.mp hn, fun n hn hnt => ZFSet.mem_sdiff.mpr ⟨hn, hnt⟩⟩,
      fun a' ha' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, α', _, rfl, t', _, hα't', h1, h2⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have htEq : t' = t := (isFunction_of_isFunc hTFunc).2 (insert α α) t' t hα't' hα't
    subst htEq
    ext n; rw [ZFSet.mem_sdiff]; exact ⟨h1 n, fun ⟨hW', hnt⟩ => h2 n hW' hnt⟩
  have hBApp : ∀ α ∈ aleph1In M, apply B α = ZFSet.omega \ apply T (insert α α) := fun α hα => by
    have hα' := hSucc1 α hα
    have hα't := pair_apply_mem (isFunction_of_isFunc hTFunc) ((dom_eq_of_isFunc hTFunc).symm ▸ hα')
    have htPW := (ZFSet.pair_mem_prod.mp (hTFunc.1 hα't)).2
    have haPW : ZFSet.omega \ apply T (insert α α) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr
        ⟨TransitiveModel.sdiff_mem hW (TransitiveModel.trans hPW htPW),
          fun n hn => (ZFSet.mem_sdiff.mp hn).1⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hBFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, haPW⟩, α, hα, _, haPW, rfl,
        insert α α, hα', rfl, apply T (insert α α), htPW, hα't,
        fun n hn => ZFSet.mem_sdiff.mp hn, fun n hn hnt => ZFSet.mem_sdiff.mpr ⟨hn, hnt⟩⟩)
  refine ⟨B, hBM, hBFunc, fun α hα => ?_, fun α hα β hβ hαβ => ?_⟩
  · rw [hBApp α hα]
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
    have h0Lt : (∅ : ZFSet.{u}) ∈ insert α α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero)
          (h1Ord.mem hα) with hlt | rfl | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact ZFSet.mem_insert _ _
      · exact (ZFSet.notMem_empty _ hgt).elim
    have hNotAS := (hTDec ∅ h01 (insert α α) (hSucc1 α hα) h0Lt).2
    refine ⟨fun n hn => (ZFSet.mem_sdiff.mp hn).1, fun N hNW => ?_⟩
    by_contra hNo; push Not at hNo
    exact hNotAS ⟨N, hNW, fun n hnT0 hNn => by
      by_contra hNotT
      exact hNo n (ZFSet.mem_sdiff.mpr ⟨(hTInf ∅ h01).1 hnT0, hNotT⟩) hNn⟩
  · rw [hBApp α hα, hBApp β hβ]
    have hSuccLt : insert α α ∈ insert β β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem (hSucc1 α hα)) (h1Ord.mem hβ) with
        hlt | rfl | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp hgt with rfl | hlt'
        · exact (ZFSet.mem_irrefl _ hαβ).elim
        · exact (ZFSet.mem_asymm hαβ hlt').elim
    obtain ⟨hDec, hStrict⟩ := hTDec (insert α α) (hSucc1 α hα) (insert β β) (hSucc1 β hβ) hSuccLt
    constructor
    · obtain ⟨N, hNW, hN⟩ := hDec
      refine ⟨N, hNW, fun n hn hNn => ?_⟩
      obtain ⟨hnW, hnNotA⟩ := ZFSet.mem_sdiff.mp hn
      exact ZFSet.mem_sdiff.mpr ⟨hnW, fun hnB => hnNotA (hN n hnB hNn)⟩
    · rintro ⟨N, hNW, hN⟩
      exact hStrict ⟨N, hNW, fun n hnA hNn => by
        by_contra hnNotB
        have hnW := (hTInf (insert α α) (hSucc1 α hα)).1 hnA
        exact (ZFSet.mem_sdiff.mp (hN n (ZFSet.mem_sdiff.mpr ⟨hnW, hnNotB⟩) hNn)).2 hnA⟩

/-- Single Cohen real `c := { n ∈ ω | ((0, n), 1) ∈ ⋃ G_c }` added by `Add(ω, 1)`. -/
def cohenReal1 (M : CTM.{u}) {G : Set ZFSet.{u}}
    (_hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) : ZFSet.{u} :=
  ZFSet.sep (fun n => ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈
    ZFSet.sUnion (genericSet (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)) ZFSet.omega

theorem cohenReal1_mem (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) :
    cohenReal1 M hG ∈ (M.extend _ hG).carrier := by
  let poset := cohenPoset M.carrier (zfNat 1)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hFMG : ZFSet.sUnion (genericSet poset G) ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u ∈ ρ 1, ∃ p ∈ u, ∃ q ∈ p, u = ZFSet.pair q (ρ 3) ∧ q = ZFSet.pair (ρ 2) (ρ 0)) :=
    PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
      ((PureDelta0.isPair 0 6 2).and (PureDelta0.isPair 5 3 0))))
  have hD1 := hRaw.toDefinable1 (M := MG)
    [ZFSet.sUnion (genericSet poset G), ∅, zfNat 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hFMG
      · exact TransitiveModel.empty_mem MG
      · exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨fun ⟨u, huF, _, _, q, _, hu, hq⟩ => hq ▸ hu ▸ huF,
      fun h => ⟨ZFSet.pair (ZFSet.pair ∅ (ρ 0)) (zfNat 1), h, {ZFSet.pair ∅ (ρ 0)},
        ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ (ρ 0), ZFSet.mem_singleton.mpr rfl,
        rfl, rfl⟩⟩) TransitiveModel.omega_mem

theorem mem_cohenReal1_iff (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {n : ZFSet.{u}} :
    n ∈ cohenReal1 M hG ↔
      n ∈ ZFSet.omega ∧ ∃ p ∈ G, ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ p := by
  unfold cohenReal1
  simp only [ZFSet.mem_sep, ZFSet.mem_sUnion, mem_genericSet hG.subset]

/-- If `((0, n), 0) ∈ p` for some `p ∈ G`, then `n ∉ cohenReal1 M hG`. -/
theorem not_mem_cohenReal1_of_zero (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {p n : ZFSet.{u}} (hpG : p ∈ G) (h0 : ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 0) ∈ p) :
    n ∉ cohenReal1 M hG := by
  intro hn
  obtain ⟨_, q, hqG, h1⟩ := (mem_cohenReal1_iff M hG).mp hn
  obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
  have h1M := TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hrFn := ((mem_cohenPoset_P h1M).mp (hG.subset hrG)).2.2.1
  have hEq := hrFn.2 (ZFSet.pair ∅ n) (zfNat 0) (zfNat 1)
    (((cohenPoset_le_iff h1M).mp hrp).2.2 h0) (((cohenPoset_le_iff h1M).mp hrq).2.2 h1)
  have := zfNat_injective hEq; omega

/-- Every infinite ground-model `S ⊆ ω` intersects `cohenReal1 M hG` in an infinite set. -/
theorem isInfiniteSubOmega_inter_cohenReal1 (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G)
    {S : ZFSet.{u}} (hSM : S ∈ M.carrier) (hSInf : IsInfiniteSubOmega S) :
    IsInfiniteSubOmega (S ∩ cohenReal1 M hG) := by
  have : TransitiveModel M.carrier := M.model
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M.carrier (zfNat 1) h1M
  refine ⟨fun n hn => hSInf.1 (ZFSet.mem_inter.mp hn).1, fun N hNW => ?_⟩
  let D := ZFSet.sep (fun p => ∃ n ∈ S, N ∈ n ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ p)
    poset.P
  have hDM : D ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 2 ∈ n ∧
          ∃ u ∈ ρ 0, ∃ x ∈ u, ∃ q ∈ x, u = ZFSet.pair q (ρ 4) ∧ q = ZFSet.pair (ρ 3) n) :=
      PureDelta0.bex 1 ((PureDelta0.mem 3 0).and
        (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 8 2).and (PureDelta0.isPair 7 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, N, ∅, zfNat 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hSM
      · exact TransitiveModel.trans TransitiveModel.omega_mem hNW
      · exact TransitiveModel.empty_mem M.carrier
      · exact h1M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun n => and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨u, hu, _, _, q, _, huEq, hqEq⟩ => hqEq ▸ huEq ▸ hu,
         fun h => ⟨ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1), h, {ZFSet.pair ∅ n},
           ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ n, ZFSet.mem_singleton.mpr rfl,
           rfl, rfl⟩⟩) poset.P_mem
  have hDDense : poset.IsDense D := by
    intro p hp
    obtain ⟨hpM, hpSub, hpFn, k, e, heM, heBij⟩ := (mem_cohenPoset_P h1M).mp hp
    -- Find `K ∈ ω` bounding `N` and all `n` with `(0, n) ∈ dom p`.
    have hInd : ∀ m : ℕ, m ≤ k → ∃ K ∈ ZFSet.omega.{u}, N ∈ K ∧
        ∀ j : ℕ, j < m → ∀ n ∈ ZFSet.omega.{u},
          ZFSet.pair (zfNat j) (ZFSet.pair ∅ n) ∈ e → n ∈ K := by
      intro m hm; induction m with
      | zero => exact ⟨insert N N, ZFSet.omega_succ hNW, ZFSet.mem_insert _ _, fun _ hj => by omega⟩
      | succ m ih =>
        obtain ⟨K, hKW, hNK, hAll⟩ := ih (by omega)
        obtain ⟨x, hmx, _⟩ := heBij.1.1.2 (zfNat m) (zfNat_mem_iff.mpr (by omega))
        have hxDom := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hmx)).2
        obtain ⟨b, hxb⟩ := mem_dom.mp hxDom
        obtain ⟨i, _, n, hnW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hpSub hxb)).1
        let K' := insert (K ∪ n) (K ∪ n)
        have hKU : K ∪ n ∈ ZFSet.omega.{u} := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hKW)
              (isOrdinal_omega.mem hnW) with hlt | rfl | hgt
          · have hEq : K ∪ n = n := ZFSet.ext fun z => by
              rw [ZFSet.mem_union]; exact ⟨fun h => h.elim
                (fun hz => (isOrdinal_omega.mem hnW).isTransitive _ hlt hz) id, Or.inr⟩
            rw [hEq]; exact hnW
          · have hEq : K ∪ K = K := ZFSet.ext fun z => by simp
            rw [hEq]; exact hKW
          · have hEq : K ∪ n = K := ZFSet.ext fun z => by
              rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id
                (fun hz => (isOrdinal_omega.mem hKW).isTransitive _ hgt hz), Or.inl⟩
            rw [hEq]; exact hKW
        refine ⟨K', ZFSet.omega_succ hKU,
          ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hNK)), fun j hj n' hn'W hje => ?_⟩
        rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hjm | hjeq
        · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl (hAll j hjm n' hn'W hje)))
        · have hEq := (isFunction_of_isFunc heBij.1.1).2 (zfNat m) _ _ (hjeq ▸ hje) hmx
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hKW)
              (isOrdinal_omega.mem hn'W) with hlt | rfl | hgt
          · have hE : K ∪ n' = n' := ZFSet.ext fun z => by
              rw [ZFSet.mem_union]; exact ⟨fun h => h.elim
                (fun hz => (isOrdinal_omega.mem hn'W).isTransitive _ hlt hz) id, Or.inr⟩
            change n' ∈ insert (K ∪ n') (K ∪ n'); rw [hE]; exact ZFSet.mem_insert _ _
          · have hE : K ∪ K = K := ZFSet.ext fun z => by simp
            change K ∈ insert (K ∪ K) (K ∪ K); rw [hE]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hgt))
    obtain ⟨K, hKW, hNK, hKBound⟩ := hInd k le_rfl
    obtain ⟨n, hnS, hKn⟩ := hSInf.2 K hKW
    have hnW : n ∈ ZFSet.omega := hSInf.1 hnS
    have hNotDom : ZFSet.pair ∅ n ∉ dom p := fun hIn => by
      obtain ⟨jW, hjW, hje⟩ := heBij.2.2 _ hIn
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjW)
      exact ZFSet.mem_asymm hKn (hKBound j (zfNat_mem_iff.mp hjW) n hnW hje)
    have hNn : N ∈ n := (isOrdinal_omega.mem hnW).isTransitive _ hKn hNK
    let q := insert (ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1)) p
    have hqP : q ∈ poset.P := by
      refine (mem_cohenPoset_P h1M).mpr
        ⟨TransitiveModel.insert_mem (TransitiveModel.pair_mem
          (TransitiveModel.pair_mem (TransitiveModel.empty_mem M.carrier)
            (TransitiveModel.trans TransitiveModel.omega_mem hnW)) h1M) hpM,
         fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
          (fun hEq => hEq ▸ ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (by omega : 0 < 1), hnW⟩,
             zfNat_mem_iff.mpr (by omega : 1 < 2)⟩) (fun hz' => hpSub hz'),
         ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun hEq => ⟨ZFSet.pair ∅ n, zfNat 1, hEq⟩) (hpFn.1 z),
          fun a b₁ b₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1p <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2p
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (hNotDom (mem_dom.mpr ⟨b₂, h2p⟩)).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (hNotDom (mem_dom.mpr ⟨b₁, h1p⟩)).elim
            · exact hpFn.2 a b₁ b₂ h1p h2p⟩, ?_⟩
      have hdom : dom q = insert (ZFSet.pair ∅ n) (dom p) := by
        ext x; simp only [mem_dom, ZFSet.mem_insert_iff]
        exact ⟨fun ⟨b, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
            (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨b, h'⟩),
          fun h => h.elim (fun hE => hE ▸ ⟨zfNat 1, ZFSet.mem_insert _ _⟩)
            (fun ⟨b, h'⟩ => ⟨b, ZFSet.mem_insert_of_mem _ h'⟩)⟩
      rw [hdom]
      exact isFiniteIn_insert (TransitiveModel.pair_mem (TransitiveModel.empty_mem M.carrier)
        (TransitiveModel.trans TransitiveModel.omega_mem hnW)) (dom_mem hpM) ⟨k, e, heM, heBij⟩
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, n, hnS, hNn, ZFSet.mem_insert _ _⟩,
      (cohenPoset_le_iff h1M).mpr ⟨hqP, hp, fun _ h => ZFSet.mem_insert_of_mem _ h⟩⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨_, n, hnS, hNn, h1p⟩ := ZFSet.mem_sep.mp hpD
  exact ⟨n, ZFSet.mem_inter.mpr ⟨hnS, (mem_cohenReal1_iff M hG).mpr ⟨hSInf.1 hnS, p, hpG, h1p⟩⟩,
    hNn⟩

/-- Intersecting a ground-model increasing `ω₁`-tower `B ∈ M` with the single Cohen real
`c = cohenReal1 M hG` produces an increasing `ω₁`-tower `A(α) = B(α) ∩ c` in `M[G]`. -/
theorem exists_cohen_intersected_tower (M : CTM.{u}) {B : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hBTower : IsIncOmega1TowerIn M.carrier B) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) G) :
    let MG := (M.extend _ hG).carrier
    ∃ A ∈ MG, IsIncOmega1TowerIn MG A ∧
      ∀ α ∈ aleph1In M.carrier, apply A α = apply B α ∩ cohenReal1 M hG := by
  have : TransitiveModel M.carrier := M.model
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M.carrier (zfNat 1) h1M
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc : HasCCC M.carrier poset := cohenPoset_hasCCC h1M
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω1MG : aleph1In M.carrier ∈ MG := subset_genericExtension poset hG.one_mem hω1M
  have hBMG : B ∈ MG := subset_genericExtension poset hG.one_mem hBM
  let c := cohenReal1 M hG
  have hcMG : c ∈ MG := cohenReal1_mem M hG
  have hPW : TransitiveModel.powersetIn MG ZFSet.omega ∈ MG :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  let A := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier,
      ∃ a ∈ TransitiveModel.powersetIn MG ZFSet.omega, pr = ZFSet.pair α a ∧
        ∃ b ∈ ran B, ZFSet.pair α b ∈ B ∧
          (∀ n ∈ a, n ∈ b ∧ n ∈ c) ∧ (∀ n ∈ b, n ∈ c → n ∈ a))
    (ZFSet.prod (aleph1In M.carrier) (TransitiveModel.powersetIn MG ZFSet.omega))
  have hAMG : A ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair α a ∧
          ∃ b ∈ ran (ρ 3), ZFSet.pair α b ∈ ρ 3 ∧
            (∀ n ∈ a, n ∈ b ∧ n ∈ ρ 4) ∧ (∀ n ∈ b, n ∈ ρ 4 → n ∈ a)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 8))).and
           (PureDelta0.ball 0 ((PureDelta0.mem 0 8).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In M.carrier, TransitiveModel.powersetIn MG ZFSet.omega, B, c] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hω1MG hPW)
  have hAFunc : ZFSet.IsFunc (aleph1In M.carrier)
      (TransitiveModel.powersetIn MG ZFSet.omega) A := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    have hαb := pair_apply_mem (isFunction_of_isFunc hBTower.1)
      ((dom_eq_of_isFunc hBTower.1).symm ▸ hα)
    have hbPW := (ZFSet.pair_mem_prod.mp (hBTower.1.1 hαb)).2
    have hbMG : apply B α ∈ MG := subset_genericExtension poset hG.one_mem
      (TransitiveModel.trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hbPW)
    have haPW : apply B α ∩ c ∈ TransitiveModel.powersetIn MG ZFSet.omega :=
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
        ⟨TransitiveModel.inter_mem hbMG hcMG,
         fun n hn => (hBTower.2.1 α hα).1 (ZFSet.mem_inter.mp hn).1⟩
    refine ⟨apply B α ∩ c, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, haPW⟩,
      α, hα, _, haPW, rfl, apply B α, mem_ran.mpr ⟨α, hαb⟩, hαb,
      fun n hn => ZFSet.mem_inter.mp hn, fun n h1 h2 => ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩,
      fun a' ha' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, b', _, hαb', h1, h2⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hbEq : b' = apply B α := (isFunction_of_isFunc hBTower.1).2 α b' _ hαb' hαb
    subst hbEq
    ext n; rw [ZFSet.mem_inter]; exact ⟨h1 n, fun ⟨hb, hc⟩ => h2 n hb hc⟩
  have hAApp : ∀ α ∈ aleph1In M.carrier, apply A α = apply B α ∩ c := fun α hα => by
    have hαb := pair_apply_mem (isFunction_of_isFunc hBTower.1)
      ((dom_eq_of_isFunc hBTower.1).symm ▸ hα)
    have hbPW := (ZFSet.pair_mem_prod.mp (hBTower.1.1 hαb)).2
    have hbMG : apply B α ∈ MG := subset_genericExtension poset hG.one_mem
      (TransitiveModel.trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hbPW)
    have haPW : apply B α ∩ c ∈ TransitiveModel.powersetIn MG ZFSet.omega :=
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
        ⟨TransitiveModel.inter_mem hbMG hcMG,
         fun n hn => (hBTower.2.1 α hα).1 (ZFSet.mem_inter.mp hn).1⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hAFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, haPW⟩, α, hα, _, haPW, rfl,
        apply B α, mem_ran.mpr ⟨α, hαb⟩, hαb,
        fun n hn => ZFSet.mem_inter.mp hn, fun n h1 h2 => ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩)
  refine ⟨A, hAMG, ⟨h1Eq.symm ▸ hAFunc, fun α hα => ?_, fun α hα β hβ hαβ => ?_⟩, hAApp⟩
  · rw [h1Eq] at hα
    rw [hAApp α hα]
    have hαb := pair_apply_mem (isFunction_of_isFunc hBTower.1)
      ((dom_eq_of_isFunc hBTower.1).symm ▸ hα)
    have hbM : apply B α ∈ M.carrier := TransitiveModel.trans
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (ZFSet.pair_mem_prod.mp (hBTower.1.1 hαb)).2
    exact isInfiniteSubOmega_inter_cohenReal1 M hG hbM (hBTower.2.1 α hα)
  · rw [h1Eq] at hα hβ
    rw [hAApp α hα, hAApp β hβ]
    obtain ⟨hAS, hNotAS⟩ := hBTower.2.2 α hα β hβ hαβ
    constructor
    · obtain ⟨N, hNW, hN⟩ := hAS
      exact ⟨N, hNW, fun n hn hNn => ZFSet.mem_inter.mpr
        ⟨hN n (ZFSet.mem_inter.mp hn).1 hNn, (ZFSet.mem_inter.mp hn).2⟩⟩
    · have hαM : apply B α ∈ M.carrier := TransitiveModel.trans
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (ZFSet.pair_mem_prod.mp (hBTower.1.1 (pair_apply_mem (isFunction_of_isFunc hBTower.1)
          ((dom_eq_of_isFunc hBTower.1).symm ▸ hα)))).2
      have hβM : apply B β ∈ M.carrier := TransitiveModel.trans
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (ZFSet.pair_mem_prod.mp (hBTower.1.1 (pair_apply_mem (isFunction_of_isFunc hBTower.1)
          ((dom_eq_of_isFunc hBTower.1).symm ▸ hβ)))).2
      have hDiffInf : IsInfiniteSubOmega (apply B β \ apply B α) :=
        ⟨fun n hn => (hBTower.2.1 β hβ).1 (ZFSet.mem_sdiff.mp hn).1, fun N hNW => by
          by_contra hNo; push Not at hNo
          exact hNotAS ⟨N, hNW, fun n hnB hNn => by
            by_contra hnNotA; exact hNo n (ZFSet.mem_sdiff.mpr ⟨hnB, hnNotA⟩) hNn⟩⟩
      have hInf := isInfiniteSubOmega_inter_cohenReal1 M hG
        (TransitiveModel.sdiff_mem hβM hαM) hDiffInf
      rintro ⟨N, hNW, hN⟩
      obtain ⟨n, hn, hNn⟩ := hInf.2 N hNW
      obtain ⟨hnDiff, hnc⟩ := ZFSet.mem_inter.mp hn
      obtain ⟨hnB, hnNotA⟩ := ZFSet.mem_sdiff.mp hnDiff
      exact hnNotA (ZFSet.mem_inter.mp (hN n (ZFSet.mem_inter.mpr ⟨hnB, hnc⟩) hNn)).1

end Step1CohenTower

/-! ### Section 5: The Finite-Support NSV Product `ℚ` and NSV Lemma 2.2 -/

section NSVProductSetup

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: every finite subset of a set `S ∈ M` inside an outer model `N ⊇ M` already lies in `M`
and is finite in `M`. -/
theorem nsvFinSubsetsIn_eq_of_subset {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {S : ZFSet.{u}} (hSM : S ∈ M) :
    nsvFinSubsetsIn N S = nsvFinSubsetsIn M S := by
  have hSN : S ∈ N := hSub hSM
  ext F
  rw [mem_nsvFinSubsetsIn hSN, mem_nsvFinSubsetsIn hSM]
  constructor
  · rintro ⟨_, hFS, k, e, _, heBij⟩
    have hInd : ∀ m : ℕ, m ≤ k →
        ∃ F' ∈ M, IsFiniteIn M F' ∧
          ∀ x, x ∈ F' ↔ ∃ j : ℕ, j < m ∧ ZFSet.pair (zfNat j) x ∈ e := by
      intro m hm; induction m with
      | zero =>
        exact ⟨∅, TransitiveModel.empty_mem M, isFiniteIn_empty, fun x =>
          ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun ⟨_, hj, _⟩ => by omega⟩⟩
      | succ m ih =>
        obtain ⟨F', hF'M, hF'Fin, hF'Iff⟩ := ih (by omega)
        obtain ⟨x, hmx, _⟩ := heBij.1.1.2 (zfNat m) (zfNat_mem_iff.mpr (by omega))
        have hxS : x ∈ S := hFS (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hmx)).2
        have hxM : x ∈ M := TransitiveModel.trans hSM hxS
        refine ⟨insert x F', TransitiveModel.insert_mem hxM hF'M,
          isFiniteIn_insert hxM hF'M hF'Fin, fun y => ?_⟩
        rw [ZFSet.mem_insert_iff, hF'Iff]
        constructor
        · rintro (rfl | ⟨j, hjm, hjy⟩)
          · exact ⟨m, by omega, hmx⟩
          · exact ⟨j, by omega, hjy⟩
        · rintro ⟨j, hj, hjy⟩
          rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hjm | hjeq
          · exact Or.inr ⟨j, hjm, hjy⟩
          · exact Or.inl ((isFunction_of_isFunc heBij.1.1).2 (zfNat m) y x (hjeq ▸ hjy) hmx)
    obtain ⟨F', hF'M, hF'Fin, hF'Iff⟩ := hInd k le_rfl
    have hEq : F = F' := ZFSet.ext fun x => by
      rw [hF'Iff]
      constructor
      · intro hxF
        obtain ⟨jW, hjW, hjx⟩ := heBij.2.2 x hxF
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjW)
        exact ⟨j, zfNat_mem_iff.mp hjW, hjx⟩
      · rintro ⟨j, hjk, hjx⟩
        exact (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hjx)).2
    exact ⟨hEq ▸ hF'M, hFS, hEq ▸ hF'Fin⟩
  · rintro ⟨hFM, hFS, k, e, heM, heBij⟩
    exact ⟨hSub hFM, hFS, k, e, hSub heM, heBij⟩

/-- Absoluteness of `nsvPosetP` between transitive models `M ⊆ N` sharing the same `ω₁`. -/
theorem nsvPosetP_eq_of_aleph1_eq {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) (h1Eq : aleph1In N = aleph1In M)
    {A C : ZFSet.{u}} (hCM : C ∈ M) :
    nsvPosetP N A C = nsvPosetP M A C := by
  have hTrEq : nsvTriplesIn N C = nsvTriplesIn M C := by
    ext t; simp only [mem_nsvTriplesIn, h1Eq]
  unfold nsvPosetP
  rw [hTrEq, nsvFinSubsetsIn_eq_of_subset hSub (nsvTriplesIn_mem hCM)]

/-- The set of clubs in `ω₁^M` inside `M`. -/
def clubsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun C => IsClubIn M C) (TransitiveModel.powersetIn M (aleph1In M))

theorem mem_clubsIn {C : ZFSet.{u}} :
    C ∈ clubsIn M ↔ C ∈ M ∧ IsClubIn M C := by
  unfold clubsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn aleph1In_mem]
  exact ⟨fun ⟨⟨hM, _⟩, hC⟩ => ⟨hM, hC⟩, fun ⟨hM, hC⟩ => ⟨⟨hM, hC.1⟩, hC⟩⟩

theorem clubsIn_mem : clubsIn M ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 1 ∧ (∀ α ∈ ρ 1, ∃ β ∈ ρ 0, α ∈ β) ∧
      ∀ α ∈ ρ 1, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ ρ 0, β ∈ γ ∧ γ ∈ α) → α ∈ ρ 0) :=
    (PureDelta0.subset 0 1).and
      ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0))).and
       (PureDelta0.ball 1 ((PureDelta0.isEmpty 0).not.imp
        ((PureDelta0.ball 0 (PureDelta0.bex 2 ((PureDelta0.mem 1 0).and
          (PureDelta0.mem 0 2)))).imp (PureDelta0.mem 0 1)))))
  have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M] (fun z hz => by
    simp only [List.mem_singleton] at hz; exact hz ▸ h1M)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, IsClubIn])
    (TransitiveModel.powersetIn_mem h1M)

/-- Index set `Clubs(M) × ω` for the finite-support NSV product. -/
def nsvProdIdx (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (clubsIn M) ZFSet.omega

theorem nsvProdIdx_mem : nsvProdIdx M ∈ M :=
  TransitiveModel.prod_mem clubsIn_mem TransitiveModel.omega_mem

/-- Universal triple domain `(ω₁^M × ω₁^M) × ω` and raw condition domain `Fin × Fin` in `M`. -/
def nsvAllTriples (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ZFSet.omega

/-- Universal domain of raw NSV condition pairs `(F₀, F₁)` of finite sets of triples in `M`. -/
def nsvAllConds (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (nsvFinSubsetsIn M (nsvAllTriples M)) (nsvFinSubsetsIn M (nsvAllTriples M))

theorem nsvAllTriples_mem : nsvAllTriples M ∈ M :=
  TransitiveModel.prod_mem (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    TransitiveModel.omega_mem

theorem nsvAllConds_mem : nsvAllConds M ∈ M :=
  TransitiveModel.prod_mem (nsvFinSubsetsIn_mem nsvAllTriples_mem)
    (nsvFinSubsetsIn_mem nsvAllTriples_mem)

/-- Raw ground-model conditions of the finite-support product `∏_{(C, n) ∈ Clubs(M) × ω} P(_, C)`:
finite partial functions `q : (Clubs(M) × ω) ⇀ nsvAllConds M` whose value `(F₀, F₁)` at `(C, n)`
consists of subsets of `nsvTriplesIn M C`. -/
def nsvProdRaw (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun q => ∀ i ∈ dom q, ∀ C n, i = ZFSet.pair C n →
      ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        F₀ ⊆ nsvTriplesIn M C ∧ F₁ ⊆ nsvTriplesIn M C)
    (finPartialFunsIn M (nsvProdIdx M) (nsvAllConds M))

theorem mem_nsvProdRaw {q : ZFSet.{u}} :
    q ∈ nsvProdRaw M ↔
      q ∈ finPartialFunsIn M (nsvProdIdx M) (nsvAllConds M) ∧
      ∀ i ∈ dom q, ∀ C n, i = ZFSet.pair C n →
        ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
          F₀ ⊆ nsvTriplesIn M C ∧ F₁ ⊆ nsvTriplesIn M C := by
  unfold nsvProdRaw; exact ZFSet.mem_sep

theorem nsvProdRaw_mem : nsvProdRaw M ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  -- `t ∈ nsvTriplesIn M C` in env `0=t, 1=C, 2=ω₁, 3=ω`:
  have hIsTr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ ξ ∈ ρ 2, ∃ α ∈ ρ 2, ∃ k ∈ ρ 3,
        (∃ p ∈ ρ 0, ∃ u ∈ p, ρ 0 = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ∧
        ξ ∈ α ∧ ∀ β ∈ ρ 1, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α))) :=
    PureDelta0.bex 2 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
       ((PureDelta0.mem 2 1).and (PureDelta0.ball 4
         ((PureDelta0.mem 3 0).and ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).not)))))
  -- Outer env: `0=q, 1=ω₁, 2=ω`.
  -- Inside `∀ p ∈ q, ∀ i v, p = (i, v) → ∀ C n, i = (C, n) → ∀ F₀ F₁, v = (F₀, F₁) → ...`:
  -- Depth 7: `0=F₁, 1=F₀, 2=n, 3=C, 4=v, 5=i, 6=p, 7=q, 8=ω₁, 9=ω`.
  let idxTr : ℕ → ℕ | 0 => 0 | 1 => 4 | 2 => 9 | _ => 10
  have hRaw : PureDelta0 _ :=
    PureDelta0.ball 0 (PureDelta0.ball_pair 0 (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
      ((PureDelta0.ball 1 (hIsTr.reindex idxTr)).and
       (PureDelta0.ball 0 (hIsTr.reindex idxTr))))))
  have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hTrIff : ∀ C t, (∃ ξ ∈ aleph1In M, ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
      (∃ p ∈ t, ∃ u ∈ p, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ∧
      ξ ∈ α ∧ ∀ β ∈ C, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α))) ↔ t ∈ nsvTriplesIn M C := fun C t => by
    rw [mem_nsvTriplesIn]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun α =>
      and_congr_right fun _ => exists_congr fun k => and_congr_right fun _ =>
      and_congr ⟨fun ⟨_, _, u, _, ht, hu⟩ => hu ▸ ht,
        fun ht => ⟨{ZFSet.pair ξ α}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α,
          ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩ Iff.rfl
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      Function.comp_apply, idxTr, hTrIff]
    constructor
    · intro h i _ C n hi F₀ F₁ hpair
      exact h (ZFSet.pair i (ZFSet.pair F₀ F₁)) hpair i (ZFSet.pair F₀ F₁) rfl C n hi F₀ F₁ rfl
    · intro h p hp i v hpEq C n hi F₀ F₁ hvEq
      exact h i (mem_dom.mpr ⟨v, hpEq ▸ hp⟩) C n hi F₀ F₁ (hvEq ▸ hpEq ▸ hp))
    (finPartialFunsIn_mem nsvProdIdx_mem nsvAllConds_mem)

/-- Under `GCHIn M`, `nsvProdRaw M` injects into `ω₂^M`. -/
theorem hasInjectionIn_nsvProdRaw_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (nsvProdRaw M) (aleph2In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hClubsTo2 : HasInjectionIn M (clubsIn M) (aleph2In M) :=
    hasInjectionIn_trans clubsIn_mem (TransitiveModel.powersetIn_mem h1M) h2M
      (hasInjectionIn_of_subset clubsIn_mem ZFSet.sep_subset)
      (hGCH (aleph1In M) h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  have hIdxTo2 : HasInjectionIn M (nsvProdIdx M) (aleph2In M) :=
    hasInjectionIn_trans nsvProdIdx_mem (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map clubsIn_mem hW h2M h2M hClubsTo2
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 2)))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hTrTo1 : HasInjectionIn M (nsvAllTriples M) (aleph1In M) :=
    hasInjectionIn_trans nsvAllTriples_mem (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem h1M h1M) hW h1M h1M
        (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  have hFinTrTo1 : HasInjectionIn M (nsvFinSubsetsIn M (nsvAllTriples M)) (aleph1In M) :=
    hasInjectionIn_nsvFinSubsetsIn nsvAllTriples_mem h1M isCardinalIn_aleph1In
      omega_subset_aleph1In hTrTo1
  have hCondTo2 : HasInjectionIn M (nsvAllConds M) (aleph2In M) :=
    hasInjectionIn_trans nsvAllConds_mem h1M h2M
      (hasInjectionIn_trans nsvAllConds_mem (TransitiveModel.prod_mem h1M h1M) h1M
        (hasInjectionIn_prod_map (nsvFinSubsetsIn_mem nsvAllTriples_mem)
          (nsvFinSubsetsIn_mem nsvAllTriples_mem) h1M h1M hFinTrTo1 hFinTrTo1)
        (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In))
      (hasInjectionIn_of_subset h1M (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  -- Embed `nsvProdRaw M ⊆ finPartialFunsIn M (nsvProdIdx M) (nsvAllConds M)` into `finSeqs ω₂`.
  let B := ZFSet.prod (nsvProdIdx M) (nsvAllConds M)
  have hBM : B ∈ M := TransitiveModel.prod_mem nsvProdIdx_mem nsvAllConds_mem
  have hBTo2 : HasInjectionIn M B (aleph2In M) :=
    hasInjectionIn_trans hBM (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map nsvProdIdx_mem nsvAllConds_mem h2M h2M hIdxTo2 hCondTo2)
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hRawSubFin : nsvProdRaw M ⊆ nsvFinSubsetsIn M B := fun q hq => by
    obtain ⟨hqM, hqSub, hqFn, hqDomFin⟩ :=
      (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp (mem_nsvProdRaw.mp hq).1
    obtain ⟨k, e, heM, heBij⟩ := hqDomFin
    have hSurj : HasSurjectionIn M (zfNat.{u} k) q := by
      let g := ZFSet.sep (fun pr => ∃ j ∈ zfNat.{u} k, ∃ z ∈ q, pr = ZFSet.pair j z ∧
          ∃ i v, z = ZFSet.pair i v ∧ ZFSet.pair j i ∈ e) (ZFSet.prod (zfNat.{u} k) q)
      have hgM : g ∈ M := by
        have hRaw' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ j ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair j z ∧
              ∃ i v, z = ZFSet.pair i v ∧ ZFSet.pair j i ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex_pair 0 (PureDelta0.pair_mem 3 1 7))))
        have hD1 := hRaw'.toDefinable1 (M := M) [zfNat k, q, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact TransitiveModel.trans hW (zfNat_mem_omega k)
          · exact hqM
          · exact heM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) hqM)
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun j hj => ?_⟩, fun z hz => ?_⟩
      · obtain ⟨i, hji, _⟩ := heBij.1.1.2 j hj
        obtain ⟨v, hiv⟩ := mem_dom.mp (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hji)).2
        refine ⟨ZFSet.pair i v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hiv⟩,
          j, hj, ZFSet.pair i v, hiv, rfl, i, v, rfl, hji⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, _, hz'q, hp, i', v', rfl, hji'⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hiEq := (isFunction_of_isFunc heBij.1.1).2 j i' i hji' hji
        subst hiEq
        rw [hqFn.2 i' v' v hz'q hiv]
      · obtain ⟨i, v, rfl⟩ := hqFn.1 z hz
        obtain ⟨j, hj, hji⟩ := heBij.2.2 i (mem_dom.mpr ⟨v, hz⟩)
        exact ⟨j, hj, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hz⟩,
          j, hj, ZFSet.pair i v, hz, rfl, i, v, rfl, hji⟩⟩
    exact (mem_nsvFinSubsetsIn hBM).mpr ⟨hqM, hqSub, isFiniteIn_of_hasInjectionIn_zfNat hqM
      (hasInjectionIn_of_hasSurjectionIn hqM (TransitiveModel.trans hW (zfNat_mem_omega k)) hSurj)⟩
  exact hasInjectionIn_trans nsvProdRaw_mem (nsvFinSubsetsIn_mem hBM) h2M
    (hasInjectionIn_of_subset nsvProdRaw_mem hRawSubFin)
    (hasInjectionIn_nsvFinSubsetsIn hBM h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hBTo2)

/-- Predicate: `n ∈ u_B(t)` for a coded triple `t = ((ξ, α), k)`. -/
def NSVBasicHit (B t n : ZFSet.{u}) : Prop :=
  ∃ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k ∧ n ∈ nsvBasicSet B ξ α k

/-- Ground-model set of integers `n ∈ ω` lying in `u_B(t₀) ∩ u_B(t₁)` for some `i ∈ dom q`
with `q(i) = (F₀, F₁)`, `t₀ ∈ F₀`, `t₁ ∈ F₁`. -/
def nsvBadSet (B q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n => ∃ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t₀ ∈ F₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ZFSet.omega

/-- Ground-model set of integers `n ∈ ω` creating a cross-clash between `q₁` and `q₂` at some
shared coordinate `i ∈ dom q₁ ∩ dom q₂`. -/
def nsvCrossBad (B q₁ q₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n => ∃ i F₀ F₁ G₀ G₁,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∧ ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ ∧
      ((∃ t₀ ∈ F₀, ∃ t₁ ∈ G₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ∨
       (∃ t₀ ∈ G₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n))) ZFSet.omega

/-- Bounded-quantifier expansion of `NSVBasicHit B t n` (opaque `def` to avoid `whnf` blowup). -/
private def NSVBasicHitRaw (ω₁ ω B t n : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ ω₁, ∃ α ∈ ω₁, ∃ k ∈ ω,
    (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ∧
    (∃ a ∈ ran B, ZFSet.pair α a ∈ B ∧ n ∈ a) ∧
    ¬ (∃ a ∈ ran B, ZFSet.pair ξ a ∈ B ∧ n ∈ a) ∧ n ∉ k

/-- Reusable `PureDelta0` witness for `NSVBasicHitRaw` (env: `0=t, 1=n, 2=ω₁, 3=ω, 4=B`). -/
private theorem pureDelta0_nsvBasicHit :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => NSVBasicHitRaw (ρ 2) (ρ 3) (ρ 4) (ρ 0) (ρ 1)) := by
  have hMemApp (nI αI BI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ran (ρ BI), ZFSet.pair (ρ αI) a ∈ ρ BI ∧ ρ nI ∈ a) :=
    PureDelta0.bex_ran BI ((PureDelta0.pair_mem (αI + 1) 0 (BI + 1)).and
      (PureDelta0.mem (nI + 1) 0))
  exact (PureDelta0.bex 2 (PureDelta0.bex 3 (PureDelta0.bex 5
    ((PureDelta0.bex 3 (PureDelta0.bex 0
      ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
     ((hMemApp 4 1 7).and ((hMemApp 4 2 7).not.and (PureDelta0.mem 4 0).not)))))).of_iff
    fun _ => Iff.rfl

private theorem nsvBasicHit_iff_raw {B t n : ZFSet.{u}} (ht : t ∈ nsvAllTriples M) :
    NSVBasicHitRaw (aleph1In M) ZFSet.omega B t n ↔ NSVBasicHit B t n := by
  obtain ⟨u, hu, k', hk', htEq⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨ξ', hξ', α', hα', rfl⟩ := ZFSet.mem_prod.mp hu
  have hApp : ∀ α, (∃ a ∈ ran B, ZFSet.pair α a ∈ B ∧ n ∈ a) ↔ n ∈ apply B α := fun α => by
    simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
    exact ⟨fun ⟨a, ha, hαa, hna⟩ => ⟨a, ⟨ha, hαa⟩, hna⟩,
      fun ⟨a, ⟨ha, hαa⟩, hna⟩ => ⟨a, ha, hαa, hna⟩⟩
  simp only [NSVBasicHitRaw, NSVBasicHit, nsvBasicSet_mem_iff, hApp]
  constructor
  · rintro ⟨ξ, _, α, _, k, _, ⟨_, _, v, _, h1, rfl⟩, h2, h3, h4⟩
    exact ⟨ξ, α, k, h1, h2, h3, h4⟩
  · rintro ⟨ξ, α, k, h1, h2, h3, h4⟩
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (h1.symm.trans htEq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    exact ⟨ξ, hξ', α, hα', k, hk',
      ⟨{ZFSet.pair ξ α}, htEq ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α,
        ZFSet.mem_singleton.mpr rfl, htEq, rfl⟩, h2, h3, h4⟩

/-- Ground-model function `nsvBadMap M B : nsvProdRaw M → 𝒫^M(ω)` mapping `q ↦ nsvBadSet B q`. -/
def nsvBadMap (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ q ∈ nsvProdRaw M, ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
      pr = ZFSet.pair q S ∧ S = nsvBadSet B q)
    (ZFSet.prod (nsvProdRaw M) (TransitiveModel.powersetIn M ZFSet.omega))

theorem nsvBadMap_mem_and_isFunc {B : ZFSet.{u}} (hBM : B ∈ M) :
    nsvBadMap M B ∈ M ∧
    ZFSet.IsFunc (nsvProdRaw M) (TransitiveModel.powersetIn M ZFSet.omega) (nsvBadMap M B) ∧
    ∀ q ∈ nsvProdRaw M, apply (nsvBadMap M B) q = nsvBadSet B q := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem (M := M) hW
  have hRawM : nsvProdRaw M ∈ M := nsvProdRaw_mem
  let idx0 : ℕ → ℕ | 0 => 1 | 1 => 7 | 2 => 9 | 3 => 10 | _ => 11
  let idx1 : ℕ → ℕ | 0 => 0 | 1 => 7 | 2 => 9 | 3 => 10 | _ => 11
  have hBadRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
      (PureDelta0.bex 1 (PureDelta0.bex 1
        ((pureDelta0_nsvBasicHit.reindex idx0).and (pureDelta0_nsvBasicHit.reindex idx1))))))
  have hBadIff : ∀ q ∈ nsvProdRaw M, ∀ n ∈ ZFSet.omega,
      (∃ p ∈ q, ∃ i v, p = ZFSet.pair i v ∧ ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧
        ∃ t₀ ∈ F₀, ∃ t₁ ∈ F₁,
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₀ n ∧
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₁ n) ↔
      n ∈ nsvBadSet B q := by
    intro q hq n hnW
    have hqSub := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq).1).2.1
    simp only [nsvBadSet, ZFSet.mem_sep, hnW, true_and]
    constructor
    · rintro ⟨p, hpq, i, v, rfl, F₀, F₁, rfl, t₀, ht₀, t₁, ht₁, h0, h1⟩
      obtain ⟨hF₀, hF₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqSub hpq)).2
      have ht₀T := ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₀).2.1 ht₀
      have ht₁T := ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₁).2.1 ht₁
      exact ⟨i, F₀, F₁, hpq, t₀, ht₀, t₁, ht₁, (nsvBasicHit_iff_raw ht₀T).mp h0,
        (nsvBasicHit_iff_raw ht₁T).mp h1⟩
    · rintro ⟨i, F₀, F₁, hpq, t₀, ht₀, t₁, ht₁, h0, h1⟩
      obtain ⟨hF₀, hF₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqSub hpq)).2
      have ht₀T := ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₀).2.1 ht₀
      have ht₁T := ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₁).2.1 ht₁
      exact ⟨_, hpq, i, _, rfl, F₀, F₁, rfl, t₀, ht₀, t₁, ht₁,
        (nsvBasicHit_iff_raw ht₀T).mpr h0, (nsvBasicHit_iff_raw ht₁T).mpr h1⟩
  have hBadSetM : ∀ q ∈ nsvProdRaw M, nsvBadSet B q ∈ M := fun q hq => by
    have hD1 := ((PureDelta0.mem 0 3).and hBadRaw).toDefinable1 (M := M)
      [q, aleph1In M, ZFSet.omega, B] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans hRawM hq
        · exact h1M
        · exact hW
        · exact hBM)
    have hSep : ZFSet.sep (fun n => n ∈ nsvBadSet B q) ZFSet.omega = nsvBadSet B q := by
      ext n; exact ⟨fun h => (ZFSet.mem_sep.mp h).2,
        fun h => ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
    rw [← hSep]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idx0, idx1]
      by_cases hnW : ρ 0 ∈ ZFSet.omega
      · exact (and_iff_right hnW).trans (hBadIff q hq (ρ 0) hnW)
      · exact ⟨fun h => (hnW h.1).elim, fun h => (hnW (ZFSet.mem_sep.mp h).1).elim⟩) hW
  let idxBad : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 6 | 3 => 7 | _ => 8
  have hMapRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 7).and (hBadRaw.reindex idxBad))).and
       (PureDelta0.ball 6 ((hBadRaw.reindex idxBad).imp (PureDelta0.mem 0 1))))))
  have hD1 := hMapRaw.toDefinable1 (M := M)
    [nsvProdRaw M, TransitiveModel.powersetIn M ZFSet.omega, aleph1In M, ZFSet.omega, B]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hMapM : nsvBadMap M B ∈ M :=
    TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxBad]
      refine exists_congr fun q => and_congr_right fun hq => exists_congr fun S =>
        and_congr_right fun hSPW => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨h1, h2⟩
        ext n; constructor
        · intro hnS; exact (hBadIff q hq n (h1 n hnS).1).mp (h1 n hnS).2
        · intro hnB
          have hnW := (ZFSet.mem_sep.mp hnB).1
          exact h2 n hnW ((hBadIff q hq n hnW).mpr hnB)
      · rintro rfl
        exact ⟨fun n hnB => ⟨(ZFSet.mem_sep.mp hnB).1,
            (hBadIff q hq n (ZFSet.mem_sep.mp hnB).1).mpr hnB⟩,
          fun n hnW h => (hBadIff q hq n hnW).mp h⟩) (TransitiveModel.prod_mem hRawM hPW)
  have hMapFunc : ZFSet.IsFunc (nsvProdRaw M) (TransitiveModel.powersetIn M ZFSet.omega)
      (nsvBadMap M B) := by
    refine ⟨ZFSet.sep_subset, fun q hq => ?_⟩
    have hSPW : nsvBadSet B q ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hBadSetM q hq, ZFSet.sep_subset⟩
    refine ⟨nsvBadSet B q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hSPW⟩,
      q, hq, _, hSPW, rfl, rfl⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  refine ⟨hMapM, hMapFunc, fun q hq => ?_⟩
  have hSPW : nsvBadSet B q ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hBadSetM q hq, ZFSet.sep_subset⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hMapFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hSPW⟩, q, hq, _, hSPW, rfl, rfl⟩)

/-- Ground-model function `nsvCrossMap M B : (nsvProdRaw M × nsvProdRaw M) → 𝒫^M(ω)` mapping
`(q₁, q₂) ↦ nsvCrossBad B q₁ q₂`. -/
def nsvCrossMap (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ q₁ ∈ nsvProdRaw M, ∃ q₂ ∈ nsvProdRaw M,
      ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
        pr = ZFSet.pair (ZFSet.pair q₁ q₂) S ∧ S = nsvCrossBad B q₁ q₂)
    (ZFSet.prod (ZFSet.prod (nsvProdRaw M) (nsvProdRaw M))
      (TransitiveModel.powersetIn M ZFSet.omega))

theorem nsvCrossMap_mem_and_isFunc {B : ZFSet.{u}} (hBM : B ∈ M) :
    nsvCrossMap M B ∈ M ∧
    ZFSet.IsFunc (ZFSet.prod (nsvProdRaw M) (nsvProdRaw M))
      (TransitiveModel.powersetIn M ZFSet.omega) (nsvCrossMap M B) ∧
    ∀ q₁ ∈ nsvProdRaw M, ∀ q₂ ∈ nsvProdRaw M,
      apply (nsvCrossMap M B) (ZFSet.pair q₁ q₂) = nsvCrossBad B q₁ q₂ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem (M := M) hW
  have hRawM : nsvProdRaw M ∈ M := nsvProdRaw_mem
  let idx0 : ℕ → ℕ | 0 => 1 | 1 => 12 | 2 => 15 | 3 => 16 | _ => 17
  let idx1 : ℕ → ℕ | 0 => 0 | 1 => 12 | 2 => 15 | 3 => 16 | _ => 17
  have hCrossRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
      (PureDelta0.bex 7 (PureDelta0.bex_pair 0 ((PureDelta0.eq 6 1).and
        (PureDelta0.bex_pair 0
          ((PureDelta0.bex 6 (PureDelta0.bex 1
            ((pureDelta0_nsvBasicHit.reindex idx0).and (pureDelta0_nsvBasicHit.reindex idx1)))).or
           (PureDelta0.bex 1 (PureDelta0.bex 6
            ((pureDelta0_nsvBasicHit.reindex idx0).and
              (pureDelta0_nsvBasicHit.reindex idx1)))))))))))
  have hCrossIff : ∀ q₁ ∈ nsvProdRaw M, ∀ q₂ ∈ nsvProdRaw M, ∀ n ∈ ZFSet.omega,
      (∃ p₁ ∈ q₁, ∃ i v₁, p₁ = ZFSet.pair i v₁ ∧ ∃ F₀ F₁, v₁ = ZFSet.pair F₀ F₁ ∧
        ∃ p₂ ∈ q₂, ∃ i' v₂, p₂ = ZFSet.pair i' v₂ ∧ i = i' ∧ ∃ G₀ G₁, v₂ = ZFSet.pair G₀ G₁ ∧
        ((∃ t₀ ∈ F₀, ∃ t₁ ∈ G₁,
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₀ n ∧
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₁ n) ∨
         (∃ t₀ ∈ G₀, ∃ t₁ ∈ F₁,
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₀ n ∧
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₁ n))) ↔
      n ∈ nsvCrossBad B q₁ q₂ := by
    intro q₁ hq₁ q₂ hq₂ n hnW
    have hq₁S := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq₁).1).2.1
    have hq₂S := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq₂).1).2.1
    simp only [nsvCrossBad, ZFSet.mem_sep, hnW, true_and]
    constructor
    · rintro ⟨p₁, hp₁, i, v₁, rfl, F₀, F₁, rfl, p₂, hp₂, i', v₂, rfl, rfl, G₀, G₁, rfl, hDisj⟩
      obtain ⟨hF₀, hF₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₁S hp₁)).2
      obtain ⟨hG₀, hG₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₂S hp₂)).2
      refine ⟨i, F₀, F₁, G₀, G₁, hp₁, hp₂, hDisj.elim
        (fun ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ => Or.inl ⟨t₀, ht₀, t₁, ht₁,
          (nsvBasicHit_iff_raw (((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₀).2.1 ht₀)).mp h0,
          (nsvBasicHit_iff_raw (((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hG₁).2.1 ht₁)).mp h1⟩)
        (fun ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ => Or.inr ⟨t₀, ht₀, t₁, ht₁,
          (nsvBasicHit_iff_raw (((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hG₀).2.1 ht₀)).mp h0,
          (nsvBasicHit_iff_raw (((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₁).2.1 ht₁)).mp h1⟩)⟩
    · rintro ⟨i, F₀, F₁, G₀, G₁, hp₁, hp₂, hDisj⟩
      obtain ⟨hF₀, hF₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₁S hp₁)).2
      obtain ⟨hG₀, hG₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₂S hp₂)).2
      refine ⟨_, hp₁, i, _, rfl, F₀, F₁, rfl, _, hp₂, i, _, rfl, rfl, G₀, G₁, rfl, hDisj.elim
        (fun ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ => Or.inl ⟨t₀, ht₀, t₁, ht₁,
          (nsvBasicHit_iff_raw (((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₀).2.1 ht₀)).mpr h0,
          (nsvBasicHit_iff_raw (((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hG₁).2.1 ht₁)).mpr h1⟩)
        (fun ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ => Or.inr ⟨t₀, ht₀, t₁, ht₁,
          (nsvBasicHit_iff_raw (((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hG₀).2.1 ht₀)).mpr h0,
          (nsvBasicHit_iff_raw (((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₁).2.1 ht₁)).mpr h1⟩)⟩
  have hCrossSetM : ∀ q₁ ∈ nsvProdRaw M, ∀ q₂ ∈ nsvProdRaw M, nsvCrossBad B q₁ q₂ ∈ M :=
    fun q₁ hq₁ q₂ hq₂ => by
      have hD1 := ((PureDelta0.mem 0 4).and hCrossRaw).toDefinable1 (M := M)
        [q₁, q₂, aleph1In M, ZFSet.omega, B] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact TransitiveModel.trans hRawM hq₁
          · exact TransitiveModel.trans hRawM hq₂
          · exact h1M
          · exact hW
          · exact hBM)
      have hSep : ZFSet.sep (fun n => n ∈ nsvCrossBad B q₁ q₂) ZFSet.omega =
          nsvCrossBad B q₁ q₂ := by
        ext n; exact ⟨fun h => (ZFSet.mem_sep.mp h).2,
          fun h => ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
      rw [← hSep]
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          Function.comp_apply, idx0, idx1]
        by_cases hnW : ρ 0 ∈ ZFSet.omega
        · exact (and_iff_right hnW).trans (hCrossIff q₁ hq₁ q₂ hq₂ (ρ 0) hnW)
        · exact ⟨fun h => (hnW h.1).elim, fun h => (hnW (ZFSet.mem_sep.mp h).1).elim⟩) hW
  let idxCr : ℕ → ℕ | 0 => 0 | 1 => 3 | 2 => 2 | 3 => 7 | 4 => 8 | _ => 9
  have hPairPair (a b c d : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ d = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, v, huv, hu, hv⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hv; rw [huv, hu, hv],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hMapRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 ((hPairPair 2 1 0 3).and
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 8).and (hCrossRaw.reindex idxCr))).and
       (PureDelta0.ball 7 ((hCrossRaw.reindex idxCr).imp (PureDelta0.mem 0 1)))))))
  have hD1 := hMapRaw.toDefinable1 (M := M)
    [nsvProdRaw M, TransitiveModel.powersetIn M ZFSet.omega, aleph1In M, ZFSet.omega, B]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hMapM : nsvCrossMap M B ∈ M :=
    TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxCr]
      refine exists_congr fun q₁ => and_congr_right fun hq₁ => exists_congr fun q₂ =>
        and_congr_right fun hq₂ => exists_congr fun S => and_congr_right fun _ =>
        and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨h1, h2⟩
        ext n; constructor
        · intro hnS; exact (hCrossIff q₁ hq₁ q₂ hq₂ n (h1 n hnS).1).mp (h1 n hnS).2
        · intro hnC
          have hnW := (ZFSet.mem_sep.mp hnC).1
          exact h2 n hnW ((hCrossIff q₁ hq₁ q₂ hq₂ n hnW).mpr hnC)
      · rintro rfl
        exact ⟨fun n hnC => ⟨(ZFSet.mem_sep.mp hnC).1,
            (hCrossIff q₁ hq₁ q₂ hq₂ n (ZFSet.mem_sep.mp hnC).1).mpr hnC⟩,
          fun n hnW h => (hCrossIff q₁ hq₁ q₂ hq₂ n hnW).mp h⟩)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hRawM hRawM) hPW)
  have hMapFunc : ZFSet.IsFunc (ZFSet.prod (nsvProdRaw M) (nsvProdRaw M))
      (TransitiveModel.powersetIn M ZFSet.omega) (nsvCrossMap M B) := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hSPW : nsvCrossBad B q₁ q₂ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hCrossSetM q₁ hq₁ q₂ hq₂, ZFSet.sep_subset⟩
    refine ⟨nsvCrossBad B q₁ q₂, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hSPW⟩,
      q₁, hq₁, q₂, hq₂, _, hSPW, rfl, rfl⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨h12, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h12
    rfl
  refine ⟨hMapM, hMapFunc, fun q₁ hq₁ q₂ hq₂ => ?_⟩
  have hSPW : nsvCrossBad B q₁ q₂ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hCrossSetM q₁ hq₁ q₂ hq₂, ZFSet.sep_subset⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hMapFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq₁, hq₂⟩, hSPW⟩,
      q₁, hq₁, q₂, hq₂, _, hSPW, rfl, rfl⟩)

end NSVProductSetup

section NSVProductPoset

/-- Underlying condition set of the finite-support NSV product `ℚ` in `M₁`: raw ground-model
finite partial functions `q ∈ nsvProdRaw M₀` whose bad set `nsvBadSet B q` is disjoint from `c`. -/
def nsvProdP (M₀ : Set ZFSet.{u}) [TransitiveModel M₀] (B c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q => ∀ n ∈ nsvBadSet B q, n ∉ c) (nsvProdRaw M₀)

theorem mem_nsvProdP {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] {B c q : ZFSet.{u}} :
    q ∈ nsvProdP M₀ B c ↔ q ∈ nsvProdRaw M₀ ∧ ∀ n ∈ nsvBadSet B q, n ∉ c :=
  ZFSet.mem_sep

theorem nsvProdP_mem {M₀ M₁ : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) :
    nsvProdP M₀ B c ∈ M₁ := by
  obtain ⟨hBMMap, _, hBadEq⟩ := nsvBadMap_mem_and_isFunc (M := M₀) hBM
  have hRawM : nsvProdRaw M₀ ∈ M₁ := hSub nsvProdRaw_mem
  have hMapM : nsvBadMap M₀ B ∈ M₁ := hSub hBMMap
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 → ∀ n ∈ S, n ∉ ρ 2) :=
    PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball 0 (PureDelta0.mem 0 4).not))
  have hD1 := hRaw.toDefinable1 (M := M₁) [nsvBadMap M₀ B, c] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hSep : ZFSet.sep (fun q => ∀ S ∈ ran (nsvBadMap M₀ B),
      ZFSet.pair q S ∈ nsvBadMap M₀ B → ∀ n ∈ S, n ∉ c) (nsvProdRaw M₀) = nsvProdP M₀ B c := by
    ext q; simp only [nsvProdP, ZFSet.mem_sep]
    refine and_congr_right fun hq => ?_
    obtain ⟨_, hFunc, _⟩ := nsvBadMap_mem_and_isFunc (M := M₀) hBM
    constructor
    · intro h n hn
      have hp : ZFSet.pair q (apply (nsvBadMap M₀ B) q) ∈ nsvBadMap M₀ B :=
        pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ hq)
      exact h _ (mem_ran.mpr ⟨q, hp⟩) hp n (hBadEq q hq ▸ hn)
    · intro h S _ hqS n hnS
      have hSEq : S = nsvBadSet B q :=
        (apply_eq_of_mem (isFunction_of_isFunc hFunc) hqS).symm.trans (hBadEq q hq)
      exact h n (hSEq ▸ hnS)
  rw [← hSep]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    hRawM

/-- Coordinatewise reverse-inclusion ordering on `nsvProdP M₀ B c`. -/
def nsvProdLe (M₀ : Set ZFSet.{u}) [TransitiveModel M₀] (B c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ q' ∈ nsvProdP M₀ B c, ∃ q ∈ nsvProdP M₀ B c, pr = ZFSet.pair q' q ∧
      ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        ∃ G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q' ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁)
    (ZFSet.prod (nsvProdP M₀ B c) (nsvProdP M₀ B c))

theorem mem_nsvProdLe {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] {B c q' q : ZFSet.{u}} :
    ZFSet.pair q' q ∈ nsvProdLe M₀ B c ↔
      q' ∈ nsvProdP M₀ B c ∧ q ∈ nsvProdP M₀ B c ∧
      ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        ∃ G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q' ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁ := by
  unfold nsvProdLe
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hq', hq⟩, q'₁, _, q₁, _, hp, hExt⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨hq', hq, hExt⟩
  · rintro ⟨hq', hq, hExt⟩
    exact ⟨⟨hq', hq⟩, q', hq', q, hq, rfl, hExt⟩

theorem nsvProdLe_mem {M₀ M₁ : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) :
    nsvProdLe M₀ B c ∈ M₁ := by
  have hPM : nsvProdP M₀ B c ∈ M₁ := nsvProdP_mem hSub hBM hcM
  -- Outer env: `0=pr, 1=P`.
  -- `∃ q' ∈ P, ∃ q ∈ P, pr = (q', q) ∧ ∀ p ∈ q, ∃ i v, p=(i,v) ∧ ∃ F₀ F₁, v=(F₀,F₁) ∧
  --  ∃ p' ∈ q', ∃ i' v', p'=(i',v') ∧ i = i' ∧ ∃ G₀ G₁, v'=(G₀,G₁) ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁`
  -- After `G₀, G₁`: `0=G₁, 1=G₀, ..., 9=p, 10=q, 11=q', 12=pr, 13=P`.
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
        (PureDelta0.bex 6 (PureDelta0.bex_pair 0 ((PureDelta0.eq 6 1).and
          (PureDelta0.bex_pair 0
            ((PureDelta0.ball 6 (PureDelta0.mem 0 2)).and
             (PureDelta0.ball 5 (PureDelta0.mem 0 1))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M₁) [nsvProdP M₀ B c] (fun z hz => by
    simp only [List.mem_singleton] at hz; exact hz ▸ hPM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    refine exists_congr fun q' => and_congr_right fun hq' => exists_congr fun q =>
      and_congr_right fun hq => and_congr_right fun _ => ?_
    have hqS := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (mem_nsvProdP.mp hq).1).1).2.1
    constructor
    · intro h i F₀ F₁ hp
      obtain ⟨_, _, hpEq, _, _, hvEq, p', hp', i', v', rfl, rfl, G₀, G₁, rfl, h0, h1⟩ := h _ hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hvEq
      exact ⟨G₀, G₁, hp', h0, h1⟩
    · intro h p hp
      obtain ⟨i, _, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hqS hp)
      obtain ⟨F₀, _, F₁, _, rfl⟩ := ZFSet.mem_prod.mp hv
      obtain ⟨G₀, G₁, hp', h0, h1⟩ := h i F₀ F₁ hp
      exact ⟨i, _, rfl, F₀, F₁, rfl, _, hp', i, _, rfl, rfl, G₀, G₁, rfl, h0, h1⟩)
    (TransitiveModel.prod_mem hPM hPM)

/-- The finite-support NSV product forcing poset `ℚ` inside `M₁`. -/
def nsvProdPoset (M₀ M₁ : Set ZFSet.{u}) [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) : ForcingPoset M₁ where
  P := nsvProdP M₀ B c
  le := nsvProdLe M₀ B c
  one := ∅
  P_mem := nsvProdP_mem hSub hBM hcM
  le_mem := nsvProdLe_mem hSub hBM hcM
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.empty_mem M₁
  one_mem_P := mem_nsvProdP.mpr ⟨mem_nsvProdRaw.mpr ⟨(mem_finPartialFunsIn nsvProdIdx_mem
      nsvAllConds_mem).mpr ⟨TransitiveModel.empty_mem M₀, ZFSet.empty_subset _,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
          fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        by rw [show dom (∅ : ZFSet.{u}) = ∅ from ZFSet.ext fun x => by simp [mem_dom]]
           exact isFiniteIn_empty⟩,
      fun _ _ _ _ _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
    fun _ hn => by
      obtain ⟨_, _, _, _, h, _⟩ := ZFSet.mem_sep.mp hn
      exact (ZFSet.notMem_empty _ h).elim⟩
  le_refl := fun q hq => mem_nsvProdLe.mpr ⟨hq, hq, fun _ F₀ F₁ hp =>
    ⟨F₀, F₁, hp, fun _ h => h, fun _ h => h⟩⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨hp, hq, h1⟩ := mem_nsvProdLe.mp hpq
    obtain ⟨_, hr, h2⟩ := mem_nsvProdLe.mp hqr
    refine mem_nsvProdLe.mpr ⟨hp, hr, fun i F₀ F₁ h => ?_⟩
    obtain ⟨G₀, G₁, hqG, hF0, hF1⟩ := h2 i F₀ F₁ h
    obtain ⟨H₀, H₁, hpH, hG0, hG1⟩ := h1 i G₀ G₁ hqG
    exact ⟨H₀, H₁, hpH, fun _ hx => hG0 (hF0 hx), fun _ hx => hG1 (hF1 hx)⟩
  le_one := fun q hq => mem_nsvProdLe.mpr ⟨hq, mem_nsvProdP.mpr ⟨mem_nsvProdRaw.mpr
      ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
        ⟨TransitiveModel.empty_mem M₀, ZFSet.empty_subset _,
          ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
            fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
          by rw [show dom (∅ : ZFSet.{u}) = ∅ from ZFSet.ext fun x => by simp [mem_dom]]
             exact isFiniteIn_empty⟩,
        fun _ _ _ _ _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ hn => by
        obtain ⟨_, _, _, _, h, _⟩ := ZFSet.mem_sep.mp hn
        exact (ZFSet.notMem_empty _ h).elim⟩,
    fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩

/-- Coordinatewise union of two raw conditions `q₁, q₂ ∈ nsvProdRaw M₀`. -/
private def nsvProdJoin (M₀ : Set ZFSet.{u}) [TransitiveModel M₀] (q₁ q₂ : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ i ∈ dom q₁ ∪ dom q₂,
      (i ∉ dom q₂ ∧ pr ∈ q₁ ∧ ∃ v, pr = ZFSet.pair i v) ∨
      (i ∉ dom q₁ ∧ pr ∈ q₂ ∧ ∃ v, pr = ZFSet.pair i v) ∨
      (∃ F₀ F₁ G₀ G₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∧
        ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ ∧
        pr = ZFSet.pair i (ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁))))
    (ZFSet.prod (dom q₁ ∪ dom q₂) (nsvAllConds M₀))

private theorem nsvProdJoin_mem_raw {M₀ : Set ZFSet.{u}} [TransitiveModel M₀]
    {q₁ q₂ : ZFSet.{u}} (hq₁ : q₁ ∈ nsvProdRaw M₀) (hq₂ : q₂ ∈ nsvProdRaw M₀) :
    nsvProdJoin M₀ q₁ q₂ ∈ nsvProdRaw M₀ ∧
    (∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ →
      ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ nsvProdJoin M₀ q₁ q₂ ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁) ∧
    (∀ i G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ →
      ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ nsvProdJoin M₀ q₁ q₂ ∧ G₀ ⊆ H₀ ∧ G₁ ⊆ H₁) ∧
    ∀ B n, n ∈ nsvBadSet B (nsvProdJoin M₀ q₁ q₂) →
      n ∈ nsvBadSet B q₁ ∨ n ∈ nsvBadSet B q₂ ∨ n ∈ nsvCrossBad B q₁ q₂ := by
  have h1 := mem_nsvProdRaw.mp hq₁
  have h2 := mem_nsvProdRaw.mp hq₂
  obtain ⟨hq₁M, hq₁S, hq₁Fn, hq₁Fin⟩ :=
    (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp h1.1
  obtain ⟨hq₂M, hq₂S, hq₂Fn, hq₂Fin⟩ :=
    (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp h2.1
  have hDM : dom q₁ ∪ dom q₂ ∈ M₀ := TransitiveModel.union_mem (dom_mem hq₁M) (dom_mem hq₂M)
  -- `nsvProdJoin M₀ q₁ q₂ ∈ M₀` via `PureDelta0` over `(dom q₁ ∪ dom q₂) × nsvAllConds M₀`.
  have hJoinM : nsvProdJoin M₀ q₁ q₂ ∈ M₀ := by
    -- Helper: `ρ u = ρ a ∪ ρ b` via `PureDelta0`.
    have hIsUnion (a b u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ u = ρ a ∪ ρ b) :=
      ((PureDelta0.ball u ((PureDelta0.mem 0 (a + 1)).or (PureDelta0.mem 0 (b + 1)))).and
        ((PureDelta0.ball a (PureDelta0.mem 0 (u + 1))).and
         (PureDelta0.ball b (PureDelta0.mem 0 (u + 1))))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨hL, hA, hB⟩; ext x; rw [ZFSet.mem_union]
          exact ⟨hL x, fun hx => hx.elim (hA x) (hB x)⟩
        · intro h; rw [h]
          exact ⟨fun x hx => ZFSet.mem_union.mp hx,
            fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
            fun x hx => ZFSet.mem_union.mpr (Or.inr hx)⟩
    -- Env: `0=pr, 1=dom q₁ ∪ dom q₂, 2=q₁, 3=q₂, 4=dom q₁, 5=dom q₂`.
    -- `∃ i ∈ ρ 1, ∃ i' v, pr = (i', v) ∧ i' = i ∧ (...)`
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 1 ((PureDelta0.eq 1 2).and
        (((PureDelta0.mem 2 8).not.and (PureDelta0.mem 3 5)).or
         (((PureDelta0.mem 2 7).not.and (PureDelta0.mem 3 6)).or
          (PureDelta0.bex_pair 0 (PureDelta0.bex 7 (PureDelta0.bex_pair 0
            ((PureDelta0.eq 1 6).and (PureDelta0.bex_pair 0
              (PureDelta0.bex 13 (PureDelta0.bex_pair 0
                ((PureDelta0.eq 1 11).and (PureDelta0.bex_pair 0
                  ((hIsUnion 6 1 11).and (hIsUnion 5 0 10)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M₀)
      [dom q₁ ∪ dom q₂, q₁, q₂, dom q₁, dom q₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hDM
        · exact hq₁M
        · exact hq₂M
        · exact dom_mem hq₁M
        · exact dom_mem hq₂M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun i => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨i', v, hpr, rfl, h1 | h2 | h3⟩
        · exact Or.inl ⟨h1.1, h1.2, v, hpr⟩
        · exact Or.inr (Or.inl ⟨h2.1, h2.2, v, hpr⟩)
        · rcases h3 with ⟨H₀, H₁, hv, p₁, hp₁, i₁, v₁, hp₁Eq, rfl, F₀, F₁, rfl,
            p₂, hp₂, i₂, v₂, hp₂Eq, rfl, G₀, G₁, rfl, hH₀, hH₁⟩
          exact Or.inr (Or.inr ⟨F₀, F₁, G₀, G₁, hp₁Eq ▸ hp₁, hp₂Eq ▸ hp₂,
            by rw [hpr, hv, hH₀, hH₁]⟩)
      · rintro (⟨hni, hp, v, hpr⟩ | ⟨hni, hp, v, hpr⟩ | ⟨F₀, F₁, G₀, G₁, hp₁, hp₂, hpr⟩)
        · exact ⟨i, v, hpr, rfl, Or.inl ⟨hni, hp⟩⟩
        · exact ⟨i, v, hpr, rfl, Or.inr (Or.inl ⟨hni, hp⟩)⟩
        · exact ⟨i, ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁), hpr, rfl, Or.inr (Or.inr
            ⟨F₀ ∪ G₀, F₁ ∪ G₁, rfl, _, hp₁, i, _, rfl, rfl, F₀, F₁, rfl,
              _, hp₂, i, _, rfl, rfl, G₀, G₁, rfl, rfl, rfl⟩)⟩)
      (TransitiveModel.prod_mem hDM nsvAllConds_mem)
  have hJoinSub : nsvProdJoin M₀ q₁ q₂ ⊆ ZFSet.prod (nsvProdIdx M₀) (nsvAllConds M₀) := by
    intro p hp
    obtain ⟨hP, _⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp hP
    refine ZFSet.pair_mem_prod.mpr ⟨?_, hv⟩
    rcases ZFSet.mem_union.mp hi with hi1 | hi2
    · obtain ⟨w, h⟩ := mem_dom.mp hi1; exact (ZFSet.pair_mem_prod.mp (hq₁S h)).1
    · obtain ⟨w, h⟩ := mem_dom.mp hi2; exact (ZFSet.pair_mem_prod.mp (hq₂S h)).1
  have hJoinFn : IsFunction (nsvProdJoin M₀ q₁ q₂) := by
    refine ⟨fun p hp => let ⟨i, _, v, _, h⟩ := ZFSet.mem_prod.mp (hJoinSub hp); ⟨i, v, h⟩,
      fun i v₁ v₂ h1p h2p => ?_⟩
    obtain ⟨_, i₁, _, hC1⟩ := ZFSet.mem_sep.mp h1p
    obtain ⟨_, i₂, _, hC2⟩ := ZFSet.mem_sep.mp h2p
    have hi1 : i₁ = i := by
      rcases hC1 with ⟨_, _, _, hp⟩ | ⟨_, _, _, hp⟩ | ⟨_, _, _, _, _, _, hp⟩ <;>
        exact (ZFSet.pair_inj.mp hp).1.symm
    have hi2 : i₂ = i := by
      rcases hC2 with ⟨_, _, _, hp⟩ | ⟨_, _, _, hp⟩ | ⟨_, _, _, _, _, _, hp⟩ <;>
        exact (ZFSet.pair_inj.mp hp).1.symm
    rw [hi1] at hC1; rw [hi2] at hC2
    rcases hC1 with ⟨hni2, hp1, _, _⟩ | ⟨hni1, hp1, _, _⟩ | ⟨F₀, F₁, G₀, G₁, hp11, hp12, hp1Eq⟩
    · rcases hC2 with ⟨_, hp2, _, _⟩ | ⟨hni1, _, _, _⟩ | ⟨_, _, _, _, _, hp22, _⟩
      · exact hq₁Fn.2 i v₁ v₂ hp1 hp2
      · exact (hni1 (mem_dom.mpr ⟨v₁, hp1⟩)).elim
      · exact (hni2 (mem_dom.mpr ⟨_, hp22⟩)).elim
    · rcases hC2 with ⟨hni2, _, _, _⟩ | ⟨_, hp2, _, _⟩ | ⟨_, _, _, _, hp21, _, _⟩
      · exact (hni2 (mem_dom.mpr ⟨v₁, hp1⟩)).elim
      · exact hq₂Fn.2 i v₁ v₂ hp1 hp2
      · exact (hni1 (mem_dom.mpr ⟨_, hp21⟩)).elim
    · rcases hC2 with ⟨hni2, _, _, _⟩ | ⟨hni1, _, _, _⟩ | ⟨F₀', F₁', G₀', G₁', hp21, hp22, hp2Eq⟩
      · exact (hni2 (mem_dom.mpr ⟨_, hp12⟩)).elim
      · exact (hni1 (mem_dom.mpr ⟨_, hp11⟩)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq₁Fn.2 i _ _ hp11 hp21)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq₂Fn.2 i _ _ hp12 hp22)
        exact (ZFSet.pair_inj.mp hp1Eq).2.trans (ZFSet.pair_inj.mp hp2Eq).2.symm
  have hJoinDomSub : dom (nsvProdJoin M₀ q₁ q₂) ⊆ dom q₁ ∪ dom q₂ := fun i hi => by
    obtain ⟨v, hv⟩ := mem_dom.mp hi
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hv).1).1
  have hJoinRaw : nsvProdJoin M₀ q₁ q₂ ∈ nsvProdRaw M₀ := by
    refine mem_nsvProdRaw.mpr ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
      ⟨hJoinM, hJoinSub, hJoinFn, isFiniteIn_of_subset (dom_mem hJoinM) hDM hJoinDomSub
        (isFiniteIn_union (dom_mem hq₁M) (dom_mem hq₂M) hq₁Fin hq₂Fin)⟩,
      fun i _ C n hiEq F₀ F₁ hp => ?_⟩
    subst hiEq
    obtain ⟨_, i', _, hC⟩ := ZFSet.mem_sep.mp hp
    have hi : i' = ZFSet.pair C n := by
      rcases hC with ⟨_, _, _, hEq⟩ | ⟨_, _, _, hEq⟩ | ⟨_, _, _, _, _, _, hEq⟩ <;>
        exact (ZFSet.pair_inj.mp hEq).1.symm
    rw [hi] at hC
    rcases hC with ⟨_, hp1, _, _⟩ | ⟨_, hp2, _, _⟩ | ⟨F₀', F₁', G₀', G₁', hp1, hp2, hpEq⟩
    · exact h1.2 _ (mem_dom.mpr ⟨_, hp1⟩) C n rfl F₀ F₁ hp1
    · exact h2.2 _ (mem_dom.mpr ⟨_, hp2⟩) C n rfl F₀ F₁ hp2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hpEq).2
      obtain ⟨hF0, hF1⟩ := h1.2 _ (mem_dom.mpr ⟨_, hp1⟩) C n rfl F₀' F₁' hp1
      obtain ⟨hG0, hG1⟩ := h2.2 _ (mem_dom.mpr ⟨_, hp2⟩) C n rfl G₀' G₁' hp2
      exact ⟨fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hF0 hx) (fun hx => hG0 hx),
        fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hF1 hx) (fun hx => hG1 hx)⟩
  have hExt1 : ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ →
      ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ nsvProdJoin M₀ q₁ q₂ ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁ := by
    intro i F₀ F₁ hp1
    have hi1 : i ∈ dom q₁ := mem_dom.mpr ⟨_, hp1⟩
    by_cases hi2 : i ∈ dom q₂
    · obtain ⟨v₂, hp2⟩ := mem_dom.mp hi2
      obtain ⟨G₀, hG0, G₁, hG1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₂S hp2)).2
      obtain ⟨hF0, hF1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₁S hp1)).2
      have hU0 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF0
      have hV0 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hG0
      have hU1 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF1
      have hV1 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hG1
      have hFG0 : F₀ ∪ G₀ ∈ nsvFinSubsetsIn M₀ (nsvAllTriples M₀) :=
        (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU0.1 hV0.1,
          fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU0.2.1 hx) (fun hx => hV0.2.1 hx),
          isFiniteIn_union hU0.1 hV0.1 hU0.2.2 hV0.2.2⟩
      have hFG1 : F₁ ∪ G₁ ∈ nsvFinSubsetsIn M₀ (nsvAllTriples M₀) :=
        (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU1.1 hV1.1,
          fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU1.2.1 hx) (fun hx => hV1.2.1 hx),
          isFiniteIn_union hU1.1 hV1.1 hU1.2.2 hV1.2.2⟩
      exact ⟨F₀ ∪ G₀, F₁ ∪ G₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_union.mpr (Or.inl hi1), ZFSet.pair_mem_prod.mpr ⟨hFG0, hFG1⟩⟩,
        i, ZFSet.mem_union.mpr (Or.inl hi1),
        Or.inr (Or.inr ⟨F₀, F₁, G₀, G₁, hp1, hp2, rfl⟩)⟩,
        fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩
    · exact ⟨F₀, F₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl hi1),
        (ZFSet.pair_mem_prod.mp (hq₁S hp1)).2⟩, i, ZFSet.mem_union.mpr (Or.inl hi1),
        Or.inl ⟨hi2, hp1, _, rfl⟩⟩, fun _ h => h, fun _ h => h⟩
  have hExt2 : ∀ i G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ →
      ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ nsvProdJoin M₀ q₁ q₂ ∧ G₀ ⊆ H₀ ∧ G₁ ⊆ H₁ := by
    intro i G₀ G₁ hp2
    have hi2 : i ∈ dom q₂ := mem_dom.mpr ⟨_, hp2⟩
    by_cases hi1 : i ∈ dom q₁
    · obtain ⟨v₁, hp1⟩ := mem_dom.mp hi1
      obtain ⟨F₀, hF0, F₁, hF1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₁S hp1)).2
      obtain ⟨hG0, hG1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₂S hp2)).2
      have hU0 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF0
      have hV0 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hG0
      have hU1 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF1
      have hV1 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hG1
      have hFG0 : F₀ ∪ G₀ ∈ nsvFinSubsetsIn M₀ (nsvAllTriples M₀) :=
        (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU0.1 hV0.1,
          fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU0.2.1 hx) (fun hx => hV0.2.1 hx),
          isFiniteIn_union hU0.1 hV0.1 hU0.2.2 hV0.2.2⟩
      have hFG1 : F₁ ∪ G₁ ∈ nsvFinSubsetsIn M₀ (nsvAllTriples M₀) :=
        (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU1.1 hV1.1,
          fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU1.2.1 hx) (fun hx => hV1.2.1 hx),
          isFiniteIn_union hU1.1 hV1.1 hU1.2.2 hV1.2.2⟩
      exact ⟨F₀ ∪ G₀, F₁ ∪ G₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_union.mpr (Or.inr hi2), ZFSet.pair_mem_prod.mpr ⟨hFG0, hFG1⟩⟩,
        i, ZFSet.mem_union.mpr (Or.inr hi2),
        Or.inr (Or.inr ⟨F₀, F₁, G₀, G₁, hp1, hp2, rfl⟩)⟩,
        fun _ h => ZFSet.mem_union.mpr (Or.inr h), fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩
    · exact ⟨G₀, G₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr hi2),
        (ZFSet.pair_mem_prod.mp (hq₂S hp2)).2⟩, i, ZFSet.mem_union.mpr (Or.inr hi2),
        Or.inr (Or.inl ⟨hi1, hp2, _, rfl⟩)⟩, fun _ h => h, fun _ h => h⟩
  refine ⟨hJoinRaw, hExt1, hExt2, fun B n hn => ?_⟩
  obtain ⟨hnW, i, H₀, H₁, hp, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩ := ZFSet.mem_sep.mp hn
  obtain ⟨_, i', _, hC⟩ := ZFSet.mem_sep.mp hp
  have hiEq : i' = i := by
    rcases hC with ⟨_, _, _, hEq⟩ | ⟨_, _, _, hEq⟩ | ⟨_, _, _, _, _, _, hEq⟩ <;>
      exact (ZFSet.pair_inj.mp hEq).1.symm
  rw [hiEq] at hC
  rcases hC with ⟨_, hp1, _, _⟩ | ⟨_, hp2, _, _⟩ | ⟨F₀, F₁, G₀, G₁, hp1, hp2, hpEq⟩
  · exact Or.inl (ZFSet.mem_sep.mpr ⟨hnW, i, H₀, H₁, hp1, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩)
  · exact Or.inr (Or.inl (ZFSet.mem_sep.mpr ⟨hnW, i, H₀, H₁, hp2, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩))
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hpEq).2
    rcases ZFSet.mem_union.mp ht₀ with ht0F | ht0G <;>
      rcases ZFSet.mem_union.mp ht₁ with ht1F | ht1G
    · exact Or.inl (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, hp1, t₀, ht0F, t₁, ht1F, hHit0, hHit1⟩)
    · exact Or.inr (Or.inr (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2,
        Or.inl ⟨t₀, ht0F, t₁, ht1G, hHit0, hHit1⟩⟩))
    · exact Or.inr (Or.inr (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2,
        Or.inr ⟨t₀, ht0G, t₁, ht1F, hHit0, hHit1⟩⟩))
    · exact Or.inr (Or.inl (ZFSet.mem_sep.mpr
        ⟨hnW, i, G₀, G₁, hp2, t₀, ht0G, t₁, ht1G, hHit0, hHit1⟩))

/-- Exact compatibility criterion for `nsvProdPoset`: `q₁` and `q₂` are compatible iff their
ground-model cross-bad set `nsvCrossBad B q₁ q₂` is disjoint from `c`. -/
theorem nsvProdPoset_compat_iff {M₀ M₁ : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c q₁ q₂ : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁)
    (hq₁ : q₁ ∈ (nsvProdPoset M₀ M₁ hSub hBM hcM).P)
    (hq₂ : q₂ ∈ (nsvProdPoset M₀ M₁ hSub hBM hcM).P) :
    (nsvProdPoset M₀ M₁ hSub hBM hcM).Compat q₁ q₂ ↔ ∀ n ∈ nsvCrossBad B q₁ q₂, n ∉ c := by
  constructor
  · rintro ⟨r, _, hr1, hr2⟩ n hn
    obtain ⟨hrP, _, hExt1⟩ := mem_nsvProdLe.mp hr1
    obtain ⟨_, _, hExt2⟩ := mem_nsvProdLe.mp hr2
    have hrFn := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (mem_nsvProdP.mp hrP).1).1).2.2.1
    obtain ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2, hDisj⟩ := ZFSet.mem_sep.mp hn
    obtain ⟨H₀, H₁, hpr1, hF0, hF1⟩ := hExt1 i F₀ F₁ hp1
    obtain ⟨H₀', H₁', hpr2, hG0, hG1⟩ := hExt2 i G₀ G₁ hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrFn.2 i _ _ hpr1 hpr2)
    refine (mem_nsvProdP.mp hrP).2 n (ZFSet.mem_sep.mpr ⟨hnW, i, H₀, H₁, hpr1, ?_⟩)
    rcases hDisj with ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ | ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩
    · exact ⟨t₀, hF0 ht₀, t₁, hG1 ht₁, h0, h1⟩
    · exact ⟨t₀, hG0 ht₀, t₁, hF1 ht₁, h0, h1⟩
  · intro hNoCross
    obtain ⟨hq₁R, hq₁Bad⟩ := mem_nsvProdP.mp hq₁
    obtain ⟨hq₂R, hq₂Bad⟩ := mem_nsvProdP.mp hq₂
    obtain ⟨hJR, hE1, hE2, hJBad⟩ := nsvProdJoin_mem_raw hq₁R hq₂R
    have hJP : nsvProdJoin M₀ q₁ q₂ ∈ nsvProdP M₀ B c := mem_nsvProdP.mpr ⟨hJR, fun n hn => by
      rcases hJBad B n hn with h1 | h2 | h3
      · exact hq₁Bad n h1
      · exact hq₂Bad n h2
      · exact hNoCross n h3⟩
    exact ⟨nsvProdJoin M₀ q₁ q₂, hJP, mem_nsvProdLe.mpr ⟨hJP, hq₁, hE1⟩,
      mem_nsvProdLe.mpr ⟨hJP, hq₂, hE2⟩⟩

/-- Size bound: if `M₀ ⊨ GCH` and `ω₂^{M₁} = ω₂^{M₀}`, then `ℚ.P ↪ ω₂^{M₁}` in `M₁`. -/
theorem hasInjectionIn_nsvProdPoset_aleph2 {M₀ M₁ : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₁] (hSub : M₀ ⊆ M₁)
    (hGCH : GCHIn M₀) (h2Eq : aleph2In M₁ = aleph2In M₀)
    {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) :
    HasInjectionIn M₁ (nsvProdPoset M₀ M₁ hSub hBM hcM).P (aleph2In M₁) := by
  obtain ⟨f, hfM₀, hfInj⟩ := hasInjectionIn_nsvProdRaw_aleph2_of_gch (M := M₀) hGCH
  exact hasInjectionIn_trans (nsvProdP_mem hSub hBM hcM) (hSub nsvProdRaw_mem) aleph2In_mem
    (hasInjectionIn_of_subset (nsvProdP_mem hSub hBM hcM) fun _ h => (mem_nsvProdP.mp h).1)
    ⟨f, hSub hfM₀, h2Eq ▸ hfInj⟩

/-- Helper: in `M₂ = M₁[H]`, build the `ω`-sequence `XSeq` of generic subsets `X_{C₀, n} ⊆ ω`. -/
private theorem nsvProd_xSeq_exists {M₀ : Set ZFSet.{u}} [TransitiveModel M₀]
    (M₁ : CTM.{u}) (hSub : M₀ ⊆ M₁.carrier)
    {B c A : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁.carrier) (hAM : A ∈ M₁.carrier)
    {H : Set ZFSet.{u}} (hH : IsGeneric (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) H)
    {C₀ : ZFSet.{u}} (hC₀ : C₀ ∈ clubsIn M₀) :
    ∃ XSeq ∈ (M₁.extend (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) hH).carrier,
      ∀ n ∈ ZFSet.omega, apply XSeq n = ZFSet.sep (fun m =>
        ∃ q ∈ genericSet (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) H, ∃ F₀ F₁,
          ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair F₀ F₁) ∈ q ∧
          ∃ t ∈ F₀, NSVBasicHit A t m) ZFSet.omega := by
  let Q := nsvProdPoset M₀ M₁.carrier hSub hBM hcM
  let M₂ := M₁.extend Q hH
  have h12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.toIsFilter.one_mem
  have h02 : M₀ ⊆ M₂.carrier := hSub.trans h12
  have hC₀M₂ : C₀ ∈ M₂.carrier := h02 (mem_clubsIn.mp hC₀).1
  have hAM₂ : A ∈ M₂.carrier := h12 hAM
  have h1M₂ : aleph1In M₀ ∈ M₂.carrier := h02 aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M₂.carrier := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem (M := M₂.carrier) hW
  let HSet := genericSet Q H
  have hHM₂ : HSet ∈ M₂.carrier := genericSet_mem_genericExtension Q hH.toIsFilter
  let Xof (n : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun m => ∃ q ∈ HSet, ∃ F₀ F₁,
      ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t ∈ F₀, NSVBasicHit A t m) ZFSet.omega
  let idxX : ℕ → ℕ | 0 => 0 | 1 => 7 | 2 => 11 | 3 => 12 | _ => 13
  have hXRaw : PureDelta0 _ :=
    PureDelta0.bex 2 (PureDelta0.bex 0 (PureDelta0.bex_pair 0
      ((PureDelta0.isPair 7 5 1).and (PureDelta0.bex_pair 0
        (PureDelta0.bex 1 (pureDelta0_nsvBasicHit.reindex idxX))))))
  have hXIff : ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      (∃ q ∈ HSet, ∃ p ∈ q, ∃ i v, p = ZFSet.pair i v ∧ i = ZFSet.pair C₀ n ∧
        ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧ ∃ t ∈ F₀,
          NSVBasicHitRaw (aleph1In M₀) ZFSet.omega A t m) ↔ m ∈ Xof n := by
    intro n _ m hmW
    simp only [Xof, ZFSet.mem_sep, hmW, true_and]
    constructor
    · rintro ⟨q, hqH, p, hpq, i, v, rfl, rfl, F₀, F₁, rfl, t, htF, hHit⟩
      have hqR := (mem_nsvProdP.mp (hH.toIsFilter.subset
        ((mem_genericSet hH.toIsFilter.subset).mp hqH))).1
      have hqS := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
        (mem_nsvProdRaw.mp hqR).1).2.1
      have hF0 := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hpq)).2).1
      have htT := ((mem_nsvFinSubsetsIn (M := M₀) nsvAllTriples_mem).mp hF0).2.1 htF
      exact ⟨q, hqH, F₀, F₁, hpq, t, htF, (nsvBasicHit_iff_raw (M := M₀) htT).mp hHit⟩
    · rintro ⟨q, hqH, F₀, F₁, hpq, t, htF, hHit⟩
      have hqR := (mem_nsvProdP.mp (hH.toIsFilter.subset
        ((mem_genericSet hH.toIsFilter.subset).mp hqH))).1
      have hqS := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
        (mem_nsvProdRaw.mp hqR).1).2.1
      have hF0 := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hpq)).2).1
      have htT := ((mem_nsvFinSubsetsIn (M := M₀) nsvAllTriples_mem).mp hF0).2.1 htF
      exact ⟨q, hqH, _, hpq, _, _, rfl, rfl, F₀, F₁, rfl, t, htF,
        (nsvBasicHit_iff_raw (M := M₀) htT).mpr hHit⟩
  have hXofM : ∀ n ∈ ZFSet.omega, Xof n ∈ M₂.carrier := fun n hnW => by
    have hD1 := ((PureDelta0.mem 0 5).and hXRaw).toDefinable1 (M := M₂.carrier)
      [n, HSet, C₀, aleph1In M₀, ZFSet.omega, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans hW hnW
        · exact hHM₂
        · exact hC₀M₂
        · exact h1M₂
        · exact hW
        · exact hAM₂)
    have hSep : ZFSet.sep (fun m => m ∈ Xof n) ZFSet.omega = Xof n := by
      ext m; exact ⟨fun h => (ZFSet.mem_sep.mp h).2,
        fun h => ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
    rw [← hSep]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxX]
      by_cases hmW : ρ 0 ∈ ZFSet.omega
      · exact (and_iff_right hmW).trans (hXIff n hnW (ρ 0) hmW)
      · exact ⟨fun h => (hmW h.1).elim, fun h => (hmW (ZFSet.mem_sep.mp h).1).elim⟩) hW
  let XSeq := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega,
      ∃ S ∈ TransitiveModel.powersetIn M₂.carrier ZFSet.omega,
        pr = ZFSet.pair n S ∧ S = Xof n)
    (ZFSet.prod ZFSet.omega (TransitiveModel.powersetIn M₂.carrier ZFSet.omega))
  have hXSeqM : XSeq ∈ M₂.carrier := by
    let idxS : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 4 | _ => 9
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 4).and (hXRaw.reindex idxS))).and
         (PureDelta0.ball 3 ((hXRaw.reindex idxS).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M₂.carrier)
      [ZFSet.omega, TransitiveModel.powersetIn M₂.carrier ZFSet.omega, HSet, C₀, aleph1In M₀, A]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxS]
      refine exists_congr fun n => and_congr_right fun hnW => exists_congr fun S =>
        and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨h1, h2⟩; ext m; constructor
        · intro hmS; exact (hXIff n hnW m (h1 m hmS).1).mp (h1 m hmS).2
        · intro hmX
          have hmW := (ZFSet.mem_sep.mp hmX).1
          exact h2 m hmW ((hXIff n hnW m hmW).mpr hmX)
      · rintro rfl
        exact ⟨fun m hmX => ⟨(ZFSet.mem_sep.mp hmX).1,
            (hXIff n hnW m (ZFSet.mem_sep.mp hmX).1).mpr hmX⟩,
          fun m hmW h => (hXIff n hnW m hmW).mp h⟩) (TransitiveModel.prod_mem hW hPW)
  have hXSeqFunc : ZFSet.IsFunc ZFSet.omega (TransitiveModel.powersetIn M₂.carrier ZFSet.omega)
      XSeq := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    have hSPW : Xof n ∈ TransitiveModel.powersetIn M₂.carrier ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hXofM n hnW, ZFSet.sep_subset⟩
    refine ⟨Xof n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSPW⟩, n, hnW, _, hSPW,
      rfl, rfl⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  refine ⟨XSeq, hXSeqM, fun n hnW => ?_⟩
  have hSPW : Xof n ∈ TransitiveModel.powersetIn M₂.carrier ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hXofM n hnW, ZFSet.sep_subset⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hXSeqFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSPW⟩, n, hnW, _, hSPW, rfl, rfl⟩)

/-- Helper: for any `(F₀, F₁) ∈ nsvPosetP M₁ A C₀`, the set of conditions in `ℚ` placing
`(F₀, F₁)` on some coordinate `(C₀, n)` is dense in `ℚ` and belongs to `M₁`. -/
private theorem nsvProd_dense_sep {M₀ M₁ : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) (h1Eq : aleph1In M₁ = aleph1In M₀)
    {B c A : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁)
    (hA : ∀ α ∈ aleph1In M₀, apply A α = apply B α ∩ c)
    {C₀ F₀ F₁ : ZFSet.{u}} (hC₀ : C₀ ∈ clubsIn M₀)
    (hF : ZFSet.pair F₀ F₁ ∈ nsvPosetP M₁ A C₀) :
    let Q := nsvProdPoset M₀ M₁ hSub hBM hcM
    let D := ZFSet.sep (fun q => ∃ n ∈ ZFSet.omega, ∃ G₀ G₁,
      ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair G₀ G₁) ∈ q ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁) Q.P
    D ∈ M₁ ∧ Q.IsDense D := by
  intro Q D
  have hC₀M₀ : C₀ ∈ M₀ := (mem_clubsIn.mp hC₀).1
  have hTrEq : nsvTriplesIn M₁ C₀ = nsvTriplesIn M₀ C₀ := by
    ext t; simp only [mem_nsvTriplesIn, h1Eq]
  obtain ⟨_, F₀', hF0', F₁', hF1', hpEq, hDisj⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
  rw [hTrEq, nsvFinSubsetsIn_eq_of_subset hSub (nsvTriplesIn_mem hC₀M₀)] at hF0' hF1'
  obtain ⟨hF₀M₀, hF₀Sub, hF₀Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M₀)).mp hF0'
  obtain ⟨hF₁M₀, hF₁Sub, hF₁Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M₀)).mp hF1'
  have hDM₁ : D ∈ M₁ := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ p ∈ ρ 0, ∃ i v, p = ZFSet.pair i v ∧ i = ZFSet.pair (ρ 2) n ∧
          ∃ G₀ G₁, v = ZFSet.pair G₀ G₁ ∧ (∀ x ∈ ρ 3, x ∈ G₀) ∧ (∀ x ∈ ρ 4, x ∈ G₁)) :=
      PureDelta0.bex 1 (PureDelta0.bex 1 (PureDelta0.bex_pair 0
        ((PureDelta0.isPair 6 3 1).and (PureDelta0.bex_pair 0
          ((PureDelta0.ball 9 (PureDelta0.mem 0 2)).and
           (PureDelta0.ball 10 (PureDelta0.mem 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M₁) [ZFSet.omega, C₀, F₀, F₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact TransitiveModel.omega_mem
      · exact hSub hC₀M₀
      · exact hSub hF₀M₀
      · exact hSub hF₁M₀)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨p, hp, i, v, rfl, rfl, G₀, G₁, rfl, h0, h1⟩; exact ⟨G₀, G₁, hp, h0, h1⟩
      · rintro ⟨G₀, G₁, hp, h0, h1⟩; exact ⟨_, hp, _, _, rfl, rfl, G₀, G₁, rfl, h0, h1⟩) Q.P_mem
  refine ⟨hDM₁, fun q hq => ?_⟩
  obtain ⟨hqR, hqBad⟩ := mem_nsvProdP.mp hq
  obtain ⟨hqM₀, hqS, hqFn, hqFin⟩ := (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
    (mem_nsvProdRaw.mp hqR).1
  have hExistsN : ∃ n ∈ ZFSet.omega, ZFSet.pair C₀ n ∉ dom q := by
    obtain ⟨k, e, _, heBij⟩ := hqFin
    have hBound : ∀ m : ℕ, m ≤ k → ∃ N : ℕ, ∀ j ∈ zfNat.{u} m, ∀ n ∈ ZFSet.omega,
        ZFSet.pair j (ZFSet.pair C₀ n) ∈ e → n ∈ zfNat.{u} N := by
      intro m hm; induction m with
      | zero => exact ⟨0, fun _ hj => (ZFSet.notMem_empty _ hj).elim⟩
      | succ m ih =>
        obtain ⟨N, hN⟩ := ih (by omega)
        obtain ⟨x, hmx, _⟩ := heBij.1.1.2 (zfNat m) (zfNat_mem_iff.mpr (by omega))
        by_cases hC : ∃ n₀ ∈ ZFSet.omega, x = ZFSet.pair C₀ n₀
        · obtain ⟨n₀, hn₀W, rfl⟩ := hC
          obtain ⟨d, rfl⟩ := mem_omega_iff.mp hn₀W
          refine ⟨max N (d + 1), fun j hj n hnW hje => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
          · have heq := (ZFSet.pair_inj.mp
              ((isFunction_of_isFunc heBij.1.1).2 (zfNat m) _ _ hje hmx)).2
            exact heq ▸ zfNat_mem_iff.mpr (by omega)
          · obtain ⟨r, rfl⟩ := mem_omega_iff.mp hnW
            exact zfNat_mem_iff.mpr
              (lt_of_lt_of_le (zfNat_mem_iff.mp (hN j hjOld _ hnW hje)) (le_max_left _ _))
        · refine ⟨N, fun j hj n hnW hje => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
          · exact (hC ⟨n, hnW, (isFunction_of_isFunc heBij.1.1).2 (zfNat m) _ _ hmx hje⟩).elim
          · exact hN j hjOld n hnW hje
    obtain ⟨N, hN⟩ := hBound k le_rfl
    refine ⟨zfNat N, zfNat_mem_omega N, fun hMem => ?_⟩
    obtain ⟨j, hj, hje⟩ := heBij.2.2 (ZFSet.pair C₀ (zfNat N)) hMem
    exact ZFSet.mem_irrefl (zfNat N) (hN j hj (zfNat N) (zfNat_mem_omega N) hje)
  obtain ⟨n, hnW, hnNotDom⟩ := hExistsN
  let i := ZFSet.pair C₀ n
  change i ∉ dom q at hnNotDom
  let q' := insert (ZFSet.pair i (ZFSet.pair F₀ F₁)) q
  have hiIdx : i ∈ nsvProdIdx M₀ := ZFSet.pair_mem_prod.mpr ⟨hC₀, hnW⟩
  have hiM₀ : i ∈ M₀ := TransitiveModel.trans nsvProdIdx_mem hiIdx
  have hF₀All : F₀ ∈ nsvFinSubsetsIn M₀ (nsvAllTriples M₀) :=
    (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨hF₀M₀, fun t ht =>
      let ⟨ξ, hξ, α, hα, k, hk, htEq, _⟩ := mem_nsvTriplesIn.mp (hF₀Sub ht)
      htEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩, hF₀Fin⟩
  have hF₁All : F₁ ∈ nsvFinSubsetsIn M₀ (nsvAllTriples M₀) :=
    (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨hF₁M₀, fun t ht =>
      let ⟨ξ, hξ, α, hα, k, hk, htEq, _⟩ := mem_nsvTriplesIn.mp (hF₁Sub ht)
      htEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩, hF₁Fin⟩
  have hq'M₀ : q' ∈ M₀ := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hiM₀ (TransitiveModel.pair_mem hF₀M₀ hF₁M₀)) hqM₀
  have hDomQ' : dom q' = insert i (dom q) := ZFSet.ext fun x => by
    simp only [q', mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨v, hEq | hq⟩
      · exact Or.inl (ZFSet.pair_inj.mp hEq).1
      · exact Or.inr ⟨v, hq⟩
    · rintro (rfl | ⟨v, hq⟩)
      · exact ⟨ZFSet.pair F₀ F₁, Or.inl rfl⟩
      · exact ⟨v, Or.inr hq⟩
  have hq'Fn : IsFunction q' := ⟨fun p hp => (ZFSet.mem_insert_iff.mp hp).elim
      (fun hEq => ⟨i, _, hEq⟩) (hqFn.1 p), fun x v₁ v₂ h1 h2 => by
    rcases ZFSet.mem_insert_iff.mp h1 with h1Eq | h1q <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2Eq | h2q
    · exact (ZFSet.pair_inj.mp h1Eq).2.trans (ZFSet.pair_inj.mp h2Eq).2.symm
    · exact (hnNotDom ((ZFSet.pair_inj.mp h1Eq).1 ▸ mem_dom.mpr ⟨v₂, h2q⟩)).elim
    · exact (hnNotDom ((ZFSet.pair_inj.mp h2Eq).1 ▸ mem_dom.mpr ⟨v₁, h1q⟩)).elim
    · exact hqFn.2 x v₁ v₂ h1q h2q⟩
  have hq'R : q' ∈ nsvProdRaw M₀ := mem_nsvProdRaw.mpr
    ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr ⟨hq'M₀,
      fun p hp => (ZFSet.mem_insert_iff.mp hp).elim
        (fun hEq => hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hiIdx, ZFSet.pair_mem_prod.mpr ⟨hF₀All, hF₁All⟩⟩)
        (fun hpq => hqS hpq), hq'Fn, hDomQ' ▸ isFiniteIn_insert hiM₀ (dom_mem hqM₀) hqFin⟩,
      fun j _ C' n' hjEq G₀ G₁ hp => (ZFSet.mem_insert_iff.mp hp).elim
        (fun hEq => by
          subst hjEq
          obtain ⟨hI, hV⟩ := ZFSet.pair_inj.mp hEq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hI
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hV
          exact ⟨hF₀Sub, hF₁Sub⟩)
        (fun hpq => (mem_nsvProdRaw.mp hqR).2 j (mem_dom.mpr ⟨_, hpq⟩) C' n' hjEq G₀ G₁ hpq)⟩
  have hq'P : q' ∈ Q.P := mem_nsvProdP.mpr ⟨hq'R, fun m hm => by
    obtain ⟨hmW, j, G₀, G₁, hp, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩ := ZFSet.mem_sep.mp hm
    rcases ZFSet.mem_insert_iff.mp hp with hEq | hpq
    · obtain ⟨_, hV⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hV
      intro hmc
      obtain ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩ := hHit0
      obtain ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩ := hHit1
      obtain ⟨ξ₀', hξ₀, α₀', hα₀, k₀', _, h0', _⟩ := mem_nsvTriplesIn.mp (hF₀Sub ht₀)
      obtain ⟨ξ₁', hξ₁, α₁', hα₁, k₁', _, h1', _⟩ := mem_nsvTriplesIn.mp (hF₁Sub ht₁)
      obtain ⟨h0p, rfl⟩ := ZFSet.pair_inj.mp (ht0Eq.symm.trans h0')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0p
      obtain ⟨h1p, rfl⟩ := ZFSet.pair_inj.mp (ht1Eq.symm.trans h1')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1p
      obtain ⟨h0a, h0x, h0k⟩ := nsvBasicSet_mem_iff.mp hm0
      obtain ⟨h1a, h1x, h1k⟩ := nsvBasicSet_mem_iff.mp hm1
      exact hDisj t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht0Eq ξ₁ α₁ k₁ ht1Eq m
        (nsvBasicSet_mem_iff.mpr ⟨hA α₀ hα₀ ▸ ZFSet.mem_inter.mpr ⟨h0a, hmc⟩,
          fun h => h0x (ZFSet.mem_inter.mp (hA ξ₀ hξ₀ ▸ h)).1, h0k⟩)
        (nsvBasicSet_mem_iff.mpr ⟨hA α₁ hα₁ ▸ ZFSet.mem_inter.mpr ⟨h1a, hmc⟩,
          fun h => h1x (ZFSet.mem_inter.mp (hA ξ₁ hξ₁ ▸ h)).1, h1k⟩)
    · exact hqBad m (ZFSet.mem_sep.mpr ⟨hmW, j, G₀, G₁, hpq, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩)⟩
  exact ⟨q', ZFSet.mem_sep.mpr ⟨hq'P, n, hnW, F₀, F₁, ZFSet.mem_insert _ _,
      fun _ h => h, fun _ h => h⟩,
    mem_nsvProdLe.mpr ⟨hq'P, hq, fun j G₀ G₁ hpq =>
      ⟨G₀, G₁, ZFSet.mem_insert_of_mem _ hpq, fun _ h => h, fun _ h => h⟩⟩⟩

/-- In the generic extension `M₂ = M₁[H]` by `ℚ = nsvProdPoset`, for every ground-model club
`C₀ ∈ clubsIn M₀`, there exists a separating `ω`-sequence `XSeq ∈ M₂` witnessing that every
condition `(F₀, F₁) ∈ nsvPosetP M₁ A C₀` is separated by some `XSeq(n)`. -/
theorem nsvProdPoset_generic_separates {M₀ : Set ZFSet.{u}} [TransitiveModel M₀]
    (M₁ : CTM.{u}) (hSub : M₀ ⊆ M₁.carrier) (h1Eq : aleph1In M₁.carrier = aleph1In M₀)
    {B c A : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁.carrier) (hcSub : c ⊆ ZFSet.omega)
    (hAM : A ∈ M₁.carrier) (hA : ∀ α ∈ aleph1In M₀, apply A α = apply B α ∩ c)
    {H : Set ZFSet.{u}} (hH : IsGeneric (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) H)
    {C₀ : ZFSet.{u}} (hC₀ : C₀ ∈ clubsIn M₀) :
    ∃ XSeq ∈ (M₁.extend (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) hH).carrier,
      ∀ F₀ F₁, ZFSet.pair F₀ F₁ ∈ nsvPosetP M₁.carrier A C₀ →
        ∃ n ∈ ZFSet.omega,
          (∀ t ∈ F₀, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
            ∀ m ∈ nsvBasicSet A ξ α k, m ∈ apply XSeq n) ∧
          (∀ t ∈ F₁, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
            ∀ m ∈ nsvBasicSet A ξ α k, m ∉ apply XSeq n) := by
  let Q := nsvProdPoset M₀ M₁.carrier hSub hBM hcM
  have hC₀M₀ : C₀ ∈ M₀ := (mem_clubsIn.mp hC₀).1
  obtain ⟨XSeq, hXSeqM, hXSeqApp⟩ := nsvProd_xSeq_exists M₁ hSub hBM hcM hAM hH hC₀
  have hHitIff : ∀ t ∈ nsvAllTriples M₀, ∀ m,
      NSVBasicHit A t m ↔ m ∈ c ∧ NSVBasicHit B t m := by
    intro t ht m
    obtain ⟨u, hu, k, hk, htEq⟩ := ZFSet.mem_prod.mp ht
    obtain ⟨ξ, hξ, α, hα, rfl⟩ := ZFSet.mem_prod.mp hu
    simp only [NSVBasicHit, nsvBasicSet_mem_iff]
    constructor
    · rintro ⟨ξ', α', k', hEq, hmα, hmξ, hmk⟩
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      rw [hA α hα, ZFSet.mem_inter] at hmα
      rw [hA ξ hξ, ZFSet.mem_inter] at hmξ
      exact ⟨hmα.2, ξ, α, k, htEq, hmα.1, fun h => hmξ ⟨h, hmα.2⟩, hmk⟩
    · rintro ⟨hmc, ξ', α', k', hEq, hmα, hmξ, hmk⟩
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      refine ⟨ξ, α, k, htEq, ?_, ?_, hmk⟩
      · rw [hA α hα, ZFSet.mem_inter]; exact ⟨hmα, hmc⟩
      · rw [hA ξ hξ, ZFSet.mem_inter]; exact fun h => hmξ h.1
  refine ⟨XSeq, hXSeqM, fun F₀ F₁ hF => ?_⟩
  have hTrEq : nsvTriplesIn M₁.carrier C₀ = nsvTriplesIn M₀ C₀ := by
    ext t; simp only [mem_nsvTriplesIn, h1Eq]
  obtain ⟨_, F₀', hF0', F₁', hF1', hpEq, _⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
  rw [hTrEq, nsvFinSubsetsIn_eq_of_subset hSub (nsvTriplesIn_mem hC₀M₀)] at hF0' hF1'
  have hF₀Sub := ((mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M₀)).mp hF0').2.1
  have hF₁Sub := ((mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M₀)).mp hF1').2.1
  obtain ⟨hDM₁, hDDense⟩ := nsvProd_dense_sep hSub h1Eq hBM hcM hA hC₀ hF
  obtain ⟨q, hqH, hqD⟩ := hH.meets_dense _ hDM₁ hDDense
  obtain ⟨_, n, hnW, G₀, G₁, hqG, hF0G, hF1G⟩ := ZFSet.mem_sep.mp hqD
  refine ⟨n, hnW, fun t htF₀ ξ α k htEq m hm => ?_, fun t₁ htF₁ ξ₁ α₁ k₁ ht1Eq m hm1 hMem => ?_⟩
  · rw [hXSeqApp n hnW]
    obtain ⟨ξ', _, α', hα', k', _, htEq', _⟩ := mem_nsvTriplesIn.mp (hF₀Sub htF₀)
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    have hmc : m ∈ c := (ZFSet.mem_inter.mp (hA α hα' ▸ (nsvBasicSet_mem_iff.mp hm).1)).2
    exact ZFSet.mem_sep.mpr ⟨hcSub hmc, q, (mem_genericSet hH.toIsFilter.subset).mpr hqH,
      G₀, G₁, hqG, t, hF0G htF₀, ξ, α, k, htEq, hm⟩
  · rw [hXSeqApp n hnW] at hMem
    obtain ⟨hmW, q', hq'HSet, G₀', G₁', hq'G, t₀, ht₀G', hHitA0⟩ := ZFSet.mem_sep.mp hMem
    have hq'H : q' ∈ H := (mem_genericSet hH.toIsFilter.subset).mp hq'HSet
    obtain ⟨r, hrH, hrq, hrq'⟩ := hH.toIsFilter.directed hqH hq'H
    obtain ⟨hrP, _, hExt1⟩ := mem_nsvProdLe.mp hrq
    obtain ⟨_, _, hExt2⟩ := mem_nsvProdLe.mp hrq'
    have hrFn := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (mem_nsvProdP.mp hrP).1).1).2.2.1
    obtain ⟨H₀, H₁, hpr1, _, hG1H⟩ := hExt1 (ZFSet.pair C₀ n) G₀ G₁ hqG
    obtain ⟨H₀', H₁', hpr2, hG0'H, _⟩ := hExt2 (ZFSet.pair C₀ n) G₀' G₁' hq'G
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrFn.2 (ZFSet.pair C₀ n) _ _ hpr1 hpr2)
    have hq'S := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (mem_nsvProdP.mp (hH.toIsFilter.subset hq'H)).1).1).2.1
    have ht₀T : t₀ ∈ nsvAllTriples M₀ := ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq'S hq'G)).2).1).2.1 ht₀G'
    have ht₁T : t₁ ∈ nsvAllTriples M₀ := by
      obtain ⟨ξ', hξ', α', hα', k', hk', htEq', _⟩ := mem_nsvTriplesIn.mp (hF₁Sub htF₁)
      exact htEq' ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ', hα'⟩, hk'⟩
    obtain ⟨hmc, hHitB0⟩ := (hHitIff t₀ ht₀T m).mp hHitA0
    obtain ⟨_, hHitB1⟩ := (hHitIff t₁ ht₁T m).mp ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩
    exact (mem_nsvProdP.mp hrP).2 m (ZFSet.mem_sep.mpr
      ⟨hmW, ZFSet.pair C₀ n, H₀, H₁, hpr1, t₀, hG0'H ht₀G', t₁, hG1H (hF1G htF₁),
        hHitB0, hHitB1⟩) hmc

end NSVProductPoset

section NSVGroundCombinatorics

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Any nonempty finite subset `R ⊆ nsvProdIdx M` has a club `C* ∈ M` contained in the club
coordinate `C` of every `(C, k) ∈ R`. -/
private theorem isClubIn_finInter {R : ZFSet.{u}}
    (hRSub : R ⊆ nsvProdIdx M) (hRFin : IsFiniteIn M R) (hRne : ∃ i, i ∈ R) :
    ∃ CStar ∈ M, IsClubIn M CStar ∧ ∀ C k, ZFSet.pair C k ∈ R → CStar ⊆ C := by
  obtain ⟨m, e, _, heBij⟩ := hRFin
  have hInd : ∀ r : ℕ, r < m →
      ∃ CStar ∈ M, IsClubIn M CStar ∧
        ∀ j : ℕ, j ≤ r → ∀ C k, ZFSet.pair (zfNat j) (ZFSet.pair C k) ∈ e → CStar ⊆ C := by
    intro r hr; induction r with
    | zero =>
      obtain ⟨i₀, h0i, _⟩ := heBij.1.1.2 (zfNat 0) (zfNat_mem_iff.mpr (by omega))
      obtain ⟨C₀, hC₀, k₀, _, rfl⟩ := ZFSet.mem_prod.mp (hRSub (ZFSet.pair_mem_prod.mp
        (heBij.1.1.1 h0i)).2)
      obtain ⟨hC₀M, hC₀Club⟩ := mem_clubsIn.mp hC₀
      refine ⟨C₀, hC₀M, hC₀Club, fun j hj C k hje => ?_⟩
      have hj0 : j = 0 := by omega
      subst hj0
      have := (ZFSet.pair_inj.mp ((isFunction_of_isFunc heBij.1.1).2 (zfNat 0) _ _ hje h0i)).1
      exact this ▸ fun _ h => h
    | succ r ih =>
      obtain ⟨C₁, hC₁M, hC₁Club, hC₁Sub⟩ := ih (by omega)
      obtain ⟨ir, hri, _⟩ := heBij.1.1.2 (zfNat (r + 1)) (zfNat_mem_iff.mpr (by omega))
      obtain ⟨Cr, hCr, kr, _, rfl⟩ := ZFSet.mem_prod.mp (hRSub (ZFSet.pair_mem_prod.mp
        (heBij.1.1.1 hri)).2)
      obtain ⟨hCrM, hCrClub⟩ := mem_clubsIn.mp hCr
      refine ⟨C₁ ∩ Cr, TransitiveModel.inter_mem hC₁M hCrM,
        isClubIn_inter hC₁M hCrM hC₁Club hCrClub, fun j hj C k hje => ?_⟩
      rcases Nat.lt_or_eq_of_le hj with hlt | rfl
      · exact fun x hx => hC₁Sub j (Nat.lt_succ_iff.mp hlt) C k hje (ZFSet.mem_inter.mp hx).1
      · have hEq := (ZFSet.pair_inj.mp
          ((isFunction_of_isFunc heBij.1.1).2 (zfNat (r + 1)) _ _ hje hri)).1
        exact fun x hx => hEq ▸ (ZFSet.mem_inter.mp hx).2
  have hmPos : 0 < m := by
    obtain ⟨i, hiR⟩ := hRne
    obtain ⟨j, hj, _⟩ := heBij.2.2 i hiR
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hj)
    have := zfNat_mem_iff.mp hj; omega
  obtain ⟨CStar, hCM, hCClub, hCSub⟩ := hInd (m - 1) (by omega)
  refine ⟨CStar, hCM, hCClub, fun C k hCkR => ?_⟩
  obtain ⟨j, hj, hje⟩ := heBij.2.2 (ZFSet.pair C k) hCkR
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hj)
  exact hCSub d (by have := zfNat_mem_iff.mp hj; omega) C k hje

/-- Every condition `pStar` in `Add(ω, 1)` has its domain bounded by some `mStar ∈ ω`. -/
private theorem exists_omega_bound_of_cohenCond {pStar : ZFSet.{u}}
    (hp : pStar ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P) :
    ∃ mStar ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ZFSet.pair ∅ n ∈ dom pStar → n ∈ mStar := by
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  obtain ⟨_, _, _, k, e, _, heBij⟩ := (mem_finPartialFunsIn
    (TransitiveModel.prod_mem h1M TransitiveModel.omega_mem) h2M).mp hp
  have hBound : ∀ r : ℕ, r ≤ k → ∃ N : ℕ, ∀ j ∈ zfNat.{u} r, ∀ n ∈ ZFSet.omega,
      ZFSet.pair j (ZFSet.pair ∅ n) ∈ e → n ∈ zfNat.{u} N := by
    intro r hr; induction r with
    | zero => exact ⟨0, fun _ hj => (ZFSet.notMem_empty _ hj).elim⟩
    | succ r ih =>
      obtain ⟨N, hN⟩ := ih (by omega)
      obtain ⟨x, hrx, _⟩ := heBij.1.1.2 (zfNat r) (zfNat_mem_iff.mpr (by omega))
      by_cases hC : ∃ n₀ ∈ ZFSet.omega, x = ZFSet.pair ∅ n₀
      · obtain ⟨n₀, hn₀W, rfl⟩ := hC
        obtain ⟨d, rfl⟩ := mem_omega_iff.mp hn₀W
        refine ⟨max N (d + 1), fun j hj n hnW hje => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
        · have heq := (ZFSet.pair_inj.mp
            ((isFunction_of_isFunc heBij.1.1).2 (zfNat r) _ _ hje hrx)).2
          exact heq ▸ zfNat_mem_iff.mpr (by omega)
        · obtain ⟨s, rfl⟩ := mem_omega_iff.mp hnW
          exact zfNat_mem_iff.mpr
            (lt_of_lt_of_le (zfNat_mem_iff.mp (hN j hjOld _ hnW hje)) (le_max_left _ _))
      · refine ⟨N, fun j hj n hnW hje => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
        · exact (hC ⟨n, hnW, (isFunction_of_isFunc heBij.1.1).2 (zfNat r) _ _ hrx hje⟩).elim
        · exact hN j hjOld n hnW hje
  obtain ⟨N, hN⟩ := hBound k le_rfl
  refine ⟨zfNat N, zfNat_mem_omega N, fun n hnW hDom => ?_⟩
  obtain ⟨j, hj, hje⟩ := heBij.2.2 (ZFSet.pair ∅ n) hDom
  exact hN j hj n hnW hje

/-- Given an uncountable `U ⊆ ω₁^M` in `M`, a Δ-system `eMap : U → Fin(ω₁^M)` with root `Δ`,
and any ordinal `ν ∈ ω₁^M`, the subset `{ γ ∈ U | ∀ η ∈ E(γ) \ Δ, ν ∈ η }` is in `M` and
uncountable in `M`. -/
private theorem exists_uncountable_above_petal {U eMap Δ ν : ZFSet.{u}}
    (hUM : U ∈ M) (heM : eMap ∈ M) (hΔM : Δ ∈ M) (hν1 : ν ∈ aleph1In M)
    (hUUnc : ¬ IsCountableIn M U)
    (heFunc : ZFSet.IsFunc U (nsvFinSubsetsIn M (aleph1In M)) eMap)
    (hDelta : ∀ γ₁ ∈ U, ∀ γ₂ ∈ U, γ₁ ≠ γ₂ → apply eMap γ₁ ∩ apply eMap γ₂ = Δ) :
    let U' := ZFSet.sep (fun γ => ∀ η ∈ apply eMap γ, η ∉ Δ → ν ∈ η) U
    U' ∈ M ∧ ¬ IsCountableIn M U' := by
  intro U'
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  have hνM : ν ∈ M := TransitiveModel.trans h1M hν1
  have hU'M : U' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ E ∈ ran (ρ 1), ZFSet.pair (ρ 0) E ∈ ρ 1 → ∀ η ∈ E, η ∉ ρ 2 → ρ 3 ∈ η) :=
      PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
        (PureDelta0.ball 0 ((PureDelta0.mem 0 4).not.imp (PureDelta0.mem 5 0))))
    have hD1 := hRaw.toDefinable1 (M := M) [eMap, Δ, ν] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · intro h η hη hηΔ
        by_cases hU : ρ 0 ∈ U
        · have hp := pair_apply_mem (isFunction_of_isFunc heFunc)
            ((dom_eq_of_isFunc heFunc).symm ▸ hU)
          exact h _ (mem_ran.mpr ⟨ρ 0, hp⟩) hp η hη hηΔ
        · -- `apply eMap (ρ 0) = ∅` when `ρ 0 ∉ U`!
          have hEmpty : apply eMap (ρ 0) = ∅ := by
            ext z; simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
            rintro ⟨E, ⟨_, hp⟩, _⟩; exact hU (ZFSet.pair_mem_prod.mp (heFunc.1 hp)).1
          exact (ZFSet.notMem_empty _ (hEmpty ▸ hη)).elim
      · intro h E _ hp η hη hηΔ
        exact h η ((apply_eq_of_mem (isFunction_of_isFunc heFunc) hp).symm ▸ hη) hηΔ) hUM
  refine ⟨hU'M, fun hU'Cnt => hUUnc ?_⟩
  let Bad := U \ U'
  have hBadM : Bad ∈ M := TransitiveModel.sdiff_mem hUM hU'M
  let Bnd := insert ν ν
  have hBndM : Bnd ∈ M := TransitiveModel.insert_mem hνM hνM
  have hBndCnt : IsCountableIn M Bnd :=
    isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 ν hν1)
  -- Map each `γ ∈ Bad` to the least `η ∈ (apply eMap γ \ Δ) ∩ Bnd`.
  let g := ZFSet.sep (fun pr => ∃ γ ∈ Bad, ∃ η ∈ Bnd, pr = ZFSet.pair γ η ∧
      η ∈ apply eMap γ ∧ η ∉ Δ ∧ ∀ η' ∈ η, η' ∈ apply eMap γ → η' ∈ Δ) (ZFSet.prod Bad Bnd)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ η ∈ ρ 2, ρ 0 = ZFSet.pair γ η ∧
          ∃ E ∈ ran (ρ 3), ZFSet.pair γ E ∈ ρ 3 ∧ η ∈ E ∧ η ∉ ρ 4 ∧
            ∀ η' ∈ η, η' ∈ E → η' ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.mem 1 0).and ((PureDelta0.mem 1 7).not.and
            (PureDelta0.ball 1 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 8)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Bad, Bnd, eMap, Δ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun hγB => exists_congr fun η =>
        and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨E, _, hp, h1, h2, h3⟩
        have hEq := apply_eq_of_mem (isFunction_of_isFunc heFunc) hp
        exact ⟨hEq ▸ h1, h2, fun η' h' hE => h3 η' h' (hEq ▸ hE)⟩
      · rintro ⟨h1, h2, h3⟩
        have hγU : γ ∈ U := (ZFSet.mem_sdiff.mp hγB).1
        have hp := pair_apply_mem (isFunction_of_isFunc heFunc)
          ((dom_eq_of_isFunc heFunc).symm ▸ hγU)
        exact ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp, h1, h2, h3⟩) (TransitiveModel.prod_mem hBadM hBndM)
  have hgInj : HasInjectionIn M Bad Bnd := by
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun γ hγB => ?_⟩, fun γ₁ _ γ₂ _ η _ h1 h2 => ?_⟩
    · obtain ⟨hγU, hγNot⟩ := ZFSet.mem_sdiff.mp hγB
      have hEx : ∃ η ∈ apply eMap γ, η ∉ Δ ∧ η ∈ Bnd := by
        by_contra hNo; push Not at hNo
        refine hγNot (ZFSet.mem_sep.mpr ⟨hγU, fun η hη hηΔ => ?_⟩)
        have hη1 : η ∈ aleph1In M := ((mem_nsvFinSubsetsIn h1M).mp
          (apply_mem_codomain heFunc hγU)).2.1 hη
        rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hν1) (h1Ord.mem hη1) with hlt | rfl | hgt
        · exact hlt
        · exact (hNo ν hη hηΔ (ZFSet.mem_insert _ _)).elim
        · exact (hNo η hη hηΔ (ZFSet.mem_insert_of_mem _ hgt)).elim
      let S : Set Ordinal.{u} := { o | ∃ η ∈ Bnd, o = η.rank ∧ η ∈ apply eMap γ ∧ η ∉ Δ }
      have hSne : S.Nonempty := let ⟨η, hηE, hηΔ, hηB⟩ := hEx; ⟨η.rank, η, hηB, rfl, hηE, hηΔ⟩
      obtain ⟨η₀, hη₀B, hη₀r, hη₀E, hη₀Δ⟩ := WellFounded.min_mem
        (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hη₀Ord : ZFSet.IsOrdinal η₀ := h1Ord.mem
        (((mem_nsvFinSubsetsIn h1M).mp (apply_mem_codomain heFunc hγU)).2.1 hη₀E)
      have hMin : ∀ η' ∈ η₀, η' ∈ apply eMap γ → η' ∈ Δ := fun η' hη' hη'E => by
        by_contra hη'Δ
        have hη'B : η' ∈ Bnd :=
          (h1Ord.mem (isLimitOrdinal_aleph1In.2.2 ν hν1)).isTransitive _ hη₀B hη'
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η', hη'B, rfl, hη'E, hη'Δ⟩ (hη₀r ▸ ZFSet.rank_lt_of_mem hη')
      refine ⟨η₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγB, hη₀B⟩, γ, hγB, η₀, hη₀B, rfl,
        hη₀E, hη₀Δ, hMin⟩, fun η₁ hη₁ => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1E, h1Δ, h1Min⟩ := ZFSet.mem_sep.mp hη₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hη₁Ord : ZFSet.IsOrdinal η₁ := h1Ord.mem
        (((mem_nsvFinSubsetsIn h1M).mp (apply_mem_codomain heFunc hγU)).2.1 h1E)
      rcases ZFSet.IsOrdinal.mem_trichotomous hη₁Ord hη₀Ord with hlt | heq | hgt
      · exact (h1Δ (hMin η₁ hlt h1E)).elim
      · exact heq
      · exact (hη₀Δ (h1Min η₀ hgt hη₀E)).elim
    · obtain ⟨_, _, h1B, _, _, hp1, h1E, h1Δ, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, h2B, _, _, hp2, h2E, _, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      by_contra hne
      have hInΔ : η ∈ Δ := hDelta γ₁ (ZFSet.mem_sdiff.mp h1B).1 γ₂ (ZFSet.mem_sdiff.mp h2B).1 hne ▸
        ZFSet.mem_inter.mpr ⟨h1E, h2E⟩
      exact h1Δ hInΔ
  have hBadCnt : IsCountableIn M Bad :=
    isCountableIn_of_hasInjectionIn hBadM hBndM hgInj hBndCnt
  have hUEq : U = U' ∪ Bad := ZFSet.ext fun x => by
    simp only [Bad, ZFSet.mem_union, ZFSet.mem_sdiff]
    exact ⟨fun h => by by_cases hx : x ∈ U' <;> tauto,
      fun h => h.elim (fun hx => (ZFSet.mem_sep.mp hx).1) And.left⟩
  exact hUEq ▸ isCountableIn_union hU'M hBadM hU'Cnt hBadCnt

/-- Any uncountable set `U ∈ M` contains an element distinct from any given `γ₁ ∈ M`. -/
private theorem exists_mem_ne_of_uncountable {U γ₁ : ZFSet.{u}} (hUM : U ∈ M)
    (hUUnc : ¬ IsCountableIn M U) : ∃ γ₂ ∈ U, γ₂ ≠ γ₁ := by
  by_contra hNo; push Not at hNo
  refine hUUnc ?_
  by_cases hEx : ∃ x, x ∈ U
  · obtain ⟨x, hx⟩ := hEx
    have hxEq : x = γ₁ := hNo x hx
    have hUSing : U = {γ₁} := ZFSet.ext fun y =>
      ⟨fun hy => ZFSet.mem_singleton.mpr (hNo y hy),
       fun hy => (ZFSet.mem_singleton.mp hy).symm ▸ hxEq ▸ hx⟩
    have hγ₁M : γ₁ ∈ M := hxEq ▸ TransitiveModel.trans hUM hx
    rw [hUSing]
    exact isCountableIn_of_isFiniteIn (hUSing ▸ hUM)
      (isFiniteIn_insert hγ₁M (TransitiveModel.empty_mem M) isFiniteIn_empty)
  · have hE : U = ∅ := ZFSet.ext fun x =>
      ⟨fun hx => (hEx ⟨x, hx⟩).elim, fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    rw [hE]; exact isCountableIn_of_isFiniteIn (TransitiveModel.empty_mem M) isFiniteIn_empty

/-- Given `qMap : W → nsvProdRaw M` in `M`, build the domain map `domMap : W → Fin(nsvProdIdx M)`
in `M` with `apply domMap γ = dom (apply qMap γ)`. -/
private theorem exists_dom_map {W qMap : ZFSet.{u}} (hWM : W ∈ M) (hqM : qMap ∈ M)
    (hqFunc : ZFSet.IsFunc W (nsvProdRaw M) qMap) :
    ∃ domMap ∈ M, ZFSet.IsFunc W (nsvFinSubsetsIn M (nsvProdIdx M)) domMap ∧
      ∀ γ ∈ W, apply domMap γ = dom (apply qMap γ) := by
  have hIdxM : nsvProdIdx M ∈ M := nsvProdIdx_mem
  have hFinIdxM : nsvFinSubsetsIn M (nsvProdIdx M) ∈ M := nsvFinSubsetsIn_mem hIdxM
  let domMap := ZFSet.sep (fun pr => ∃ γ ∈ W, ∃ D ∈ nsvFinSubsetsIn M (nsvProdIdx M),
      pr = ZFSet.pair γ D ∧ D = dom (apply qMap γ))
    (ZFSet.prod W (nsvFinSubsetsIn M (nsvProdIdx M)))
  have hDomMapM : domMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair γ D ∧
          ∃ q ∈ ran (ρ 3), ZFSet.pair γ q ∈ ρ 3 ∧
            (∀ i ∈ D, ∃ p ∈ q, ∃ i' v, p = ZFSet.pair i' v ∧ i' = i) ∧
            (∀ p ∈ q, ∃ i' v, p = ZFSet.pair i' v ∧ i' ∈ D)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3)))).and
           (PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 1 4))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [W, nsvFinSubsetsIn M (nsvProdIdx M), qMap]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun hγW => exists_congr fun D =>
        and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨q, _, hγq, h1, h2⟩
        have hqEq := apply_eq_of_mem (isFunction_of_isFunc hqFunc) hγq
        rw [hqEq]; ext i; rw [mem_dom]; constructor
        · intro hiD
          obtain ⟨p, hp, i', v, rfl, rfl⟩ := h1 i hiD; exact ⟨v, hp⟩
        · rintro ⟨v, hv⟩
          obtain ⟨i', v', hEq, hi'D⟩ := h2 _ hv
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hi'D
      · rintro rfl
        have hp := pair_apply_mem (isFunction_of_isFunc hqFunc)
          ((dom_eq_of_isFunc hqFunc).symm ▸ hγW)
        have hqFn := ((mem_finPartialFunsIn hIdxM nsvAllConds_mem).mp
          (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγW)).1).2.2.1
        refine ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp, fun i hi => ?_, fun p hp' => ?_⟩
        · obtain ⟨v, hv⟩ := mem_dom.mp hi; exact ⟨_, hv, i, v, rfl, rfl⟩
        · obtain ⟨i, v, rfl⟩ := hqFn.1 p hp'; exact ⟨i, v, rfl, mem_dom.mpr ⟨v, hp'⟩⟩)
      (TransitiveModel.prod_mem hWM hFinIdxM)
  have hDomFin : ∀ γ ∈ W, dom (apply qMap γ) ∈ nsvFinSubsetsIn M (nsvProdIdx M) := fun γ hγW => by
    obtain ⟨hqM', hqS, _, hqFin⟩ := (mem_finPartialFunsIn hIdxM nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγW)).1
    exact (mem_nsvFinSubsetsIn hIdxM).mpr ⟨dom_mem hqM', fun i hi =>
      let ⟨v, hv⟩ := mem_dom.mp hi; (ZFSet.pair_mem_prod.mp (hqS hv)).1, hqFin⟩
  have hFunc : ZFSet.IsFunc W (nsvFinSubsetsIn M (nsvProdIdx M)) domMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγW => ⟨dom (apply qMap γ), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hDomFin γ hγW⟩, γ, hγW, _, hDomFin γ hγW, rfl, rfl⟩,
      fun D' hD' => ?_⟩⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  refine ⟨domMap, hDomMapM, hFunc, fun γ hγW => apply_eq_of_mem (isFunction_of_isFunc hFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hDomFin γ hγW⟩, γ, hγW, _,
      hDomFin γ hγW, rfl, rfl⟩)⟩

/-- Ordinal support of a finite set of triples `F ⊆ nsvAllTriples M` is in `M` and finite. -/
private theorem ordSupportOfFinTriples_isFiniteIn {F : ZFSet.{u}}
    (hF : F ∈ nsvFinSubsetsIn M (nsvAllTriples M)) :
    let E := ZFSet.sep (fun η => ∃ t ∈ F, ∃ ξ α k,
      t = ZFSet.pair (ZFSet.pair ξ α) k ∧ (η = ξ ∨ η = α)) (aleph1In M)
    E ∈ M ∧ IsFiniteIn M E := by
  intro E
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨hFM, hFSub, k, e, _, heBij⟩ := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF
  have hInd : ∀ m : ℕ, m ≤ k →
      ∃ Em ∈ M, IsFiniteIn M Em ∧ ∀ η, η ∈ Em ↔
        η ∈ aleph1In M ∧ ∃ j : ℕ, j < m ∧ ∃ t, ZFSet.pair (zfNat j) t ∈ e ∧
          ∃ ξ α k', t = ZFSet.pair (ZFSet.pair ξ α) k' ∧ (η = ξ ∨ η = α) := by
    intro m hm; induction m with
    | zero =>
      exact ⟨∅, TransitiveModel.empty_mem M, isFiniteIn_empty, fun η =>
        ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun ⟨_, _, hj, _⟩ => by omega⟩⟩
    | succ m ih =>
      obtain ⟨Em, hEmM, hEmFin, hEmIff⟩ := ih (by omega)
      obtain ⟨t, hmt, _⟩ := heBij.1.1.2 (zfNat m) (zfNat_mem_iff.mpr (by omega))
      have htT := hFSub (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hmt)).2
      obtain ⟨u, hu, k₀, _, htEq⟩ := ZFSet.mem_prod.mp htT
      obtain ⟨ξ₀, hξ₀, α₀, hα₀, rfl⟩ := ZFSet.mem_prod.mp hu
      have hξ₀M : ξ₀ ∈ M := TransitiveModel.trans h1M hξ₀
      have hα₀M : α₀ ∈ M := TransitiveModel.trans h1M hα₀
      refine ⟨insert ξ₀ (insert α₀ Em),
        TransitiveModel.insert_mem hξ₀M (TransitiveModel.insert_mem hα₀M hEmM),
        isFiniteIn_insert hξ₀M (TransitiveModel.insert_mem hα₀M hEmM)
          (isFiniteIn_insert hα₀M hEmM hEmFin), fun η => ?_⟩
      rw [ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, hEmIff]
      constructor
      · rintro (hEq | hEq | ⟨hη1, j, hjm, t', hjt, ξ, α, k', ht'Eq, hDisj⟩)
        · exact ⟨hEq ▸ hξ₀, m, by omega, t, hmt, ξ₀, α₀, k₀, htEq, Or.inl hEq⟩
        · exact ⟨hEq ▸ hα₀, m, by omega, t, hmt, ξ₀, α₀, k₀, htEq, Or.inr hEq⟩
        · exact ⟨hη1, j, by omega, t', hjt, ξ, α, k', ht'Eq, hDisj⟩
      · rintro ⟨hη1, j, hj, t', hjt, ξ, α, k', ht'Eq, hDisj⟩
        rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | hjeq
        · exact Or.inr (Or.inr ⟨hη1, j, hlt, t', hjt, ξ, α, k', ht'Eq, hDisj⟩)
        · have ht't : t' = t :=
            (isFunction_of_isFunc heBij.1.1).2 (zfNat m) t' t (hjeq ▸ hjt) hmt
          obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp ((ht't ▸ ht'Eq).symm.trans htEq)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
          exact hDisj.elim Or.inl (Or.inr ∘ Or.inl)
  obtain ⟨Ek, hEkM, hEkFin, hEkIff⟩ := hInd k le_rfl
  have hEq : E = Ek := ZFSet.ext fun η => by
    rw [ZFSet.mem_sep, hEkIff]
    refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨t, htF, ξ, α, k', htEq, hDisj⟩
      obtain ⟨jW, hjW, hjt⟩ := heBij.2.2 t htF
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjW)
      exact ⟨j, zfNat_mem_iff.mp hjW, t, hjt, ξ, α, k', htEq, hDisj⟩
    · rintro ⟨j, hjk, t, hjt, ξ, α, k', htEq, hDisj⟩
      exact ⟨t, (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hjt)).2, ξ, α, k', htEq, hDisj⟩
  exact ⟨hEq ▸ hEkM, hEq ▸ hEkFin⟩

/-- Ordinal support of a raw condition `q ∈ nsvProdRaw M` restricted to a finite set `R ⊆ dom q`. -/
private def nsvOrdSupport (M : Set ZFSet.{u}) [TransitiveModel M] (R q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun η => ∃ i ∈ R, ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t ∈ F₀ ∪ F₁, ∃ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k ∧ (η = ξ ∨ η = α))
    (aleph1In M)

/-- Build the ordinal-support map `eMap : W₁ → Fin(ω₁^M)` in `M`. -/
private theorem exists_ordSupport_map {W₁ R qMap : ZFSet.{u}}
    (hW₁M : W₁ ∈ M) (hRM : R ∈ M) (hqM : qMap ∈ M) (hRFin : IsFiniteIn M R)
    (hqFunc : ZFSet.IsFunc W₁ (nsvProdRaw M) qMap) :
    ∃ eMap ∈ M, ZFSet.IsFunc W₁ (nsvFinSubsetsIn M (aleph1In M)) eMap ∧
      ∀ γ ∈ W₁, apply eMap γ = nsvOrdSupport M R (apply qMap γ) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFin1M : nsvFinSubsetsIn M (aleph1In M) ∈ M := nsvFinSubsetsIn_mem h1M
  -- Prove `nsvOrdSupport M R q ∈ nsvFinSubsetsIn M (aleph1In M)` for every `q ∈ nsvProdRaw M`.
  have hSupFin : ∀ q ∈ nsvProdRaw M, nsvOrdSupport M R q ∈ nsvFinSubsetsIn M (aleph1In M) := by
    intro q hq
    have hqS := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq).1).2.1
    have hqFn := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq).1).2.2.1
    obtain ⟨m, e, _, heBij⟩ := hRFin
    have hInd : ∀ r : ℕ, r ≤ m →
        ∃ Er ∈ M, IsFiniteIn M Er ∧ ∀ η, η ∈ Er ↔
          η ∈ aleph1In M ∧ ∃ j : ℕ, j < r ∧ ∃ i, ZFSet.pair (zfNat j) i ∈ e ∧
            ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
              ∃ t ∈ F₀ ∪ F₁, ∃ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k ∧ (η = ξ ∨ η = α) := by
      intro r hr; induction r with
      | zero =>
        exact ⟨∅, TransitiveModel.empty_mem M, isFiniteIn_empty, fun η =>
          ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun ⟨_, _, hj, _⟩ => by omega⟩⟩
      | succ r ih =>
        obtain ⟨Er, hErM, hErFin, hErIff⟩ := ih (by omega)
        obtain ⟨ir, hri, _⟩ := heBij.1.1.2 (zfNat r) (zfNat_mem_iff.mpr (by omega))
        by_cases hDom : ir ∈ dom q
        · obtain ⟨v, hqv⟩ := mem_dom.mp hDom
          obtain ⟨F₀, hF₀, F₁, hF₁, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hqv)).2
          have hU0 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₀
          have hU1 := (mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₁
          have hF01 : F₀ ∪ F₁ ∈ nsvFinSubsetsIn M (nsvAllTriples M) :=
            (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU0.1 hU1.1,
              fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU0.2.1 hx) (fun hx => hU1.2.1 hx),
              isFiniteIn_union hU0.1 hU1.1 hU0.2.2 hU1.2.2⟩
          obtain ⟨EcM, EcFin⟩ := ordSupportOfFinTriples_isFiniteIn hF01
          let Ec := ZFSet.sep (fun η => ∃ t ∈ F₀ ∪ F₁, ∃ ξ α k,
            t = ZFSet.pair (ZFSet.pair ξ α) k ∧ (η = ξ ∨ η = α)) (aleph1In M)
          refine ⟨Er ∪ Ec, TransitiveModel.union_mem hErM EcM,
            isFiniteIn_union hErM EcM hErFin EcFin, fun η => ?_⟩
          rw [ZFSet.mem_union, hErIff, ZFSet.mem_sep]
          constructor
          · rintro (⟨hη1, j, hjr, i, hji, G₀, G₁, hqi, hRest⟩ | ⟨hη1, hRest⟩)
            · exact ⟨hη1, j, by omega, i, hji, G₀, G₁, hqi, hRest⟩
            · exact ⟨hη1, r, by omega, ir, hri, F₀, F₁, hqv, hRest⟩
          · rintro ⟨hη1, j, hj, i, hji, G₀, G₁, hqi, hRest⟩
            rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | hjeq
            · exact Or.inl ⟨hη1, j, hlt, i, hji, G₀, G₁, hqi, hRest⟩
            · have hiEq : i = ir :=
                (isFunction_of_isFunc heBij.1.1).2 (zfNat r) i ir (hjeq ▸ hji) hri
              subst hiEq
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqFn.2 i _ _ hqi hqv)
              exact Or.inr ⟨hη1, hRest⟩
        · refine ⟨Er, hErM, hErFin, fun η => ?_⟩
          rw [hErIff]
          constructor
          · rintro ⟨hη1, j, hjr, rest⟩; exact ⟨hη1, j, by omega, rest⟩
          · rintro ⟨hη1, j, hj, i, hji, G₀, G₁, hqi, hRest⟩
            rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | hjeq
            · exact ⟨hη1, j, hlt, i, hji, G₀, G₁, hqi, hRest⟩
            · have hiEq : i = ir :=
                (isFunction_of_isFunc heBij.1.1).2 (zfNat r) i ir (hjeq ▸ hji) hri
              exact (hDom (hiEq ▸ mem_dom.mpr ⟨_, hqi⟩)).elim
    obtain ⟨Em, hEmM, hEmFin, hEmIff⟩ := hInd m le_rfl
    have hEq : nsvOrdSupport M R q = Em := ZFSet.ext fun η => by
      rw [nsvOrdSupport, ZFSet.mem_sep, hEmIff]
      refine and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨i, hiR, rest⟩
        obtain ⟨jW, hjW, hji⟩ := heBij.2.2 i hiR
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hjW)
        exact ⟨j, zfNat_mem_iff.mp hjW, i, hji, rest⟩
      · rintro ⟨j, hjm, i, hji, rest⟩
        exact ⟨i, (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hji)).2, rest⟩
    exact (mem_nsvFinSubsetsIn h1M).mpr ⟨hEq ▸ hEmM, ZFSet.sep_subset, hEq ▸ hEmFin⟩
  -- Define `eMap ∈ M` via `PureDelta0`.
  let eMap := ZFSet.sep (fun pr => ∃ γ ∈ W₁, ∃ E ∈ nsvFinSubsetsIn M (aleph1In M),
      pr = ZFSet.pair γ E ∧ E = nsvOrdSupport M R (apply qMap γ))
    (ZFSet.prod W₁ (nsvFinSubsetsIn M (aleph1In M)))
  -- `η ∈ nsvOrdSupport M R q` in env `0=η, 1=q, 2=R`:
  -- `∃ p ∈ q, ∃ i v, p=(i,v), i ∈ R ∧ ∃ F₀ F₁, v=(F₀,F₁), (∃ t ∈ F₀, ...) ∨ (∃ t ∈ F₁, ...)`
  -- Helper: `ρ ηI` is `ξ` or `α` of triple `ρ tI`.
  have hOrdHit (ηI tI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u k, ρ tI = ZFSet.pair u k ∧ ∃ ξ α, u = ZFSet.pair ξ α ∧ (ρ ηI = ξ ∨ ρ ηI = α)) :=
    PureDelta0.bex_pair tI (PureDelta0.bex_pair 1
      ((PureDelta0.eq (ηI + 4) 1).or (PureDelta0.eq (ηI + 4) 0)))
  -- Env for `hSupRaw`: `0=η, 1=q, 2=R, 3=ω₁`:
  -- After `p, i, v, F₀, F₁` (5 binders): `0=F₁, 1=F₀, 2=v, 3=i, 4=p, 5=η, 6=q, 7=R, 8=ω₁`.
  -- After `t` (6 binders): `0=t, 1=F₁, 2=F₀, ..., 6=η`.
  have hSupRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and
      (PureDelta0.bex_pair 0
        ((PureDelta0.bex 1 (hOrdHit 6 0)).or (PureDelta0.bex 0 (hOrdHit 6 0))))))
  -- Outer env for `eMap`: `0=pr, 1=W₁, 2=Fin(ω₁), 3=qMap, 4=R, 5=ω₁`.
  -- Inside `∃ γ ∈ ρ 1, ∃ E ∈ ρ 2, pr=(γ,E) ∧ ∃ q ∈ ran qMap, (γ,q) ∈ qMap ∧ ∀ η ...`:
  -- Under `η`: `0=η, 1=q, 2=E, 3=γ, 4=pr, 5=W₁, 6=Fin(ω₁), 7=qMap, 8=R, 9=ω₁`.
  let idxS : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 8 | _ => 9
  have hMapRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 9).and (hSupRaw.reindex idxS))).and
         (PureDelta0.ball 8 ((hSupRaw.reindex idxS).imp (PureDelta0.mem 0 2))))))))
  have hD1 := hMapRaw.toDefinable1 (M := M)
    [W₁, nsvFinSubsetsIn M (aleph1In M), qMap, R, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hMapM : eMap ∈ M := TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      Function.comp_apply, idxS]
    refine exists_congr fun γ => and_congr_right fun hγW => exists_congr fun E =>
      and_congr_right fun _ => and_congr_right fun _ => ?_
    have hSupIff : ∀ η ∈ aleph1In M,
        (∃ p ∈ apply qMap γ, ∃ i v, p = ZFSet.pair i v ∧ i ∈ R ∧ ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧
          ((∃ t ∈ F₀, ∃ u k, t = ZFSet.pair u k ∧ ∃ ξ α, u = ZFSet.pair ξ α ∧ (η = ξ ∨ η = α)) ∨
           (∃ t ∈ F₁, ∃ u k, t = ZFSet.pair u k ∧ ∃ ξ α, u = ZFSet.pair ξ α ∧ (η = ξ ∨ η = α)))) ↔
        η ∈ nsvOrdSupport M R (apply qMap γ) := fun η hη1 => by
      simp only [nsvOrdSupport, ZFSet.mem_sep, hη1, true_and]
      constructor
      · rintro ⟨p, hp, i, v, rfl, hiR, F₀, F₁, rfl, hD⟩
        exact ⟨i, hiR, F₀, F₁, hp, hD.elim
          (fun ⟨t, ht, _, k, htEq, ξ, α, hu, hDisj⟩ =>
            ⟨t, ZFSet.mem_union.mpr (Or.inl ht), ξ, α, k, hu ▸ htEq, hDisj⟩)
          (fun ⟨t, ht, _, k, htEq, ξ, α, hu, hDisj⟩ =>
            ⟨t, ZFSet.mem_union.mpr (Or.inr ht), ξ, α, k, hu ▸ htEq, hDisj⟩)⟩
      · rintro ⟨i, hiR, F₀, F₁, hp, t, htU, ξ, α, k, htEq, hDisj⟩
        exact ⟨_, hp, i, _, rfl, hiR, F₀, F₁, rfl, (ZFSet.mem_union.mp htU).elim
          (fun ht => Or.inl ⟨t, ht, ZFSet.pair ξ α, k, htEq, ξ, α, rfl, hDisj⟩)
          (fun ht => Or.inr ⟨t, ht, ZFSet.pair ξ α, k, htEq, ξ, α, rfl, hDisj⟩)⟩
    constructor
    · rintro ⟨q, _, hγq, h1, h2⟩
      have hqEq := apply_eq_of_mem (isFunction_of_isFunc hqFunc) hγq
      subst hqEq; ext η; constructor
      · intro hηE; exact (hSupIff η (h1 η hηE).1).mp (h1 η hηE).2
      · intro hηS
        have hη1 := (ZFSet.mem_sep.mp hηS).1
        exact h2 η hη1 ((hSupIff η hη1).mpr hηS)
    · rintro rfl
      have hp := pair_apply_mem (isFunction_of_isFunc hqFunc) ((dom_eq_of_isFunc hqFunc).symm ▸ hγW)
      refine ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp,
        fun η hη => ⟨(ZFSet.mem_sep.mp hη).1, (hSupIff η (ZFSet.mem_sep.mp hη).1).mpr hη⟩,
        fun η hη1 h => (hSupIff η hη1).mp h⟩) (TransitiveModel.prod_mem hW₁M hFin1M)
  have hFunc : ZFSet.IsFunc W₁ (nsvFinSubsetsIn M (aleph1In M)) eMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγW => ⟨nsvOrdSupport M R (apply qMap γ), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hSupFin _ (apply_mem_codomain hqFunc hγW)⟩, γ, hγW, _,
        hSupFin _ (apply_mem_codomain hqFunc hγW), rfl, rfl⟩, fun E' hE' => ?_⟩⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hE'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  refine ⟨eMap, hMapM, hFunc, fun γ hγW => apply_eq_of_mem (isFunction_of_isFunc hFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hSupFin _ (apply_mem_codomain hqFunc hγW)⟩,
      γ, hγW, _, hSupFin _ (apply_mem_codomain hqFunc hγW), rfl, rfl⟩)⟩

/-- Helper: stabilize the LOW part `F_side(γ, i) ∩ ((Δ × Δ) × ω)` at a single coordinate `i`
on an uncountable subset `U' ⊆ U`. -/
private theorem stabilize_single_low {U qMap i Δ : ZFSet.{u}}
    (hUM : U ∈ M) (hqM : qMap ∈ M) (hiM : i ∈ M) (hΔM : Δ ∈ M)
    (hUUnc : ¬ IsCountableIn M U) (hΔFin : IsFiniteIn M Δ)
    (hqFunc : ZFSet.IsFunc U (nsvProdRaw M) qMap)
    (hiDom : ∀ γ ∈ U, i ∈ dom (apply qMap γ)) (side : Bool) :
    ∃ U' ∈ M, U' ⊆ U ∧ ¬ IsCountableIn M U' ∧
      ∃ L ∈ M, ∀ γ ∈ U', ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ →
        (if side then F₁ else F₀) ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega = L := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let LowBox := ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega
  have hBoxM : LowBox ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hΔM hΔM) hW
  let Cod := nsvFinSubsetsIn M LowBox
  have hCodM : Cod ∈ M := nsvFinSubsetsIn_mem hBoxM
  have hBoxCnt : IsCountableIn M LowBox :=
    isCountableIn_prod (TransitiveModel.prod_mem hΔM hΔM) hW
      (isCountableIn_prod hΔM hΔM (isCountableIn_of_isFiniteIn hΔM hΔFin)
        (isCountableIn_of_isFiniteIn hΔM hΔFin)) isCountableIn_omega
  have hCodCnt : IsCountableIn M Cod := isCountableIn_nsvFinSubsetsIn hBoxM hBoxCnt
  let lowOf (q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun t => ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      t ∈ (if side then F₁ else F₀)) LowBox
  have hLowVal : ∀ γ ∈ U, ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ →
      lowOf (apply qMap γ) = (if side then F₁ else F₀) ∩ LowBox := fun γ hγU F₀ F₁ hp => by
    have hqFn := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγU)).1).2.2.1
    ext t; simp only [lowOf, ZFSet.mem_sep, ZFSet.mem_inter]
    constructor
    · rintro ⟨htB, G₀, G₁, hp', htG⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqFn.2 i _ _ hp' hp)
      exact ⟨htG, htB⟩
    · rintro ⟨htF, htB⟩; exact ⟨htB, F₀, F₁, hp, htF⟩
  have hLowCod : ∀ γ ∈ U, lowOf (apply qMap γ) ∈ Cod := fun γ hγU => by
    obtain ⟨v, hp⟩ := mem_dom.mp (hiDom γ hγU)
    have hqS := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγU)).1).2.1
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hp)).2
    have hSideM : (if side then F₁ else F₀) ∈ M := by
      cases side
      · exact ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₀).1
      · exact ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₁).1
    have hSideFin : IsFiniteIn M (if side then F₁ else F₀) := by
      cases side
      · exact ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₀).2.2
      · exact ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF₁).2.2
    rw [hLowVal γ hγU F₀ F₁ hp]
    exact (mem_nsvFinSubsetsIn hBoxM).mpr ⟨TransitiveModel.inter_mem hSideM hBoxM,
      fun _ h => (ZFSet.mem_inter.mp h).2, isFiniteIn_of_subset
        (TransitiveModel.inter_mem hSideM hBoxM) hSideM (fun _ h => (ZFSet.mem_inter.mp h).1)
        hSideFin⟩
  let f := ZFSet.sep (fun pr => ∃ γ ∈ U, ∃ L ∈ Cod, pr = ZFSet.pair γ L ∧ L = lowOf (apply qMap γ))
    (ZFSet.prod U Cod)
  have hfM : f ∈ M := by
    -- `t ∈ lowOf q`: `∃ p ∈ q, ∃ i' v, p=(i',v) ∧ i'=i ∧ ∃ F₀ F₁, v=(F₀,F₁) ∧ t ∈ F_side`.
    -- Env for `hHit`: `0=t, 1=q, 2=i`. After `p, i', v, F₀, F₁`: `0=F₁, 1=F₀, ..., 5=t, 6=q, 7=i`.
    let sideIdx : ℕ := if side then 0 else 1
    have hHit : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 5).and
        (PureDelta0.bex_pair 0 (PureDelta0.mem 5 sideIdx))))
    -- Outer env: `0=pr, 1=U, 2=Cod, 3=qMap, 4=i, 5=LowBox`.
    -- Under `γ, L, q, t`: `0=t, 1=q, 2=L, 3=γ, 4=pr, 5=U, 6=Cod, 7=qMap, 8=i, 9=LowBox`.
    let idxH : ℕ → ℕ | 0 => 0 | 1 => 1 | _ => 8
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 9).and (hHit.reindex idxH))).and
           (PureDelta0.ball 8 ((hHit.reindex idxH).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, Cod, qMap, i, LowBox] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxH]
      refine exists_congr fun γ => and_congr_right fun hγU => exists_congr fun L =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hHitIff : ∀ t ∈ LowBox,
          (∃ p ∈ apply qMap γ, ∃ i' v, p = ZFSet.pair i' v ∧ i' = i ∧
            ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧ t ∈ (if side then F₁ else F₀)) ↔
          t ∈ lowOf (apply qMap γ) := fun t htB => by
        simp only [lowOf, ZFSet.mem_sep, htB, true_and]
        exact ⟨fun ⟨p, hp, _, _, hpEq, hiEq, F₀, F₁, hvEq, ht⟩ =>
            ⟨F₀, F₁, (hiEq ▸ hvEq ▸ hpEq) ▸ hp, ht⟩,
          fun ⟨F₀, F₁, hp, ht⟩ => ⟨_, hp, i, _, rfl, rfl, F₀, F₁, rfl, ht⟩⟩
      have hSideEq : ∀ F₀ F₁ (ρ' : ℕ → ZFSet.{u}),
          (envCons F₁ (envCons F₀ ρ')) sideIdx = (if side then F₁ else F₀) := fun _ _ _ => by
        cases side <;> rfl
      simp only [hSideEq]
      constructor
      · rintro ⟨q, _, hγq, h1, h2⟩
        have hqEq := apply_eq_of_mem (isFunction_of_isFunc hqFunc) hγq
        subst hqEq; ext t; constructor
        · intro htL; exact (hHitIff t (h1 t htL).1).mp (h1 t htL).2
        · intro htO
          have htB := (ZFSet.mem_sep.mp htO).1
          exact h2 t htB ((hHitIff t htB).mpr htO)
      · rintro rfl
        have hp := pair_apply_mem (isFunction_of_isFunc hqFunc)
          ((dom_eq_of_isFunc hqFunc).symm ▸ hγU)
        exact ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp,
          fun t ht => ⟨(ZFSet.mem_sep.mp ht).1, (hHitIff t (ZFSet.mem_sep.mp ht).1).mpr ht⟩,
          fun t htB h => (hHitIff t htB).mp h⟩) (TransitiveModel.prod_mem hUM hCodM)
  have hfFunc : ZFSet.IsFunc U Cod f := by
    refine ⟨ZFSet.sep_subset, fun γ hγU => ⟨lowOf (apply qMap γ), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγU, hLowCod γ hγU⟩, γ, hγU, _, hLowCod γ hγU, rfl, rfl⟩,
      fun L' hL' => ?_⟩⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hL'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  obtain ⟨L, hLCod, hFibUnc⟩ :=
    pigeonhole_uncountable_to_countable hUM hCodM hfM hUUnc hCodCnt hfFunc
  have hLM : L ∈ M := TransitiveModel.trans hCodM hLCod
  let U' := ZFSet.sep (fun γ => ZFSet.pair γ L ∈ f) U
  have hU'M : U' ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [L, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hUM
  refine ⟨U', hU'M, ZFSet.sep_subset, hFibUnc, L, hLM, fun γ hγU' F₀ F₁ hp => ?_⟩
  obtain ⟨hγU, hγLf⟩ := ZFSet.mem_sep.mp hγU'
  obtain ⟨_, _, _, _, _, hEq, hLEq⟩ := ZFSet.mem_sep.mp hγLf
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact (hLowVal γ hγU F₀ F₁ hp).symm.trans hLEq.symm

/-- Helper: stabilize the initial-segment hit trace `{ n ∈ mStar | ∃ t ∈ F_side(γ, i), hit B t n }`
at a single coordinate `i` on an uncountable subset `U' ⊆ U`. -/
private theorem stabilize_single_trace {U qMap B i mStar : ZFSet.{u}}
    (hUM : U ∈ M) (hqM : qMap ∈ M) (hBM : B ∈ M) (hiM : i ∈ M) (hmW : mStar ∈ ZFSet.omega)
    (hUUnc : ¬ IsCountableIn M U) (hqFunc : ZFSet.IsFunc U (nsvProdRaw M) qMap)
    (side : Bool) :
    ∃ U' ∈ M, U' ⊆ U ∧ ¬ IsCountableIn M U' ∧
      ∃ T ∈ M, ∀ γ ∈ U', ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ →
        ZFSet.sep (fun n => ∃ t ∈ (if side then F₁ else F₀), NSVBasicHit B t n) mStar = T := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hmM : mStar ∈ M := TransitiveModel.trans hW hmW
  have hmFin : IsFiniteIn M mStar := by
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hmW
    exact isFiniteIn_zfNat d
  let Cod := nsvFinSubsetsIn M mStar
  have hCodM : Cod ∈ M := nsvFinSubsetsIn_mem hmM
  have hCodCnt : IsCountableIn M Cod :=
    isCountableIn_nsvFinSubsetsIn hmM (isCountableIn_of_isFiniteIn hmM hmFin)
  let trOf (q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun n => ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t ∈ (if side then F₁ else F₀), NSVBasicHit B t n) mStar
  -- `n ∈ trOf q` in env `0=n, 1=q, 2=i, 3=ω₁, 4=ω, 5=B`:
  -- After `p, i', v, F₀, F₁, t`: `0=t, 1=F₁, 2=F₀, ..., 6=n, 7=q, 8=i, 9=ω₁, 10=ω, 11=B`.
  let sideIdx : ℕ := if side then 0 else 1
  let idxH : ℕ → ℕ | 0 => 0 | 1 => 6 | 2 => 9 | 3 => 10 | _ => 11
  have hTrRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 5).and
      (PureDelta0.bex_pair 0 (PureDelta0.bex sideIdx (pureDelta0_nsvBasicHit.reindex idxH)))))
  have hSideEq : ∀ F₀ F₁ (ρ' : ℕ → ZFSet.{u}),
      (envCons F₁ (envCons F₀ ρ')) sideIdx = (if side then F₁ else F₀) := fun _ _ _ => by
    cases side <;> rfl
  have hTrIff : ∀ q ∈ nsvProdRaw M, ∀ n ∈ mStar,
      (∃ p ∈ q, ∃ i' v, p = ZFSet.pair i' v ∧ i' = i ∧ ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧
        ∃ t ∈ (if side then F₁ else F₀), NSVBasicHitRaw (aleph1In M) ZFSet.omega B t n) ↔
      n ∈ trOf q := fun q hq n hnm => by
    have hqS := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq).1).2.1
    simp only [trOf, ZFSet.mem_sep, hnm, true_and]
    constructor
    · rintro ⟨p, hp, _, _, rfl, rfl, F₀, F₁, rfl, t, htF, hHit⟩
      obtain ⟨hF0, hF1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hp)).2
      have htT : t ∈ nsvAllTriples M := by
        cases side
        · exact ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF0).2.1 htF
        · exact ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF1).2.1 htF
      exact ⟨F₀, F₁, hp, t, htF, (nsvBasicHit_iff_raw htT).mp hHit⟩
    · rintro ⟨F₀, F₁, hp, t, htF, hHit⟩
      obtain ⟨hF0, hF1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hp)).2
      have htT : t ∈ nsvAllTriples M := by
        cases side
        · exact ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF0).2.1 htF
        · exact ((mem_nsvFinSubsetsIn nsvAllTriples_mem).mp hF1).2.1 htF
      exact ⟨_, hp, i, _, rfl, rfl, F₀, F₁, rfl, t, htF, (nsvBasicHit_iff_raw htT).mpr hHit⟩
  have hTrCod : ∀ γ ∈ U, trOf (apply qMap γ) ∈ Cod := fun γ hγU => by
    have hqR := apply_mem_codomain hqFunc hγU
    have hqM' := TransitiveModel.trans nsvProdRaw_mem hqR
    have hD1 := ((PureDelta0.mem 0 6).and hTrRaw).toDefinable1 (M := M)
      [apply qMap γ, i, aleph1In M, ZFSet.omega, B, mStar] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    have hSep : ZFSet.sep (fun n => n ∈ trOf (apply qMap γ)) mStar = trOf (apply qMap γ) := by
      ext n; exact ⟨fun h => (ZFSet.mem_sep.mp h).2,
        fun h => ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
    have hTrM : trOf (apply qMap γ) ∈ M := by
      rw [← hSep]
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          Function.comp_apply, idxH]
        have hS : ∀ F₀ F₁ v i' p,
            (envCons F₁ (envCons F₀ (envCons v (envCons i' (envCons p
              (envCons (ρ 0) (envOfList [apply qMap γ, i, aleph1In M, ZFSet.omega, B, mStar])))))))
              sideIdx = (if side then F₁ else F₀) := fun F₀ F₁ _ _ _ => by cases side <;> rfl
        simp only [hS]
        by_cases hnm : ρ 0 ∈ mStar
        · exact (and_iff_right hnm).trans (hTrIff _ hqR (ρ 0) hnm)
        · exact ⟨fun h => (hnm h.1).elim, fun h => (hnm (ZFSet.mem_sep.mp h).1).elim⟩) hmM
    exact (mem_nsvFinSubsetsIn hmM).mpr ⟨hTrM, ZFSet.sep_subset,
      isFiniteIn_of_subset hTrM hmM ZFSet.sep_subset hmFin⟩
  let f := ZFSet.sep (fun pr => ∃ γ ∈ U, ∃ T ∈ Cod, pr = ZFSet.pair γ T ∧ T = trOf (apply qMap γ))
    (ZFSet.prod U Cod)
  have hfM : f ∈ M := by
    -- Outer env: `0=pr, 1=U, 2=Cod, 3=qMap, 4=i, 5=ω₁, 6=ω, 7=B, 8=mStar`.
    -- Under `γ, T, q, n`: `0=n, 1=q, 2=T, ..., 8=i, 9=ω₁, 10=ω, 11=B, 12=mStar`.
    let idxT : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 8 | 3 => 9 | 4 => 10 | _ => 11
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 12).and (hTrRaw.reindex idxT))).and
           (PureDelta0.ball 11 ((hTrRaw.reindex idxT).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, Cod, qMap, i, aleph1In M, ZFSet.omega, B, mStar]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxT, idxH, hSideEq]
      refine exists_congr fun γ => and_congr_right fun hγU => exists_congr fun T =>
        and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨q, _, hγq, h1, h2⟩
        have hqEq := apply_eq_of_mem (isFunction_of_isFunc hqFunc) hγq
        subst hqEq; ext n; constructor
        · intro hnT; exact (hTrIff _ (apply_mem_codomain hqFunc hγU) n (h1 n hnT).1).mp (h1 n hnT).2
        · intro hnO
          have hnm := (ZFSet.mem_sep.mp hnO).1
          exact h2 n hnm ((hTrIff _ (apply_mem_codomain hqFunc hγU) n hnm).mpr hnO)
      · rintro rfl
        have hp := pair_apply_mem (isFunction_of_isFunc hqFunc)
          ((dom_eq_of_isFunc hqFunc).symm ▸ hγU)
        have hqR := apply_mem_codomain hqFunc hγU
        exact ⟨_, mem_ran.mpr ⟨γ, hp⟩, hp,
          fun n hn => ⟨(ZFSet.mem_sep.mp hn).1, (hTrIff _ hqR n (ZFSet.mem_sep.mp hn).1).mpr hn⟩,
          fun n hnm h => (hTrIff _ hqR n hnm).mp h⟩) (TransitiveModel.prod_mem hUM hCodM)
  have hfFunc : ZFSet.IsFunc U Cod f := by
    refine ⟨ZFSet.sep_subset, fun γ hγU => ⟨trOf (apply qMap γ), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγU, hTrCod γ hγU⟩, γ, hγU, _, hTrCod γ hγU, rfl, rfl⟩,
      fun T' hT' => ?_⟩⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  obtain ⟨T, hTCod, hFibUnc⟩ :=
    pigeonhole_uncountable_to_countable hUM hCodM hfM hUUnc hCodCnt hfFunc
  have hTM : T ∈ M := TransitiveModel.trans hCodM hTCod
  let U' := ZFSet.sep (fun γ => ZFSet.pair γ T ∈ f) U
  have hU'M : U' ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [T, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hUM
  refine ⟨U', hU'M, ZFSet.sep_subset, hFibUnc, T, hTM, fun γ hγU' F₀ F₁ hp => ?_⟩
  obtain ⟨hγU, hγTf⟩ := ZFSet.mem_sep.mp hγU'
  obtain ⟨_, _, _, _, _, hEq, hTEq⟩ := ZFSet.mem_sep.mp hγTf
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hqFn := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
    (mem_nsvProdRaw.mp (apply_mem_codomain hqFunc hγU)).1).2.2.1
  rw [hTEq]; ext n; simp only [trOf, ZFSet.mem_sep]
  refine and_congr_right fun _ => ⟨fun ⟨t, ht, hHit⟩ => ⟨F₀, F₁, hp, t, ht, hHit⟩, ?_⟩
  rintro ⟨G₀, G₁, hp', t, ht, hHit⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqFn.2 i _ _ hp' hp)
  exact ⟨t, ht, hHit⟩

/-- Stabilize LOW parts and initial-segment hit traces on EVERY coordinate `i ∈ R` simultaneously
(by induction on the finite size of `R`). -/
private theorem stabilize_on_root {W₃ R qMap B Δ mStar : ZFSet.{u}}
    (hW₃M : W₃ ∈ M) (hRM : R ∈ M) (hqM : qMap ∈ M) (hBM : B ∈ M) (hΔM : Δ ∈ M)
    (hmW : mStar ∈ ZFSet.omega) (hW₃Unc : ¬ IsCountableIn M W₃)
    (hRFin : IsFiniteIn M R) (hΔFin : IsFiniteIn M Δ)
    (hqFunc : ZFSet.IsFunc W₃ (nsvProdRaw M) qMap)
    (hRDom : ∀ γ ∈ W₃, R ⊆ dom (apply qMap γ)) :
    ∃ W₄ ∈ M, W₄ ⊆ W₃ ∧ ¬ IsCountableIn M W₄ ∧
      ∀ γ₁ ∈ W₄, ∀ γ₂ ∈ W₄, ∀ i ∈ R,
        ∀ F₀ F₁ G₀ G₁,
          ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ₁ →
          ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ apply qMap γ₂ →
            F₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
              G₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
            F₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
              G₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
            ZFSet.sep (fun n => ∃ t ∈ F₀, NSVBasicHit B t n) mStar =
              ZFSet.sep (fun n => ∃ t ∈ G₀, NSVBasicHit B t n) mStar ∧
            ZFSet.sep (fun n => ∃ t ∈ F₁, NSVBasicHit B t n) mStar =
              ZFSet.sep (fun n => ∃ t ∈ G₁, NSVBasicHit B t n) mStar := by
  obtain ⟨k, e, _, heBij⟩ := hRFin
  have hRestrict : ∀ U ∈ M, U ⊆ W₃ →
      ∃ qU ∈ M, ZFSet.IsFunc U (nsvProdRaw M) qU ∧ ∀ γ ∈ U, apply qU γ = apply qMap γ :=
    fun U hUM hUSub => by
      let qU := ZFSet.sep (fun pr => ∃ γ ∈ U, ∃ q ∈ nsvProdRaw M, pr = ZFSet.pair γ q) qMap
      have hqUM : qU ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ γ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair γ q) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
        have hD1 := hRaw.toDefinable1 (M := M) [U, nsvProdRaw M] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact hUM
          · exact nsvProdRaw_mem)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hqM
      have hqUFunc : ZFSet.IsFunc U (nsvProdRaw M) qU := by
        refine ⟨fun p hp => by
          obtain ⟨_, γ, hγ, q, hq, rfl⟩ := ZFSet.mem_sep.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨hγ, hq⟩, fun γ hγU => ?_⟩
        obtain ⟨q, hγq, hUniq⟩ := hqFunc.2 γ (hUSub hγU)
        have hqR := (ZFSet.pair_mem_prod.mp (hqFunc.1 hγq)).2
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hγq, γ, hγU, q, hqR, rfl⟩,
          fun q' hq' => hUniq q' (ZFSet.mem_sep.mp hq').1⟩
      refine ⟨qU, hqUM, hqUFunc, fun γ hγU => ?_⟩
      have hp := pair_apply_mem (isFunction_of_isFunc hqUFunc)
        ((dom_eq_of_isFunc hqUFunc).symm ▸ hγU)
      exact (apply_eq_of_mem (isFunction_of_isFunc hqFunc) (ZFSet.mem_sep.mp hp).1).symm
  have hInd : ∀ r : ℕ, r ≤ k →
      ∃ Ur ∈ M, Ur ⊆ W₃ ∧ ¬ IsCountableIn M Ur ∧
        ∀ j : ℕ, j < r → ∀ i, ZFSet.pair (zfNat j) i ∈ e →
          ∀ γ₁ ∈ Ur, ∀ γ₂ ∈ Ur, ∀ F₀ F₁ G₀ G₁,
            ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ apply qMap γ₁ →
            ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ apply qMap γ₂ →
              F₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
                G₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
              F₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
                G₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
              ZFSet.sep (fun n => ∃ t ∈ F₀, NSVBasicHit B t n) mStar =
                ZFSet.sep (fun n => ∃ t ∈ G₀, NSVBasicHit B t n) mStar ∧
              ZFSet.sep (fun n => ∃ t ∈ F₁, NSVBasicHit B t n) mStar =
                ZFSet.sep (fun n => ∃ t ∈ G₁, NSVBasicHit B t n) mStar := by
    intro r hr; induction r with
    | zero => exact ⟨W₃, hW₃M, fun _ h => h, hW₃Unc, fun _ hj => by omega⟩
    | succ r ih =>
      obtain ⟨Ur, hUrM, hUrSub, hUrUnc, hUrStab⟩ := ih (by omega)
      obtain ⟨ir, hri, _⟩ := heBij.1.1.2 (zfNat r) (zfNat_mem_iff.mpr (by omega))
      have hirR : ir ∈ R := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hri)).2
      have hirM : ir ∈ M := TransitiveModel.trans hRM hirR
      obtain ⟨q0, hq0M, hq0F, hq0Eq⟩ := hRestrict Ur hUrM hUrSub
      obtain ⟨U1, hU1M, hU1S, hU1Unc, L0, _, hL0⟩ := stabilize_single_low hUrM hq0M hirM hΔM
        hUrUnc hΔFin hq0F (fun γ hγ => hq0Eq γ hγ ▸ hRDom γ (hUrSub hγ) hirR) false
      obtain ⟨q1, hq1M, hq1F, hq1Eq⟩ := hRestrict U1 hU1M (fun _ h => hUrSub (hU1S h))
      obtain ⟨U2, hU2M, hU2S, hU2Unc, L1, _, hL1⟩ := stabilize_single_low hU1M hq1M hirM hΔM
        hU1Unc hΔFin hq1F (fun γ hγ => hq1Eq γ hγ ▸ hRDom γ (hUrSub (hU1S hγ)) hirR) true
      obtain ⟨q2, hq2M, hq2F, hq2Eq⟩ := hRestrict U2 hU2M (fun _ h => hUrSub (hU1S (hU2S h)))
      obtain ⟨U3, hU3M, hU3S, hU3Unc, T0, _, hT0⟩ := stabilize_single_trace hU2M hq2M hBM hirM hmW
        hU2Unc hq2F false
      obtain ⟨q3, hq3M, hq3F, hq3Eq⟩ := hRestrict U3 hU3M
        (fun _ h => hUrSub (hU1S (hU2S (hU3S h))))
      obtain ⟨U4, hU4M, hU4S, hU4Unc, T1, _, hT1⟩ := stabilize_single_trace hU3M hq3M hBM hirM hmW
        hU3Unc hq3F true
      refine ⟨U4, hU4M, fun _ h => hUrSub (hU1S (hU2S (hU3S (hU4S h)))), hU4Unc,
        fun j hj i hji γ₁ hγ₁ γ₂ hγ₂ F₀ F₁ G₀ G₁ hp1 hp2 => ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hlt | hjeq
      · exact hUrStab j hlt i hji γ₁ (hU1S (hU2S (hU3S (hU4S hγ₁))))
          γ₂ (hU1S (hU2S (hU3S (hU4S hγ₂)))) F₀ F₁ G₀ G₁ hp1 hp2
      · have hiEq : i = ir :=
          (isFunction_of_isFunc heBij.1.1).2 (zfNat r) i ir (hjeq ▸ hji) hri
        subst hiEq
        have h13 := hU4S hγ₁; have h12 := hU3S h13; have h11 := hU2S h12; have h10 := hU1S h11
        have h23 := hU4S hγ₂; have h22 := hU3S h23; have h21 := hU2S h22; have h20 := hU1S h21
        have eL0 := (hL0 γ₁ h11 F₀ F₁ (hq0Eq γ₁ h10 ▸ hp1)).trans
          (hL0 γ₂ h21 G₀ G₁ (hq0Eq γ₂ h20 ▸ hp2)).symm
        have eL1 := (hL1 γ₁ h12 F₀ F₁ (hq1Eq γ₁ h11 ▸ hp1)).trans
          (hL1 γ₂ h22 G₀ G₁ (hq1Eq γ₂ h21 ▸ hp2)).symm
        have eT0 := (hT0 γ₁ h13 F₀ F₁ (hq2Eq γ₁ h12 ▸ hp1)).trans
          (hT0 γ₂ h23 G₀ G₁ (hq2Eq γ₂ h22 ▸ hp2)).symm
        have eT1 := (hT1 γ₁ hγ₁ F₀ F₁ (hq3Eq γ₁ h13 ▸ hp1)).trans
          (hT1 γ₂ hγ₂ G₀ G₁ (hq3Eq γ₂ h23 ▸ hp2)).symm
        exact ⟨eL0, eL1, eT0, eT1⟩
  obtain ⟨W₄, hW₄M, hW₄S, hW₄Unc, hStab⟩ := hInd k le_rfl
  refine ⟨W₄, hW₄M, hW₄S, hW₄Unc, fun γ₁ hγ₁ γ₂ hγ₂ i hiR F₀ F₁ G₀ G₁ hp1 hp2 => ?_⟩
  obtain ⟨jW, hjW, hji⟩ := heBij.2.2 i hiR
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjW)
  exact hStab j (zfNat_mem_iff.mp hjW) i hji γ₁ hγ₁ γ₂ hγ₂ F₀ F₁ G₀ G₁ hp1 hp2

/-- For any finite subset `E ⊆ ω₁^M` and any increasing `ω₁`-tower `B`, there is a single
`NStar ∈ ω` bounding `B(α) \ B(ξ)` for EVERY pair `α, ξ ∈ E` with `α ∈ ξ`. -/
private theorem exists_omega_bound_of_fin_ord_pairs {B E : ZFSet.{u}}
    (hB : IsIncOmega1TowerIn M B) (hESub : E ⊆ aleph1In M) (hEFin : IsFiniteIn M E) :
    ∃ NStar ∈ ZFSet.omega, ∀ α ∈ E, ∀ ξ ∈ E, α ∈ ξ →
      ∀ n ∈ ZFSet.omega, n ∈ apply B α → n ∉ apply B ξ → n ∈ NStar := by
  obtain ⟨k, e, _, heBij⟩ := hEFin
  have hPairBound : ∀ α ∈ E, ∀ ξ ∈ E, ∃ N : ℕ, α ∈ ξ →
      ∀ n ∈ ZFSet.omega, n ∈ apply B α → n ∉ apply B ξ → n ∈ zfNat.{u} N := fun α hα ξ hξ => by
    by_cases hlt : α ∈ ξ
    · obtain ⟨NW, hNW, hAS⟩ := (hB.2.2 α (hESub hα) ξ (hESub hξ) hlt).1
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hNW
      refine ⟨d + 1, fun _ n hnW hnα hnξ => ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      by_contra hNot
      have hdm : d < m := by
        have := mt zfNat_mem_iff.mpr hNot; omega
      exact hnξ (hAS (zfNat m) hnα (zfNat_mem_iff.mpr hdm))
    · exact ⟨0, fun h => (hlt h).elim⟩
  have hInd1 : ∀ r₁ : ℕ, r₁ ≤ k → ∀ r₂ : ℕ, r₂ ≤ k →
      ∃ N : ℕ, ∀ j₁ : ℕ, j₁ < r₁ → ∀ j₂ : ℕ, j₂ < r₂ →
        ∀ α ξ, ZFSet.pair (zfNat j₁) α ∈ e → ZFSet.pair (zfNat j₂) ξ ∈ e →
          α ∈ ξ → ∀ n ∈ ZFSet.omega, n ∈ apply B α → n ∉ apply B ξ → n ∈ zfNat.{u} N := by
    intro r₁ hr₁; induction r₁ with
    | zero => exact fun _ _ => ⟨0, fun _ h => by omega⟩
    | succ r₁ ih1 =>
      intro r₂ hr₂
      obtain ⟨N₁, hN₁⟩ := ih1 (by omega) r₂ hr₂
      obtain ⟨α₁, hr₁α, _⟩ := heBij.1.1.2 (zfNat r₁) (zfNat_mem_iff.mpr (by omega))
      have hα₁E : α₁ ∈ E := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hr₁α)).2
      have hInd2 : ∀ s : ℕ, s ≤ r₂ →
          ∃ N₂ : ℕ, ∀ j₂ : ℕ, j₂ < s → ∀ ξ, ZFSet.pair (zfNat j₂) ξ ∈ e →
            α₁ ∈ ξ → ∀ n ∈ ZFSet.omega, n ∈ apply B α₁ → n ∉ apply B ξ → n ∈ zfNat.{u} N₂ := by
        intro s hs; induction s with
        | zero => exact ⟨0, fun _ h => by omega⟩
        | succ s ih2 =>
          obtain ⟨Na, hNa⟩ := ih2 (by omega)
          obtain ⟨ξs, hsξ, _⟩ := heBij.1.1.2 (zfNat s) (zfNat_mem_iff.mpr (by omega))
          have hξsE : ξs ∈ E := (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hsξ)).2
          obtain ⟨Nb, hNb⟩ := hPairBound α₁ hα₁E ξs hξsE
          refine ⟨max Na Nb, fun j₂ hj₂ ξ hjξ hlt n hnW hnα hnξ => ?_⟩
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
          rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj₂) with hlt2 | heq2
          · exact zfNat_mem_iff.mpr (lt_of_lt_of_le
              (zfNat_mem_iff.mp (hNa j₂ hlt2 ξ hjξ hlt _ hnW hnα hnξ)) (le_max_left _ _))
          · have hξEq : ξ = ξs :=
              (isFunction_of_isFunc heBij.1.1).2 (zfNat s) ξ ξs (heq2 ▸ hjξ) hsξ
            subst hξEq
            exact zfNat_mem_iff.mpr (lt_of_lt_of_le
              (zfNat_mem_iff.mp (hNb hlt _ hnW hnα hnξ)) (le_max_right _ _))
      obtain ⟨N₂, hN₂⟩ := hInd2 r₂ le_rfl
      refine ⟨max N₁ N₂, fun j₁ hj₁ j₂ hj₂ α ξ hjα hjξ hlt n hnW hnα hnξ => ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj₁) with hlt1 | heq1
      · exact zfNat_mem_iff.mpr (lt_of_lt_of_le
          (zfNat_mem_iff.mp (hN₁ j₁ hlt1 j₂ hj₂ α ξ hjα hjξ hlt _ hnW hnα hnξ)) (le_max_left _ _))
      · have hαEq : α = α₁ :=
          (isFunction_of_isFunc heBij.1.1).2 (zfNat r₁) α α₁ (heq1 ▸ hjα) hr₁α
        subst hαEq
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le
          (zfNat_mem_iff.mp (hN₂ j₂ hj₂ ξ hjξ hlt _ hnW hnα hnξ)) (le_max_right _ _))
  obtain ⟨N, hN⟩ := hInd1 k le_rfl k le_rfl
  refine ⟨zfNat N, zfNat_mem_omega N, fun α hαE ξ hξE hlt n hnW hnα hnξ => ?_⟩
  obtain ⟨j₁W, hj₁W, hj₁α⟩ := heBij.2.2 α hαE
  obtain ⟨j₂W, hj₂W, hj₂ξ⟩ := heBij.2.2 ξ hξE
  obtain ⟨j₁, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj₁W)
  obtain ⟨j₂, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj₂W)
  exact hN j₁ (zfNat_mem_iff.mp hj₁W) j₂ (zfNat_mem_iff.mp hj₂W) α ξ hj₁α hj₂ξ hlt n hnW hnα hnξ

/-- Extend a Cohen condition `pStar ∈ Add(ω, 1)` by setting `p'((0, n)) = 0` for all `n ∈ NStar`
with `(0, n) ∉ dom pStar`. -/
private theorem cohenCond_extend_zeros {pStar NStar : ZFSet.{u}}
    (hp : pStar ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hNW : NStar ∈ ZFSet.omega) :
    ∃ p' ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P,
      pStar ⊆ p' ∧
      ∀ n ∈ NStar, ZFSet.pair ∅ n ∉ dom pStar → ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p' := by
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hDomM : ZFSet.prod (zfNat.{u} 1) ZFSet.omega ∈ M :=
    TransitiveModel.prod_mem h1M TransitiveModel.omega_mem
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hNW
  suffices h : ∃ p' ∈ (cohenPoset M (zfNat 1) h1M).P, pStar ⊆ p' ∧
      (∀ n ∈ zfNat.{u} d, ZFSet.pair ∅ n ∉ dom pStar → ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p') ∧
      (∀ x ∈ dom p', x ∈ dom pStar ∨ ∃ j ∈ zfNat.{u} d, x = ZFSet.pair ∅ j) by
    obtain ⟨p', hp', hS, hZ, _⟩ := h; exact ⟨p', hp', hS, hZ⟩
  induction d with
  | zero =>
    exact ⟨pStar, hp, fun _ h => h, fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => Or.inl h⟩
  | succ d ih =>
    obtain ⟨p', hp', hSub, hZeros, hDomInv⟩ := ih (zfNat_mem_omega d)
    obtain ⟨hp'M, hp'S, hp'Fn, hp'Fin⟩ := (mem_finPartialFunsIn hDomM h2M).mp hp'
    by_cases hd : ZFSet.pair ∅ (zfNat d) ∈ dom p'
    · refine ⟨p', hp', hSub, fun n hn hnd => ?_, fun x hx => (hDomInv x hx).elim Or.inl
        (fun ⟨j, hj, hEq⟩ => Or.inr ⟨j, ZFSet.mem_insert_of_mem _ hj, hEq⟩)⟩
      rcases ZFSet.mem_insert_iff.mp hn with rfl | hOld
      · rcases hDomInv _ hd with hInP | ⟨j, hj, hEq⟩
        · exact (hnd hInP).elim
        · have hjEq := (ZFSet.pair_inj.mp hEq).2
          exact (ZFSet.mem_irrefl (zfNat d) (hjEq ▸ hj)).elim
      · exact hZeros n hOld hnd
    · let i := ZFSet.pair (∅ : ZFSet.{u}) (zfNat d)
      change i ∉ dom p' at hd
      let p'' := insert (ZFSet.pair i ∅) p'
      have hiM : i ∈ M := TransitiveModel.pair_mem (TransitiveModel.empty_mem M)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega d))
      have h01 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert _ _
      have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
      have hp''M : p'' ∈ M := TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hiM (TransitiveModel.empty_mem M)) hp'M
      have hDomP'' : dom p'' = insert i (dom p') := ZFSet.ext fun x => by
        simp only [p'', mem_dom, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨v, hEq | h'⟩
          · exact Or.inl (ZFSet.pair_inj.mp hEq).1
          · exact Or.inr ⟨v, h'⟩
        · rintro (rfl | ⟨v, h'⟩)
          · exact ⟨∅, Or.inl rfl⟩
          · exact ⟨v, Or.inr h'⟩
      have hp''Fn : IsFunction p'' := ⟨fun pr hpr => (ZFSet.mem_insert_iff.mp hpr).elim
          (fun e => ⟨i, ∅, e⟩) (hp'Fn.1 pr), fun x v₁ v₂ h1 h2 => by
        rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1' <;>
          rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2'
        · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
        · exact (hd ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨v₂, h2'⟩)).elim
        · exact (hd ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨v₁, h1'⟩)).elim
        · exact hp'Fn.2 x v₁ v₂ h1' h2'⟩
      have hp''P : p'' ∈ (cohenPoset M (zfNat 1) h1M).P :=
        (mem_finPartialFunsIn hDomM h2M).mpr ⟨hp''M, fun pr hpr =>
          (ZFSet.mem_insert_iff.mp hpr).elim
            (fun e => e ▸ ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨h01, zfNat_mem_omega d⟩, h02⟩) (fun h => hp'S h),
          hp''Fn, hDomP'' ▸ isFiniteIn_insert hiM (dom_mem hp'M) hp'Fin⟩
      refine ⟨p'', hp''P, fun x hx => ZFSet.mem_insert_of_mem _ (hSub hx), fun n hn hnd => ?_,
        fun x hx => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hn with rfl | hOld
        · exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (hZeros n hOld hnd)
      · rw [hDomP'', ZFSet.mem_insert_iff] at hx
        rcases hx with rfl | hxOld
        · exact Or.inr ⟨zfNat d, ZFSet.mem_insert _ _, rfl⟩
        · exact (hDomInv x hxOld).elim Or.inl
            (fun ⟨j, hj, hEq⟩ => Or.inr ⟨j, ZFSet.mem_insert_of_mem _ hj, hEq⟩)

/-- Helper: verify that for a pair `(q₁, q₂)` with stabilized LOW parts & traces and separated
HIGH petals (`Δ < μ < HIGH₁ < ν < HIGH₂`), every `n ∈ nsvCrossBad B q₁ q₂` gets forced to `0` by
`p'`. -/
private theorem nsv_lemma22_verify_cross {B q₁ q₂ R CStar Δ μ ν mStar NStar pStar p' : ZFSet.{u}}
    (hRSub : R ⊆ nsvProdIdx M) (hCStarSub : ∀ C k, ZFSet.pair C k ∈ R → CStar ⊆ C)
    (hμCStar : μ ∈ CStar) (hΔLtμ : ∀ η ∈ Δ, η ∈ μ)
    (h1Ord : ZFSet.IsOrdinal (aleph1In M))
    (hq₁R : q₁ ∈ nsvProdRaw M) (hq₂R : q₂ ∈ nsvProdRaw M)
    (hDomInter : dom q₁ ∩ dom q₂ = R)
    (hAboveμ₁ : ∀ η ∈ nsvOrdSupport M R q₁, η ∉ Δ → μ ∈ η)
    (hAboveμ₂ : ∀ η ∈ nsvOrdSupport M R q₂, η ∉ Δ → μ ∈ η)
    (hLtν₁ : ∀ η ∈ nsvOrdSupport M R q₁, η ∈ ν)
    (hAboveν₂ : ∀ η ∈ nsvOrdSupport M R q₂, η ∉ Δ → ν ∈ η)
    (hStab : ∀ i ∈ R, ∀ F₀ F₁ G₀ G₁,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ → ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ →
        F₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
          G₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
        F₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
          G₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
        ZFSet.sep (fun n => ∃ t ∈ F₀, NSVBasicHit B t n) mStar =
          ZFSet.sep (fun n => ∃ t ∈ G₀, NSVBasicHit B t n) mStar ∧
        ZFSet.sep (fun n => ∃ t ∈ F₁, NSVBasicHit B t n) mStar =
          ZFSet.sep (fun n => ∃ t ∈ G₁, NSVBasicHit B t n) mStar)
    (hmStarBound : ∀ n ∈ ZFSet.omega, ZFSet.pair ∅ n ∈ dom pStar → n ∈ mStar)
    (hNStarBound : ∀ α ∈ nsvOrdSupport M R q₁ ∪ nsvOrdSupport M R q₂,
      ∀ ξ ∈ nsvOrdSupport M R q₁ ∪ nsvOrdSupport M R q₂, α ∈ ξ →
      ∀ n ∈ ZFSet.omega, n ∈ apply B α → n ∉ apply B ξ → n ∈ NStar)
    (hBadZero₁ : ∀ n ∈ nsvBadSet B q₁, ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ pStar)
    (hp'Sub : pStar ⊆ p')
    (hp'Zeros : ∀ n ∈ NStar, ZFSet.pair ∅ n ∉ dom pStar → ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p') :
    ∀ n ∈ nsvCrossBad B q₁ q₂, ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p' := by
  intro n hnCross
  obtain ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2, hDisj⟩ := ZFSet.mem_sep.mp hnCross
  have hiR : i ∈ R := hDomInter ▸ ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨_, hp1⟩, mem_dom.mpr ⟨_, hp2⟩⟩
  obtain ⟨Ci, _, ki, _, hiEq⟩ := ZFSet.mem_prod.mp (hRSub hiR)
  have hCiSub : CStar ⊆ Ci := hCStarSub Ci ki (hiEq ▸ hiR)
  obtain ⟨hF0T, hF1T⟩ := (mem_nsvProdRaw.mp hq₁R).2 i (mem_dom.mpr ⟨_, hp1⟩) Ci ki hiEq F₀ F₁ hp1
  obtain ⟨hG0T, hG1T⟩ := (mem_nsvProdRaw.mp hq₂R).2 i (mem_dom.mpr ⟨_, hp2⟩) Ci ki hiEq G₀ G₁ hp2
  obtain ⟨hLow0, hLow1, hTr0, hTr1⟩ := hStab i hiR F₀ F₁ G₀ G₁ hp1 hp2
  have hIfInNStar : n ∈ NStar →
      ((∃ t ∈ F₀, NSVBasicHit B t n) ∧ (∃ t ∈ G₁, NSVBasicHit B t n) ∨
       (∃ t ∈ G₀, NSVBasicHit B t n) ∧ (∃ t ∈ F₁, NSVBasicHit B t n)) →
      ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p' := fun hnN hCase => by
    by_cases hDom : ZFSet.pair ∅ n ∈ dom pStar
    · have hnm : n ∈ mStar := hmStarBound n hnW hDom
      rcases hCase with ⟨⟨t₀, ht₀, hHit0⟩, h1G⟩ | ⟨h0G, ⟨t₁, ht₁, hHit1⟩⟩
      · have hInT1 : n ∈ ZFSet.sep (fun m => ∃ t ∈ F₁, NSVBasicHit B t m) mStar :=
          hTr1 ▸ ZFSet.mem_sep.mpr ⟨hnm, h1G⟩
        obtain ⟨t₁, ht₁, hHit1⟩ := (ZFSet.mem_sep.mp hInT1).2
        exact hp'Sub (hBadZero₁ n (ZFSet.mem_sep.mpr
          ⟨hnW, i, F₀, F₁, hp1, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩))
      · have hInT0 : n ∈ ZFSet.sep (fun m => ∃ t ∈ F₀, NSVBasicHit B t m) mStar :=
          hTr0 ▸ ZFSet.mem_sep.mpr ⟨hnm, h0G⟩
        obtain ⟨t₀, ht₀, hHit0⟩ := (ZFSet.mem_sep.mp hInT0).2
        exact hp'Sub (hBadZero₁ n (ZFSet.mem_sep.mpr
          ⟨hnW, i, F₀, F₁, hp1, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩))
    · exact hp'Zeros n hnN hDom
  have hUnpack : ∀ t ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k → t ∈ nsvTriplesIn M Ci →
      ξ ∈ aleph1In M ∧ α ∈ aleph1In M ∧ k ∈ ZFSet.omega ∧ ξ ∈ α ∧
      ∀ β ∈ Ci, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α)) := fun t ξ α k htEq htCi => by
    obtain ⟨ξ', hξ', α', hα', k', hk', htEq', hlt, hNo⟩ := mem_nsvTriplesIn.mp htCi
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    exact ⟨hξ', hα', hk', hlt, hNo⟩
  have hDich : ∀ q H₀ H₁, (∀ η ∈ nsvOrdSupport M R q, η ∉ Δ → μ ∈ η) →
      ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ q → ∀ t ∈ H₀ ∪ H₁, ∀ ξ α k,
      t = ZFSet.pair (ZFSet.pair ξ α) k → t ∈ nsvTriplesIn M Ci →
      (ξ ∈ Δ ∧ α ∈ Δ) ∨ (ξ ∉ Δ ∧ α ∉ Δ ∧ μ ∈ ξ ∧ μ ∈ α) :=
    fun q H₀ H₁ hAb hp t htU ξ α k htEq htCi => by
      obtain ⟨hξ1, hα1, _, hξα, hNoCi⟩ := hUnpack t ξ α k htEq htCi
      have hξE : ξ ∈ nsvOrdSupport M R q :=
        ZFSet.mem_sep.mpr ⟨hξ1, i, hiR, H₀, H₁, hp, t, htU, ξ, α, k, htEq, Or.inl rfl⟩
      have hαE : α ∈ nsvOrdSupport M R q :=
        ZFSet.mem_sep.mpr ⟨hα1, i, hiR, H₀, H₁, hp, t, htU, ξ, α, k, htEq, Or.inr rfl⟩
      by_cases hξΔ : ξ ∈ Δ <;> by_cases hαΔ : α ∈ Δ
      · exact Or.inl ⟨hξΔ, hαΔ⟩
      · exact (hNoCi μ (hCiSub hμCStar) ⟨hΔLtμ ξ hξΔ, Or.inl (hAb α hαE hαΔ)⟩).elim
      · have h1 : α ∈ ξ := (h1Ord.mem hξ1).isTransitive _ (hAb ξ hξE hξΔ) (hΔLtμ α hαΔ)
        exact (ZFSet.mem_asymm hξα h1).elim
      · exact Or.inr ⟨hξΔ, hαΔ, hAb ξ hξE hξΔ, hAb α hαE hαΔ⟩
  -- Unified case-split on a pair `(t₁, t₂)` where `t₁` comes from `q₁` and `t₂` comes from `q₂`.
  have hOrderCross : ∀ t₁ ∈ F₀ ∪ F₁, ∀ t₂ ∈ G₀ ∪ G₁,
      ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ → t₁ ∈ nsvTriplesIn M Ci →
      ∀ ξ₂ α₂ k₂, t₂ = ZFSet.pair (ZFSet.pair ξ₂ α₂) k₂ → t₂ ∈ nsvTriplesIn M Ci →
      n ∈ nsvBasicSet B ξ₁ α₁ k₁ → n ∈ nsvBasicSet B ξ₂ α₂ k₂ →
      (ξ₁ ∈ Δ ∧ α₁ ∈ Δ ∧ ξ₂ ∈ Δ ∧ α₂ ∈ Δ) ∨ n ∈ NStar := by
    intro t₁ ht₁ t₂ ht₂ ξ₁ α₁ k₁ ht1Eq ht1Ci ξ₂ α₂ k₂ ht2Eq ht2Ci hm1 hm2
    obtain ⟨hξ₁1, hα₁1, _, _, _⟩ := hUnpack t₁ ξ₁ α₁ k₁ ht1Eq ht1Ci
    obtain ⟨hξ₂1, hα₂1, _, _, _⟩ := hUnpack t₂ ξ₂ α₂ k₂ ht2Eq ht2Ci
    have hξ₁E1 : ξ₁ ∈ nsvOrdSupport M R q₁ :=
      ZFSet.mem_sep.mpr ⟨hξ₁1, i, hiR, F₀, F₁, hp1, t₁, ht₁, ξ₁, α₁, k₁, ht1Eq, Or.inl rfl⟩
    have hα₁E1 : α₁ ∈ nsvOrdSupport M R q₁ :=
      ZFSet.mem_sep.mpr ⟨hα₁1, i, hiR, F₀, F₁, hp1, t₁, ht₁, ξ₁, α₁, k₁, ht1Eq, Or.inr rfl⟩
    have hξ₂E2 : ξ₂ ∈ nsvOrdSupport M R q₂ :=
      ZFSet.mem_sep.mpr ⟨hξ₂1, i, hiR, G₀, G₁, hp2, t₂, ht₂, ξ₂, α₂, k₂, ht2Eq, Or.inl rfl⟩
    have hα₂E2 : α₂ ∈ nsvOrdSupport M R q₂ :=
      ZFSet.mem_sep.mpr ⟨hα₂1, i, hiR, G₀, G₁, hp2, t₂, ht₂, ξ₂, α₂, k₂, ht2Eq, Or.inr rfl⟩
    have hD1 := hDich q₁ F₀ F₁ hAboveμ₁ hp1 t₁ ht₁ ξ₁ α₁ k₁ ht1Eq ht1Ci
    have hD2 := hDich q₂ G₀ G₁ hAboveμ₂ hp2 t₂ ht₂ ξ₂ α₂ k₂ ht2Eq ht2Ci
    rcases hD1 with ⟨hξ₁Δ, hα₁Δ⟩ | ⟨_, _, hμξ₁, _⟩ <;>
      rcases hD2 with ⟨hξ₂Δ, hα₂Δ⟩ | ⟨hξ₂N, _, _, _⟩
    · exact Or.inl ⟨hξ₁Δ, hα₁Δ, hξ₂Δ, hα₂Δ⟩
    · have hLt : α₁ ∈ ξ₂ :=
        (h1Ord.mem hξ₂1).isTransitive _ (hAboveν₂ ξ₂ hξ₂E2 hξ₂N) (hLtν₁ α₁ hα₁E1)
      exact Or.inr (hNStarBound α₁ (ZFSet.mem_union.mpr (Or.inl hα₁E1)) ξ₂
        (ZFSet.mem_union.mpr (Or.inr hξ₂E2)) hLt n hnW
        (nsvBasicSet_mem_iff.mp hm1).1 (nsvBasicSet_mem_iff.mp hm2).2.1)
    · have hLt : α₂ ∈ ξ₁ := (h1Ord.mem hξ₁1).isTransitive _ hμξ₁ (hΔLtμ α₂ hα₂Δ)
      exact Or.inr (hNStarBound α₂ (ZFSet.mem_union.mpr (Or.inr hα₂E2)) ξ₁
        (ZFSet.mem_union.mpr (Or.inl hξ₁E1)) hLt n hnW
        (nsvBasicSet_mem_iff.mp hm2).1 (nsvBasicSet_mem_iff.mp hm1).2.1)
    · have hLt : α₁ ∈ ξ₂ :=
        (h1Ord.mem hξ₂1).isTransitive _ (hAboveν₂ ξ₂ hξ₂E2 hξ₂N) (hLtν₁ α₁ hα₁E1)
      exact Or.inr (hNStarBound α₁ (ZFSet.mem_union.mpr (Or.inl hα₁E1)) ξ₂
        (ZFSet.mem_union.mpr (Or.inr hξ₂E2)) hLt n hnW
        (nsvBasicSet_mem_iff.mp hm1).1 (nsvBasicSet_mem_iff.mp hm2).2.1)
  rcases hDisj with ⟨t₀, ht₀F, t₁, ht₁G, ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩, ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩ |
      ⟨t₀, ht₀G, t₁, ht₁F, ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩, ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩
  · rcases hOrderCross t₀ (ZFSet.mem_union.mpr (Or.inl ht₀F)) t₁ (ZFSet.mem_union.mpr (Or.inr ht₁G))
        ξ₀ α₀ k₀ ht0Eq (hF0T ht₀F) ξ₁ α₁ k₁ ht1Eq (hG1T ht₁G) hm0 hm1 with
        ⟨_, _, hξ₁Δ, hα₁Δ⟩ | hnN
    · have hk₁W := (hUnpack t₁ ξ₁ α₁ k₁ ht1Eq (hG1T ht₁G)).2.2.1
      have ht₁F : t₁ ∈ F₁ := (ZFSet.mem_inter.mp (hLow1.symm ▸ ZFSet.mem_inter.mpr
        ⟨ht₁G, ht1Eq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁Δ, hα₁Δ⟩, hk₁W⟩⟩)).1
      exact hp'Sub (hBadZero₁ n (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, hp1, t₀, ht₀F, t₁, ht₁F,
        ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩, ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩))
    · exact hIfInNStar hnN (Or.inl ⟨⟨t₀, ht₀F, ξ₀, α₀, k₀, ht0Eq, hm0⟩,
        ⟨t₁, ht₁G, ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩)
  · rcases hOrderCross t₁ (ZFSet.mem_union.mpr (Or.inr ht₁F)) t₀ (ZFSet.mem_union.mpr (Or.inl ht₀G))
        ξ₁ α₁ k₁ ht1Eq (hF1T ht₁F) ξ₀ α₀ k₀ ht0Eq (hG0T ht₀G) hm1 hm0 with
        ⟨_, _, hξ₀Δ, hα₀Δ⟩ | hnN
    · have hk₀W := (hUnpack t₀ ξ₀ α₀ k₀ ht0Eq (hG0T ht₀G)).2.2.1
      have ht₀F : t₀ ∈ F₀ := (ZFSet.mem_inter.mp (hLow0.symm ▸ ZFSet.mem_inter.mpr
        ⟨ht₀G, ht0Eq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₀Δ, hα₀Δ⟩, hk₀W⟩⟩)).1
      exact hp'Sub (hBadZero₁ n (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, hp1, t₀, ht₀F, t₁, ht₁F,
        ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩, ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩))
    · exact hIfInNStar hnN (Or.inr ⟨⟨t₀, ht₀G, ξ₀, α₀, k₀, ht0Eq, hm0⟩,
        ⟨t₁, ht₁F, ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩)

/-- **Pure Ground-Model Combinatorics of NSV Lemma 2.2:**
given an increasing `ω₁`-tower `B` in `M`, an uncountable `W ⊆ ω₁^M` in `M`, a fixed Cohen
condition `pStar ∈ Add(ω, 1)`, and `qMap : W → nsvProdRaw M` in `M` such that every `n` in
`nsvBadSet B (qMap γ)` is forced to `0` by `pStar`, there exist distinct `γ₁, γ₂ ∈ W` and an
extension `p' ≤ pStar` in `Add(ω, 1)` forcing every `n ∈ nsvCrossBad B (qMap γ₁) (qMap γ₂)`
to `0`. -/
theorem nsv_lemma22_ground_combinatorics {B W pStar qMap : ZFSet.{u}}
    (hBM : B ∈ M) (hB : IsIncOmega1TowerIn M B)
    (hWM : W ∈ M) (hWUnc : ¬ IsCountableIn M W)
    (hpStar : pStar ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hqM : qMap ∈ M) (hqFunc : ZFSet.IsFunc W (nsvProdRaw M) qMap)
    (hBadZero : ∀ γ ∈ W, ∀ n ∈ nsvBadSet B (apply qMap γ), ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ pStar) :
    ∃ γ₁ ∈ W, ∃ γ₂ ∈ W, γ₁ ≠ γ₂ ∧
      ∃ p' ∈ (cohenPoset M (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P,
        pStar ⊆ p' ∧
        ∀ n ∈ nsvCrossBad B (apply qMap γ₁) (apply qMap γ₂),
          ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p' := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  -- Helper to restrict a function `f : A → C` in `M` to a subset `U ⊆ A` in `M`.
  have hRestr : ∀ {A C f U : ZFSet.{u}}, C ∈ M → f ∈ M → U ∈ M → U ⊆ A → ZFSet.IsFunc A C f →
      ∃ g ∈ M, ZFSet.IsFunc U C g ∧ ∀ γ ∈ U, apply g γ = apply f γ := by
    intro A C f U hCM hfM hUM hUS hfF
    let g := ZFSet.sep (fun pr => ∃ γ ∈ U, ∃ y ∈ C, pr = ZFSet.pair γ y) f
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ γ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair γ y) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
      have hD1 := hRaw.toDefinable1 (M := M) [U, C] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hfM
    have hgF : ZFSet.IsFunc U C g := by
      refine ⟨fun p hp => by
        obtain ⟨_, γ, hγ, y, hy, rfl⟩ := ZFSet.mem_sep.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hγ, hy⟩, fun γ hγ => ?_⟩
      obtain ⟨y, hγy, hU⟩ := hfF.2 γ (hUS hγ)
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hγy, γ, hγ, y, (ZFSet.pair_mem_prod.mp (hfF.1 hγy)).2, rfl⟩,
        fun y' hy' => hU y' (ZFSet.mem_sep.mp hy').1⟩
    refine ⟨g, hgM, hgF, fun γ hγ => (apply_eq_of_mem (isFunction_of_isFunc hfF)
      (ZFSet.mem_sep.mp (pair_apply_mem (isFunction_of_isFunc hgF)
        ((dom_eq_of_isFunc hgF).symm ▸ hγ))).1).symm⟩
  -- Step 1: Δ-system on `dom (qMap γ)`.
  obtain ⟨domMap, hDomMapM, hDomMapF, hDomEq⟩ := exists_dom_map hWM hqM hqFunc
  obtain ⟨W₁, hW₁M, hW₁Sub, hW₁Unc, R, hRM, hRFin, hRSub, hRDelta⟩ :=
    exists_uncountable_delta_subset hWM nsvProdIdx_mem hDomMapM hWUnc hDomMapF
  by_cases hRne : ∃ i, i ∈ R
  · obtain ⟨CStar, _, hCStarClub, hCStarSub⟩ := isClubIn_finInter hRSub hRFin hRne
    obtain ⟨q1, hq1M, hq1Func, hq1Eq⟩ := hRestr nsvProdRaw_mem hqM hW₁M hW₁Sub hqFunc
    have hRDom1 : ∀ γ ∈ W₁, R ⊆ dom (apply qMap γ) := fun γ hγ => by
      obtain ⟨γ', hγ', hne⟩ := exists_mem_ne_of_uncountable hW₁M hW₁Unc (γ₁ := γ)
      have hInter := hRDelta γ hγ γ' hγ' hne.symm
      rw [hDomEq γ (hW₁Sub hγ)] at hInter
      exact fun i hi => (ZFSet.mem_inter.mp (hInter ▸ hi)).1
    -- Step 2: Δ-system on ordinal supports `E(γ)` over `R`.
    obtain ⟨eMap, heMapM, heMapF, heEq⟩ := exists_ordSupport_map hW₁M hRM hq1M hRFin hq1Func
    obtain ⟨W₂, hW₂M, hW₂Sub, hW₂Unc, Δ, hΔM, hΔFin, hΔSub, hΔDelta⟩ :=
      exists_uncountable_delta_subset hW₁M h1M heMapM hW₁Unc heMapF
    obtain ⟨βΔ, hβΔ1, hβΔBound⟩ := exists_bound_of_isCountableIn_aleph1 hΔM hΔSub
      (isCountableIn_of_isFiniteIn hΔM hΔFin)
    obtain ⟨μ, hμCStar, hβΔμ⟩ := hCStarClub.2.1 βΔ hβΔ1
    have hμ1 : μ ∈ aleph1In M := hCStarClub.1 hμCStar
    have hΔLtμ : ∀ η ∈ Δ, η ∈ μ := fun η hη => (h1Ord.mem hμ1).isTransitive _ hβΔμ (hβΔBound η hη)
    -- Step 3: Thin `W₂` to `W₃` with petals above `μ`.
    obtain ⟨e2, he2M, he2Func, he2R⟩ := hRestr (nsvFinSubsetsIn_mem h1M) heMapM hW₂M hW₂Sub heMapF
    have he2Eq : ∀ γ ∈ W₂, apply e2 γ = nsvOrdSupport M R (apply qMap γ) := fun γ hγ => by
      rw [he2R γ hγ, heEq γ (hW₂Sub hγ), hq1Eq γ (hW₂Sub hγ)]
    have hΔDelta2 : ∀ γ₁ ∈ W₂, ∀ γ₂ ∈ W₂, γ₁ ≠ γ₂ → apply e2 γ₁ ∩ apply e2 γ₂ = Δ :=
      fun γ₁ h1 γ₂ h2 hne => by
        rw [he2R γ₁ h1, he2R γ₂ h2]; exact hΔDelta γ₁ h1 γ₂ h2 hne
    obtain ⟨hW₃M, hW₃Unc⟩ :=
      exists_uncountable_above_petal hW₂M he2M hΔM hμ1 hW₂Unc he2Func hΔDelta2
    let W₃ := ZFSet.sep (fun γ => ∀ η ∈ apply e2 γ, η ∉ Δ → μ ∈ η) W₂
    -- Step 4: Bound `dom pStar` by `mStar`, stabilize LOW parts and traces on `R`.
    obtain ⟨mStar, hmStarW, hmStarBound⟩ := exists_omega_bound_of_cohenCond hpStar
    obtain ⟨q3, hq3M, hq3Func, hq3Eq⟩ := hRestr nsvProdRaw_mem hqM hW₃M
      (fun _ h => hW₁Sub (hW₂Sub (ZFSet.mem_sep.mp h).1)) hqFunc
    obtain ⟨W₄, hW₄M, hW₄Sub, hW₄Unc, hStab⟩ := stabilize_on_root hW₃M hRM hq3M hBM hΔM hmStarW
      hW₃Unc hRFin hΔFin hq3Func
      (fun γ hγ => hq3Eq γ hγ ▸ hRDom1 γ (hW₂Sub (ZFSet.mem_sep.mp hγ).1))
    -- Step 5: Pick `γ₁ ∈ W₄`, `ν ∈ C*` above `E(γ₁)`, and `γ₂ ∈ W₄ \ {γ₁}` with petals above `ν`.
    obtain ⟨γ₁, hγ₁W₄, _⟩ := exists_mem_ne_of_uncountable hW₄M hW₄Unc (γ₁ := ∅)
    have hγ₁W₃ : γ₁ ∈ W₃ := hW₄Sub hγ₁W₄
    have hγ₁W₂ : γ₁ ∈ W₂ := (ZFSet.mem_sep.mp hγ₁W₃).1
    have hE₁Fin := (mem_nsvFinSubsetsIn h1M).mp (apply_mem_codomain he2Func hγ₁W₂)
    obtain ⟨β₁, hβ₁1, hβ₁Bound⟩ := exists_bound_of_isCountableIn_aleph1 hE₁Fin.1 hE₁Fin.2.1
      (isCountableIn_of_isFiniteIn hE₁Fin.1 hE₁Fin.2.2)
    obtain ⟨ν, hνCStar, hβ₁ν⟩ := hCStarClub.2.1 (β₁ ∪ μ) (by
      rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hβ₁1) (h1Ord.mem hμ1) with hlt | rfl | hgt
      · have hEq : β₁ ∪ μ = μ := ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_union.mp hx).elim
          (fun h => (h1Ord.mem hμ1).isTransitive _ hlt h) id,
          fun hx => ZFSet.mem_union.mpr (Or.inr hx)⟩
        rw [hEq]; exact hμ1
      · have hEq : β₁ ∪ β₁ = β₁ := ZFSet.ext fun x => by simp
        rw [hEq]; exact hβ₁1
      · have hEq : β₁ ∪ μ = β₁ := ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_union.mp hx).elim
          id (fun h => (h1Ord.mem hβ₁1).isTransitive _ hgt h),
          fun hx => ZFSet.mem_union.mpr (Or.inl hx)⟩
        rw [hEq]; exact hβ₁1)
    have hν1 : ν ∈ aleph1In M := hCStarClub.1 hνCStar
    obtain ⟨e4, he4M, he4Func, he4R⟩ := hRestr (nsvFinSubsetsIn_mem h1M) he2M hW₄M
      (fun _ h => (ZFSet.mem_sep.mp (hW₄Sub h)).1) he2Func
    have hΔDelta4 : ∀ a ∈ W₄, ∀ b ∈ W₄, a ≠ b → apply e4 a ∩ apply e4 b = Δ :=
      fun a ha b hb hne => by
        rw [he4R a ha, he4R b hb]
        exact hΔDelta2 a (ZFSet.mem_sep.mp (hW₄Sub ha)).1 b (ZFSet.mem_sep.mp (hW₄Sub hb)).1 hne
    obtain ⟨hW₅M, hW₅Unc⟩ :=
      exists_uncountable_above_petal hW₄M he4M hΔM hν1 hW₄Unc he4Func hΔDelta4
    obtain ⟨γ₂, hγ₂W₅, hγ₂ne⟩ := exists_mem_ne_of_uncountable hW₅M hW₅Unc (γ₁ := γ₁)
    obtain ⟨hγ₂W₄, hγ₂Aboveν⟩ := ZFSet.mem_sep.mp hγ₂W₅
    have hγ₂W₃ : γ₂ ∈ W₃ := hW₄Sub hγ₂W₄
    have hγ₂W₂ : γ₂ ∈ W₂ := (ZFSet.mem_sep.mp hγ₂W₃).1
    have hγ₁W : γ₁ ∈ W := hW₁Sub (hW₂Sub hγ₁W₂)
    have hγ₂W : γ₂ ∈ W := hW₁Sub (hW₂Sub hγ₂W₂)
    -- Step 6: Bound all cross-pairs on `E(γ₁) ∪ E(γ₂)` and extend `pStar`.
    have hE₂Fin := (mem_nsvFinSubsetsIn h1M).mp (apply_mem_codomain he2Func hγ₂W₂)
    have hE12Sub : nsvOrdSupport M R (apply qMap γ₁) ∪ nsvOrdSupport M R (apply qMap γ₂) ⊆
        aleph1In M := fun x hx => (ZFSet.mem_union.mp hx).elim
      (fun h => hE₁Fin.2.1 (he2Eq γ₁ hγ₁W₂ ▸ h)) (fun h => hE₂Fin.2.1 (he2Eq γ₂ hγ₂W₂ ▸ h))
    have hE12Fin : IsFiniteIn M
        (nsvOrdSupport M R (apply qMap γ₁) ∪ nsvOrdSupport M R (apply qMap γ₂)) := by
      rw [← he2Eq γ₁ hγ₁W₂, ← he2Eq γ₂ hγ₂W₂]
      exact isFiniteIn_union hE₁Fin.1 hE₂Fin.1 hE₁Fin.2.2 hE₂Fin.2.2
    obtain ⟨NStar, hNStarW, hNStarBound⟩ := exists_omega_bound_of_fin_ord_pairs hB hE12Sub hE12Fin
    obtain ⟨p', hp'P, hp'Sub, hp'Zeros⟩ := cohenCond_extend_zeros hpStar hNStarW
    refine ⟨γ₁, hγ₁W, γ₂, hγ₂W, hγ₂ne.symm, p', hp'P, hp'Sub,
      nsv_lemma22_verify_cross hRSub hCStarSub hμCStar hΔLtμ h1Ord
        (apply_mem_codomain hqFunc hγ₁W) (apply_mem_codomain hqFunc hγ₂W)
        (by rw [← hDomEq γ₁ hγ₁W, ← hDomEq γ₂ hγ₂W]
            exact hRDelta γ₁ (hW₂Sub hγ₁W₂) γ₂ (hW₂Sub hγ₂W₂) hγ₂ne.symm)
        (fun η hη => (ZFSet.mem_sep.mp hγ₁W₃).2 η (he2Eq γ₁ hγ₁W₂ ▸ hη))
        (fun η hη => (ZFSet.mem_sep.mp hγ₂W₃).2 η (he2Eq γ₂ hγ₂W₂ ▸ hη))
        (fun η hη => (h1Ord.mem hν1).isTransitive _ hβ₁ν
          (ZFSet.mem_union.mpr (Or.inl (hβ₁Bound η (he2Eq γ₁ hγ₁W₂ ▸ hη)))))
        (fun η hη => hγ₂Aboveν η ((he4R γ₂ hγ₂W₄).trans (he2Eq γ₂ hγ₂W₂) ▸ hη))
        (fun i hiR F₀ F₁ G₀ G₁ hp1 hp2 => hStab γ₁ hγ₁W₄ γ₂ hγ₂W₄ i hiR F₀ F₁ G₀ G₁
          (hq3Eq γ₁ hγ₁W₃ ▸ hp1) (hq3Eq γ₂ hγ₂W₃ ▸ hp2))
        hmStarBound hNStarBound (hBadZero γ₁ hγ₁W) hp'Sub hp'Zeros⟩
  · obtain ⟨γ₁, hγ₁W₁, _⟩ := exists_mem_ne_of_uncountable hW₁M hW₁Unc (γ₁ := ∅)
    obtain ⟨γ₂, hγ₂W₁, hγ₂ne⟩ := exists_mem_ne_of_uncountable hW₁M hW₁Unc (γ₁ := γ₁)
    refine ⟨γ₁, hW₁Sub hγ₁W₁, γ₂, hW₁Sub hγ₂W₁, hγ₂ne.symm, pStar, hpStar,
      fun _ h => h, fun n hn => ?_⟩
    obtain ⟨_, i, _, _, _, _, hp1, hp2, _⟩ := ZFSet.mem_sep.mp hn
    have hiR : i ∈ R := by
      have hInter := hRDelta γ₁ hγ₁W₁ γ₂ hγ₂W₁ hγ₂ne.symm
      rw [hDomEq γ₁ (hW₁Sub hγ₁W₁), hDomEq γ₂ (hW₁Sub hγ₂W₁)] at hInter
      exact hInter ▸ ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨_, hp1⟩, mem_dom.mpr ⟨_, hp2⟩⟩
    exact (hRne ⟨i, hiR⟩).elim

end NSVGroundCombinatorics

section NSVLemma22CCC

/-- Definability of `q ⊩* (check x, check y) ∈ τ` in `M`. -/
private theorem nsv_definable3_forcesPairMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hOp := definable3_opairName (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) := by
    have h := (hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
    exact h.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cx ∈ M, cx = check poset.one (ρ 1) ∧
      ∃ cy ∈ M, cy = check poset.one (ρ 2) ∧
      ∃ op ∈ M, op = opairName poset.one cx cy ∧
      ForcesMem poset (ρ 0) op τ) :=
    (DefinablePred.ex
      ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((hCk.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hOp.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
                (hFMτ.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, hF⟩ => by
      subst h1; subst h2; subst h3; exact hF, fun hF => ?_⟩
  have hcxM := check_mem poset.one_mem (hρ 1)
  have hcyM := check_mem poset.one_mem (hρ 2)
  exact ⟨_, hcxM, rfl, _, hcyM, rfl, _, opairName_mem poset.one_mem hcxM hcyM, rfl, hF⟩

/-- Formula asserting `∃ p ∈ v_gSet, ZFSet.pair (ZFSet.pair v_z0 v_n) v_one ∈ p`. -/
private def ZFFormula.nsvInCohenF (gSet z0 one n : ℕ) : ZFFormula :=
  bex gSet (bex 0 (bex 0 (bex 0
    (.and (isPair 0 (one + 4) 2) (isPair (z0 + 4) (n + 4) 0)))))

private theorem realize_nsvInCohenF {M : Set ZFSet.{u}} [TransitiveModel M]
    {gSet z0 one n : ℕ} {ρ : ℕ → ZFSet.{u}} (hgM : ρ gSet ∈ M) :
    Realize M (ZFFormula.nsvInCohenF gSet z0 one n) ρ ↔
      ∃ p ∈ ρ gSet, ZFSet.pair (ZFSet.pair (ρ z0) (ρ n)) (ρ one) ∈ p := by
  have hT := TransitiveModel.trans (M := M)
  rw [ZFFormula.nsvInCohenF, realize_bex_of_transitive hT hgM]
  refine exists_congr fun p => and_congr_right fun hp => ?_
  have hpM : p ∈ M := hT hgM hp
  rw [realize_bex_of_transitive hT hpM]
  constructor
  · rintro ⟨pr, hpr, h1⟩
    have hprM := hT hpM hpr
    rw [realize_bex_of_transitive hT hprM] at h1
    obtain ⟨x, hx, h2⟩ := h1
    have hxM := hT hprM hx
    rw [realize_bex_of_transitive hT hxM] at h2
    obtain ⟨u, hu, h3⟩ := h2
    rw [realize_and, realize_isPair hT (by simpa using hprM),
      realize_isPair hT (hT hxM hu)] at h3
    simp only [envCons_zero, envCons_succ] at h3
    exact h3.2 ▸ h3.1 ▸ hpr
  · intro hMem
    refine ⟨ZFSet.pair (ZFSet.pair (ρ z0) (ρ n)) (ρ one), hMem, ?_⟩
    have hprM := hT hpM hMem
    rw [realize_bex_of_transitive hT hprM]
    refine ⟨{ZFSet.pair (ρ z0) (ρ n)}, ZFSet.mem_pair.mpr (Or.inl rfl), ?_⟩
    have hxM := hT hprM (ZFSet.mem_pair.mpr (Or.inl rfl))
    rw [realize_bex_of_transitive hT hxM]
    refine ⟨ZFSet.pair (ρ z0) (ρ n), ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_and, realize_isPair hT (by simpa using hprM),
      realize_isPair hT (hT hxM (ZFSet.mem_singleton.mpr rfl))]
    exact ⟨rfl, rfl⟩

/-- Formula asserting `ZFSet.pair (ZFSet.pair v_x v_y) v_z ∈ v_f`. -/
private def ZFFormula.nsvPairPairMemF (x y z f : ℕ) : ZFFormula :=
  bex f (bex 0 (bex 0 (.and (isPair 0 (z + 3) 2) (isPair (x + 3) (y + 3) 0))))

private theorem realize_nsvPairPairMemF {M : Set ZFSet.{u}} [TransitiveModel M]
    {x y z f : ℕ} {ρ : ℕ → ZFSet.{u}} (hfM : ρ f ∈ M) :
    Realize M (ZFFormula.nsvPairPairMemF x y z f) ρ ↔
      ZFSet.pair (ZFSet.pair (ρ x) (ρ y)) (ρ z) ∈ ρ f := by
  have hT := TransitiveModel.trans (M := M)
  rw [ZFFormula.nsvPairPairMemF, realize_bex_of_transitive hT hfM]
  constructor
  · rintro ⟨pr, hpr, h1⟩
    have hprM := hT hfM hpr
    rw [realize_bex_of_transitive hT hprM] at h1
    obtain ⟨w, hw, h2⟩ := h1
    have hwM := hT hprM hw
    rw [realize_bex_of_transitive hT hwM] at h2
    obtain ⟨u, hu, h3⟩ := h2
    rw [realize_and, realize_isPair hT (by simpa using hprM),
      realize_isPair hT (hT hwM hu)] at h3
    simp only [envCons_zero, envCons_succ] at h3
    exact h3.2 ▸ h3.1 ▸ hpr
  · intro hMem
    refine ⟨ZFSet.pair (ZFSet.pair (ρ x) (ρ y)) (ρ z), hMem, ?_⟩
    have hprM := hT hfM hMem
    rw [realize_bex_of_transitive hT hprM]
    refine ⟨{ZFSet.pair (ρ x) (ρ y)}, ZFSet.mem_pair.mpr (Or.inl rfl), ?_⟩
    have hwM := hT hprM (ZFSet.mem_pair.mpr (Or.inl rfl))
    rw [realize_bex_of_transitive hT hwM]
    refine ⟨ZFSet.pair (ρ x) (ρ y), ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_and, realize_isPair hT (by simpa using hprM),
      realize_isPair hT (hT hwM (ZFSet.mem_singleton.mpr rfl))]
    exact ⟨rfl, rfl⟩

/-- First-order formula expressing that `v₀` is a function `v₁ → v₂` whose values lie in `ℚ.P`
(disjoint from `v₅`'s Cohen real via `v₃`) and are pairwise incompatible (via `v₄`).
Variables: `0=f, 1=ω₁, 2=Raw, 3=badMap, 4=crossMap, 5=GSet, 6=∅, 7=1, 8=PW`. -/
private def ZFFormula.nsvAntiF : ZFFormula :=
  .and (isFunc 1 2 0)
    (.and
      (ball 1 (ball 3 (.imp (pairMemF 1 0 2)
        (ball 10 (.imp (pairMemF 1 0 6) (ball 0 (.not (nsvInCohenF 9 10 11 0))))))))
      (ball 1 (ball 2 (.imp (.not (.eq 1 0))
        (ball 4 (ball 5 (.imp (.and (pairMemF 3 1 4) (pairMemF 2 0 4))
          (bex 12 (.and (nsvPairPairMemF 2 1 0 9) (bex 0 (nsvInCohenF 11 12 13 0)))))))))))

private theorem realize_nsvAntiF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (h0 : ρ 0 ∈ M) (h1 : ρ 1 ∈ M) (h2 : ρ 2 ∈ M)
    (h3 : ρ 3 ∈ M) (h4 : ρ 4 ∈ M) (h5 : ρ 5 ∈ M) (h8 : ρ 8 ∈ M) :
    Realize M ZFFormula.nsvAntiF ρ ↔
      ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
      (∀ γ ∈ ρ 1, ∀ q ∈ ρ 2, ZFSet.pair γ q ∈ ρ 0 →
        ∀ S ∈ ρ 8, ZFSet.pair q S ∈ ρ 3 →
          ∀ n ∈ S, ¬ ∃ p ∈ ρ 5, ZFSet.pair (ZFSet.pair (ρ 6) n) (ρ 7) ∈ p) ∧
      (∀ γ₁ ∈ ρ 1, ∀ γ₂ ∈ ρ 1, γ₁ ≠ γ₂ → ∀ q₁ ∈ ρ 2, ∀ q₂ ∈ ρ 2,
        ZFSet.pair γ₁ q₁ ∈ ρ 0 ∧ ZFSet.pair γ₂ q₂ ∈ ρ 0 →
        ∃ S ∈ ρ 8, ZFSet.pair (ZFSet.pair q₁ q₂) S ∈ ρ 4 ∧
          ∃ n ∈ S, ∃ p ∈ ρ 5, ZFSet.pair (ZFSet.pair (ρ 6) n) (ρ 7) ∈ p) := by
  have hT := TransitiveModel.trans (M := M)
  rw [ZFFormula.nsvAntiF, realize_and, realize_and, realize_isFunc hT h1 h2 h0]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT h1]
    refine forall_congr' fun γ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using h2)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using h0)]
    refine imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using h8)]
    refine forall_congr' fun S => imp_congr_right fun hS => ?_
    rw [realize_imp, realize_pairMemF (by simpa using h3)]
    refine imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (hT h8 hS)]
    refine forall_congr' fun n => imp_congr_right fun _ => ?_
    rw [realize_not, realize_nsvInCohenF (by simpa using h5)]
    simp only [envCons_zero, envCons_succ]
  · rw [realize_ball_of_transitive hT h1]
    refine forall_congr' fun γ₁ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using h1)]
    refine forall_congr' fun γ₂ => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_not, realize_eq]
    refine imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using h2)]
    refine forall_congr' fun q₁ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using h2)]
    refine forall_congr' fun q₂ => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_and, realize_pairMemF (by simpa using h0),
      realize_pairMemF (by simpa using h0)]
    refine imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using h8)]
    refine exists_congr fun S => and_congr_right fun hS => ?_
    rw [realize_and, realize_nsvPairPairMemF (by simpa using h4),
      realize_bex_of_transitive hT (hT h8 hS)]
    refine and_congr_right fun _ => exists_congr fun n => and_congr_right fun _ => ?_
    rw [realize_nsvInCohenF (by simpa using h5)]
    simp only [envCons_zero, envCons_succ]

/-- Helper: `cohenPoset M (zfNat 1)` is countable in `M`. -/
private theorem cohenPoset_one_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M] :
    IsCountableIn M (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P := by
  have h1NatM : zfNat.{u} 1 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  let poset := cohenPoset M (zfNat 1) h1NatM
  have hDomCnt : IsCountableIn M (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) :=
    isCountableIn_prod h1NatM TransitiveModel.omega_mem
      (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1)) isCountableIn_omega
  have hProdCnt : IsCountableIn M
      (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
    isCountableIn_prod (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2M hDomCnt
      (isCountableIn_of_isFiniteIn h2M (isFiniteIn_zfNat 2))
  have hSub : poset.P ⊆
      nsvFinSubsetsIn M (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
    fun p hp => by
      obtain ⟨hpM, hpS, hpFn, k, e, heM, heBij⟩ := (mem_finPartialFunsIn
        (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2M).mp hp
      refine (mem_nsvFinSubsetsIn (TransitiveModel.prod_mem
        (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2M)).mpr ⟨hpM, hpS, ?_⟩
      refine isFiniteIn_of_hasInjectionIn_zfNat (k := k) hpM ?_
      let g := ZFSet.sep (fun pair => ∃ pr ∈ p, ∃ j ∈ zfNat k,
          pair = ZFSet.pair pr j ∧ ∃ x y, pr = ZFSet.pair x y ∧ ZFSet.pair j x ∈ e)
        (ZFSet.prod p (zfNat k))
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ pr ∈ ρ 1, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair pr j ∧
              ∃ x y, pr = ZFSet.pair x y ∧ ZFSet.pair j x ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex_pair 1 (PureDelta0.pair_mem 2 1 7))))
        have hD1 := hRaw.toDefinable1 (M := M) [p, zfNat k, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hpM
          · exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
          · exact heM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hpM
              (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)))
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun pr₁ _ pr₂ _ j _ h1 h2 => ?_⟩
      · obtain ⟨x, y, rfl⟩ := hpFn.1 pr hpr
        obtain ⟨j, hj, hjx⟩ := heBij.2.2 x (mem_dom.mpr ⟨y, hpr⟩)
        refine ⟨j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hj⟩, _, hpr, j, hj, rfl,
          x, y, rfl, hjx⟩, fun j' hj' => ?_⟩
        obtain ⟨_, _, _, _, hj'k, hEq, x', y', hprEq, hj'x'⟩ := ZFSet.mem_sep.mp hj'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hprEq
        exact heBij.1.2 j' hj'k j hj x (mem_dom.mpr ⟨y, hpr⟩) hj'x' hjx
      · obtain ⟨_, _, h1p, _, _, hEq1, x₁, y₁, rfl, hjx₁⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, h2p, _, _, hEq2, x₂, y₂, rfl, hjx₂⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        have hxEq : x₁ = x₂ := (isFunction_of_isFunc heBij.1.1).2 j x₁ x₂ hjx₁ hjx₂
        subst hxEq
        rw [hpFn.2 x₁ y₁ y₂ h1p h2p]
  have hProdM : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈ M :=
    TransitiveModel.prod_mem (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2M
  exact isCountableIn_of_hasInjectionIn poset.P_mem (nsvFinSubsetsIn_mem hProdM)
    (hasInjectionIn_of_subset poset.P_mem hSub)
    (isCountableIn_nsvFinSubsetsIn hProdM hProdCnt)

/-- Helper: given `pStar ∈ Add(ω, 1)` and `n ∈ ω` with `((0, n), 0) ∉ pStar`, there exists an
extension `pExt ≤ pStar` in `Add(ω, 1)` containing `((0, n), 1)`. -/
private theorem cohenCond_exists_one_ext {M : Set ZFSet.{u}} [TransitiveModel M]
    {pStar n : ZFSet.{u}}
    (hpStarP : pStar ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hnW : n ∈ ZFSet.omega) (hNot0 : ZFSet.pair (ZFSet.pair ∅ n) ∅ ∉ pStar) :
    ∃ pExt ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P,
      (cohenPoset M (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).Le pExt pStar ∧
      ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ pExt := by
  have h1NatM : zfNat.{u} 1 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M (zfNat 1) h1NatM
  obtain ⟨hpM, hpS, hpFn, hpFin⟩ := (mem_cohenPoset_P h1NatM).mp hpStarP
  by_cases hDom : ZFSet.pair ∅ n ∈ dom pStar
  · obtain ⟨b, hnb⟩ := mem_dom.mp hDom
    have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hpS hnb)).2
    rcases ZFSet.mem_insert_iff.mp hb2 with rfl | hb1
    · exact ⟨pStar, hpStarP, poset.le_refl pStar hpStarP, hnb⟩
    · rcases ZFSet.mem_insert_iff.mp hb1 with rfl | hEmp
      · exact (hNot0 hnb).elim
      · exact (ZFSet.notMem_empty _ hEmp).elim
  · let i := ZFSet.pair (∅ : ZFSet.{u}) n
    change i ∉ dom pStar at hDom
    let pExt := insert (ZFSet.pair i (zfNat 1)) pStar
    have hiM : i ∈ M := TransitiveModel.pair_mem (TransitiveModel.empty_mem M)
      (TransitiveModel.trans TransitiveModel.omega_mem hnW)
    have hpExtM : pExt ∈ M :=
      TransitiveModel.insert_mem (TransitiveModel.pair_mem hiM h1NatM) hpM
    have hDomExt : dom pExt = insert i (dom pStar) := ZFSet.ext fun x => by
      simp only [pExt, mem_dom, ZFSet.mem_insert_iff]
      constructor
      · rintro ⟨v, hEq | h'⟩
        · exact Or.inl (ZFSet.pair_inj.mp hEq).1
        · exact Or.inr ⟨v, h'⟩
      · rintro (rfl | ⟨v, h'⟩)
        · exact ⟨zfNat 1, Or.inl rfl⟩
        · exact ⟨v, Or.inr h'⟩
    have hpExtFn : IsFunction pExt := ⟨fun pr hpr => (ZFSet.mem_insert_iff.mp hpr).elim
        (fun e => ⟨i, zfNat 1, e⟩) (hpFn.1 pr), fun x v₁ v₂ h1 h2 => by
      rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2'
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · exact (hDom ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨v₂, h2'⟩)).elim
      · exact (hDom ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨v₁, h1'⟩)).elim
      · exact hpFn.2 x v₁ v₂ h1' h2'⟩
    have hpExtP : pExt ∈ poset.P := (mem_cohenPoset_P h1NatM).mpr ⟨hpExtM,
      fun pr hpr => (ZFSet.mem_insert_iff.mp hpr).elim
        (fun e => e ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_insert _ _, hnW⟩, ZFSet.mem_insert _ _⟩) (fun h => hpS h),
      hpExtFn, hDomExt ▸ isFiniteIn_insert hiM (dom_mem hpM) hpFin⟩
    exact ⟨pExt, hpExtP, (cohenPoset_le_iff h1NatM).mpr
      ⟨hpExtP, hpStarP, fun _ h => ZFSet.mem_insert_of_mem _ h⟩, ZFSet.mem_insert _ _⟩

/-- Helper: build `choiceF : ω₁^{M₀} → poset.P × nsvProdRaw M₀` in `M₀` choosing for each `γ`
a pair `(p, q)` with `p ≤ p₀` and `p ⊩* (check γ, check q) ∈ τf`. -/
private theorem nsv_extract_choiceF (M₀ : CTM.{u}) {p₀ τf : ZFSet.{u}}
    (hp₀ : p₀ ∈ (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hτM : τf ∈ M₀.carrier) (hτN : IsName (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))).P τf)
    (hFuncAll : ∀ H : Set ZFSet.{u},
      IsGeneric (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) H →
      p₀ ∈ H → ZFSet.IsFunc (aleph1In M₀.carrier) (nsvProdRaw M₀.carrier) (val H τf)) :
    let poset := cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))
    ∃ choiceF ∈ M₀.carrier,
      ZFSet.IsFunc (aleph1In M₀.carrier) (ZFSet.prod poset.P (nsvProdRaw M₀.carrier)) choiceF ∧
      ∀ γ ∈ aleph1In M₀.carrier, ∀ p q, ZFSet.pair γ (ZFSet.pair p q) ∈ choiceF →
        poset.Le p p₀ ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf := by
  have : TransitiveModel M₀.carrier := M₀.model
  have hT := TransitiveModel.trans (M := M₀.carrier)
  have hNe := TransitiveModel.nonempty (M := M₀.carrier)
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have h1M : aleph1In M₀.carrier ∈ M₀.carrier := aleph1In_mem
  have hRawM : nsvProdRaw M₀.carrier ∈ M₀.carrier := nsvProdRaw_mem
  have hp₀M : p₀ ∈ M₀.carrier := TransitiveModel.trans poset.P_mem hp₀
  let Cands := ZFSet.prod poset.P (nsvProdRaw M₀.carrier)
  have hCandsM : Cands ∈ M₀.carrier := TransitiveModel.prod_mem poset.P_mem hRawM
  obtain ⟨θ, hθM, hθOrd, enum, henumM, henumFunc, henumSurj⟩ := TransitiveModel.choice hCandsM
  have hFM3 := nsv_definable3_forcesPairMem poset hτM
  have hPairMem3 : DefinablePred M₀.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
    (Delta0Pred.bex hT 2 (Delta0Pred.isPair hT hNe 1 2 0)).toDefinable.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨z, hz, hEq⟩ => hEq ▸ hz, fun h => ⟨ZFSet.pair (ρ 0) (ρ 1), h, rfl⟩⟩
  have hGoodDef : Definable2 M₀.carrier (fun γ pr =>
      ∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
        ZFSet.pair p p₀ ∈ poset.le ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf) := by
    have hLeP : DefinablePred M₀.carrier (fun ρ => ZFSet.pair (ρ 0) p₀ ∈ poset.le) :=
      (((hPairMem3.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).spec hp₀M).spec
        poset.le_mem).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP0 : DefinablePred M₀.carrier (fun ρ =>
        ∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, ρ 1 = ZFSet.pair p q ∧
          ZFSet.pair p p₀ ∈ poset.le ∧
          ForcesMem poset p
            (opairName poset.one (check poset.one (ρ 0)) (check poset.one q)) τf) :=
      DefinablePred.bex_const hT poset.P_mem
        (DefinablePred.bex_const hT hRawM
          ((Delta0Pred.isPair hT hNe 1 0 3).toDefinable.and
            ((hLeP.reindex (fun | 0 => 1 | n => n)).and
              (hFM3.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))))
    exact hP0.of_iff fun _ _ => Iff.rfl
  let choiceF := ZFSet.sep (fun pair => ∃ γ ∈ aleph1In M₀.carrier, ∃ pr ∈ Cands,
      pair = ZFSet.pair γ pr ∧
      (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
        ZFSet.pair p p₀ ∈ poset.le ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ pr ∈ enum ∧ ∀ ξ' ∈ ξ, ∀ pr' ∈ Cands, ZFSet.pair ξ' pr' ∈ enum →
        ¬ (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr' = ZFSet.pair p q ∧
          ZFSet.pair p p₀ ∈ poset.le ∧
          ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf))
    (ZFSet.prod (aleph1In M₀.carrier) Cands)
  have hChoiceM : choiceF ∈ M₀.carrier := by
    have hEn : DefinablePred M₀.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ enum) :=
      ((hPairMem3.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec henumM).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD1 : Definable1 M₀.carrier (fun pair => ∃ γ ∈ aleph1In M₀.carrier, ∃ pr ∈ Cands,
        pair = ZFSet.pair γ pr ∧
        (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
          ZFSet.pair p p₀ ∈ poset.le ∧
          ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ pr ∈ enum ∧ ∀ ξ' ∈ ξ, ∀ pr' ∈ Cands, ZFSet.pair ξ' pr' ∈ enum →
          ¬ (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr' = ZFSet.pair p q ∧
            ZFSet.pair p p₀ ∈ poset.le ∧
            ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf)) :=
      (DefinablePred.bex_const hT h1M (DefinablePred.bex_const hT hCandsM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hGoodDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.bex_const hT hθM
              ((hEn.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and
                (DefinablePred.ball hT 0
                  (DefinablePred.ball_const hT hCandsM
                    ((hEn.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
                      ((hGoodDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not)))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem h1M hCandsM)
  have hChoiceFunc : ZFSet.IsFunc (aleph1In M₀.carrier) Cands choiceF := by
    refine ⟨ZFSet.sep_subset, fun γ hγ1 => ?_⟩
    have hEx : ∃ pr ∈ Cands, ∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
        ZFSet.pair p p₀ ∈ poset.le ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf := by
      obtain ⟨H, hH, hp₀H⟩ := exists_generic M₀ poset hp₀
      obtain ⟨q, hγq, _⟩ := (hFuncAll H hH hp₀H).2 γ hγ1
      have hqR : q ∈ nsvProdRaw M₀.carrier :=
        (ZFSet.pair_mem_prod.mp ((hFuncAll H hH hp₀H).1 hγq)).2
      have hVal : val H (opairName poset.one (check poset.one γ) (check poset.one q)) ∈
          val H τf := by
        rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem]
      obtain ⟨r, hrH, hrF⟩ := (truth_mem hH
        (opairName_mem poset.one_mem (check_mem poset.one_mem (hT h1M hγ1))
          (check_mem poset.one_mem (hT hRawM hqR)))
        hτM (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P γ)
          (isName_check poset.one_mem_P q)) hτN).mp hVal
      obtain ⟨p, hpH, hpp₀, hpr⟩ := hH.directed hp₀H hrH
      exact ⟨ZFSet.pair p q, ZFSet.pair_mem_prod.mpr ⟨hH.subset hpH, hqR⟩,
        p, hH.subset hpH, q, hqR, rfl, hpp₀, hrF.mono hpr⟩
    let S : Set Ordinal.{u} := { o | ∃ ξ ∈ θ, o = ξ.rank ∧ ∃ pr ∈ Cands, ZFSet.pair ξ pr ∈ enum ∧
      ∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
        ZFSet.pair p p₀ ∈ poset.le ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf }
    have hSne : S.Nonempty := by
      obtain ⟨pr, hprC, hG⟩ := hEx; obtain ⟨ξ, hξθ, hξpr⟩ := henumSurj pr hprC
      exact ⟨ξ.rank, ξ, hξθ, rfl, pr, hprC, hξpr, hG⟩
    obtain ⟨ξ₀, hξ₀θ, hξ₀r, pr₀, hpr₀C, hξ₀pr₀, hG₀⟩ := WellFounded.min_mem
      (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ ξ' ∈ ξ₀, ∀ pr' ∈ Cands, ZFSet.pair ξ' pr' ∈ enum →
        ¬ (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr' = ZFSet.pair p q ∧
          ZFSet.pair p p₀ ∈ poset.le ∧
          ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf) :=
      fun ξ' hξ' pr' hpr'C hξ'pr' hG' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ', hθOrd.isTransitive _ hξ₀θ hξ', rfl, pr', hpr'C, hξ'pr', hG'⟩
          (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨pr₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ1, hpr₀C⟩, γ, hγ1, pr₀, hpr₀C, rfl,
      hG₀, ξ₀, hξ₀θ, hξ₀pr₀, hMin⟩, fun pr₁ hpr₁ => ?_⟩
    obtain ⟨hpr₁P, _, _, _, _, hpEq, hG₁, ξ₁, hξ₁θ, hξ₁pr₁, hMin₁⟩ := ZFSet.mem_sep.mp hpr₁
    have hpr₁C : pr₁ ∈ Cands := (ZFSet.pair_mem_prod.mp hpr₁P).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    have hξEq : ξ₁ = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₀θ) with hlt | heq | hgt
      · exact (hMin ξ₁ hlt pr₁ hpr₁C hξ₁pr₁ hG₁).elim
      · exact heq
      · exact (hMin₁ ξ₀ hgt pr₀ hpr₀C hξ₀pr₀ hG₀).elim
    exact (isFunction_of_isFunc henumFunc).2 ξ₀ pr₁ pr₀ (hξEq ▸ hξ₁pr₁) hξ₀pr₀
  refine ⟨choiceF, hChoiceM, hChoiceFunc, fun γ _ p q hγc => ?_⟩
  obtain ⟨_, _, _, _, _, hcEq, ⟨p', _, q', _, hprEq, hLe, hForc⟩, _⟩ := ZFSet.mem_sep.mp hγc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcEq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hprEq
  exact ⟨hLe, hForc⟩

/-- Helper: given `p₀ ∈ Add(ω, 1)` forcing `τ_f : ω₁ → nsvProdRaw M₀`, extract a single condition
`pStar ≤ p₀`, an uncountable `W ⊆ ω₁^{M₀}`, and `qMap : W → nsvProdRaw M₀` in `M₀` such that
`pStar ⊩ (check γ, check (qMap γ)) ∈ τ_f` for all `γ ∈ W`. -/
private theorem nsv_extract_forced_pairs (M₀ : CTM.{u})
    {p₀ τf : ZFSet.{u}}
    (hp₀ : p₀ ∈ (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hτM : τf ∈ M₀.carrier) (hτN : IsName (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))).P τf)
    (hFuncAll : ∀ H : Set ZFSet.{u},
      IsGeneric (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) H →
      p₀ ∈ H → ZFSet.IsFunc (aleph1In M₀.carrier) (nsvProdRaw M₀.carrier) (val H τf)) :
    let poset := cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))
    ∃ pStar ∈ poset.P, poset.Le pStar p₀ ∧
      ∃ W ∈ M₀.carrier, W ⊆ aleph1In M₀.carrier ∧ ¬ IsCountableIn M₀.carrier W ∧
      ∃ qMap ∈ M₀.carrier, ZFSet.IsFunc W (nsvProdRaw M₀.carrier) qMap ∧
        ∀ γ ∈ W, ForcesMem poset pStar
          (opairName poset.one (check poset.one γ) (check poset.one (apply qMap γ))) τf := by
  have : TransitiveModel M₀.carrier := M₀.model
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have h1M : aleph1In M₀.carrier ∈ M₀.carrier := aleph1In_mem
  have hRawM : nsvProdRaw M₀.carrier ∈ M₀.carrier := nsvProdRaw_mem
  obtain ⟨choiceF, hChoiceM, hChoiceFunc, hChoiceSpec⟩ :=
    nsv_extract_choiceF M₀ hp₀ hτM hτN hFuncAll
  -- Project `choiceF` to `pMap : ω₁ → poset.P` (countable codomain!).
  let pMap := ZFSet.sep (fun pair => ∃ γ ∈ aleph1In M₀.carrier, ∃ p ∈ poset.P,
      pair = ZFSet.pair γ p ∧
        ∃ q ∈ nsvProdRaw M₀.carrier, ZFSet.pair γ (ZFSet.pair p q) ∈ choiceF)
    (ZFSet.prod (aleph1In M₀.carrier) poset.P)
  have hpMapM : pMap ∈ M₀.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair γ p ∧
          ∃ q ∈ ρ 3, ∃ pr ∈ ρ 4, ∃ γ' v, pr = ZFSet.pair γ' v ∧ γ' = γ ∧ v = ZFSet.pair p q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex_pair 0
          ((PureDelta0.eq 1 5).and (PureDelta0.isPair 4 3 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M₀.carrier)
      [aleph1In M₀.carrier, poset.P, nsvProdRaw M₀.carrier, choiceF] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact hRawM
        · exact hChoiceM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun _ => exists_congr fun p =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun q =>
        and_congr_right fun _ => ⟨fun ⟨pr, hpr, γ', v, hpEq, hγEq, hvEq⟩ =>
            (hγEq ▸ hvEq ▸ hpEq) ▸ hpr,
          fun h => ⟨_, h, γ, ZFSet.pair p q, rfl, rfl, rfl⟩⟩)
      (TransitiveModel.prod_mem h1M poset.P_mem)
  have hpMapFunc : ZFSet.IsFunc (aleph1In M₀.carrier) poset.P pMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγ1 => ?_⟩
    obtain ⟨pr, hγpr, _⟩ := hChoiceFunc.2 γ hγ1
    obtain ⟨p, hpP, q, hqR, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hChoiceFunc.1 hγpr)).2
    refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ1, hpP⟩, γ, hγ1, p, hpP, rfl, q, hqR,
      hγpr⟩, fun p' hp' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, q', _, hγpr'⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hChoiceFunc).2 γ _ _ hγpr' hγpr)).1
  obtain ⟨pStar, hpStarP, hWUnc⟩ := pigeonhole_uncountable_to_countable h1M poset.P_mem hpMapM
    not_isCountableIn_aleph1In (cohenPoset_one_isCountableIn (M := M₀.carrier)) hpMapFunc
  have hpStarM : pStar ∈ M₀.carrier := TransitiveModel.trans poset.P_mem hpStarP
  let W := ZFSet.sep (fun γ => ZFSet.pair γ pStar ∈ pMap) (aleph1In M₀.carrier)
  have hWM : W ∈ M₀.carrier := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M₀.carrier) [pStar, pMap]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      h1M
  let qMap := ZFSet.sep (fun pair => ∃ γ ∈ W, ∃ q ∈ nsvProdRaw M₀.carrier,
      pair = ZFSet.pair γ q ∧ ZFSet.pair γ (ZFSet.pair pStar q) ∈ choiceF)
    (ZFSet.prod W (nsvProdRaw M₀.carrier))
  have hqMapM : qMap ∈ M₀.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair γ q ∧
          ∃ pr ∈ ρ 4, ∃ γ' v, pr = ZFSet.pair γ' v ∧ γ' = γ ∧ v = ZFSet.pair (ρ 3) q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 6 (PureDelta0.bex_pair 0
          ((PureDelta0.eq 1 4).and (PureDelta0.isPair 8 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M₀.carrier) [W, nsvProdRaw M₀.carrier, pStar, choiceF]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun _ => exists_congr fun q =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨pr, hpr, γ', v, hpEq, hγEq, hvEq⟩ => (hγEq ▸ hvEq ▸ hpEq) ▸ hpr,
          fun h => ⟨_, h, γ, ZFSet.pair pStar q, rfl, rfl, rfl⟩⟩)
      (TransitiveModel.prod_mem hWM hRawM)
  have hqMapFunc : ZFSet.IsFunc W (nsvProdRaw M₀.carrier) qMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγW => ?_⟩
    obtain ⟨_, hγpStar⟩ := ZFSet.mem_sep.mp hγW
    obtain ⟨_, _, _, _, _, hEq, q, hqR, hγpr⟩ := ZFSet.mem_sep.mp hγpStar
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hqR⟩, γ, hγW, q, hqR, rfl, hγpr⟩,
      fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hpEq, hγpr'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hChoiceFunc).2 γ _ _ hγpr' hγpr)).2
  obtain ⟨γ₀, hγ₀W, _⟩ := exists_mem_ne_of_uncountable hWM hWUnc (γ₁ := ∅)
  have hpStarLe : poset.Le pStar p₀ := by
    obtain ⟨hγ₀1, hγ₀p⟩ := ZFSet.mem_sep.mp hγ₀W
    obtain ⟨_, _, _, _, _, hEq, q₀, _, hγ₀c⟩ := ZFSet.mem_sep.mp hγ₀p
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (hChoiceSpec γ₀ hγ₀1 pStar q₀ hγ₀c).1
  refine ⟨pStar, hpStarP, hpStarLe, W, hWM, ZFSet.sep_subset, hWUnc, qMap, hqMapM, hqMapFunc,
    fun γ hγW => ?_⟩
  have hPair := pair_apply_mem (isFunction_of_isFunc hqMapFunc)
    ((dom_eq_of_isFunc hqMapFunc).symm ▸ hγW)
  obtain ⟨_, _, _, _, _, hEq, hγc⟩ := ZFSet.mem_sep.mp hPair
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact (hChoiceSpec γ (ZFSet.mem_sep.mp hγW).1 pStar (apply qMap γ) hγc).2

/-- **NSV Lemma 2.2 (CCC of the Finite-Support NSV Product `ℚ`):**
after adding a single Cohen real `c` over `M₀` (which carries an increasing `ω₁`-tower `B`),
the finite-support NSV product `nsvProdPoset M₀ M₁` has the countable chain condition in `M₁`. -/
theorem nsvProdPoset_hasCCC (M₀ : CTM.{u})
    {B : ZFSet.{u}} (hBM : B ∈ M₀.carrier) (hB : IsIncOmega1TowerIn M₀.carrier B)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc) :
    HasCCC
      (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)))
        hGc).carrier
      (nsvProdPoset M₀.carrier
        (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
          (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)))
          hGc).carrier
        (subset_genericExtension _ hGc.one_mem) hBM (cohenReal1_mem M₀ hGc)) := by
  have : TransitiveModel M₀.carrier := M₀.model
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M₀.carrier (zfNat 1) h1NatM
  let M₁ := M₀.extend poset hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset hGc.one_mem
  let c := cohenReal1 M₀ hGc
  have hcM : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub hBM hcM
  have h1Eq : aleph1In M₁.carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ poset (cohenPoset_hasCCC h1NatM) hGc
  have h1M₀ : aleph1In M₀.carrier ∈ M₀.carrier := aleph1In_mem
  have hRawM₀ : nsvProdRaw M₀.carrier ∈ M₀.carrier := nsvProdRaw_mem
  have hW₀ : ZFSet.omega.{u} ∈ M₀.carrier := TransitiveModel.omega_mem
  have hPW₀ := TransitiveModel.powersetIn_mem (M := M₀.carrier) hW₀
  obtain ⟨hBadM₀, hBadFunc, hBadEq⟩ := nsvBadMap_mem_and_isFunc (M := M₀.carrier) hBM
  obtain ⟨hCrossM₀, hCrossFunc, hCrossEq⟩ := nsvCrossMap_mem_and_isFunc (M := M₀.carrier) hBM
  intro A hAM hAnti
  by_contra hAUnc
  obtain ⟨f, hfM₁, hfFuncA, hfInj⟩ :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hAM TransitiveModel.omega_mem hAUnc
  have hfM₁' : f ∈ M₁.carrier := hfM₁
  change ZFSet.IsFunc (aleph1In M₁.carrier) A f at hfFuncA
  change ∀ x₁ ∈ aleph1In M₁.carrier, ∀ x₂ ∈ aleph1In M₁.carrier,
    ∀ y ∈ A, ZFSet.pair x₁ y ∈ f → ZFSet.pair x₂ y ∈ f → x₁ = x₂ at hfInj
  have hfFuncRaw : ZFSet.IsFunc (aleph1In M₀.carrier) (nsvProdRaw M₀.carrier) f :=
    ⟨fun p hp => by
      obtain ⟨γ, hγ, q, hqA, rfl⟩ := ZFSet.mem_prod.mp (hfFuncA.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq ▸ hγ, (mem_nsvProdP.mp (hAnti.1 hqA)).1⟩,
     fun γ hγ => hfFuncA.2 γ (h1Eq.symm ▸ hγ)⟩
  obtain ⟨τf, hτM, hτN, hτVal⟩ := hfM₁
  let ρN : ℕ → ZFSet.{u} := fun
    | 0 => τf
    | 1 => check poset.one (aleph1In M₀.carrier)
    | 2 => check poset.one (nsvProdRaw M₀.carrier)
    | 3 => check poset.one (nsvBadMap M₀.carrier B)
    | 4 => check poset.one (nsvCrossMap M₀.carrier B)
    | 5 => gDot poset.P poset.one
    | 6 => check poset.one ∅
    | 7 => check poset.one (zfNat 1)
    | _ => check poset.one (TransitiveModel.powersetIn M₀.carrier ZFSet.omega)
  have hρM : ∀ i, ρN i ∈ M₀.carrier := fun i => by
    match i with
    | 0 => exact hτM
    | 1 => exact check_mem poset.one_mem h1M₀
    | 2 => exact check_mem poset.one_mem hRawM₀
    | 3 => exact check_mem poset.one_mem hBadM₀
    | 4 => exact check_mem poset.one_mem hCrossM₀
    | 5 => exact gDot_mem poset
    | 6 => exact check_mem poset.one_mem (TransitiveModel.empty_mem M₀.carrier)
    | 7 => exact check_mem poset.one_mem h1NatM
    | _ + 8 => exact check_mem poset.one_mem hPW₀
  have hρN : ∀ i, IsName poset.P (ρN i) := fun i => by
    match i with
    | 0 => exact hτN
    | 1 | 2 | 3 | 4 | 6 | 7 | _ + 8 => exact isName_check poset.one_mem_P _
    | 5 => exact isName_gDot poset.one_mem_P
  have hOneGc : poset.one ∈ Gc := hGc.one_mem
  have hGcFilt : IsFilter poset Gc := hGc.toIsFilter
  have hRealM₁ : Realize M₁.carrier ZFFormula.nsvAntiF (val Gc ∘ ρN) := by
    have hGSetM₁ : genericSet poset Gc ∈ M₁.carrier :=
      genericSet_mem_genericExtension poset hGcFilt
    rw [realize_nsvAntiF (by simpa [ρN, hτVal] using hfM₁')
      (by simpa [ρN, val_check hOneGc] using hSub h1M₀)
      (by simpa [ρN, val_check hOneGc] using hSub hRawM₀)
      (by simpa [ρN, val_check hOneGc] using hSub hBadM₀)
      (by simpa [ρN, val_check hOneGc] using hSub hCrossM₀)
      (by simpa [ρN, val_gDot hGcFilt] using hGSetM₁)
      (by simpa [ρN, val_check hOneGc] using hSub hPW₀)]
    simp only [Function.comp_apply, ρN, hτVal, val_check hOneGc, val_gDot hGcFilt]
    refine ⟨hfFuncRaw, fun γ _ q hqR hγq S _ hqS n hnS ⟨p, hpG, h1p⟩ => ?_,
      fun γ₁ hγ₁ γ₂ hγ₂ hne q₁ hq₁R q₂ hq₂R ⟨h1, h2⟩ => ?_⟩
    · have hqA : q ∈ A := (ZFSet.pair_mem_prod.mp (hfFuncA.1 hγq)).2
      have hSEq : S = nsvBadSet B q :=
        (apply_eq_of_mem (isFunction_of_isFunc hBadFunc) hqS).symm.trans (hBadEq q hqR)
      have hnBad : n ∈ nsvBadSet B q := hSEq ▸ hnS
      exact (mem_nsvProdP.mp (hAnti.1 hqA)).2 n hnBad
        ((mem_cohenReal1_iff M₀ hGc).mpr
          ⟨(ZFSet.mem_sep.mp hnBad).1, p, (mem_genericSet hGc.subset).mp hpG, h1p⟩)
    · have hq₁A : q₁ ∈ A := (ZFSet.pair_mem_prod.mp (hfFuncA.1 h1)).2
      have hq₂A : q₂ ∈ A := (ZFSet.pair_mem_prod.mp (hfFuncA.1 h2)).2
      have hqne : q₁ ≠ q₂ := fun hEq => hne (hfInj γ₁ (h1Eq.symm ▸ hγ₁) γ₂ (h1Eq.symm ▸ hγ₂)
        q₁ hq₁A h1 (hEq ▸ h2))
      have hEx : ∃ n ∈ nsvCrossBad B q₁ q₂, n ∈ c := by
        by_contra hNo; push Not at hNo
        exact hAnti.2 q₁ hq₁A q₂ hq₂A hqne
          ((nsvProdPoset_compat_iff hSub hBM hcM (hAnti.1 hq₁A) (hAnti.1 hq₂A)).mpr hNo)
      obtain ⟨n, hnCross, hnc⟩ := hEx
      obtain ⟨_, p, hpG, h1p⟩ := (mem_cohenReal1_iff M₀ hGc).mp hnc
      have hPairC : ZFSet.pair (ZFSet.pair q₁ q₂) (nsvCrossBad B q₁ q₂) ∈
          nsvCrossMap M₀.carrier B := by
        rw [← hCrossEq q₁ hq₁R q₂ hq₂R]
        exact pair_apply_mem (isFunction_of_isFunc hCrossFunc)
          ((dom_eq_of_isFunc hCrossFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hq₁R, hq₂R⟩)
      exact ⟨nsvCrossBad B q₁ q₂, (ZFSet.pair_mem_prod.mp (hCrossFunc.1 hPairC)).2, hPairC,
        n, hnCross, p, (mem_genericSet hGc.subset).mpr hpG, h1p⟩
  obtain ⟨p₀, hp₀Gc, hp₀Forc⟩ := (truth_lemma hGc ZFFormula.nsvAntiF hρM hρN).mp hRealM₁
  have hp₀P : p₀ ∈ poset.P := hGc.subset hp₀Gc
  have hAllGen : ∀ (H : Set ZFSet.{u}) (hH : IsGeneric poset H), p₀ ∈ H →
      ZFSet.IsFunc (aleph1In M₀.carrier) (nsvProdRaw M₀.carrier) (val H τf) ∧
      (∀ γ ∈ aleph1In M₀.carrier, ∀ q ∈ nsvProdRaw M₀.carrier, ZFSet.pair γ q ∈ val H τf →
        ∀ n ∈ nsvBadSet B q, n ∉ cohenReal1 M₀ hH) ∧
      (∀ γ₁ ∈ aleph1In M₀.carrier, ∀ γ₂ ∈ aleph1In M₀.carrier, γ₁ ≠ γ₂ →
        ∀ q₁ ∈ nsvProdRaw M₀.carrier, ∀ q₂ ∈ nsvProdRaw M₀.carrier,
        ZFSet.pair γ₁ q₁ ∈ val H τf → ZFSet.pair γ₂ q₂ ∈ val H τf →
        ∃ n ∈ nsvCrossBad B q₁ q₂, n ∈ cohenReal1 M₀ hH) := fun H hH hp₀H => by
    let MH := M₀.extend poset hH
    have : TransitiveModel MH.carrier := MH.model
    have hSubH : M₀.carrier ⊆ MH.carrier := subset_genericExtension poset hH.one_mem
    have hOneH : poset.one ∈ H := hH.one_mem
    have hHFilt : IsFilter poset H := hH.toIsFilter
    have hGSetMH : genericSet poset H ∈ MH.carrier :=
      genericSet_mem_genericExtension poset hHFilt
    have hR : Realize MH.carrier ZFFormula.nsvAntiF (val H ∘ ρN) :=
      (truth_lemma hH ZFFormula.nsvAntiF hρM hρN).mpr ⟨p₀, hp₀H, hp₀Forc⟩
    have hValM : val H τf ∈ MH.carrier := ⟨τf, hτM, hτN, rfl⟩
    rw [realize_nsvAntiF (by simpa [ρN] using hValM)
      (by simpa [ρN, val_check hOneH] using hSubH h1M₀)
      (by simpa [ρN, val_check hOneH] using hSubH hRawM₀)
      (by simpa [ρN, val_check hOneH] using hSubH hBadM₀)
      (by simpa [ρN, val_check hOneH] using hSubH hCrossM₀)
      (by simpa [ρN, val_gDot hHFilt] using hGSetMH)
      (by simpa [ρN, val_check hOneH] using hSubH hPW₀)] at hR
    simp only [Function.comp_apply, ρN, val_check hOneH, val_gDot hHFilt] at hR
    refine ⟨hR.1, fun γ hγ q hqR hγq n hnBad hnc => ?_,
      fun γ₁ hγ₁ γ₂ hγ₂ hne q₁ hq₁R q₂ hq₂R h1 h2 => ?_⟩
    · obtain ⟨_, p, hpH, h1p⟩ := (mem_cohenReal1_iff M₀ hH).mp hnc
      have hPairB : ZFSet.pair q (nsvBadSet B q) ∈ nsvBadMap M₀.carrier B := by
        rw [← hBadEq q hqR]
        exact pair_apply_mem (isFunction_of_isFunc hBadFunc)
          ((dom_eq_of_isFunc hBadFunc).symm ▸ hqR)
      exact hR.2.1 γ hγ q hqR hγq _ (ZFSet.pair_mem_prod.mp (hBadFunc.1 hPairB)).2 hPairB n hnBad
        ⟨p, (mem_genericSet hH.subset).mpr hpH, h1p⟩
    · obtain ⟨S, _, hSC, n, hnS, p, hpG, h1p⟩ :=
        hR.2.2 γ₁ hγ₁ γ₂ hγ₂ hne q₁ hq₁R q₂ hq₂R ⟨h1, h2⟩
      have hSEq : S = nsvCrossBad B q₁ q₂ :=
        (apply_eq_of_mem (isFunction_of_isFunc hCrossFunc) hSC).symm.trans
          (hCrossEq q₁ hq₁R q₂ hq₂R)
      have hnC : n ∈ nsvCrossBad B q₁ q₂ := hSEq ▸ hnS
      exact ⟨n, hnC, (mem_cohenReal1_iff M₀ hH).mpr
        ⟨(ZFSet.mem_sep.mp hnC).1, p, (mem_genericSet hH.subset).mp hpG, h1p⟩⟩
  obtain ⟨pStar, hpStarP, hpStarLe, W, hWM, hWSub, hWUnc, qMap, hqMapM, hqMapFunc, hForc⟩ :=
    nsv_extract_forced_pairs M₀ hp₀P hτM hτN (fun H hH hp₀H => (hAllGen H hH hp₀H).1)
  have hPairInH : ∀ {H : Set ZFSet.{u}} (hH : IsGeneric poset H), pStar ∈ H →
      ∀ γ ∈ W, ZFSet.pair γ (apply qMap γ) ∈ val H τf := fun hH hpStarH γ hγW => by
    have hqR := apply_mem_codomain hqMapFunc hγW
    have h := (truth_mem hH
      (opairName_mem poset.one_mem
        (check_mem poset.one_mem (TransitiveModel.trans h1M₀ (hWSub hγW)))
        (check_mem poset.one_mem (TransitiveModel.trans hRawM₀ hqR)))
      hτM (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P γ)
        (isName_check poset.one_mem_P (apply qMap γ))) hτN).mpr ⟨pStar, hpStarH, hForc γ hγW⟩
    rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
  have hBadZero : ∀ γ ∈ W, ∀ n ∈ nsvBadSet B (apply qMap γ),
      ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ pStar := fun γ hγW n hnBad => by
    by_contra hNot0
    have hnW : n ∈ ZFSet.omega := (ZFSet.mem_sep.mp hnBad).1
    obtain ⟨pExt, hpExtP, hpExtLe, h1Ext⟩ := cohenCond_exists_one_ext hpStarP hnW hNot0
    obtain ⟨H, hH, hpExtH⟩ := exists_generic M₀ poset hpExtP
    have hpStarH : pStar ∈ H := hH.upward hpExtH hpStarP hpExtLe
    exact (hAllGen H hH (hH.upward hpStarH hp₀P hpStarLe)).2.1 γ (hWSub hγW) _
      (apply_mem_codomain hqMapFunc hγW) (hPairInH hH hpStarH γ hγW) n hnBad
      ((mem_cohenReal1_iff M₀ hH).mpr ⟨hnW, pExt, hpExtH, h1Ext⟩)
  obtain ⟨γ₁, hγ₁W, γ₂, hγ₂W, hne, p', hp'P, hp'Sub, hp'Zero⟩ :=
    nsv_lemma22_ground_combinatorics hBM hB hWM hWUnc hpStarP hqMapM hqMapFunc hBadZero
  obtain ⟨H, hH, hp'H⟩ := exists_generic M₀ poset hp'P
  have hpStarH : pStar ∈ H :=
    hH.upward hp'H hpStarP ((cohenPoset_le_iff h1NatM).mpr ⟨hp'P, hpStarP, hp'Sub⟩)
  obtain ⟨n, hnCross, hnc⟩ := (hAllGen H hH (hH.upward hpStarH hp₀P hpStarLe)).2.2
    γ₁ (hWSub hγ₁W) γ₂ (hWSub hγ₂W) hne _ (apply_mem_codomain hqMapFunc hγ₁W)
    _ (apply_mem_codomain hqMapFunc hγ₂W) (hPairInH hH hpStarH γ₁ hγ₁W)
    (hPairInH hH hpStarH γ₂ hγ₂W)
  exact not_mem_cohenReal1_of_zero M₀ hH hp'H (hp'Zero n hnCross) hnc

end NSVLemma22CCC

/-! ### Section 6: Model 6 — Nyikos–Soukup–Veličković (1995, Theorem 0.6) -/

section Model6NSV

/-- **Model 6 (Nyikos–Soukup–Veličković 1995, Theorem 0.6):**
there exists a countable transitive model `M₆` of ZFC satisfying `MA(ℵ₁)`, `𝔠 = ℵ₂`,
`2^{ℵ₁} = 𝔠`, `¬ CH`, `𝔟 > ℵ₁`, `𝔱 = 𝔠 > ℵ₁`, no Souslin tree, `¬ ♣*`, and the existence
of an NSV tower (`ExistsNSVTowerIn M₆.carrier`).

Constructed in three ccc forcing steps over a constructible CTM `M₀ ⊨ GCH`:
1. Add one Cohen real `c` via `Add(ω, 1)`, obtaining `M₁ = M₀[c]` and the intersected tower
   `A(α) = B(α) ∩ c`.
2. Force with the finite-support ccc product `ℚ = nsvProdPoset M₀ M₁` of `ω`-many copies of
   `nsvPoset M₁ A C₀` across all ground-model clubs `C₀ ∈ clubsIn M₀`, obtaining `M₂ = M₁[H]`
   in which `2^{ℵ₁} = ℵ₂` still holds and every `nsvPoset M₁ A C₀` is `σ`-centred.
3. Force with the length-`ω₂` Solovay–Tennenbaum finite-support ccc iteration over `M₂`,
   obtaining `M₆ = M₂[K] ⊨ MA(ℵ₁) + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠`. By three applications of
   `ccc_club_contains_ground_club`, every club `C ∈ M₆` contains a ground-model club `C₀ ∈ M₀`,
   so `nsvPoset M₆ A C` inherits ccc from the `σ`-centred poset `nsvPoset M₆ A C₀`. -/
theorem exists_ctm_model6_nsv_ma_aleph1 :
    ∃ M₆ : CTM.{u},
      MartinAxiomAleph1In M₆.carrier ∧
      ContinuumEqAleph2In M₆.carrier ∧
      PowerAleph1EqContinuumIn M₆.carrier ∧
      ¬ CHIn M₆.carrier ∧
      ¬ BoundingNumberEqAleph1In M₆.carrier ∧
      ¬ TowerNumberEqAleph1In M₆.carrier ∧
      TowerNumberEqContinuumIn M₆.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₆.carrier ∧
      ¬ ClubGuessingStarIn M₆.carrier ∧
      ExistsNSVTowerIn M₆.carrier := by
  -- Step 0: Constructible ground model `M₀ ⊨ GCH` with an increasing `ω₁`-tower `B`.
  obtain ⟨M₀, _, hGCH₀, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  obtain ⟨B, hBM₀, hBTower₀⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH₀)
  -- Step 1: Add one Cohen real `c` to obtain `M₁ = M₀[c]` and `A(α) = B(α) ∩ c`.
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have hcInj : HasInjectionIn M₀.carrier poset_c.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans poset_c.P_mem TransitiveModel.omega_mem aleph2In_mem
      (cohenPoset_one_isCountableIn (M := M₀.carrier))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ poset_c poset_c.one_mem_P
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have h1Eq01 : aleph1In M₁.carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  have h2Eq01 : aleph2In M₁.carrier = aleph2In M₀.carrier :=
    ccc_aleph2In_eq M₀ poset_c hCCC_c hGc
  have hPow1To2_1 : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) (aleph2In M₁.carrier) :=
    (ccc_aleph2_poset_cardinal_bounds M₀ poset_c hCCC_c hcInj hGCH₀ hGc).2.1
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hBM₀ hBTower₀ hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  have hcSub : c ⊆ ZFSet.omega := fun n hn => ((mem_cohenReal1_iff M₀ hGc).mp hn).1
  -- Step 2: Force with the ccc product `ℚ = nsvProdPoset M₀ M₁` of size `≤ ℵ₂`.
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  have hCCC_Q : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hBM₀ hBTower₀ hGc
  have hQInj : HasInjectionIn M₁.carrier Q.P (aleph2In M₁.carrier) :=
    hasInjectionIn_nsvProdPoset_aleph2 hSub01 hGCH₀ h2Eq01 hBM₀ hcM₁
  obtain ⟨H, hH, _⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hCCC_Q hH
  have hPow1To2_2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) (aleph2In M₂.carrier) :=
    (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hCCC_Q hQInj hPow1To2_1 hH).2
  -- Step 3: Solovay–Tennenbaum length-`ω₂` finite-support ccc iteration over `M₂`.
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ :=
    exists_fsBookkeeping_of_pow1To2 (M := M₂.carrier) hPow1To2_2
  let P₂ := fsIterPoset M₂.carrier book hBookM hBookFunc (aleph2In M₂.carrier)
    (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₂.carrier P₂ :=
    fsIter_hasCCC M₂ hBookM hBookFunc (aleph2In M₂.carrier) (ZFSet.mem_insert _ _)
  have hP₂Inj : HasInjectionIn M₂.carrier P₂.P (aleph2In M₂.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₂.carrier)
  obtain ⟨K, hK, _⟩ := exists_generic M₂ P₂ P₂.one_mem_P
  let M₆ := M₂.extend P₂ hK
  have : TransitiveModel M₆.carrier := M₆.model
  have hSub26 : M₂.carrier ⊆ M₆.carrier := subset_genericExtension P₂ hK.one_mem
  have h1Eq26 : aleph1In M₆.carrier = aleph1In M₂.carrier := ccc_aleph1In_eq M₂ P₂ hCCC₂ hK
  obtain ⟨hPowWTo2, hPow1To2⟩ :=
    ccc_aleph2_poset_pow1To2_of_pow1To2 M₂ P₂ hCCC₂ hP₂Inj hPow1To2_2 hK
  -- Verify all Model 6 properties.
  have hMA : MartinAxiomAleph1In M₆.carrier :=
    fsIter_satisfies_MA_aleph1 M₂ hBookM hBookFunc hBookHit hK
  have hNotB1 : ¬ BoundingNumberEqAleph1In M₆.carrier :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In M₆.carrier :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn M₆.carrier :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub : ¬ ClubGuessingStarIn M₆.carrier :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotCH : ¬ CHIn M₆.carrier := fun hCH => hNotT1 (chIn_implies_towerNumberEqAleph1In hCH)
  have h2ToPowW : HasInjectionIn M₆.carrier (aleph2In M₆.carrier)
      (TransitiveModel.powersetIn M₆.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hC2 : ContinuumEqAleph2In M₆.carrier := ⟨h2ToPowW, hPowWTo2⟩
  have hP1 : PowerAleph1EqContinuumIn M₆.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hTC : TowerNumberEqContinuumIn M₆.carrier :=
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hPowWTo2
  have hSub16 : M₁.carrier ⊆ M₆.carrier := fun _ hx => hSub26 (hSub12 hx)
  have h1Eq16 : aleph1In M₆.carrier = aleph1In M₁.carrier := h1Eq26.trans h1Eq12
  have hAM₆ : A ∈ M₆.carrier := hSub16 hAM₁
  have hATower₆ : IsIncOmega1TowerIn M₆.carrier A := by
    refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq16 ▸ hα)⟩,
      fun α hα => hATower₁.2.1 α (h1Eq16 ▸ hα),
      fun α hα β hβ => hATower₁.2.2 α (h1Eq16 ▸ hα) β (h1Eq16 ▸ hβ)⟩
    obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
    obtain ⟨haM₁, haSub⟩ :=
      (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨h1Eq16.symm ▸ hα,
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub16 haM₁, haSub⟩⟩
  have hNSV : ExistsNSVTowerIn M₆.carrier := by
    refine ⟨A, hAM₆, hATower₆, fun C hCM₆ hClub₆ => ?_⟩
    obtain ⟨C₂, hC₂M₂, hClub₂, hC₂Sub⟩ :=
      ccc_club_contains_ground_club M₂ P₂ hCCC₂ hK hCM₆ hClub₆
    obtain ⟨C₁, hC₁M₁, hClub₁, hC₁Sub⟩ :=
      ccc_club_contains_ground_club M₁ Q hCCC_Q hH hC₂M₂ hClub₂
    obtain ⟨C₀, hC₀M₀, hClub₀, hC₀Sub⟩ :=
      ccc_club_contains_ground_club M₀ poset_c hCCC_c hGc hC₁M₁ hClub₁
    have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hClub₀⟩
    obtain ⟨XSeq, hXSeqM₂, hSep⟩ :=
      nsvProdPoset_generic_separates M₁ hSub01 h1Eq01 hBM₀ hcM₁ hcSub hAM₁ hAEq hH hC₀In
    have hC₀M₁ : C₀ ∈ M₁.carrier := hSub01 hC₀M₀
    have hC₀M₆ : C₀ ∈ M₆.carrier := hSub16 hC₀M₁
    have hPEq : nsvPosetP M₆.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub16 h1Eq16 hC₀M₁
    have hCCC₀ : HasCCC M₆.carrier (nsvPoset M₆.carrier A C₀ hAM₆ hC₀M₆) :=
      nsvIsSigmaCentredIn_implies_hasCCC
        (nsvPoset_isSigmaCentredIn_of_separating_seq hAM₆ hC₀M₆ (hSub26 hXSeqM₂)
          fun F₀ F₁ hF => hSep F₀ F₁ (hPEq ▸ hF))
    exact nsvPoset_hasCCC_of_subset hAM₆ hC₀M₆ hCM₆
      (fun x hx => hC₂Sub (hC₁Sub (hC₀Sub hx))) hCCC₀
  exact ⟨M₆, hMA, hC2, hP1, hNotCH, hNotB1, hNotT1, hTC, hNotST, hNotClub, hNSV⟩

/-- Relative consistency of `ExistsNSVTowerIn` with ZFC (expressed via `existsNSVTowerSentence`). -/
theorem not_provable_zfc_not_existsNSVTower :
    ¬ Provable zfcTheory (.not existsNSVTowerSentence) := by
  apply not_provable_zfc_not_of_ctm
  obtain ⟨M, _, _, _, _, _, _, _, _, _, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
  exact ⟨M, satisfies_existsNSVTowerSentence.mpr hNSV⟩

end Model6NSV

end TopologyByExample.Forcing
