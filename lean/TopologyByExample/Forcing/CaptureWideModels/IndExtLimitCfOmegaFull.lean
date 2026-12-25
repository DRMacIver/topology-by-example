/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitCfOmegaLaws

/-!
# Assembly of `IndExtState.limit_cf_omega_full`

Combines `IndExtLimitCfOmega.lean`, `IndExtLimitCfOmegaInd.lean`, and
`IndExtLimitCfOmegaLaws.lean` to assemble `IndExtState.limit_cf_omega_full` at
a countable-cofinality (`cf(δ) = ω`) limit cut `δ`:

1. `roPoset_one_mem_quotientCarrier`: unconditional proof that the top element
   `(roPoset Pₖ).one` belongs to
   `quotientCarrier (roPoset P₀) (roPoset Pₖ) (roProjGraph emb) G₀`.
2. `code_nonpos_false_arity_zero` and `code_pos_mem_quotient_arity_zero`:
   unconditional proofs of `TowerRO.code_nonpos_false` and
   `TowerRO.code_pos_mem_quotient` at arity `k = 0` for all `n : ℕ`.
3. `hasIndExt_limit_cf_omega`: combines `indGenAt_limit_cf_omega` and
   `elemExtAt_limit_cf_omega` into `HasIndExt S params θ`.
4. `IndExtState.limit_cf_omega_full`: assembles `IndExtState s c P_tag δ θ`
   via `IndExtState.limit_cf_omega`, eliminating `read_tab`, `read_cond`,
   `quotient`, and the `k = 0` tuple-code laws unconditionally, and reducing
   `hind_ext` to the stage-wise `IndGenAt`/`ElemExtAt` witnesses plus the two
   explicit `cf(δ) = ω` bridge hypotheses (`hmeet`, `hq_lift`). The remaining
   `k > 0` tuple-code laws, `hasPosExt`, `sections`, and `localizes` are
   discharged from their exact stated hypotheses (with the `n = 0, k > 0` code
   laws already proved from `CodeDecRel` in `IndExtLimitCfOmegaLaws.lean`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet PartitionForcing

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Unconditional arity-`0` tuple-code laws and top quotient element -/

/-- The top condition `(roPoset Pₖ).one` always belongs to
`quotientCarrier (roPoset P₀) (roPoset Pₖ) (roProjGraph emb) G₀`. -/
theorem roPoset_one_mem_quotientCarrier {M : CTM.{u}}
    {P₀ Pₖ : ForcingPoset M.carrier} (emb : CompleteEmbedding P₀ Pₖ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset P₀) G₀) :
    (roPoset Pₖ).one ∈ quotientCarrier (roPoset P₀) (roPoset Pₖ) (roProjGraph emb) G₀ := by
  have hπ := hasProjection_roProj emb
  refine (mem_quotientCarrier (hπ := hπ) hG₀).mpr ⟨(roPoset Pₖ).one_mem_P, ?_⟩
  have hEq : apply (roProjGraph emb) (roPoset Pₖ).one = (roPoset P₀).one := by
    rw [roProjGraph_apply emb (roPoset Pₖ).one_mem_P]
    ext p; rw [mem_roProjFn]
    constructor
    · exact And.left
    · intro hp
      refine ⟨hp, fun p' hp' _ ↦ ?_⟩
      have heP : apply emb.fn p' ∈ Pₖ.P := emb.apply_mem_P hp'
      exact ⟨apply emb.fn p', heP, apply emb.fn p', heP,
        Pₖ.le_refl _ heP, Pₖ.le_refl _ heP⟩
  rw [hEq]; exact hG₀.one_mem

/-- Helper: `dropFirst n 0 z = ∅` for any `0`-indexed tail projection. -/
private theorem dropFirst_zero_eq_empty (n : ℕ) (z : ZFSet.{u}) :
    dropFirst n 0 z = ∅ := by
  ext w; constructor
  · intro hw
    obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hw
    exact Fin.elim0 i
  · intro hw; exact (ZFSet.notMem_empty w hw).elim

