/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg

/-!
# Countable binary sequences under the continuum hypothesis

The binary sequences of countable length in a transitive model and their restrictions to smaller
ordinals. Under the continuum hypothesis there are only `ℵ₁` many of them.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The restriction of a binary sequence `t` to an ordinal `β`. -/
def restrictBin (t β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t

/-- The set of all binary sequences `t : α → 2` (`α ∈ ω₁^M`) in `M`. -/
def binSeqsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t)
    (TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)))

theorem delta0Pred_isFunc {c : ZFSet.{u}} (hcM : c ∈ M) :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ 0) c (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hMain : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 1, ∃ x ∈ ρ 0, ∃ y ∈ c, z = ZFSet.pair x y) ∧
      (∀ x ∈ ρ 0, ∃ y ∈ c, ZFSet.pair x y ∈ ρ 1 ∧ ∀ y' ∈ c, ZFSet.pair x y' ∈ ρ 1 → y' = y)) :=
    (Delta0Pred.ball hTrans 1 (Delta0Pred.bex hTrans 1 (Delta0Pred.bex_const hTrans hcM
      (Delta0Pred.isPair hTrans hNe 1 0 2)))).and
    (Delta0Pred.ball hTrans 0 (Delta0Pred.bex_const hTrans hcM
      ((Delta0Pred.pair_mem hTrans hNe 1 0 3).and
        (Delta0Pred.ball_const hTrans hcM
          ((Delta0Pred.pair_mem hTrans hNe 2 0 4).imp (Delta0Pred.eq hNe 0 1))))))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := hsub z hz; exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨y, _, hxy, huniq⟩ := htot x hx
      refine ⟨y, hxy, fun y' hxy' => ?_⟩
      obtain ⟨x', _, y'', hy'', hp⟩ := hsub _ hxy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact huniq y' hy'' hxy'
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz); exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨y, hxy, huniq⟩ := htot x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hsub hxy)).2, hxy, fun y' _ hxy' => huniq y' hxy'⟩

theorem binSeqsIn_mem : binSeqsIn M ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hP : Definable1 M (fun t => ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t) :=
    (Delta0Pred.bex_const hTrans aleph1In_mem (delta0Pred_isFunc h2M)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem aleph1In_mem h2M))

