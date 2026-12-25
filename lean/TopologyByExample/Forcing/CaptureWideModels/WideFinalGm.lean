/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideCfOmegaBridgesThreads
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.WideRecursionCalendar

/-!
# Middle-stage `GoodCutModel` provider matching `ModelParams`

Bridges the `ModelParams` typing (`kinds_mem`, `books_mem`, `params_mem` in
`gm.middleSubmodel`; `delta_mem`, `X_mem`, `forest_mem` in `gm.M₀`) directly
to the `hgm_of` signature expected by `IndExtState.limit_cf_omega_done` and
`RecChainInvariant`, fixing the over-strong ground-membership assumption in
`WideHooksPrepGoodModel.hgm_of_of_ground_params`.

Main results:
1. `WideThetaChoice.baseP_mem_H`, `baseLe_mem_H`, `iterLe_mem_H`, `emb_fn_mem_H`:
   automatic `heredCardLtIn s.middle.carrier T.θ` memberships for all
   per-arity forcing posets and embeddings of any `RemapStageData`.
2. `WideThetaChoice.delta_mem_H_middle`, `WideThetaChoice.kinds_mem_H_middle_of_fn`,
   `WideThetaChoice.wideRowSpace_sub_H_middle`,
   `WideThetaChoice.book_mem_H_middle_of_fn`:
   automatic `heredCardLtIn s.middle.carrier T.θ` memberships for stage ordinals,
   coordinate-kind maps, and books with rows in `wideRowSpace s c`.
3. `hgm_of_of_middle_stage_auto`: combines
   `WideHooksPrepGoodModel.exists_goodCutModel_of_middle_stage`,
   `WideCfOmegaBridgesThreads.threadsFilter_isElemGeneric_auto`, and
   `WideThetaChoice.mk_modelParams` to yield the exact `hgm_of` provider for
   `IndExtState.limit_cf_omega_done` and `RecChainInvariant` (reusable by
   both `2 Q S` and `6 Q S`).
4. `hgm_of_of_middle_stage_auto_extra`: variant returning a `GoodCutModel`
   absorbing an additional prescribed countable `extra₀ ⊆ H(T.θ)^{s.middle}`.
5. `exists_countable_stage_Mset`: packs `S.kinds`, `params`, and an internal
   `ω`-sequence of stage books together with all `(S.iters n).poset.{P,le}`,
   `(extraZeroLift s c n).{P,le}`, and `(S.emb n k).fn` into a single
   countable `Mset ∈ s.middle.carrier` inside `H(T.θ)^{s.middle}`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Automatic `H(T.θ)^{s.middle}` bounds for `RemapStageData` -/

namespace WideThetaChoice

