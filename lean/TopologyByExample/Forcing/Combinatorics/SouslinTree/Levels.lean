/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.BinarySequences
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The levels of a Souslin tree from `♢`

The recursive definition of the levels of a normal binary tree of height `ω₁`. At a limit level,
only branches are added which pass through a given maximal antichain of the tree built so far,
whenever `♢` guesses such an antichain. The file defines the step of the recursion and shows that it
is definable in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem restrictBin_subset (t β : ZFSet.{u}) : restrictBin t β ⊆ t := ZFSet.sep_subset

theorem mem_restrictBin {t β p : ZFSet.{u}} :
    p ∈ restrictBin t β ↔ p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b :=
  ZFSet.mem_sep

theorem restrictBin_isFunc {α β t : ZFSet.{u}}
    (hβα : β ⊆ α) (ht : ZFSet.IsFunc α (zfNat.{u} 2) t) :
    ZFSet.IsFunc β (zfNat.{u} 2) (restrictBin t β) := by
  refine ⟨fun z hz => ?_, fun γ hγ => ?_⟩
  · obtain ⟨_, γ, hγ, b, hb, rfl⟩ := mem_restrictBin.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγ, hb⟩
  · obtain ⟨b, hγb, huniq⟩ := ht.2 γ (hβα hγ)
    have hb2 := (ZFSet.pair_mem_prod.mp (ht.1 hγb)).2
    refine ⟨b, mem_restrictBin.mpr ⟨hγb, γ, hγ, b, hb2, rfl⟩,
      fun b' hb' => huniq b' (mem_restrictBin.mp hb').1⟩

theorem restrictBin_mem {t β : ZFSet.{u}} (htM : t ∈ M) (hβM : β ∈ M) :
    restrictBin t β ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hP : Definable1 M (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) :=
    (Delta0Pred.bex_const hTrans hβM (Delta0Pred.bex_const hTrans h2M
      (Delta0Pred.isPair hTrans hNe 1 0 2))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP htM

theorem restrictBin_eq_self {α t : ZFSet.{u}} (ht : ZFSet.IsFunc α (zfNat.{u} 2) t) :
    restrictBin t α = t := by
  ext p; rw [mem_restrictBin]
  exact ⟨And.left, fun hp =>
    let ⟨γ, hγ, b, hb, heq⟩ := ZFSet.mem_prod.mp (ht.1 hp)
    ⟨hp, γ, hγ, b, hb, heq⟩⟩

/-- If `t ⊆ s` are binary sequences, then `t` is the restriction of `s` to the length of `t`. -/
theorem restrictBin_of_subset {α β t s : ZFSet.{u}}
    (ht : ZFSet.IsFunc α (zfNat.{u} 2) t) (hs : ZFSet.IsFunc β (zfNat.{u} 2) s)
    (hts : t ⊆ s) : restrictBin s α = t := by
  ext p; rw [mem_restrictBin]
  constructor
  · rintro ⟨hps, γ, hγ, b, _, rfl⟩
    obtain ⟨b', hγb', _⟩ := ht.2 γ hγ
    have heq := (isFunction_of_isFunc hs).2 γ b b' hps (hts hγb')
    exact heq ▸ hγb'
  · intro hpt
    obtain ⟨γ, hγ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hpt)
    exact ⟨hts hpt, γ, hγ, b, hb, rfl⟩

theorem insert_bin_isFunc {α t b : ZFSet.{u}} (hαOrd : ZFSet.IsOrdinal α)
    (ht : ZFSet.IsFunc α (zfNat.{u} 2) t) (hb : b ∈ zfNat.{u} 2) :
    ZFSet.IsFunc (insert α α) (zfNat.{u} 2) (insert (ZFSet.pair α b) t) := by
  refine ⟨fun z hz => ?_, fun γ hγ => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzt
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hb⟩
    · obtain ⟨γ, hγ, c, hc, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hzt)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hc⟩
  · rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγα
    · refine ⟨b, ZFSet.mem_insert _ _, fun b' hb' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hb' with hp | hmem
      · exact (ZFSet.pair_inj.mp hp).2
      · exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (ht.1 hmem)).1).elim
    · obtain ⟨c, hγc, huniq⟩ := ht.2 γ hγα
      refine ⟨c, ZFSet.mem_insert_of_mem _ hγc, fun c' hc' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hc' with hp | hmem
      · exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hp).1 ▸ hγα)).elim
      · exact huniq c' hmem

