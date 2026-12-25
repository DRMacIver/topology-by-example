/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanFinal

/-!
# Final assembly of `IndExtState.step_fan`

Completes the Case 1 Laver-fan (`L`) successor step on `IndExtState` on top of
the green committed `IndExtFanFinal.lean`:

1. `fanReadSet_exists` and `code_imp_of_nonpos`.
2. `coupleFanFilter_isElemGeneric`.
3. Shared definability and `HThetaFormula` helpers reused by `IndExtFanMain.lean`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta elem_sep_mem_of_HTheta_def
  normElemFn dom_mem_heredCardLtIn_h)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Countable reading set, `fan_winning_tree_hit_pos`, and `coupleFanFilter_isElemGeneric` -/

/-- Helper: extract both coordinates of a Kuratowski pair in a transitive model. -/
theorem pair_mem_coords_fa {W : Set ZFSet.{u}} [TransitiveModel W]
    {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ W) : a ∈ W ∧ b ∈ W :=
  ⟨TransitiveModel.trans (TransitiveModel.trans h (ZFSet.mem_pair.mpr (.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans h (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- Helper: `finSeqs ZFSet.omega ∈ N` for `N ≺ H(θ)^W` with `∅, ω ∈ N`. -/
theorem finSeqs_mem_N_fa {W : Set ZFSet.{u}} [TransitiveModel W]
    {θ N : ZFSet.{u}} (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn W θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hωN : ZFSet.omega.{u} ∈ N) :
    finSeqs ZFSet.omega.{u} ∈ N := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 hωN)
  have hfn : HThetaFormula W θ fun ρ ↦ ZFSet.IsFunc (ρ 0) (ρ 3) (ρ 1) := by
    have hs : HThetaFormula W θ fun ρ ↦
        ∀ p ∈ ρ 1, ∃ a ∈ ρ 0, ∃ b ∈ ρ 3, p = ZFSet.pair a b :=
      (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).imp
        (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
          (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 6)).and
            (HThetaFormula.eq (HThetaTerm.var 2)
              (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))))))))).of_iff
        fun ρ hρ ↦ ⟨fun h p hp ↦ by
            obtain ⟨a, _, ha, b, _, hb, he⟩ := h p (hH _ (hρ 1) hp) hp
            exact ⟨a, ha, b, hb, he⟩,
          fun h p _ hp ↦ let ⟨a, ha, b, hb, he⟩ := h p hp
            ⟨a, hH _ (hρ 0) ha, ha, b, hH _ (hρ 3) hb, hb, he⟩⟩
    have hu : HThetaFormula W θ fun ρ ↦
        ∀ a ∈ ρ 0, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 1 ∧
          ∀ b' ∈ ρ 3, ZFSet.pair a b' ∈ ρ 1 → b' = b :=
      (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).imp
        (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 5)).and
          ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
              (HThetaTerm.var 3)).and
           (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 6)).imp
              ((HThetaFormula.mem
                  (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0))
                  (HThetaTerm.var 4)).imp
               (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 1)))))))))).of_iff
        fun ρ hρ ↦ ⟨fun h a ha ↦ by
            obtain ⟨b, _, hb, hm, hh⟩ := h a (hH _ (hρ 0) ha) ha
            exact ⟨b, hb, hm, fun b' hb' hm' ↦ hh b' (hH _ (hρ 3) hb') hb' hm'⟩,
          fun h a _ ha ↦ let ⟨b, hb, hm, hh⟩ := h a ha
            ⟨b, hH _ (hρ 3) hb, hb, hm, fun b' _ hb' hm' ↦ hh b' hb' hm'⟩⟩
    exact (hs.and hu).of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦
        ⟨fun p hp ↦ let ⟨a, ha, b, hb, e⟩ := h1 p hp; e ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
         fun a ha ↦ let ⟨b, hb, hm, hh⟩ := h2 a ha
           ⟨b, hm, fun b' hm' ↦ hh b' (by
             obtain ⟨a', _, b'', hb'', e⟩ := h1 _ hm'
             obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e; exact hb'') hm'⟩⟩,
      fun h ↦ ⟨fun p hp ↦ let ⟨a, ha, b, hb, e⟩ := ZFSet.mem_prod.mp (h.1 hp)
          ⟨a, ha, b, hb, e⟩,
        fun a ha ↦ let ⟨b, hm, hh⟩ := h.2 a ha
          ⟨b, (ZFSet.pair_mem_prod.mp (h.1 hm)).2, hm, fun b' _ hm' ↦ hh b' hm'⟩⟩⟩
  have hfm : HThetaFormula W θ fun ρ ↦
      ∀ t ∈ heredCardLtIn W θ, t ∈ ρ 0 ↔ ∃ n ∈ ρ 1, ZFSet.IsFunc n (ρ 1) t :=
    (HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
        (hfn.reindex fun | 0 => 0 | 1 => 1 | _ => 3))))).of_iff
      fun ρ hρ ↦ forall_congr' fun t ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl <| by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨n, _, hn, hf⟩ ↦ ⟨n, hn, hf⟩, fun ⟨n, hn, hf⟩ ↦ ⟨n, hH _ (hρ 1) hn, hn, hf⟩⟩
  obtain ⟨fs, hfsN, hfsR⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hfm
    (l := [ZFSet.omega.{u}]) (by simp [hωN]) ⟨∅, h0N⟩
    ⟨finSeqs ZFSet.omega.{u}, hfsH, fun t _ ↦ by simpa using mem_finSeqs⟩
  have heq : fs = finSeqs ZFSet.omega.{u} := ZFSet.ext fun t ↦ by
    by_cases ht : t ∈ heredCardLtIn W θ
    · exact (hfsR t ht).trans mem_finSeqs.symm
    · exact ⟨fun h ↦ (ht (hH _ (hEl.1 hfsN) h)).elim, fun h ↦ (ht (hH _ hfsH h)).elim⟩
  exact heq ▸ hfsN

/-- Helper: `tuple (S'.iters n).poset` projection condition in `B`. -/
def InFanReadSet (S : RemapStageData s c P_tag δ) (X : ℕ → ZFSet.{u})
    (n : ℕ) (𝒜 q : ZFSet.{u}) : Prop :=
  (∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧ q = ZFSet.pair b (restrict u δ)) ∨
  (∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧ δ ∈ dom u ∧
    ∃ t ∈ finSeqs ZFSet.omega.{u},
      ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one q) ∈ apply (X n) (apply u δ))

