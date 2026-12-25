/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideHooksPrepCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.PairLimitReduction

/-!
# Concrete `LimitFusionWitness` for `hmeet` and `hq_lift` at `cf(δ) = ω`

Packages `PairLimitReduction.reduction_pres_cf_omega`,
`LimitStat2.dense_hit_of_clashes_cf_omega` (`meet_of_clashes_cf_omega_id`), and
`LimitCutProofs.exists_cut_above_clashes` / `compat_of_prefix_compat` to
discharge `hmeet` and `hq_lift` in `RecChainInvariant` /
`IndExtState.limit_cf_omega_done`:

1. `LimitFusionWitness`: concrete bundle of `PairIter` fusion/reduction data
   for `S.iters n` along a cofinal monotone sequence `seq : ℕ → δ`
   (`h0`, `hlim`, `hstep`, `hcof`, `mix : PairMixing (S.iters n)`, `hSafe`,
   `hAnswers`, `hmono`, `hincompat_ih`, `hred_ih`).
2. `LimitFusionWitness.reduction_pres`: applies
   `PairIter.reduction_pres_cf_omega` to `S.iters n` with `idCompleteEmbed`.
3. `LimitFusionWitness.meet_of_clashes`: proves the maximal-antichain meeting
   step via `meet_of_clashes_cf_omega_id` (`LimitStat2.dense_hit_of_clashes_cf_omega`).
4. `hq_lift_of_matches_thread`: proves `hq_lift` for general unbounded-domain
   `q = (a, u) ∈ (S.iters (n + k)).poset.P ∩ gm.middleSubmodel` by taking a
   cut `seq m` above the finitely many guide clashes between `u` and `gm.t`
   (`exists_cut_above_clashes`), inferring full compatibility with every
   condition in `G_xy` agreeing with `gm.t` on `δ \ seq m`
   (`compat_of_prefix_compat`), and hitting the dense decision set `D_q ∈ N`!
5. `hq_lift_of_bounded_or_thread`: unifies `hq_lift_of_bounded_support` and
   `hq_lift_of_matches_thread`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta
open PairIter
open Tools (HThetaFormula HThetaTerm)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Concrete `LimitFusionWitness` for `S.iters n` -/

/-- Concrete `PairIter` fusion/reduction witness along a cofinal monotone
sequence `seq : ℕ → δ`, bundling exactly what `PairLimitReduction.reduction_pres_cf_omega`
and `LimitStat2.dense_hit_of_clashes_cf_omega` need for `S.iters n`. -/
structure LimitFusionWitness (S : RemapStageData s c P_tag δ) (n : ℕ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ) : Prop where
  /-- `δ` is nonempty. -/
  h0 : (∅ : ZFSet.{u}) ∈ δ
  /-- `δ` is a limit ordinal. -/
  hlim : ∀ j ∈ δ, insert j j ∈ δ
  /-- `seq` is monotone. -/
  hstep : ∀ m, seq m ⊆ seq (m + 1)
  /-- `seq` is cofinal in `δ`. -/
  hcof : ∀ j ∈ δ, ∃ m : ℕ, j ∈ seq m
  /-- Internalized cofinal countable subset `Z ⊆ δ` in `s.middle.carrier`. -/
  hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
    ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z
  /-- `PairMixing` on `S.iters n`. -/
  mix : PairMixing (S.iters n)
  /-- Safety of `S.iters n`. -/
  hSafeK : (S.iters n).Safe
  /-- Safety of every proper stage of `S.iters n`. -/
  hSafe : ∀ j, ∀ hj : j ∈ δ, ((S.iters n).stage j hj).Safe
  /-- Pure `Answers` between earlier segments. -/
  hAnswers : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) k,
    k ⊆ j → Answers J ((S.iters n).stage j hj)