private theorem delta0Pred_isRestrictBin :
    Delta0Pred M (fun ρ => ρ 2 = restrictBin (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hMain : Delta0Pred M (fun ρ =>
      (∀ p ∈ ρ 2, p ∈ ρ 0 ∧ ∃ γ ∈ ρ 1, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) ∧
      (∀ p ∈ ρ 0, (∃ γ ∈ ρ 1, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) → p ∈ ρ 2)) :=
    (Delta0Pred.ball hTrans 2
      ((Delta0Pred.mem hNe 0 1).and
        (Delta0Pred.bex hTrans 2 (Delta0Pred.bex_const hTrans h2M
          (Delta0Pred.isPair hTrans hNe 1 0 2))))).and
    (Delta0Pred.ball hTrans 0
      ((Delta0Pred.bex hTrans 2 (Delta0Pred.bex_const hTrans h2M
        (Delta0Pred.isPair hTrans hNe 1 0 2))).imp
        (Delta0Pred.mem hNe 0 3)))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hf, hb⟩; ext p; rw [mem_restrictBin]
    exact ⟨hf p, fun ⟨h1, h2⟩ => hb p h1 h2⟩
  · intro heq; rw [heq]
    exact ⟨fun p hp => mem_restrictBin.mp hp, fun p h1 h2 => mem_restrictBin.mpr ⟨h1, h2⟩⟩

/-- `A` is a maximal antichain inside a set of binary sequences `Tsub`. -/
def IsMaxAntichainIn (Tsub A : ZFSet.{u}) : Prop :=
  A ⊆ Tsub ∧
  (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) ∧
  (∀ x ∈ Tsub, ∃ a ∈ A, a ⊆ x ∨ x ⊆ a)

/-- Every antichain of a set `T`, ordered by inclusion, is contained in a maximal antichain. -/
theorem exists_maxAntichain_extending {T A : ZFSet.{u}} (hTM : T ∈ M) (hAM : A ∈ M) (hAT : A ⊆ T)
    (hAanti : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) : ∃ A' ∈ M, A ⊆ A' ∧ IsMaxAntichainIn T A' := by
  obtain ⟨B, hB, hAB, hBT, hBa, hm⟩ := exists_maximal_pairwise hTM hAM
    (R := fun x y ↦ ¬ x ⊆ y ∧ ¬ y ⊆ x) (by zfdef) (fun _ _ h ↦ h.symm) hAT fun x hx y hy h ↦
      ⟨hAanti x hx y hy h, hAanti y hy x hx h.symm⟩
  refine ⟨B, hB, hAB, hBT, fun x hx y hy h ↦ (hBa x hx y hy h).1, fun t ht ↦ ?_⟩
  rcases hm t ht with h | ⟨q, hq, h⟩
  · exact ⟨t, h, .inl fun _ h ↦ h⟩
  · exact ⟨q, hq, by tauto⟩

private theorem delta0Pred_isMaxAntichainIn :
    Delta0Pred M (fun ρ => IsMaxAntichainIn (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  exact ((Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).and
    ((Delta0Pred.ball hTrans 1 (Delta0Pred.ball hTrans 2
      ((Delta0Pred.eq hNe 1 0).not.imp
        (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).not))).and
     (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 2
       ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).or
        (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1))))))).of_iff fun _ _ => Iff.rfl