/-- Helper: `W₀ ⊆ W₁` whenever `G₁` is generic on `roPoset P₁` projecting to `G₀`. -/
private theorem carrier_sub_of_roProj {M : CTM.{u}}
    {P₀ P₁ : ForcingPoset M.carrier} (emb : CompleteEmbedding P₀ P₁)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset P₀) G₀)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset P₁) G₁)
    (hproj : projImage (roPoset P₀) (roProjGraph emb) G₁ = G₀) :
    (M.extend (roPoset P₀) hG₀).carrier ⊆ (M.extend (roPoset P₁) hG₁).carrier := by
  have hπ := hasProjection_roProj emb
  obtain ⟨hK, hCE⟩ := quotient_generic_of_proj hπ hG₁
  have hsub := subset_genericExtension
    (quotientPoset (roPoset P₀) (roPoset P₁) (roProjGraph emb) hπ (projImage_generic hπ hG₁))
    hK.one_mem
  have hEq : (M.extend (roPoset P₀) hG₀).carrier =
      (M.extend (roPoset P₀) (projImage_generic hπ hG₁)).carrier := by
    have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
        ∀ (h1g : IsGeneric (roPoset P₀) H') (h2g : IsGeneric (roPoset P₀) G₀),
        (M.extend (roPoset P₀) h2g).carrier = (M.extend (roPoset P₀) h1g).carrier := by
      rintro _ rfl _ _; rfl
    exact aux hproj (projImage_generic hπ hG₁) hG₀
  exact fun x hx ↦ hCE ▸ hsub (hEq ▸ hx)

/-- Unconditional `TowerRO.code_nonpos_false` at arity `k = 0` for all `n : ℕ`. -/
theorem code_nonpos_false_arity_zero (S : RemapStageData s c P_tag δ)
    (n : ℕ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀)
    {C B : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat 0) C B)
    (hnp : ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat 0) B)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (n + 0)).poset) G₁)
    (hproj : projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n 0)) G₁ = G₀) :
    ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + 0)).poset) hG₁).carrier 0 C
      (dropFirst n 0 (val G₁ (iterZName S (n + 0)))) := by
  let W₀ := (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
  let W₁ := (s.middle.extend (roPoset (S.iters (n + 0)).poset) hG₁).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hX₀ : c.X ∈ W₀ := hMW₀ (s.ground_sub c.mem_X)
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ := fun z hz ↦ by
    obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
    exact mem_cantorRealsIn.mpr ⟨hMW₀ hzm, hzf⟩
  have h0_nB : (∅ : ZFSet.{u}) ∉ B := fun h0B ↦ hnp fun E₀ _ _ _ ↦
    ⟨∅, (mem_tuples hX₀ (zfNat_mem_omega 0)).mpr
        ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, h0B⟩
  obtain ⟨Bc, _, hEc, hBinter⟩ := hasEval_lift_to_cantor hX₀ hXsub₀ hCm hEv
  have hsub := carrier_sub_of_roProj (S.emb n 0) hG₀ hG₁ hproj
  have h0_tW₀ : (∅ : ZFSet.{u}) ∈ tuples W₀ (cantorRealsIn W₀) (zfNat 0) :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
      ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have h0_tW₁ : (∅ : ZFSet.{u}) ∈ tuples W₁ (cantorRealsIn W₁) (zfNat 0) :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
      ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  rw [dropFirst_zero_eq_empty]
  intro hev
  obtain ⟨Bc₁, _, hEc₁⟩ := hasEval_cantor_lift hsub hCm hEc
  have hev₀ : evalCodeOn W₀ 0 C ∅ :=
    (evalCodeOn_abs hsub h0_tW₀ ⟨Bc, hasEval_mem_val hEc, hEc⟩
      ⟨Bc₁, hasEval_mem_val hEc₁, hEc₁⟩).mpr hev
  have h0_Bc : (∅ : ZFSet.{u}) ∈ Bc := by
    obtain ⟨B', _, hEv', h0B'⟩ := hev₀
    exact (HasEval.unique hEc hEv') ▸ h0B'
  have h0_tX : (∅ : ZFSet.{u}) ∈ tuples W₀ c.X (zfNat 0) :=
    (mem_tuples hX₀ (zfNat_mem_omega 0)).mpr
      ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  exact h0_nB (hBinter ▸ ZFSet.mem_inter.mpr ⟨h0_Bc, h0_tX⟩)

/-- Unconditional `TowerRO.code_pos_mem_quotient` at arity `k = 0` for all `n : ℕ`. -/
theorem code_pos_mem_quotient_arity_zero (S : RemapStageData s c P_tag δ)
    (n : ℕ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀)
    {C B : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat 0) C B)
    (hpos : Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat 0) B) :
    ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + 0)).poset)
        (roProjGraph (S.emb n 0)) G₀,
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + 0)).poset) G₁),
        r ∈ G₁ →
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n 0)) G₁ = G₀ →
        evalCodeOn (s.middle.extend (roPoset (S.iters (n + 0)).poset) hG₁).carrier 0 C
          (dropFirst n 0 (val G₁ (iterZName S (n + 0)))) := by
  let W₀ := (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hX₀ : c.X ∈ W₀ := hMW₀ (s.ground_sub c.mem_X)
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀ := fun z hz ↦ by
    obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
    exact mem_cantorRealsIn.mpr ⟨hMW₀ hzm, hzf⟩
  have h0_cnt : IsCountableIn W₀ ∅ := by
    have h0m : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
    exact ⟨∅, h0m, ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨y, hy, _, _, hyB⟩ := hpos ∅ (empty_mem W₀) (ZFSet.empty_subset _) h0_cnt
  have hy_eq : y = ∅ := by
    have hyf := (mem_tuples hX₀ (zfNat_mem_omega 0)).mp hy
    ext z; constructor
    · intro hz
      obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (hyf.1 hz)
      exact (ZFSet.notMem_empty i hi).elim
    · intro hz; exact (ZFSet.notMem_empty z hz).elim
  subst hy_eq
  obtain ⟨Bc, _, hEc, hBinter⟩ := hasEval_lift_to_cantor hX₀ hXsub₀ hCm hEv
  have h0_Bc : (∅ : ZFSet.{u}) ∈ Bc := (ZFSet.mem_inter.mp (hBinter ▸ hyB)).1
  have h0_tW₀ : (∅ : ZFSet.{u}) ∈ tuples W₀ (cantorRealsIn W₀) (zfNat 0) :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
      ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  refine ⟨(roPoset (S.iters (n + 0)).poset).one,
    roPoset_one_mem_quotientCarrier (S.emb n 0) hG₀, fun G₁ hG₁ _ hproj ↦ ?_⟩
  have hsub := carrier_sub_of_roProj (S.emb n 0) hG₀ hG₁ hproj
  obtain ⟨Bc₁, _, hEc₁⟩ := hasEval_cantor_lift hsub hCm hEc
  rw [dropFirst_zero_eq_empty]
  exact (evalCodeOn_abs hsub h0_tW₀ ⟨Bc, hasEval_mem_val hEc, hEc⟩
    ⟨Bc₁, hasEval_mem_val hEc₁, hEc₁⟩).mp ⟨Bc, hasEval_mem_val hEc, hEc, h0_Bc⟩

/-! ### 2. `hasIndExt_limit_cf_omega` and `IndExtState.limit_cf_omega_full` -/

set_option linter.longDeclaration false in
/-- Assemble `HasIndExt S params θ` at a `cf(δ) = ω` limit cut `δ` from
`indGenAt_limit_cf_omega` and `elemExtAt_limit_cf_omega`. -/
theorem hasIndExt_limit_cf_omega (S : RemapStageData s c P_tag δ)
    (params : ZFSet.{u})
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (hseq_in_N : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∃ seq_zf ∈ gm.middleSubmodel,
        ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    (hmp_prev : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
        (∀ n, ((stm m).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
        (∀ n, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
          apply ((stm m).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    (hR_δ : TowerRO S)
    (hshared : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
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
                  q ∈ G_xy)) :
    HasIndExt S params θ := by
  intro gm mp G₀ hG₀
  obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hV₀_ind, hV₀_ext, hmeet, hq_lift⟩ := hshared gm mp G₀ hG₀
  have hseq_N : ∀ m, seq m ∈ gm.middleSubmodel := fun m ↦ by
    obtain ⟨seq_zf, hsfN, hsf_f, hsapp⟩ := hseq_in_N gm mp
    have h0N := empty_mem_N' mp
    have hθM := s.ground_sub gm.theta_mem
    have hθReg := mp.theta_reg_M
    have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
    have hEl := mp.elem.2.2
    have hωsub := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
    have hH := heredCardLtIn_isTransitive hθM hθReg.1
    have hfm := Tools.HThetaFormula.mem
      (Tools.HThetaTerm.pair hθM hθReg hωθ (Tools.HThetaTerm.var 1) (Tools.HThetaTerm.var 0))
      (Tools.HThetaTerm.var 2)
    obtain ⟨y, hyN, hpy⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [zfNat m, seq_zf])
      (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
          · exact hωsub (zfNat_mem_omega m)
          · exact (List.mem_singleton.mp hz) ▸ hsfN)
      ⟨∅, h0N⟩
      ⟨seq m, hH _ (hEl.1 (delta_mem_N' mp)) (hseq m),
        hsapp m ▸ pair_apply_mem (isFunction_of_isFunc hsf_f)
          ((dom_eq_of_isFunc hsf_f).symm ▸ zfNat_mem_omega m)⟩
    have heq : y = seq m :=
      (apply_eq_of_mem (isFunction_of_isFunc hsf_f) hpy).symm.trans (hsapp m)
    exact heq ▸ hyN
  have hind_δ := indGenAt_limit_cf_omega S mp h0_mem_δ hlim seq hseq hcof
    (hseq_in_N gm mp) stm hkinds hres hpow_P0 (hemb_appN gm mp) (hmp_prev gm mp)
    hG₀ hV₀_ind hmeet
  exact ⟨V₀, hV₀m, hV₀X, hV₀c, hind_δ,
    elemExtAt_limit_cf_omega S mp h0_mem_δ hlim seq hseq hcof stm hkinds hres
      hpow_P0 (hEmbN gm mp) (hemb_appN gm mp) (hmp_prev gm mp) hG₀ hind_δ hseq_N
      hV₀_ind hV₀_ext hR_δ hq_lift⟩

set_option linter.longDeclaration false in
/-- Full countable-cofinality (`cf(δ) = ω`) limit step on `IndExtState`.

Discharges `TowerRO.read_tab`, `TowerRO.read_cond`, `TowerRO.quotient`, and
the arity-`0` (`k = 0`) cases of `code_nonpos_false` and `code_pos_mem_quotient`
unconditionally from coherent stage `IndExtState`s along `seq : ℕ → δ`. The
positive-arity (`k > 0`) tuple-code laws (proved for `n = 0` from `CodeDecRel`
in `IndExtLimitCfOmegaLaws.lean`), `hasPosExt`, `sections`, `localizes`, and
the `cf(δ) = ω` bridge hypotheses (`hmeet`, `hq_lift`) are taken explicitly. -/
@[nolint defsWithUnderscore]
def IndExtState.limit_cf_omega_full (S : RemapStageData s c P_tag δ)
    (params : ZFSet.{u}) (hparams : params ∈ s.middle.carrier)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (hseq_in_N : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∃ seq_zf ∈ gm.middleSubmodel,
        ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    (hmp_prev : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
      ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
        (∀ n, ((stm m).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
        (∀ n, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
          apply ((stm m).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    (hnonpos_pos : ∀ (n k : ℕ), 0 < k → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))))
    (hpos_q_pos : ∀ (n k : ℕ), 0 < k → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
          (roProjGraph (S.emb n k)) G₀,
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
          r ∈ G₁ →
          projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
          evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
            (dropFirst n k (val G₁ (iterZName S (n + k)))))
    (hpos_ext : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      HasPosExt (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (hsec : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (hloc : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hshared : ∀ gm : GoodCutModel s θ, ModelParams S params gm →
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
                  q ∈ G_xy)) :
    IndExtState s c P_tag δ θ :=
  let hnonpos : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))) := fun n k G₀ hG₀ C B hCm hEv hnp G₁ hG₁
      hproj ↦ by
    cases k with
    | zero => exact code_nonpos_false_arity_zero S n hG₀ hCm hEv hnp hG₁ hproj
    | succ k' =>
      exact hnonpos_pos n (k' + 1) (Nat.succ_pos k') G₀ hG₀ C B hCm hEv hnp G₁ hG₁ hproj
  let hpos_q : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
          (roProjGraph (S.emb n k)) G₀,
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
          r ∈ G₁ →
          projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
          evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
            (dropFirst n k (val G₁ (iterZName S (n + k)))) := fun n k G₀ hG₀ C B hCm hEv hpos ↦ by
    cases k with
    | zero => exact code_pos_mem_quotient_arity_zero S n hG₀ hCm hEv hpos
    | succ k' => exact hpos_q_pos n (k' + 1) (Nat.succ_pos k') G₀ hG₀ C B hCm hEv hpos
  let hR_δ : TowerRO S :=
    towerRO_limit_cf_omega S hlim seq hseq hcof
      (fun m ↦ (stm m).stage) (fun m ↦ (stm m).towerRO) hkinds hres hnonpos hpos_q
  IndExtState.limit_cf_omega S params hparams hlim seq hseq hcof stm hkinds hres
    hnonpos hpos_q hpos_ext hsec hloc
    (hasIndExt_limit_cf_omega S params h0_mem_δ hlim seq hseq hcof hseq_in_N
      stm hkinds hres hpow_P0 hEmbN hemb_appN hmp_prev hR_δ hshared)

end TopologyByExample.Forcing.CaptureWideModels