/-- A uniform family in `M` assigning to each `α ∈ ω₁^M` an injection `e_α : α ↪ ω`. -/
private theorem exists_countable_enum_family :
    ∃ E ∈ M, IsFunction E ∧ dom E = aleph1In M ∧
      (∀ α ∈ aleph1In M, apply E α ∈ M ∧ IsInjection α ZFSet.omega (apply E α)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let U := TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hUM : U ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem aleph1In_mem hW)
  obtain ⟨γ, hγM, hγOrd, u, huM, huFunc, huSurj⟩ := TransitiveModel.choice hUM
  have huFn := isFunction_of_isFunc huFunc
  have huDom := dom_eq_of_isFunc huFunc
  have hIsInj : Delta0Pred M (fun ρ => IsInjection (ρ 0) ZFSet.omega (ρ 1)) :=
    ((delta0Pred_isFunc hW).and
      (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 1 (Delta0Pred.ball_const hTrans hW
        ((Delta0Pred.pair_mem hTrans hNe 2 0 4).imp
          ((Delta0Pred.pair_mem hTrans hNe 1 0 4).imp (Delta0Pred.eq hNe 2 1))))))).of_iff
      fun _ _ => Iff.rfl
  let chooseE : ZFSet.{u} → ZFSet.{u} := fun α =>
    open Classical in
    if h : ∃ ξ ∈ γ, IsInjection α ZFSet.omega (apply u ξ) then
      let R : Set Ordinal.{u} := { d | ∃ ξ ∈ γ, IsInjection α ZFSet.omega (apply u ξ) ∧ d = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hi⟩ := h; ⟨ξ.rank, ξ, hξ, hi, rfl⟩
      apply u (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    else ∅
  have hChooseEMem : ∀ α ∈ aleph1In M, chooseE α ∈ M := fun α _ => by
    dsimp only [chooseE]; split_ifs with h
    · let R : Set Ordinal.{u} := { d | ∃ ξ ∈ γ, IsInjection α ZFSet.omega (apply u ξ) ∧ d = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hi⟩ := h; ⟨ξ.rank, ξ, hξ, hi, rfl⟩
      obtain ⟨ξ₀, hξ₀, _, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
        rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
      change apply u (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet ∈ M
      rw [hEq]; exact hTrans hUM (apply_mem_codomain huFunc hξ₀)
    · exact TransitiveModel.empty_mem M
  have hChooseEDef : Definable2 M (fun α e => e = chooseE α) := by
    have hAt : Delta0Pred M (fun ρ => ∃ f ∈ U, ZFSet.pair (ρ 0) f ∈ u ∧
        IsInjection (ρ 1) ZFSet.omega f) :=
      Delta0Pred.bex_const hTrans hUM
        ((Delta0Pred.pair_mem_const hTrans hNe huM 1 0).and
          (hIsInj.reindex (fun | 0 => 2 | 1 => 0 | n => n)))
    have hC1 : Delta0Pred M (fun ρ =>
        ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 1) ∈ u ∧ IsInjection (ρ 0) ZFSet.omega (ρ 1) ∧
          ∀ η ∈ ξ, ¬ (∃ f ∈ U, ZFSet.pair η f ∈ u ∧ IsInjection (ρ 0) ZFSet.omega f)) :=
      Delta0Pred.bex_const hTrans hγM
        ((Delta0Pred.pair_mem_const hTrans hNe huM 0 2).and
          ((hIsInj.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (Delta0Pred.ball hTrans 0 (hAt.reindex (fun | 0 => 0 | 1 => 2 | n => n)).not)))
    have hC2 : Delta0Pred M (fun ρ =>
        (∀ ξ ∈ γ, ¬ (∃ f ∈ U, ZFSet.pair ξ f ∈ u ∧ IsInjection (ρ 0) ZFSet.omega f)) ∧ ρ 1 = ∅) :=
      (Delta0Pred.ball_const hTrans hγM (hAt.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not).and
        (Delta0Pred.isEmpty hTrans hNe 1)
    refine (hC1.or hC2).toDefinable.of_iff fun ρ _ => ?_
    have hAtIff : ∀ ξ ∈ γ, (∃ f ∈ U, ZFSet.pair ξ f ∈ u ∧ IsInjection (ρ 0) ZFSet.omega f) ↔
        IsInjection (ρ 0) ZFSet.omega (apply u ξ) := fun ξ hξ =>
      ⟨fun ⟨f, _, hξf, hi⟩ => (apply_eq_of_mem huFn hξf) ▸ hi,
       fun hi => ⟨apply u ξ, apply_mem_codomain huFunc hξ,
         pair_apply_mem huFn (huDom.symm ▸ hξ), hi⟩⟩
    dsimp only [chooseE]; split_ifs with h
    · let R : Set Ordinal.{u} :=
        { d | ∃ ξ ∈ γ, IsInjection (ρ 0) ZFSet.omega (apply u ξ) ∧ d = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hi⟩ := h; ⟨ξ.rank, ξ, hξ, hi, rfl⟩
      obtain ⟨ξ₀, hξ₀, hi₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
        rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
      change _ ↔ ρ 1 = apply u (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
      rw [hEq]
      constructor
      · rintro (⟨ξ, hξ, hξf, hif, hmin⟩ | ⟨hno, _⟩)
        · have hfeq : ρ 1 = apply u ξ := (apply_eq_of_mem huFn hξf).symm
          have hξeq : ξ = ξ₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ) (hγOrd.mem hξ₀) with
              hlt | heq | hgt
            · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
                ⟨ξ, hξ, hfeq ▸ hif, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
            · exact heq
            · exact (hmin ξ₀ hgt ((hAtIff ξ₀ hξ₀).mpr hi₀)).elim
          rwa [hξeq] at hfeq
        · exact (hno ξ₀ hξ₀ ((hAtIff ξ₀ hξ₀).mpr hi₀)).elim
      · intro heq; rw [heq]; left
        refine ⟨ξ₀, hξ₀, pair_apply_mem huFn (huDom.symm ▸ hξ₀), hi₀, fun η hη hηi => ?_⟩
        have hηγ := hγOrd.isTransitive.mem_trans hη hξ₀
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
          ⟨η, hηγ, (hAtIff η hηγ).mp hηi, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    · constructor
      · rintro (⟨ξ, hξ, hξf, hif, _⟩ | ⟨_, heq⟩)
        · exact (h ⟨ξ, hξ, (apply_eq_of_mem huFn hξf) ▸ hif⟩).elim
        · exact heq
      · intro heq; right
        exact ⟨fun ξ hξ hξi => h ⟨ξ, hξ, (hAtIff ξ hξ).mp hξi⟩, heq⟩
  obtain ⟨E, hEM, hEFn, hEdom, hEapp⟩ := mkFuncIn_mem aleph1In_mem hChooseEMem hChooseEDef
  refine ⟨E, hEM, hEFn, hEdom, fun α hα => ⟨hEapp α hα ▸ hChooseEMem α hα, ?_⟩⟩
  rw [hEapp α hα]
  obtain ⟨f, hfM, hfInj⟩ := isCountableIn_of_mem_aleph1In (M := M) hα
  have hfU : f ∈ U :=
    (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem hW)).mpr
      ⟨hfM, fun z hz => by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans ha hα, hb⟩⟩
  obtain ⟨ξ, hξ, hξf⟩ := huSurj f hfU
  have hex : ∃ ξ' ∈ γ, IsInjection α ZFSet.omega (apply u ξ') :=
    ⟨ξ, hξ, (apply_eq_of_mem huFn hξf).symm ▸ hfInj⟩
  dsimp only [chooseE]; split_ifs
  let R : Set Ordinal.{u} :=
    { d | ∃ ξ' ∈ γ, IsInjection α ZFSet.omega (apply u ξ') ∧ d = ξ'.rank }
  have hRne : R.Nonempty := let ⟨ξ', hξ', hi⟩ := hex; ⟨ξ'.rank, ξ', hξ', hi, rfl⟩
  obtain ⟨ξ₀, hξ₀, hi₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
  have hEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
    rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
  change IsInjection α ZFSet.omega
    (apply u (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet)
  rwa [hEq]

/-- Under `CH`, there is an injection `c : binSeqsIn M ↪ aleph1In M` in `M`. -/
theorem hasInjectionIn_binSeqsIn_aleph1 (hCH : CHIn M) :
    HasInjectionIn M (binSeqsIn M) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h1M : zfNat.{u} 1 ∈ M := hTrans hW (zfNat_mem_omega 1)
  let U := TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hUM : U ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem aleph1In_mem hW)
  obtain ⟨E, hEM, hEFn, hEdom, hEProp⟩ := exists_countable_enum_family (M := M)
  have hEInj : ∀ α ∈ aleph1In M, IsInjection α ZFSet.omega (apply E α) := fun α hα =>
    (hEProp α hα).2
  -- Code `t ∈ BinSeqs` as `(dom t, { n ∈ ω | ∃ β ∈ dom t, (β, 1) ∈ t ∧ (β, n) ∈ E(dom t) })`.
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have hCodeSetMem : ∀ t ∈ binSeqsIn M, ∀ α ∈ aleph1In M,
      ZFSet.sep (fun n => ∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧
        ZFSet.pair β n ∈ apply E α) ZFSet.omega ∈ M := fun t ht α hα1 => by
    have hP0 : Definable1 M (fun n => ∃ β ∈ α,
        (∃ b ∈ zfNat.{u} 2, b = zfNat.{u} 1 ∧ ZFSet.pair β b ∈ t) ∧
        ZFSet.pair β n ∈ apply E α) :=
      (Delta0Pred.bex_const hTrans (hTrans aleph1In_mem hα1)
        ((Delta0Pred.bex_const hTrans h2M
          ((Delta0Pred.eq_const h1M 0).and
            (Delta0Pred.pair_mem_const hTrans hNe (hTrans binSeqsIn_mem ht) 1 0))).and
          (Delta0Pred.pair_mem_const hTrans hNe (hEProp α hα1).1 0 1))).toDefinable
    exact TransitiveModel.sep_mem_of_definable
      (hP0.of_iff fun _ _ => exists_congr fun β => and_congr_right fun _ =>
        and_congr_left fun _ => ⟨fun ⟨b, _, hb, hm⟩ => hb ▸ hm, fun hm => ⟨zfNat 1, h12, rfl, hm⟩⟩)
      hW
  have hCodeInj : HasInjectionIn M (binSeqsIn M)
      (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)) := by
    let G := ZFSet.sep (fun pr => ∃ t ∈ binSeqsIn M, ∃ α ∈ aleph1In M,
        ZFSet.IsFunc α (zfNat.{u} 2) t ∧ ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
          pr = ZFSet.pair t (ZFSet.pair α S) ∧
          ∃ e ∈ U, ZFSet.pair α e ∈ E ∧
            (∀ n ∈ S, n ∈ ZFSet.omega ∧
              ∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ e) ∧
            (∀ n ∈ ZFSet.omega,
              (∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ e) → n ∈ S))
      (ZFSet.prod (binSeqsIn M)
        (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)))
    have hGM : G ∈ M := by
      have hCod := TransitiveModel.prod_mem aleph1In_mem hPowW
      have hP : Definable1 M (fun pr => ∃ t ∈ binSeqsIn M, ∃ α ∈ aleph1In M,
          ZFSet.IsFunc α (zfNat.{u} 2) t ∧ ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
            (∃ aS ∈ ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
              aS = ZFSet.pair α S ∧ pr = ZFSet.pair t aS) ∧
            ∃ e ∈ U, ZFSet.pair α e ∈ E ∧
              (∀ n ∈ S, n ∈ ZFSet.omega ∧
                ∃ β ∈ α, (∃ b ∈ zfNat.{u} 2, b = zfNat.{u} 1 ∧ ZFSet.pair β b ∈ t) ∧
                  ZFSet.pair β n ∈ e) ∧
              (∀ n ∈ ZFSet.omega,
                (∃ β ∈ α, (∃ b ∈ zfNat.{u} 2, b = zfNat.{u} 1 ∧ ZFSet.pair β b ∈ t) ∧
                  ZFSet.pair β n ∈ e) → n ∈ S)) :=
        (Delta0Pred.bex_const hTrans binSeqsIn_mem (Delta0Pred.bex_const hTrans aleph1In_mem
          ((delta0Pred_isFunc h2M).and
            (Delta0Pred.bex_const hTrans hPowW
              ((Delta0Pred.bex_const hTrans hCod
                ((Delta0Pred.isPair hTrans hNe 2 1 0).and
                  (Delta0Pred.isPair hTrans hNe 3 0 4))).and
               (Delta0Pred.bex_const hTrans hUM
                 ((Delta0Pred.pair_mem_const hTrans hNe hEM 2 0).and
                   ((Delta0Pred.ball hTrans 1
                     ((Delta0Pred.mem_const hW 0).and
                       (Delta0Pred.bex hTrans 3
                         ((Delta0Pred.bex_const hTrans h2M
                           ((Delta0Pred.eq_const h1M 0).and
                             (Delta0Pred.pair_mem hTrans hNe 1 0 6))).and
                          (Delta0Pred.pair_mem hTrans hNe 0 1 2))))).and
                    (Delta0Pred.ball_const hTrans hW
                      ((Delta0Pred.bex hTrans 3
                        ((Delta0Pred.bex_const hTrans h2M
                          ((Delta0Pred.eq_const h1M 0).and
                            (Delta0Pred.pair_mem hTrans hNe 1 0 6))).and
                         (Delta0Pred.pair_mem hTrans hNe 0 1 2))).imp
                       (Delta0Pred.mem hNe 0 2))))))))))).toDefinable
      have hP' : Definable1 M (fun pr => ∃ t ∈ binSeqsIn M, ∃ α ∈ aleph1In M,
          ZFSet.IsFunc α (zfNat.{u} 2) t ∧ ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
            pr = ZFSet.pair t (ZFSet.pair α S) ∧
            ∃ e ∈ U, ZFSet.pair α e ∈ E ∧
              (∀ n ∈ S, n ∈ ZFSet.omega ∧
                ∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ e) ∧
              (∀ n ∈ ZFSet.omega,
                (∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ e) → n ∈ S)) :=
        hP.of_iff fun _ _ => exists_congr fun t => and_congr_right fun _ =>
          exists_congr fun α => and_congr_right fun hα => and_congr_right fun _ =>
            exists_congr fun S => and_congr_right fun hS =>
              and_congr
                ⟨fun ⟨aS, _, haS, hp⟩ => haS ▸ hp,
                 fun hp => ⟨ZFSet.pair α S, ZFSet.pair_mem_prod.mpr ⟨hα, hS⟩, rfl, hp⟩⟩
                (exists_congr fun e => and_congr_right fun _ => and_congr_right fun _ =>
                  and_congr
                    (forall_congr' fun n => imp_congr_right fun _ => and_congr_right fun _ =>
                      exists_congr fun β => and_congr_right fun _ => and_congr_left fun _ =>
                        ⟨fun ⟨b, _, hb, hm⟩ => hb ▸ hm, fun hm => ⟨zfNat 1, h12, rfl, hm⟩⟩)
                    (forall_congr' fun n => imp_congr_right fun _ => imp_congr
                      (exists_congr fun β => and_congr_right fun _ => and_congr_left fun _ =>
                        ⟨fun ⟨b, _, hb, hm⟩ => hb ▸ hm, fun hm => ⟨zfNat 1, h12, rfl, hm⟩⟩)
                      Iff.rfl))
      exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem binSeqsIn_mem hCod)
    have hEαU : ∀ α ∈ aleph1In M, apply E α ∈ U := fun α hα => by
      have hi := hEInj α hα
      exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem hW)).mpr
        ⟨(hEProp α hα).1, fun z hz => by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans ha hα, hb⟩⟩
    have hGmem : ∀ t α S, ZFSet.pair t (ZFSet.pair α S) ∈ G ↔
        t ∈ binSeqsIn M ∧ α = dom t ∧ S = ZFSet.sep (fun n => ∃ β ∈ α,
          ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ apply E α) ZFSet.omega := by
      intro t α S; constructor
      · intro hmem
        obtain ⟨_, t', ht', α', hα', htF, S', _, hpr, e, _, hαe, hf, hb⟩ := ZFSet.mem_sep.mp hmem
        obtain ⟨rfl, hpr2⟩ := ZFSet.pair_inj.mp hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr2
        have heq : e = apply E α := (apply_eq_of_mem hEFn hαe).symm
        refine ⟨ht', (dom_eq_of_isFunc htF).symm, ?_⟩
        ext n; rw [ZFSet.mem_sep]; rw [heq] at hf hb
        exact ⟨hf n, fun ⟨h1, h2⟩ => hb n h1 h2⟩
      · rintro ⟨ht, hα, hS⟩
        obtain ⟨_, α', hα'1, htF⟩ := ZFSet.mem_sep.mp ht
        have hαeq : α = α' := hα.trans (dom_eq_of_isFunc htF)
        subst hαeq
        have hSM : S ∈ M := hS ▸ hCodeSetMem t ht α hα'1
        have hSP : S ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          (TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, hS ▸ ZFSet.sep_subset⟩
        refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hα'1, hSP⟩⟩,
          t, ht, α, hα'1, htF, S, hSP, rfl, apply E α, hEαU α hα'1,
          pair_apply_mem hEFn (hEdom.symm ▸ hα'1), ?_, ?_⟩
        · intro n hn; exact ZFSet.mem_sep.mp (hS ▸ hn)
        · intro n hnw hex; exact hS ▸ ZFSet.mem_sep.mpr ⟨hnw, hex⟩
    refine ⟨G, hGM, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun t₁ ht₁ t₂ ht₂ w hw h1 h2 => ?_⟩
    · obtain ⟨_, α, hα1, htF⟩ := ZFSet.mem_sep.mp ht
      let S := ZFSet.sep (fun n => ∃ β ∈ α,
        ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ apply E α) ZFSet.omega
      refine ⟨ZFSet.pair α S, (hGmem t α S).mpr ⟨ht, (dom_eq_of_isFunc htF).symm, rfl⟩,
        fun w hw => ?_⟩
      obtain ⟨_, _, _, α', _, _, S', _, hpr, _⟩ := ZFSet.mem_sep.mp hw
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
      obtain ⟨_, hα', hS'⟩ := (hGmem t α' S').mp hw
      have hαeq : α' = α := hα'.trans (dom_eq_of_isFunc htF)
      subst hαeq; rw [hS']
    · obtain ⟨α, _, S, _, rfl⟩ := ZFSet.mem_prod.mp hw
      obtain ⟨_, hα1, hS1⟩ := (hGmem t₁ α S).mp h1
      obtain ⟨_, hα2, hS2⟩ := (hGmem t₂ α S).mp h2
      obtain ⟨_, α₁, hα₁1, ht₁F⟩ := ZFSet.mem_sep.mp ht₁
      obtain ⟨_, α₂, hα₂1, ht₂F⟩ := ZFSet.mem_sep.mp ht₂
      have he1 : α₁ = α := (dom_eq_of_isFunc ht₁F).symm.trans hα1.symm
      have he2 : α₂ = α := (dom_eq_of_isFunc ht₂F).symm.trans hα2.symm
      rw [he1] at hα₁1 ht₁F; rw [he2] at hα₂1 ht₂F
      have hEαInj := hEInj α hα₁1
      -- Show `t₁ = t₂` extensionality on `α × 2`!
      have hBit : ∀ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t₁ ↔ ZFSet.pair β (zfNat.{u} 1) ∈ t₂ := by
        intro β hβ
        obtain ⟨n, hβn, _⟩ := hEαInj.1.2 β hβ
        have hnw := (ZFSet.pair_mem_prod.mp (hEαInj.1.1 hβn)).2
        have h1iff : n ∈ S ↔ ZFSet.pair β (zfNat.{u} 1) ∈ t₁ := by
          rw [hS1, ZFSet.mem_sep]
          refine ⟨fun ⟨_, β', hβ', hb1, hβ'n⟩ => ?_, fun h => ⟨hnw, β, hβ, h, hβn⟩⟩
          exact (hEαInj.2 β' hβ' β hβ n hnw hβ'n hβn) ▸ hb1
        have h2iff : n ∈ S ↔ ZFSet.pair β (zfNat.{u} 1) ∈ t₂ := by
          rw [hS2, ZFSet.mem_sep]
          refine ⟨fun ⟨_, β', hβ', hb1, hβ'n⟩ => ?_, fun h => ⟨hnw, β, hβ, h, hβn⟩⟩
          exact (hEαInj.2 β' hβ' β hβ n hnw hβ'n hβn) ▸ hb1
        exact h1iff.symm.trans h2iff
      ext z; constructor <;> intro hz
      · obtain ⟨β, hβ, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (ht₁F.1 hz)
        rcases ZFSet.mem_insert_iff.mp hb2 with rfl | hb1
        · exact (hBit β hβ).mp hz
        · rcases ZFSet.mem_insert_iff.mp hb1 with rfl | hb0
          · obtain ⟨b₂, hb₂m, _⟩ := ht₂F.2 β hβ
            rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (ht₂F.1 hb₂m)).2 with
              rfl | hb₂1
            · have h01 := (isFunction_of_isFunc ht₁F).2 β ∅ (zfNat.{u} 1) hz ((hBit β hβ).mpr hb₂m)
              have h0in1 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
              exact (ZFSet.notMem_empty ∅ (h01 ▸ h0in1)).elim
            · rcases ZFSet.mem_insert_iff.mp hb₂1 with rfl | hb₂0
              · exact hb₂m
              · exact (ZFSet.notMem_empty _ hb₂0).elim
          · exact (ZFSet.notMem_empty _ hb0).elim
      · obtain ⟨β, hβ, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (ht₂F.1 hz)
        rcases ZFSet.mem_insert_iff.mp hb2 with rfl | hb1
        · exact (hBit β hβ).mpr hz
        · rcases ZFSet.mem_insert_iff.mp hb1 with rfl | hb0
          · obtain ⟨b₁, hb₁m, _⟩ := ht₁F.2 β hβ
            rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (ht₁F.1 hb₁m)).2 with
              rfl | hb₁1
            · have h01 := (isFunction_of_isFunc ht₂F).2 β ∅ (zfNat.{u} 1) hz ((hBit β hβ).mp hb₁m)
              have h0in1 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
              exact (ZFSet.notMem_empty ∅ (h01 ▸ h0in1)).elim
            · rcases ZFSet.mem_insert_iff.mp hb₁1 with rfl | hb₁0
              · exact hb₁m
              · exact (ZFSet.notMem_empty _ hb₁0).elim
          · exact (ZFSet.notMem_empty _ hb0).elim
  -- Compose `binSeqsIn M ↪ ω₁^M × 𝒫^M(ω) ↪ ω₁^M × ω₁^M ↪ ω₁^M`!
  exact hasInjectionIn_trans binSeqsIn_mem
    (TransitiveModel.prod_mem aleph1In_mem hPowW) aleph1In_mem hCodeInj
    (hasInjectionIn_trans (TransitiveModel.prod_mem aleph1In_mem hPowW)
      (TransitiveModel.prod_mem (aleph1In_mem (M := M)) (aleph1In_mem (M := M))) aleph1In_mem
      (hasInjectionIn_prod_map aleph1In_mem hPowW aleph1In_mem aleph1In_mem
        (hasInjectionIn_refl aleph1In_mem) hCH)
      (hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In))

end TopologyByExample.Forcing