/-- `extraAmbient s c ∈ heredCardLtIn s.middle.carrier T.θ`. -/
theorem extraAmbient_mem_H (T : WideThetaChoice s c) :
    extraAmbient s c ∈ heredCardLtIn s.middle.carrier T.θ := by
  have hH := heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1
  have hProdH : ZFSet.prod (extraAmbient s c) s.base.reservoir ∈
      heredCardLtIn s.middle.carrier T.θ :=
    hH _ T.pow_ambient_H
      ((mem_powersetIn (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)).mpr
        ⟨prod_mem (extraAmbient_mem s c) s.base.reservoir_mem, fun _ h ↦ h⟩)
  have h0r : (∅ : ZFSet.{u}) ∈ s.base.reservoir :=
    (ZFSet.mem_sep.mp (mem_pool.mpr (s.base.empty_valid ∅))).1
  have hSub : extraAmbient s c ⊆ heredCardLtIn s.middle.carrier T.θ := fun a ha ↦ by
    have hpH := hH _ hProdH (ZFSet.pair_mem_prod.mpr ⟨ha, h0r⟩)
    exact hH _ (hH _ hpH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨_, α, hαθ, hProd_inj⟩ :=
    (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hProdH
  have hInj : HasInjectionIn s.middle.carrier (extraAmbient s c)
      (ZFSet.prod (extraAmbient s c) s.base.reservoir) := by
    let g := ZFSet.pairSep (fun a p ↦ p = ZFSet.pair a ∅)
      (extraAmbient s c) (ZFSet.prod (extraAmbient s c) s.base.reservoir)
    have hgm : g ∈ s.middle.carrier := by
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      exact pairSep_mem (by zfdef) (extraAmbient_mem s c)
        (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
    refine ⟨g, hgm, ⟨Filling.pairSep_subset, fun a ha ↦ ?_⟩,
      fun a₁ _ a₂ _ p _ h1 h2 ↦ ?_⟩
    · exact ⟨ZFSet.pair a ∅,
        Filling.pair_mem_pairSep.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0r⟩, rfl⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩
    · exact (ZFSet.pair_inj.mp ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
        (Filling.pair_mem_pairSep.mp h2).2.2)).1
  have htc := hasInjectionIn_trans (extraAmbient_mem s c)
    (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
    (tc_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)) hInj
    (hasInjectionIn_of_subset (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
      fun _ h ↦ subset_tc _ h)
  exact mem_heredCardLtIn_of_subset T.mem_middle T.reg_middle T.omega_lt
    (extraAmbient_mem s c) hSub
    ⟨α, hαθ, hasInjectionIn_trans (extraAmbient_mem s c)
      (tc_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem))
      (TransitiveModel.trans T.mem_middle hαθ) htc hProd_inj⟩

/-- `(extraZeroLift s c n).P ∈ heredCardLtIn s.middle.carrier T.θ`. -/
theorem baseP_mem_H (T : WideThetaChoice s c) (n : ℕ) :
    (extraZeroLift s c n).P ∈ heredCardLtIn s.middle.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (extraZeroLift s c n).P_mem T.extraAmbient_mem_H
    (extraZeroLift_sub_extraAmbient s c n)

/-- `(extraZeroLift s c n).le ∈ heredCardLtIn s.middle.carrier T.θ`. -/
theorem baseLe_mem_H (T : WideThetaChoice s c) (n : ℕ) :
    (extraZeroLift s c n).le ∈ heredCardLtIn s.middle.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (extraZeroLift s c n).le_mem
    (prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (T.baseP_mem_H n) (T.baseP_mem_H n))
    (extraZeroLift s c n).le_subset

/-- `(S.iters n).poset.le ∈ heredCardLtIn s.middle.carrier T.θ`. -/
theorem iterLe_mem_H (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (n : ℕ) :
    (S.iters n).poset.le ∈ heredCardLtIn s.middle.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (S.iters n).poset.le_mem
    (prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (T.iterP_mem_H S n) (T.iterP_mem_H S n))
    (S.iters n).poset.le_subset

/-- `(S.emb n k).fn ∈ heredCardLtIn s.middle.carrier T.θ`. -/
theorem emb_fn_mem_H (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (n k : ℕ) :
    (S.emb n k).fn ∈ heredCardLtIn s.middle.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (S.emb n k).fn_mem
    (prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (T.iterP_mem_H S n) (T.iterP_mem_H S (n + k)))
    (S.emb n k).isFunc.1

/-- `δ ∈ heredCardLtIn s.middle.carrier T.θ` for any ordinal `δ ⊆ s.base.κ`. -/
theorem delta_mem_H_middle (T : WideThetaChoice s c)
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ) :
    δ ∈ heredCardLtIn s.middle.carrier T.θ := by
  have hδM : δ ∈ s.middle.carrier := by
    by_cases heq : δ = s.base.κ
    · exact heq ▸ s.base.sys.coords
    · rcases ZFSet.IsOrdinal.mem_trichotomous hδ_ord s.base.ord with hlt | h | hgt
      · exact TransitiveModel.trans s.base.sys.coords hlt
      · exact (heq h).elim
      · exact (ZFSet.mem_irrefl _ (hδ_sub hgt)).elim
  have hκ_H : s.base.κ ∈ heredCardLtIn s.middle.carrier T.θ :=
    (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mpr
      ⟨s.base.sys.coords, s.base.κ, s.length.symm ▸ T.aleph2_lt,
        hasInjectionIn_of_subset (tc_mem s.base.sys.coords)
          (tc_subset_of_isTransitive (fun _ h ↦ h) s.base.ord.isTransitive)⟩
  exact subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1 hδM hκ_H hδ_sub

/-- `kindTagSet ∈ heredCardLtIn s.middle.carrier T.θ`. -/
theorem kindTagSet_mem_H (T : WideThetaChoice s c) :
    kindTagSet.{u} ∈ heredCardLtIn s.middle.carrier T.θ := by
  have hH := heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1
  have hωH := omega_mem_heredCardLtIn T.mem_middle T.reg_middle.1 T.omega_lt
  exact insert_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
    (hH _ hωH (zfNat_mem_omega 0))
    (insert_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (hH _ hωH (zfNat_mem_omega 1))
      (insert_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
        (hH _ hωH (zfNat_mem_omega 2))
        (empty_mem_heredCardLtIn T.mem_middle T.reg_middle.1 T.omega_lt)))

/-- `entries s.middle.carrier true ∈ heredCardLtIn s.middle.carrier T.θ`. -/
theorem entries_mem_H (T : WideThetaChoice s c) :
    entries s.middle.carrier true ∈ heredCardLtIn s.middle.carrier T.θ := by
  have h1H : aleph1In s.middle.carrier ∈ heredCardLtIn s.middle.carrier T.θ :=
    (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mpr
      ⟨aleph1In_mem, aleph1In s.middle.carrier, T.aleph1_lt,
        hasInjectionIn_of_subset (tc_mem aleph1In_mem)
          (tc_subset_of_isTransitive (fun _ h ↦ h) isOrdinal_aleph1In.isTransitive)⟩
  have hLH : letters s.middle.carrier true ∈ heredCardLtIn s.middle.carrier T.θ :=
    subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1 letters_mem h1H letters_subset
  exact prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt hLH h1H

/-- Every element of `wideRowSpace s c` lies in `heredCardLtIn s.middle.carrier T.θ`. -/
theorem wideRowSpace_sub_H_middle (T : WideThetaChoice s c) :
    wideRowSpace s c ⊆ heredCardLtIn s.middle.carrier T.θ := by
  intro row hrow
  have hU_H := prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
    (prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      T.extraAmbient_mem_H T.reservoir_H)
    (prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      T.entries_mem_H T.entries_mem_H)
  obtain ⟨hrm, hrsub⟩ := (mem_powersetIn
    (prod_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
      (prod_mem (entries_mem true) (entries_mem true)))).mp hrow
  exact subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1 hrm hU_H hrsub

/-- Any functional `book ∈ s.middle.carrier` with `book ⊆ δ × wideRowSpace s c`
belongs to `heredCardLtIn s.middle.carrier T.θ` (since `|book| ≤ |δ| < T.θ`). -/
theorem book_mem_H_middle_of_fn (T : WideThetaChoice s c)
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    {book : ZFSet.{u}} (hbm : book ∈ s.middle.carrier) (hfn : IsFunction book)
    (hbsub : book ⊆ ZFSet.prod δ (wideRowSpace s c)) :
    book ∈ heredCardLtIn s.middle.carrier T.θ := by
  have hδ_H := T.delta_mem_H_middle hδ_ord hδ_sub
  have hδm : δ ∈ s.middle.carrier :=
    ((mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hδ_H).1
  have hsub_H : book ⊆ heredCardLtIn s.middle.carrier T.θ := fun z hz ↦ by
    obtain ⟨j, hj, row, hrow, rfl⟩ := ZFSet.mem_prod.mp (hbsub hz)
    exact pair_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hδ_H hj)
      (T.wideRowSpace_sub_H_middle hrow)
  have hInj_δ : HasInjectionIn s.middle.carrier book δ := by
    let g := ZFSet.pairSep (fun p j ↦ ∃ row ∈ wideRowSpace s c, p = ZFSet.pair j row) book δ
    have hgm : g ∈ s.middle.carrier := by
      have _ := wideRowSpace_mem s c
      exact pairSep_mem (by zfdef) hbm hδm
    refine ⟨g, hgm, ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩,
      fun p₁ _ p₂ _ j _ h1 h2 ↦ ?_⟩
    · obtain ⟨j, hj, row, hrow, rfl⟩ := ZFSet.mem_prod.mp (hbsub hp)
      exact ⟨j, Filling.pair_mem_pairSep.mpr ⟨hp, hj, row, hrow, rfl⟩,
        fun j' hj' ↦ by
          obtain ⟨row', _, he⟩ := (Filling.pair_mem_pairSep.mp hj').2.2
          exact (ZFSet.pair_inj.mp he).1.symm⟩
    · obtain ⟨row₁, _, rfl⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
      obtain ⟨row₂, _, hp₂⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
      have h1m := (Filling.pair_mem_pairSep.mp h1).1
      have h2m := (Filling.pair_mem_pairSep.mp h2).1
      rw [hp₂, hfn.2 j row₁ row₂ h1m (hp₂ ▸ h2m)]
  have hδ_lt : ∃ γ ∈ T.θ, HasInjectionIn s.middle.carrier δ γ :=
    ⟨s.base.κ, s.length.symm ▸ T.aleph2_lt, hasInjectionIn_of_subset hδm hδ_sub⟩
  obtain ⟨γ, hγθ, hδ_γ⟩ := hδ_lt
  exact mem_heredCardLtIn_of_subset T.mem_middle T.reg_middle T.omega_lt hbm hsub_H
    ⟨γ, hγθ, hasInjectionIn_trans hbm hδm (TransitiveModel.trans T.mem_middle hγθ) hInj_δ hδ_γ⟩

/-- Any functional `kinds ∈ s.middle.carrier` with `kinds ⊆ δ × kindTagSet`
belongs to `heredCardLtIn s.middle.carrier T.θ`. -/
theorem kinds_mem_H_middle_of_fn (T : WideThetaChoice s c)
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    {kinds : ZFSet.{u}} (hkm : kinds ∈ s.middle.carrier) (hfn : IsFunction kinds)
    (hksub : kinds ⊆ ZFSet.prod δ kindTagSet.{u}) :
    kinds ∈ heredCardLtIn s.middle.carrier T.θ := by
  have hδ_H := T.delta_mem_H_middle hδ_ord hδ_sub
  have hδm : δ ∈ s.middle.carrier :=
    ((mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hδ_H).1
  have hsub_H : kinds ⊆ heredCardLtIn s.middle.carrier T.θ := fun z hz ↦ by
    obtain ⟨j, hj, kd, hkd, rfl⟩ := ZFSet.mem_prod.mp (hksub hz)
    exact pair_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hδ_H hj)
      (heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ T.kindTagSet_mem_H hkd)
  have hInj_δ : HasInjectionIn s.middle.carrier kinds δ := by
    let g := ZFSet.pairSep (fun p j ↦ ∃ kd ∈ kindTagSet.{u}, p = ZFSet.pair j kd) kinds δ
    have hgm : g ∈ s.middle.carrier := by
      have _ : kindTagSet.{u} ∈ s.middle.carrier := kindTagSet_mem
      exact pairSep_mem (by zfdef) hkm hδm
    refine ⟨g, hgm, ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩,
      fun p₁ _ p₂ _ j _ h1 h2 ↦ ?_⟩
    · obtain ⟨j, hj, kd, hkd, rfl⟩ := ZFSet.mem_prod.mp (hksub hp)
      exact ⟨j, Filling.pair_mem_pairSep.mpr ⟨hp, hj, kd, hkd, rfl⟩,
        fun j' hj' ↦ by
          obtain ⟨kd', _, he⟩ := (Filling.pair_mem_pairSep.mp hj').2.2
          exact (ZFSet.pair_inj.mp he).1.symm⟩
    · obtain ⟨kd₁, _, rfl⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
      obtain ⟨kd₂, _, hp₂⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
      have h1m := (Filling.pair_mem_pairSep.mp h1).1
      have h2m := (Filling.pair_mem_pairSep.mp h2).1
      rw [hp₂, hfn.2 j kd₁ kd₂ h1m (hp₂ ▸ h2m)]
  exact mem_heredCardLtIn_of_subset T.mem_middle T.reg_middle T.omega_lt hkm hsub_H
    ⟨s.base.κ, s.length.symm ▸ T.aleph2_lt,
      hasInjectionIn_trans hkm hδm (TransitiveModel.trans T.mem_middle
        (s.length.symm ▸ T.aleph2_lt)) hInj_δ (hasInjectionIn_of_subset hδm hδ_sub)⟩

end WideThetaChoice

/-! ### 2. Middle-stage `hgm_of` provider matching `ModelParams` -/

/-- Pack any finite tuple of elements in `s.middle.carrier` together with the
countable `ω`-sequence of posets/embeddings of `S` and any countable
`S.books` container into a single countable `Mset ∈ s.middle.carrier` inside
`heredCardLtIn s.middle.carrier T.θ`. -/
theorem exists_countable_stage_Mset (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hk_H : S.kinds ∈ heredCardLtIn s.middle.carrier T.θ)
    (hp_H : params ∈ heredCardLtIn s.middle.carrier T.θ)
    {Bset : ZFSet.{u}} (hBM : Bset ∈ s.middle.carrier)
    (hBH : Bset ⊆ heredCardLtIn s.middle.carrier T.θ)
    (hBC : IsCountableIn s.middle.carrier Bset)
    (hBin : ∀ n, S.books n ∈ Bset)
    {Pset : ZFSet.{u}} (hPM : Pset ∈ s.middle.carrier)
    (hPH : Pset ⊆ heredCardLtIn s.middle.carrier T.θ)
    (hPC : IsCountableIn s.middle.carrier Pset)
    (hPin : ∀ n, (S.iters n).poset.P ∈ Pset ∧ (S.iters n).poset.le ∈ Pset ∧
      (extraZeroLift s c n).P ∈ Pset ∧ (extraZeroLift s c n).le ∈ Pset)
    (hEin : ∀ n k, (S.emb n k).fn ∈ Pset) :
    ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset) := by
  have hkm : S.kinds ∈ s.middle.carrier :=
    ((mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hk_H).1
  have hpm : params ∈ s.middle.carrier :=
    ((mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hp_H).1
  let pairKP : ZFSet.{u} := {S.kinds, params}
  have hKPm : pairKP ∈ s.middle.carrier := upair_mem hkm hpm
  have hKPH : pairKP ⊆ heredCardLtIn s.middle.carrier T.θ := fun z hz ↦ by
    rcases ZFSet.mem_pair.mp hz with rfl | rfl
    · exact hk_H
    · exact hp_H
  have hKPC : IsCountableIn s.middle.carrier pairKP :=
    isCountableIn_insert hkm (singleton_mem hpm) (isCountableIn_singleton hpm)
  let Mset := pairKP ∪ (Bset ∪ Pset)
  refine ⟨Mset, union_mem hKPm (union_mem hBM hPM),
    fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hKPH ·)
      (fun h ↦ (ZFSet.mem_union.mp h).elim (hBH ·) (hPH ·)),
    isCountableIn_union hKPm (union_mem hBM hPM) hKPC
      (isCountableIn_union hBM hPM hBC hPC),
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_pair.mpr (.inl rfl))),
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_pair.mpr (.inr rfl))),
    fun n ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (hBin n)))),
    fun n ↦ let ⟨h1, h2, h3, h4⟩ := hPin n
      ⟨ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h1))),
       ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h2))),
       ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h3))),
       ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h4)))⟩,
    fun n k ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (hEin n k))))⟩

