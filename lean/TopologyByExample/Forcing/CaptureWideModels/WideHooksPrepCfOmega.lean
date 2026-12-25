/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideHooksPrepGoodModel
public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitCfOmegaDone
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelMix

/-!
# `cf(δ) = ω` bridge hooks and `RecChainInvariant`

Packages and discharges as completely as possible the remaining `cf(δ) = ω`
bridge hooks of `IndExtState.limit_cf_omega_done`
(`IndExtLimitCfOmegaDone.lean`):

1. `WideThetaChoice.iterP_mem_H`: derives `hP_H` unconditionally from
   `WideThetaChoice.pow_Pn_H`.
2. `stage_generic_coherent_of_towerRO`: proves mutual coherence across cuts
   `seq m₁ ⊆ seq m₂` for any sequence of `N`-generics `G_seq m` matching `x`
   and extending `G₀ ↾ seq m`, unconditionally from `elemUnique_of_towerRO`.
3. `meet_of_clashes_cf_omega_id`: specializes
   `IndExtLimitCfOmegaDone.meet_of_clashes_cf_omega`
   (`LimitStat2.dense_hit_of_clashes_cf_omega`) to `I₀ = I₁ = S.iters n`
   with `idCompleteEmbed`.
4. `hq_lift_of_bounded_support`: proves `hq_lift` unconditionally for any
   condition `q = (a, u)` whose coordinate domain `dom u` is bounded below
   some `seq m`.
5. `indGenAt_and_extendsElem_of_towerRO`: combines
   `IndExtBorelMix.indGenAt_of_towerRO` and
   `IndExtBorelMix.extendsElem_of_elemUnique` into one reusable bridge theorem.
6. `hasPosExt_ext_of_code_elem`: proves the exact `hpos_ext_ext` hypothesis of
   `IndExtState.limit_cf_omega_done` (feeding
   `PosExtCfOmega.hasPosExt_of_elem_extension`) from `elemSubmodel_W0`,
   `IndExtBorelMix.indGenAt_of_towerRO`, `IndExtBorelMix.extendsElem_of_elemUnique`,
   `hasCCC_cover_countable_subset`, and a code-forcing witness inside `N`.
7. `sections_cf_omega_bridge` and `localizes_cf_omega_bridge`: direct bridges
   calling `PairIter.sections_cf_omega` and `PairIter.localizes_in_of_stage_family`.
8. `RecChainInvariant` and `RecChainInvariant.to_limit_cf_omega_state`: clean
   chain-level invariant bundle assembling `IndExtState.limit_cf_omega_done`
   with `hpow_P0`, `hP_H`, `h1θ`, `hθM`, `hθReg` discharged automatically from
   `WideThetaChoice`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet PartitionForcing PairIter

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Automatic `hP_H` from `WideThetaChoice` -/