/-- `s` is a valid limit branch of length `α` through `t ∈ Tsub`, sealing `A` when `A` is a
maximal antichain of `Tsub`. -/
def SealedBranch (M : Set ZFSet.{u}) [TransitiveModel M]
    (α Tsub A t s : ZFSet.{u}) : Prop :=
  s ∈ binSeqsIn M ∧ ZFSet.IsFunc α (zfNat.{u} 2) s ∧ t ⊆ s ∧
  (∀ β ∈ α, restrictBin s β ∈ Tsub) ∧
  (IsMaxAntichainIn Tsub A → ∃ a ∈ A, a ⊆ s)

/-- Being a branch which seals `A` is a `Δ₀` property. -/
theorem delta0Pred_sealedBranch :
    Delta0Pred M (fun ρ => SealedBranch M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hMain : Delta0Pred M (fun ρ =>
      ρ 4 ∈ binSeqsIn M ∧ ZFSet.IsFunc (ρ 0) (zfNat.{u} 2) (ρ 4) ∧
      (∀ p ∈ ρ 3, p ∈ ρ 4) ∧
      (∀ β ∈ ρ 0, ∃ u ∈ ρ 1, u = restrictBin (ρ 4) β) ∧
      (IsMaxAntichainIn (ρ 1) (ρ 2) → ∃ a ∈ ρ 2, ∀ p ∈ a, p ∈ ρ 4)) :=
    (Delta0Pred.mem_const binSeqsIn_mem 4).and
      (((delta0Pred_isFunc h2M).reindex (fun | 0 => 0 | 1 => 4 | n => n)).and
        ((Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 5)).and
          ((Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 2
            (delta0Pred_isRestrictBin.reindex (fun | 0 => 6 | 1 => 1 | 2 => 0 | n => n)))).and
           ((delta0Pred_isMaxAntichainIn.reindex (fun | 0 => 1 | 1 => 2 | n => n)).imp
             (Delta0Pred.bex hTrans 2 (Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 6)))))))
  refine hMain.of_iff fun _ _ => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun _ => and_congr_left fun _ => forall_congr' fun β =>
      imp_congr_right fun _ => ⟨fun ⟨u, hu, heq⟩ => heq ▸ hu, fun h => ⟨_, h, rfl⟩⟩

/-- Union of all earlier tree levels stored in `r` below `α`. -/
def souslinLevelsBelow (M : Set ZFSet.{u}) [TransitiveModel M] (α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ β ∈ α, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
    ZFSet.pair β L ∈ r ∧ t ∈ L) (binSeqsIn M)

/-- Guessed subset `A_α = { t ∈ souslinLevelsBelow α r | c(t) ∈ D(α) }` at stage `α`. -/
def souslinGuessedSet (M : Set ZFSet.{u}) [TransitiveModel M]
    (D c α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => t ∈ souslinLevelsBelow M α r ∧
    ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
      ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair α a ∈ D ∧ ξ ∈ a) (binSeqsIn M)

/-- Recursive level builder for Jensen's Souslin tree from `D` and `c : binSeqsIn M ↪ ω₁^M`. -/
def souslinLevelStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (D c α r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if α = ∅ then {∅}
  else if ∃ β ∈ α, α = insert β β then
    ZFSet.sep (fun s => ∃ β ∈ α, α = insert β β ∧
      ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ r ∧
        ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β b) t) (binSeqsIn M)
  else
    let Tsub := souslinLevelsBelow M α r
    let A := souslinGuessedSet M D c α r
    ZFSet.sep (fun s => ∃ t ∈ Tsub, SealedBranch M α Tsub A t s ∧
      ∀ s' ∈ binSeqsIn M, SealedBranch M α Tsub A t s' →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) (binSeqsIn M)