/-- Apply `PairIter.reduction_pres_cf_omega` directly to `S.iters n`
(with `idCompleteEmbed`). -/
theorem LimitFusionWitness.reduction_pres {S : RemapStageData s c P_tag δ} {n : ℕ}
    {seq : ℕ → ZFSet.{u}} {hseq : ∀ m, seq m ∈ δ}
    (W : LimitFusionWitness S n seq hseq) :
    let emb := idCompleteEmbed (extraZeroLift s c n)
    ∀ y ∈ (S.iters n).poset.P, ∃ x ∈ (S.iters n).poset.P,
      ∀ z ∈ (S.iters n).poset.P, (S.iters n).poset.Le z x →
        (S.iters n).poset.Compat (apply (padGraph (S.iters n) (S.iters n) emb.fn) z) y := by
  let emb := idCompleteEmbed (extraZeroLift s c n)
  exact PairIter.reduction_pres_cf_omega (S.iters n) (S.iters n) emb
    W.mix W.hSafeK W.hSafe W.hAnswers (S.cccs n) W.h0 W.hlim W.hZ
    (fun j _ a ha u e e' ht ↦ by rwa [apply_idCompleteEmbed (extraZeroLift s c n) ha])
    (fun j hj x hx y hy hnc ⟨z, hz, hzx, hzy⟩ ↦ hnc ⟨z, hz, by
      have hfx : apply (padGraph ((S.iters n).stage j hj) ((S.iters n).stage j hj) emb.fn) x =
          x := by
        obtain ⟨ax, hax, ux, hux, rfl⟩ := ZFSet.mem_prod.mp hx
        rw [apply_padGraph _ _ emb hax hux, apply_idCompleteEmbed _ hax]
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

/-- Meet a maximal antichain `A` of `(S.iters n).poset` below `(a₁, u₁)` via
`meet_of_clashes_cf_omega_id` (`LimitStat2.dense_hit_of_clashes_cf_omega`). -/
theorem LimitFusionWitness.meet_of_clashes {S : RemapStageData s c P_tag δ} {n : ℕ}
    {seq : ℕ → ZFSet.{u}} {hseq : ∀ m, seq m ∈ δ}
    (W : LimitFusionWitness S n seq hseq)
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
      ∃ w ∈ A, (S.iters n).poset.Le p_fin w :=
  meet_of_clashes_cf_omega_id S n W.h0 W.hlim seq hseq W.hstep W.hcof
    hA_sub ha₁ hu₁ hrank_at hs_pat hdom_u

/-! ### 2. General unbounded-domain `hq_lift` from `exists_cut_above_clashes` -/

/-- For any general unbounded-domain condition `q = (a, u) ∈ (S.iters (n + k)).poset.P ∩ N`,
find a cut `seq m` above the finitely many guide clashes between `u` and `gm.t`
(`exists_cut_above_clashes`). Then for ANY `N`-generic `G_xy` whose members agree
in guide with `gm.t` on `δ \ seq m`, `cut q (seq m) ∈ G_xy` implies `q ∈ G_xy`
(via `compat_of_prefix_compat` and the dense decision set `D_q ∈ N`)! -/
theorem hq_lift_of_matches_thread {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hstep : ∀ m, seq m ⊆ seq (m + 1))
    (hcof : ∀ j ∈ δ, ∃ m : ℕ, j ∈ seq m)
    {n k : ℕ} {q : ZFSet.{u}}
    (hqP : q ∈ (S.iters (n + k)).poset.P) (hqN : q ∈ gm.middleSubmodel)
    (hdom_q : ∃ a u, q = ZFSet.pair a u ∧ dom (guide u s.base.indices) ⊆ dom gm.t) :
    ∃ m : ℕ, ∀ (G_xy : Set ZFSet.{u}),
      IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy →
      (∀ b v, ZFSet.pair b v ∈ G_xy →
        ∀ l y₁ y₂, l ∉ seq m →
          ZFSet.pair l y₁ ∈ guide v s.base.indices →
          ZFSet.pair l y₂ ∈ gm.t → y₁ = y₂) →
      apply (PairIter.cutGraph (S.iters (n + k))
        ((S.iters (n + k)).stage (seq m) (hseq m))) q ∈ G_xy →
      q ∈ G_xy := by
  let I := S.iters (n + k)
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨a, u, rfl, hdom_u⟩ := hdom_q
  obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hqP
  have huv := mem_pool.mp hu
  have ht_pos : gm.t ∈ (s.base.sys.poset s.base.sys.coords).P :=
    (threads_P s.generic).symm ▸ gm.t_mem_anchors
  have ht_mem := (System.mem_poset.mp ht_pos).1
  have hfin : (clashes (guide u s.base.indices) gm.t).Finite :=
    s.base.sys.coherent huv.pattern ht_mem
  have hsub : ∀ l ∈ clashes (guide u s.base.indices) gm.t, l ∈ δ := by
    rintro l ⟨x, _, hlx, _, _⟩
    exact huv.bound (Filling.pair_mem_pairSep.mp hlx).1
  have hbound : ∀ (T : Set ZFSet.{u}), T.Finite → (∀ l ∈ T, l ∈ δ) →
      ∃ m : ℕ, ∀ l ∈ T, l ∈ seq m := by
    intro T hT
    induction T, hT using Set.Finite.induction_on with
    | empty => intro _; exact ⟨0, fun _ h ↦ h.elim⟩
    | @insert x s' _ _ ih =>
      intro hs
      obtain ⟨m₁, h1⟩ := ih fun l hl ↦ hs l (.inr hl)
      obtain ⟨m₂, h2⟩ := hcof x (hs x (.inl rfl))
      have hmono_seq : ∀ {p₁ p₂ : ℕ}, p₁ ≤ p₂ → seq p₁ ⊆ seq p₂ := by
        intro p₁ p₂ hle
        induction p₂, hle using Nat.le_induction with
        | base => exact fun _ h ↦ h
        | succ p₂ _ ih' => exact fun z hz ↦ hstep p₂ (ih' hz)
      refine ⟨max m₁ m₂, fun l hl ↦ ?_⟩
      rcases hl with rfl | hls
      · exact hmono_seq (Nat.le_max_right m₁ m₂) h2
      · exact hmono_seq (Nat.le_max_left m₁ m₂) (h1 l hls)
  obtain ⟨m, hm⟩ := hbound _ hfin hsub
  have _ := h0; have _ := hlim
  refine ⟨m, fun G_xy hG_el hagree_t hcut_mem ↦ ?_⟩
  have hsub_m := I.ord.isTransitive (seq m) (hseq m)
  have hπ := I.hasProjection_cut (I.stage (seq m) (hseq m)) hsub_m
  -- Build the dense decision set `D_q := { w ∈ I.P | w ≤ q ∨ ¬ Compat w q } ∈ N`.
  let D_q := ZFSet.sep (fun w ↦ I.poset.Le w (ZFSet.pair a u) ∨
      ¬ I.poset.Compat w (ZFSet.pair a u)) I.poset.P
  have hDq_m : D_q ∈ s.middle.carrier := by
    have _ : ZFSet.pair a u ∈ s.middle.carrier := TransitiveModel.trans I.poset.P_mem hqP
    exact sep_mem_of_definable
      (by zfdef [CapturePatterns.le_def I.poset, compat_def I.poset]) I.poset.P_mem
  have hDq_H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDq_m
    (hEl.1 (mp.iterP_mem (n + k))) ZFSet.sep_subset
  have hDq_N : D_q ∈ N := by
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        ((HThetaFormula.mem
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 4))
            (HThetaTerm.var 3)).or
          (HThetaFormula.not (HThetaFormula.ex
            ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
              ((HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                  (HThetaTerm.var 4)).and
                (HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 5))
                  (HThetaTerm.var 4)))))))))
    obtain ⟨D', hD'N, hD'R⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [I.poset.P, I.poset.le, ZFSet.pair a u])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact mp.iterP_mem (n + k)
          · exact mp.iterLe_mem (n + k)
          · exact hqN)
      ⟨I.poset.P, mp.iterP_mem (n + k)⟩
      ⟨D_q, hDq_H, fun w _ ↦ by
        dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr_right (not_congr ?_)
        exact ⟨fun ⟨z, hz, h1, h2⟩ ↦ ⟨z, hH _ (hEl.1 (mp.iterP_mem (n + k))) hz, hz, h1, h2⟩,
               fun ⟨z, _, hz, h1, h2⟩ ↦ ⟨z, hz, h1, h2⟩⟩⟩
    have hEq : D' = D_q := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ heredCardLtIn s.middle.carrier θ
      · have h := hD'R w hw; dsimp only [envCons, envOfList] at h
        rw [h, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr_right (not_congr ?_)
        exact ⟨fun ⟨z, _, hz, h1, h2⟩ ↦ ⟨z, hz, h1, h2⟩,
               fun ⟨z, hz, h1, h2⟩ ↦ ⟨z, hH _ (hEl.1 (mp.iterP_mem (n + k))) hz, hz, h1, h2⟩⟩
      · exact ⟨fun h ↦ (hw (hH _ (hEl.1 hD'N) h)).elim,
          fun h ↦ (hw (hH _ hDq_H h)).elim⟩
    exact hEq ▸ hD'N
  have hDq_dense : I.poset.IsDense D_q := fun w hw ↦ by
    by_cases hc : I.poset.Compat w (ZFSet.pair a u)
    · obtain ⟨z, hz, hzw, hzq⟩ := hc
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl hzq⟩, hzw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr hc⟩, I.poset.le_refl w hw⟩
  obtain ⟨w, hwG, hwD⟩ := hG_el.meets_dense D_q hDq_N hDq_dense
  rcases (ZFSet.mem_sep.mp hwD).2 with hwq | hnc
  · exact hG_el.upward hwG hqP hqN hwq
  · exfalso
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG_el.subset w hwG).1
    have hvv := mem_pool.mp hv
    obtain ⟨z, hzG, hzw, hzc⟩ := hG_el.directed hwG hcut_mem
    have hcz_eq : apply (PairIter.cutGraph I (I.stage (seq m) (hseq m))) (ZFSet.pair a u) =
        ZFSet.pair a (restrict u (seq m)) :=
      PairIter.apply_cutGraph I (I.stage (seq m) (hseq m)) hsub_m ha hu
    have hcomp_m : (I.stage (seq m) (hseq m)).poset.Compat
        (ZFSet.pair b (restrict v (seq m))) (ZFSet.pair a (restrict u (seq m))) := by
      have hzP := (hG_el.subset z hzG).1
      have hcz_P : ZFSet.pair a (restrict u (seq m)) ∈ I.poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
          ((huv.cut (TransitiveModel.trans I.mem (hseq m))).mono hsub_m)⟩
      have hcz := hπ.mono z hzP _ hcz_P (hcz_eq ▸ hzc)
      have hwm := hπ.mono z hzP _ (hG_el.subset _ hwG).1 hzw
      obtain ⟨bz, hbz, vz, hvz, hze⟩ := ZFSet.mem_prod.mp hzP
      rw [hze, PairIter.apply_cutGraph I (I.stage (seq m) (hseq m)) hsub_m hbz hvz,
          PairIter.apply_cutGraph I (I.stage (seq m) (hseq m)) hsub_m hb hv] at hwm
      rw [hze, PairIter.apply_cutGraph I (I.stage (seq m) (hseq m)) hsub_m hbz hvz,
          PairIter.apply_cutGraph I (I.stage (seq m) (hseq m)) hsub_m ha
            (mem_pool.mpr ((huv.cut (TransitiveModel.trans I.mem (hseq m))).mono hsub_m))] at hcz
      have hres_id : restrict (restrict u (seq m)) (seq m) = restrict u (seq m) := by
        ext p; simp only [mem_restrict]
        exact ⟨And.left, fun h ↦ ⟨h, h.2⟩⟩
      rw [hres_id] at hcz
      exact ⟨ZFSet.pair bz (restrict vz (seq m)),
        ZFSet.pair_mem_prod.mpr ⟨hbz, mem_pool.mpr ((mem_pool.mp hvz).cut
          (TransitiveModel.trans I.mem (hseq m)))⟩, hwm, hcz⟩
    have hagree : ∀ l x₁ x₂, l ∉ seq m →
        ZFSet.pair l x₁ ∈ guide v s.base.indices →
        ZFSet.pair l x₂ ∈ guide u s.base.indices → x₁ = x₂ := by
      intro l x₁ x₂ hln h1 h2
      have hlu : l ∈ dom gm.t := hdom_u (mem_dom.mpr ⟨x₂, h2⟩)
      obtain ⟨y', hy'⟩ := mem_dom.mp hlu
      have hy_eq : x₂ = y' := by
        by_contra hne
        exact hln (hm l ⟨x₂, y', h2, hy', hne⟩)
      rw [hy_eq]
      exact hagree_t b v hwG l x₁ y' hln h1 hy'
    exact hnc (I.compat_of_prefix_compat (hseq m) hb ha hvv huv hagree hcomp_m)

/-- Unified `hq_lift` dispatcher combining `hq_lift_of_bounded_support` (when
`dom u ⊆ seq m` already) and `hq_lift_of_matches_thread` (for general
unbounded-domain `q ∈ N` with `dom (guide u) ⊆ dom gm.t`). -/
theorem hq_lift_of_bounded_or_thread {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hstep : ∀ m, seq m ⊆ seq (m + 1))
    (hcof : ∀ j ∈ δ, ∃ m : ℕ, j ∈ seq m)
    {n k : ℕ} {q : ZFSet.{u}}
    (hqP : q ∈ (S.iters (n + k)).poset.P) (hqN : q ∈ gm.middleSubmodel)
    (hcase : (∃ m : ℕ, ∃ a u, q = ZFSet.pair a u ∧ dom u ⊆ seq m) ∨
      (∃ a u, q = ZFSet.pair a u ∧ dom (guide u s.base.indices) ⊆ dom gm.t)) :
    ∃ m : ℕ, ∀ (G_xy : Set ZFSet.{u}),
      IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy →
      (∀ b v, ZFSet.pair b v ∈ G_xy →
        ∀ l y₁ y₂, l ∉ seq m →
          ZFSet.pair l y₁ ∈ guide v s.base.indices →
          ZFSet.pair l y₂ ∈ gm.t → y₁ = y₂) →
      apply (PairIter.cutGraph (S.iters (n + k))
        ((S.iters (n + k)).stage (seq m) (hseq m))) q ∈ G_xy →
      q ∈ G_xy := by
  rcases hcase with hb | hd
  · obtain ⟨m, hm⟩ := hq_lift_of_bounded_support S seq hseq hqP hb
    exact ⟨m, fun G_xy _ _ h ↦ hm G_xy h⟩
  · exact hq_lift_of_matches_thread mp h0 hlim seq hseq hstep hcof hqP hqN hd

end TopologyByExample.Forcing.CaptureWideModels
