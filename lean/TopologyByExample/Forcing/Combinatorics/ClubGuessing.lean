/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club

/-!
# `♢*` implies `♣*`

For a countable family of subsets of a countable limit ordinal there is a ladder which meets every
cofinal member of the family infinitely often. Applied to the sets given by `♢*`, this gives a
sequence for `♣*`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Step function for building a ladder in a limit ordinal `α ∈ ω₁^M` hitting every cofinal set in
a countable family `ℱ` (enumerated by `eF : ω ↠ ℱ_cof`, repeated via `p : ω × ω ↪ ω`), while staying
above `eA : ω ↠ α`. -/
private def ladderBuildStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (α eA eF p n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let P : ZFSet.{u} → Prop := fun γ =>
    γ ∈ α ∧
    (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
    (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
      ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)
  if h : ∃ γ, P γ then
    let R : Set Ordinal.{u} := { ξ | ∃ γ, P γ ∧ ξ = γ.rank }
    have hRne : R.Nonempty := let ⟨γ, hγ⟩ := h; ⟨γ.rank, γ, hγ, rfl⟩
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
  else ∅

private theorem ladderBuildStep_mem {α eA eF p n r : ZFSet.{u}} (hαM : α ∈ M)
    (hαOrd : ZFSet.IsOrdinal α) : ladderBuildStep M α eA eF p n r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  dsimp only [ladderBuildStep]
  split_ifs with h
  · let P : ZFSet.{u} → Prop := fun γ =>
      γ ∈ α ∧
      (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
      (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
        ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)
    let R : Set Ordinal.{u} := { ξ | ∃ γ, P γ ∧ ξ = γ.rank }
    have hRne : R.Nonempty := let ⟨γ, hγ⟩ := h; ⟨γ.rank, γ, hγ, rfl⟩
    obtain ⟨γ₀, hγ₀, hγ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = γ₀ := by
      rw [hγ₀r, (hαOrd.mem hγ₀.1).toZFSet_rank_eq]
    change (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet ∈ M
    rw [hminEq]
    exact hTrans hαM hγ₀.1
  · exact TransitiveModel.empty_mem M

private theorem ladderBuildStep_spec {α eA eF p n r : ZFSet.{u}}
    (hαOrd : ZFSet.IsOrdinal α)
    (hex : ∃ γ, γ ∈ α ∧
      (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
      (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
        ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)) :
    let γ := ladderBuildStep M α eA eF p n r
    γ ∈ α ∧
    (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
    (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
      ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X) := by
  dsimp only [ladderBuildStep]
  split_ifs
  let P : ZFSet.{u} → Prop := fun γ =>
    γ ∈ α ∧
    (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
    (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
      ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)
  let R : Set Ordinal.{u} := { ξ | ∃ γ, P γ ∧ ξ = γ.rank }
  have hRne : R.Nonempty := let ⟨γ, hγ⟩ := hex; ⟨γ.rank, γ, hγ, rfl⟩
  obtain ⟨γ₀, hγ₀, hγ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
  have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = γ₀ := by
    rw [hγ₀r, (hαOrd.mem hγ₀.1).toZFSet_rank_eq]
  change P (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
  rwa [hminEq]

private theorem definable3_ladderBuildStep {α eA eF p : ZFSet.{u}}
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α)
    (heAM : eA ∈ M) (heFM : eF ∈ M) (hpM : p ∈ M) :
    Definable3 M (fun n r y => y = ladderBuildStep M α eA eF p n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowA : TransitiveModel.powersetIn M α ∈ M := TransitiveModel.powersetIn_mem hαM
  have hWW : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M := TransitiveModel.prod_mem hW hW
  -- `hGood (γ, n, r)`: `0 = γ, 1 = n, 2 = r`
  have hGood : Delta0Pred M (fun ρ =>
      ρ 0 ∈ α ∧
      (∀ k ∈ ρ 1, ∀ x ∈ α, ZFSet.pair k x ∈ ρ 2 → x ∈ ρ 0) ∧
      (∀ y ∈ α, ZFSet.pair (ρ 1) y ∈ eA → y ∈ ρ 0) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
        (∃ ij ∈ ZFSet.prod ZFSet.omega ZFSet.omega, ij = ZFSet.pair i j ∧ ZFSet.pair ij (ρ 1) ∈ p) →
        ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → ρ 0 ∈ X)) :=
    (Delta0Pred.mem_const hαM 0).and
      ((Delta0Pred.ball hTrans 1 (Delta0Pred.ball_const hTrans hαM
        ((Delta0Pred.pair_mem hTrans hNe 1 0 4).imp (Delta0Pred.mem hNe 0 2)))).and
       ((Delta0Pred.ball_const hTrans hαM
         ((Delta0Pred.pair_mem_const hTrans hNe heAM 2 0).imp (Delta0Pred.mem hNe 0 1))).and
        (Delta0Pred.ball_const hTrans hW (Delta0Pred.ball_const hTrans hW
          ((Delta0Pred.bex_const hTrans hWW
            ((Delta0Pred.isPair hTrans hNe 2 1 0).and
              (Delta0Pred.pair_mem_const hTrans hNe hpM 0 4))).imp
           (Delta0Pred.ball_const hTrans hPowA
             ((Delta0Pred.pair_mem_const hTrans hNe heFM 2 0).imp
               (Delta0Pred.mem hNe 3 0))))))))
  have hGood' : Delta0Pred M (fun ρ =>
      ρ 0 ∈ α ∧
      (∀ k ∈ ρ 1, ∀ x ∈ α, ZFSet.pair k x ∈ ρ 2 → x ∈ ρ 0) ∧
      (∀ y ∈ α, ZFSet.pair (ρ 1) y ∈ eA → y ∈ ρ 0) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) (ρ 1) ∈ p →
        ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → ρ 0 ∈ X)) :=
    hGood.of_iff fun ρ _ => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => forall_congr' fun i => imp_congr_right fun hi =>
        forall_congr' fun j => imp_congr_right fun hj => imp_congr
          ⟨fun ⟨ij, _, hij, hm⟩ => hij ▸ hm,
           fun hm => ⟨ZFSet.pair i j, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, rfl, hm⟩⟩
          Iff.rfl
  let P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n r γ =>
    γ ∈ α ∧
    (∀ k ∈ n, ∀ x ∈ α, ZFSet.pair k x ∈ r → x ∈ γ) ∧
    (∀ y ∈ α, ZFSet.pair n y ∈ eA → y ∈ γ) ∧
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) n ∈ p →
      ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X)
  have hCase1 : Delta0Pred M (fun ρ =>
      P (ρ 0) (ρ 1) (ρ 2) ∧ ∀ δ ∈ ρ 2, ¬ P (ρ 0) (ρ 1) δ) :=
    (hGood'.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).and
      (Delta0Pred.ball hTrans 2
        (hGood'.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not)
  have hCase2 : Delta0Pred M (fun ρ =>
      (∀ γ ∈ α, ¬ P (ρ 0) (ρ 1) γ) ∧ ρ 2 = ∅) :=
    (Delta0Pred.ball_const hTrans hαM
      (hGood'.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2)
  refine (hCase1.or hCase2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [ladderBuildStep]
  split_ifs with h
  · let R : Set Ordinal.{u} := { ξ | ∃ γ, P (ρ 0) (ρ 1) γ ∧ ξ = γ.rank }
    have hRne : R.Nonempty := let ⟨γ, hγ⟩ := h; ⟨γ.rank, γ, hγ, rfl⟩
    obtain ⟨γ₀, hγ₀, hγ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = γ₀ := by
      rw [hγ₀r, (hαOrd.mem hγ₀.1).toZFSet_rank_eq]
    change _ ↔ ρ 2 = (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    rw [hminEq]
    constructor
    · rintro (⟨hP2, hmin⟩ | ⟨hno, _⟩)
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hP2.1) (hαOrd.mem hγ₀.1) with
          hlt | heq | hgt
        · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
            ⟨ρ 2, hP2, rfl⟩ (hγ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
        · exact heq
        · exact (hmin γ₀ hgt hγ₀).elim
      · exact (hno γ₀ hγ₀.1 hγ₀).elim
    · intro heq; rw [heq]; left
      exact ⟨hγ₀, fun δ hδ hδP => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
        ⟨δ, hδP, rfl⟩ (hγ₀r ▸ ZFSet.rank_lt_of_mem hδ)⟩
  · constructor
    · rintro (⟨hP2, _⟩ | ⟨_, heq⟩)
      · exact (h ⟨ρ 2, hP2⟩).elim
      · exact heq
    · intro heq; right
      exact ⟨fun γ _ hγP => h ⟨γ, hγP⟩, heq⟩

/-- For any injection `p : ω × ω ↪ ω`, each fixed row `i ∈ ω` takes arbitrarily large values. -/
private theorem exists_nat_above_of_omega_prod_inj {p i : ZFSet.{u}}
    (hpInj : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega p)
    (hi : i ∈ ZFSet.omega) (k₀ : ℕ) :
    ∃ j m : ℕ, k₀ < m ∧ ZFSet.pair (ZFSet.pair i (zfNat.{u} j)) (zfNat.{u} m) ∈ p := by
  let f : ℕ → ℕ := fun j =>
    (mem_omega_iff.mp (apply_mem_codomain hpInj.1
      (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j⟩))).choose
  have hf : ∀ j : ℕ, ZFSet.pair (ZFSet.pair i (zfNat.{u} j)) (zfNat.{u} (f j)) ∈ p := fun j => by
    have hspec := (mem_omega_iff.mp (apply_mem_codomain hpInj.1
      (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j⟩))).choose_spec
    exact hspec ▸ pair_apply_mem (isFunction_of_isFunc hpInj.1)
      ((dom_eq_of_isFunc hpInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j⟩)
  have hfinj : Function.Injective f := fun j₁ j₂ heq => by
    have h1 := hf j₁; have h2 := hf j₂; rw [heq] at h1
    have hpair := hpInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j₁⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j₂⟩) _ (zfNat_mem_omega (f j₂)) h1 h2
    exact zfNat_injective (ZFSet.pair_inj.mp hpair).2
  by_contra hall
  push Not at hall
  have hle : ∀ j : Fin (k₀ + 2), f j.val < k₀ + 1 := fun j =>
    Nat.lt_succ_of_le (Nat.not_lt.mp fun hlt => hall j.val (f j.val) hlt (hf j.val))
  let g : Fin (k₀ + 2) → Fin (k₀ + 1) := fun j => ⟨f j.val, hle j⟩
  have hcard : (Finset.univ.image g).card ≤ (Finset.univ : Finset (Fin (k₀ + 1))).card :=
    Finset.card_le_card (Finset.subset_univ _)
  have hginj : Function.Injective g := fun j₁ j₂ h => Fin.ext (hfinj (congrArg Fin.val h))
  rw [Finset.card_image_of_injective _ hginj, Finset.card_univ, Finset.card_univ,
    Fintype.card_fin, Fintype.card_fin] at hcard
  omega

/-- For any limit ordinal `α ∈ ω₁^M` and countable family `ℱ ∈ M` of subsets of `α`, there is a
ladder `L ∈ M` into `α` hitting every cofinal `X ∈ ℱ` cofinally. -/
theorem exists_hitting_ladder {α F : ZFSet.{u}}
    (hα1 : α ∈ aleph1In M) (hαLim : IsLimitOrdinal α)
    (hFM : F ∈ M) (hFCnt : IsCountableIn M F) (hFSub : ∀ X ∈ F, X ⊆ α) :
    ∃ L ∈ M, IsLadder α L ∧
      ∀ X ∈ F, (∀ β ∈ α, ∃ γ ∈ X, β ∈ γ) →
        ∀ β ∈ α, ∃ n ∈ ZFSet.omega, β ∈ apply L n ∧ apply L n ∈ X := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  have hαOrd : ZFSet.IsOrdinal α := hαLim.1
  have hPowA : TransitiveModel.powersetIn M α ∈ M := TransitiveModel.powersetIn_mem hαM
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | heq | h
    · exact h
    · exact (hαLim.2.1 heq.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  -- Surjection `eA : ω ↠ α` in `M`:
  obtain ⟨eA, heAM, heAFunc, heASurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hαM hW h0α (isCountableIn_of_mem_aleph1In hα1)
  -- Cofinal subfamily `Fcof = { X ∈ F | X is cofinal in α } ∪ {α}`:
  let Fcof0 := ZFSet.sep (fun X => ∀ β ∈ α, ∃ γ ∈ X, β ∈ γ) F
  have hFcof0M : Fcof0 ∈ M := by
    have hP : Definable1 M (fun X => ∀ β ∈ α, ∃ γ ∈ X, β ∈ γ) :=
      (Delta0Pred.ball_const hTrans hαM
        (Delta0Pred.bex hTrans 1 (Delta0Pred.mem hNe 1 0))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hFM
  let Fcof := insert α Fcof0
  have hFcofM : Fcof ∈ M := TransitiveModel.insert_mem hαM hFcof0M
  have hFcofSub : Fcof ⊆ TransitiveModel.powersetIn M α := by
    intro X hX
    rcases ZFSet.mem_insert_iff.mp hX with rfl | hX0
    · exact (TransitiveModel.mem_powersetIn hαM).mpr ⟨hαM, fun _ h => h⟩
    · have hXF := (ZFSet.mem_sep.mp hX0).1
      exact (TransitiveModel.mem_powersetIn hαM).mpr ⟨hTrans hFM hXF, hFSub X hXF⟩
  have hFcofCnt : IsCountableIn M Fcof := by
    have h0cnt : IsCountableIn M Fcof0 :=
      hasInjectionIn_trans hFcof0M hFM hW (hasInjectionIn_of_subset hFcof0M ZFSet.sep_subset) hFCnt
    exact isCountableIn_insert hαM hFcof0M h0cnt
  obtain ⟨eF, heFM, heFFunc, heFSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hFcofM hW (ZFSet.mem_insert α Fcof0) hFcofCnt
  obtain ⟨p, hpM, hpInj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  let step := ladderBuildStep M α eA eF p
  let L := wfRecGraph step ZFSet.omega
  have hGM : ∀ n ∈ M, ∀ r ∈ M, step n r ∈ M := fun _ _ _ _ => ladderBuildStep_mem hαM hαOrd
  have hLM : L ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_ladderBuildStep hαM hαOrd heAM heFM hpM) hW
    have heq : L = restrict f ZFSet.omega := by
      ext z; dsimp only [L]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec step n, rfl⟩
      · rintro ⟨hzf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hLFn : IsFunction L := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hz; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  have hLApp : ∀ n ∈ ZFSet.omega, apply L n = wfRec step n := fun n hn =>
    apply_eq_of_mem hLFn (mem_wfRecGraph.mpr ⟨n, hn, rfl⟩)
  -- Helper: every `X ∈ Fcof` is cofinal in `α`.
  have hFcofCof : ∀ X ∈ Fcof, ∀ β ∈ α, ∃ γ ∈ X, β ∈ γ := by
    intro X hX β hβ
    rcases ZFSet.mem_insert_iff.mp hX with rfl | hX0
    · exact ⟨insert β β, hαLim.2.2 β hβ, ZFSet.mem_insert _ _⟩
    · exact (ZFSet.mem_sep.mp hX0).2 β hβ
  -- Prove by induction on `n : ℕ` that the candidate set at `zfNat n` is nonempty!
  have hProps : ∀ n : ℕ,
      wfRec step (zfNat.{u} n) ∈ α ∧
      (∀ k < n, wfRec step (zfNat.{u} k) ∈ wfRec step (zfNat.{u} n)) ∧
      apply eA (zfNat.{u} n) ∈ wfRec step (zfNat.{u} n) ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair i j) (zfNat.{u} n) ∈ p →
        wfRec step (zfNat.{u} n) ∈ apply eF i) := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      -- Build an upper bound `B ∈ α` above `apply eA (zfNat n)` and all earlier steps.
      have hBound : ∃ B ∈ α, apply eA (zfNat.{u} n) ∈ B ∧
          ∀ k < n, wfRec step (zfNat.{u} k) ∈ B := by
        have hEA : apply eA (zfNat.{u} n) ∈ α := apply_mem_codomain heAFunc (zfNat_mem_omega n)
        cases n with
        | zero => exact ⟨insert (apply eA (zfNat.{u} 0)) (apply eA (zfNat.{u} 0)),
            hαLim.2.2 _ hEA, ZFSet.mem_insert _ _, fun k hk => by omega⟩
        | succ m =>
          have hm := (ih m (Nat.lt_succ_self m)).1
          have hmax : ∃ M₀ ∈ α, apply eA (zfNat.{u} (m + 1)) ⊆ M₀ ∧
              wfRec step (zfNat.{u} m) ⊆ M₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hEA) (hαOrd.mem hm) with
              hlt | heq | hgt
            · exact ⟨wfRec step (zfNat.{u} m), hm, (hαOrd.mem hm).isTransitive _ hlt, fun _ h => h⟩
            · exact ⟨wfRec step (zfNat.{u} m), hm, heq ▸ fun _ h => h, fun _ h => h⟩
            · exact ⟨apply eA (zfNat.{u} (m + 1)), hEA, fun _ h => h,
                (hαOrd.mem hEA).isTransitive _ hgt⟩
          obtain ⟨M₀, hM₀, h1, h2⟩ := hmax
          refine ⟨insert M₀ M₀, hαLim.2.2 M₀ hM₀, ?_, fun k hk => ?_⟩
          · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hEA) (hαOrd.mem hM₀) with
              hlt | heq | hgt
            · exact ZFSet.mem_insert_of_mem _ hlt
            · exact heq ▸ ZFSet.mem_insert _ _
            · exact (ZFSet.mem_irrefl _ (h1 hgt)).elim
          · rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
            · have hkm := (ih m (Nat.lt_succ_self m)).2.1 k hlt
              exact ZFSet.mem_insert_of_mem _ (h2 hkm)
            · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hm) (hαOrd.mem hM₀) with
                hlt | heq | hgt
              · exact ZFSet.mem_insert_of_mem _ hlt
              · exact heq ▸ ZFSet.mem_insert _ _
              · exact (ZFSet.mem_irrefl _ (h2 hgt)).elim
      obtain ⟨B, hB, hEAB, hPrevB⟩ := hBound
      -- Pick target set `T₀ ∈ Fcof` (`eF i` if `zfNat n = p(i, j)`, else `α`):
      have hexγ : ∃ γ, γ ∈ α ∧
          (∀ k ∈ zfNat.{u} n, ∀ x ∈ α, ZFSet.pair k x ∈ wfRecGraph step (zfNat.{u} n) → x ∈ γ) ∧
          (∀ y ∈ α, ZFSet.pair (zfNat.{u} n) y ∈ eA → y ∈ γ) ∧
          (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i j) (zfNat.{u} n) ∈ p →
            ∀ X ∈ TransitiveModel.powersetIn M α, ZFSet.pair i X ∈ eF → γ ∈ X) := by
        by_cases hhit : ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
            ZFSet.pair (ZFSet.pair i j) (zfNat.{u} n) ∈ p
        · obtain ⟨i₀, hi₀, j₀, hj₀, hp₀⟩ := hhit
          have hXi₀ : apply eF i₀ ∈ Fcof := apply_mem_codomain heFFunc hi₀
          obtain ⟨γ, hγX, hBγ⟩ := hFcofCof _ hXi₀ B hB
          have hγα : γ ∈ α := ((TransitiveModel.mem_powersetIn hαM).mp (hFcofSub hXi₀)).2 hγX
          refine ⟨γ, hγα, fun k hk x _ hpair => ?_, fun y _ hny => ?_,
            fun i hi j hj hpij X _ hiX => ?_⟩
          · obtain ⟨k', hk', hp'⟩ := mem_wfRecGraph.mp hpair
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega n))
            exact (hαOrd.mem hγα).isTransitive.mem_trans (hPrevB m (zfNat_mem_iff.mp hk')) hBγ
          · have hyeq : y = apply eA (zfNat.{u} n) :=
              (apply_eq_of_mem (isFunction_of_isFunc heAFunc) hny).symm
            exact hyeq ▸ (hαOrd.mem hγα).isTransitive.mem_trans hEAB hBγ
          · have hij := hpInj.2 (ZFSet.pair i j) (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩)
              (ZFSet.pair i₀ j₀) (ZFSet.pair_mem_prod.mpr ⟨hi₀, hj₀⟩)
              (zfNat.{u} n) (zfNat_mem_omega n) hpij hp₀
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hij
            have hXeq : X = apply eF i := (apply_eq_of_mem (isFunction_of_isFunc heFFunc) hiX).symm
            exact hXeq ▸ hγX
        · push Not at hhit
          refine ⟨B, hB, fun k hk x _ hpair => ?_, fun y _ hny => ?_,
            fun i hi j hj hpij => (hhit i hi j hj hpij).elim⟩
          · obtain ⟨k', hk', hp'⟩ := mem_wfRecGraph.mp hpair
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega n))
            exact hPrevB m (zfNat_mem_iff.mp hk')
          · have hyeq : y = apply eA (zfNat.{u} n) :=
              (apply_eq_of_mem (isFunction_of_isFunc heAFunc) hny).symm
            exact hyeq ▸ hEAB
      -- Now evaluate `wfRec step (zfNat n)`:
      have hγ₀ := ladderBuildStep_spec (M := M) hαOrd hexγ
      rw [wfRec_eq]
      change ladderBuildStep M α eA eF p (zfNat.{u} n) (wfRecGraph step (zfNat.{u} n)) ∈ α ∧ _
      refine ⟨hγ₀.1, fun k hk => hγ₀.2.1 (zfNat.{u} k) (zfNat_mem_iff.mpr hk)
          (wfRec step (zfNat.{u} k)) (ih k hk).1
          (mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_iff.mpr hk, rfl⟩),
        hγ₀.2.2.1 (apply eA (zfNat.{u} n)) (apply_mem_codomain heAFunc (zfNat_mem_omega n))
          (pair_apply_mem (isFunction_of_isFunc heAFunc)
            ((dom_eq_of_isFunc heAFunc).symm ▸ zfNat_mem_omega n)),
        fun i hi j hj hpij => hγ₀.2.2.2 i hi j hj hpij (apply eF i)
          (hFcofSub (apply_mem_codomain heFFunc hi))
          (pair_apply_mem (isFunction_of_isFunc heFFunc)
            ((dom_eq_of_isFunc heFFunc).symm ▸ hi))⟩
  -- Assemble `IsLadder α L` and the hitting property!
  refine ⟨L, hLM, ⟨hαLim, ⟨fun z hz => ?_, fun n hn => ?_⟩, fun n hn => ?_, fun β hβ => ?_⟩,
    fun X hXF hXcof β hβ => ?_⟩
  · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hz
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, (hProps k).1⟩
  · refine ⟨wfRec step n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩,
      fun y hy => hLFn.2 n y (wfRec step n) hy (mem_wfRecGraph.mpr ⟨n, hn, rfl⟩)⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    rw [hLApp _ (zfNat_mem_omega k), hLApp _ (ZFSet.omega_succ (zfNat_mem_omega k))]
    exact (hProps (k + 1)).2.1 k (Nat.lt_succ_self k)
  · obtain ⟨n, hn, hnβ⟩ := heASurj β hβ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    have hβeq : apply eA (zfNat.{u} k) = β := apply_eq_of_mem (isFunction_of_isFunc heAFunc) hnβ
    exact ⟨zfNat.{u} k, zfNat_mem_omega k,
      hLApp _ (zfNat_mem_omega k) ▸ hβeq ▸ (hProps k).2.2.1⟩
  · -- `X ∈ Fcof`, so `X = apply eF i` for some `i ∈ ω`.
    have hXFcof : X ∈ Fcof := ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hXF, hXcof⟩)
    obtain ⟨i, hi, hiX⟩ := heFSurj X hXFcof
    have hXeq : apply eF i = X := apply_eq_of_mem (isFunction_of_isFunc heFFunc) hiX
    -- Pick `N ∈ ω` with `β ∈ L(N)`:
    obtain ⟨n₀, hn₀, hn₀β⟩ := heASurj β hβ
    obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hn₀
    have hβL : β ∈ wfRec step (zfNat.{u} k₀) :=
      (apply_eq_of_mem (isFunction_of_isFunc heAFunc) hn₀β) ▸ (hProps k₀).2.2.1
    obtain ⟨j, m, hk₀m, hpm⟩ := exists_nat_above_of_omega_prod_inj hpInj hi k₀
    refine ⟨zfNat.{u} m, zfNat_mem_omega m, ?_, ?_⟩
    · rw [hLApp _ (zfNat_mem_omega m)]
      exact (hαOrd.mem (hProps m).1).isTransitive.mem_trans hβL ((hProps m).2.1 k₀ hk₀m)
    · rw [hLApp _ (zfNat_mem_omega m), ← hXeq]
      exact (hProps m).2.2.2 i hi (zfNat.{u} j) (zfNat_mem_omega j) hpm

/-- `IsLadder (ρ 0) (ρ 1)` is `Δ₀`-definable in `M`. -/
theorem delta0Pred_isLadder :
    Delta0Pred M (fun ρ => IsLadder (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hLim : Delta0Pred M (fun ρ => IsLimitOrdinal (ρ 0)) :=
    ((Delta0Pred.isOrdinal hTrans hNe 0).and
      ((Delta0Pred.isEmpty hTrans hNe 0).not.and
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.bex hTrans 1 (Delta0Pred.isSucc hTrans hNe 1 0))))).of_iff fun ρ _ =>
      and_congr_right fun _ => and_congr_right fun _ =>
        forall_congr' fun β => imp_congr_right fun _ =>
          ⟨fun ⟨s, hs, hseq⟩ => hseq ▸ hs, fun hs => ⟨insert β β, hs, rfl⟩⟩
  have hFunc : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 1, ∃ n ∈ ZFSet.omega, ∃ x ∈ ρ 0, z = ZFSet.pair n x) ∧
      (∀ n ∈ ZFSet.omega, ∃ x ∈ ρ 0, ZFSet.pair n x ∈ ρ 1 ∧
        ∀ y ∈ ρ 0, ZFSet.pair n y ∈ ρ 1 → y = x)) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex hTrans 2
        (Delta0Pred.isPair hTrans hNe 1 0 2)))).and
    (Delta0Pred.ball_const hTrans hW
      (Delta0Pred.bex hTrans 1
        ((Delta0Pred.pair_mem hTrans hNe 1 0 3).and
          (Delta0Pred.ball hTrans 2
            ((Delta0Pred.pair_mem hTrans hNe 2 0 4).imp (Delta0Pred.eq hNe 0 1))))))
  have hInc : Delta0Pred M (fun ρ =>
      ∀ n ∈ ZFSet.omega, ∀ s ∈ ZFSet.omega, s = insert n n →
        ∀ x ∈ ρ 0, ∀ y ∈ ρ 0, ZFSet.pair n x ∈ ρ 1 → ZFSet.pair s y ∈ ρ 1 → x ∈ y) :=
    Delta0Pred.ball_const hTrans hW (Delta0Pred.ball_const hTrans hW
      ((Delta0Pred.isSucc hTrans hNe 1 0).imp
        (Delta0Pred.ball hTrans 2 (Delta0Pred.ball hTrans 3
          ((Delta0Pred.pair_mem hTrans hNe 3 1 5).imp
            ((Delta0Pred.pair_mem hTrans hNe 2 0 5).imp (Delta0Pred.mem hNe 1 0)))))))
  have hCof : Delta0Pred M (fun ρ =>
      ∀ β ∈ ρ 0, ∃ n ∈ ZFSet.omega, ∃ x ∈ ρ 0, ZFSet.pair n x ∈ ρ 1 ∧ β ∈ x) :=
    Delta0Pred.ball hTrans 0 (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex hTrans 2
      ((Delta0Pred.pair_mem hTrans hNe 1 0 4).and (Delta0Pred.mem hNe 2 0))))
  refine (hLim.and (hFunc.and (hInc.and hCof))).of_iff fun ρ _ => and_congr_right fun _ => ?_
  constructor
  · rintro ⟨⟨hsub, huniq⟩, hinc, hcof⟩
    have hIsF : ZFSet.IsFunc ZFSet.omega (ρ 0) (ρ 1) := by
      refine ⟨fun z hz => ?_, fun n hn => ?_⟩
      · obtain ⟨n, hn, x, hx, rfl⟩ := hsub z hz; exact ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩
      · obtain ⟨x, hx, hnx, hu⟩ := huniq n hn
        refine ⟨x, hnx, fun y hny => ?_⟩
        obtain ⟨n', _, y', hy', hp⟩ := hsub _ hny
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hu y hy' hny
    refine ⟨hIsF, fun n hn => ?_, fun β hβ => ?_⟩
    · have hfn := isFunction_of_isFunc hIsF; have hdom := dom_eq_of_isFunc hIsF
      exact hinc n hn (insert n n) (ZFSet.omega_succ hn) rfl
        (apply (ρ 1) n) (apply_mem_codomain hIsF hn)
        (apply (ρ 1) (insert n n)) (apply_mem_codomain hIsF (ZFSet.omega_succ hn))
        (pair_apply_mem hfn (hdom.symm ▸ hn))
        (pair_apply_mem hfn (hdom.symm ▸ ZFSet.omega_succ hn))
    · obtain ⟨n, hn, x, _, hnx, hβx⟩ := hcof β hβ
      exact ⟨n, hn, (apply_eq_of_mem (isFunction_of_isFunc hIsF) hnx).symm ▸ hβx⟩
  · rintro ⟨hIsF, hinc, hcof⟩
    have hfn := isFunction_of_isFunc hIsF
    refine ⟨⟨fun z hz => ?_, fun n hn => ?_⟩, fun n hn s _ hseq x _ y _ hnx hsy => ?_,
      fun β hβ => ?_⟩
    · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hIsF.1 hz)
      exact ⟨n, hn, x, hx, rfl⟩
    · obtain ⟨x, hnx, hu⟩ := hIsF.2 n hn
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hIsF.1 hnx)).2, hnx, fun y _ hny => hu y hny⟩
    · rw [hseq] at hsy
      have hx : apply (ρ 1) n = x := apply_eq_of_mem hfn hnx
      have hy : apply (ρ 1) (insert n n) = y := apply_eq_of_mem hfn hsy
      exact hx ▸ hy ▸ hinc n hn
    · obtain ⟨n, hn, hβn⟩ := hcof β hβ
      exact ⟨n, hn, apply (ρ 1) n, apply_mem_codomain hIsF hn,
        pair_apply_mem hfn ((dom_eq_of_isFunc hIsF).symm ▸ hn), hβn⟩

