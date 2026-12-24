/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageReflect
public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorel
public import TopologyByExample.Forcing.CaptureBorelStep.Guides
public import TopologyByExample.Forcing.CaptureBorelStep.Link
public import TopologyByExample.Forcing.CaptureBorelStep.PrincipalTable

/-!
# Borel ultrafilter guides and `hdecide` for Case 2 `C_l ↾ B` steps

Following `notes/forcing/eight-models/extensions.md` lines 265–290
("extend the guide in the usual way"):

1. `IsBorelUltra`: a `BorelFilter V X l B F` deciding every positive Borel
   subset `A ⊆ B` (`A ∈ F ∨ B \ A ∈ F`).
2. `exists_positive_inter_of_countable_cover`: if `𝒜 ∈ V` is a countable
   family of sets covering a positive set `C ∈ V` (`C ⊆ tuples V X l`),
   then `C ∩ A` is positive for some `A ∈ 𝒜`.
3. `IsBorelUltra.decides_event`: every maximal `BorelFilter` `F` on a ccc
   `C_l ↾ B` forcing decides every coded event `E` at every `t ∈ T`
   (via a maximal antichain of forcing conditions and `borel_sUnion`).
4. `PairIter.borel_decide`: packages `IsBorelUltra.decides_event`,
   `hT_guide`, and `forces_tablePull` to discharge the `hdecide` premise of
   `WideStageStepDecide.answers_succ_of_decide` for Case 2 `C_l ↾ B` rows.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureEvents CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X l B F T E t : ZFSet.{u}}

/-! ### 1. Maximal (ultrafilter) Borel guides -/

/-- A `BorelFilter` is maximal (a Borel ultrafilter) if for every positive Borel
subset `A ⊆ B`, either `A ∈ F` or `B \ A ∈ F` (with `B \ A` positive). -/
structure IsBorelUltra (V : Set ZFSet.{u}) [TransitiveModel V]
    (X l B F : ZFSet.{u}) : Prop extends BorelFilter V X l B F where
  /-- Every positive Borel subset of `B` is decided by `F`. -/
  decide : ∀ A ∈ positives V X l, A ⊆ B → A ∈ F ∨ (B \ A) ∈ F