/-- Exact `hgm_of` provider matching `IndExtState.limit_cf_omega_done` and
`RecChainInvariant.hgm_of`, using `exists_goodCutModel_of_middle_stage` and
`threadsFilter_isElemGeneric_auto` (NO false ground-membership hypothesis on
`S.kinds`, `S.books`, or `params`!). Reusable by both `2 Q S` and `6 Q S`. -/
theorem hgm_of_of_middle_stage_auto
    (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    (hMset : ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset)) :
    ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier T.θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s T.θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        extra ⊆ gm.middleSubmodel := by
  intro extra hexM hexH hexC
  have hδM : δ ∈ s.middle.carrier :=
    ((mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp
      (T.delta_mem_H_middle hδ_ord hδ_sub)).1
  have hδG : δ ∈ s.ground.carrier :=
    (isOrdinal_mem_genericExtension_iff s.generic hδ_ord).mp hδM
  have hδ_H_g : δ ∈ heredCardLtIn s.ground.carrier T.θ :=
    mem_heredCardLtIn_ground_of_middle T hδG (T.delta_mem_H_middle hδ_ord hδ_sub)
  obtain ⟨Mset, hMM, hMH, hMC, hkM, hpM, hbM, hPMin, hEmbin⟩ := hMset
  obtain ⟨gm, hPN, hLN, hXN, hJN, hgpN, hex'N⟩ :=
    exists_goodCutModel_containing_middle T (groundParams := {δ})
      (singleton_mem hδG) (fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ hδ_H_g)
      (isCountableIn_singleton hδG)
      (union_mem hexM hMM)
      (fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hexH ·) (hMH ·))
      (isCountableIn_union hexM hMM hexC hMC)
  have hthreads := threadsFilter_isElemGeneric_auto T gm hPN hLN
  refine ⟨gm, T.mk_modelParams S gm hPN hLN
    (hgpN (ZFSet.mem_singleton.mpr rfl))
    (hex'N (ZFSet.mem_union.mpr (.inr hkM)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hbM n))))
    (hex'N (ZFSet.mem_union.mpr (.inr hpM))) hXN hJN
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.2.1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.2.2)))
    hthreads,
    fun n k ↦ hex'N (ZFSet.mem_union.mpr (.inr (hEmbin n k))),
    fun z hz ↦ hex'N (ZFSet.mem_union.mpr (.inl hz))⟩

