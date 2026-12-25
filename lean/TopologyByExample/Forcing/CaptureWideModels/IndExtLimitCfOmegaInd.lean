/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitUncountableExt
public import TopologyByExample.Forcing.CaptureWideModels.LimitCutProofs

/-!
# `IndGenAt`, `ElemExtAt`, and `HasIndExt` at `cf(δ) = ω` limit cuts

Establishes the countable-cofinality (`cf(δ) = ω`) counterparts of
`IndExtLimitUncountableInd.lean` and `IndExtLimitUncountableExt.lean` for
`S : RemapStageData s c P_tag δ` along a cofinal sequence `seq : ℕ → ZFSet`:

1. `pair_compat_of_seq_cuts`: two conditions in `I.poset.P` are compatible
   whenever their restrictions to `seq m` are compatible at every `m : ℕ`
   (direct consequence of `exists_cut_above_clashes` and
   `compat_of_prefix_compat`).
2. `pair_mem_generic_iff_seq_cuts`: a condition `p ∈ I.poset.P` belongs to a
   generic filter `G` iff every restriction `cut p (seq m)` belongs to
   `I.projFilter (I.stage (seq m)) G`.
3. `indGenAt_limit_cf_omega`: constructs
   `G_x := { p ∈ (S.iters n).poset.P ∩ N | ∀ m, cut p (seq m) ∈ G_{x, m} }`
   inside `s.middle[G₀]` by Separation via `elemUnique_of_towerRO` at each
   `seq m`, verifying `MatchesBase`, `ExtendsElem`, `upward`, `one_mem`,
   pairwise compatibility, and (given the rank-descent antichain-meeting
   condition `hmeet`) `IsElemGeneric`.
4. `elemExtAt_limit_cf_omega`: lifts `ElemExtAt` at `cf(δ) = ω` via
   `indGenAt_limit_cf_omega`, `elemUnique_of_towerRO`, and
   `elemGeneric_pullback_completeEmbed`.
