/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.Iteration
public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceBlock
public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceNames
import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceDiamond
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.TreePoset.Model
import all TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal

/-!
# The splitting diamond after an iteration which meets traces

We consider a countable support iteration of length `ω₂` over a model of CH in which all iterands
meet countably many traces. If the generic sets at many coordinates, among them all limit
ordinals, read functions, and if some condition gives them all values on each member of a countable
family of infinite sets of the previous stage, then the splitting diamond holds in the last model.
The iterands need no symmetry.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel StageReflect PPointLimit DiamondModels ProperIteration Runs

private theorem fails_def (w W Φ C g A E : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Fails (ρ w) (ρ W) (ρ Φ) (ρ C) (ρ g) (ρ A) (ρ E)) :=
  (PureDelta0.subset A W).and ((PureDelta0.clubAt W E).and (PureDelta0.ball E
    (splits_def (w + 1) (Φ + 1) (C + 1) (g + 1) (A + 1) 0).not))

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {G : Set ZFSet.{u}}

/-- **The colouring read from a block of coordinates splits the chosen numbers.** -/
theorem exists_splitting_colouring (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hTr : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      RowHitting.MeetsTraces (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {O B Sh Φ : ZFSet.{u}} (hR : Reading S O B Sh) (hO : O ∈ M.carrier) (hB : B ∈ M.carrier)
    (hSh : Sh ∈ M.carrier) (hOlim : ∀ γ ∈ κ, IsLimitOrdinal γ → γ ∈ O)
    (hΦ : Φ = b3FinSubsetsIn M.carrier (aleph1In M.carrier))
    {α x e : ZFSet.{u}} (hα : α ∈ insert κ κ) (hx : x ∈ insert κ κ) (hb : Block M.carrier α x e)
    (hG : IsGeneric (top S) G) {σC : ZFSet.{u}} (hσC : σC ∈ M.carrier)
    (hσCn : IsName (P S hα).P σC) :
    ∃ g ∈ genericExtension M.carrier (top S).P G, IsColoring ZFSet.omega (aleph1In M.carrier) g ∧
      ∀ A ∈ genericExtension M.carrier (top S).P G, A ⊆ aleph1In M.carrier →
        ∀ E ∈ genericExtension M.carrier (top S).P G,
          PureDelta0.ClubAt (aleph1In M.carrier) E →
            ∃ δ ∈ E, SplitsAt ZFSet.omega Φ (val G σC) g A δ := by
  have hκ := ZFSet.mem_insert κ κ
  have hκM := csIter_mem_M S hκ
  have hxM := csIter_mem_M S hx
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hPM := (top S).P_mem
  have hΦM : Φ ∈ M.carrier := hΦ ▸ b3FinSubsetsIn_mem hWM
  have hσCn' : IsName (top S).P σC :=
    isName_of_subset (fun _ h ↦ Unpredictable.mem_mono hκ (sub_top S hα) h) hσCn
  obtain ⟨ν, hν, hνn, hνv⟩ := exists_local_colouring hR hlim hO hB hSh hWM hb.mem
    (e := e) ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb', rfl⟩ := ZFSet.mem_prod.mp (hb.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, sub_top S hx hb'⟩, hb.func.2⟩
  refine ⟨val G ν, ⟨ν, hν, hνn, rfl⟩, (hνv G hG).1, ?_⟩
  rintro _ ⟨σA, hσA, hσAn, rfl⟩ hAW _ ⟨σE, hσE, hσEn, rfl⟩ hE
  by_contra! hcon
  -- A condition which forces that the two sets refute the conclusion.
  obtain ⟨R, -, hRf, hRt⟩ := exists_forcing_relation M (top S) (names := [σC, ν, σA, σE])
    (consts := [ZFSet.omega, aleph1In M.carrier, Φ])
    (fails_def 6 7 8 2 3 4 5).toPureFormula (Z := insert ∅ ∅)
    (insert_mem (empty_mem _) (empty_mem _))
    (by simpa using ⟨⟨hσC, hσCn'⟩, ⟨hν, hνn⟩, ⟨hσA, hσAn⟩, ⟨hσE, hσEn⟩⟩)
    (by simpa using ⟨hw, hWM, hΦM⟩)
  obtain ⟨p₀, hp₀, hpR⟩ := (hRt G hG ∅ (ZFSet.mem_insert _ _)).mp ⟨hAW, hE, hcon⟩
  have hpP := hG.subset hp₀
  -- The submodel.
  have hU : insert σA {σE} ∈ M.carrier := insert_mem hσA (singleton_mem hσE)
  have hT := puts_mem (Q := top S) hWM hU
  have hpow := powersetIn_mem hPM
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := M.carrier) [(top S).P, (top S).le,
    powersetIn M.carrier (top S).P, κ, x, e, p₀, σA, σE, aleph1In M.carrier,
    puts (top S) (aleph1In M.carrier) {σA, σE}] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hPM, (top S).le_mem, hpow, hκM, hxM, hb.mem, trans hPM hpP, hσA, hσE, hWM, hT⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hN
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩ := hN
  obtain ⟨-, hδ⟩ := elemSubmodel_inter_aleph1In_isOrdinal hm.mem hm.regular hm.large hm.elem
  obtain ⟨γ, hγ, -⟩ := hb.func.2 _ hδ
  have H : Setting S hx α e O B Sh Φ θ N σA σC σE ν p₀ γ :=
    { base := ⟨hproper, hm, hm.elem.2.2.1 h3, ⟨h1, h2⟩⟩
      succ := hlim
      coord_mem := hα
      block := hb
      xN := h5
      indexN := h4
      eN := h6
      aleph := h10
      fins := hΦ
      reading := hR
      limits := hOlim
      shows_mem := hSh
      nameC := ⟨hσC, hσCn⟩
      nameA := ⟨h8, hσAn⟩
      nameE := ⟨h9, hσEn⟩
      nameg := ⟨hν, hνn⟩
      table := h11
      p₀N := h7
      p₀P := hpP
      coordinate := hγ
      reads := fun A hA ↦ (hνv A hA).2
      fails := fun A hA hp ↦ ((hRf p₀ ∅).mp hpR).2.2 A hA hp }
  exact H.false fun γ hγ _ K hK ↦ hTr γ hγ K hK

variable {S : CSIterSpec M (aleph2In M.carrier)}

/-- **The splitting diamond after an iteration which meets traces.** -/
theorem splittingDiamondIn_of_meetsTraces (hG : IsGeneric (full S) G) (hAll : AllPic S)
    (hCH : CHIn M.carrier)
    (hTr : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      RowHitting.MeetsTraces (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {O B Sh : ZFSet.{u}} (hR : Reading S O B Sh) (hO : O ∈ M.carrier) (hB : B ∈ M.carrier)
    (hSh : Sh ∈ M.carrier) (hOlim : ∀ γ ∈ aleph2In M.carrier, IsLimitOrdinal γ → γ ∈ O) :
    SplittingDiamondIn (finalModel hG).carrier := by
  have hproper := hAll.isProper_stage (ZFSet.mem_insert (aleph2In M.carrier) _)
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ hproper hG
  have hsub := ground_subset hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hΦ : b3FinSubsetsIn (finalModel hG).carrier (aleph1In (finalModel hG).carrier) =
      b3FinSubsetsIn M.carrier (aleph1In M.carrier) := by
    rw [h1]
    exact ZFSet.ext fun y ↦ (isFins_b3FinSubsetsIn (hsub hW) y).trans
      (isFins_b3FinSubsetsIn hW y).symm
  have hΦM := b3FinSubsetsIn_mem (M := M.carrier) hW
  intro C hC
  rw [hΦ, h1]
  let Φ := b3FinSubsetsIn M.carrier (aleph1In M.carrier)
  let Z := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega Φ)
  have hZ : Z ∈ M.carrier := prod_mem hW (prod_mem hw hΦM)
  have hWc : IsCardinalIn M.carrier (aleph1In M.carrier) := isCardinalIn_aleph1In
  have hwW : ZFSet.omega.{u} ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hWW := hasInjectionIn_of_subset hW fun _ h ↦ h
  have hZi : HasInjectionIn M.carrier Z (aleph1In M.carrier) :=
    hasInjectionIn_prod_of_bounds hW hWc hwW hW (prod_mem hw hΦM) hWW
      (hasInjectionIn_prod_of_bounds hW hWc hwW hw hΦM (hasInjectionIn_of_subset hw hwW)
        (b3_hasInjectionIn_finSubsetsIn hW hW hWc hwW hWW))
  obtain ⟨α, hα, hCα⟩ := exists_stage_of_small hG hAll hCH hZ hZi
    (inter_mem hC (hsub hZ)) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  obtain ⟨σC, hσC, hσCn, hσCv⟩ := hCα
  have hαi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  obtain ⟨x, hx, e, hb⟩ := exists_block hα
  obtain ⟨g, hg, hgc, h⟩ := exists_splitting_colouring hAll.proper isLimitOrdinal_aleph2In.2.2 hTr
    hR hO hB hSh hOlim (Φ := Φ) rfl hαi (ZFSet.mem_insert_of_mem _ hx) hb hG hσC hσCn
  have hv : val G σC = C ∩ Z := (Unpredictable.val_upTo (hc := hαi) G hσCn).symm.trans hσCv
  rw [hv] at h
  refine ⟨g, hg, hgc, fun A hA hAW E hE hEc ↦ ?_⟩
  unfold IsClubIn at hEc
  rw [h1] at hEc
  obtain ⟨δ, hδ, hs⟩ := h A hA hAW E hE hEc
  have hch {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ChosenAt Φ (C ∩ Z) A δ n ↔
      ChosenAt Φ C A δ n := by
    refine exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_left fun _ ↦ ?_
    refine ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr ⟨h, ?_⟩⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hEc.1 hδ, ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩⟩
  refine ⟨δ, hδ, fun hinf l hl m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, h2, h3⟩ := hs (fun m hm ↦ by
    obtain ⟨n, hn, hmn, h⟩ := hinf m hm
    exact ⟨n, hn, hmn, (hch hn).mpr h⟩) l hl m hm
  exact ⟨n, hn, hmn, h2, (hch hn).mp h3⟩

end TopologyByExample.Forcing.TraceIteration