/-- For every `S : RemapStageData s c P_tag δ` and every `n : ℕ`,
`(S.iters n).poset.P ∈ heredCardLtIn s.middle.carrier T.θ`. -/
theorem WideThetaChoice.iterP_mem_H (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (n : ℕ) :
    (S.iters n).poset.P ∈ heredCardLtIn s.middle.carrier T.θ :=
  heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ (T.pow_Pn_H S n)
    ((mem_powersetIn (S.iters n).poset.P_mem).mpr ⟨(S.iters n).poset.P_mem, fun _ h ↦ h⟩)

/-! ### 2. Cut coherence from `elemUnique_of_towerRO` and `hmeet`/`hq_lift` bridges -/

private theorem lift_stage_mem_P_prep {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j p : ZFSet.{u}} (hj : j ∈ δ)
    (hp : p ∈ (I.stage j hj).poset.P) : p ∈ I.poset.P := by
  have hsub := I.ord.isTransitive j hj
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩

private theorem cut_self_of_bounded {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j a u : ZFSet.{u}} (hj : j ∈ δ)
    (ha : a ∈ B.P) (hu : u ∈ C.pool δ) (hbd : dom u ⊆ j) :
    apply (PairIter.cutGraph I (I.stage j hj)) (ZFSet.pair a u) = ZFSet.pair a u := by
  have hsub := I.ord.isTransitive j hj
  rw [PairIter.apply_cutGraph I (I.stage j hj) hsub ha hu]
  congr 1; ext z; simp only [mem_restrict]
  exact ⟨And.left, fun hz ↦ by
    obtain ⟨l, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hu).sub hz)
    exact ⟨hz, l, hbd (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩⟩

/-- Direct proof of `hq_lift`'s conclusion for any condition `q = (a, u)`
whose coordinate domain `dom u` is already contained in some `seq m`. -/
theorem hq_lift_of_bounded_support (S : RemapStageData s c P_tag δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    {n k : ℕ} {q : ZFSet.{u}} (hqP : q ∈ (S.iters (n + k)).poset.P)
    (hb : ∃ m : ℕ, ∃ a u, q = ZFSet.pair a u ∧ dom u ⊆ seq m) :
    ∃ m : ℕ, ∀ (G_xy : Set ZFSet.{u}),
      apply (PairIter.cutGraph (S.iters (n + k))
        ((S.iters (n + k)).stage (seq m) (hseq m))) q ∈ G_xy →
      q ∈ G_xy := by
  obtain ⟨m, a, u, rfl, hbd⟩ := hb
  obtain ⟨a', ha', u', hu', heq⟩ := ZFSet.mem_prod.mp hqP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨m, fun G_xy hmem ↦ by
    rwa [cut_self_of_bounded (S.iters (n + k)) (hseq m) ha' hu' hbd] at hmem⟩

/-- Unconditional mutual coherence across cuts `seq m₁ ⊆ seq m₂` for any
sequence of `N`-generics `G_seq m` on `(stm m).stage.iters n` matching `x`
and extending `G₀ ↾ seq m`, proved via `elemUnique_of_towerRO`. -/
theorem stage_generic_coherent_of_towerRO (S : RemapStageData s c P_tag δ)
    {θ : ZFSet.{u}} {gm : GoodCutModel s θ}
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (h1θ : aleph1In s.middle.carrier ∈ θ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (stm : ∀ m, IndExtState s c P_tag (seq m) θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hseq_N : ∀ m, seq m ∈ gm.middleSubmodel)
    (hmp_prev : ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
      (∀ j, ((stm m).stage.emb 0 j).fn ∈ gm.middleSubmodel) ∧
      (∀ j, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply ((stm m).stage.emb 0 j).fn p ∈ gm.middleSubmodel))
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {n : ℕ} {x : ZFSet.{u}}
    (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    (G_seq : ℕ → Set ZFSet.{u})
    (hG_el : ∀ m, IsElemGeneric ((stm m).stage.iters n).poset gm.middleSubmodel (G_seq m))
    (hG_mb : ∀ m, MatchesBase (stm m).stage n gm.middleSubmodel x (G_seq m))
    (hG_ext : ∀ m, ExtendsElem (stm m).stage 0 n gm.middleSubmodel
      ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀) (G_seq m))
    {m₁ m₂ : ℕ} (hsub : seq m₁ ⊆ seq m₂) (hmem₁₂ : seq m₁ ∈ seq m₂) :
    { p | p ∈ G_seq m₂ ∧
      p ∈ (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂).poset.P } = G_seq m₁ := by
  let N := gm.middleSubmodel
  obtain ⟨mp₁, hE₁, ha₁⟩ := hmp_prev m₁
  obtain ⟨mp₂, _, _⟩ := hmp_prev m₂
  have hEl := mp₁.elem.2.2
  have hpeq_01 := pair_stage_poset_eq_of_res (S.iters 0) ((stm m₁).stage.iters 0)
    (hseq m₁) (hres m₁ 0)
  have hpeq_n1 := pair_stage_poset_eq_of_res (S.iters n) ((stm m₁).stage.iters n)
    (hseq m₁) (hres m₁ n)
  have hpeq_02 := pair_stage_poset_eq_of_res (S.iters 0) ((stm m₂).stage.iters 0)
    (hseq m₂) (hres m₂ 0)
  have hpeq_n2 := pair_stage_poset_eq_of_res (S.iters n) ((stm m₂).stage.iters n)
    (hseq m₂) (hres m₂ n)
  have hres_12 : ∀ r, restrict ((stm m₂).stage.books r) (seq m₁) =
      restrict ((stm m₁).stage.books r) (seq m₁) := fun r ↦ by
    have hr1 := hres m₁ r
    have hr2 := hres m₂ r
    calc restrict ((stm m₂).stage.books r) (seq m₁)
        = restrict (restrict ((stm m₂).stage.books r) (seq m₂)) (seq m₁) := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨hz, l, hl, y, he⟩ ↦ ⟨⟨hz, l, hsub hl, y, he⟩, l, hl, y, he⟩,
            fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩⟩
      _ = restrict (restrict (S.books r) (seq m₂)) (seq m₁) := by rw [← hr2]
      _ = restrict (S.books r) (seq m₁) := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩,
            fun ⟨hz, l, hl, y, he⟩ ↦ ⟨⟨hz, l, hsub hl, y, he⟩, l, hl, y, he⟩⟩
      _ = restrict ((stm m₁).stage.books r) (seq m₁) := hr1
  have hk_12 : restrict ((stm m₂).stage.kinds) (seq m₁) =
      restrict ((stm m₁).stage.kinds) (seq m₁) := by
    calc restrict ((stm m₂).stage.kinds) (seq m₁)
        = restrict (restrict ((stm m₂).stage.kinds) (seq m₂)) (seq m₁) := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨hz, l, hl, y, he⟩ ↦ ⟨⟨hz, l, hsub hl, y, he⟩, l, hl, y, he⟩,
            fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩⟩
      _ = restrict (restrict S.kinds (seq m₂)) (seq m₁) := by rw [← hkinds m₂]
      _ = restrict S.kinds (seq m₁) := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩,
            fun ⟨hz, l, hl, y, he⟩ ↦ ⟨⟨hz, l, hsub hl, y, he⟩, l, hl, y, he⟩⟩
      _ = restrict ((stm m₁).stage.kinds) (seq m₁) := hkinds m₁
  have hpeq_12_0 := pair_stage_poset_eq_of_res ((stm m₂).stage.iters 0) ((stm m₁).stage.iters 0)
    hmem₁₂ (hres_12 0)
  have hpeq_12_n := pair_stage_poset_eq_of_res ((stm m₂).stage.iters n) ((stm m₁).stage.iters n)
    hmem₁₂ (hres_12 n)
  let G₀₁ := (S.iters 0).projFilter ((S.iters 0).stage (seq m₁) (hseq m₁)) G₀
  have hG₀₁ : IsGeneric ((stm m₁).stage.iters 0).poset G₀₁ :=
    isGeneric_congr_poset hpeq_01
      ((S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive (seq m₁) (hseq m₁)) hG₀)
  let G₀₂ := (S.iters 0).projFilter ((S.iters 0).stage (seq m₂) (hseq m₂)) G₀
  have hG₀₂ : IsGeneric ((stm m₂).stage.iters 0).poset G₀₂ :=
    isGeneric_congr_poset hpeq_02
      ((S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive (seq m₂) (hseq m₂)) hG₀)
  let H : Set ZFSet.{u} :=
    { p | p ∈ G_seq m₂ ∧
      p ∈ (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂).poset.P }
  have hH_el : IsElemGeneric ((stm m₁).stage.iters n).poset N H :=
    hpeq_12_n ▸ restrict_elemGeneric_top ((stm m₂).stage.iters n) ((stm m₂).stage.cccs n)
      hmem₁₂ hθM hθReg h1θ hEl
      (hpeq_12_n ▸ mp₁.iterP_mem n) (hpeq_12_n ▸ mp₁.iterLe_mem n)
      (mp₂.iterP_mem n) (mp₂.iterLe_mem n) (hseq_N m₁) (hG_el m₂)
  have hH_mb : MatchesBase (stm m₁).stage n N x H := fun a ha haN ↦
    (and_iff_left (ZFSet.pair_mem_prod.mpr
      ⟨ha, mem_pool.mpr (s.base.empty_valid (seq m₁))⟩)).trans
      (hG_mb m₂ a ha haN)
  have hH_ext : ExtendsElem (stm m₁).stage 0 n N G₀₁ H := by
    intro p hpP hpN
    have hpS2 : p ∈ (((stm m₂).stage.iters 0).stage (seq m₁) hmem₁₂).poset.P :=
      hpeq_12_0.symm ▸ hpP
    have hpFull2 : p ∈ ((stm m₂).stage.iters 0).poset.P :=
      lift_stage_mem_P_prep ((stm m₂).stage.iters 0) hmem₁₂ hpS2
    have hpFull : p ∈ (S.iters 0).poset.P :=
      lift_stage_mem_P_prep (S.iters 0) (hseq m₂) (hpeq_02.symm ▸ hpFull2)
    have h0_iff : p ∈ G₀₁ ↔ p ∈ G₀₂ := by
      have hp1 : p ∈ ((S.iters 0).stage (seq m₁) (hseq m₁)).poset.P := hpeq_01.symm ▸ hpP
      have hp2 : p ∈ ((S.iters 0).stage (seq m₂) (hseq m₂)).poset.P :=
        hpeq_02.symm ▸ hpFull2
      exact (pair_projFilter_mem_iff (S.iters 0) hG₀ (hseq m₁) hp1).trans
        (pair_projFilter_mem_iff (S.iters 0) hG₀ (hseq m₂) hp2).symm
    have hemb_eq : apply ((stm m₁).stage.emb 0 n).fn p =
        apply ((stm m₂).stage.emb 0 n).fn p :=
      (apply_emb_stage_eq (S := (stm m₂).stage) (Sj := (stm m₁).stage)
        hmem₁₂ hk_12 hres_12 0 n hpS2).symm
    have hamp_j : apply ((stm m₂).stage.emb 0 n).fn p ∈
        (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂).poset.P := by
      rw [← hemb_eq, hpeq_12_n]
      have aux : ∀ r (_ : r = 0 + n),
          apply ((stm m₁).stage.emb 0 n).fn p ∈ ((stm m₁).stage.iters r).poset.P := by
        rintro _ rfl; exact ((stm m₁).stage.emb 0 n).apply_mem_P hpP
      exact aux n (Nat.zero_add n).symm
    have hamp_full2 : apply ((stm m₂).stage.emb 0 n).fn p ∈
        ((stm m₂).stage.iters n).poset.P :=
      lift_stage_mem_P_prep ((stm m₂).stage.iters n) hmem₁₂ hamp_j
    have hle_0n : ∀ {δ' : ZFSet.{u}} {S' : RemapStageData s c P_tag δ'} {u v : ZFSet.{u}},
        (S'.iters (0 + n)).poset.Le u v ↔ (S'.iters n).poset.Le u v := by
      intro _ S' u v
      have aux : ∀ r (_ : r = 0 + n),
          (S'.iters (0 + n)).poset.Le u v ↔ (S'.iters r).poset.Le u v := by
        rintro _ rfl; exact Iff.rfl
      exact aux n (Nat.zero_add n).symm
    have hle_j : ∀ {a b},
        a ∈ (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂).poset.P →
        b ∈ (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂).poset.P →
        (((stm m₁).stage.iters n).poset.Le a b ↔ ((stm m₂).stage.iters n).poset.Le a b) :=
      fun {a b} ha hb ↦
        (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
          ∀ {u v}, P₁.Le u v ↔ P₂.Le u v from
            by rintro _ _ rfl _ _; exact Iff.rfl) hpeq_12_n.symm
        |>.trans (pair_stage_le_iff ((stm m₂).stage.iters n) hmem₁₂ ha hb)
    rw [h0_iff]
    refine (hG_ext m₂ p hpFull2 hpN).trans ⟨?_, ?_⟩
    · rintro ⟨r, hrG, hrl⟩
      have hrFull : r ∈ ((stm m₂).stage.iters n).poset.P := ((hG_el m₂).subset r hrG).1
      have hsub_12 := ((stm m₂).stage.iters n).ord.isTransitive (seq m₁) hmem₁₂
      have hπ := ((stm m₂).stage.iters n).hasProjection_cut
        (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂) hsub_12
      let rc := apply (PairIter.cutGraph ((stm m₂).stage.iters n)
        (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂)) r
      have hrcP : rc ∈ (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂).poset.P :=
        apply_mem_codomain hπ.func hrFull
      have hrcN : rc ∈ N := cut_mem_elem ((stm m₂).stage.iters n) hmem₁₂
        hθM hθReg h1θ hEl (hseq_N m₁) hrFull ((hG_el m₂).subset r hrG).2
      have hrc_G : rc ∈ G_seq m₂ :=
        (hG_el m₂).upward hrG
          (lift_stage_mem_P_prep ((stm m₂).stage.iters n) hmem₁₂ hrcP) hrcN (by
          obtain ⟨ar, har, ur, hur, hre⟩ := ZFSet.mem_prod.mp hrFull
          simp only [rc, hre, PairIter.apply_cutGraph _ _ hsub_12 har hur]
          exact pair_le_cut ((stm m₂).stage.iters n) hsub_12
            (TransitiveModel.trans ((stm m₂).stage.iters n).mem hmem₁₂)
            (((stm m₂).stage.iters n).ord.mem hmem₁₂) har hur)
      have hamp_fix : apply (PairIter.cutGraph ((stm m₂).stage.iters n)
          (((stm m₂).stage.iters n).stage (seq m₁) hmem₁₂))
          (apply ((stm m₂).stage.emb 0 n).fn p) = apply ((stm m₂).stage.emb 0 n).fn p := by
        obtain ⟨aa, haa, uu, huu, hpe⟩ := ZFSet.mem_prod.mp hamp_j
        rw [hpe, PairIter.apply_cutGraph _ _ hsub_12 haa
          (mem_pool.mpr ((mem_pool.mp huu).mono hsub_12))]
        congr 1; ext z; simp only [mem_restrict]
        exact ⟨And.left, fun hz ↦ by
          obtain ⟨l, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp huu).sub hz)
          exact ⟨hz, l, (mem_pool.mp huu).bound (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩⟩
      refine ⟨rc, ⟨hrc_G, hrcP⟩, ?_⟩
      rw [hemb_eq, hle_0n]
      have hmono := hπ.mono r hrFull _ hamp_full2 (hle_0n.mp hrl)
      rw [hamp_fix] at hmono
      exact (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
        ∀ {u v}, P₁.Le u v → P₂.Le u v from by rintro _ _ rfl _ _ h; exact h)
        hpeq_12_n hmono
    · rintro ⟨r, ⟨hrG, hrP⟩, hrl⟩
      rw [hemb_eq, hle_0n] at hrl
      exact ⟨r, hrG, hle_0n.mpr ((hle_j hrP hamp_j).mp hrl)⟩
  have hpow_1 : powersetIn s.middle.carrier ((stm m₁).stage.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ := by
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (powersetIn_mem ((stm m₁).stage.iters 0).poset.P_mem) hpow_P0 fun z hz ↦ ?_
    obtain ⟨hzm, hzs⟩ := (mem_powersetIn ((stm m₁).stage.iters 0).poset.P_mem).mp hz
    exact (mem_powersetIn (S.iters 0).poset.P_mem).mpr
      ⟨hzm, fun p hp ↦
        lift_stage_mem_P_prep (S.iters 0) (hseq m₁) (hpeq_01.symm ▸ hzs hp)⟩
  exact elemUnique_of_towerRO mp₁ (stm m₁).towerRO hpow_1 hE₁ ha₁ hG₀₁
    hx hxd hxN hH_el (hG_el m₁) hH_mb (hG_mb m₁) hH_ext (hG_ext m₁)

/-- Specialization of `IndExtLimitCfOmegaDone.meet_of_clashes_cf_omega`
(`LimitStat2.dense_hit_of_clashes_cf_omega`) to `I₀ = I₁ = S.iters n` with
`idCompleteEmbed`. -/
theorem meet_of_clashes_cf_omega_id (S : RemapStageData s c P_tag δ) (n : ℕ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hstep : ∀ m, seq m ⊆ seq (m + 1))
    (hcof : ∀ j ∈ δ, ∃ m : ℕ, j ∈ seq m)
    {A : ZFSet.{u}} (hA_sub : A ⊆ (S.iters n).poset.P) {a₁ u₁ : ZFSet.{u}}
    (ha₁ : a₁ ∈ (extraZeroLift s c n).P) (hu₁ : u₁ ∈ s.base.pool δ)
    (hrank_at : ∀ m : ℕ, ∀ t ∈ (s.base.sys.tail ((S.iters n).stage (seq m) (hseq m)).mem).P,
      CaptureIteration.Plan.Matches (seq m) δ t u₁ s.base.indices →
      ∃ q ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P, ∃ γ : Ordinal.{u},
        (∀ z ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P,
          ((S.iters n).stage (seq m) (hseq m)).poset.Le z q →
          ((S.iters n).stage (seq m) (hseq m)).poset.Compat z
            (ZFSet.pair a₁ (restrict u₁ (seq m)))) ∧
        AntichainRank (S.iters n) seq hseq A γ m q t)
    {s_pat : ZFSet.{u}} (hs_pat : s_pat ∈ (s.base.sys.poset s.base.sys.coords).P)
    (hdom_u : dom (guide u₁ s.base.indices) ⊆ dom s_pat) :
    ∃ p_fin ∈ (S.iters n).poset.P, (S.iters n).poset.Le p_fin (ZFSet.pair a₁ u₁) ∧
      ∃ w ∈ A, (S.iters n).poset.Le p_fin w := by
  let emb := idCompleteEmbed (extraZeroLift s c n)
  obtain ⟨p_fin, hp_fin, hple, w, hwA, hpw⟩ :=
    meet_of_clashes_cf_omega (S.iters n) (S.iters n) emb h0 hlim seq hseq hstep hcof
      (fun j _ a ha u e e' ht ↦ by rwa [apply_idCompleteEmbed (extraZeroLift s c n) ha])
      (fun j hj x hx y hy hnc ⟨z, hz, hzx, hzy⟩ ↦ hnc ⟨z, hz, by
        have hfx : apply (padGraph ((S.iters n).stage j hj) ((S.iters n).stage j hj) emb.fn) x =
            x := by
          obtain ⟨ax, hax, ux, hux, rfl⟩ := ZFSet.mem_prod.mp hx
          rw [apply_padGraph _ _ emb hax hux, apply_idCompleteEmbed _ hax]
        have hfy : apply (padGraph ((S.iters n).stage j hj) ((S.iters n).stage j hj) emb.fn) y =
            y := by
          obtain ⟨ay, hay, uy, huy, rfl⟩ := ZFSet.mem_prod.mp hy
          rw [apply_padGraph _ _ emb hay huy, apply_idCompleteEmbed _ hay]
        rwa [hfx] at hzx, by
        have hfy : apply (padGraph ((S.iters n).stage j hj) ((S.iters n).stage j hj) emb.fn) y =
            y := by
          obtain ⟨ay, hay, uy, huy, rfl⟩ := ZFSet.mem_prod.mp hy
          rw [apply_padGraph _ _ emb hay huy, apply_idCompleteEmbed _ hay]
        rwa [hfy] at hzy⟩)
      (fun j hj y hy ↦ ⟨y, hy, fun z hz hzy ↦ by
        have hfz : apply (padGraph ((S.iters n).stage j hj) ((S.iters n).stage j hj) emb.fn) z =
            z := by
          obtain ⟨az, haz, uz, huz, rfl⟩ := ZFSet.mem_prod.mp hz
          rw [apply_padGraph _ _ emb haz huz, apply_idCompleteEmbed _ haz]
        rw [hfz]; exact ⟨z, hz, ((S.iters n).stage j hj).poset.le_refl z hz, hzy⟩⟩)
      ha₁ hu₁
      (fun m t ht hmt ↦ by
        obtain ⟨q, hq, γ, hcomp, hr⟩ := hrank_at m t ht hmt
        refine ⟨q, hq, γ, fun z hz hzq ↦ ?_, hr⟩
        have hfz : apply (padGraph ((S.iters n).stage (seq m) (hseq m))
            ((S.iters n).stage (seq m) (hseq m)) emb.fn) z = z := by
          obtain ⟨az, haz, uz, huz, rfl⟩ := ZFSet.mem_prod.mp hz
          rw [apply_padGraph _ _ emb haz huz, apply_idCompleteEmbed _ haz]
        rw [hfz]; exact hcomp z hz hzq)
      hs_pat hdom_u
  have hfw : apply (padGraph (S.iters n) (S.iters n) emb.fn) w = w := by
    obtain ⟨aw, haw, uw, huw, rfl⟩ := ZFSet.mem_prod.mp (hA_sub hwA)
    rw [apply_padGraph _ _ emb haw huw, apply_idCompleteEmbed _ haw]
  exact ⟨p_fin, hp_fin, hple, w, hwA, hfw ▸ hpw⟩

/-! ### 3. Combined `IndGenAt` + `ExtendsElem` bridge (`IndExtBorelMix`) -/

/-- Bundles `IndExtBorelMix.indGenAt_of_towerRO` and
`IndExtBorelMix.extendsElem_of_elemUnique` into one call for a stage
satisfying `TowerRO`. -/
theorem indGenAt_and_extendsElem_of_towerRO {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {θ : ZFSet.{u}} {gm : GoodCutModel s θ}
    (mp : ModelParams S params gm) (R : TowerRO S)
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmb0N : ∀ j, (S.emb 0 j).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ j, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 j).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) (V₀ : ZFSet.{u}) :
    IndGenAt S gm G₀ hG₀ V₀ ∧
      ∀ {n k : ℕ} (_hEmb_nkN : (S.emb n k).fn ∈ gm.middleSubmodel)
        (_hemb_nk_appN : ∀ p ∈ (S.iters n).poset.P, p ∈ gm.middleSubmodel →
          apply (S.emb n k).fn p ∈ gm.middleSubmodel)
        {x y : ZFSet.{u}}
    (_hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (_hxd : Distinct (zfNat n) x)
    (_hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    (_hy : y ∈ tuples s.middle.carrier c.X (zfNat k))
    {G_x G_xy : Set ZFSet.{u}}
    (_hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (_hGxy : IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy)
    (_hBx : MatchesBase S n gm.middleSubmodel x G_x)
    (_hBxy : MatchesBase S (n + k) gm.middleSubmodel (concatTuple n k x y) G_xy)
    (_hEx : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    (_hExy : ExtendsElem S 0 (n + k) gm.middleSubmodel G₀ G_xy),
    ExtendsElem S n k gm.middleSubmodel G_x G_xy :=
  ⟨indGenAt_of_towerRO mp R hpow_P0 hEmb0N hemb_appN hG₀ V₀, by
    intro n k hEmb_nkN hemb_nk_appN x y hx hxd hxN hy G_x G_xy hGx hGxy hBx hBxy hEx hExy
    exact extendsElem_of_elemUnique mp R hpow_P0 hEmb0N hemb_appN hG₀
      hEmb_nkN hemb_nk_appN hx hxd hxN hy hGx hGxy hBx hBxy hEx hExy⟩

/-! ### 4. Bridges for `hpos_ext_ext`, `hsec_cov`, and `hloc_fam` -/

/-- Direct bridge proving the `hpos_ext_ext` premise of
`IndExtState.limit_cf_omega_done` from `elemSubmodel_W0`, `IndGenAt`,
`ElemExtAt`, `ExtendsElem` (from `indGenAt_and_extendsElem_of_towerRO`), and
`hasCCC_cover_countable_subset`, given a Borel-code condition forcing
`concatTuple m l x_out y ∈ pullbackSpec ... B`. -/
theorem hasPosExt_ext_of_code_elem {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}}
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hstep : ∀ r l B,
      B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
      ∃ (gm : GoodCutModel s θ) (_mp : ModelParams S params gm) (V₀ : ZFSet.{u}),
        V₀ ∈ s.middle.carrier ∧ V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
        V₀ ⊆ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        c.X ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        B ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        IndGenAt S gm G₀ hG₀ V₀ ∧
        ElemExtAt S gm G₀ hG₀ V₀ ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a →
            a ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧ a ∈ c.X) →
          ∀ x_out ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat m),
            Distinct (zfNat m) x_out →
            (∀ j : Fin m, apply x_out (zfNat j.val) ∉
              genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀) →
            ∀ y ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l),
              Distinct (zfNat l) y →
              (∀ q : Fin l, apply y (zfNat q.val) ∉
                genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀) →
              (∀ j : Fin m, ∀ q : Fin l,
                apply x_out (zfNat j.val) ≠ apply y (zfNat q.val)) →
              concatTuple m l x_out y ∈
                pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec →
              ∃ (G_x _G_xy : Set ZFSet.{u}) (q : ZFSet.{u}),
                x_out ∈ tuples s.middle.carrier c.X (zfNat m) ∧
                (∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
                  ∀ p, p ∈ G_x ↔ p ∈ g) ∧
                IsElemGeneric (S.iters m).poset gm.middleSubmodel G_x ∧
                MatchesBase S m gm.middleSubmodel x_out G_x ∧
                ExtendsElem S 0 m gm.middleSubmodel G₀ G_x ∧
                q ∈ (S.iters (m + l)).poset.P ∧ q ∈ gm.middleSubmodel ∧
                (∀ p ∈ G_x, (S.iters (m + l)).poset.Compat (apply (S.emb m l).fn p) q) ∧
                (∀ z ∈ tuples s.middle.carrier c.X (zfNat l),
                  Distinct (zfNat l) z →
                  CaptureVertices.Avoids (zfNat l) z gm.middleSubmodel →
                  CaptureVertices.Avoids (zfNat l) z V₀ →
                  (∀ i ∈ zfNat m, ∀ j ∈ zfNat l, apply x_out i ≠ apply z j) →
                  ∀ (G_xz : Set ZFSet.{u}),
                    (∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
                      ∀ p, p ∈ G_xz ↔ p ∈ g) →
                    IsElemGeneric (S.iters (m + l)).poset gm.middleSubmodel G_xz →
                    MatchesBase S (m + l) gm.middleSubmodel (concatTuple m l x_out z) G_xz →
                    ExtendsElem S 0 (m + l) gm.middleSubmodel G₀ G_xz →
                    q ∈ G_xz →
                    concatTuple m l x_out z ∈
                      pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                        c.X B r l m spec)) :
    ∀ r l B,
      B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
      ∃ θ₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsRegularCardinalIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀ ∧
      ∃ N ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsCountableElemSubmodel (s.middle.extend (S.iters 0).poset hG₀).carrier N
          (heredCardLtIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀) ∧
        c.X ∈ N ∧ B ∈ N ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a → a ∈ N ∧ a ∈ c.X) →
          ∀ x_out ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat m),
            Distinct (zfNat m) x_out →
            (∀ j : Fin m, apply x_out (zfNat j.val) ∉ N) →
            ∀ y ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l),
              Distinct (zfNat l) y →
              (∀ q : Fin l, apply y (zfNat q.val) ∉ N) →
              (∀ j : Fin m, ∀ q : Fin l,
                apply x_out (zfNat j.val) ≠ apply y (zfNat q.val)) →
              concatTuple m l x_out y ∈
                pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec →
              Positive (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l)
                (ZFSet.sep (fun z ↦
                  concatTuple m l x_out z ∈
                    pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                      c.X B r l m spec)
                  (tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l))) := by
  intro r l B hB
  let P₀ := (S.iters 0).poset
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  obtain ⟨gm, mp, V₀, _, _, _, hV₀N₀, hXN₀, hBN₀, _, hExt, hcode⟩ := hstep r l B hB
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hsub := subset_genericExtension P₀ hG₀.one_mem
  have hθRegW₀ : IsRegularCardinalIn W₀ θ :=
    isRegularCardinalIn_of_mem_heredCardLtIn s.middle P₀ hθM hθReg hωθ
      (mp.elem.2.2.1 (mp.iterP_mem 0)) hG₀
  have hEl₀ := elemSubmodel_W0 mp hpow_P0 hG₀
  let N₀ := genericSubmodel P₀ gm.middleSubmodel G₀
  have hN₀m : N₀ ∈ W₀ := hEl₀.1
  have hN_sub_N₀ : gm.middleSubmodel ⊆ N₀ := fun z hz ↦
    (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
      ⟨check P₀.one z, Tools.check_mem_N hθM hθReg hωθ mp.elem.2.2
          (iter_one_mem_elem mp 0) hz,
        isName_check P₀.one_mem_P z, val_check hG₀.one_mem z⟩
  refine ⟨θ, hsub hθM, hθRegW₀, N₀, hN₀m, hEl₀, hXN₀, hBN₀, ?_⟩
  intro m spec hconst x_out hxo hxo_d hxo_nN y hy hyd hynN hdj hpb E₀ hE₀m hE₀X hE₀c
  obtain ⟨G_x, _, q, hxo_M, hGxm, hGxel, hGxmb, hGxext, hqP, hqN, hcomp, hq_sat⟩ :=
    hcode m spec hconst x_out hxo hxo_d hxo_nN y hy hyd hynN hdj hpb
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  obtain ⟨E₁, hE₁M, hE₀E₁, hE₁X, hE₁c⟩ :=
    hasCCC_cover_countable_subset (S.cccs 0) hG₀ hXM hE₀m hE₀X hE₀c
  have hxN : CaptureVertices.Avoids (zfNat m) x_out gm.middleSubmodel := fun i hi hm ↦ by
    obtain ⟨j, rfl⟩ := index_cases hi
    exact hxo_nN j (hN_sub_N₀ hm)
  have hxV : CaptureVertices.Avoids (zfNat m) x_out V₀ := fun i hi hm ↦ by
    obtain ⟨j, rfl⟩ := index_cases hi
    exact hxo_nN j (hV₀N₀ hm)
  obtain ⟨z, hz, hzd, hzE₁, hzN, hzV, hdisj, G_xz,
      hGxzm, hGxzel, hGxzmb, hGxzext, hq_in, _⟩ :=
    hExt m l q hqP hqN x_out hxo_M hxo_d hxN hxV G_x hGxm hGxel hGxmb hGxext hcomp
      E₁ hE₁M hE₁X hE₁c
  have hz_W₀ : z ∈ tuples W₀ c.X (zfNat l) :=
    (mem_tuples (V := W₀) (hsub hXM) (zfNat_mem_omega l)).mpr
      ((mem_tuples hXM (zfNat_mem_omega l)).mp hz)
  exact ⟨z, hz_W₀, hzd, fun i hi hm ↦ hzE₁ i hi (hE₀E₁ hm),
    ZFSet.mem_sep.mpr
      ⟨hz_W₀, hq_sat z hz hzd hzN hzV hdisj G_xz hGxzm hGxzel hGxzmb hGxzext hq_in⟩⟩

/-- Direct wrapper around `PairIter.sections_cf_omega` matching
`IndExtState.limit_cf_omega_done`'s `hsec_cov`. -/
theorem sections_cf_omega_bridge (S : RemapStageData s c P_tag δ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {J : ZFSet.{u}} (hJ : J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hJc : IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J)
    (hcov : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
          Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
          (∀ k ∈ J, Y k ⊆ c.X) ∧
          (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
          ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
            t ∈ A →
            ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X :=
  (S.iters 0).sections_cf_omega (s.ground_sub c.mem_X) hG₀ hJ hJc hcov

/-- Direct wrapper around `PairIter.localizes_in_of_stage_family` matching
`IndExtState.limit_cf_omega_done`'s `hloc_fam`. -/
theorem localizes_cf_omega_bridge (S : RemapStageData s c P_tag δ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hfix : FixedCounts s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier)
    {J A : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u}}
    (hJ : J ∈ s.middle.carrier) (hJc : IsCountableIn s.middle.carrier J)
    (hA : A ∈ s.middle.carrier)
    (hL_def : Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier fun k y ↦ y = L k)
    (hL_mem : ∀ k ∈ J, L k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hL_sub : ∀ k ∈ J, L k ⊆ A)
    (hL_cnt : ∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (L k)) :
    ∃ U ∈ s.middle.carrier, U ⊆ A ∧
      IsCountableIn s.middle.carrier U ∧ ∀ k ∈ J, L k ⊆ U :=
  (S.iters 0).localizes_in_of_stage_family hG₀ hfix hJ hJc hA hL_def hL_mem hL_sub hL_cnt

/-! ### 5. `RecChainInvariant` assembling `IndExtState.limit_cf_omega_done` -/

/-- Clean chain-level invariant bundle carrying the genuine `cf(δ) = ω`
obligations passed into `IndExtState.limit_cf_omega_done` along the recursion
(with `hpow_P0`, `hP_H`, `h1θ`, `hθM`, `hθReg` discharged automatically from
`WideThetaChoice`). -/
structure RecChainInvariant {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} (T : WideThetaChoice s c)
    {δ : ZFSet.{u}} (S : RemapStageData s c P_tag δ) (params : ZFSet.{u}) :
    Type (u + 1) where
  /-- `params ∈ s.middle.carrier`. -/
  hparams : params ∈ s.middle.carrier
  /-- `δ` is nonempty. -/
  h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ
  /-- `δ` is a limit ordinal. -/
  hlim : ∀ j ∈ δ, insert j j ∈ δ
  /-- Cofinal `ω`-sequence into `δ`. -/
  seq : ℕ → ZFSet.{u}
  /-- Every `seq m ∈ δ`. -/
  hseq : ∀ m, seq m ∈ δ
  /-- Cofinality of `seq` in `δ`. -/
  hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m
  /-- Internalization of `seq` inside every `GoodCutModel` containing `params`. -/
  hseq_in_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
    ∃ seq_zf ∈ gm.middleSubmodel,
      ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m
  /-- Coherent prefix `IndExtState`s along `seq`. -/
  stm : ∀ m, IndExtState s c P_tag (seq m) T.θ
  /-- Agreement of `kinds` below every `seq m`. -/
  hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m)
  /-- Agreement of `books` below every `seq m`. -/
  hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m)
  /-- Embedding graphs lie in `gm.middleSubmodel`. -/
  hEmbN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
    ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel
  /-- Embedding evaluations preserve `gm.middleSubmodel`. -/
  hemb_appN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
    ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel
  /-- Prefix `ModelParams` and embedding membership along `seq`. -/
  hmp_prev : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
    ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
      (∀ n, ((stm m).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
      (∀ n, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply ((stm m).stage.emb 0 n).fn p ∈ gm.middleSubmodel)
  /-- `GoodCutModel` provider (supplied by `hgm_of_of_ground_params`). -/
  hgm_of : ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
    extra ⊆ heredCardLtIn s.middle.carrier T.θ → IsCountableIn s.middle.carrier extra →
    ∃ gm : GoodCutModel s T.θ, ModelParams S params gm ∧
      (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
      extra ⊆ gm.middleSubmodel
  /-- `PosExtCfOmega.hasPosExt_of_elem_extension` premise in `W₀`
  (supplied by `hasPosExt_ext_of_code_elem`). -/
  hpos_ext_ext : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
    ∀ r l B,
      B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
      ∃ θ₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsRegularCardinalIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀ ∧
      ∃ N ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsCountableElemSubmodel (s.middle.extend (S.iters 0).poset hG₀).carrier N
          (heredCardLtIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀) ∧
        c.X ∈ N ∧ B ∈ N ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a → a ∈ N ∧ a ∈ c.X) →
          ∀ x_out ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat m),
            Distinct (zfNat m) x_out →
            (∀ j : Fin m, apply x_out (zfNat j.val) ∉ N) →
            ∀ y ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l),
              Distinct (zfNat l) y →
              (∀ q : Fin l, apply y (zfNat q.val) ∉ N) →
              (∀ j : Fin m, ∀ q : Fin l,
                apply x_out (zfNat j.val) ≠ apply y (zfNat q.val)) →
              concatTuple m l x_out y ∈
                pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec →
              Positive (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l)
                (ZFSet.sep (fun z ↦
                  concatTuple m l x_out z ∈
                    pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                      c.X B r l m spec)
                  (tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l)))
  /-- `PairIter.sections_cf_omega` premise in `W₀`. -/
  hsec_cov : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
    ∃ J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
      IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J ∧
      ∀ n ∈ ZFSet.omega.{u},
        ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
          ∃ Y : ZFSet.{u} → ZFSet.{u},
            (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
            Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
            (∀ k ∈ J, Y k ⊆ c.X) ∧
            (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
            ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
              t ∈ A →
              ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
                (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)
  /-- `PairIter.localizes_in_of_stage_family` premise in `W₀`. -/
  hloc_fam : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
    FixedCounts s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
    ∀ (d : ℕ → ℕ) (γ : ZFSet.{u}), Width s.middle.carrier d γ →
      Grows d → (∀ n, 1 ≤ d n) → (widths s.middle.carrier).Wide d →
      ∀ Y ∈ s.middle.carrier, ∀ F ∈ s.middle.carrier,
        F ⊆ ZFSet.prod ZFSet.omega.{u} Y → BoundedIn (Bound s.middle.carrier) F →
        ∀ f ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
          ZFSet.IsFunc ZFSet.omega.{u} Y f → f ⊆ F →
          ∃ J ∈ s.middle.carrier, IsCountableIn s.middle.carrier J ∧
          ∃ L : ZFSet.{u} → ZFSet.{u},
            Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = L k) ∧
            (∀ k ∈ J, L k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
            (∀ k ∈ J, L k ⊆ F) ∧
            (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (L k)) ∧
            (∀ p ∈ f, ∃ k ∈ J, p ∈ L k) ∧
            (∀ U ∈ s.middle.carrier, U ⊆ F → IsCountableIn s.middle.carrier U →
              (∀ k ∈ J, L k ⊆ U) → Slim s.middle.carrier Y d U)
  /-- Shared countable forbidden set `V₀` with stage-wise `IndGenAt`/`ElemExtAt`,
  maximal-antichain meeting `hmeet`, and condition-cut lift `hq_lift`. -/
  hshared : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
    ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
        (∀ m, IndGenAt (stm m).stage gm
          ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
          (isGeneric_congr_poset
            (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
            ((S.iters 0).projFilter_generic _
              ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀) ∧
        (∀ m, ElemExtAt (stm m).stage gm
          ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
          (isGeneric_congr_poset
            (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
            ((S.iters 0).projFilter_generic _
              ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀) ∧
        (∀ (n : ℕ) (x : ZFSet.{u}),
          x ∈ tuples s.middle.carrier c.X (zfNat n) →
          Distinct (zfNat n) x →
          CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel →
          CaptureVertices.Avoids (zfNat n) x V₀ →
          ∀ (G_seq : ℕ → Set ZFSet.{u}),
            (∀ m, IsElemGeneric ((stm m).stage.iters n).poset gm.middleSubmodel (G_seq m)) →
            (∀ m, MatchesBase (stm m).stage n gm.middleSubmodel x (G_seq m)) →
            (∀ m, ExtendsElem (stm m).stage 0 n gm.middleSubmodel
              ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀) (G_seq m)) →
            ∀ A ∈ gm.middleSubmodel, A ⊆ gm.middleSubmodel →
              IsCountableIn s.middle.carrier A →
              (S.iters n).poset.IsMaxAntichain A →
              ∃ w ∈ A, ∀ m,
                apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) w ∈
                  G_seq m) ∧
        (∀ (n k : ℕ) (q : ZFSet.{u}),
          q ∈ (S.iters (n + k)).poset.P → q ∈ gm.middleSubmodel →
          ∀ (x : ZFSet.{u}), x ∈ tuples s.middle.carrier c.X (zfNat n) →
          Distinct (zfNat n) x →
          CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel →
          CaptureVertices.Avoids (zfNat n) x V₀ →
          ∀ (G_x : Set ZFSet.{u}),
            IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x →
            MatchesBase S n gm.middleSubmodel x G_x →
            ExtendsElem S 0 n gm.middleSubmodel G₀ G_x →
            (∀ r ∈ G_x, (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r) q) →
            ∃ m : ℕ, ∀ (y : ZFSet.{u}),
              y ∈ tuples s.middle.carrier c.X (zfNat k) →
              Distinct (zfNat k) y →
              CaptureVertices.Avoids (zfNat k) y gm.middleSubmodel →
              CaptureVertices.Avoids (zfNat k) y V₀ →
              (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) →
              ∀ (G_xy : Set ZFSet.{u}),
                IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy →
                MatchesBase S (n + k) gm.middleSubmodel (concatTuple n k x y) G_xy →
                ExtendsElem S 0 (n + k) gm.middleSubmodel G₀ G_xy →
                apply (PairIter.cutGraph (S.iters (n + k))
                  ((S.iters (n + k)).stage (seq m) (hseq m))) q ∈ G_xy →
                q ∈ G_xy)

/-- Assemble `IndExtState s c P_tag δ T.θ` from `RecChainInvariant` via
`IndExtState.limit_cf_omega_done` (discharging `hpow_P0`, `hP_H`, `h1θ`,
`hθM`, `hθReg` automatically from `WideThetaChoice`). -/
@[nolint defsWithUnderscore]
def RecChainInvariant.to_limit_cf_omega_state {T : WideThetaChoice s c}
    {S : RemapStageData s c P_tag δ} {params : ZFSet.{u}}
    (I : RecChainInvariant T S params) : IndExtState s c P_tag δ T.θ :=
  IndExtState.limit_cf_omega_done S params I.hparams I.h0_mem_δ I.hlim
    I.seq I.hseq I.hcof I.hseq_in_N I.stm I.hkinds I.hres
    (T.pow_P0_H S) (T.iterP_mem_H S) T.aleph1_lt T.mem_middle T.reg_middle
    I.hEmbN I.hemb_appN I.hmp_prev I.hgm_of I.hpos_ext_ext I.hsec_cov I.hloc_fam I.hshared

end TopologyByExample.Forcing.CaptureWideModels
