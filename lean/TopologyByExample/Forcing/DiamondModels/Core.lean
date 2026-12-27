/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.DiamondModels.Moving
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Splitting the chosen numbers with a generic coordinate

Suppose that a sequence `C` belongs to an early stage of an iteration. We show that the colouring
which reads the value at `(δ, n)` from the later coordinate `e(δ)` satisfies the conclusion of the
splitting diamond for `C`.

Otherwise some condition of the generic filter forces that `A` and the closed unbounded set `E`
refute this. We move the filter at the coordinate `e(δ)` of a suitable limit point `δ` of `E`, such
that the colouring at `δ` splits the set of the numbers chosen by `A`. The new filter contains the
same condition, and `A` and `E` have the same members below `δ` as before. This is a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable Runs

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {B Sh W Φ e : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- For each infinite set `X` of the extension given by `G`, the filter at `γ` can be moved by an
involution of the ground model such that all values occur at infinitely many members of `X`. -/
@[expose] def CanSplit (S : CSIterSpec M κ) (B Sh : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ κ), ∀ X ∈ genericExtension M.carrier (P S (ZFSet.mem_insert κ κ)).P G,
    (∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ∈ X) →
      ∃ Φ ∈ M.carrier, IsInvolution B Φ ∧ SymmetricAt S hγ B Φ ∧ ∀ l ∈ ZFSet.omega,
        ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ∈ X ∧ ∃ T ∈ coord G γ,
          ∀ t ∈ img B Φ T, ∀ k ∈ ZFSet.omega, Tr Sh t n k → k = l

/-- The set `A` and the closed unbounded set `E` refute the conclusion. -/
private def Fails (w W Φ C g A E : ZFSet.{u}) : Prop :=
  A ⊆ W ∧ PureDelta0.ClubAt W E ∧ ∀ δ ∈ E, ¬ SplitsAt w Φ C g A δ

private theorem fails_def (w W Φ C g A E : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Fails (ρ w) (ρ W) (ρ Φ) (ρ C) (ρ g) (ρ A) (ρ E)) :=
  (PureDelta0.subset A W).and ((PureDelta0.clubAt W E).and (PureDelta0.ball E
    (splits_def (w + 1) (Φ + 1) (C + 1) (g + 1) (A + 1) 0).not))

/-- **The colouring read from later coordinates splits the chosen numbers.** -/
theorem exists_splitting (hI : Invariant S ∅) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hproper : IsProperIn M.carrier (P S (ZFSet.mem_insert κ κ)))
    (hS : SubsetsOf S B) (hB : B ∈ M.carrier) (hBc : IsCountableIn M.carrier B)
    (hSh : Sh ∈ M.carrier) (hΦ : Φ ∈ M.carrier) (he : e ∈ M.carrier)
    (hef : IsInjection (aleph1In M.carrier) κ e) {α : ZFSet.{u}} (hα : α ∈ κ)
    (heα : ∀ δ d, ZFSet.pair δ d ∈ e → α ⊆ d)
    (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G)
    (hread : ∀ γ ∈ κ, ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, Reads Sh (coord G γ) n l ∧
      ∀ l' ∈ ZFSet.omega, Reads Sh (coord G γ) n l' → l' = l)
    (hsplit : CanSplit S B Sh G)
    {C : ZFSet.{u}} (hC : C ∈ carrier S (ZFSet.mem_insert_of_mem κ hα)
      (upTo S (ZFSet.mem_insert_of_mem κ hα) G)) :
    ∃ g ∈ genericExtension M.carrier (P S (ZFSet.mem_insert κ κ)).P G,
      IsColoring ZFSet.omega (aleph1In M.carrier) g ∧
      ∀ A ∈ genericExtension M.carrier (P S (ZFSet.mem_insert κ κ)).P G, A ⊆ aleph1In M.carrier →
        ∀ E ∈ genericExtension M.carrier (P S (ZFSet.mem_insert κ κ)).P G,
          PureDelta0.ClubAt (aleph1In M.carrier) E →
            ∃ δ ∈ E, SplitsAt ZFSet.omega Φ C g A δ := by
  have hκ := ZFSet.mem_insert κ κ
  have hαi := ZFSet.mem_insert_of_mem κ hα
  have hκo := csIter_isOrdinal S hκ
  have hακ := hκo.isTransitive α hα
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hPM := (P S hκ).P_mem
  obtain ⟨σC, hσC, hσCn, rfl⟩ := hC
  have hσCn' := isName_of_subset (fun _ h ↦ mem_mono hκ hακ h) hσCn
  obtain ⟨ν, hν, hνn, hνv⟩ := exists_colouring_name (hb := hκ) hS hB hSh he hef.1
  have heκ {δ d : ZFSet.{u}} (h : ZFSet.pair δ d ∈ e) : δ ∈ aleph1In M.carrier ∧ d ∈ κ :=
    ZFSet.pair_mem_prod.mp (hef.1.1 h)
  refine ⟨val G ν, ⟨ν, hν, hνn, rfl⟩, fun δ hδ n hn ↦ ?_, ?_⟩
  · obtain ⟨d, hd, -⟩ := hef.1.2 δ hδ
    obtain ⟨l, hl, h1, h2⟩ := hread d (heκ hd).2 n hn
    exact ⟨l, hl, (hνv G hG δ d hd n hn l hl).mpr h1, fun l' hl' h ↦
      h2 l' hl' ((hνv G hG δ d hd n hn l' hl').mp h)⟩
  rintro _ ⟨σA, hσA, hσAn, rfl⟩ hAW _ ⟨σE, hσE, hσEn, rfl⟩ hE
  by_contra! hcon
  rw [val_upTo G hσCn] at hcon
  -- A condition which forces that the two sets refute the conclusion.
  obtain ⟨R, -, hRf, hRt⟩ := exists_forcing_relation M (P S hκ) (names := [σC, ν, σA, σE])
    (consts := [ZFSet.omega, aleph1In M.carrier, Φ])
    (fails_def 6 7 8 2 3 4 5).toPureFormula (Z := insert ∅ ∅)
    (insert_mem (empty_mem _) (empty_mem _))
    (by simpa using ⟨⟨hσC, hσCn'⟩, ⟨hν, hνn⟩, ⟨hσA, hσAn⟩, ⟨hσE, hσEn⟩⟩)
    (by simpa using ⟨hw, hWM, hΦ⟩)
  obtain ⟨p₀, hp₀, hpR⟩ := (hRt G hG ∅ (ZFSet.mem_insert _ _)).mp ⟨hAW, hE, hcon⟩
  have hforce {A : Set ZFSet.{u}} (hA : IsGeneric (P S hκ) A) (hp : p₀ ∈ A) :
      Fails ZFSet.omega (aleph1In M.carrier) Φ (val A σC) (val A ν) (val A σA) (val A σE) :=
    ((hRf p₀ ∅).mp hpR).2.2 A hA hp
  -- The filter is moved at the coordinate of a point `δ` of the set.
  obtain ⟨δ, hδ, hδ0, hEδ, γ, hγ, hδγ, hmove⟩ := exists_moved hI hlim hproper hS hB hBc he hef hG
    hp₀ hσA hσAn hσA hσAn hσE hσEn hE
  -- The chosen numbers at `δ`.
  let Y := ZFSet.sep (fun n ↦ ChosenAt Φ (val G σC) (val G σA) δ n) ZFSet.omega
  have := transitiveModel_genericExtension hG
  have hMW := subset_genericExtension (P S hκ) hG.one_mem
  have hY : Y ∈ genericExtension M.carrier (P S hκ).P G := by
    have h1 : val G σC ∈ genericExtension M.carrier (P S hκ).P G := ⟨σC, hσC, hσCn', rfl⟩
    have h2 : val G σA ∈ genericExtension M.carrier (P S hκ).P G := ⟨σA, hσA, hσAn, rfl⟩
    refine sep_mem_of_definable (((chosen_def 1 2 3 4 0).toDefinable1
      (M := genericExtension M.carrier (P S hκ).P G) [Φ, val G σC, val G σA, δ] ?_).of_iff
        fun _ _ ↦ Iff.rfl) (hMW hw)
    simpa using ⟨hMW hΦ, h1, h2, hMW (trans hWM hδ)⟩
  have hYiff {n : ZFSet.{u}} : n ∈ Y ↔ n ∈ ZFSet.omega ∧ ChosenAt Φ (val G σC) (val G σA) δ n :=
    ZFSet.mem_sep
  have hYinf : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ∈ Y := by
    by_contra h
    refine hcon δ (hE.2.2 δ hδ hδ0 hEδ) fun h' ↦ (h fun m hm ↦ ?_).elim
    obtain ⟨n, hn, hmn, hc⟩ := h' m hm
    exact ⟨n, hn, hmn, hYiff.mpr ⟨hn, hc⟩⟩
  obtain ⟨Ψ, hΨ, hinv, hsym, hΨs⟩ := hsplit γ hγ Y hY hYinf
  obtain ⟨G', hp₀', hG'⟩ := hmove Ψ hΨ hinv hsym
  have hCs : val G' σC = val G σC := by
    have hγi := ZFSet.mem_insert_of_mem κ hγ
    have hαγ := heα δ γ hδγ
    rw [← val_upTo (hc := hαi) G' hσCn, ← val_upTo (hc := hαi) G hσCn,
      ← upTo_upTo (hb := hγi) hαγ, hG'.low, upTo_upTo hαγ]
  have hch {n : ZFSet.{u}} : ChosenAt Φ (val G' σC) (val G' σA) δ n ↔
      ChosenAt Φ (val G σC) (val G σA) δ n := by
    rw [hCs]
    refine exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_left fun hs ↦ ?_
    exact forall_congr' fun t ↦ forall_congr' fun ht ↦ (hG'.same σA (by simp) t (hs ht)).symm
  obtain ⟨-, hE', hcon'⟩ := hforce hG'.generic hp₀'
  have hδE' : δ ∈ val G' σE := hE'.2.2 δ hδ hδ0 fun β hβ ↦ by
    obtain ⟨ξ, h1, h2, h3⟩ := hEδ β hβ
    exact ⟨ξ, (hG'.same σE (by simp) ξ h3).mp h1, h2, h3⟩
  refine hcon' δ hδE' fun _ l hl m hm ↦ ?_
  obtain ⟨n, hn, hmn, hnY, T, hT, hTl⟩ := hΨs l hl m hm
  exact ⟨n, hn, hmn, (hνv G' hG'.generic δ γ hδγ n hn l hl).mpr ⟨_, hG'.img T hT, hTl⟩,
    hch.mpr (hYiff.mp hnY).2⟩

end TopologyByExample.Forcing.DiamondModels