5. `hasIndExt_limit_cf_omega`: packages both into `HasIndExt S params θ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta
open Tools (exists_elem_max_antichain_countable isElemGeneric_of_meets_countable_max_antichain
  HThetaFormula HThetaTerm elem_witness_of_HTheta)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Cut characterization of compatibility and generic membership -/

/-- Two conditions in `I.poset.P` are compatible at a `cf(δ) = ω` limit cut
whenever their restrictions to `seq m` are compatible at every `m : ℕ`. -/
theorem pair_compat_of_seq_cuts {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    {p q : ZFSet.{u}} (hp : p ∈ I.poset.P) (hq : q ∈ I.poset.P)
    (hcomp : ∀ m, (I.stage (seq m) (hseq m)).poset.Compat
      (apply (PairIter.cutGraph I (I.stage (seq m) (hseq m))) p)
      (apply (PairIter.cutGraph I (I.stage (seq m) (hseq m))) q)) :
    I.poset.Compat p q := by
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
  have huv := mem_pool.mp hu
  have hvv := mem_pool.mp hv
  obtain ⟨j, hj, hagree⟩ := I.exists_cut_above_clashes h0 hlim huv hvv
  obtain ⟨m, hjm⟩ := hcof j hj
  have hsub_jm : j ⊆ seq m := (I.ord.mem (hseq m)).isTransitive j hjm
  have hsub_m : seq m ⊆ δ := I.ord.isTransitive (seq m) (hseq m)
  have hagree_m : ∀ k x y, k ∉ seq m →
      ZFSet.pair k x ∈ guide u C.indices → ZFSet.pair k y ∈ guide v C.indices → x = y :=
    fun k x y hnk ↦ hagree k x y (fun hkj ↦ hnk (hsub_jm hkj))
  have hc := hcomp m
  rw [PairIter.apply_cutGraph I (I.stage (seq m) (hseq m)) hsub_m ha hu,
      PairIter.apply_cutGraph I (I.stage (seq m) (hseq m)) hsub_m hb hv] at hc
  exact I.compat_of_prefix_compat (hseq m) ha hb huv hvv hagree_m hc

/-- A condition `p ∈ I.poset.P` belongs to a generic filter `G` at a `cf(δ) = ω`
limit cut iff its restriction to `seq m` belongs to the projected filter at
`seq m` for every `m : ℕ`. -/
theorem pair_mem_generic_iff_seq_cuts {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    {p : ZFSet.{u}} (hp : p ∈ I.poset.P) :
    p ∈ G ↔ ∀ m, apply (PairIter.cutGraph I (I.stage (seq m) (hseq m))) p ∈
      I.projFilter (I.stage (seq m) (hseq m)) G := by
  constructor
  · intro hpG m
    have hsub_m := I.ord.isTransitive (seq m) (hseq m)
    have hπ := I.hasProjection_cut (I.stage (seq m) (hseq m)) hsub_m
    have hcp : apply (PairIter.cutGraph I (I.stage (seq m) (hseq m))) p ∈
        (I.stage (seq m) (hseq m)).poset.P := apply_mem_codomain hπ.func hp
    exact ⟨hcp, p, hpG, (I.stage (seq m) (hseq m)).poset.le_refl _ hcp⟩
  · intro hall
    let D := ZFSet.sep (fun r ↦ I.poset.Le r p ∨ ¬ I.poset.Compat r p) I.poset.P
    have hDm : D ∈ M.carrier := by
      have _ : p ∈ M.carrier := TransitiveModel.trans I.poset.P_mem hp
      exact sep_mem_of_definable
        (by zfdef [CapturePatterns.le_def I.poset, compat_def I.poset]) I.poset.P_mem
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDm fun w hw ↦ by
      by_cases hc : I.poset.Compat w p
      · obtain ⟨z, hz, hzw, hzp⟩ := hc
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl hzp⟩, hzw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr hc⟩, I.poset.le_refl w hw⟩
    rcases (ZFSet.mem_sep.mp hrD).2 with hrp | hnc
    · exact hG.upward hrG hp hrp
    · exfalso
      refine hnc (pair_compat_of_seq_cuts I h0 hlim seq hseq hcof (hG.subset hrG) hp fun m ↦ ?_)
      have hsub_m := I.ord.isTransitive (seq m) (hseq m)
      have hGm := I.projFilter_generic (I.stage (seq m) (hseq m)) hsub_m hG
      have hπ := I.hasProjection_cut (I.stage (seq m) (hseq m)) hsub_m
      have hrm : apply (PairIter.cutGraph I (I.stage (seq m) (hseq m))) r ∈
          I.projFilter (I.stage (seq m) (hseq m)) G :=
        ⟨apply_mem_codomain hπ.func (hG.subset hrG), r, hrG,
          (I.stage (seq m) (hseq m)).poset.le_refl _ (apply_mem_codomain hπ.func (hG.subset hrG))⟩
      obtain ⟨z, hzG, hzr, hzp⟩ := hGm.directed hrm (hall m)
      exact ⟨z, hGm.subset hzG, hzr, hzp⟩

/-- Helper: `apply (cutGraph I (I.stage j hj))` is a subset of `I.poset.P`
and fixes conditions already in `(I.stage j hj).poset.P`. -/
private theorem cut_self_of_mem_stage {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j p : ZFSet.{u}} (hj : j ∈ δ)
    (hp : p ∈ (I.stage j hj).poset.P) :
    apply (PairIter.cutGraph I (I.stage j hj)) p = p := by
  have hsub := I.ord.isTransitive j hj
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  rw [PairIter.apply_cutGraph I (I.stage j hj) hsub ha
      (mem_pool.mpr ((mem_pool.mp hu).mono hsub))]
  congr 1; ext z; simp only [mem_restrict]
  exact ⟨And.left, fun hz ↦ by
    obtain ⟨l, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hu).sub hz)
    exact ⟨hz, l, (mem_pool.mp hu).bound (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩⟩

private theorem lift_stage_mem_P {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j p : ZFSet.{u}} (hj : j ∈ δ)
    (hp : p ∈ (I.stage j hj).poset.P) : p ∈ I.poset.P := by
  have hsub := I.ord.isTransitive j hj
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩

private theorem stage_le_0n_cf {S : RemapStageData s c P_tag δ} {n : ℕ} {x y : ZFSet.{u}} :
    (S.iters (0 + n)).poset.Le x y ↔ (S.iters n).poset.Le x y := by
  have aux : ∀ r (_ : r = 0 + n),
      (S.iters (0 + n)).poset.Le x y ↔ (S.iters r).poset.Le x y := by
    rintro _ rfl; exact Iff.rfl
  exact aux n (Nat.zero_add n).symm

private theorem stage_emb0_mem_P_cf {S : RemapStageData s c P_tag δ}
    {n : ℕ} {p : ZFSet.{u}} (hp : p ∈ (S.iters 0).poset.P) :
    apply (S.emb 0 n).fn p ∈ (S.iters n).poset.P := by
  have aux : ∀ r (_ : r = 0 + n), apply (S.emb 0 n).fn p ∈ (S.iters r).poset.P := by
    rintro _ rfl; exact (S.emb 0 n).apply_mem_P hp
  exact aux n (Nat.zero_add n).symm

/-- `cutGraph` commutes with `S.emb 0 n` when restricted to a stage cut `j ∈ δ`. -/
private theorem cut_apply_emb_eq {S : RemapStageData s c P_tag δ}
    {j : ZFSet.{u}} (hj : j ∈ δ) (Sj : RemapStageData s c P_tag j)
    (hk : restrict S.kinds j = restrict Sj.kinds j)
    (hr : ∀ m, restrict (S.books m) j = restrict (Sj.books m) j)
    (n : ℕ) {p : ZFSet.{u}} (hp : p ∈ (S.iters 0).poset.P) :
    apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage j hj)) (apply (S.emb 0 n).fn p) =
      apply (Sj.emb 0 n).fn
        (apply (PairIter.cutGraph (S.iters 0) ((S.iters 0).stage j hj)) p) := by
  have hsub := (S.iters 0).ord.isTransitive j hj
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  have huj : restrict u j ∈ s.base.pool j :=
    mem_pool.mpr ((mem_pool.mp hu).cut (TransitiveModel.trans (S.iters 0).mem hj))
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) (Sj.iters 0) hj (hr 0)
  have hpj_S : ZFSet.pair a (restrict u j) ∈ ((S.iters 0).stage j hj).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, huj⟩
  rw [PairIter.apply_cutGraph (S.iters 0) ((S.iters 0).stage j hj) hsub ha hu,
      ← apply_emb_stage_eq (S := S) (Sj := Sj) hj hk hr 0 n (hpeq_0 ▸ hpj_S)]
  cases n with
  | zero =>
    rw [S.apply_emb_zero 0 hp, S.apply_emb_zero 0 (lift_stage_mem_P (S.iters 0) hj hpj_S),
      PairIter.apply_cutGraph (S.iters 0) ((S.iters 0).stage j hj) hsub ha hu]
  | succ k =>
    have hrem_eq := restrict_remapCondAt P_tag S.kinds (0 + 1) (j := j) (mem_pool.mp hu).fn
    have h1 := apply_remapGraph P_tag S.kinds_mem (0 + 1) (S.iters 0) (S.iters (0 + (k + 1)))
      (padRightEmbedLift s c 0 (k + 1)) ha hu
    have h2 := apply_remapGraph P_tag S.kinds_mem (0 + 1) (S.iters 0) (S.iters (0 + (k + 1)))
      (padRightEmbedLift s c 0 (k + 1)) ha
      (mem_pool.mpr ((mem_pool.mp huj).mono hsub))
    rw [S.apply_emb_succ 0 k hp, S.apply_emb_succ 0 k (lift_stage_mem_P (S.iters 0) hj hpj_S)]
    have haux : ∀ m (hm : m = 0 + (k + 1)),
        apply (PairIter.cutGraph (S.iters m) ((S.iters m).stage j hj))
          (apply (remapGraph P_tag S.kinds (0 + 1) (S.iters 0) (S.iters (0 + (k + 1)))
            (padRightEmbedLift s c 0 (k + 1)).fn) (ZFSet.pair a u)) =
        apply (remapGraph P_tag S.kinds (0 + 1) (S.iters 0) (S.iters (0 + (k + 1)))
          (padRightEmbedLift s c 0 (k + 1)).fn) (ZFSet.pair a (restrict u j)) := by
      rintro _ rfl
      rw [h1, h2, PairIter.apply_cutGraph (S.iters (0 + (k + 1)))
          ((S.iters (0 + (k + 1))).stage j hj) hsub
          (apply_mem_codomain (padRightEmbedLift s c 0 (k + 1)).isFunc ha)
          (mem_pool.mpr (valid_remapCondAt P_tag S.kinds_mem (0 + 1) (mem_pool.mp hu)
            (S.iters 0).mem)),
        hrem_eq]
    exact haux (k + 1) (Nat.zero_add (k + 1)).symm

/-! ### 2. `indGenAt_limit_cf_omega` -/

set_option linter.longDeclaration false in
/-- `IndGenAt` at a `cf(δ) = ω` limit cut `δ`, defining
`G_x := { p ∈ (S.iters n).poset.P ∩ N | ∀ m, cut p (seq m) ∈ G_{x, m} }`
inside `s.middle[G₀]` via `elemUnique_of_towerRO` at each `seq m` and
bounded Separation. -/
theorem indGenAt_limit_cf_omega (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (hseq_in_N : ∃ seq_zf ∈ gm.middleSubmodel,
      ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hemb_appN : ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    (hmp_prev : ∀ m,
      ModelParams (stm m).stage (stm m).params gm ∧
      (∀ n, ((stm m).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
      (∀ n, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply ((stm m).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {V₀ : ZFSet.{u}}
    (hV₀_ind : ∀ m, IndGenAt (stm m).stage gm
      ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
      (isGeneric_congr_poset
        (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
        ((S.iters 0).projFilter_generic _
          ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀)
    (hmeet : ∀ (n : ℕ) (x : ZFSet.{u}),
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
              G_seq m) :
    IndGenAt S gm G₀ hG₀ V₀ := by
  let N := gm.middleSubmodel
  let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hδN : δ ∈ N := delta_mem_N' mp
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  obtain ⟨seq_zf, hseq_zf_N, hseq_zf_f, hseq_zf_app⟩ := hseq_in_N
  have hseq_N : ∀ m, seq m ∈ N := fun m ↦ by
    rw [← hseq_zf_app m]
    have hωsub := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
    have hmN := hωsub (zfNat_mem_omega m)
    have hfm := HThetaFormula.mem
      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)) (HThetaTerm.var 2)
    have hH := heredCardLtIn_isTransitive hθM hθReg.1
    obtain ⟨y, hyN, hpy⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [zfNat m, seq_zf])
      (by intro w hw; rcases List.mem_cons.mp hw with rfl | hw
          · exact hmN
          · exact (List.mem_singleton.mp hw) ▸ hseq_zf_N)
      ⟨δ, hδN⟩
      ⟨apply seq_zf (zfNat m),
        hH _ (hEl.1 hδN) (apply_mem_codomain hseq_zf_f (zfNat_mem_omega m)),
        pair_apply_mem (isFunction_of_isFunc hseq_zf_f)
          ((dom_eq_of_isFunc hseq_zf_f).symm ▸ zfNat_mem_omega m)⟩
    exact (apply_eq_of_mem (isFunction_of_isFunc hseq_zf_f) hpy) ▸ hyN
  have hNW₀ : N ∈ W₀ := hMW₀ mp.elem.1
  have hG₀_m : genericSet (S.iters 0).poset G₀ ∈ W₀ := genericSet_mem_extend hG₀
  intro n x hx hxd hxN hxV
  have hpow_m : ∀ m, powersetIn s.middle.carrier ((stm m).stage.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ := fun m ↦ by
    have hpeq := pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0)
      (hseq m) (hres m 0)
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (powersetIn_mem ((stm m).stage.iters 0).poset.P_mem) hpow_P0 fun z hz ↦ ?_
    obtain ⟨hzm, hzs⟩ := (mem_powersetIn ((stm m).stage.iters 0).poset.P_mem).mp hz
    exact (mem_powersetIn (S.iters 0).poset.P_mem).mpr
      ⟨hzm, fun p hp ↦ lift_stage_mem_P (S.iters 0) (hseq m) (hpeq.symm ▸ hzs hp)⟩
  have hG_ex : ∀ m, ∃ g ∈ W₀,
      ∃ G_m : Set ZFSet.{u},
        (∀ p, p ∈ G_m ↔ p ∈ g) ∧
        IsElemGeneric ((stm m).stage.iters n).poset N G_m ∧
        MatchesBase (stm m).stage n N x G_m ∧
        ExtendsElem (stm m).stage 0 n N
          ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀) G_m := fun m ↦ by
    obtain ⟨G_m, ⟨g, hgm, hge⟩, hel, hmb, hext⟩ := hV₀_ind m n x hx hxd hxN hxV
    have hpeq := pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0)
      (hseq m) (hres m 0)
    have hsub_stg := pair_stage_carrier_sub (S.iters 0) hG₀ (hseq m)
    have hsub_m : (s.middle.extend ((stm m).stage.iters 0).poset
        (isGeneric_congr_poset hpeq
          ((S.iters 0).projFilter_generic _
            ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀))).carrier ⊆ W₀ := by
      have aux : ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
          ∀ (h1 : IsGeneric P₁ ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀))
            (h2 : IsGeneric P₂ ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)),
            (s.middle.extend P₂ h2).carrier = (s.middle.extend P₁ h1).carrier := by
        rintro _ _ rfl _ _; rfl
      exact fun z hz ↦ hsub_stg (aux hpeq _ _ ▸ hz)
    exact ⟨g, hsub_m hgm, G_m, hge, hel, hmb,
      fun p hpP hpN ↦ (hext p hpP hpN).trans
        (exists_congr fun q ↦ and_congr_right fun _ ↦ (stage_le_0n_cf (S := (stm m).stage)).symm)⟩
  let G_seq (m : ℕ) : Set ZFSet.{u} := (hG_ex m).choose_spec.2.choose
  have hG_seq_spec : ∀ m,
      (∃ g ∈ W₀, ∀ p, p ∈ G_seq m ↔ p ∈ g) ∧
      IsElemGeneric ((stm m).stage.iters n).poset N (G_seq m) ∧
      MatchesBase (stm m).stage n N x (G_seq m) ∧
      ExtendsElem (stm m).stage 0 n N
        ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀) (G_seq m) := fun m ↦ by
    have hs := (hG_ex m).choose_spec.2.choose_spec
    exact ⟨⟨(hG_ex m).choose, (hG_ex m).choose_spec.1, hs.1⟩, hs.2.1, hs.2.2.1, hs.2.2.2⟩
  -- Define `G_x` by cutting to every `seq m`.
  let G_x : Set ZFSet.{u} :=
    { p | p ∈ (S.iters n).poset.P ∧ p ∈ N ∧
      ∀ m : ℕ, apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) p ∈
        G_seq m }
  -- Prove `G_x ∈ W₀` via `elemUnique_of_towerRO` at each `seq m` and bounded Separation.
  have hGx_mem : ∃ g ∈ W₀, ∀ p, p ∈ G_x ↔ p ∈ g := by
    let IsGoodStage (j g : ZFSet.{u}) : Prop :=
      j ∈ δ ∧ j ∈ N ∧
      (∀ p ∈ g, p ∈ (S.iters n).poset.P ∧ p ∈ N ∧
        ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧ dom u ⊆ j) ∧
      ZFSet.pair (extraZeroLift s c n).one ∅ ∈ g ∧
      (∀ p ∈ g, ∀ q ∈ (S.iters n).poset.P, q ∈ N →
        (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, q = ZFSet.pair a u ∧ dom u ⊆ j) →
        (S.iters n).poset.Le p q → q ∈ g) ∧
      (∀ p ∈ g, ∀ q ∈ g, ∃ r ∈ g, (S.iters n).poset.Le r p ∧ (S.iters n).poset.Le r q) ∧
      (∀ D ∈ N,
        (∀ r ∈ (S.iters n).poset.P,
          (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, r = ZFSet.pair a u ∧ dom u ⊆ j) →
          ∃ d ∈ D, d ∈ (S.iters n).poset.P ∧
            (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, d = ZFSet.pair a u ∧ dom u ⊆ j) ∧
            (S.iters n).poset.Le d r) →
        ∃ r ∈ g, r ∈ D) ∧
      (∀ a ∈ (extraZeroLift s c n).P, a ∈ N → (ZFSet.pair a ∅ ∈ g ↔ On (zfNat n) x a)) ∧
      (∀ p ∈ (S.iters 0).poset.P, p ∈ N →
        (∃ a ∈ (extraZeroLift s c 0).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧ dom u ⊆ j) →
        (p ∈ genericSet (S.iters 0).poset G₀ ↔
          ∃ q ∈ g, (S.iters n).poset.Le q (apply (S.emb 0 n).fn p)))
    have hmem_stgP : ∀ k, ∀ j, ∀ hj : j ∈ δ, ∀ p,
        p ∈ ((S.iters k).stage j hj).poset.P ↔
          p ∈ (S.iters k).poset.P ∧
          ∃ a ∈ (extraZeroLift s c k).P, ∃ u ∈ s.base.pool δ,
            p = ZFSet.pair a u ∧ dom u ⊆ j := fun k j hj p ↦ by
      constructor
      · intro hp
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        have huv := mem_pool.mp hu
        exact ⟨lift_stage_mem_P (S.iters k) hj hp, a, ha, u,
          mem_pool.mpr (huv.mono ((S.iters k).ord.isTransitive j hj)), rfl, huv.bound⟩
      · rintro ⟨_, a, ha, u, hu, rfl, hbd⟩
        have huv := mem_pool.mp hu
        exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
          ⟨huv.mem, huv.sub, huv.fn, hbd, huv.pattern⟩⟩
    have hgood_iff : ∀ m g, g ∈ W₀ →
        (IsGoodStage (seq m) g ↔ ∀ p, p ∈ g ↔ p ∈ G_seq m) := by
      intro m g hgm
      have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0)
        (hseq m) (hres m 0)
      have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stm m).stage.iters n)
        (hseq m) (hres m n)
      have hle_eq : ∀ {a b}, a ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P →
          b ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P →
          (((stm m).stage.iters n).poset.Le a b ↔ (S.iters n).poset.Le a b) :=
        fun ha hb ↦
          (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
            ∀ {x y}, P₁.Le x y ↔ P₂.Le x y from by rintro _ _ rfl _ _; exact Iff.rfl) hpeq_n.symm
          |>.trans (pair_stage_le_iff (S.iters n) (hseq m) ha hb)
      constructor
      · intro hgd
        let H : Set ZFSet.{u} := { p | p ∈ g }
        have hH_el : IsElemGeneric ((stm m).stage.iters n).poset N H :=
          ⟨fun p hp ↦ ⟨hpeq_n ▸ (hmem_stgP n (seq m) (hseq m) p).mpr
              ⟨(hgd.2.2.1 p hp).1, (hgd.2.2.1 p hp).2.2⟩, (hgd.2.2.1 p hp).2.1⟩,
           hgd.2.2.2.1,
           fun {p q} hp hqP hqN hle ↦ by
             have hqS := (hmem_stgP n (seq m) (hseq m) q).mp (hpeq_n.symm ▸ hqP)
             have hpS := (hmem_stgP n (seq m) (hseq m) p).mpr
               ⟨(hgd.2.2.1 p hp).1, (hgd.2.2.1 p hp).2.2⟩
             exact hgd.2.2.2.2.1 p hp q hqS.1 hqN hqS.2 ((hle_eq hpS (hpeq_n.symm ▸ hqP)).mp hle),
           fun {p q} hp hq ↦ by
             obtain ⟨r, hrg, hrp, hrq⟩ := hgd.2.2.2.2.2.1 p hp q hq
             have hrS := (hmem_stgP n (seq m) (hseq m) r).mpr
               ⟨(hgd.2.2.1 r hrg).1, (hgd.2.2.1 r hrg).2.2⟩
             have hpS := (hmem_stgP n (seq m) (hseq m) p).mpr
               ⟨(hgd.2.2.1 p hp).1, (hgd.2.2.1 p hp).2.2⟩
             have hqS := (hmem_stgP n (seq m) (hseq m) q).mpr
               ⟨(hgd.2.2.1 q hq).1, (hgd.2.2.1 q hq).2.2⟩
             exact ⟨r, hrg, (hle_eq hrS hpS).mpr hrp, (hle_eq hrS hqS).mpr hrq⟩,
           fun D hDN hDD ↦ hgd.2.2.2.2.2.2.1 D hDN fun r hr hrb ↦ by
             have hrS : r ∈ ((stm m).stage.iters n).poset.P :=
               hpeq_n ▸ (hmem_stgP n (seq m) (hseq m) r).mpr ⟨hr, hrb⟩
             obtain ⟨d, hdD, hdl⟩ := hDD r hrS
             have hdS : d ∈ ((stm m).stage.iters n).poset.P := hdl.mem_left
             have hd' := (hmem_stgP n (seq m) (hseq m) d).mp (hpeq_n.symm ▸ hdS)
             exact ⟨d, hdD, hd'.1, hd'.2, (hle_eq (hpeq_n.symm ▸ hdS) (hpeq_n.symm ▸ hrS)).mp hdl⟩⟩
        have hH_mb : MatchesBase (stm m).stage n N x H := hgd.2.2.2.2.2.2.2.1
        have hH_ext : ExtendsElem (stm m).stage 0 n N
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀) H := by
          intro p hpP hpN
          have hpS : p ∈ ((S.iters 0).stage (seq m) (hseq m)).poset.P := hpeq_0.symm ▸ hpP
          have hp' := (hmem_stgP 0 (seq m) (hseq m) p).mp hpS
          have hmem_G0 := pair_projFilter_mem_iff (S.iters 0) hG₀ (hseq m) hpS
          have hemb_eq : apply ((stm m).stage.emb 0 n).fn p = apply (S.emb 0 n).fn p :=
            (apply_emb_stage_eq (S := S) (Sj := (stm m).stage) (hseq m) (hkinds m) (hres m)
              0 n hpS).symm
          have hamp_S : apply (S.emb 0 n).fn p ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
            hemb_eq ▸ (hpeq_n.symm ▸ stage_emb0_mem_P_cf hpP)
          have hgen_iff : p ∈ genericSet (S.iters 0).poset G₀ ↔ p ∈ G₀ := by
            unfold genericSet; rw [ZFSet.mem_sep]; exact and_iff_right hp'.1
          rw [hmem_G0, ← hgen_iff, hgd.2.2.2.2.2.2.2.2 p hp'.1 hpN hp'.2]
          refine exists_congr fun q ↦ and_congr_right fun hqg ↦ ?_
          have hqS := (hmem_stgP n (seq m) (hseq m) q).mpr
            ⟨(hgd.2.2.1 q hqg).1, (hgd.2.2.1 q hqg).2.2⟩
          rw [stage_le_0n_cf (S := (stm m).stage), hemb_eq]
          exact (hle_eq hqS hamp_S).symm
        obtain ⟨mp_m, hEmb0_m, hemb_app_m⟩ := hmp_prev m
        have hG₀m : IsGeneric ((stm m).stage.iters 0).poset
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀) :=
          isGeneric_congr_poset hpeq_0
            ((S.iters 0).projFilter_generic _
              ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)
        have hEq := elemUnique_of_towerRO mp_m (stm m).towerRO (hpow_m m) hEmb0_m hemb_app_m hG₀m
          hx hxd hxN hH_el (hG_seq_spec m).2.1 hH_mb (hG_seq_spec m).2.2.1 hH_ext
          (hG_seq_spec m).2.2.2
        exact fun p ↦ show p ∈ H ↔ p ∈ G_seq m by rw [hEq]
      · intro hiff
        refine ⟨hseq m, hseq_N m, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
        · intro p hp
          have hpG := (hiff p).mp hp
          have ⟨hpP, hpN⟩ := (hG_seq_spec m).2.1.subset p hpG
          have hp' := (hmem_stgP n (seq m) (hseq m) p).mp (hpeq_n.symm ▸ hpP)
          exact ⟨hp'.1, hpN, hp'.2⟩
        · exact (hiff _).mpr (hG_seq_spec m).2.1.one_mem
        · intro p hp q hqP hqN hqb hle
          have hqS : q ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
            (hmem_stgP n (seq m) (hseq m) q).mpr ⟨hqP, hqb⟩
          have hpG := (hiff p).mp hp
          have hpS : p ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
            hpeq_n.symm ▸ ((hG_seq_spec m).2.1.subset p hpG).1
          exact (hiff q).mpr ((hG_seq_spec m).2.1.upward hpG (hpeq_n ▸ hqS) hqN
            ((hle_eq hpS hqS).mpr hle))
        · intro p hp q hq
          have hpG := (hiff p).mp hp; have hqG := (hiff q).mp hq
          obtain ⟨r, hrG, hrp, hrq⟩ := (hG_seq_spec m).2.1.directed hpG hqG
          have hrS : r ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
            hpeq_n.symm ▸ ((hG_seq_spec m).2.1.subset r hrG).1
          have hpS : p ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
            hpeq_n.symm ▸ ((hG_seq_spec m).2.1.subset p hpG).1
          have hqS : q ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
            hpeq_n.symm ▸ ((hG_seq_spec m).2.1.subset q hqG).1
          exact ⟨r, (hiff r).mpr hrG, (hle_eq hrS hpS).mp hrp, (hle_eq hrS hqS).mp hrq⟩
        · intro D hDN hDD
          obtain ⟨r, hrG, hrD⟩ := (hG_seq_spec m).2.1.meets_dense D hDN fun w hw ↦ by
            have hw' := (hmem_stgP n (seq m) (hseq m) w).mp (hpeq_n.symm ▸ hw)
            obtain ⟨d, hdD, hdP, hdb, hdl⟩ := hDD w hw'.1 hw'.2
            have hdS := (hmem_stgP n (seq m) (hseq m) d).mpr ⟨hdP, hdb⟩
            refine ⟨d, hdD, ?_⟩
            exact (hle_eq hdS (hpeq_n.symm ▸ hw)).mpr hdl
          exact ⟨r, (hiff r).mpr hrG, hrD⟩
        · intro a ha haN
          exact (hiff _).trans ((hG_seq_spec m).2.2.1 a ha haN)
        · intro p hpP hpN hpb
          have hpS : p ∈ ((S.iters 0).stage (seq m) (hseq m)).poset.P :=
            (hmem_stgP 0 (seq m) (hseq m) p).mpr ⟨hpP, hpb⟩
          have hemb_eq : apply ((stm m).stage.emb 0 n).fn p = apply (S.emb 0 n).fn p :=
            (apply_emb_stage_eq (S := S) (Sj := (stm m).stage) (hseq m) (hkinds m) (hres m)
              0 n hpS).symm
          have hamp_S : apply (S.emb 0 n).fn p ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
            hemb_eq ▸ (hpeq_n.symm ▸ stage_emb0_mem_P_cf (hpeq_0 ▸ hpS))
          have hgen_iff : p ∈ genericSet (S.iters 0).poset G₀ ↔ p ∈ G₀ := by
            unfold genericSet; rw [ZFSet.mem_sep]; exact and_iff_right hpP
          rw [hgen_iff, ← pair_projFilter_mem_iff (S.iters 0) hG₀ (hseq m) hpS,
              (hG_seq_spec m).2.2.2 p (hpeq_0 ▸ hpS) hpN]
          refine exists_congr fun q ↦ ⟨fun ⟨hqG, hql⟩ ↦ ?_, fun ⟨hqg, hql⟩ ↦ ?_⟩
          · have hqS : q ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
              hpeq_n.symm ▸ ((hG_seq_spec m).2.1.subset q hqG).1
            rw [stage_le_0n_cf (S := (stm m).stage), hemb_eq] at hql
            exact ⟨(hiff q).mpr hqG, (hle_eq hqS hamp_S).mp hql⟩
          · have hqG := (hiff q).mp hqg
            have hqS : q ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P :=
              hpeq_n.symm ▸ ((hG_seq_spec m).2.1.subset q hqG).1
            refine ⟨hqG, ?_⟩
            rw [stage_le_0n_cf (S := (stm m).stage), hemb_eq]
            exact (hle_eq hqS hamp_S).mpr hql
    have hOn_def : Definable1 W₀ fun a ↦ On (zfNat n) x a := by
      have _ : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
      have _ : x ∈ W₀ := hMW₀ (TransitiveModel.trans
        (tuples_mem _ (s.ground_sub c.mem_X) _
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hx)
      have _ : rndBinSeqs.{u} ∈ W₀ :=
        hMW₀ (finSeqs_mem_of_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))
      have h1 : Definable1 W₀ fun a ↦
          ∀ i ∈ zfNat.{u} n, ∀ t ∈ rndBinSeqs.{u}, t ⊆ apply x i → t ∈ apply a i := by
        zfdef [def_app, app_mem]
      exact h1.of_iff fun _ _ ↦ Iff.rfl
    have hGood_def : Definable2 W₀ IsGoodStage := by
      have _ : δ ∈ W₀ := hMW₀ (S.iters n).mem
      have _ : N ∈ W₀ := hNW₀
      have _ : (S.iters n).poset.P ∈ W₀ := hMW₀ (S.iters n).poset.P_mem
      have _ : (S.iters n).poset.le ∈ W₀ := hMW₀ (S.iters n).poset.le_mem
      have _ : (S.iters 0).poset.P ∈ W₀ := hMW₀ (S.iters 0).poset.P_mem
      have _ : (extraZeroLift s c n).P ∈ W₀ := hMW₀ (extraZeroLift s c n).P_mem
      have _ : (extraZeroLift s c 0).P ∈ W₀ := hMW₀ (extraZeroLift s c 0).P_mem
      have _ : (extraZeroLift s c n).one ∈ W₀ :=
        hMW₀ (TransitiveModel.trans (extraZeroLift s c n).P_mem (extraZeroLift s c n).one_mem_P)
      have _ : s.base.pool δ ∈ W₀ := hMW₀ (s.base.pool_mem (S.iters n).mem)
      have _ : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
      have _ : genericSet (S.iters 0).poset G₀ ∈ W₀ := hG₀_m
      have _ : (S.emb 0 n).fn ∈ W₀ := hMW₀ (S.emb 0 n).fn_mem
      have hOn' : DefinablePred W₀ fun ρ ↦ On (zfNat n) x (ρ 0) :=
        hOn_def.reindex (fun _ ↦ 0)
      have _ : (S.iters n).poset.le ∈ W₀ := hMW₀ (S.iters n).poset.le_mem
      have hle_d : Definable2 W₀ (S.iters n).poset.Le :=
        (by zfdef : Definable2 W₀ fun a b ↦ ZFSet.pair a b ∈ (S.iters n).poset.le).of_iff
          fun _ _ ↦ Iff.rfl
      have _ := hle_d
      unfold IsGoodStage
      zfdef [hOn', hle_d, def_app, app_mem]
    have hcut_def : Definable3 W₀ fun p j c' ↦
        p ∈ (S.iters n).poset.P ∧ j ∈ δ ∧
        ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
          p = ZFSet.pair a u ∧ c' = ZFSet.pair a (restrict u j) := by
      have _ : (S.iters n).poset.P ∈ W₀ := hMW₀ (S.iters n).poset.P_mem
      have _ : δ ∈ W₀ := hMW₀ (S.iters n).mem
      have _ : (extraZeroLift s c n).P ∈ W₀ := hMW₀ (extraZeroLift s c n).P_mem
      have _ : s.base.pool δ ∈ W₀ := hMW₀ (s.base.pool_mem (S.iters n).mem)
      have hres_d : Definable3 W₀ fun u j r ↦
          ∀ z ∈ W₀, z ∈ r ↔ z ∈ u ∧ ∃ l ∈ j, ∃ y ∈ W₀, z = ZFSet.pair l y := by zfdef
      have hd : Definable3 W₀ fun p j c' ↦
          p ∈ (S.iters n).poset.P ∧ j ∈ δ ∧
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, ∃ r ∈ W₀,
            p = ZFSet.pair a u ∧ c' = ZFSet.pair a r ∧
            (∀ z ∈ W₀, z ∈ r ↔ z ∈ u ∧ ∃ l ∈ j, ∃ y ∈ W₀, z = ZFSet.pair l y) := by
        zfdef [hres_d]
      exact hd.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ and_congr_right fun hj ↦
        exists_congr fun a ↦ and_congr_right fun _ ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦ by
          have hum : u ∈ W₀ := hMW₀ (TransitiveModel.trans (s.base.pool_mem (S.iters n).mem) hu)
          have hjm : ρ 1 ∈ W₀ := hMW₀ (TransitiveModel.trans (S.iters n).mem hj)
          have hy_mem_W : ∀ z l y : ZFSet.{u}, z ∈ u → z = ZFSet.pair l y → y ∈ W₀ :=
            fun _ l y hzu he ↦ by
              have hzm : ZFSet.pair l y ∈ W₀ := he ▸ TransitiveModel.trans hum hzu
              exact TransitiveModel.trans
                (TransitiveModel.trans hzm (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          exact ⟨fun ⟨r, hrW, h1, h2, hiff⟩ ↦ ⟨h1, by
              have hre : r = restrict u (ρ 1) := ZFSet.ext fun z ↦ by
                by_cases hz : z ∈ W₀
                · rw [hiff z hz, mem_restrict]
                  exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                    exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦ ⟨hy_mem_W z l y hzu he, he⟩⟩
                · exact ⟨fun h ↦ (hz (TransitiveModel.trans hrW h)).elim,
                    fun h ↦ (hz (TransitiveModel.trans hum (mem_restrict.mp h).1)).elim⟩
              exact hre ▸ h2⟩,
            fun ⟨h1, h2⟩ ↦ ⟨restrict u (ρ 1), restrict_mem hum hjm, h1, h2, fun z _ ↦ by
              rw [mem_restrict]
              exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                exists_congr fun y ↦ ⟨fun he ↦ ⟨hy_mem_W z l y hzu he, he⟩, And.right⟩⟩⟩
    have hGx_def : Definable1 W₀ fun p ↦ p ∈ N ∧
        ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ δ, j = apply seq_zf m ∧
        ∃ g ∈ powersetIn W₀ (S.iters n).poset.P, IsGoodStage j g ∧
        ∃ c' ∈ (S.iters n).poset.P,
          (p ∈ (S.iters n).poset.P ∧ j ∈ δ ∧
            ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
              p = ZFSet.pair a u ∧ c' = ZFSet.pair a (restrict u j)) ∧ c' ∈ g := by
      have _ : N ∈ W₀ := hNW₀
      have _ : ZFSet.omega.{u} ∈ W₀ := omega_mem
      have _ : δ ∈ W₀ := hMW₀ (S.iters n).mem
      have _ : seq_zf ∈ W₀ := hMW₀ (TransitiveModel.trans mp.elem.1 hseq_zf_N)
      have _ : powersetIn W₀ (S.iters n).poset.P ∈ W₀ :=
        powersetIn_mem (hMW₀ (S.iters n).poset.P_mem)
      have _ : (S.iters n).poset.P ∈ W₀ := hMW₀ (S.iters n).poset.P_mem
      zfdef [hGood_def, hcut_def, def_app, app_mem]
    let g_set := ZFSet.sep (fun p ↦ p ∈ N ∧
        ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ δ, j = apply seq_zf m ∧
        ∃ g ∈ powersetIn W₀ (S.iters n).poset.P, IsGoodStage j g ∧
        ∃ c' ∈ (S.iters n).poset.P,
          (p ∈ (S.iters n).poset.P ∧ j ∈ δ ∧
            ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
              p = ZFSet.pair a u ∧ c' = ZFSet.pair a (restrict u j)) ∧ c' ∈ g)
      (S.iters n).poset.P
    refine ⟨g_set, sep_mem_of_definable hGx_def (hMW₀ (S.iters n).poset.P_mem), fun p ↦ ?_⟩
    rw [ZFSet.mem_sep]
    change (p ∈ (S.iters n).poset.P ∧ p ∈ N ∧ ∀ m : ℕ, _) ↔ _
    refine and_congr_right fun hpP ↦ and_congr_right fun _ ↦ ?_
    obtain ⟨a, ha, u, hu, hpeq⟩ := ZFSet.mem_prod.mp hpP
    constructor
    · intro hall mw hmw
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmw
      obtain ⟨gm', hgm'W, hgm'_iff⟩ := (hG_seq_spec m).1
      have hgm'_sub : gm' ⊆ (S.iters n).poset.P := fun q hq ↦
        lift_stage_mem_P (S.iters n) (hseq m)
          ((pair_stage_poset_eq_of_res (S.iters n) ((stm m).stage.iters n)
            (hseq m) (hres m n)).symm ▸ ((hG_seq_spec m).2.1.subset q ((hgm'_iff q).mpr hq)).1)
      have hsub_m := (S.iters n).ord.isTransitive (seq m) (hseq m)
      have hcut_eq := hpeq ▸ PairIter.apply_cutGraph (S.iters n)
        ((S.iters n).stage (seq m) (hseq m)) hsub_m ha hu
      have hcut_P : ZFSet.pair a (restrict u (seq m)) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
          (((mem_pool.mp hu).cut (TransitiveModel.trans (S.iters n).mem (hseq m))).mono hsub_m)⟩
      refine ⟨seq m, hseq m, (hseq_zf_app m).symm,
        gm', (mem_powersetIn (hMW₀ (S.iters n).poset.P_mem)).mpr ⟨hgm'W, hgm'_sub⟩,
        (hgood_iff m gm' hgm'W).mpr (fun q ↦ (hgm'_iff q).symm),
        ZFSet.pair a (restrict u (seq m)), hcut_P,
        ⟨hpP, hseq m, a, ha, u, hu, hpeq, rfl⟩,
        (hgm'_iff _).mp (by rw [← hcut_eq]; exact hall m)⟩
    · intro hall m
      obtain ⟨j, _, hjeq, g, hgpow, hgd, c', _, ⟨_, _, a', _, u', _, hpeq', hc'eq⟩, hc'g⟩ :=
        hall (zfNat m) (zfNat_mem_omega m)
      have hj_eq : j = seq m := hjeq.trans (hseq_zf_app m)
      subst hj_eq
      have hgmW := ((mem_powersetIn (hMW₀ (S.iters n).poset.P_mem)).mp hgpow).1
      have hc'G := ((hgood_iff m g hgmW).mp hgd c').mp hc'g
      have hsub_m := (S.iters n).ord.isTransitive (seq m) (hseq m)
      have hcut_eq : apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) p =
          c' := by
        rw [hpeq', hc'eq]
        exact PairIter.apply_cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m)) hsub_m
          (by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpeq.symm.trans hpeq'); exact ha)
          (by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpeq.symm.trans hpeq'); exact hu)
      exact hcut_eq ▸ hc'G
  -- Now verify `IsElemGeneric`, `MatchesBase`, and `ExtendsElem` for `G_x`.
  have hGx_one : (S.iters n).poset.one ∈ G_x := by
    refine ⟨(S.iters n).poset.one_mem_P, iter_one_mem_elem mp n, fun m ↦ ?_⟩
    have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stm m).stage.iters n)
      (hseq m) (hres m n)
    have hcut_one : apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m)))
        (S.iters n).poset.one = (S.iters n).poset.one :=
      cut_self_of_mem_stage (S.iters n) (hseq m)
        ((S.iters n).stage (seq m) (hseq m)).poset.one_mem_P
    rw [hcut_one]
    exact (hG_seq_spec m).2.1.one_mem
  have hGx_up : ∀ {p q}, p ∈ G_x → q ∈ (S.iters n).poset.P → q ∈ N →
      (S.iters n).poset.Le p q → q ∈ G_x := by
    intro p q hp hqP hqN hle
    refine ⟨hqP, hqN, fun m ↦ ?_⟩
    have hsub_m := (S.iters n).ord.isTransitive (seq m) (hseq m)
    have hπ := (S.iters n).hasProjection_cut ((S.iters n).stage (seq m) (hseq m)) hsub_m
    have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stm m).stage.iters n)
      (hseq m) (hres m n)
    have hcqP : apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) q ∈
        ((stm m).stage.iters n).poset.P := hpeq_n ▸ apply_mem_codomain hπ.func hqP
    have hcqN := cut_mem_elem (S.iters n) (hseq m) hθM hθReg h1θ hEl (hseq_N m) hqP hqN
    have hcle : ((stm m).stage.iters n).poset.Le
        (apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) p)
        (apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) q) :=
      (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
        ∀ {x y}, P₁.Le x y ↔ P₂.Le x y from by rintro _ _ rfl _ _; exact Iff.rfl) hpeq_n
      |>.mp (hπ.mono p hp.1 q hqP hle)
    exact (hG_seq_spec m).2.1.upward (hp.2.2 m) hcqP hcqN hcle
  have hGx_compat : ∀ {p q}, p ∈ G_x → q ∈ G_x → (S.iters n).poset.Compat p q := by
    intro p q hp hq
    refine pair_compat_of_seq_cuts (S.iters n) h0_mem_δ hlim seq hseq hcof hp.1 hq.1 fun m ↦ ?_
    obtain ⟨r, hrG, hrp, hrq⟩ := (hG_seq_spec m).2.1.directed (hp.2.2 m) (hq.2.2 m)
    have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stm m).stage.iters n)
      (hseq m) (hres m n)
    exact hpeq_n.symm ▸ ⟨r, ((hG_seq_spec m).2.1.subset r hrG).1, hrp, hrq⟩
  have hGx_dir : ∀ {p q}, p ∈ G_x → q ∈ G_x →
      ∃ r ∈ G_x, (S.iters n).poset.Le r p ∧ (S.iters n).poset.Le r q := by
    intro p q hp hq
    let E := ZFSet.sep (fun w ↦
      ((S.iters n).poset.Le w p ∧ (S.iters n).poset.Le w q) ∨
      (S.iters n).poset.Incompat w p ∨ (S.iters n).poset.Incompat w q) (S.iters n).poset.P
    have hEM : E ∈ s.middle.carrier := by
      have _ : p ∈ s.middle.carrier := TransitiveModel.trans (S.iters n).poset.P_mem hp.1
      have _ : q ∈ s.middle.carrier := TransitiveModel.trans (S.iters n).poset.P_mem hq.1
      have hle_d : Definable2 s.middle.carrier (S.iters n).poset.Le :=
        (by
          have _ : (S.iters n).poset.le ∈ s.middle.carrier := (S.iters n).poset.le_mem
          zfdef : Definable2 s.middle.carrier fun a b ↦
            ZFSet.pair a b ∈ (S.iters n).poset.le).of_iff fun _ _ ↦ Iff.rfl
      have hinc_d : Definable2 s.middle.carrier (S.iters n).poset.Incompat :=
        (by
          have _ : (S.iters n).poset.P ∈ s.middle.carrier := (S.iters n).poset.P_mem
          have _ : (S.iters n).poset.le ∈ s.middle.carrier := (S.iters n).poset.le_mem
          zfdef : Definable2 s.middle.carrier fun a b ↦
            ¬ ∃ w ∈ (S.iters n).poset.P,
              ZFSet.pair w a ∈ (S.iters n).poset.le ∧ ZFSet.pair w b ∈ (S.iters n).poset.le).of_iff
          fun _ _ ↦ Iff.rfl
      have _ : (S.iters n).poset.P ∈ s.middle.carrier := (S.iters n).poset.P_mem
      have _ : (S.iters n).poset.le ∈ s.middle.carrier := (S.iters n).poset.le_mem
      exact sep_mem_of_definable (by zfdef [hle_d, hinc_d]) (S.iters n).poset.P_mem
    have hH := heredCardLtIn_isTransitive hθM hθReg.1
    have hEH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEM (hEl.1 (mp.iterP_mem n))
      ZFSet.sep_subset
    have hEN : E ∈ N := by
      have hfm := HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
          (((HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 4))
              (HThetaTerm.var 3)).and
            (HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 5))
              (HThetaTerm.var 3))).or
            ((HThetaFormula.not (HThetaFormula.ex
                ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
                  ((HThetaFormula.mem
                      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                      (HThetaTerm.var 4)).and
                    (HThetaFormula.mem
                      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 5))
                      (HThetaTerm.var 4)))))).or
              (HThetaFormula.not (HThetaFormula.ex
                ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
                  ((HThetaFormula.mem
                      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                      (HThetaTerm.var 4)).and
                    (HThetaFormula.mem
                      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 6))
                      (HThetaTerm.var 4))))))))))
      obtain ⟨E', hE'N, hE'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [(S.iters n).poset.P, (S.iters n).poset.le, p, q])
        (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl
            · exact mp.iterP_mem n
            · exact mp.iterLe_mem n
            · exact hp.2.1
            · exact hq.2.1)
        ⟨(S.iters n).poset.P, mp.iterP_mem n⟩
        ⟨E, hEH, fun w _ ↦ by
          dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ or_congr_right (or_congr ?_ ?_)
          · exact not_congr
              ⟨fun ⟨z, hz, h1, h2⟩ ↦ ⟨z, hH _ (hEl.1 (mp.iterP_mem n)) hz, hz, h1, h2⟩,
               fun ⟨z, _, hz, h1, h2⟩ ↦ ⟨z, hz, h1, h2⟩⟩
          · exact not_congr
              ⟨fun ⟨z, hz, h1, h2⟩ ↦ ⟨z, hH _ (hEl.1 (mp.iterP_mem n)) hz, hz, h1, h2⟩,
               fun ⟨z, _, hz, h1, h2⟩ ↦ ⟨z, hz, h1, h2⟩⟩⟩
      have hEq : E = E' := ZFSet.ext fun w ↦ by
        by_cases hw : w ∈ heredCardLtIn s.middle.carrier θ
        · have h := hE'R w hw
          dsimp only [envCons, envOfList] at h
          rw [ZFSet.mem_sep, h]
          refine and_congr_right fun _ ↦ or_congr_right (or_congr ?_ ?_)
          · exact not_congr
              ⟨fun ⟨z, hz, h1, h2⟩ ↦ ⟨z, hH _ (hEl.1 (mp.iterP_mem n)) hz, hz, h1, h2⟩,
               fun ⟨z, _, hz, h1, h2⟩ ↦ ⟨z, hz, h1, h2⟩⟩
          · exact not_congr
              ⟨fun ⟨z, hz, h1, h2⟩ ↦ ⟨z, hH _ (hEl.1 (mp.iterP_mem n)) hz, hz, h1, h2⟩,
               fun ⟨z, _, hz, h1, h2⟩ ↦ ⟨z, hz, h1, h2⟩⟩
        · exact ⟨fun h ↦ (hw (hH _ hEH h)).elim,
            fun h ↦ (hw (hH _ (hEl.1 hE'N) h)).elim⟩
      exact hEq ▸ hE'N
    have hED : (S.iters n).poset.IsDense E := fun r hr ↦ by
      by_cases h1 : (S.iters n).poset.Compat r p
      · obtain ⟨r₁, hr₁, h1r, h1p⟩ := h1
        by_cases h2 : (S.iters n).poset.Compat r₁ q
        · obtain ⟨r₂, hr₂, h2r₁, h2q⟩ := h2
          exact ⟨r₂, ZFSet.mem_sep.mpr ⟨hr₂, .inl ⟨(S.iters n).poset.le_trans h2r₁ h1p, h2q⟩⟩,
            (S.iters n).poset.le_trans h2r₁ h1r⟩
        · exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, .inr (.inr h2)⟩, h1r⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr (.inl h1)⟩, (S.iters n).poset.le_refl r hr⟩
    obtain ⟨A, hAN, hAE, hAsubN, hAcnt, hAMax⟩ :=
      exists_elem_max_antichain_countable (S.cccs n) hθM hθReg h1θ hEl
        (mp.iterP_mem n) (mp.iterLe_mem n) hEN ZFSet.sep_subset hED
    obtain ⟨w, hwA, hwcuts⟩ := hmeet n x hx hxd hxN hxV G_seq
      (fun m ↦ (hG_seq_spec m).2.1) (fun m ↦ (hG_seq_spec m).2.2.1) (fun m ↦ (hG_seq_spec m).2.2.2)
      A hAN hAsubN hAcnt hAMax
    have hwGx : w ∈ G_x := ⟨hAMax.1.1 hwA, hAsubN hwA, hwcuts⟩
    rcases (ZFSet.mem_sep.mp (hAE hwA)).2 with hboth | hinp | hinq
    · exact ⟨w, hwGx, hboth.1, hboth.2⟩
    · exact (hinp (hGx_compat hwGx hp)).elim
    · exact (hinq (hGx_compat hwGx hq)).elim
  have hGx_el_t : Tools.IsElemGeneric (S.iters n).poset N G_x :=
    isElemGeneric_of_meets_countable_max_antichain (S.cccs n) hθM hθReg h1θ hEl
      (mp.iterP_mem n) (mp.iterLe_mem n)
      (fun p hp ↦ ⟨hp.1, hp.2.1⟩) hGx_one hGx_up hGx_dir
      fun A hAN hAsubN hAcnt hAMax ↦ by
        obtain ⟨w, hwA, hwcuts⟩ := hmeet n x hx hxd hxN hxV G_seq
          (fun m ↦ (hG_seq_spec m).2.1) (fun m ↦ (hG_seq_spec m).2.2.1)
          (fun m ↦ (hG_seq_spec m).2.2.2) A hAN hAsubN hAcnt hAMax
        exact ⟨w, ⟨hAMax.1.1 hwA, hAsubN hwA, hwcuts⟩, hwA⟩
  have hGx_el : IsElemGeneric (S.iters n).poset N G_x :=
    ⟨hGx_el_t.subset, hGx_el_t.one_mem, hGx_el_t.upward, hGx_el_t.directed, hGx_el_t.meets_dense⟩
  have hGx_mb : MatchesBase S n N x G_x := by
    intro a ha haN
    have hp0 : ZFSet.pair a ∅ ∈ (S.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩
    have hp0N : ZFSet.pair a ∅ ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N
    have hcut0 : ∀ m,
        apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m)))
          (ZFSet.pair a ∅) = ZFSet.pair a ∅ := fun m ↦
      cut_self_of_mem_stage (S.iters n) (hseq m)
        (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid (seq m))⟩)
    change (ZFSet.pair a ∅ ∈ (S.iters n).poset.P ∧ ZFSet.pair a ∅ ∈ N ∧ ∀ m, _) ↔ _
    rw [and_iff_right hp0, and_iff_right hp0N]
    constructor
    · intro hall; exact ((hG_seq_spec 0).2.2.1 a ha haN).mp (hcut0 0 ▸ hall 0)
    · intro hon m; rw [hcut0 m]; exact ((hG_seq_spec m).2.2.1 a ha haN).mpr hon
  have hGx_ext : ∀ p ∈ (S.iters 0).poset.P, p ∈ N →
      (p ∈ G₀ ↔ ∃ q ∈ G_x, (S.iters n).poset.Le q (apply (S.emb 0 n).fn p)) := by
    intro p hpP hpN
    constructor
    · intro hpG₀
      have hamp_P := stage_emb0_mem_P_cf (n := n) hpP
      have hamp_N := hemb_appN n p hpP hpN
      refine ⟨apply (S.emb 0 n).fn p, ⟨hamp_P, hamp_N, fun m ↦ ?_⟩,
        (S.iters n).poset.le_refl _ hamp_P⟩
      rw [cut_apply_emb_eq (hseq m) (stm m).stage (hkinds m) (hres m) n hpP]
      have hsub_m := (S.iters 0).ord.isTransitive (seq m) (hseq m)
      have hcp_S : apply (PairIter.cutGraph (S.iters 0) ((S.iters 0).stage (seq m) (hseq m))) p ∈
          ((S.iters 0).stage (seq m) (hseq m)).poset.P :=
        apply_mem_codomain ((S.iters 0).hasProjection_cut _ hsub_m).func hpP
      have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0)
        (hseq m) (hres m 0)
      have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stm m).stage.iters n)
        (hseq m) (hres m n)
      have hcp_N := cut_mem_elem (S.iters 0) (hseq m) hθM hθReg h1θ hEl (hseq_N m) hpP hpN
      have hcp_G₀ : apply (PairIter.cutGraph (S.iters 0) ((S.iters 0).stage (seq m) (hseq m))) p ∈
          (S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀ :=
        (pair_projFilter_mem_iff (S.iters 0) hG₀ (hseq m) hcp_S).mpr
          (hG₀.upward hpG₀ (lift_stage_mem_P (S.iters 0) (hseq m) hcp_S) (by
            obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
            rw [PairIter.apply_cutGraph (S.iters 0) ((S.iters 0).stage (seq m) (hseq m))
              hsub_m ha hu]
            exact pair_le_cut (S.iters 0) hsub_m (TransitiveModel.trans (S.iters 0).mem (hseq m))
              ((S.iters 0).ord.mem (hseq m)) ha hu))
      obtain ⟨qm, hqmG, hqm_le⟩ := ((hG_seq_spec m).2.2.2 _ (hpeq_0 ▸ hcp_S) hcp_N).mp hcp_G₀
      have hamp_m := stage_emb0_mem_P_cf (n := n) (S := (stm m).stage) (hpeq_0 ▸ hcp_S)
      exact (hG_seq_spec m).2.1.upward hqmG hamp_m
        (hmp_prev m |>.2.2 n _ (hpeq_0 ▸ hcp_S) hcp_N)
        ((stage_le_0n_cf (S := (stm m).stage)).mp hqm_le)
    · rintro ⟨q, hqGx, hqle⟩
      refine (pair_mem_generic_iff_seq_cuts (S.iters 0) h0_mem_δ hlim seq hseq hcof hG₀ hpP).mpr
        fun m ↦ ?_
      have hsub_m := (S.iters 0).ord.isTransitive (seq m) (hseq m)
      have hπ0 := (S.iters 0).hasProjection_cut ((S.iters 0).stage (seq m) (hseq m)) hsub_m
      have hπn := (S.iters n).hasProjection_cut ((S.iters n).stage (seq m) (hseq m)) hsub_m
      have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0)
        (hseq m) (hres m 0)
      have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stm m).stage.iters n)
        (hseq m) (hres m n)
      have hcp_S := apply_mem_codomain hπ0.func hpP
      have hcp_N := cut_mem_elem (S.iters 0) (hseq m) hθM hθReg h1θ hEl (hseq_N m) hpP hpN
      have hcut_le : (S.iters n).poset.Le
          (apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) q)
          (apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m)))
            (apply (S.emb 0 n).fn p)) := by
        have h1 := hπn.mono q hqGx.1 _ (stage_emb0_mem_P_cf hpP) hqle
        exact (pair_stage_le_iff (S.iters n) (hseq m)
          (apply_mem_codomain hπn.func hqGx.1)
          (apply_mem_codomain hπn.func (stage_emb0_mem_P_cf hpP))).mp h1
      have hcut_le' : ((stm m).stage.iters (0 + n)).poset.Le
          (apply (PairIter.cutGraph (S.iters n) ((S.iters n).stage (seq m) (hseq m))) q)
          (apply ((stm m).stage.emb 0 n).fn
            (apply (PairIter.cutGraph (S.iters 0) ((S.iters 0).stage (seq m) (hseq m))) p)) := by
        rw [stage_le_0n_cf (S := (stm m).stage),
            ← cut_apply_emb_eq (hseq m) (stm m).stage (hkinds m) (hres m) n hpP]
        exact (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
          ∀ {x y}, P₁.Le x y ↔ P₂.Le x y from by rintro _ _ rfl _ _; exact Iff.rfl) hpeq_n
        |>.mp ((pair_stage_le_iff (S.iters n) (hseq m)
          (apply_mem_codomain hπn.func hqGx.1)
          (apply_mem_codomain hπn.func (stage_emb0_mem_P_cf hpP))).mpr hcut_le)
      exact ((hG_seq_spec m).2.2.2 _ (hpeq_0 ▸ hcp_S) hcp_N).mpr ⟨_, hqGx.2.2 m, hcut_le'⟩
  exact ⟨G_x, hGx_mem, hGx_el, hGx_mb, hGx_ext⟩

/-! ### 3. `elemExtAt_limit_cf_omega` and `hasIndExt_limit_cf_omega` -/

private theorem restrict_extends_stage_cf {S : RemapStageData s c P_tag δ}
    {j₀ : ZFSet.{u}} (hj₀ : j₀ ∈ δ) (Sj : RemapStageData s c P_tag j₀)
    (hk : restrict S.kinds j₀ = restrict Sj.kinds j₀)
    (hr : ∀ m, restrict (S.books m) j₀ = restrict (Sj.books m) j₀)
    {N : ZFSet.{u}} (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (h1θ : aleph1In s.middle.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ) N) (hj₀N : j₀ ∈ N)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {m : ℕ} {G : Set ZFSet.{u}}
    (hG_el : IsElemGeneric (S.iters m).poset N G)
    (hG_ext : ExtendsElem S 0 m N G₀ G) :
    ExtendsElem Sj 0 m N ((S.iters 0).projFilter ((S.iters 0).stage j₀ hj₀) G₀)
      { p | p ∈ G ∧ p ∈ ((S.iters m).stage j₀ hj₀).poset.P } := by
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) (Sj.iters 0) hj₀ (hr 0)
  have hpeq_m := pair_stage_poset_eq_of_res (S.iters m) (Sj.iters m) hj₀ (hr m)
  have hsub := (S.iters m).ord.isTransitive j₀ hj₀
  have hle_j : ∀ {a b}, a ∈ ((S.iters m).stage j₀ hj₀).poset.P →
      b ∈ ((S.iters m).stage j₀ hj₀).poset.P →
      ((Sj.iters m).poset.Le a b ↔ (S.iters m).poset.Le a b) := fun {a b} ha hb ↦
    (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
      ∀ {x y}, P₁.Le x y ↔ P₂.Le x y from by rintro _ _ rfl _ _; exact Iff.rfl) hpeq_m.symm
    |>.trans (pair_stage_le_iff (S.iters m) hj₀ ha hb)
  intro p hpP hpN
  have hpS : p ∈ ((S.iters 0).stage j₀ hj₀).poset.P := hpeq_0.symm ▸ hpP
  have hpFull : p ∈ (S.iters 0).poset.P := lift_stage_mem_P (S.iters 0) hj₀ hpS
  have hemb_eq : apply (Sj.emb 0 m).fn p = apply (S.emb 0 m).fn p :=
    (apply_emb_stage_eq (S := S) (Sj := Sj) hj₀ hk hr 0 m hpS).symm
  have hamp_j : apply (S.emb 0 m).fn p ∈ ((S.iters m).stage j₀ hj₀).poset.P :=
    hemb_eq ▸ (hpeq_m.symm ▸ stage_emb0_mem_P_cf hpP)
  have hamp_full : apply (S.emb 0 m).fn p ∈ (S.iters m).poset.P :=
    lift_stage_mem_P (S.iters m) hj₀ hamp_j
  rw [pair_projFilter_mem_iff (S.iters 0) hG₀ hj₀ hpS]
  refine (hG_ext p hpFull hpN).trans ⟨?_, ?_⟩
  · rintro ⟨r, hrG, hrl⟩
    have hrFull : r ∈ (S.iters m).poset.P := (hG_el.subset r hrG).1
    have hπ := (S.iters m).hasProjection_cut ((S.iters m).stage j₀ hj₀) hsub
    let rc := apply (PairIter.cutGraph (S.iters m) ((S.iters m).stage j₀ hj₀)) r
    have hrcP : rc ∈ ((S.iters m).stage j₀ hj₀).poset.P := apply_mem_codomain hπ.func hrFull
    have hrcN : rc ∈ N := cut_mem_elem (S.iters m) hj₀ hθM hθReg h1θ hEl hj₀N
      hrFull (hG_el.subset r hrG).2
    have hrc_G : rc ∈ G := hG_el.upward hrG (lift_stage_mem_P (S.iters m) hj₀ hrcP) hrcN (by
      obtain ⟨ar, har, ur, hur, hre⟩ := ZFSet.mem_prod.mp hrFull
      simp only [rc, hre, PairIter.apply_cutGraph _ _ hsub har hur]
      exact pair_le_cut (S.iters m) hsub (TransitiveModel.trans (S.iters m).mem hj₀)
        ((S.iters m).ord.mem hj₀) har hur)
    have hamp_fix := cut_self_of_mem_stage (S.iters m) hj₀ hamp_j
    have hrc_le : (Sj.iters (0 + m)).poset.Le rc (apply (Sj.emb 0 m).fn p) := by
      rw [hemb_eq]
      have hmono := hπ.mono r hrFull _ hamp_full ((stage_le_0n_cf (S := S)).mp hrl)
      rw [hamp_fix] at hmono
      exact (stage_le_0n_cf (S := Sj)).mpr
        ((show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
          ∀ {x y}, P₁.Le x y ↔ P₂.Le x y from by rintro _ _ rfl _ _; exact Iff.rfl) hpeq_m
        |>.mp hmono)
    exact ⟨rc, ⟨hrc_G, hrcP⟩, hrc_le⟩
  · rintro ⟨r, ⟨hrG, hrP⟩, hrl⟩
    rw [hemb_eq] at hrl
    exact ⟨r, hrG, (stage_le_0n_cf (S := S)).mpr
      ((hle_j hrP hamp_j).mp ((stage_le_0n_cf (S := Sj)).mp hrl))⟩

set_option linter.longDeclaration false in
/-- `ElemExtAt` at a `cf(δ) = ω` limit cut `δ`, lifting a witness `(y, G_xy)`
from a cut `seq m₀` above the finitely many clashes between `q` and `gm.t`,
using `indGenAt_limit_cf_omega` and `elemUnique_of_towerRO`. -/
theorem elemExtAt_limit_cf_omega (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN : ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    (hmp_prev : ∀ m,
      ModelParams (stm m).stage (stm m).params gm ∧
      (∀ n, ((stm m).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
      (∀ n, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply ((stm m).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {V₀ : ZFSet.{u}}
    (hind_δ : IndGenAt S gm G₀ hG₀ V₀)
    (hseq_N : ∀ m, seq m ∈ gm.middleSubmodel)
    (hV₀_ind : ∀ m, IndGenAt (stm m).stage gm
      ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
      (isGeneric_congr_poset
        (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
        ((S.iters 0).projFilter_generic _
          ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀)
    (hV₀_ext : ∀ m, ElemExtAt (stm m).stage gm
      ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
      (isGeneric_congr_poset
        (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
        ((S.iters 0).projFilter_generic _
          ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀)
    (hR_δ : TowerRO S)
    (hq_lift : ∀ (n k : ℕ) (q : ZFSet.{u}),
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
            q ∈ G_xy) :
    ElemExtAt S gm G₀ hG₀ V₀ := by
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  have _ := h0_mem_δ; have _ := hlim; have _ := hcof
  intro n k q hqP hqN x hx hxd hxN hxV G_x hGx_m hGx_el hGx_mb hGx_ext hcomp E₀ hE₀M hE₀X hE₀c
  obtain ⟨m, hq_from_cut⟩ := hq_lift n k q hqP hqN x hx hxd hxN hxV G_x hGx_el hGx_mb hGx_ext hcomp
  obtain ⟨mp_m, hEmb0_m, hemb_app_m⟩ := hmp_prev m
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0)
  have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stm m).stage.iters n) (hseq m) (hres m n)
  have hpeq_nk := pair_stage_poset_eq_of_res (S.iters (n + k)) ((stm m).stage.iters (n + k))
    (hseq m) (hres m (n + k))
  let G₀m := (S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀
  have hG₀m : IsGeneric ((stm m).stage.iters 0).poset G₀m :=
    isGeneric_congr_poset hpeq_0
      ((S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)
  have hpow_m : powersetIn s.middle.carrier ((stm m).stage.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ := by
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (powersetIn_mem ((stm m).stage.iters 0).poset.P_mem) hpow_P0 fun z hz ↦ ?_
    obtain ⟨hzm, hzs⟩ := (mem_powersetIn ((stm m).stage.iters 0).poset.P_mem).mp hz
    exact (mem_powersetIn (S.iters 0).poset.P_mem).mpr
      ⟨hzm, fun p hp ↦ lift_stage_mem_P (S.iters 0) (hseq m) (hpeq_0.symm ▸ hzs hp)⟩
  -- Restrict `G_x` to `seq m` and identify with `hV₀_ind m`'s witness.
  let Gxm : Set ZFSet.{u} := { p | p ∈ G_x ∧ p ∈ ((S.iters n).stage (seq m) (hseq m)).poset.P }
  have hGxm_res := restrict_elemGeneric_top (S.iters n) (S.cccs n) (hseq m)
    hθM hθReg h1θ hEl (hpeq_n ▸ mp_m.iterP_mem n) (hpeq_n ▸ mp_m.iterLe_mem n)
    (mp.iterP_mem n) (mp.iterLe_mem n) (hseq_N m) hGx_el
  have hGxm_el : IsElemGeneric ((stm m).stage.iters n).poset N Gxm := hpeq_n ▸ hGxm_res
  have hGxm_mb : MatchesBase (stm m).stage n N x Gxm := fun a ha haN ↦
    (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid (seq m))⟩)).trans
      (hGx_mb a ha haN)
  have hGxm_ext : ExtendsElem (stm m).stage 0 n N G₀m Gxm :=
    restrict_extends_stage_cf (hseq m) (stm m).stage (hkinds m) (hres m)
      hθM hθReg h1θ hEl (hseq_N m) hG₀ hGx_el hGx_ext
  obtain ⟨Gxm', hGxm'_m, hGxm'_el, hGxm'_mb, hGxm'_ext⟩ :=
    hV₀_ind m n x hx hxd hxN hxV
  have hGxm'_ext' : ExtendsElem (stm m).stage 0 n N G₀m Gxm' :=
    fun p hpP hpN ↦ (hGxm'_ext p hpP hpN).trans
      (exists_congr fun w ↦ and_congr_right fun _ ↦ (stage_le_0n_cf (S := (stm m).stage)).symm)
  have hGxm_eq : Gxm = Gxm' :=
    elemUnique_of_towerRO mp_m (stm m).towerRO hpow_m hEmb0_m hemb_app_m hG₀m
      hx hxd hxN hGxm_el hGxm'_el hGxm_mb hGxm'_mb hGxm_ext hGxm'_ext'
  -- Cut `q` at `seq m` and apply `ElemExtAt` at stage `seq m`.
  have hsub_m := (S.iters (n + k)).ord.isTransitive (seq m) (hseq m)
  have hπnk := (S.iters (n + k)).hasProjection_cut ((S.iters (n + k)).stage (seq m) (hseq m)) hsub_m
  let qm := apply (PairIter.cutGraph (S.iters (n + k)) ((S.iters (n + k)).stage (seq m) (hseq m))) q
  have hqm_S : qm ∈ ((S.iters (n + k)).stage (seq m) (hseq m)).poset.P :=
    apply_mem_codomain hπnk.func hqP
  have hqm_N : qm ∈ N := cut_mem_elem (S.iters (n + k)) (hseq m) hθM hθReg h1θ hEl
    (hseq_N m) hqP hqN
  have hcomp_m : ∀ r ∈ Gxm, ((stm m).stage.iters (n + k)).poset.Compat
      (apply ((stm m).stage.emb n k).fn r) qm := by
    intro r ⟨hrG, hrP⟩
    have hemb_rk : apply ((stm m).stage.emb n k).fn r = apply (S.emb n k).fn r :=
      (apply_emb_stage_eq (S := S) (Sj := (stm m).stage) (hseq m) (hkinds m) (hres m)
        n k hrP).symm
    rw [hemb_rk]
    have h1 : apply (S.emb n k).fn r ∈ ((S.iters (n + k)).stage (seq m) (hseq m)).poset.P :=
      hemb_rk ▸ (hpeq_nk.symm ▸ ((stm m).stage.emb n k).apply_mem_P (hpeq_n ▸ hrP))
    have hq_le_qm : (S.iters (n + k)).poset.Le q qm := by
      obtain ⟨aq, haq, uq, huq, hqe⟩ := ZFSet.mem_prod.mp hqP
      simp only [qm, hqe, PairIter.apply_cutGraph _ _ hsub_m haq huq]
      exact pair_le_cut (S.iters (n + k)) hsub_m
        (TransitiveModel.trans (S.iters (n + k)).mem (hseq m))
        ((S.iters (n + k)).ord.mem (hseq m)) haq huq
    obtain ⟨w, hwP, hwr, hwq⟩ := hcomp r hrG
    exact hpeq_nk ▸ pair_stage_compat_of_compat (S.iters (n + k)) (hseq m) h1 hqm_S
      ⟨w, hwP, hwr, hwq.trans hq_le_qm⟩
  obtain ⟨y, hy, hyd, hyE, hyN, hyV, hdisj, Gxym, _, hGxym_el, hGxym_mb, hGxym_ext, hqm_in, _⟩ :=
    hV₀_ext m n k qm (hpeq_nk ▸ hqm_S) hqm_N x hx hxd hxN hxV Gxm (hGxm_eq ▸ hGxm'_m)
      hGxm_el hGxm_mb hGxm_ext hcomp_m E₀ hE₀M hE₀X hE₀c
  -- Apply `hind_δ` to `concatTuple n k x y`.
  have hxy_mem : concatTuple n k x y ∈ tuples s.middle.carrier c.X (zfNat (n + k)) := by
    let f : Fin (n + k) → ZFSet.{u} := fun r ↦
      if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))
    have hfX : ∀ r, f r ∈ c.X := fun r ↦ by
      dsimp only [f]; split_ifs with hlt
      · exact apply_mem_codomain ((mem_tuples (s.ground_sub c.mem_X)
          (zfNat_mem_omega n)).mp hx) (index_mem ⟨r.val, hlt⟩)
      · exact apply_mem_codomain ((mem_tuples (s.ground_sub c.mem_X)
          (zfNat_mem_omega k)).mp hy) (index_mem ⟨r.val - n, by omega⟩)
    exact (mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega (n + k))).mpr
      ⟨fun z hz ↦ by
        obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨index_mem i, hfX i⟩,
       fun i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        refine ⟨f j, mem_zfFinSeq_iff.mpr ⟨j, rfl⟩, fun w hw ↦ ?_⟩
        obtain ⟨j', he⟩ := mem_zfFinSeq_iff.mp hw
        obtain ⟨hje, rfl⟩ := ZFSet.pair_inj.mp he
        rw [Fin.ext (zfNat_injective hje.symm)]⟩
  have hxy_d : Distinct (zfNat (n + k)) (concatTuple n k x y) := by
    intro i hi j hj hij
    obtain ⟨i', rfl⟩ := index_cases hi
    obtain ⟨j', rfl⟩ := index_cases hj
    have hci : apply (concatTuple n k x y) (zfNat i'.val) =
        if i'.val < n then apply x (zfNat i'.val) else apply y (zfNat (i'.val - n)) :=
      tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) i'
    have hcj : apply (concatTuple n k x y) (zfNat j'.val) =
        if j'.val < n then apply x (zfNat j'.val) else apply y (zfNat (j'.val - n)) :=
      tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) j'
    rw [hci, hcj] at hij
    by_cases h1 : i'.val < n <;> by_cases h2 : j'.val < n
    · rw [ite_eq_left h1, ite_eq_left h2] at hij
      exact hxd _ (index_mem (⟨i'.val, h1⟩ : Fin n)) _ (index_mem (⟨j'.val, h2⟩ : Fin n)) hij
    · rw [ite_eq_left h1, ite_eq_right h2] at hij
      exact (hdisj _ (index_mem (⟨i'.val, h1⟩ : Fin n)) _
        (index_mem (⟨j'.val - n, by omega⟩ : Fin k)) hij).elim
    · rw [ite_eq_right h1, ite_eq_left h2] at hij
      exact (hdisj _ (index_mem (⟨j'.val, h2⟩ : Fin n)) _
        (index_mem (⟨i'.val - n, by omega⟩ : Fin k)) hij.symm).elim
    · rw [ite_eq_right h1, ite_eq_right h2] at hij
      have heq := hyd _ (index_mem (⟨i'.val - n, by omega⟩ : Fin k)) _
        (index_mem (⟨j'.val - n, by omega⟩ : Fin k)) hij
      exact congrArg zfNat (by have := zfNat_injective heq; dsimp only at this; omega)
  have hxy_N : CaptureVertices.Avoids (zfNat (n + k)) (concatTuple n k x y) N := by
    intro i hi; obtain ⟨i', rfl⟩ := index_cases hi
    have hci : apply (concatTuple n k x y) (zfNat i'.val) =
        if i'.val < n then apply x (zfNat i'.val) else apply y (zfNat (i'.val - n)) :=
      tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) i'
    rw [hci]; split_ifs with hlt
    · exact hxN _ (index_mem (⟨i'.val, hlt⟩ : Fin n))
    · exact hyN _ (index_mem (⟨i'.val - n, by omega⟩ : Fin k))
  have hxy_V : CaptureVertices.Avoids (zfNat (n + k)) (concatTuple n k x y) V₀ := by
    intro i hi; obtain ⟨i', rfl⟩ := index_cases hi
    have hci : apply (concatTuple n k x y) (zfNat i'.val) =
        if i'.val < n then apply x (zfNat i'.val) else apply y (zfNat (i'.val - n)) :=
      tuple_apply (f := fun r : Fin (n + k) ↦
        if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) i'
    rw [hci]; split_ifs with hlt
    · exact hxV _ (index_mem (⟨i'.val, hlt⟩ : Fin n))
    · exact hyV _ (index_mem (⟨i'.val - n, by omega⟩ : Fin k))
  obtain ⟨G_xy, hGxy_m, hGxy_el, hGxy_mb, hGxy_ext⟩ :=
    hind_δ (n + k) (concatTuple n k x y) hxy_mem hxy_d hxy_N hxy_V
  have hGxy_ext' : ExtendsElem S 0 (n + k) N G₀ G_xy :=
    fun p hpP hpN ↦ (hGxy_ext p hpP hpN).trans
      (exists_congr fun w ↦ and_congr_right fun _ ↦ (stage_le_0n_cf (S := S)).symm)
  -- Identify `G_xy ↾ seq m` with `Gxym` via `elemUnique_of_towerRO` to get `q ∈ G_xy`.
  have hqm_Gxy : qm ∈ G_xy := by
    have hres_xy := restrict_elemGeneric_top (S.iters (n + k)) (S.cccs (n + k)) (hseq m)
      hθM hθReg h1θ hEl (hpeq_nk ▸ mp_m.iterP_mem (n + k)) (hpeq_nk ▸ mp_m.iterLe_mem (n + k))
      (mp.iterP_mem (n + k)) (mp.iterLe_mem (n + k)) (hseq_N m) hGxy_el
    let Gxym' : Set ZFSet.{u} :=
      { p | p ∈ G_xy ∧ p ∈ ((S.iters (n + k)).stage (seq m) (hseq m)).poset.P }
    have hGxym'_el : IsElemGeneric ((stm m).stage.iters (n + k)).poset N Gxym' := hpeq_nk ▸ hres_xy
    have hGxym'_mb : MatchesBase (stm m).stage (n + k) N (concatTuple n k x y) Gxym' :=
      fun a ha haN ↦ (and_iff_left (ZFSet.pair_mem_prod.mpr
        ⟨ha, mem_pool.mpr (s.base.empty_valid (seq m))⟩)).trans (hGxy_mb a ha haN)
    have hGxym'_ext : ExtendsElem (stm m).stage 0 (n + k) N G₀m Gxym' :=
      restrict_extends_stage_cf (hseq m) (stm m).stage (hkinds m) (hres m)
        hθM hθReg h1θ hEl (hseq_N m) hG₀ hGxy_el hGxy_ext'
    have hEq := elemUnique_of_towerRO mp_m (stm m).towerRO hpow_m hEmb0_m hemb_app_m hG₀m
      hxy_mem hxy_d hxy_N hGxym'_el hGxym_el hGxym'_mb hGxym_mb hGxym'_ext hGxym_ext
    have hq_in : qm ∈ Gxym' := hEq ▸ hqm_in
    exact hq_in.1
  have hqGxy : q ∈ G_xy :=
    hq_from_cut y hy hyd hyN hyV hdisj G_xy hGxy_el hGxy_mb hGxy_ext' hqm_Gxy
  -- Deduce `ExtendsElem S n k N G_x G_xy` via pullback + `elemUnique_of_towerRO`.
  have hext_nk : ExtendsElem S n k N G_x G_xy := by
    let H : Set ZFSet.{u} :=
      { p | p ∈ (S.iters n).poset.P ∧ p ∈ N ∧
        ∃ r ∈ G_xy, (S.iters (n + k)).poset.Le r (apply (S.emb n k).fn p) }
    have hH_el : IsElemGeneric (S.iters n).poset N H :=
      elemGeneric_pullback_completeEmbed (S.emb n k) (S.cccs n) hθM hθReg h1θ hEl
        (mp.iterP_mem n) (mp.iterLe_mem n) (iter_one_mem_elem mp n)
        (mp.iterP_mem (n + k)) (mp.iterLe_mem (n + k)) (hEmbN n k) hGxy_el
    have hH_mb : MatchesBase S n N x H := fun a ha haN ↦ by
      have hp0 : ZFSet.pair a ∅ ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩
      have hp0N : ZFSet.pair a ∅ ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N
      have ha'P : apply (padRightEmbedLift s c n k).fn a ∈ (extraZeroLift s c (n + k)).P :=
        (padRightEmbedLift s c n k).apply_mem_P ha
      have hpair_eq := apply_emb_empty_guide S n k ha
      have hpairN : ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅ ∈ N := by
        rw [← hpair_eq]
        have hH := heredCardLtIn_isTransitive hθM hθReg.1
        have hfm := HThetaFormula.mem
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)) (HThetaTerm.var 2)
        obtain ⟨y', hy'N, hpy'⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
          (l := [ZFSet.pair a ∅, (S.emb n k).fn])
          (by intro w hw; rcases List.mem_cons.mp hw with rfl | hw
              · exact hp0N
              · exact (List.mem_singleton.mp hw) ▸ hEmbN n k)
          ⟨(S.iters (n + k)).poset.P, mp.iterP_mem (n + k)⟩
          ⟨apply (S.emb n k).fn (ZFSet.pair a ∅),
            hH _ (hEl.1 (mp.iterP_mem (n + k))) ((S.emb n k).apply_mem_P hp0),
            pair_apply_mem (isFunction_of_isFunc (S.emb n k).isFunc)
              ((dom_eq_of_isFunc (S.emb n k).isFunc).symm ▸ hp0)⟩
        exact (apply_eq_of_mem (isFunction_of_isFunc (S.emb n k).isFunc) hpy') ▸ hy'N
      have ha'N : apply (padRightEmbedLift s c n k).fn a ∈ N :=
        (elemSubmodel_pair_proj_mem hθM hθReg hEl hpairN).1
      have hiff_xy : ZFSet.pair a ∅ ∈ H ↔
          ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅ ∈ G_xy := by
        change (ZFSet.pair a ∅ ∈ (S.iters n).poset.P ∧ ZFSet.pair a ∅ ∈ N ∧
          ∃ r ∈ G_xy, (S.iters (n + k)).poset.Le r (apply (S.emb n k).fn (ZFSet.pair a ∅))) ↔ _
        rw [hpair_eq]
        refine (and_iff_right hp0).trans ((and_iff_right hp0N).trans ⟨?_, fun hg ↦
          ⟨_, hg, (S.iters (n + k)).poset.le_refl _ (hGxy_el.subset _ hg).1⟩⟩)
        rintro ⟨r, hrG, hrl⟩
        exact hGxy_el.upward hrG (ZFSet.pair_mem_prod.mpr
          ⟨ha'P, mem_pool.mpr (s.base.empty_valid δ)⟩) hpairN hrl
      exact hiff_xy.trans ((hGxy_mb _ ha'P ha'N).trans
        (on_padRight_concatTuple_iff (W := s.middle.carrier) ha))
    have hH_ext : ExtendsElem S 0 n N G₀ H := by
      intro p hpP hpN
      have hcomm : apply (S.emb 0 (n + k)).fn p =
          apply (S.emb n k).fn (apply (S.emb 0 n).fn p) := by
        have h := S.emb_comm 0 n k hpP
        have aux : ∀ r (_ : r = 0 + n),
            apply (S.emb 0 (n + k)).fn p = apply (S.emb r k).fn (apply (S.emb 0 n).fn p) := by
          rintro _ rfl; exact h
        exact aux n (Nat.zero_add n).symm
      have hamp_P := stage_emb0_mem_P_cf (n := n) hpP
      have hamp_N := hemb_appN n p hpP hpN
      refine (hGxy_ext p hpP hpN).trans ⟨?_, ?_⟩
      · rintro ⟨r, hrG, hrl⟩
        rw [hcomm] at hrl
        exact ⟨apply (S.emb 0 n).fn p, ⟨hamp_P, hamp_N, r, hrG, hrl⟩,
          (stage_le_0n_cf (S := S)).mpr ((S.iters n).poset.le_refl _ hamp_P)⟩
      · rintro ⟨w, ⟨hwP, _, r, hrG, hrl⟩, hwp⟩
        refine ⟨r, hrG, (S.iters (n + k)).poset.le_trans hrl ?_⟩
        rw [hcomm]
        exact (S.emb n k).mono w hwP _ hamp_P ((stage_le_0n_cf (S := S)).mp hwp)
    have hEq := elemUnique_of_towerRO mp hR_δ hpow_P0 (hEmbN 0) hemb_appN hG₀
      hx hxd hxN hGx_el hH_el hGx_mb hH_mb hGx_ext hH_ext
    intro p hpP hpN
    have : p ∈ G_x ↔ p ∈ H := by rw [hEq]
    exact this.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hpP, hpN, h⟩⟩
  exact ⟨y, hy, hyd, hyE, hyN, hyV, hdisj,
    G_xy, hGxy_m, hGxy_el, hGxy_mb, hGxy_ext', hqGxy, hext_nk⟩

end TopologyByExample.Forcing.CaptureWideModels