/-- `♢*` implies `♣*` inside `M`: at each limit `α ∈ ω₁^M`, pick the `e`-least ladder hitting
every cofinal set in `A(α)` cofinally, where `e : γ ↠ 𝒫^M(ω × ω₁^M)` comes from `choice`. -/
theorem diamondStarIn_implies_clubGuessingStarIn (hDS : DiamondStarIn M) :
    ClubGuessingStarIn M := by
  obtain ⟨A, hAM, hAFunc, hACnt, hAClub⟩ := hDS
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hPowPow1 : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) ∈ M :=
    TransitiveModel.powersetIn_mem hPow1
  let U := TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega (aleph1In M))
  have hUM : U ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW aleph1In_mem)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hUM
  have heFn := isFunction_of_isFunc heFunc
  have heDom := dom_eq_of_isFunc heFunc
  let GoodL : ZFSet.{u} → ZFSet.{u} → Prop := fun α f =>
    IsLadder α f ∧
    ∀ a ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)),
      ZFSet.pair α a ∈ A →
      ∀ X ∈ a, (∀ β ∈ α, ∃ δ ∈ X, β ∈ δ) →
        ∀ β ∈ α, ∃ n ∈ ZFSet.omega, ∃ δ ∈ α, ZFSet.pair n δ ∈ f ∧ β ∈ δ ∧ δ ∈ X
  have hGoodLDef : Delta0Pred M (fun ρ => GoodL (ρ 0) (ρ 1)) :=
    delta0Pred_isLadder.and
      (Delta0Pred.ball_const hTrans hPowPow1
        ((Delta0Pred.pair_mem_const hTrans hNe hAM 1 0).imp
          (Delta0Pred.ball hTrans 0
            ((Delta0Pred.ball hTrans 2 (Delta0Pred.bex hTrans 1 (Delta0Pred.mem hNe 1 0))).imp
              (Delta0Pred.ball hTrans 2 (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex hTrans 4
                ((Delta0Pred.pair_mem hTrans hNe 1 0 6).and
                  ((Delta0Pred.mem hNe 2 0).and (Delta0Pred.mem hNe 0 3))))))))))
  -- For each `α ∈ ω₁^M`, pick the `e`-least `f ∈ U` satisfying `GoodL α f`, or `∅`:
  let chooseL : ZFSet.{u} → ZFSet.{u} := fun α =>
    open Classical in
    if h : ∃ ξ ∈ γ, GoodL α (apply e ξ) then
      let R : Set Ordinal.{u} := { δ | ∃ ξ ∈ γ, GoodL α (apply e ξ) ∧ δ = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hG⟩ := h; ⟨ξ.rank, ξ, hξ, hG, rfl⟩
      apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    else ∅
  have hChooseMem : ∀ α ∈ aleph1In M, chooseL α ∈ M := fun α _ => by
    dsimp only [chooseL]
    split_ifs with h
    · let R : Set Ordinal.{u} := { δ | ∃ ξ ∈ γ, GoodL α (apply e ξ) ∧ δ = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hG⟩ := h; ⟨ξ.rank, ξ, hξ, hG, rfl⟩
      obtain ⟨ξ₀, hξ₀, _, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
        rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
      change apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet ∈ M
      rw [hminEq]
      exact hTrans hUM (apply_mem_codomain heFunc hξ₀)
    · exact TransitiveModel.empty_mem M
  have hChooseDef : Definable2 M (fun α f => f = chooseL α) := by
    have hGoodAt : Delta0Pred M (fun ρ =>
        ∃ u ∈ U, ZFSet.pair (ρ 0) u ∈ e ∧ GoodL (ρ 1) u) :=
      Delta0Pred.bex_const hTrans hUM
        ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and
          (hGoodLDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)))
    -- `ρ 0 = α, ρ 1 = f`:
    have hC1 : Delta0Pred M (fun ρ =>
        ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 1) ∈ e ∧ GoodL (ρ 0) (ρ 1) ∧
          ∀ η ∈ ξ, ¬ (∃ u ∈ U, ZFSet.pair η u ∈ e ∧ GoodL (ρ 0) u)) :=
      Delta0Pred.bex_const hTrans hγM
        ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).and
          ((hGoodLDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (Delta0Pred.ball hTrans 0
              (hGoodAt.reindex (fun | 0 => 0 | 1 => 2 | n => n)).not)))
    have hC2 : Delta0Pred M (fun ρ =>
        (∀ ξ ∈ γ, ¬ (∃ u ∈ U, ZFSet.pair ξ u ∈ e ∧ GoodL (ρ 0) u)) ∧ ρ 1 = ∅) :=
      (Delta0Pred.ball_const hTrans hγM
        (hGoodAt.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not).and
        (Delta0Pred.isEmpty hTrans hNe 1)
    refine (hC1.or hC2).toDefinable.of_iff fun ρ _ => ?_
    have hAtIff : ∀ ξ ∈ γ, (∃ u ∈ U, ZFSet.pair ξ u ∈ e ∧ GoodL (ρ 0) u) ↔
        GoodL (ρ 0) (apply e ξ) := fun ξ hξ =>
      ⟨fun ⟨u, _, hξu, hG⟩ => (apply_eq_of_mem heFn hξu) ▸ hG,
       fun hG => ⟨apply e ξ, apply_mem_codomain heFunc hξ,
         pair_apply_mem heFn (heDom.symm ▸ hξ), hG⟩⟩
    dsimp only [chooseL]
    split_ifs with h
    · let R : Set Ordinal.{u} := { δ | ∃ ξ ∈ γ, GoodL (ρ 0) (apply e ξ) ∧ δ = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hG⟩ := h; ⟨ξ.rank, ξ, hξ, hG, rfl⟩
      obtain ⟨ξ₀, hξ₀, hG₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
        rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
      change _ ↔ ρ 1 = apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
      rw [hminEq]
      constructor
      · rintro (⟨ξ, hξ, hξf, hGf, hmin⟩ | ⟨hno, _⟩)
        · have hfeq : ρ 1 = apply e ξ := (apply_eq_of_mem heFn hξf).symm
          have hξeq : ξ = ξ₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ) (hγOrd.mem hξ₀) with
              hlt | heq | hgt
            · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
                ⟨ξ, hξ, hfeq ▸ hGf, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
            · exact heq
            · exact (hmin ξ₀ hgt ((hAtIff ξ₀ hξ₀).mpr hG₀)).elim
          rwa [hξeq] at hfeq
        · exact (hno ξ₀ hξ₀ ((hAtIff ξ₀ hξ₀).mpr hG₀)).elim
      · intro heq; rw [heq]; left
        refine ⟨ξ₀, hξ₀, pair_apply_mem heFn (heDom.symm ▸ hξ₀), hG₀, fun η hη hηG => ?_⟩
        have hηγ := hγOrd.isTransitive.mem_trans hη hξ₀
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
          ⟨η, hηγ, (hAtIff η hηγ).mp hηG, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    · constructor
      · rintro (⟨ξ, hξ, hξf, hGf, _⟩ | ⟨_, heq⟩)
        · exact (h ⟨ξ, hξ, (apply_eq_of_mem heFn hξf) ▸ hGf⟩).elim
        · exact heq
      · intro heq; right
        exact ⟨fun ξ hξ hξG => h ⟨ξ, hξ, (hAtIff ξ hξ).mp hξG⟩, heq⟩
  obtain ⟨L, hLM, _, _, hLapp⟩ := mkFuncIn_mem aleph1In_mem hChooseMem hChooseDef
  have hGoodAtLim : ∀ α ∈ aleph1In M, IsLimitOrdinal α → GoodL α (apply L α) := by
    intro α hα1 hαLim
    rw [hLapp α hα1]
    have hAαM : apply A α ∈ M := hTrans hPowPow1 (apply_mem_codomain hAFunc hα1)
    obtain ⟨f, hfM, hflad, hfhit⟩ :=
      exists_hitting_ladder hα1 hαLim hAαM (hACnt α hα1).1 (hACnt α hα1).2
    have hfU : f ∈ U := by
      refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW aleph1In_mem)).mpr
        ⟨hfM, fun z hz => ?_⟩
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hflad.2.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive.mem_trans hx hα1⟩
    obtain ⟨ξ, hξγ, hξf⟩ := heSurj f hfU
    have hGoodf : GoodL α f := by
      refine ⟨hflad, fun a _ hαa X hXa hXcof β hβ => ?_⟩
      have haeq : a = apply A α := (apply_eq_of_mem (isFunction_of_isFunc hAFunc) hαa).symm
      obtain ⟨n, hn, hβn, hnX⟩ := hfhit X (haeq ▸ hXa) hXcof β hβ
      exact ⟨n, hn, apply f n, apply_mem_codomain hflad.2.1 hn,
        pair_apply_mem (isFunction_of_isFunc hflad.2.1) ((dom_eq_of_isFunc hflad.2.1).symm ▸ hn),
        hβn, hnX⟩
    have hex : ∃ ξ' ∈ γ, GoodL α (apply e ξ') :=
      ⟨ξ, hξγ, (apply_eq_of_mem heFn hξf).symm ▸ hGoodf⟩
    dsimp only [chooseL]
    split_ifs
    let R : Set Ordinal.{u} := { δ | ∃ ξ' ∈ γ, GoodL α (apply e ξ') ∧ δ = ξ'.rank }
    have hRne : R.Nonempty := let ⟨ξ', hξ', hG⟩ := hex; ⟨ξ'.rank, ξ', hξ', hG, rfl⟩
    obtain ⟨ξ₀, hξ₀, hG₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
      rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
    change GoodL α (apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet)
    rwa [hminEq]
  refine ⟨L, hLM, fun α hα1 hαLim => (hGoodAtLim α hα1 hαLim).1, fun X hXP hXUnc => ?_⟩
  obtain ⟨hXM, hXsub⟩ := (TransitiveModel.mem_powersetIn aleph1In_mem).mp hXP
  obtain ⟨C₁, hC₁M, hC₁Club, hC₁hit⟩ := hAClub X hXP
  obtain ⟨hC₂M, hC₂Club⟩ := isClubIn_limitPoints hXM hXsub hXUnc
  let C₂ := ZFSet.sep (fun α => IsLimitOrdinal α ∧ ∀ β ∈ α, ∃ γ ∈ X, β ∈ γ ∧ γ ∈ α) (aleph1In M)
  refine ⟨C₁ ∩ C₂, TransitiveModel.inter_mem hC₁M hC₂M,
    isClubIn_inter hC₁M hC₂M hC₁Club hC₂Club, fun α hαC => ?_⟩
  obtain ⟨hαC₁, hαC₂⟩ := ZFSet.mem_inter.mp hαC
  obtain ⟨hα1, hαLim, hXcof⟩ := ZFSet.mem_sep.mp hαC₂
  have hG := hGoodAtLim α hα1 hαLim
  refine ⟨hαLim, fun β hβ => ?_⟩
  have hXαA : X ∩ α ∈ apply A α := hC₁hit α hαC₁
  have hXαCof : ∀ η ∈ α, ∃ δ ∈ X ∩ α, η ∈ δ := fun η hη => by
    obtain ⟨δ, hδX, hηδ, hδα⟩ := hXcof η hη
    exact ⟨δ, ZFSet.mem_inter.mpr ⟨hδX, hδα⟩, hηδ⟩
  obtain ⟨n, hn, δ, _, hnδ, hβδ, hδXα⟩ := hG.2 (apply A α) (apply_mem_codomain hAFunc hα1)
    (pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα1))
    (X ∩ α) hXαA hXαCof β hβ
  have hδeq : apply (apply L α) n = δ := apply_eq_of_mem (isFunction_of_isFunc hG.1.2.1) hnδ
  exact ⟨n, hn, hδeq ▸ hβδ, hδeq ▸ (ZFSet.mem_inter.mp hδXα).1⟩

end TopologyByExample.Forcing