/-- A positive set `C ∈ V` (`C ⊆ tuples V X l`) covered by a countable family
`𝒜 ∈ V` has positive intersection with some member `A ∈ 𝒜`. -/
theorem exists_positive_inter_of_countable_cover
    (hx : X ∈ V) (hl : l ∈ V)
    {𝒜 C : ZFSet.{u}} (h𝒜m : 𝒜 ∈ V) (h𝒜cnt : IsCountableIn V 𝒜)
    (hCm : C ∈ V) (hCsub_tup : C ⊆ tuples V X l)
    (hCp : Positive V X l C) (hCsub : C ⊆ ZFSet.sUnion 𝒜) :
    ∃ A ∈ 𝒜, Positive V X l (C ∩ A) := by
  by_contra hnone
  push Not at hnone
  let Good (A D : ZFSet.{u}) : Prop :=
    D ⊆ X ∧ IsCountableIn V D ∧
      ∀ z ∈ C, z ∈ A → ¬ (Distinct l z ∧ CaptureVertices.Avoids l z D)
  have hGood_def : Definable2 V Good := by
    have _ := hCm; have _ := hx; have _ := hl
    have hcnt := definable1_isCountableIn (M := V)
    have hdist : Definable1 V (Distinct l) := by
      unfold Distinct; zfdef [def_app, app_mem]
    have hav : Definable2 V (CaptureVertices.Avoids l) := by
      unfold CaptureVertices.Avoids; zfdef [def_app, app_mem]
    unfold Good
    zfdef [hcnt, hdist, hav]
  have htot : ∀ A ∈ 𝒜, ∃ D ∈ powersetIn V X, Good A D := by
    intro A hA
    have hnp := hnone A hA
    unfold Positive at hnp
    push Not at hnp
    obtain ⟨D, hDm, hDX, hDcnt, hDall⟩ := hnp
    exact ⟨D, (mem_powersetIn hx).mpr ⟨hDm, hDX⟩, hDX, hDcnt,
      fun z hzC hzA ⟨hd, ha⟩ ↦
        hDall z (hCsub_tup hzC) hd ha (ZFSet.mem_inter.mpr ⟨hzC, hzA⟩)⟩
  obtain ⟨f, hfm, hff, hfspec⟩ :=
    exists_selector_of_definable h𝒜m (powersetIn_mem hx) hGood_def htot
  let D_all := ZFSet.sUnion (ran f)
  have hD_m : D_all ∈ V := sUnion_mem (ran_mem hfm)
  have hD_sub : D_all ⊆ X := fun x hxD ↦ by
    obtain ⟨D, hD, hxD'⟩ := ZFSet.mem_sUnion.mp hxD
    obtain ⟨A, hA⟩ := mem_ran.mp hD
    have hAA : A ∈ 𝒜 := (ZFSet.pair_mem_prod.mp (hff.1 hA)).1
    exact (hfspec A hAA).1 (by rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hA])
  have hD_cnt : IsCountableIn V D_all := by
    have hrc : IsCountableIn V (ran f) := countable_range h𝒜m h𝒜cnt hfm hff
    by_cases hne : ∃ a, a ∈ ran f
    · obtain ⟨D₀, hD₀⟩ := hne
      obtain ⟨g, hgm, hgr⟩ :=
        exists_funsIn_ran_eq_of_isCountableIn (ran_mem hfm) (ran_mem hfm) (fun _ h ↦ h) hrc hD₀
      obtain ⟨hgV, hgf⟩ := (mem_funsIn omega_mem (ran_mem hfm)).mp hgm
      have hEq : D_all = ZFSet.sUnion (ran g) := by
        change ZFSet.sUnion (ran f) = _; rw [hgr]
      rw [hEq]
      exact hasInjectionIn_sUnion_of_indexed_countable
        omega_mem hasInjectionIn_omega_prod_omega hgV (isFunction_of_isFunc hgf)
        (dom_eq_of_isFunc hgf) fun n hn ↦ by
          have hDg : apply g n ∈ ran f := hgr ▸ mem_ran.mpr ⟨n, CaptureVertices.graph hgf hn⟩
          obtain ⟨A, hA⟩ := mem_ran.mp hDg
          have hAA : A ∈ 𝒜 := (ZFSet.pair_mem_prod.mp (hff.1 hA)).1
          have h := (hfspec A hAA).2.1
          rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hA] at h
    · push Not at hne
      have : D_all = ∅ := ZFSet.ext fun z ↦
        ⟨fun h ↦ by obtain ⟨D, hD, _⟩ := ZFSet.mem_sUnion.mp h; exact (hne D hD).elim,
         fun h ↦ (ZFSet.notMem_empty z h).elim⟩
      rw [this]; exact isCountableIn_empty
  obtain ⟨z, _, hzd, hza, hzC⟩ := hCp D_all hD_m hD_sub hD_cnt
  obtain ⟨A, hA, hzA⟩ := ZFSet.mem_sUnion.mp (hCsub hzC)
  have hD_A_sub : apply f A ⊆ D_all := fun x hx' ↦
    ZFSet.mem_sUnion.mpr ⟨apply f A, mem_ran.mpr ⟨A, CaptureVertices.graph hff hA⟩, hx'⟩
  exact (hfspec A hA).2.2 z hzC hzA ⟨hzd, fun i hi hxD ↦ hza i hi (hD_A_sub hxD)⟩

/-- Helper: `sUnion` of a countable family of Borel sets stays in `borel V X l`. -/
private theorem sUnion_mem_borel_of_countable
    (hx : X ∈ V) (hl : l ∈ V)
    {𝒜 : ZFSet.{u}} (h𝒜m : 𝒜 ∈ V) (h𝒜cnt : IsCountableIn V 𝒜)
    (h𝒜b : ∀ A ∈ 𝒜, A ∈ borel V X l) :
    ZFSet.sUnion 𝒜 ∈ borel V X l :=
  (borel_closed hx hl).join 𝒜 h𝒜m h𝒜b h𝒜cnt