private theorem delta0Pred_eq_souslinLevelsBelow :
    Delta0Pred M (fun ρ => ρ 2 = souslinLevelsBelow M (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowB : TransitiveModel.powersetIn M (binSeqsIn M) ∈ M :=
    TransitiveModel.powersetIn_mem binSeqsIn_mem
  have hIn : Delta0Pred M (fun ρ =>
      ∃ β ∈ ρ 1, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
        ZFSet.pair β L ∈ ρ 2 ∧ ρ 0 ∈ L) :=
    Delta0Pred.bex hTrans 1 (Delta0Pred.bex_const hTrans hPowB
      ((Delta0Pred.pair_mem hTrans hNe 1 0 4).and (Delta0Pred.mem hNe 2 0)))
  have hMain : Delta0Pred M (fun ρ =>
      (∀ t ∈ ρ 2, t ∈ binSeqsIn M ∧
        ∃ β ∈ ρ 0, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
          ZFSet.pair β L ∈ ρ 1 ∧ t ∈ L) ∧
      (∀ t ∈ binSeqsIn M,
        (∃ β ∈ ρ 0, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
          ZFSet.pair β L ∈ ρ 1 ∧ t ∈ L) → t ∈ ρ 2)) :=
    (Delta0Pred.ball hTrans 2 ((Delta0Pred.mem_const binSeqsIn_mem 0).and hIn)).and
    (Delta0Pred.ball_const hTrans binSeqsIn_mem (hIn.imp (Delta0Pred.mem hNe 0 3)))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hf, hb⟩; ext t; rw [souslinLevelsBelow, ZFSet.mem_sep]
    exact ⟨hf t, fun ⟨h1, h2⟩ => hb t h1 h2⟩
  · intro heq; rw [heq]
    exact ⟨fun t ht => ZFSet.mem_sep.mp ht, fun t h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩

/-- The union of the earlier levels belongs to the model. -/
theorem souslinLevelsBelow_mem {α r : ZFSet.{u}} (hαM : α ∈ M) (hrM : r ∈ M) :
    souslinLevelsBelow M α r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowB : TransitiveModel.powersetIn M (binSeqsIn M) ∈ M :=
    TransitiveModel.powersetIn_mem binSeqsIn_mem
  have hP : Definable1 M (fun t => ∃ β ∈ α, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
      ZFSet.pair β L ∈ r ∧ t ∈ L) :=
    (Delta0Pred.bex_const hTrans hαM (Delta0Pred.bex_const hTrans hPowB
      ((Delta0Pred.pair_mem_const hTrans hNe hrM 1 0).and (Delta0Pred.mem hNe 2 0)))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP binSeqsIn_mem

/-- The guessed set of nodes belongs to the model. -/
theorem souslinGuessedSet_mem {D c α r : ZFSet.{u}} (hDM : D ∈ M) (hcM : c ∈ M)
    (hαM : α ∈ M) (hrM : r ∈ M) : souslinGuessedSet M D c α r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hTM := souslinLevelsBelow_mem hαM hrM
  have hP : Definable1 M (fun t => t ∈ souslinLevelsBelow M α r ∧
      ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
        ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair α a ∈ D ∧ ξ ∈ a) :=
    ((Delta0Pred.mem_const hTM 0).and
      (Delta0Pred.bex_const hTrans aleph1In_mem
        ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).and
          (Delta0Pred.bex_const hTrans hPow1
            (((Delta0Pred.pair_mem_const hTrans hNe hDM 0 1).spec hαM).and
              (Delta0Pred.mem hNe 1 0)))))).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP binSeqsIn_mem

/-- The next level of the tree belongs to the model. -/
theorem souslinLevelStep_mem {D c α r : ZFSet.{u}} (hDM : D ∈ M) (hcM : c ∈ M)
    (hαM : α ∈ M) (hrM : r ∈ M) : souslinLevelStep M D c α r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hPowB : TransitiveModel.powersetIn M (binSeqsIn M) ∈ M :=
    TransitiveModel.powersetIn_mem binSeqsIn_mem
  dsimp only [souslinLevelStep]
  split_ifs
  · exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  · have hP0 : Definable1 M (fun s => ∃ β ∈ α, (∃ a ∈ M, a = α ∧ a = insert β β) ∧
        ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ r ∧
          ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2,
            (∃ p ∈ ZFSet.prod α (zfNat.{u} 2), p = ZFSet.pair β b ∧
              (∀ z ∈ s, z = p ∨ z ∈ t) ∧ p ∈ s ∧ (∀ z ∈ t, z ∈ s))) :=
      (DefinablePred.bex_const hTrans hαM
        ((DefinablePred.ex (((Delta0Pred.eq_const hαM 0).and
            (Delta0Pred.isSucc hTrans hNe 1 0)).toDefinable)).and
          (DefinablePred.bex_const hTrans hPowB
            ((Delta0Pred.pair_mem_const hTrans hNe hrM 1 0).toDefinable.and
              (DefinablePred.bex hTrans 0 (DefinablePred.bex_const hTrans h2M
                (DefinablePred.bex_const hTrans (TransitiveModel.prod_mem hαM h2M)
                  (((Delta0Pred.isPair hTrans hNe 4 1 0).and
                    ((Delta0Pred.ball hTrans 5 ((Delta0Pred.eq hNe 0 1).or
                        (Delta0Pred.mem hNe 0 3))).and
                      ((Delta0Pred.mem hNe 0 5).and
                        (Delta0Pred.ball hTrans 2
                          (Delta0Pred.mem hNe 0 6))))).toDefinable)))))))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP : Definable1 M (fun s => ∃ β ∈ α, α = insert β β ∧
        ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ r ∧
          ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β b) t) :=
      hP0.of_iff fun ρ _ => exists_congr fun β => and_congr_right fun hβ =>
        and_congr ⟨fun ⟨_, _, h1, h2⟩ => h1 ▸ h2, fun h => ⟨α, hαM, rfl, h⟩⟩
          (exists_congr fun L => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun t => and_congr_right fun _ => exists_congr fun b =>
              and_congr_right fun hb =>
                ⟨fun ⟨p, _, hp, h1, h2, h3⟩ => ZFSet.ext fun z => by
                  rw [ZFSet.mem_insert_iff]
                  exact ⟨fun hz => hp ▸ h1 z hz, fun hz => hz.elim (fun h => h ▸ hp ▸ h2) (h3 z)⟩,
                 fun hs => ⟨ZFSet.pair β b, ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩, rfl,
                   fun z hz => ZFSet.mem_insert_iff.mp (hs ▸ hz), hs ▸ ZFSet.mem_insert _ _,
                   fun z hz => hs ▸ ZFSet.mem_insert_of_mem _ hz⟩⟩)
    exact TransitiveModel.sep_mem_of_definable hP binSeqsIn_mem
  · have hTM := souslinLevelsBelow_mem hαM hrM
    have hAM := souslinGuessedSet_mem hDM hcM hαM hrM
    have hGB0 : Delta0Pred M (fun ρ => SealedBranch M α (souslinLevelsBelow M α r)
        (souslinGuessedSet M D c α r) (ρ 0) (ρ 1)) :=
      (((delta0Pred_sealedBranch.spec hαM).spec hTM).spec hAM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP : Definable1 M (fun s => ∃ t ∈ souslinLevelsBelow M α r,
        SealedBranch M α (souslinLevelsBelow M α r) (souslinGuessedSet M D c α r) t s ∧
        ∀ s' ∈ binSeqsIn M,
          SealedBranch M α (souslinLevelsBelow M α r) (souslinGuessedSet M D c α r) t s' →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) :=
      (Delta0Pred.bex_const hTrans hTM
        ((hGB0.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and
          (Delta0Pred.ball_const hTrans binSeqsIn_mem
            ((hGB0.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
              (Delta0Pred.ball_const hTrans aleph1In_mem
                ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
                  (Delta0Pred.ball_const hTrans aleph1In_mem
                    ((Delta0Pred.pair_mem_const hTrans hNe hcM 4 0).imp
                      (Delta0Pred.mem hNe 1 0).not)))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP binSeqsIn_mem

/-- The step of the recursion which builds the tree is definable. -/
theorem definable3_souslinLevelStep {D c : ZFSet.{u}} (hDM : D ∈ M) (hcM : c ∈ M) :
    Definable3 M (fun α r Y => Y = souslinLevelStep M D c α r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hPowB : TransitiveModel.powersetIn M (binSeqsIn M) ∈ M :=
    TransitiveModel.powersetIn_mem binSeqsIn_mem
  -- Case 1: `α = ∅ ∧ Y = {∅}`
  have hC0 : Delta0Pred M (fun ρ => ρ 0 = ∅ ∧ (∀ z ∈ ρ 2, z = ∅) ∧ ∃ z ∈ ρ 2, z = ∅) :=
    (Delta0Pred.isEmpty hTrans hNe 0).and
      ((Delta0Pred.ball hTrans 2 (Delta0Pred.isEmpty hTrans hNe 0)).and
        (Delta0Pred.bex hTrans 2 (Delta0Pred.isEmpty hTrans hNe 0)))
  -- Helper `IsInsPair (β, b, t, s)`: `s = insert (β, b) t`
  have hIsIns : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 3, z = ZFSet.pair (ρ 0) (ρ 1) ∨ z ∈ ρ 2) ∧
      ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 3 ∧ (∀ z ∈ ρ 2, z ∈ ρ 3)) :=
    (Delta0Pred.ball hTrans 3
      ((Delta0Pred.isPair hTrans hNe 1 2 0).or (Delta0Pred.mem hNe 0 3))).and
      ((Delta0Pred.pair_mem hTrans hNe 0 1 3).and
        (Delta0Pred.ball hTrans 2 (Delta0Pred.mem hNe 0 4)))
  -- Successor predicate `SuccMem (s, α, r)` (0 = s, 1 = α, 2 = r):
  have hSuccMem : Delta0Pred M (fun ρ =>
      ∃ β ∈ ρ 1, ρ 1 = insert β β ∧
        ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ ρ 2 ∧
          ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, ρ 0 = insert (ZFSet.pair β b) t) :=
    (Delta0Pred.bex hTrans 1 ((Delta0Pred.isSucc hTrans hNe 0 2).and
      (Delta0Pred.bex_const hTrans hPowB ((Delta0Pred.pair_mem hTrans hNe 1 0 4).and
        (Delta0Pred.bex hTrans 0 (Delta0Pred.bex_const hTrans h2M
          (hIsIns.reindex (fun | 0 => 3 | 1 => 0 | 2 => 1 | 3 => 4 | n => n)))))))).of_iff
      fun ρ _ => exists_congr fun β => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun L => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun t => and_congr_right fun _ => exists_congr fun b =>
            and_congr_right fun _ =>
              ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
                rw [ZFSet.mem_insert_iff]
                exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩,
               fun hs => ⟨fun z hz => by
                   simp only [Function.comp_apply, envCons_succ] at hs ⊢
                   exact ZFSet.mem_insert_iff.mp (hs ▸ hz),
                 by simp only [Function.comp_apply, envCons_succ] at hs ⊢
                    rw [hs]; exact ZFSet.mem_insert _ _,
                 fun z hz => by
                   simp only [Function.comp_apply, envCons_succ] at hs ⊢
                   rw [hs]; exact ZFSet.mem_insert_of_mem _ hz⟩⟩
  have hIsSuccOrd : Delta0Pred M (fun ρ => ∃ β ∈ ρ 0, ρ 0 = insert β β) :=
    Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1)
  have hC1 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ (∃ β ∈ ρ 0, ρ 0 = insert β β) ∧
      (∀ s ∈ ρ 2, s ∈ binSeqsIn M ∧
        ∃ β ∈ ρ 0, ρ 0 = insert β β ∧
          ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ ρ 1 ∧
            ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β b) t) ∧
      (∀ s ∈ binSeqsIn M,
        (∃ β ∈ ρ 0, ρ 0 = insert β β ∧
          ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ ρ 1 ∧
            ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β b) t) → s ∈ ρ 2)) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (hIsSuccOrd.and
        ((Delta0Pred.ball hTrans 2 ((Delta0Pred.mem_const binSeqsIn_mem 0).and hSuccMem)).and
          (Delta0Pred.ball_const hTrans binSeqsIn_mem (hSuccMem.imp (Delta0Pred.mem hNe 0 3)))))
  -- Limit case: quantify `Tsub, A ∈ 𝒫^M(binSeqsIn M)`!
  have hEqA : Delta0Pred M (fun ρ =>
      -- `0 = A, 1 = Tsub, 2 = α`
      (∀ t ∈ ρ 0, t ∈ binSeqsIn M ∧ t ∈ ρ 1 ∧
        ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
          ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 2) a ∈ D ∧ ξ ∈ a) ∧
      (∀ t ∈ binSeqsIn M, (t ∈ ρ 1 ∧
        ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
          ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 2) a ∈ D ∧ ξ ∈ a) →
        t ∈ ρ 0)) :=
    have hPred : Delta0Pred M (fun ρ => ρ 0 ∈ ρ 2 ∧
        ∃ ξ ∈ aleph1In M, ZFSet.pair (ρ 0) ξ ∈ c ∧
          ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 3) a ∈ D ∧ ξ ∈ a) :=
      (Delta0Pred.mem hNe 0 2).and
        (Delta0Pred.bex_const hTrans aleph1In_mem
          ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).and
            (Delta0Pred.bex_const hTrans hPow1
              ((Delta0Pred.pair_mem_const hTrans hNe hDM 5 0).and (Delta0Pred.mem hNe 1 0)))))
    (Delta0Pred.ball hTrans 0 ((Delta0Pred.mem_const binSeqsIn_mem 0).and hPred)).and
    (Delta0Pred.ball_const hTrans binSeqsIn_mem (hPred.imp (Delta0Pred.mem hNe 0 1)))
  -- `LimMem (s, A, Tsub, α)`:
  have hLimMem : Delta0Pred M (fun ρ =>
      ∃ t ∈ ρ 2, SealedBranch M (ρ 3) (ρ 2) (ρ 1) t (ρ 0) ∧
        ∀ s' ∈ binSeqsIn M, SealedBranch M (ρ 3) (ρ 2) (ρ 1) t s' →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair (ρ 0) ξ ∈ c → ξ' ∉ ξ) :=
    Delta0Pred.bex hTrans 2
      ((delta0Pred_sealedBranch.reindex
          (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 0 | 4 => 1 | n => n)).and
        (Delta0Pred.ball_const hTrans binSeqsIn_mem
          ((delta0Pred_sealedBranch.reindex
              (fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 1 | 4 => 0 | n => n)).imp
            (Delta0Pred.ball_const hTrans aleph1In_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
                (Delta0Pred.ball_const hTrans aleph1In_mem
                  ((Delta0Pred.pair_mem_const hTrans hNe hcM 4 0).imp
                    (Delta0Pred.mem hNe 1 0).not)))))))
  have hC2 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ¬ (∃ β ∈ ρ 0, ρ 0 = insert β β) ∧
      ∃ Tsub ∈ TransitiveModel.powersetIn M (binSeqsIn M), Tsub = souslinLevelsBelow M (ρ 0) (ρ 1) ∧
        ∃ A ∈ TransitiveModel.powersetIn M (binSeqsIn M),
          ((∀ t ∈ A, t ∈ binSeqsIn M ∧ t ∈ Tsub ∧
              ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
                ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 0) a ∈ D ∧ ξ ∈ a) ∧
           (∀ t ∈ binSeqsIn M, (t ∈ Tsub ∧
              ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
                ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 0) a ∈ D ∧ ξ ∈ a) →
              t ∈ A)) ∧
          (∀ s ∈ ρ 2, s ∈ binSeqsIn M ∧ ∃ t ∈ Tsub, SealedBranch M (ρ 0) Tsub A t s ∧
              ∀ s' ∈ binSeqsIn M, SealedBranch M (ρ 0) Tsub A t s' →
                ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
                  ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) ∧
          (∀ s ∈ binSeqsIn M, (∃ t ∈ Tsub, SealedBranch M (ρ 0) Tsub A t s ∧
              ∀ s' ∈ binSeqsIn M, SealedBranch M (ρ 0) Tsub A t s' →
                ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
                  ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) → s ∈ ρ 2)) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (hIsSuccOrd.not.and
        (Delta0Pred.bex_const hTrans hPowB
          ((delta0Pred_eq_souslinLevelsBelow.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
            (Delta0Pred.bex_const hTrans hPowB
              ((hEqA.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).and
                ((Delta0Pred.ball hTrans 4 ((Delta0Pred.mem_const binSeqsIn_mem 0).and
                    (hLimMem.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)))).and
                 (Delta0Pred.ball_const hTrans binSeqsIn_mem
                   ((hLimMem.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)).imp
                     (Delta0Pred.mem hNe 0 5)))))))))
  refine ((hC0.or hC1).or hC2).toDefinable.of_iff fun ρ hρ => ?_
  dsimp only [souslinLevelStep]
  split_ifs with h0 h1
  · constructor
    · rintro ((⟨_, hf, ⟨z, hz, rfl⟩⟩ | ⟨hne, _⟩) | ⟨hne, _⟩)
      · ext w; rw [ZFSet.mem_singleton]; exact ⟨hf w, fun h => h ▸ hz⟩
      · exact (hne h0).elim
      · exact (hne h0).elim
    · intro heq; left; left
      exact ⟨h0, fun z hz => ZFSet.mem_singleton.mp (heq ▸ hz), ∅,
        heq ▸ ZFSet.mem_singleton.mpr rfl, rfl⟩
  · constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, _, hf, hb⟩) | ⟨_, hns, _⟩)
      · exact (h0 heq0).elim
      · ext s; rw [ZFSet.mem_sep]; exact ⟨hf s, fun ⟨a, b⟩ => hb s a b⟩
      · exact (hns h1).elim
    · intro heq; left; right
      exact ⟨h0, h1, fun s hs => ZFSet.mem_sep.mp (heq ▸ hs),
        fun s h1' h2' => heq ▸ ZFSet.mem_sep.mpr ⟨h1', h2'⟩⟩
  · constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, hs1, _⟩) | ⟨_, _, Tsub, _, hTeq, A, _, ⟨hAf, hAb⟩, hf, hb⟩)
      · exact (h0 heq0).elim
      · exact (h1 hs1).elim
      · have hAeq : A = souslinGuessedSet M D c (ρ 0) (ρ 1) := by
          ext t; rw [souslinGuessedSet, ZFSet.mem_sep, ← hTeq]
          exact ⟨hAf t, fun ⟨a, b⟩ => hAb t a b⟩
        rw [hTeq, hAeq] at hf hb
        ext s; rw [ZFSet.mem_sep]; exact ⟨hf s, fun ⟨a, b⟩ => hb s a b⟩
    · intro heq; right
      refine ⟨h0, h1, souslinLevelsBelow M (ρ 0) (ρ 1),
        (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr
          ⟨souslinLevelsBelow_mem (hρ 0) (hρ 1), ZFSet.sep_subset⟩, rfl,
        souslinGuessedSet M D c (ρ 0) (ρ 1),
        (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr
          ⟨souslinGuessedSet_mem hDM hcM (hρ 0) (hρ 1), ZFSet.sep_subset⟩,
        ⟨fun t ht => ZFSet.mem_sep.mp ht, fun t h1' h2' => ZFSet.mem_sep.mpr ⟨h1', h2'⟩⟩,
        fun s hs => ZFSet.mem_sep.mp (heq ▸ hs),
        fun s h1' h2' => heq ▸ ZFSet.mem_sep.mpr ⟨h1', h2'⟩⟩

end TopologyByExample.Forcing