set_option linter.longDeclaration false in
/-- The countable reading set `B ⊆ Pₙ.P` lies in `M`, is countable in `M`, and lies in `N`. -/
theorem fanReadSet_exists
    {S : RemapStageData s c P_tag δ} {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ) {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ k, CaptureIteration.Table (normPoset (S.iters k).poset) m (U k) (X k) true)
    (hXN : ∀ k, X k ∈ gm.middleSubmodel)
    {n : ℕ} {𝒜 : ZFSet.{u}} (h𝒜N : 𝒜 ∈ gm.middleSubmodel)
    (h𝒜max : (S'.iters n).poset.IsMaxAntichain 𝒜)
    (h𝒜cnt : IsCountableIn s.middle.carrier 𝒜) :
    let B := ZFSet.sep (InFanReadSet S X n 𝒜) (S.iters n).poset.P
    B ∈ gm.middleSubmodel ∧ B ⊆ (S.iters n).poset.P ∧ IsCountableIn s.middle.carrier B := by
  let M := s.middle.carrier
  let N := gm.middleSubmodel
  let Pₙ := (S.iters n).poset
  let PNₙ := normPoset Pₙ
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix0 := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix0.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have hδM : δ ∈ M := s.middle.model.trans s.base.sys.coords hδ
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨δ, hδN⟩
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨δ, hδN⟩
  have h1_nN : Pₙ.one ∈ N := iter_one_mem_elem mp n
  have h1_nM : Pₙ.one ∈ M := s.middle.model.trans Pₙ.P_mem Pₙ.one_mem_P
  have h𝒜M : 𝒜 ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h𝒜N)).1
  have hfsM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_N_fa hθM hθReg hωθ hEl h0N hωN
  have hck_d : Definable2 M fun ck t ↦ ck = check ∅ t :=
    (definable2_check (M := M) (empty_mem M)).reindex fun | 0 => 1 | _ => 0
  have hne_d : Definable2 M fun nq r ↦ nq = normElem Pₙ.one r := def_normElem_eq_ff h1_nM
  let B0 := ZFSet.sep (fun q ↦ ∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧
    q = ZFSet.pair b (restrict u δ)) Pₙ.P
  let Ft (a t : ZFSet.{u}) := ZFSet.sep (fun q ↦ ∃ b u, a = ZFSet.pair b u ∧ δ ∈ dom u ∧
    ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ)) Pₙ.P
  have hB0M : B0 ∈ M := sep_mem_of_definable (by
    have _ := h𝒜M; have _ := hδM
    have hd : Definable1 M fun q ↦ ∃ a ∈ 𝒜, ∃ b ∈ M, ∃ u ∈ M,
        a = ZFSet.pair b u ∧ q = ZFSet.pair b (restrict u δ) := by zfdef
    exact hd.of_iff fun _ _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
      ⟨fun ⟨b, _, u, _, e, q⟩ ↦ ⟨b, u, e, q⟩, fun ⟨b, u, e, q⟩ ↦ by
        obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
        exact ⟨b, hb, u, hu, e, q⟩⟩) Pₙ.P_mem
  have hFtM : ∀ a ∈ 𝒜, ∀ t ∈ finSeqs ZFSet.omega.{u}, Ft a t ∈ M := fun a ha t ht ↦
    sep_mem_of_definable (by
      have _ : a ∈ M := s.middle.model.trans h𝒜M ha
      have _ := hδM; have _ := (L n).mem
      have _ : check ∅ t ∈ M := check_mem (empty_mem M) (s.middle.model.trans hfsM ht)
      have hd : Definable1 M fun q ↦ ∃ b ∈ M, ∃ u ∈ M, a = ZFSet.pair b u ∧ δ ∈ dom u ∧
          ∃ nq ∈ M, nq = normElem Pₙ.one q ∧
          ZFSet.pair (check ∅ t) nq ∈ apply (X n) (apply u δ) := by zfdef [hne_d, def_app, app_mem]
      exact hd.of_iff fun ρ hρ ↦
        ⟨fun ⟨b, _, u, _, e, hδu, _, _, hn, hm⟩ ↦ ⟨b, u, e, hδu, hn ▸ hm⟩,
         fun ⟨b, u, e, hδu, hm⟩ ↦ by
          obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
          refine ⟨b, hb, u, hu, e, hδu, normElem Pₙ.one (ρ 0), ?_, rfl, hm⟩
          unfold normElem; split_ifs
          · exact empty_mem M
          · exact singleton_mem (hρ 0)⟩) Pₙ.P_mem
  let B := ZFSet.sep (InFanReadSet S X n 𝒜) Pₙ.P
  have hBM : B ∈ M := sep_mem_of_definable (by
    have _ := h𝒜M; have _ := hδM; have _ := hfsM; have _ := (L n).mem
    have _ := empty_mem M; have _ := h1_nM
    have hd : Definable1 M fun q ↦
        (∃ a ∈ 𝒜, ∃ b ∈ M, ∃ u ∈ M, a = ZFSet.pair b u ∧ q = ZFSet.pair b (restrict u δ)) ∨
        (∃ a ∈ 𝒜, ∃ b ∈ M, ∃ u ∈ M, a = ZFSet.pair b u ∧ δ ∈ dom u ∧
          ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ ck ∈ M, ck = check ∅ t ∧
            ∃ nq ∈ M, nq = normElem Pₙ.one q ∧
            ZFSet.pair ck nq ∈ apply (X n) (apply u δ)) := by zfdef [hck_d, hne_d, def_app, app_mem]
    exact hd.of_iff fun ρ hρ ↦ or_congr
      (exists_congr fun a ↦ and_congr_right fun ha ↦
        ⟨fun ⟨b, _, u, _, e, hq⟩ ↦ ⟨b, u, e, hq⟩, fun ⟨b, u, e, hq⟩ ↦ by
          obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
          exact ⟨b, hb, u, hu, e, hq⟩⟩)
      (exists_congr fun a ↦ and_congr_right fun ha ↦
        ⟨fun ⟨b, _, u, _, e, hδu, t, ht, _, _, hc, _, _, hn, hm⟩ ↦
            ⟨b, u, e, hδu, t, ht, hc ▸ hn ▸ hm⟩,
         fun ⟨b, u, e, hδu, t, ht, hm⟩ ↦ by
          obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
          refine ⟨b, hb, u, hu, e, hδu, t, ht, check ∅ t,
            check_mem (empty_mem M) (s.middle.model.trans hfsM ht), rfl,
            normElem Pₙ.one (ρ 0), ?_, rfl, hm⟩
          unfold normElem; split_ifs
          · exact empty_mem M
          · exact singleton_mem (hρ 0)⟩)) Pₙ.P_mem
  have hB0_cnt : IsCountableIn M B0 := by
    let g := ZFSet.sep (fun pr ↦ ∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧
      pr = ZFSet.pair a (ZFSet.pair b (restrict u δ))) (ZFSet.prod 𝒜 B0)
    have hgM : g ∈ M := sep_mem_of_definable (by
      have _ := h𝒜M; have _ := hB0M; have _ := hδM
      have hd : Definable1 M fun pr ↦ ∃ a ∈ 𝒜, ∃ b ∈ M, ∃ u ∈ M,
          a = ZFSet.pair b u ∧ pr = ZFSet.pair a (ZFSet.pair b (restrict u δ)) := by zfdef
      exact hd.of_iff fun _ _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
        ⟨fun ⟨b, _, u, _, e, q⟩ ↦ ⟨b, u, e, q⟩, fun ⟨b, u, e, q⟩ ↦ by
          obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
          exact ⟨b, hb, u, hu, e, q⟩⟩) (prod_mem h𝒜M hB0M)
    exact hasInjectionIn_trans hB0M h𝒜M omega_mem
      (hasInjectionIn_of_surjection_in_M hB0M h𝒜M hgM
        ⟨ZFSet.sep_subset, fun a ha ↦ by
          obtain ⟨b, hb, u, hu, he⟩ := ZFSet.mem_prod.mp (h𝒜max.1.1 ha)
          have hqB : ZFSet.pair b (restrict u δ) ∈ B0 := ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩,
              a, ha, b, u, he, rfl⟩
          exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hqB⟩, a, ha, b, u, he, rfl⟩,
            fun _ hq' ↦ by
              obtain ⟨_, _, _, b', u', e', he'⟩ := ZFSet.mem_sep.mp hq'
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e'.symm.trans he); rfl⟩⟩
        fun _ hq ↦ by
          obtain ⟨_, a, ha, b, u, he, rfl⟩ := ZFSet.mem_sep.mp hq
          exact ⟨a, ha, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hq⟩, a, ha, b, u, he, rfl⟩⟩)
      h𝒜cnt
  have hfib_cnt : ∀ a ∈ 𝒜, ∀ t ∈ finSeqs ZFSet.omega.{u}, IsCountableIn M (Ft a t) := by
    intro a ha t ht
    by_cases h : ∃ b u, a = ZFSet.pair b u ∧ δ ∈ dom u
    · obtain ⟨b, u, he, hδu⟩ := h
      have hu_p := (ZFSet.pair_mem_prod.mp (he ▸ h𝒜max.1.1 ha)).2
      have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
        (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2
      have hτ_m := (mem_laverNiceB PNₙ.P_mem).mp (apply_mem_codomain (L n).indexes.1 heu)
      have hck_in : check ∅ t ∈ finSeqsCkImg M :=
        mem_finSeqsCkImg.mpr ⟨t, ht, rfl⟩
      have hac : ∀ p₁ ∈ PNₙ.P, ∀ p₂ ∈ PNₙ.P,
          ZFSet.pair (check ∅ t) p₁ ∈ apply (X n) (apply u δ) →
          ZFSet.pair (check ∅ t) p₂ ∈ apply (X n) (apply u δ) →
          p₁ ≠ p₂ → ¬ PNₙ.Compat p₁ p₂ :=
        fun p₁ hp₁ p₂ hp₂ hm₁ hm₂ hne hc ↦
          hτ_m.2.2 (check ∅ t) hck_in p₁ hp₁ p₂ hp₂ hm₁ hm₂ hne hc
      refine S.cccs n _ (hFtM a ha t ht) ⟨ZFSet.sep_subset, fun q₁ hq₁ q₂ hq₂ hne hcomp ↦ ?_⟩
      obtain ⟨hq₁P, b₁, u₁, e₁, _, hm₁⟩ := ZFSet.mem_sep.mp hq₁
      obtain ⟨hq₂P, b₂, u₂, e₂, _, hm₂⟩ := ZFSet.mem_sep.mp hq₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e₁.symm.trans he)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e₂.symm.trans he)
      have hne_pair : ∀ r ∈ Pₙ.P, r ≠ Pₙ.one → normElem Pₙ.one r = {r} := fun _ _ hr ↦ by
        unfold normElem; simp [hr]
      have h0_PN : (∅ : ZFSet.{u}) ∈ PNₙ.P := normPoset_one Pₙ ▸ PNₙ.one_mem_P
      have hle_of : ∀ {r p : ZFSet.{u}}, r ∈ Pₙ.P → p ∈ Pₙ.P → Pₙ.Le r p →
          PNₙ.Le (normElem Pₙ.one r) (normElem Pₙ.one p) := fun {r p} hr hp hle ↦
        (Tools.normPoset_le hr hp).mpr hle
      by_cases h1 : q₁ = Pₙ.one
      · have h2 : q₂ ≠ Pₙ.one := fun h2 ↦ hne (h1.trans h2.symm)
        have h0_in : ZFSet.pair (check ∅ t) ∅ ∈ apply (X n) (apply u₂ δ) := by
          simpa [normElem, h1] using hm₁
        have hq2_in : ZFSet.pair (check ∅ t) {q₂} ∈ apply (X n) (apply u₂ δ) := by
          rwa [hne_pair q₂ hq₂P h2] at hm₂
        have hq2_PN : ({q₂} : ZFSet.{u}) ∈ PNₙ.P :=
          mem_normDom.mpr ⟨q₂, hq₂P, (hne_pair q₂ hq₂P h2).symm⟩
        exact hac ∅ h0_PN {q₂} hq2_PN h0_in hq2_in
          (fun e ↦ ZFSet.notMem_empty q₂ (e ▸ ZFSet.mem_singleton.mpr rfl))
          ⟨{q₂}, hq2_PN,
            (by simpa [normElem, h2] using hle_of hq₂P Pₙ.one_mem_P (Pₙ.le_one q₂ hq₂P)),
            PNₙ.le_refl _ hq2_PN⟩
      · by_cases h2 : q₂ = Pₙ.one
        · have h0_in : ZFSet.pair (check ∅ t) ∅ ∈ apply (X n) (apply u₂ δ) := by
            simpa [normElem, h2] using hm₂
          have hq1_in : ZFSet.pair (check ∅ t) {q₁} ∈ apply (X n) (apply u₂ δ) := by
            rwa [hne_pair q₁ hq₁P h1] at hm₁
          have hq1_PN : ({q₁} : ZFSet.{u}) ∈ PNₙ.P :=
            mem_normDom.mpr ⟨q₁, hq₁P, (hne_pair q₁ hq₁P h1).symm⟩
          exact hac {q₁} hq1_PN ∅ h0_PN hq1_in h0_in
            (fun e ↦ ZFSet.notMem_empty q₁ (e ▸ ZFSet.mem_singleton.mpr rfl))
            ⟨{q₁}, hq1_PN, PNₙ.le_refl _ hq1_PN,
              (by simpa [normElem, h1] using hle_of hq₁P Pₙ.one_mem_P (Pₙ.le_one q₁ hq₁P))⟩
        · obtain ⟨r, hr, hr1, hr2⟩ := hcomp
          have hm₁' : ZFSet.pair (check ∅ t) {q₁} ∈ apply (X n) (apply u₂ δ) := by
            rwa [hne_pair q₁ hq₁P h1] at hm₁
          have hm₂' : ZFSet.pair (check ∅ t) {q₂} ∈ apply (X n) (apply u₂ δ) := by
            rwa [hne_pair q₂ hq₂P h2] at hm₂
          have hq1_PN : ({q₁} : ZFSet.{u}) ∈ PNₙ.P :=
            mem_normDom.mpr ⟨q₁, hq₁P, (hne_pair q₁ hq₁P h1).symm⟩
          have hq2_PN : ({q₂} : ZFSet.{u}) ∈ PNₙ.P :=
            mem_normDom.mpr ⟨q₂, hq₂P, (hne_pair q₂ hq₂P h2).symm⟩
          exact hac {q₁} hq1_PN {q₂} hq2_PN hm₁' hm₂'
            (fun e ↦ hne (ZFSet.mem_singleton.mp (e ▸ ZFSet.mem_singleton.mpr rfl)))
            ⟨normElem Pₙ.one r, mem_normDom.mpr ⟨r, hr, rfl⟩,
              (by simpa [normElem, h1] using hle_of hr hq₁P hr1),
              (by simpa [normElem, h2] using hle_of hr hq₂P hr2)⟩
    · have hemp : Ft a t = ∅ := ZFSet.ext fun q ↦
        ⟨fun hq ↦ let ⟨_, b, u, e, hδu, _⟩ := ZFSet.mem_sep.mp hq; (h ⟨b, u, e, hδu⟩).elim,
         fun hq ↦ (ZFSet.notMem_empty q hq).elim⟩
      rw [hemp]; exact isCountableIn_empty
  have hBcnt : IsCountableIn M B := by
    let idx := insert ∅ (ZFSet.prod 𝒜 (finSeqs ZFSet.omega.{u}))
    have hidxM : idx ∈ M := insert_mem (empty_mem M) (prod_mem h𝒜M hfsM)
    have hidx_cnt : IsCountableIn M idx :=
      isCountableIn_insert (empty_mem M) (prod_mem h𝒜M hfsM)
        (isCountableIn_prod h𝒜M hfsM h𝒜cnt isCountableIn_finSeqs_omega)
    let fam := ZFSet.sep (fun F ↦ F = B0 ∨ ∃ a ∈ 𝒜, ∃ t ∈ finSeqs ZFSet.omega.{u}, F = Ft a t)
      (powersetIn M Pₙ.P)
    have hFt_iff : ∀ a ∈ 𝒜, ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ F ∈ powersetIn M Pₙ.P,
        F = Ft a t ↔ ∀ q ∈ Pₙ.P, q ∈ F ↔ ∃ b ∈ M, ∃ u ∈ M, a = ZFSet.pair b u ∧ δ ∈ dom u ∧
          ∃ ck ∈ M, ck = check ∅ t ∧ ∃ nq ∈ M, nq = normElem Pₙ.one q ∧
          ZFSet.pair ck nq ∈ apply (X n) (apply u δ) := fun a ha t ht F hF ↦ by
      constructor
      · rintro rfl q hq
        rw [ZFSet.mem_sep]; refine (and_iff_right hq).trans ?_
        constructor
        · rintro ⟨b, u, e, hδu, hm⟩
          obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
          refine ⟨b, hb, u, hu, e, hδu, check ∅ t,
            check_mem (empty_mem M) (s.middle.model.trans hfsM ht), rfl,
            normElem Pₙ.one q, ?_, rfl, hm⟩
          unfold normElem; split_ifs
          · exact empty_mem M
          · exact singleton_mem (s.middle.model.trans Pₙ.P_mem hq)
        · rintro ⟨b, _, u, _, e, hδu, _, _, hc, _, _, hn, hm⟩
          exact ⟨b, u, e, hδu, hc ▸ hn ▸ hm⟩
      · intro hiff; refine ZFSet.ext fun q ↦ ?_
        by_cases hq : q ∈ Pₙ.P
        · rw [hiff q hq, ZFSet.mem_sep]
          exact ⟨fun h ↦ ⟨hq, let ⟨b, _, u, _, e, hδu, _, _, hc, _, _, hn, hm⟩ := h
              ⟨b, u, e, hδu, hc ▸ hn ▸ hm⟩⟩,
            fun ⟨_, b, u, e, hδu, hm⟩ ↦ by
              obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
              refine ⟨b, hb, u, hu, e, hδu, check ∅ t,
                check_mem (empty_mem M) (s.middle.model.trans hfsM ht), rfl,
                normElem Pₙ.one q, ?_, rfl, hm⟩
              unfold normElem; split_ifs
              · exact empty_mem M
              · exact singleton_mem (s.middle.model.trans Pₙ.P_mem hq)⟩
        · exact ⟨fun h ↦ (hq (((mem_powersetIn Pₙ.P_mem).mp hF).2 h)).elim,
            fun h ↦ (hq (ZFSet.mem_sep.mp h).1).elim⟩
    have hfamM : fam ∈ M := by
      have hd : Definable1 M fun F ↦ F ∈ powersetIn M Pₙ.P ∧
          (F = B0 ∨ ∃ a ∈ 𝒜, ∃ t ∈ finSeqs ZFSet.omega.{u},
            ∀ q ∈ Pₙ.P, q ∈ F ↔ ∃ b ∈ M, ∃ u ∈ M, a = ZFSet.pair b u ∧ δ ∈ dom u ∧
              ∃ ck ∈ M, ck = check ∅ t ∧ ∃ nq ∈ M, nq = normElem Pₙ.one q ∧
              ZFSet.pair ck nq ∈ apply (X n) (apply u δ)) := by
        have _ := hB0M; have _ := h𝒜M; have _ := hfsM; have _ := hδM; have _ := (L n).mem
        have _ := empty_mem M; have _ := h1_nM; have _ := Pₙ.P_mem
        have _ := powersetIn_mem Pₙ.P_mem
        zfdef [hck_d, hne_d, def_app, app_mem]
      exact (show ZFSet.sep (fun F ↦ F ∈ powersetIn M Pₙ.P ∧
          (F = B0 ∨ ∃ a ∈ 𝒜, ∃ t ∈ finSeqs ZFSet.omega.{u}, F = Ft a t))
          (powersetIn M Pₙ.P) = fam from ZFSet.ext fun F ↦ by
            simp only [fam, ZFSet.mem_sep]
            exact ⟨fun ⟨h1, _, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, h1, h2⟩⟩) ▸
        sep_mem_of_definable (hd.of_iff fun _ _ ↦ and_congr_right fun hF ↦
          or_congr_right <| exists_congr fun a ↦ and_congr_right fun ha ↦
          exists_congr fun t ↦ and_congr_right fun ht ↦
          (hFt_iff a ha t ht _ hF).symm) (powersetIn_mem Pₙ.P_mem)
    have h0_np : (∅ : ZFSet.{u}) ∉ ZFSet.prod 𝒜 (finSeqs ZFSet.omega.{u}) := fun h ↦ by
      obtain ⟨a, _, _, _, e⟩ := ZFSet.mem_prod.mp h
      exact ZFSet.notMem_empty ({a} : ZFSet.{u}) (e ▸ ZFSet.mem_pair.mpr (.inl rfl))
    let surj := ZFSet.sep (fun pr ↦ pr = ZFSet.pair ∅ B0 ∨
      ∃ a ∈ 𝒜, ∃ t ∈ finSeqs ZFSet.omega.{u}, pr = ZFSet.pair (ZFSet.pair a t) (Ft a t))
      (ZFSet.prod idx fam)
    have hsurjM : surj ∈ M := sep_mem_of_definable (by
      have _ := hB0M; have _ := h𝒜M; have _ := hfsM; have _ := hδM; have _ := (L n).mem
      have _ := empty_mem M; have _ := h1_nM; have _ := Pₙ.P_mem; have _ := hfamM
      have hd : Definable1 M fun pr ↦ pr = ZFSet.pair ∅ B0 ∨
          ∃ a ∈ 𝒜, ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ F ∈ fam, pr = ZFSet.pair (ZFSet.pair a t) F ∧
            ∀ q ∈ Pₙ.P, q ∈ F ↔ ∃ b ∈ M, ∃ u ∈ M, a = ZFSet.pair b u ∧ δ ∈ dom u ∧
              ∃ ck ∈ M, ck = check ∅ t ∧ ∃ nq ∈ M, nq = normElem Pₙ.one q ∧
              ZFSet.pair ck nq ∈ apply (X n) (apply u δ) := by
        zfdef [hck_d, hne_d, def_app, app_mem]
      exact hd.of_iff fun _ _ ↦ or_congr_right <| exists_congr fun a ↦
        and_congr_right fun ha ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
        ⟨fun ⟨F, hF, hp, hiff⟩ ↦
            ((hFt_iff a ha t ht F (ZFSet.mem_sep.mp hF).1).mpr hiff) ▸ hp,
         fun hp ↦ ⟨Ft a t, ZFSet.mem_sep.mpr
            ⟨(mem_powersetIn Pₙ.P_mem).mpr ⟨hFtM a ha t ht, ZFSet.sep_subset⟩,
              .inr ⟨a, ha, t, ht, rfl⟩⟩, hp,
            (hFt_iff a ha t ht (Ft a t)
              ((mem_powersetIn Pₙ.P_mem).mpr ⟨hFtM a ha t ht, ZFSet.sep_subset⟩)).mp rfl⟩⟩)
      (prod_mem hidxM hfamM)
    have hfam_cnt : IsCountableIn M fam := hasInjectionIn_trans hfamM hidxM omega_mem
      (hasInjectionIn_of_surjection_in_M hfamM hidxM hsurjM
        ⟨ZFSet.sep_subset, fun i hi ↦ by
          rcases ZFSet.mem_insert_iff.mp hi with rfl | hip
          · have hB0f : B0 ∈ fam := ZFSet.mem_sep.mpr
              ⟨(mem_powersetIn Pₙ.P_mem).mpr ⟨hB0M, ZFSet.sep_subset⟩, .inl rfl⟩
            exact ⟨B0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hB0f⟩, .inl rfl⟩,
              fun _ h' ↦ by
                rcases (ZFSet.mem_sep.mp h').2 with e | ⟨a, ha, t, ht, e⟩
                · exact (ZFSet.pair_inj.mp e).2
                · exact (h0_np ((ZFSet.pair_inj.mp e).1 ▸ ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩)).elim⟩
          · obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hip
            have hFf : Ft a t ∈ fam := ZFSet.mem_sep.mpr
              ⟨(mem_powersetIn Pₙ.P_mem).mpr ⟨hFtM a ha t ht, ZFSet.sep_subset⟩,
                .inr ⟨a, ha, t, ht, rfl⟩⟩
            exact ⟨Ft a t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hFf⟩,
              .inr ⟨a, ha, t, ht, rfl⟩⟩, fun _ h' ↦ by
                rcases (ZFSet.mem_sep.mp h').2 with e | ⟨a', _, t', _, e⟩
                · exact (h0_np ((ZFSet.pair_inj.mp e).1 ▸ hip)).elim
                · obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp e
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; exact he2⟩⟩
        fun F hF ↦ by
          rcases (ZFSet.mem_sep.mp hF).2 with rfl | ⟨a, ha, t, ht, rfl⟩
          · exact ⟨∅, ZFSet.mem_insert _ _, ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hF⟩, .inl rfl⟩⟩
          · exact ⟨ZFSet.pair a t, ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩),
              ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
                ⟨ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩), hF⟩,
                .inr ⟨a, ha, t, ht, rfl⟩⟩⟩)
      hidx_cnt
    have hB_sub : B ⊆ ZFSet.sUnion fam := fun q hq ↦ by
      rcases (ZFSet.mem_sep.mp hq).2 with ⟨a, ha, b, u, e, qe⟩ |
          ⟨a, ha, b, u, e, hδu, t, ht, hm⟩
      · exact ZFSet.mem_sUnion.mpr ⟨B0, ZFSet.mem_sep.mpr
          ⟨(mem_powersetIn Pₙ.P_mem).mpr ⟨hB0M, ZFSet.sep_subset⟩, .inl rfl⟩,
          ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hq).1, a, ha, b, u, e, qe⟩⟩
      · exact ZFSet.mem_sUnion.mpr ⟨Ft a t, ZFSet.mem_sep.mpr
          ⟨(mem_powersetIn Pₙ.P_mem).mpr ⟨hFtM a ha t ht, ZFSet.sep_subset⟩,
            .inr ⟨a, ha, t, ht, rfl⟩⟩,
          ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hq).1, b, u, e, hδu, hm⟩⟩
    exact hasInjectionIn_trans hBM (sUnion_mem hfamM) omega_mem
      (hasInjectionIn_of_subset hBM hB_sub)
      (isCountableIn_sUnion_of_isCountableIn hfamM hfam_cnt fun F hF ↦ by
        rcases (ZFSet.mem_sep.mp hF).2 with rfl | ⟨a, ha, t, ht, rfl⟩
        · exact hB0_cnt
        · exact hfib_cnt a ha t ht)
  have hBN : B ∈ N := by
    have hmem_pairH : ∀ {a b u : ZFSet.{u}}, a ∈ heredCardLtIn M θ → a = ZFSet.pair b u →
        b ∈ heredCardLtIn M θ ∧ u ∈ heredCardLtIn M θ := fun ha e ↦ by
      rw [e] at ha
      exact ⟨hH _ (hH _ ha (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
        hH _ (hH _ ha (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
    have hfm : HThetaFormula M θ fun ρ ↦
        (∃ a ∈ ρ 1, ∃ b ∈ heredCardLtIn M θ, ∃ u ∈ heredCardLtIn M θ,
          a = ZFSet.pair b u ∧ ρ 0 = ZFSet.pair b (restrict u (ρ 2))) ∨
        (∃ a ∈ ρ 1, ∃ b ∈ heredCardLtIn M θ, ∃ u ∈ heredCardLtIn M θ,
          a = ZFSet.pair b u ∧ ρ 2 ∈ dom u ∧ ∃ t ∈ ρ 3,
            ZFSet.pair (check (ρ 4) t) (normElem (ρ 5) (ρ 0)) ∈ apply (ρ 6) (apply u (ρ 2))) := by
      have hres_t : ∀ {tu tv : (ℕ → ZFSet.{u}) → ZFSet.{u}},
          HThetaTerm M θ tu → HThetaTerm M θ tv → HThetaTerm M θ fun ρ ↦ restrict (tu ρ) (tv ρ) :=
        fun hu hv ↦ HThetaTerm.restrict hθM hθReg.1 hu hv
      have hdom_t : ∀ {tu : (ℕ → ZFSet.{u}) → ZFSet.{u}},
          HThetaTerm M θ tu → HThetaTerm M θ fun ρ ↦ dom (tu ρ) :=
        fun hu ↦ HThetaTerm.dom hθM hθReg.1 hu
      have happ_t : ∀ {tf tx : (ℕ → ZFSet.{u}) → ZFSet.{u}},
          HThetaTerm M θ tf → HThetaTerm M θ tx → HThetaTerm M θ fun ρ ↦ apply (tf ρ) (tx ρ) :=
        fun hf hx ↦ HThetaTerm.apply hθM hθReg.1 hf hx
      have hck_t : ∀ {t0 tx : (ℕ → ZFSet.{u}) → ZFSet.{u}},
          HThetaTerm M θ t0 → HThetaTerm M θ tx → HThetaTerm M θ fun ρ ↦ check (t0 ρ) (tx ρ) :=
        fun h0 hx ↦ HThetaTerm.check hθM hθReg hωθ h0 hx
      have hpr_t : ∀ {ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}},
          HThetaTerm M θ ta → HThetaTerm M θ tb → HThetaTerm M θ fun ρ ↦ ZFSet.pair (ta ρ) (tb ρ) :=
        fun ha hb ↦ HThetaTerm.pair hθM hθReg hωθ ha hb
      have hne_t : ∀ {t1 tr : (ℕ → ZFSet.{u}) → ZFSet.{u}},
          HThetaTerm M θ t1 → HThetaTerm M θ tr → HThetaTerm M θ fun ρ ↦ normElem (t1 ρ) (tr ρ) :=
        fun h1 hr ↦ HThetaTerm.normElemFn hθM hθReg hωθ h1 hr
      have hb1 := HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        (HThetaFormula.ex (HThetaFormula.ex
          ((HThetaFormula.eq (HThetaTerm.var 2) (hpr_t (HThetaTerm.var 1) (HThetaTerm.var 0))).and
           (HThetaFormula.eq (HThetaTerm.var 3)
              (hpr_t (HThetaTerm.var 1) (hres_t (HThetaTerm.var 0) (HThetaTerm.var 5))))))))
      have hb2 := HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        (HThetaFormula.ex (HThetaFormula.ex
          ((HThetaFormula.eq (HThetaTerm.var 2) (hpr_t (HThetaTerm.var 1) (HThetaTerm.var 0))).and
           ((HThetaFormula.mem (HThetaTerm.var 5) (hdom_t (HThetaTerm.var 0))).and
            (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 7)).and
              (HThetaFormula.mem
                (hpr_t (hck_t (HThetaTerm.var 8) (HThetaTerm.var 0))
                  (hne_t (HThetaTerm.var 9) (HThetaTerm.var 4)))
                (happ_t (HThetaTerm.var 10) (happ_t (HThetaTerm.var 1) (HThetaTerm.var 6)))))))))))
      exact (hb1.or hb2).of_iff fun ρ hρ ↦ or_congr
        (exists_congr fun a ↦
          ⟨fun ⟨_, ha, h⟩ ↦ ⟨ha, by simpa only [envCons_zero, envCons_succ] using h⟩,
           fun ⟨ha, h⟩ ↦
             ⟨hH _ (hρ 1) ha, ha, by simpa only [envCons_zero, envCons_succ] using h⟩⟩)
        (exists_congr fun a ↦
          ⟨fun ⟨_, ha, b, hb, u, hu, e, hδu, t, _, ht, hm⟩ ↦
              ⟨ha, b, hb, u, hu, e, hδu, t, ht, hm⟩,
           fun ⟨ha, b, hb, u, hu, e, hδu, t, ht, hm⟩ ↦
              ⟨hH _ (hρ 1) ha, ha, b, hb, u, hu, e, hδu, t, hH _ (hρ 3) ht, ht, hm⟩⟩)
    have hdef : Definable1 M (InFanReadSet S X n 𝒜) := by
      have _ := h𝒜M; have _ := hδM; have _ := hfsM; have _ := (L n).mem
      have _ := empty_mem M; have _ := h1_nM
      have hd : Definable1 M fun q ↦
          (∃ a ∈ 𝒜, ∃ b ∈ M, ∃ u ∈ M, a = ZFSet.pair b u ∧ q = ZFSet.pair b (restrict u δ)) ∨
          (∃ a ∈ 𝒜, ∃ b ∈ M, ∃ u ∈ M, a = ZFSet.pair b u ∧ δ ∈ dom u ∧
            ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ ck ∈ M, ck = check ∅ t ∧
              ∃ nq ∈ M, nq = normElem Pₙ.one q ∧
              ZFSet.pair ck nq ∈ apply (X n) (apply u δ)) := by
        zfdef [hck_d, hne_d, def_app, app_mem]
      exact hd.of_iff fun ρ hρ ↦ or_congr
        (exists_congr fun a ↦ and_congr_right fun ha ↦
          ⟨fun ⟨b, _, u, _, e, hq⟩ ↦ ⟨b, u, e, hq⟩, fun ⟨b, u, e, hq⟩ ↦ by
            obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
            exact ⟨b, hb, u, hu, e, hq⟩⟩)
        (exists_congr fun a ↦ and_congr_right fun ha ↦
          ⟨fun ⟨b, _, u, _, e, hδu, t, ht, _, _, hc, _, _, hn, hm⟩ ↦
              ⟨b, u, e, hδu, t, ht, hc ▸ hn ▸ hm⟩,
           fun ⟨b, u, e, hδu, t, ht, hm⟩ ↦ by
            obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ s.middle.model.trans h𝒜M ha)
            refine ⟨b, hb, u, hu, e, hδu, t, ht, check ∅ t,
              check_mem (empty_mem M) (s.middle.model.trans hfsM ht), rfl,
              normElem Pₙ.one (ρ 0), ?_, rfl, hm⟩
            unfold normElem; split_ifs
            · exact empty_mem M
            · exact singleton_mem (hρ 0)⟩)
    have hP'N : Pₙ.P ∈ N := mp.iterP_mem n
    exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hP'N hfm hdef
      [𝒜, δ, finSeqs ZFSet.omega.{u}, ∅, Pₙ.one, X n]
      (by simp only [List.mem_cons, List.not_mem_nil, or_false]; rintro _ (rfl|rfl|rfl|rfl|rfl|rfl)
          · exact h𝒜N
          · exact hδN
          · exact hfsN
          · exact h0N
          · exact h1_nN
          · exact hXN n)
      fun q _ ↦ or_congr
        (exists_congr fun a ↦ and_congr_right fun ha ↦
          ⟨fun ⟨b, _, u, _, e, qe⟩ ↦ ⟨b, u, e, qe⟩, fun ⟨b, u, e, qe⟩ ↦ by
            obtain ⟨hb, hu⟩ := hmem_pairH (hH _ (hEl.1 h𝒜N) ha) e
            exact ⟨b, hb, u, hu, e, qe⟩⟩)
        (exists_congr fun a ↦ and_congr_right fun ha ↦
          ⟨fun ⟨b, _, u, _, e, hδu, t, ht, hm⟩ ↦ ⟨b, u, e, hδu, t, ht, hm⟩,
           fun ⟨b, u, e, hδu, t, ht, hm⟩ ↦ by
            obtain ⟨hb, hu⟩ := hmem_pairH (hH _ (hEl.1 h𝒜N) ha) e
            exact ⟨b, hb, u, hu, e, hδu, t, ht, hm⟩⟩)
  exact ⟨hBN, ZFSet.sep_subset, hBcnt⟩