/-- Variant of `hgm_of_of_middle_stage_auto` that simultaneously absorbs a
prescribed countable `extra₀ ⊆ H(T.θ)^{s.middle}` (such as prefix stage
parameters along a cofinal sequence `seq : ℕ → δ`) into `gm.middleSubmodel`. -/
theorem hgm_of_of_middle_stage_auto_extra
    (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    (hMset : ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset))
    {extra₀ : ZFSet.{u}} (he₀M : extra₀ ∈ s.middle.carrier)
    (he₀H : extra₀ ⊆ heredCardLtIn s.middle.carrier T.θ)
    (he₀C : IsCountableIn s.middle.carrier extra₀) :
    ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier T.θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s T.θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        extra₀ ⊆ gm.middleSubmodel ∧
        extra ⊆ gm.middleSubmodel := by
  intro extra hexM hexH hexC
  obtain ⟨gm, mp, hEmb, hsub⟩ :=
    hgm_of_of_middle_stage_auto T S params hδ_ord hδ_sub hMset (extra₀ ∪ extra)
      (union_mem he₀M hexM)
      (fun z hz ↦ (ZFSet.mem_union.mp hz).elim (he₀H ·) (hexH ·))
      (isCountableIn_union he₀M hexM he₀C hexC)
  exact ⟨gm, mp, hEmb,
    fun z hz ↦ hsub (ZFSet.mem_union.mpr (.inl hz)),
    fun z hz ↦ hsub (ZFSet.mem_union.mpr (.inr hz))⟩

end TopologyByExample.Forcing.CaptureWideModels