/-- Every maximal `BorelFilter` `F` on a ccc `C_l ↾ B` forcing decides every
coded event `E` at every `t ∈ T`. -/
theorem IsBorelUltra.decides_event
    {hx : X ∈ V} {hl : l ∈ V} {hB : B ∈ positives V X l}
    (hccc : HasCCC V (restrictBelow hx hl hB))
    (hF : IsBorelUltra V X l B F)
    (hT : T ∈ V) (ht : t ∈ T) (hE : Code (restrictBelow hx hl hB) T E) :
    (∃ A ∈ F, CaptureEvents.Forces (restrictBelow hx hl hB) E A t) ∨
    (∃ A ∈ F, CaptureEvents.Forces (restrictBelow hx hl hB)
      (opposite (restrictBelow hx hl hB) T E) A t) := by
  let Q := restrictBelow hx hl hB
  let S := ZFSet.sep (fun A ↦ CaptureEvents.Forces Q E A t) Q.P
  have hSm : S ∈ V := by
    have _ := hE.mem; have _ := TransitiveModel.trans hT ht
    exact sep_mem_of_definable (by zfdef [def_forces Q]) Q.P_mem
  obtain ⟨𝒜, h𝒜a, h𝒜S, h𝒜max⟩ := exists_max_antichain_in_subset Q hSm ZFSet.sep_subset
  obtain ⟨h𝒜m, h𝒜anti⟩ := (mem_antichainsIn Q).mp h𝒜a
  have h𝒜cnt : IsCountableIn V 𝒜 := hccc 𝒜 h𝒜m h𝒜anti
  have h𝒜b : ∀ A ∈ 𝒜, A ∈ borel V X l := fun A hA ↦
    (mem_positives.mp (mem_restrictBelow.mp (h𝒜anti.1 hA)).1).1
  let U := ZFSet.sUnion 𝒜
  have hUb : U ∈ borel V X l := sUnion_mem_borel_of_countable hx hl h𝒜m h𝒜cnt h𝒜b
  have hUB : U ⊆ B := fun z hz ↦ by
    obtain ⟨A, hA, hzA⟩ := ZFSet.mem_sUnion.mp hz
    exact (mem_restrictBelow.mp (h𝒜anti.1 hA)).2 hzA
  have hU_forces : ∀ (hUp : Positive V X l U), CaptureEvents.Forces Q E U t := fun hUp ↦ by
    intro C hC hCU
    obtain ⟨hCp, hCB, hsub⟩ := restrictBelow_le.mp hCU
    obtain ⟨A, hA, hCAp⟩ := exists_positive_inter_of_countable_cover hx hl h𝒜m h𝒜cnt
      (TransitiveModel.trans Q.P_mem hC) (borel_sub hx hl (mem_positives.mp hCp).1)
      (mem_positives.mp hCp).2 hsub.2.2
    have hCA_pos : C ∩ A ∈ positives V X l :=
      mem_positives.mpr ⟨borel_inter hx hl (mem_positives.mp hCp).1 (h𝒜b A hA), hCAp⟩
    have hCA_P : C ∩ A ∈ Q.P :=
      mem_restrictBelow.mpr ⟨hCA_pos, fun _ hz ↦ hCB (ZFSet.mem_inter.mp hz).1⟩
    have hCA_le_C : Q.Le (C ∩ A) C :=
      restrictBelow_le.mpr ⟨hCA_pos, fun _ hz ↦ hCB (ZFSet.mem_inter.mp hz).1,
        hCp, hCB, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩
    have hCA_le_A : Q.Le (C ∩ A) A :=
      restrictBelow_le.mpr ⟨hCA_pos, fun _ hz ↦ hCB (ZFSet.mem_inter.mp hz).1,
        (mem_restrictBelow.mp (h𝒜anti.1 hA)).1, (mem_restrictBelow.mp (h𝒜anti.1 hA)).2,
        fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩
    have hAf : CaptureEvents.Forces Q E A t := (ZFSet.mem_sep.mp (h𝒜S hA)).2
    obtain ⟨D, hD, hDCA, hDat⟩ := hAf (C ∩ A) hCA_P hCA_le_A
    exact ⟨D, hD, hDCA.trans hCA_le_C, hDat⟩
  have hcomp_ref : ∀ (hdiff : B \ U ∈ positives V X l),
      CaptureEvents.Forces Q (opposite Q T E) (B \ U) t := fun hdiff ↦ by
    have hBU_P : B \ U ∈ Q.P :=
      mem_restrictBelow.mpr ⟨hdiff, fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1⟩
    have hBU_ref : Refutes Q E (B \ U) t := by
      intro C hC hCBU hCat
      have hCf : CaptureEvents.Forces Q E C t := fun D hD hDC ↦
        ⟨D, hD, Q.le_refl D hD, hE.down hDC hCat⟩
      have hCS : C ∈ S := ZFSet.mem_sep.mpr ⟨hC, hCf⟩
      obtain ⟨A, hA, W, hW, hWC, hWA⟩ := h𝒜max C hCS
      obtain ⟨hWp, -, -, -, hWsubA⟩ := restrictBelow_le.mp hWA
      obtain ⟨-, -, -, -, hWsubC⟩ := restrictBelow_le.mp hWC
      obtain ⟨-, -, -, -, hCsubBU⟩ := restrictBelow_le.mp hCBU
      obtain ⟨z, _, _, _, hzW⟩ := (mem_positives.mp hWp).2 ∅ (empty_mem V)
        (ZFSet.empty_subset _) (isCountableIn_empty)
      exact (ZFSet.mem_sdiff.mp (hCsubBU (hWsubC hzW))).2
        (ZFSet.mem_sUnion.mpr ⟨A, hA, hWsubA hzW⟩)
    exact (opposite_code Q hT hE.mem).forces (at_opposite.mpr ⟨hBU_P, ht, hBU_ref⟩)
  by_cases hUp : Positive V X l U
  · have hUpos : U ∈ positives V X l := mem_positives.mpr ⟨hUb, hUp⟩
    rcases hF.decide U hUpos hUB with hUF | hBUF
    · exact .inl ⟨U, hUF, hU_forces hUp⟩
    · exact .inr ⟨B \ U, hBUF, hcomp_ref (hF.sub _ hBUF).1⟩
  · have hcl := borel_closed hx hl
    have hBU_eq : B \ U = B ∩ (tuples V X l \ U) := ZFSet.ext fun z ↦ by
      simp only [ZFSet.mem_sdiff, ZFSet.mem_inter]
      exact ⟨fun ⟨hzB, hzn⟩ ↦ ⟨hzB, borel_sub hx hl (mem_positives.mp hB).1 hzB, hzn⟩,
        fun ⟨hzB, _, hzn⟩ ↦ ⟨hzB, hzn⟩⟩
    have hBU_b : B \ U ∈ borel V X l := by
      rw [hBU_eq]; exact borel_inter hx hl (mem_positives.mp hB).1 (hcl.compl U hUb)
    have hBU_p : Positive V X l (B \ U) := by
      intro D hDm hDX hDc
      unfold Positive at hUp; push Not at hUp
      obtain ⟨D', hD'm, hD'X, hD'c, hD'all⟩ := hUp
      let D₂ := D ∪ D'
      have hD₂m : D₂ ∈ V := union_mem hDm hD'm
      have hD₂X : D₂ ⊆ X := fun x hx ↦
        (ZFSet.mem_union.mp hx).elim (hDX ·) (hD'X ·)
      have hD₂c : IsCountableIn V D₂ := isCountableIn_union hDm hD'm hDc hD'c
      obtain ⟨z, hzt, hzd, hza, hzB⟩ := (mem_positives.mp hB).2 D₂ hD₂m hD₂X hD₂c
      have hz_nU : z ∉ U := fun hzU ↦
        hD'all z hzt hzd (fun i hi hx' ↦ hza i hi (ZFSet.mem_union.mpr (.inr hx'))) hzU
      exact ⟨z, hzt, hzd, fun i hi hx' ↦ hza i hi (ZFSet.mem_union.mpr (.inl hx')),
        ZFSet.mem_sdiff.mpr ⟨hzB, hz_nU⟩⟩
    have hdiff : B \ U ∈ positives V X l := mem_positives.mpr ⟨hBU_b, hBU_p⟩
    rcases hF.decide (B \ U) hdiff (fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1) with hBUF | hBBU
    · exact .inr ⟨B \ U, hBUF, hcomp_ref hdiff⟩
    · have hsubU : B \ (B \ U) ⊆ U := fun z hz ↦ by
        obtain ⟨hzB, hzn⟩ := ZFSet.mem_sdiff.mp hz
        by_contra hznU
        exact hzn (ZFSet.mem_sdiff.mpr ⟨hzB, hznU⟩)
      exact (hUp (positive_mono (mem_positives.mp (hF.sub _ hBBU).1).2 hsubU)).elim

/-! ### 2. Concrete `hdecide` for Case 2 `C_l ↾ B` rows -/

variable {M : CTM.{u}} {C : Plan M.carrier true} {B₀ : ForcingPoset M.carrier}
  {j f l B_c T_tab : ZFSet.{u}}

/-- Concrete `hdecide` premise of `WideStageStepDecide.answers_succ_of_decide`
for a Case 2 Borel-cone (`C_l ↾ B`) row built from a `BorelTable` whose
guide fibers are maximal (`IsBorelUltra`). -/
theorem PairIter.borel_decide (K : PairIter C B₀ f (insert j j)) (hj : j ∈ insert j j)
    (tbl : BorelTable (normPoset (K.stage j hj).poset) X l B_c T_tab)
    (hQ_ccc : ∀ G, ∀ hG : IsGeneric (K.stage j hj).poset G,
      HasCCC (M.extend _ (normFilter_generic hG)).carrier
        (tbl.cone.poset (normFilter_generic hG)))
    (htest_iff : ∀ a ∈ B₀.P, ∀ u ∈ C.pool j,
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      PairTest f j a u e e' ↔
        ZFSet.pair (normElem (K.stage j hj).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row M.carrier (normPoset (K.stage j hj).poset).P
            (normPoset (K.stage j hj).poset).le T_tab true)
    (hguide_ultra : ∀ G, ∀ hG : IsGeneric (K.stage j hj).poset G,
      ∀ n ∈ C.indices, ∃ F,
        IsBorelUltra (M.extend _ (normFilter_generic hG)).carrier X l
          (val (normFilter (K.stage j hj).poset G) B_c) F ∧
        ∀ A ∈ F, ∃ ξ ∈ aleph1In M.carrier,
          val (normFilter (K.stage j hj).poset G) (apply T_tab (ZFSet.pair n ξ)) = A) :
    ∀ n ∈ C.indices, ∀ G, IsGeneric (K.stage j hj).poset G →
      ∀ T E t, T ∈ M.carrier → t ∈ T → Code K.poset T E →
        (∃ a ∈ B₀.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset E
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t) ∨
        (∃ a ∈ B₀.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.poset (opposite K.poset T E)
            (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) u)) t) := by
  intro n hn G hG T E t hT ht hE
  let I := K.stage j hj
  let G' := normFilter I.poset G
  have hG' : IsGeneric (normPoset I.poset) G' := normFilter_generic hG
  let Q := tbl.cone.poset hG'
  have hsubV : M.carrier ⊆ (M.extend _ hG').carrier := subset_genericExtension _ hG'.one_mem
  have hX_mem : ∀ e ∈ entries M.carrier true, val G' (apply T_tab e) ∈ Q.P :=
    fun _ he ↦ tbl.cond G' hG' he
  have hX_le : ∀ {a u e₁ e₂ : ZFSet.{u}}, a ∈ B₀.P → u ∈ C.pool j →
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      PairTest f j a u e₁ e₂ → ZFSet.pair a u ∈ G →
      Q.Le (val G' (apply T_tab e₁)) (val G' (apply T_tab e₂)) := by
    intro a u e₁ e₂ ha hu he₁ he₂ hpt hauG
    have hp : ZFSet.pair a u ∈ I.poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
    have hnp := mem_normDom.mpr ⟨ZFSet.pair a u, hp, rfl⟩
    have hr := (htest_iff a ha u hu e₁ he₁ e₂ he₂).mp hpt
    have hsub := (tbl.row_iff hnp he₁ he₂).mp hr G' hG' ⟨ZFSet.pair a u, hauG, rfl⟩
    have h1 := mem_restrictBelow.mp (hX_mem e₁ he₁)
    have h2 := mem_restrictBelow.mp (hX_mem e₂ he₂)
    exact restrictBelow_le.mpr ⟨h1.1, h1.2, h2.1, h2.2, hsub⟩
  have hX_le_iff : ∀ {e₁ e₂ : ZFSet.{u}},
      e₁ ∈ entries M.carrier true → e₂ ∈ entries M.carrier true →
      Q.Le (val G' (apply T_tab e₁)) (val G' (apply T_tab e₂)) →
      ∃ a ∈ B₀.P, ∃ u ∈ C.pool j, ZFSet.pair a u ∈ G ∧ PairTest f j a u e₁ e₂ := by
    intro e₁ e₂ he₁ he₂ hle
    have hsub := (restrictBelow_le.mp hle).2.2.2.2
    obtain ⟨x, hxG', hr⟩ := (tbl.row_truth hG' he₁ he₂).mp hsub
    obtain ⟨p, hpG, rfl⟩ := hxG'
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hpG)
    exact ⟨a, ha, u, hu, hpG, (htest_iff a ha u hu e₁ he₁ e₂ he₂).mpr hr⟩
  have hX_onto : ∀ q ∈ Q.P, ∃ e ∈ entries M.carrier true, val G' (apply T_tab e) = q :=
    fun q hq ↦ tbl.entry G' hG' q hq
  have hT' : T ∈ (M.extend _ hG').carrier := hsubV hT
  have hYes := K.tablePull_code hj hG tbl.mem (fun _ he ↦ tbl.name he) Q hT hE.mem
  have hN := opposite_code K.poset hT hE.mem
  have hNo := K.tablePull_code hj hG tbl.mem (fun _ he ↦ tbl.name he) Q hT hN.mem
  obtain ⟨F, hFu, hFtag⟩ := hguide_ultra G hG n hn
  rcases hFu.decides_event (hQ_ccc G hG) hT' ht hYes with ⟨A, hAF, hf⟩ | ⟨A, hAF, hf⟩
  · left
    obtain ⟨ξ, hξ, rfl⟩ := hFtag A hAF
    obtain ⟨a, ha, u, hu, hauG, hf'⟩ := K.forces_tablePull hj hG tbl.mem (fun _ he ↦ tbl.name he)
      Q hX_mem hX_le hX_le_iff hX_onto ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩) hT ht hE hf
    exact ⟨a, ha, u, hu, hauG, ξ, hξ, hf'⟩
  · right
    obtain ⟨ξ, hξ, rfl⟩ := hFtag A hAF
    have hhf_no : CaptureEvents.Forces Q (K.tablePull hj hG Q T_tab T (opposite K.poset T E))
        (val G' (apply T_tab (ZFSet.pair n ξ))) t := by
      refine (CaptureEvents.forces_iff (M := M.extend _ hG') hNo
        (TransitiveModel.trans hT' ht)).mpr fun H_f hHf hqH ↦ ?_
      have hnot := hf.truth (opposite_code Q hT' hYes.mem).mem
        (TransitiveModel.trans hT' ht) hHf hqH
      have hGK := K.assemble_of_table hj hG tbl.mem (fun _ he ↦ tbl.name he)
        Q hX_mem hX_le hX_le_iff hX_onto hHf
      exact (K.happens_tablePull hj hG Q hN ht hX_onto hHf).mpr
        ((happens_opposite hT hE hGK ht).mpr fun hpos ↦
          (happens_opposite hT' hYes hHf ht).mp hnot
            ((K.happens_tablePull hj hG Q hE ht hX_onto hHf).mpr hpos))
    obtain ⟨a, ha, u, hu, hauG, hf'⟩ := K.forces_tablePull hj hG tbl.mem (fun _ he ↦ tbl.name he)
      Q hX_mem hX_le hX_le_iff hX_onto ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩) hT ht hN hhf_no
    exact ⟨a, ha, u, hu, hauG, ξ, hξ, hf'⟩

end TopologyByExample.Forcing.CaptureWideModels