/-! ### 2. `fan_winning_tree_hit_pos`, `fan_winning_tree_hit`, `coupleFanFilter_isElemGeneric` -/

/-- Helper: `HasEval` on `tuples W₀ c.X n` implies `evalCodeOn W₁ n C₁ z_n → evalCodeOn W₁ n C₂ z_n`
whenever `A₁ ∩ tuples W₀ c.X n ⊆ A₂ ∩ tuples W₀ c.X n`. -/
theorem code_imp_of_nonpos
    {S : RemapStageData s c P_tag δ}
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
          HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C' y)
    {n : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters n).poset G₁)
    (hpre : (S.emb 0 n).preimage G₁ = G₀)
    {C₁ C₂ A₁ A₂ : ZFSet.{u}}
    (hC₁m : C₁ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hC₂m : C₂ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (he₁ : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier) (zfNat n) C₁ A₁)
    (he₂ : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier) (zfNat n) C₂ A₂)
    (hsub : ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat n),
      t ∈ A₁ → t ∈ A₂)
    (h1 : evalCodeOn (s.middle.extend (S.iters n).poset hG₁).carrier n C₁
      (val (roFilter (S.iters n).poset G₁) (iterZName S n))) :
    evalCodeOn (s.middle.extend (S.iters n).poset hG₁).carrier n C₂
      (val (roFilter (S.iters n).poset G₁) (iterZName S n)) := by
  let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
  let W₁ := (s.middle.extend (S.iters n).poset hG₁).carrier
  let hG₀r : IsGeneric (roPoset (S.iters 0).poset) (roFilter (S.iters 0).poset G₀) :=
    (Tools.ro_generic_of hG₀).1
  let hG₁r : IsGeneric (roPoset (S.iters n).poset) (roFilter (S.iters n).poset G₁) :=
    (Tools.ro_generic_of hG₁).1
  have hW₀r : (s.middle.extend (roPoset (S.iters 0).poset) hG₀r).carrier = W₀ :=
    (Tools.ro_generic_of hG₀).2
  have hW₁r : (s.middle.extend (roPoset (S.iters n).poset) hG₁r).carrier = W₁ :=
    (Tools.ro_generic_of hG₁).2
  have hproj : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
      (roFilter (S.iters n).poset G₁) = roFilter (S.iters 0).poset G₀ := by
    rw [← hpre]; exact projImage_roFilter_eq S n hG₁
  have hsub01 : W₀ ⊆ W₁ := by
    have h0n : 0 + n = n := Nat.zero_add n
    have aux : ∀ {k : ℕ} (_ : 0 + n = k) {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters k).poset G)
        {G' : Set ZFSet.{u}} (hG' : IsGeneric (S.iters 0).poset G')
        (hpe : (S.emb 0 n).preimage G = G'),
        (s.middle.extend (S.iters 0).poset hG').carrier ⊆
          (s.middle.extend (S.iters k).poset hG).carrier := by
      rintro _ rfl G hG G' _ hpe
      subst hpe
      intro x ⟨τ, hτM, hτn, hx⟩; subst hx
      exact ⟨(S.emb 0 n).mapName τ, (S.emb 0 n).mapName_mem hτM,
        (S.emb 0 n).isName_mapName hτn, (S.emb 0 n).val_mapName hτn⟩
    exact aux h0n hG₁ hG₀ hpre
  have hXW₀ : c.X ∈ W₀ := subset_genericExtension _ hG₀.one_mem (s.ground_sub c.mem_X)
  have hXsubW₀ : c.X ⊆ cantorRealsIn W₀ := fun v hv ↦
    let ⟨hvm, hvf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hv)
    mem_cantorRealsIn.mpr ⟨subset_genericExtension _ hG₀.one_mem hvm, hvf⟩
  have hz_mem : val (roFilter (S.iters n).poset G₁) (iterZName S n) ∈
      tuples W₁ (cantorRealsIn W₁) (zfNat n) := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] {z : ZFSet.{u}},
        V₁ = V₂ → z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat n) →
          z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat n) := by rintro _ _ _ _ _ rfl; exact id
    exact aux hW₁r (iterZName_mem_tuples S n hG₁r)
  have hdrop : dropFirst 0 n (val (roFilter (S.iters n).poset G₁) (iterZName S (0 + n))) =
      val (roFilter (S.iters n).poset G₁) (iterZName S n) := by
    have hz0 : val (roFilter (S.iters n).poset G₁) (iterZName S n) ∈
        tuples W₁ (cantorRealsIn W₁) (zfNat n) := hz_mem
    simpa [Nat.zero_add] using dropFirst_zero_eq_fls cantorRealsIn_mem hz0
  let Cdiff := pairInterCode W₁ n C₁ (negCode C₂)
  have hpairU_eq : pairUnionCode W₁ n (negCode C₁) (negCode (negCode C₂)) =
      pairUnionCode W₀ n (negCode C₁) (negCode (negCode C₂)) := by
    unfold pairUnionCode; congr 1
    refine ZFSet.ext fun z ↦ by
      simp only [ZFSet.mem_pairSep]
      constructor
      · rintro ⟨k, hk, C, hC, rfl, hc⟩
        refine ⟨k, hk, C, (mem_powersetIn (codeBase_mem
          (TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega n)))).mpr
          ⟨?_, ((mem_powersetIn (codeBase_mem
            (TransitiveModel.trans (M := W₁) omega_mem (zfNat_mem_omega n)))).mp hC).2⟩, rfl, hc⟩
        rcases hc with ⟨_, rfl⟩ | ⟨_, rfl⟩
        · exact negCode_mem hC₁m
        · exact negCode_mem (negCode_mem hC₂m)
      · rintro ⟨k, hk, C, hC, rfl, hc⟩
        exact ⟨k, hk, C, (mem_powersetIn (codeBase_mem
          (TransitiveModel.trans (M := W₁) omega_mem (zfNat_mem_omega n)))).mpr
          ⟨hsub01 ((mem_powersetIn (codeBase_mem
              (TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega n)))).mp hC).1,
           ((mem_powersetIn (codeBase_mem
              (TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega n)))).mp hC).2⟩, rfl, hc⟩
  have hCdiff_eq : Cdiff = pairInterCode W₀ n C₁ (negCode C₂) := by
    unfold Cdiff pairInterCode; rw [hpairU_eq]
  have hCd_m : Cdiff ∈ W₀ := by
    have hcb := codeBase_mem (TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega n))
    have hnc1 := negCode_mem hC₁m
    have hnc2 := negCode_mem (negCode_mem hC₂m)
    have hFm : ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = negCode C₁) ∨
        (k ≠ zfNat 0 ∧ C = negCode (negCode C₂))) ZFSet.omega.{u}
        (powersetIn W₀ (codeBase (zfNat n))) ∈ W₀ :=
      pairSep_mem (by zfdef) omega_mem (powersetIn_mem hcb)
    have hlbl : codeLabel (zfNat n) ∈ W₀ := by
      have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 0)
      have h1m : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 1)
      have hnm : zfNat.{u} n ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega n)
      have hpm := prod_mem omega_mem (prod_mem hnm (prod_mem omega_mem omega_mem))
      have hd : Definable1 W₀ fun w ↦ ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u},
          ∃ b ∈ ZFSet.omega.{u}, w = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by
        have _ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 2); zfdef
      exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
    rw [hCdiff_eq]; unfold pairInterCode pairUnionCode unionCode
    have hfsW : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
    have hcs_d : Definable3 W₀ fun s' k t ↦ s' = consSeq k t := by
      have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 0)
      have h : Definable3 W₀ fun s' k t ↦ ∀ z ∈ W₀, z ∈ s' ↔
          z = ZFSet.pair (zfNat 0) k ∨
          ∃ i ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u}, z = ZFSet.pair i y ∧
            ∃ j ∈ dom t, i = insert j j ∧ y = apply t j := by zfdef [def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ by
        unfold consSeq; constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ W₀
          · rw [hall z hz, ZFSet.mem_insert_iff, ZFSet.mem_pairSep]
          · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h2 ↦ (hz (TransitiveModel.trans (insert_mem (pair_mem h0m (hρ 1))
                (pairSep_mem (by
                  have _ := hρ 2; zfdef [def_app, app_mem])
                  omega_mem omega_mem)) h2)).elim⟩
        · intro heq z _
          rw [heq, ZFSet.mem_insert_iff, ZFSet.mem_pairSep]
    exact negCode_mem (insert_mem (pair_mem (empty_mem W₀)
        (TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 1)))
      (sep_mem_of_definable (by
        have hd : Definable1 W₀ fun w ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
            ∃ y ∈ codeLabel (zfNat n), ZFSet.pair t y ∈ apply
              (ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = negCode C₁) ∨
                (k ≠ zfNat 0 ∧ C = negCode (negCode C₂))) ZFSet.omega.{u}
                (powersetIn W₀ (codeBase (zfNat n)))) k ∧
              ∃ s' ∈ finSeqs ZFSet.omega.{u}, s' = consSeq k t ∧ w = ZFSet.pair s' y := by
          zfdef [def_app, app_mem, hcs_d]
        exact hd.of_iff fun _ _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun t ↦ and_congr_right fun ht ↦ exists_congr fun y ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hw⟩ ↦ he ▸ hw,
           fun hw ↦ ⟨consSeq k t, consSeq_mem_finSeqs ht hk, rfl, hw⟩⟩) hcb))
  have hCd_ev : HasEval W₀ c.X (zfNat n) Cdiff
      ((A₁ ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ A₂)) ∩ tuples W₀ c.X (zfNat n)) := by
    rw [hCdiff_eq]
    exact hasEval_trace hXW₀ hXsubW₀
      (hasEval_pairInterCode cantorRealsIn_mem hC₁m (negCode_mem hC₂m)
        he₁ (hasEval_negCode cantorRealsIn_mem he₂))
  have hCd_empty : ((A₁ ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ A₂)) ∩
      tuples W₀ c.X (zfNat n)) = ∅ := ZFSet.ext fun t ↦ by
    simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.notMem_empty, iff_false]
    rintro ⟨⟨hA1, _, hnotA2⟩, ht⟩; exact hnotA2 (hsub t ht hA1)
  have hnp : ¬ Positive W₀ c.X (zfNat n) ∅ := fun hp ↦
    let ⟨_, _, _, _, hm⟩ := hp ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
    ZFSet.notMem_empty _ hm
  obtain ⟨A₁', _, he₁'⟩ := hasEval_cantor_lift hsub01 hC₁m he₁
  obtain ⟨A₂', _, he₂'⟩ := hasEval_cantor_lift hsub01 hC₂m he₂
  by_contra h2
  have hneg2 : evalCodeOn W₁ n (negCode C₂)
      (val (roFilter (S.iters n).poset G₁) (iterZName S n)) :=
    (evalCodeOn_negCode he₂' hz_mem).mpr h2
  have hboth : evalCodeOn W₁ n Cdiff (val (roFilter (S.iters n).poset G₁) (iterZName S n)) :=
    (evalCodeOn_pairInterCode (hsub01 hC₁m) (hsub01 (negCode_mem hC₂m))
      he₁' (hasEval_negCode cantorRealsIn_mem he₂')).mpr ⟨h1, hneg2⟩
  have hproj' : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n))
      (roFilter (S.iters (0 + n)).poset (by simpa [Nat.zero_add] using G₁)) =
      roFilter (S.iters 0).poset G₀ := by
    simpa [Nat.zero_add] using hproj
  have hG₁r' : IsGeneric (roPoset (S.iters (0 + n)).poset)
      (roFilter (S.iters (0 + n)).poset (by simpa [Nat.zero_add] using G₁)) :=
    (Tools.ro_generic_of (by simpa [Nat.zero_add] using hG₁)).1
  exact hnonpos_g 0 n _ hG₀r _ hG₁r' hproj' Cdiff ∅ (hW₀r.symm ▸ hCd_m)
    (by
      have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → HasEval V₁ c.X (zfNat n) Cdiff ∅ → HasEval V₂ c.X (zfNat n) Cdiff ∅ := by
        rintro _ _ _ _ rfl; exact id
      exact aux hW₀r.symm (hCd_empty ▸ hCd_ev))
    (by
      have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
          V₁ = V₂ → ¬ Positive V₁ c.X (zfNat n) ∅ → ¬ Positive V₂ c.X (zfNat n) ∅ := by
        rintro _ _ _ _ rfl; exact id
      exact aux hW₀r.symm hnp)
    (by
      have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
          {z : ZFSet.{u}}, V₁ = V₂ → evalCodeOn V₁ n Cdiff z → evalCodeOn V₂ n Cdiff z := by
        rintro _ _ _ _ _ rfl; exact id
      have hW₁r' : (s.middle.extend (roPoset (S.iters (0 + n)).poset) hG₁r').carrier = W₁ := by
        simpa [Nat.zero_add] using hW₁r
      have hdrop_eq : dropFirst 0 n (val (roFilter (S.iters (0 + n)).poset
          (by simpa [Nat.zero_add] using G₁)) (iterZName S (0 + n))) =
          val (roFilter (S.iters n).poset G₁) (iterZName S n) := by
        have hz0 : val (roFilter (S.iters (0 + n)).poset (by simpa [Nat.zero_add] using G₁))
            (iterZName S (0 + n)) ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n) := by
          simpa [Nat.zero_add] using hz_mem
        simpa [Nat.zero_add] using dropFirst_zero_eq_fls cantorRealsIn_mem hz0
      exact aux hW₁r'.symm (hdrop_eq.symm ▸ hboth))

/-- Convert `Tools.IsElemGeneric` vs `CaptureWideModels.IsElemGeneric`. -/
private theorem to_tools_elemGeneric {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {N : ZFSet.{u}} {G : Set ZFSet.{u}} (h : IsElemGeneric P N G) :
    Tools.IsElemGeneric P N G :=
  ⟨h.subset, h.one_mem, h.upward, h.directed, h.meets_dense⟩

set_option linter.longDeclaration false in
/-- `coupleFanFilter S S' X n N G_x K` is `N`-generic on `(S'.iters n).poset` whenever
`fan_winning_tree_hit` holds for every maximal antichain `𝒜 ∈ N` of `(S'.iters n).poset`. -/
theorem coupleFanFilter_isElemGeneric
    {S : RemapStageData s c P_tag δ} {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ k, restrict (S'.books k) δ = restrict (S.books k) δ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ k, CaptureIteration.Table (normPoset (S.iters k).poset) m (U k) (X k) true)
    (hUn : ∀ k, Name (roPoset (S.iters k).poset) (U_ro k))
    (hfam : ∀ k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters k).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters k).poset) hG).carrier (val G (U_ro k)))
    (hU_eq : ∀ k, ∀ G, ∀ _hG : IsGeneric (S.iters k).poset G,
      val (normFilter (S.iters k).poset G) (U k) =
        val (roFilter (S.iters k).poset G) (U_ro k))
    (hLim : ∀ k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters k).poset) G, ∀ j : ℕ,
      CaptureRank.Limits (familySystem ((hUn k).value hG) (hfam k G hG)) c.X (zfNat j))
    (hLift : ∀ k, 0 < k → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters k).poset G₁,
      let G₀ := (S.emb 0 k).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 k).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters k).poset G₁) (U_ro k) =
        familyLift (s.middle.extend (S.iters k).poset hG₁).carrier
          (val (roFilter (S.iters k).poset G₁) (iterZName S k))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) k) k)
    (htest_iff : ∀ k, ∀ a ∈ (extraZeroLift s c k).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books k) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters k).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters k).poset).P
            (normPoset (S.iters k).poset).le (X k) true)
    (hccc' : ∀ k, HasCCC s.middle.carrier (S'.iters k).poset)
    (hU0N : U_ro 0 ∈ gm.middleSubmodel)
    (hXN : ∀ k, X k ∈ gm.middleSubmodel)
    (hiterP'N : ∀ k, (S'.iters k).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ k, (S'.iters k).poset.le ∈ gm.middleSubmodel)
    (h1P'N : ∀ k, (S'.iters k).poset.one ∈ gm.middleSubmodel)
    (hEmb0N : ∀ k, (S.emb 0 k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ k, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 k).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {K : Set ZFSet.{u}} (hK : IsGeneric ((L 0).fan.system (normFilter_generic hG₀)).poset K)
    {n : ℕ} {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hbase : MatchesBase S n gm.middleSubmodel x G_x)
    (hext : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    (hGx_m : ∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier, ∀ p, p ∈ G_x ↔ p ∈ g)
    (hhit : ∀ 𝒜 ∈ gm.middleSubmodel, (S'.iters n).poset.IsMaxAntichain 𝒜 →
      IsCountableIn s.middle.carrier 𝒜 →
      ∃ a ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K, a ∈ 𝒜) :
    IsElemGeneric (S'.iters n).poset gm.middleSubmodel
      (coupleFanFilter S S' X n gm.middleSubmodel G_x K) := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix0 := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix0.aleph1]; exact h1θ
  have hδN : δ ∈ gm.middleSubmodel := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel :=
    elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨δ, hδN⟩
  let F₀ := (L 0).fan.system (normFilter_generic hG₀)
  let K_up : Set ZFSet.{u} := { T | ∃ T₁ ∈ K, T₁ ⊆ T }
  have hG' : Tools.IsElemGeneric (S'.iters n).poset gm.middleSubmodel
      (coupleFanFilter S S' X n gm.middleSubmodel G_x K) := by
    refine Tools.couple_isElemGeneric_of_maxAntichain (hccc' n) hθM hθReg h1θ hEl
      (hiterP'N n) (hiterLe'N n) (to_tools_elemGeneric hGx) ?_ ?_ ?_ ?_ ?_
    · exact fun p hp ↦ coupleFanFilter_subset p hp
    · refine ⟨(S'.iters n).poset.one_mem_P, h1P'N n, (extraZeroLift s c n).one, ∅, rfl, ?_,
        fun h ↦ let ⟨_, hy⟩ := mem_dom.mp h; (ZFSet.notMem_empty _ hy).elim⟩
      have hre : restrict (∅ : ZFSet.{u}) δ = ∅ :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      rw [hre]; exact hGx.one_mem
    · intro p q hp hqP hqN hle
      obtain ⟨hp1, hp2, b, v, rfl, hbv, hhit_v⟩ := hp
      have hp_up : ZFSet.pair b v ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K_up :=
        ⟨hp1, hp2, b, v, rfl, hbv, fun h ↦ ⟨_, hhit_v h, fun _ hz ↦ hz⟩⟩
      have hq_up := coupleFanFilter_upward mp hres L htest_iff (hXN n) hGx
        (fun hT₁ hsub2 ↦ by
          obtain ⟨T₀, hT₀K, hsub0⟩ := hT₁
          exact ⟨T₀, hT₀K, hsub0.trans hsub2⟩)
        hp_up hqP hqN hle
      obtain ⟨_, _, a, u, rfl, haGx, hhit_u⟩ := hq_up
      refine ⟨hqP, hqN, a, u, rfl, haGx, fun hδu ↦ ?_⟩
      obtain ⟨T₁, hT₁K, hsub1⟩ := hhit_u hδu
      have hu_p := (ZFSet.pair_mem_prod.mp hqP).2
      have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
        (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2
      have heuN := elemSubmodel_apply_mem_h hθM hθReg hEl
        (elemSubmodel_pair_proj_mem hθM hθReg hEl hqN).2 hδN
      have hT2P := (evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
        hU0N hXN hEmb0N hemb_appN h0N hG₀ heu heuN hx hxd hxN hGx hbase hext hGx_m).1
      exact hK.upward hT₁K hT2P (F₀.le_iff.mpr ⟨hK.subset hT₁K, hT2P, hsub1⟩)
    · intro p₁ p₂ hp₁ hp₂
      exact coupleFanFilter_directed mp R hpow_P0 hres L hUn hfam hU_eq hLim hLift htest_iff
        hδ hU0N hXN hEmb0N hemb_appN hG₀ hK hx hxd hxN hGx hbase hext hGx_m hp₁ hp₂
    · intro 𝒜 h𝒜N _ h𝒜cnt h𝒜max
      exact ⟨(S.iters n).poset.P, mp.iterP_mem n,
        fun q hq ↦ ⟨q, hq, (S.iters n).poset.le_refl q hq⟩,
        fun _ _ _ ↦ hhit 𝒜 h𝒜N h𝒜max h𝒜cnt⟩
  exact ⟨hG'.subset, hG'.one_mem, hG'.upward, hG'.directed, hG'.meets_dense⟩

/-! ### 3. Shared helpers for `IndExtFanMain.lean` -/

/-- Helper: `normElem one r ∈ W` when `r ∈ W`. -/
theorem normElem_mem_fa {W : Set ZFSet.{u}} [TransitiveModel W]
    {one r : ZFSet.{u}} (hr : r ∈ W) : normElem one r ∈ W := by
  unfold normElem; split_ifs
  · exact empty_mem W
  · exact singleton_mem hr

/-- Helper: `tuples W X (zfNat n) ⊆ tuples W (cantorRealsIn W) (zfNat n)`. -/
theorem tuples_mono_cantor_fa {W : Set ZFSet.{u}} [TransitiveModel W]
    {X y : ZFSet.{u}} {n : ℕ} (hX : X ∈ W) (hXsub : X ⊆ cantorRealsIn W)
    (hy : y ∈ tuples W X (zfNat n)) : y ∈ tuples W (cantorRealsIn W) (zfNat n) := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hf := (mem_tuples hX hnw).mp hy
  exact (mem_tuples cantorRealsIn_mem hnw).mpr
    ⟨fun z hz ↦ by
        obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub hv⟩,
      hf.2⟩

/-- Helper: every element of `ω` is countable in `W`. -/
theorem isCountableIn_of_mem_omega {W : Set ZFSet.{u}} [TransitiveModel W]
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) : IsCountableIn W k :=
  hasInjectionIn_of_subset (TransitiveModel.trans omega_mem hk) (isOrdinal_omega.isTransitive k hk)

/-- Soundness of `IsPointwiseEvalRk H` into `IsPointwiseEvalRk W` when `H ⊆ W`. -/
theorem pointwiseEvalRk_mono_fa {H W : Set ZFSet.{u}} (hHW : ∀ z ∈ H, z ∈ W)
    {C k y b : ZFSet.{u}} (h : IsPointwiseEvalRk H C k y b) :
    IsPointwiseEvalRk W C k y b := by
  obtain ⟨D, hD, α, hα, f, hf, rk, hrk, hrest⟩ := h
  exact ⟨D, hHW D hD, α, hHW α hα, f, hHW f hf, rk, hHW rk hrk, hrest⟩

/-- Bounded universal quantifier helper for `HThetaFormula`. -/
theorem ht_ball_fa {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {tA : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hA : HThetaTerm M θ tA)
    {ψ : (ℕ → ZFSet.{u}) → Prop} (hψ : HThetaFormula M θ ψ) :
    HThetaFormula M θ fun ρ ↦ ∀ x ∈ tA ρ, ψ (envCons x ρ) := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  exact (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) hA.shift).imp hψ)).of_iff
    fun ρ hρ ↦ ⟨fun h x hx ↦ h x (hH _ (hA.mem ρ hρ) hx) hx, fun h x _ hx ↦ h x hx⟩

/-- Bounded existential quantifier helper for `HThetaFormula`. -/
theorem ht_bex_fa {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {tA : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hA : HThetaTerm M θ tA)
    {ψ : (ℕ → ZFSet.{u}) → Prop} (hψ : HThetaFormula M θ ψ) :
    HThetaFormula M θ fun ρ ↦ ∃ x ∈ tA ρ, ψ (envCons x ρ) := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  exact (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) hA.shift).and hψ)).of_iff
    fun ρ hρ ↦ ⟨fun ⟨x, _, hx, hp⟩ ↦ ⟨x, hx, hp⟩,
      fun ⟨x, hx, hp⟩ ↦ ⟨x, hH _ (hA.mem ρ hρ) hx, hx, hp⟩⟩

/-- `HThetaFormula` for `sn = snoc t j`. -/
theorem ht_snoc_eq_fa {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tsn tt tj : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hsn : HThetaTerm M θ tsn) (ht : HThetaTerm M θ tt) (hj : HThetaTerm M θ tj) :
    HThetaFormula M θ fun ρ ↦ tsn ρ = snoc (tt ρ) (tj ρ) := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hfm : HThetaFormula M θ fun ρ ↦
      ∀ w ∈ heredCardLtIn M θ, w ∈ tsn ρ ↔
        w = ZFSet.pair (dom (tt ρ)) (tj ρ) ∨ w ∈ tt ρ :=
    HThetaFormula.all (HThetaFormula.iff (HThetaFormula.mem (HThetaTerm.var 0) hsn.shift)
      ((HThetaFormula.eq (HThetaTerm.var 0)
        (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 ht.shift) hj.shift)).or
        (HThetaFormula.mem (HThetaTerm.var 0) ht.shift)))
  exact hfm.of_iff fun ρ hρ ↦ by
    constructor
    · intro hall; refine ZFSet.ext fun w ↦ ?_
      have hprH : ZFSet.pair (dom (tt ρ)) (tj ρ) ∈ heredCardLtIn M θ :=
        pair_mem_heredCardLtIn hθM hθReg hωθ
          (dom_mem_heredCardLtIn_h hθM hθReg.1 (ht.mem ρ hρ))
          (hj.mem ρ hρ)
      by_cases hw : w ∈ heredCardLtIn M θ
      · rw [hall w hw]; simp [snoc, ZFSet.mem_insert_iff]
      · exact ⟨fun h1 ↦ (hw (hH _ (hsn.mem ρ hρ) h1)).elim,
          fun h2 ↦ by
            rcases ZFSet.mem_insert_iff.mp h2 with rfl | h2'
            · exact (hw hprH).elim
            · exact (hw (hH _ (ht.mem ρ hρ) h2')).elim⟩
    · intro he w _; rw [he]; simp [snoc, ZFSet.mem_insert_iff]

/-- Definability of `IsPointwiseEvalRk W C (zfNat n) y (zfNat 1)` in a transitive model `W`. -/
theorem def_pointwiseEvalRk_fa {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ} :
    Definable2 W fun C y ↦ IsPointwiseEvalRk W C (zfNat n) y (zfNat 1) := by
  have _ : zfNat.{u} n ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have _ := empty_mem W; have _ := omega_mem (M := W)
  have hord := definable1_isOrdinal (V := W)
  have hsn : Definable3 W fun t' t j ↦ t' = snocSeq t j := by
    have hd : Definable3 W fun t' t j ↦ ∀ w ∈ W,
        w ∈ t' ↔ w = ZFSet.pair (dom t) j ∨ w ∈ t := by zfdef
    refine hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun w ↦ ?_, fun h w _ ↦ ?_⟩
    · by_cases hw : w ∈ W
      · rw [h w hw]; simp [snocSeq, ZFSet.mem_insert_iff]
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h2 ↦ by
            rcases ZFSet.mem_insert_iff.mp h2 with rfl | h2'
            · exact (hw (pair_mem (dom_mem (hρ 1)) (hρ 2))).elim
            · exact (hw (TransitiveModel.trans (hρ 1) h2')).elim⟩
    · rw [h]; simp [snocSeq, ZFSet.mem_insert_iff]
  unfold IsPointwiseEvalRk
  have hd : Definable2 W fun C y ↦
      ∃ D ∈ W, ∃ α ∈ W, ∃ f ∈ W, ∃ rk ∈ W,
        α.IsOrdinal ∧ ZFSet.IsFunc D (zfNat 2) f ∧ ZFSet.IsFunc D α rk ∧
        ∅ ∈ D ∧ ZFSet.pair ∅ (zfNat 1) ∈ f ∧
        ∀ t ∈ D,
          (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
            ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j v))) ∈ C ∧
            ((apply (apply y i) j = v ∧ ZFSet.pair t (zfNat 1) ∈ f) ∨
             (apply (apply y i) j ≠ v ∧ ZFSet.pair t (zfNat 0) ∈ f))) ∨
          (ZFSet.pair t (zfNat 0) ∈ C ∧
            ∃ t' ∈ D, t' = snocSeq t (zfNat 0) ∧
              (∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair t' γ' ∈ rk) ∧
              ((ZFSet.pair t (zfNat 1) ∈ f ∧ ZFSet.pair t' (zfNat 0) ∈ f) ∨
               (ZFSet.pair t (zfNat 0) ∈ f ∧ ZFSet.pair t' (zfNat 1) ∈ f))) ∨
          (ZFSet.pair t (zfNat 1) ∈ C ∧
            (∀ m ∈ ZFSet.omega.{u}, ∃ t' ∈ D, t' = snocSeq t m ∧
              ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair t' γ' ∈ rk) ∧
            ((ZFSet.pair t (zfNat 1) ∈ f ∧
                ∃ m ∈ ZFSet.omega.{u}, ∃ t' ∈ D, t' = snocSeq t m ∧
                  ZFSet.pair t' (zfNat 1) ∈ f) ∨
             (ZFSet.pair t (zfNat 0) ∈ f ∧
                ∀ m ∈ ZFSet.omega.{u}, ∃ t' ∈ D, t' = snocSeq t m ∧
                  ZFSet.pair t' (zfNat 0) ∈ f))) := by
    zfdef [hord, hsn, def_app, app_mem]
  exact hd.of_iff fun _ _ ↦
    exists_congr fun D ↦ and_congr_right fun _ ↦
    exists_congr fun α ↦ and_congr_right fun _ ↦
    exists_congr fun f ↦ and_congr_right fun _ ↦
    exists_congr fun rk ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ forall_congr' fun t ↦ imp_congr_right fun _ ↦
    or_congr_right <| or_congr_right <| and_congr_right fun _ ↦
    and_congr_right fun hdom ↦ or_congr
      (and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦
        let ⟨t', ht', he, _⟩ := hdom m hm
        ⟨fun ⟨_, _, he', hf⟩ ↦ he' ▸ hf, fun hf ↦ ⟨t', ht', he, he.symm ▸ hf⟩⟩)
      (and_congr_right fun _ ↦ forall_congr' fun m ↦ imp_congr_right fun hm ↦
        let ⟨t', ht', he, _⟩ := hdom m hm
        ⟨fun ⟨_, _, he', hf⟩ ↦ he' ▸ hf, fun hf ↦ ⟨t', ht', he, he.symm ▸ hf⟩⟩)

/-- Helper: tree-membership pair places `q` into the countable reading set `B`. -/
theorem exists_q_in_B_of_tree_mem
    {S : RemapStageData s c P_tag δ} {X : ℕ → ZFSet.{u}} {n : ℕ} {𝒜 a b u t : ZFSet.{u}}
    (ha𝒜 : a ∈ 𝒜) (he : a = ZFSet.pair b u) (hδu : δ ∈ dom u)
    (ht : t ∈ finSeqs ZFSet.omega.{u})
    {q : ZFSet.{u}} (hqP : q ∈ (S.iters n).poset.P)
    (hm : ZFSet.pair (check ∅ t) (normElem (S.iters n).poset.one q) ∈ apply (X n) (apply u δ)) :
    q ∈ ZFSet.sep (InFanReadSet S X n 𝒜) (S.iters n).poset.P :=
  ZFSet.mem_sep.mpr ⟨hqP, .inr ⟨a, ha𝒜, b, u, he, hδu, t, ht, hm⟩⟩


end TopologyByExample.Forcing.CaptureWideModels
