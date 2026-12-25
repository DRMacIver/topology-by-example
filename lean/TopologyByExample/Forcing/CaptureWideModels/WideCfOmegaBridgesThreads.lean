/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideHooksPrepGoodModel
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Unconditional `hτ_dense` and `IsElemGeneric` for `GoodCutModel.threadsFilter`

Discharges `IndExtThreads.threadsFilter_meets_dense`'s `hτ_dense` hypothesis
directly from `WideThetaChoice` and `GoodCutModel` (complementing
`WideHooksPrepGoodModel.threadsFilter_hu'_in_M₀_auto`):

1. `assignments_eq_sUnion_prep` and `assignments_mem_M₀_of_prep`: derives
   `assignments s.ground (aleph2In s.ground) true ∈ gm.M₀` automatically from
   `prep.P ∈ gm.M₀` and `WideThetaChoice.assignments_mem_H`.
2. `ForcesPrepDense`: purely bounded forcing predicate equivalent to
   `∀ G' ∋ p, (threads hG').IsDense (val G' τ)`, definable in `H(θ)^{s.ground}`
   via `Tools.HThetaFormula.of_forcesMem` (no general-formula forcing relation
   needed inside `H(θ)`).
3. `exists_forcesPrepDense_of_dense`: extracts `p₀ ∈ s.G` with
   `ForcesPrepDense hκ τ p₀` from `(threads s.generic).IsDense (val s.G τ)` via
   the truth lemma in `s.ground[s.G]` with parameters `(gDot, τ)`.
4. `threadsFilter_hτ_dense_auto`: proves the exact `hτ_dense` hypothesis of
   `IndExtThreads.threadsFilter_meets_dense` by applying `gm.master` to the
   deciding dense set of `ForcesPrepDense` and reflecting the witness set `E`
   into `gm.M₀` via `elem_sep_mem_of_HTheta_def`.
5. `threadsFilter_isElemGeneric_auto`: combines `gm.threadsFilter_filter`,
   `gm.threadsFilter_meets_dense`, `threadsFilter_hτ_dense_auto`, and
   `threadsFilter_hu'_in_M₀_auto` into
   `IsElemGeneric (threads s.generic) gm.middleSubmodel gm.threadsFilter`.
6. `hgm_of_of_ground_params_auto`: wraps
   `WideHooksPrepGoodModel.hgm_of_of_ground_params` with `hthreads` discharged.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta Tools

/-! ### 1. `assignments ∈ gm.M₀` from `prep.P ∈ gm.M₀` -/

/-- `assignments M κ true = ⋃ (prep hκ true).P` (via singletons `{t} ∈ prep.P`). -/
theorem assignments_eq_sUnion_prep {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    assignments M κ true = ZFSet.sUnion (prep hκ true).P := by
  refine ZFSet.ext fun t ↦ ⟨fun ht ↦ ?_, fun ht ↦ ?_⟩
  · have htm : t ∈ M := ((mem_assignments hκ).mp ht).1
    refine ZFSet.mem_sUnion.mpr ⟨{t}, mem_prep.mpr
      ⟨singleton_mem htm, fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ ht,
        isCountableIn_singleton htm, fun s₁ h₁ s₂ h₂ ↦ ?_⟩,
      ZFSet.mem_singleton.mpr rfl⟩
    rw [ZFSet.mem_singleton.mp h₁, ZFSet.mem_singleton.mp h₂]
    exact coherent_self ((mem_assignments hκ).mp ht).2.2.1
  · obtain ⟨a, ha, hta⟩ := ZFSet.mem_sUnion.mp ht
    exact (mem_prep.mp ha).2.1 hta

/-- From `prep.P ∈ gm.M₀` and `WideThetaChoice`, deduce
`assignments s.ground (aleph2In s.ground) true ∈ gm.M₀`. -/
theorem assignments_mem_M₀_of_prep {s : WideSource.{u}}
    {c : Construction s.ground.carrier} (T : WideThetaChoice s c)
    (gm : GoodCutModel s T.θ)
    (hPN : (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀) :
    assignments s.ground.carrier (aleph2In s.ground.carrier) true ∈ gm.M₀ := by
  have hH := heredCardLtIn_isTransitive T.mem_ground T.reg_ground.1
  have hκ := aleph2In_mem (M := s.ground.carrier)
  have hA_eq := assignments_eq_sUnion_prep hκ
  have hfm : HThetaFormula s.ground.carrier T.θ fun ρ ↦
      ∀ w ∈ heredCardLtIn s.ground.carrier T.θ,
        w ∈ ρ 0 ↔ ∃ a ∈ ρ 1, w ∈ a :=
    HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (HThetaFormula.bex T.mem_ground T.reg_ground.1 2
        (HThetaFormula.mem (HThetaTerm.var 1) (HThetaTerm.var 0))))
  refine elem_unique_mem_of_HTheta T.mem_ground T.reg_ground T.omega_lt
    gm.M₀_elem.2.2 hfm (l := [(prep hκ true).P])
    (by intro z hz; exact (List.mem_singleton.mp hz) ▸ hPN)
    ⟨_, hPN⟩ T.assignments_mem_H fun y hyH ↦ ?_
  change (∀ w ∈ heredCardLtIn s.ground.carrier T.θ,
    w ∈ y ↔ ∃ a ∈ (prep hκ true).P, w ∈ a) ↔ _
  constructor
  · intro hall; refine ZFSet.ext fun w ↦ ?_
    by_cases hw : w ∈ heredCardLtIn s.ground.carrier T.θ
    · exact (hall w hw).trans (by rw [hA_eq, ZFSet.mem_sUnion])
    · exact ⟨fun h ↦ (hw (hH _ hyH h)).elim,
        fun h ↦ (hw (hH _ T.assignments_mem_H h)).elim⟩
  · intro he w _; rw [he, hA_eq, ZFSet.mem_sUnion]

/-! ### 2. Bounded forcing predicate for `(threads hG').IsDense (val G' τ)` -/

/-- Bounded forcing predicate expressing that `p` forces
`(threads hG').IsDense (val G' τ)` for `prep hκ true`. -/
def ForcesPrepDense {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}
    (hκ : κ ∈ M) (τ p : ZFSet.{u}) : Prop :=
  p ∈ (prep hκ true).P ∧
  ∀ q ∈ (prep hκ true).P, (prep hκ true).Le q p →
    ∀ u ∈ assignments M κ true, u ∈ q →
      ∃ q' ∈ (prep hκ true).P, (prep hκ true).Le q' q ∧
        ∃ u' ∈ assignments M κ true, u ⊆ u' ∧ u' ∈ q' ∧
          ForcesMem (prep hκ true) q' (check (prep hκ true).one u') τ

/-- Downward monotonicity of `ForcesPrepDense`. -/
theorem ForcesPrepDense.mono {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}
    {hκ : κ ∈ M} {τ p p' : ZFSet.{u}}
    (h : ForcesPrepDense hκ τ p) (hp' : p' ∈ (prep hκ true).P)
    (hle : (prep hκ true).Le p' p) :
    ForcesPrepDense hκ τ p' :=
  ⟨hp', fun q hq hqp' ↦ h.2 q hq (hqp'.trans hle)⟩

/-- Soundness: `ForcesPrepDense hκ τ p` forces `(threads hG').IsDense (val G' τ)`
in every `M`-generic extension `G'` containing `p`. -/
theorem isDense_threads_of_forcesPrepDense {M : CTM.{u}} {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) {τ p : ZFSet.{u}}
    (hτm : τ ∈ M.carrier) (hτN : IsName (prep hκ true).P τ)
    (hFD : ForcesPrepDense hκ τ p)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (prep hκ true) G') (hpG : p ∈ G') :
    (threads hG').IsDense (val G' τ) := by
  let P_prep := prep hκ true
  intro u huP
  have hu_anch : u ∈ anchors hG' := threads_P hG' ▸ huP
  have hu_ass : u ∈ assignments M.carrier κ true := anchors_sub hG' hu_anch
  obtain ⟨a, haG, hua⟩ := mem_anchors.mp hu_anch
  obtain ⟨q, hqG, hqa, hqp⟩ := hG'.directed haG hpG
  have huq : u ∈ q := (prep_le.mp hqa).2.2 hua
  let D_hit := ZFSet.sep (fun r ↦ ¬ P_prep.Compat r q ∨
    ∃ u' ∈ assignments M.carrier κ true, u ⊆ u' ∧ u' ∈ r ∧
      ForcesMem P_prep r (check P_prep.one u') τ) P_prep.P
  have hD_m : D_hit ∈ M.carrier := by
    have _ := P_prep.P_mem; have _ := P_prep.le_mem; have _ := hτm
    have _ : q ∈ M.carrier := TransitiveModel.trans P_prep.P_mem (hG'.subset hqG)
    have _ : u ∈ M.carrier := ((mem_assignments hκ).mp hu_ass).1
    have _ : assignments M.carrier κ true ∈ M.carrier := assignments_mem (wide := true) hκ
    have hfm : Definable2 M.carrier fun r u' ↦ ForcesMem P_prep r (check P_prep.one u') τ := by
      have h1 := definable3_forcesMem_tool P_prep
      have h2 : DefTerm M.carrier fun ρ ↦ check P_prep.one (ρ (1 + 1)) :=
        defTerm_check P_prep.one_mem (DefTerm.var (1 + 1))
      have h3 : Definable3 M.carrier fun r u' b ↦
          ∃ c ∈ M.carrier, c = check P_prep.one u' ∧ ForcesMem P_prep r c b :=
        DefinablePred.of_iff (by zfdef [h1, h2]) fun _ _ ↦ Iff.rfl
      have h4 : Definable3 M.carrier fun r u' b ↦
          ForcesMem P_prep r (check P_prep.one u') b :=
        h3.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, hc, hf⟩ ↦ by dsimp only; rwa [← hc],
            fun hf ↦ ⟨_, check_mem P_prep.one_mem (hρ 1), rfl, hf⟩⟩
      zfdef [h4]
    have hle := CapturePatterns.le_def P_prep
    exact sep_mem_of_definable (by zfdef [hle, hfm, compat_def P_prep]) P_prep.P_mem
  have hD_den : P_prep.IsDense D_hit := fun r hr ↦ by
    by_cases hc : P_prep.Compat r q
    · obtain ⟨w, hw, hwr, hwq⟩ := hc
      obtain ⟨q', hq', hq'w, wit⟩ :=
        hFD.2 w hw (hwq.trans hqp) u hu_ass ((prep_le.mp hwq).2.2 huq)
      exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', .inr wit⟩, hq'w.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hc⟩, P_prep.le_refl r hr⟩
  obtain ⟨q', hq'G, hq'D⟩ := hG'.meets_dense D_hit hD_m hD_den
  obtain ⟨u', hu'_ass, huu', hu'q', hfm⟩ :=
    (ZFSet.mem_sep.mp hq'D).2.resolve_left (fun h ↦ h (hG'.compat hq'G hqG))
  have hu'_P : u' ∈ (threads hG').P :=
    (threads_P hG').symm ▸ mem_anchors.mpr ⟨q', hq'G, hu'q'⟩
  have hu'_D : u' ∈ val G' τ := by
    have hu'_m : u' ∈ M.carrier := ((mem_assignments hκ).mp hu'_ass).1
    have htr := truth_mem hG' (check_mem P_prep.one_mem hu'_m) hτm
      (isName_check P_prep.one_mem_P u') hτN
    rw [val_check hG'.one_mem] at htr
    exact htr.mpr ⟨q', hq'G, hfm⟩
  exact ⟨u', hu'_D, System.le_iff.mpr ⟨hu'_P, huP, huu'⟩⟩

/-- From `(threads hG).IsDense (val G τ)`, the truth lemma extracts `p₀ ∈ G`
satisfying `ForcesPrepDense hκ τ p₀`. -/
theorem exists_forcesPrepDense_of_dense {M : CTM.{u}} {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (prep hκ true) G)
    {τ : ZFSet.{u}} (hτm : τ ∈ M.carrier) (hτN : IsName (prep hκ true).P τ)
    (hd : (threads hG).IsDense (val G τ)) :
    ∃ p₀ ∈ G, ForcesPrepDense hκ τ p₀ := by
  let P_prep := prep hκ true
  let isAnch (v g : ℕ) : ZFFormula := .ex (.and (.mem 0 (g + 1)) (.mem (v + 1) 0))
  let isSub (u v : ℕ) : ZFFormula := .all (.imp (.mem 0 (u + 1)) (.mem 0 (v + 1)))
  let φ_dense : ZFFormula :=
    .all (.imp (isAnch 0 1) (.ex (.and (.mem 0 3) (.and (isAnch 0 2) (isSub 1 0)))))
  have hreal_iff : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P_prep G'),
      Realize (M.extend P_prep hG').carrier φ_dense
        (val G' ∘ envCons (gDot P_prep.P P_prep.one) (fun _ ↦ τ)) ↔
      (threads hG').IsDense (val G' τ) := fun {G'} hG' ↦ by
    have hg_iff : ∀ a, a ∈ val G' (gDot P_prep.P P_prep.one) ↔ a ∈ G' := fun a ↦ by
      rw [mem_val]; constructor
      · rintro ⟨_, p, hsp, hpG, rfl⟩
        obtain ⟨p', _, he⟩ := mem_gDot.mp hsp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rwa [val_check hG'.one_mem]
      · intro haG
        exact ⟨check P_prep.one a, a, mem_gDot.mpr ⟨a, hG'.subset haG, rfl⟩,
          haG, val_check hG'.one_mem a⟩
    have hW : ∀ {x y : ZFSet.{u}}, x ∈ (M.extend P_prep hG').carrier → y ∈ x →
        y ∈ (M.extend P_prep hG').carrier := fun hx hy ↦ TransitiveModel.trans hx hy
    have hsub := subset_genericExtension P_prep hG'.one_mem
    have hanc_iff : ∀ u, u ∈ (M.extend P_prep hG').carrier →
        ((∃ a ∈ (M.extend P_prep hG').carrier,
          a ∈ val G' (gDot P_prep.P P_prep.one) ∧ u ∈ a) ↔ u ∈ (threads hG').P) :=
      fun u _ ↦ by
        rw [threads_P hG', mem_anchors]
        exact exists_congr fun a ↦
          ⟨fun ⟨_, hg, hu⟩ ↦ ⟨(hg_iff a).mp hg, hu⟩,
           fun ⟨haG, hu⟩ ↦ ⟨hsub (TransitiveModel.trans P_prep.P_mem (hG'.subset haG)),
             (hg_iff a).mpr haG, hu⟩⟩
    simp only [φ_dense, isAnch, isSub, realize_all, realize_imp, realize_ex,
      realize_and, realize_mem, Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · intro hall u huP
      have huW : u ∈ (M.extend P_prep hG').carrier := by
        obtain ⟨a, haG, hua⟩ := mem_anchors.mp (threads_P hG' ▸ huP)
        exact hW (hsub (TransitiveModel.trans P_prep.P_mem (hG'.subset haG))) hua
      obtain ⟨u', hu'W, hu'τ, hanc', hsub'⟩ := hall u huW ((hanc_iff u huW).mpr huP)
      have hu'_P := (hanc_iff u' hu'W).mp hanc'
      exact ⟨u', hu'τ, System.le_iff.mpr ⟨hu'_P, huP, fun z hz ↦ hsub' z (hW huW hz) hz⟩⟩
    · intro hd' u huW hanc
      have huP := (hanc_iff u huW).mp hanc
      obtain ⟨u', hu'τ, hle⟩ := hd' u huP
      have hu'_P : u' ∈ (threads hG').P := hle.mem_left
      have hu'_W : u' ∈ (M.extend P_prep hG').carrier := by
        obtain ⟨a, haG, hu'a⟩ := mem_anchors.mp (threads_P hG' ▸ hu'_P)
        exact hW (hsub (TransitiveModel.trans P_prep.P_mem (hG'.subset haG))) hu'a
      exact ⟨u', hu'_W, hu'τ, (hanc_iff u' hu'_W).mpr hu'_P,
        fun z _ hz ↦ (System.le_iff.mp hle).2.2 hz⟩
  have hρM : ∀ i, envCons (gDot P_prep.P P_prep.one) (fun _ ↦ τ) i ∈ M.carrier := fun
    | 0 => gDot_mem P_prep | _ + 1 => hτm
  have hρN : ∀ i, IsName P_prep.P (envCons (gDot P_prep.P P_prep.one) (fun _ ↦ τ) i) := fun
    | 0 => isName_gDot P_prep.one_mem_P | _ + 1 => hτN
  obtain ⟨p₀, hp₀G, hp₀F⟩ :=
    (truth_lemma hG φ_dense hρM hρN).mp ((hreal_iff hG).mpr hd)
  refine ⟨p₀, hp₀G, hG.subset hp₀G, fun q hq hqp u hu_ass huq ↦ ?_⟩
  obtain ⟨G', hG', hqG'⟩ := exists_generic M P_prep hq
  have hp₀G' : p₀ ∈ G' := hG'.upward hqG' (hG.subset hp₀G) hqp
  have hd' : (threads hG').IsDense (val G' τ) :=
    (hreal_iff hG').mp ((forces_iff_forall_generic M P_prep φ_dense (hG.subset hp₀G)
      hρM hρN).mp hp₀F G' hG' hp₀G')
  have hu_P : u ∈ (threads hG').P := (threads_P hG').symm ▸ mem_anchors.mpr ⟨q, hqG', huq⟩
  obtain ⟨u', hu'D, hu'u⟩ := hd' u hu_P
  have hu'_anch : u' ∈ anchors hG' := threads_P hG' ▸ hu'u.mem_left
  have hu'_ass : u' ∈ assignments M.carrier κ true := anchors_sub hG' hu'_anch
  have hu'_m : u' ∈ M.carrier := ((mem_assignments hκ).mp hu'_ass).1
  obtain ⟨b, hbG', hu'b⟩ := mem_anchors.mp hu'_anch
  have htr := truth_mem hG' (check_mem P_prep.one_mem hu'_m) hτm
    (isName_check P_prep.one_mem_P u') hτN
  rw [val_check hG'.one_mem] at htr
  obtain ⟨c, hcG', hfm⟩ := htr.mp hu'D
  obtain ⟨w, hwG', hwq, hwb⟩ := hG'.directed hqG' hbG'
  obtain ⟨q', hq'G', hq'w, hq'c⟩ := hG'.directed hwG' hcG'
  exact ⟨q', hG'.subset hq'G', hq'w.trans hwq, u', hu'_ass,
    (System.le_iff.mp hu'u).2.2, (prep_le.mp (hq'w.trans hwb)).2.2 hu'b,
    ForcesMem.mono hfm hq'c⟩

/-! ### 3. Unconditional `hτ_dense` and `threadsFilter_isElemGeneric_auto` -/

/-- Exact `HThetaFormula` for `ForcesPrepDense`. -/
private theorem htheta_forcesPrepDense {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) :
    HThetaFormula M θ fun ρ ↦
      ρ 0 ∈ ρ 1 ∧
      ∀ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∈ ρ 2 →
        ∀ u ∈ ρ 3, u ∈ q →
          ∃ q' ∈ ρ 1, ZFSet.pair q' q ∈ ρ 2 ∧
            ∃ u' ∈ ρ 3, u ⊆ u' ∧ u' ∈ q' ∧
              ForcesMemRel M (ρ 1) (ρ 2) q' (check (ρ 4) u') (ρ 5) := by
  have h_fm : HThetaFormula M θ fun ρ ↦
      ForcesMemRel M (ρ 0) (ρ 1) (ρ 2) (check (ρ 3) (ρ 4)) (ρ 5) :=
    HThetaFormula.of_forcesMem hθM hθReg hωθ
      (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)
      (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 4))
      (HThetaTerm.var 5)
  have h_sub : HThetaFormula M θ fun ρ ↦ ρ 0 ⊆ ρ 1 := by htheta_auto
  have h_le : HThetaFormula M θ fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 := by htheta_auto
  have h_mem : HThetaFormula M θ fun ρ ↦ ρ 0 ∈ ρ 1 := by htheta_auto
  have h_inner : HThetaFormula M θ fun ρ ↦
      ∃ q' ∈ ρ 3, ZFSet.pair q' (ρ 1) ∈ ρ 4 ∧
        ∃ u' ∈ ρ 5, ρ 0 ⊆ u' ∧ u' ∈ q' ∧
          ForcesMemRel M (ρ 3) (ρ 4) q' (check (ρ 6) u') (ρ 7) :=
    HThetaFormula.bex hθM hθReg.1 3
      ((h_le.reindex fun | 0 => 0 | 1 => 2 | _ => 5).and
        (HThetaFormula.bex hθM hθReg.1 6
          ((h_sub.reindex fun | 0 => 2 | _ => 0).and
            ((h_mem.reindex fun | 0 => 0 | _ => 1).and
              (h_fm.reindex fun
                | 0 => 5 | 1 => 6 | 2 => 1 | 3 => 8 | 4 => 0 | _ => 9)))))
  exact (h_mem.and
    (HThetaFormula.ball hθM hθReg.1 1
      ((h_le.reindex fun | 0 => 0 | 1 => 1 | _ => 3).imp
        (HThetaFormula.ball hθM hθReg.1 4
          ((h_mem.reindex fun | 0 => 0 | _ => 1).imp h_inner)))))

/-- Exact `Definable1` for `ForcesPrepDense`. -/
private theorem definable1_forcesPrepDense {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ τ : ZFSet.{u}} (hκ : κ ∈ M) (hτm : τ ∈ M) :
    Definable1 M (ForcesPrepDense hκ τ) := by
  let P_prep := prep hκ true
  have _ := P_prep.P_mem; have _ := P_prep.le_mem; have _ := hτm
  have _ : assignments M κ true ∈ M := assignments_mem (wide := true) hκ
  have hfm : Definable2 M fun q' u' ↦ ForcesMem P_prep q' (check P_prep.one u') τ := by
    have h1 := definable3_forcesMem_tool P_prep
    have h2 : DefTerm M fun ρ ↦ check P_prep.one (ρ (1 + 1)) :=
      defTerm_check P_prep.one_mem (DefTerm.var (1 + 1))
    have h3 : Definable3 M fun q' u' b ↦
        ∃ c ∈ M, c = check P_prep.one u' ∧ ForcesMem P_prep q' c b :=
      DefinablePred.of_iff (by zfdef [h1, h2]) fun _ _ ↦ Iff.rfl
    have h4 : Definable3 M fun q' u' b ↦ ForcesMem P_prep q' (check P_prep.one u') b :=
      h3.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, hc, hf⟩ ↦ by dsimp only; rwa [← hc],
          fun hf ↦ ⟨_, check_mem P_prep.one_mem (hρ 1), rfl, hf⟩⟩
    zfdef [h4]
  have hle := CapturePatterns.le_def P_prep
  unfold ForcesPrepDense
  zfdef [hle, hfm]

/-- Reflect the marked-condition witness set `E_wit` into `gm.M₀`. -/
private theorem witPred_sep_mem_M₀ {s : WideSource.{u}}
    {c : Construction s.ground.carrier} (T : WideThetaChoice s c)
    (gm : GoodCutModel s T.θ)
    (hPN : (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀)
    (hLN : (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀)
    (hAN : assignments s.ground.carrier (aleph2In s.ground.carrier) true ∈ gm.M₀)
    (h1M₀ : (prep (aleph2In_mem (M := s.ground.carrier)) true).one ∈ gm.M₀)
    {p₁ τ : ZFSet.{u}} (hp₁M₀ : p₁ ∈ gm.M₀) (hτM₀ : τ ∈ gm.M₀) :
    ZFSet.sep (fun p ↦ ∃ a ∈ (prep (aleph2In_mem (M := s.ground.carrier)) true).P,
      ∃ u ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
        p = ZFSet.pair a u ∧
        (¬ (prep (aleph2In_mem (M := s.ground.carrier)) true).Compat a p₁ ∨
          ((prep (aleph2In_mem (M := s.ground.carrier)) true).Le a p₁ ∧
            ∃ u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
              u' ⊆ u ∧ u' ∈ a ∧
              ForcesMem (prep (aleph2In_mem (M := s.ground.carrier)) true) a
                (check (prep (aleph2In_mem (M := s.ground.carrier)) true).one u') τ)))
      (distinguished (aleph2In_mem (M := s.ground.carrier))).P ∈ gm.M₀ := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  let Q_dist := distinguished hκ
  let A := assignments s.ground.carrier (aleph2In s.ground.carrier) true
  have hEl := gm.M₀_elem.2.2
  have hτm : τ ∈ s.ground.carrier :=
    ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp (hEl.1 hτM₀)).1
  have hp₁m : p₁ ∈ s.ground.carrier :=
    ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp (hEl.1 hp₁M₀)).1
  let WitPred (p : ZFSet.{u}) : Prop :=
    ∃ a ∈ P_prep.P, ∃ u ∈ A, p = ZFSet.pair a u ∧
      (¬ P_prep.Compat a p₁ ∨ (P_prep.Le a p₁ ∧
        ∃ u' ∈ A, u' ⊆ u ∧ u' ∈ a ∧ ForcesMem P_prep a (check P_prep.one u') τ))
  have hWit_def : Definable1 s.ground.carrier WitPred := by
    have _ := P_prep.P_mem; have _ := P_prep.le_mem; have _ := hτm
    have _ : A ∈ s.ground.carrier := assignments_mem (wide := true) hκ
    have _ : p₁ ∈ s.ground.carrier := hp₁m
    have hfm : Definable2 s.ground.carrier fun a u' ↦
        ForcesMem P_prep a (check P_prep.one u') τ := by
      have h1 := definable3_forcesMem_tool P_prep
      have h2 : DefTerm s.ground.carrier fun ρ ↦ check P_prep.one (ρ (1 + 1)) :=
        defTerm_check P_prep.one_mem (DefTerm.var (1 + 1))
      have h3 : Definable3 s.ground.carrier fun a u' b ↦
          ∃ c ∈ s.ground.carrier, c = check P_prep.one u' ∧ ForcesMem P_prep a c b :=
        DefinablePred.of_iff (by zfdef [h1, h2]) fun _ _ ↦ Iff.rfl
      have h4 : Definable3 s.ground.carrier fun a u' b ↦
          ForcesMem P_prep a (check P_prep.one u') b :=
        h3.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, hc, hf⟩ ↦ by dsimp only; rwa [← hc],
            fun hf ↦ ⟨_, check_mem P_prep.one_mem (hρ 1), rfl, hf⟩⟩
      zfdef [h4]
    have hle := CapturePatterns.le_def P_prep
    unfold WitPred ForcingPoset.Compat
    zfdef [hle, hfm]
  have hWit_ht : HThetaFormula s.ground.carrier T.θ fun ρ ↦
      ∃ a ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair a u ∧
        ((¬ ∃ w ∈ ρ 1, ZFSet.pair w a ∈ ρ 3 ∧ ZFSet.pair w (ρ 4) ∈ ρ 3) ∨
          (ZFSet.pair a (ρ 4) ∈ ρ 3 ∧
            ∃ u' ∈ ρ 2, u' ⊆ u ∧ u' ∈ a ∧
              ForcesMemRel s.ground.carrier (ρ 1) (ρ 3) a (check (ρ 5) u') (ρ 6))) := by
    have h_fm := HThetaFormula.of_forcesMem T.mem_ground T.reg_ground T.omega_lt
      (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)
      (HThetaTerm.check T.mem_ground T.reg_ground T.omega_lt (HThetaTerm.var 3) (HThetaTerm.var 4))
      (HThetaTerm.var 5)
    have h_eq : HThetaFormula s.ground.carrier T.θ fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2) :=
      HThetaFormula.eq (HThetaTerm.var 0)
        (HThetaTerm.pair T.mem_ground T.reg_ground T.omega_lt
          (HThetaTerm.var 1) (HThetaTerm.var 2))
    have h_le : HThetaFormula s.ground.carrier T.θ fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 :=
      HThetaFormula.mem
        (HThetaTerm.pair T.mem_ground T.reg_ground T.omega_lt
          (HThetaTerm.var 0) (HThetaTerm.var 1))
        (HThetaTerm.var 2)
    have h_sub : HThetaFormula s.ground.carrier T.θ fun ρ ↦ ρ 0 ⊆ ρ 1 :=
      (HThetaFormula.ball T.mem_ground T.reg_ground.1 0
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2))).of_iff fun _ _ ↦ Iff.rfl
    have h_mem : HThetaFormula s.ground.carrier T.θ fun ρ ↦ ρ 0 ∈ ρ 1 :=
      HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)
    have h_nc : HThetaFormula s.ground.carrier T.θ fun ρ ↦
        ¬ ∃ w ∈ ρ 3, ZFSet.pair w (ρ 1) ∈ ρ 5 ∧ ZFSet.pair w (ρ 6) ∈ ρ 5 :=
      (HThetaFormula.bex T.mem_ground T.reg_ground.1 3
        ((h_le.reindex fun | 0 => 0 | 1 => 2 | _ => 6).and
          (h_le.reindex fun | 0 => 0 | 1 => 7 | _ => 6))).not
    have h_rhs : HThetaFormula s.ground.carrier T.θ fun ρ ↦
        ZFSet.pair (ρ 1) (ρ 6) ∈ ρ 5 ∧
          ∃ u' ∈ ρ 4, u' ⊆ ρ 0 ∧ u' ∈ ρ 1 ∧
            ForcesMemRel s.ground.carrier (ρ 3) (ρ 5) (ρ 1) (check (ρ 7) u') (ρ 8) :=
      (h_le.reindex fun | 0 => 1 | 1 => 6 | _ => 5).and
        (HThetaFormula.bex T.mem_ground T.reg_ground.1 4
          ((h_sub.reindex fun | 0 => 0 | _ => 1).and
            ((h_mem.reindex fun | 0 => 0 | _ => 2).and
              (h_fm.reindex fun
                | 0 => 4 | 1 => 6 | 2 => 2 | 3 => 8 | 4 => 0 | _ => 9))))
    exact HThetaFormula.bex T.mem_ground T.reg_ground.1 1
      (HThetaFormula.bex T.mem_ground T.reg_ground.1 3
        ((h_eq.reindex fun | 0 => 2 | 1 => 1 | _ => 0).and (h_nc.or h_rhs)))
  exact elem_sep_mem_of_HTheta_def T.mem_ground T.reg_ground T.omega_lt hEl gm.dist_P_mem
    hWit_ht hWit_def [P_prep.P, A, P_prep.le, p₁, P_prep.one, τ]
    (by intro z hz
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hPN
        · exact hAN
        · exact hLN
        · exact hp₁M₀
        · exact h1M₀
        · exact hτM₀) fun _ _ ↦ by
      simp only [ForcingPoset.Compat, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, forcesMemRel_iff P_prep]
      exact Iff.rfl

/-- Unconditional discharge of `IndExtThreads.threadsFilter_meets_dense`'s
`hτ_dense` hypothesis for any `GoodCutModel s T.θ` containing `prep.P` and `prep.le`. -/
theorem threadsFilter_hτ_dense_auto {s : WideSource.{u}}
    {c : Construction s.ground.carrier} (T : WideThetaChoice s c)
    (gm : GoodCutModel s T.θ)
    (hPN : (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀)
    (hLN : (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀) :
    ∀ D ∈ gm.middleSubmodel, (threads s.generic).IsDense D →
      ∃ τ ∈ gm.M₀, IsName (prep (aleph2In_mem (M := s.ground.carrier)) true).P τ ∧
        val s.G τ = D ∧
        ∃ p₁ ∈ s.G, p₁ ∈ gm.M₀ ∧
          (∀ G', ∀ hG' : IsGeneric (prep (aleph2In_mem (M := s.ground.carrier)) true) G',
            p₁ ∈ G' → (threads hG').IsDense (val G' τ)) ∧
          ZFSet.sep (fun p ↦ ∃ a ∈ (prep (aleph2In_mem (M := s.ground.carrier)) true).P,
            ∃ u ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
              p = ZFSet.pair a u ∧
              (¬ (prep (aleph2In_mem (M := s.ground.carrier)) true).Compat a p₁ ∨
                ((prep (aleph2In_mem (M := s.ground.carrier)) true).Le a p₁ ∧
                  ∃ u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
                    u' ⊆ u ∧ u' ∈ a ∧
                    ForcesMem (prep (aleph2In_mem (M := s.ground.carrier)) true) a
                      (check (prep (aleph2In_mem (M := s.ground.carrier)) true).one u') τ)))
            (distinguished (aleph2In_mem (M := s.ground.carrier))).P ∈ gm.M₀ := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  let Q_dist := distinguished hκ
  let A := assignments s.ground.carrier (aleph2In s.ground.carrier) true
  have hEl := gm.M₀_elem.2.2
  have hAN : A ∈ gm.M₀ := assignments_mem_M₀_of_prep T gm hPN
  have h0M₀ : (∅ : ZFSet.{u}) ∈ gm.M₀ :=
    elemSubmodel_empty_mem T.mem_ground T.reg_ground T.omega_lt hEl ⟨_, hPN⟩
  have h1M₀ : P_prep.one ∈ gm.M₀ := by
    have : P_prep.one = ∅ := rfl
    rwa [this]
  intro D hDN hDD
  obtain ⟨τ, hτM₀, hτN, hτV⟩ :=
    (mem_genericSubmodel_iff P_prep s.generic.one_mem).mp hDN
  have hτm : τ ∈ s.ground.carrier :=
    ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp (hEl.1 hτM₀)).1
  obtain ⟨p₀, hp₀G, hp₀FD⟩ :=
    exists_forcesPrepDense_of_dense hκ s.generic hτm hτN (hτV.symm ▸ hDD)
  let Dec (p : ZFSet.{u}) : Prop :=
    ForcesPrepDense hκ τ p ∨ ∀ q ∈ P_prep.P, P_prep.Le q p → ¬ ForcesPrepDense hκ τ q
  let E_dec := ZFSet.sep Dec P_prep.P
  have hDec_def : Definable1 s.ground.carrier Dec := by
    have hfd := definable1_forcesPrepDense hκ hτm
    have _ := P_prep.P_mem; have _ := P_prep.le_mem
    have hle := CapturePatterns.le_def P_prep
    unfold Dec; zfdef [hfd, hle]
  have hDec_ht : HThetaFormula s.ground.carrier T.θ fun ρ ↦
      (ρ 0 ∈ ρ 1 ∧
        ∀ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∈ ρ 2 →
          ∀ u ∈ ρ 3, u ∈ q →
            ∃ q' ∈ ρ 1, ZFSet.pair q' q ∈ ρ 2 ∧
              ∃ u' ∈ ρ 3, u ⊆ u' ∧ u' ∈ q' ∧
                ForcesMemRel s.ground.carrier (ρ 1) (ρ 2) q' (check (ρ 4) u') (ρ 5)) ∨
      (∀ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∈ ρ 2 →
        ¬ (q ∈ ρ 1 ∧
          ∀ q₂ ∈ ρ 1, ZFSet.pair q₂ q ∈ ρ 2 →
            ∀ u ∈ ρ 3, u ∈ q₂ →
              ∃ q' ∈ ρ 1, ZFSet.pair q' q₂ ∈ ρ 2 ∧
                ∃ u' ∈ ρ 3, u ⊆ u' ∧ u' ∈ q' ∧
                  ForcesMemRel s.ground.carrier (ρ 1) (ρ 2) q' (check (ρ 4) u') (ρ 5))) := by
    have hfd := htheta_forcesPrepDense T.mem_ground T.reg_ground T.omega_lt
    have hle : HThetaFormula s.ground.carrier T.θ fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 :=
      HThetaFormula.mem (HThetaTerm.pair T.mem_ground T.reg_ground T.omega_lt
        (HThetaTerm.var 0) (HThetaTerm.var 1)) (HThetaTerm.var 2)
    exact hfd.or (HThetaFormula.ball T.mem_ground T.reg_ground.1 1
      ((hle.reindex fun | 0 => 0 | 1 => 1 | _ => 3).imp
        (hfd.reindex fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6).not))
  have hE_dec_M₀ : E_dec ∈ gm.M₀ :=
    elem_sep_mem_of_HTheta_def T.mem_ground T.reg_ground T.omega_lt hEl hPN hDec_ht hDec_def
      [P_prep.P, P_prep.le, A, P_prep.one, τ]
      (by intro z hz
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hPN
          · exact hLN
          · exact hAN
          · exact h1M₀
          · exact hτM₀)
      fun p _ ↦ by
        simp only [Dec, ForcesPrepDense, envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, forcesMemRel_iff P_prep]
        exact Iff.rfl
  have hE_dec_dense : P_prep.IsDense E_dec := fun p hp ↦ by
    by_cases h : ∃ q ∈ P_prep.P, P_prep.Le q p ∧ ForcesPrepDense hκ τ q
    · obtain ⟨q, hq, hqp, hfd⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hfd⟩, hqp⟩
    · refine ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp hfd ↦ h ⟨q, hq, hqp, hfd⟩⟩,
        P_prep.le_refl p hp⟩
  let E_m := ZFSet.sep (fun p ↦ ∃ a ∈ E_dec, ∃ t ∈ A, p = ZFSet.pair a t) Q_dist.P
  have hEm_def : Definable1 s.ground.carrier fun p ↦
      ∃ a ∈ E_dec, ∃ t ∈ A, p = ZFSet.pair a t := by
    have _ : E_dec ∈ s.ground.carrier :=
      ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp (hEl.1 hE_dec_M₀)).1
    have _ : A ∈ s.ground.carrier := assignments_mem (wide := true) hκ
    zfdef
  have hEm_ht : HThetaFormula s.ground.carrier T.θ fun ρ ↦
      ∃ a ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair a t :=
    HThetaFormula.bex T.mem_ground T.reg_ground.1 1
      (HThetaFormula.bex T.mem_ground T.reg_ground.1 3
        (HThetaFormula.eq (HThetaTerm.var 2)
          (HThetaTerm.pair T.mem_ground T.reg_ground T.omega_lt
            (HThetaTerm.var 1) (HThetaTerm.var 0))))
  have hEm_M₀ : E_m ∈ gm.M₀ :=
    elem_sep_mem_of_HTheta_def T.mem_ground T.reg_ground T.omega_lt hEl gm.dist_P_mem
      hEm_ht hEm_def [E_dec, A] (by simp [hE_dec_M₀, hAN]) fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
  have hEm_dense : Q_dist.IsDense E_m := fun p hp ↦ by
    obtain ⟨a, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (marked_sub hκ true hp)
    have hm : Marked hκ a t true := mem_marked.mp hp
    have hins_le : P_prep.Le (insert t a) a := insert_prep hm.family hm.assignment hm.coherent
    obtain ⟨b, hbE, hb_ins⟩ := hE_dec_dense (insert t a) hins_le.mem_left
    have hba : a ⊆ b := fun _ h ↦ (prep_le.mp hb_ins).2.2 (ZFSet.mem_insert_of_mem _ h)
    have htb_in : t ∈ b := (prep_le.mp hb_ins).2.2 (ZFSet.mem_insert _ _)
    obtain ⟨tb, -, htb_m⟩ := exists_marked_of_prep hκ hb_ins.mem_left
    have hcoh : Coherent t tb := (htb_m.coherent t htb_in).symm
    obtain ⟨t', ht'_a, htt', ht'_m⟩ := exists_marked_override hκ htb_m hm.assignment hcoh
    exact ⟨ZFSet.pair b t', ZFSet.mem_sep.mpr ⟨mem_marked.mpr ht'_m, b, hbE, t', ht'_a, rfl⟩,
      (marked_le ht'_m hm).mpr ⟨hba, htt'⟩⟩
  obtain ⟨r, hrEm, hrM₀, hqr⟩ := gm.master E_m hEm_M₀ hEm_dense
  obtain ⟨_, p₁, hp₁E, t', -, rfl⟩ := ZFSet.mem_sep.mp hrEm
  have hp₁M₀ : p₁ ∈ gm.M₀ :=
    (elemSubmodel_pair_proj_mem T.mem_ground T.reg_ground hEl hrM₀).1
  have hqp₁ : P_prep.Le gm.q p₁ :=
    prep_le.mpr ⟨gm.marked.family, (mem_marked.mp (distinguished_le.mp hqr).2.1).family,
      ((marked_le gm.marked (mem_marked.mp (distinguished_le.mp hqr).2.1)).mp hqr).1⟩
  have hp₁G : p₁ ∈ s.G := s.generic.upward gm.q_mem_G (ZFSet.sep_subset hp₁E) hqp₁
  have hp₁FD : ForcesPrepDense hκ τ p₁ := by
    rcases (ZFSet.mem_sep.mp hp₁E).2 with hfd | hno
    · exact hfd
    · exfalso
      obtain ⟨w, hwG, hwp₁, hwp₀⟩ := s.generic.directed hp₁G hp₀G
      exact hno w (s.generic.subset hwG) hwp₁ (hp₀FD.mono (s.generic.subset hwG) hwp₀)
  exact ⟨τ, hτM₀, hτN, hτV, p₁, hp₁G, hp₁M₀,
    fun G' hG' hp₁G' ↦ isDense_threads_of_forcesPrepDense hκ hτm hτN hp₁FD hG' hp₁G',
    witPred_sep_mem_M₀ T gm hPN hLN hAN h1M₀ hp₁M₀ hτM₀⟩

/-- Unconditional `IsElemGeneric (threads s.generic) gm.middleSubmodel gm.threadsFilter`
from `WideThetaChoice` and `prep.P, prep.le ∈ gm.M₀`. -/
theorem threadsFilter_isElemGeneric_auto {s : WideSource.{u}}
    {c : Construction s.ground.carrier} (T : WideThetaChoice s c)
    (gm : GoodCutModel s T.θ)
    (hPN : (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀)
    (hLN : (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀) :
    IsElemGeneric (threads s.generic) gm.middleSubmodel gm.threadsFilter := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  let Q_dist := distinguished hκ
  have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
  have h1θ : aleph1In s.ground.carrier ∈ T.θ := by
    rw [← hfix.aleph1]; exact T.aleph1_lt
  obtain ⟨hsub, hone, hup, hdir⟩ :=
    gm.threadsFilter_filter T.pow_prep_H hPN hLN T.reg_middle
  refine ⟨hsub, hone, hup, hdir, fun D hDN hDD ↦ ?_⟩
  obtain ⟨τ, hτM₀, hτN, hτV, p₁, hp₁G, _, hp₁D, hE_M₀⟩ :=
    threadsFilter_hτ_dense_auto T gm hPN hLN D hDN hDD
  have hτ_m : τ ∈ s.ground.carrier :=
    ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp (gm.M₀_elem.2.2.1 hτM₀)).1
  let E := ZFSet.sep (fun p ↦ ∃ a ∈ P_prep.P,
    ∃ u ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
      p = ZFSet.pair a u ∧
      (¬ P_prep.Compat a p₁ ∨
        (P_prep.Le a p₁ ∧
          ∃ u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
            u' ⊆ u ∧ u' ∈ a ∧ ForcesMem P_prep a (check P_prep.one u') τ)))
    Q_dist.P
  have hE_dense : Q_dist.IsDense E := by
    intro p hp
    obtain ⟨a, _, u, _, rfl⟩ := ZFSet.mem_prod.mp (marked_sub hκ true hp)
    have hm : Marked hκ a u true := mem_marked.mp hp
    have hins_le : P_prep.Le (insert u a) a := insert_prep hm.family hm.assignment hm.coherent
    have hmq_ins : Marked hκ (insert u a) u true :=
      ⟨hins_le.mem_left, hm.assignment,
       fun s₀ hs₀ k hk ↦ (ZFSet.mem_insert_iff.mp hs₀).elim
         (fun he ↦ he ▸ hk) (fun h ↦ hm.covers s₀ h hk),
       fun s₀ hs₀ ↦ (ZFSet.mem_insert_iff.mp hs₀).elim
         (fun he ↦ by
           subst he; exact coherent_self ((mem_assignments hκ).mp hm.assignment).2.2.1)
         (fun h ↦ hm.coherent s₀ h)⟩
    have hle_ins : Q_dist.Le (ZFSet.pair (insert u a) u) (ZFSet.pair a u) :=
      (marked_le hmq_ins hm).mpr ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h⟩
    by_cases hc : P_prep.Compat (insert u a) p₁
    · obtain ⟨a₁, ha₁P, ha₁_ins, ha₁p₁⟩ := hc
      obtain ⟨G', hG', ha₁G'⟩ := exists_generic s.ground P_prep ha₁P
      have hp₁G' : p₁ ∈ G' := hG'.upward ha₁G' ha₁p₁.mem_right ha₁p₁
      have hu_a₁ : u ∈ a₁ := (prep_le.mp ha₁_ins).2.2 (ZFSet.mem_insert _ _)
      have hu_th : u ∈ (threads hG').P :=
        (threads_P hG').symm ▸ mem_anchors.mpr ⟨a₁, ha₁G', hu_a₁⟩
      obtain ⟨u', hu'D, hu'u⟩ := hp₁D G' hG' hp₁G' u hu_th
      have hu'_anch : u' ∈ anchors hG' := (threads_P hG') ▸ hu'u.mem_left
      have hu'_ass : u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true :=
        anchors_sub hG' hu'_anch
      have hu'_m : u' ∈ s.ground.carrier := ((mem_assignments hκ).mp hu'_ass).1
      obtain ⟨b₁, hb₁G', hu'b₁⟩ := mem_anchors.mp hu'_anch
      have hfm_ex : ∃ b₂ ∈ G', ForcesMem P_prep b₂ (check P_prep.one u') τ := by
        have htr := truth_mem hG' (check_mem P_prep.one_mem hu'_m) hτ_m
          (isName_check P_prep.one_mem_P u') hτN
        rw [val_check hG'.one_mem] at htr
        exact htr.mp hu'D
      obtain ⟨b₂, hb₂G', hfm₂⟩ := hfm_ex
      obtain ⟨b₃, hb₃G', hb₃a₁, hb₃b₁⟩ := hG'.directed ha₁G' hb₁G'
      obtain ⟨a₂, ha₂G', ha₂b₃, ha₂b₂⟩ := hG'.directed hb₃G' hb₂G'
      have ha₂P : a₂ ∈ P_prep.P := hG'.subset ha₂G'
      have ha₂a₁ : P_prep.Le a₂ a₁ := ha₂b₃.trans hb₃a₁
      have ha₂_ins : P_prep.Le a₂ (insert u a) := ha₂a₁.trans ha₁_ins
      have ha₂p₁ : P_prep.Le a₂ p₁ := ha₂a₁.trans ha₁p₁
      have hu'_in_a₂ : u' ∈ a₂ := (prep_le.mp (ha₂b₃.trans hb₃b₁)).2.2 hu'b₁
      have hfm_a₂ : ForcesMem P_prep a₂ (check P_prep.one u') τ :=
        ForcesMem.mono hfm₂ ha₂b₂
      obtain ⟨tb, -, htb_m⟩ := exists_marked_of_prep hκ ha₂P
      have hcoh : Coherent u' tb := (htb_m.coherent u' hu'_in_a₂).symm
      obtain ⟨t', ht'_ass, hu't', ht'_m⟩ := exists_marked_override hκ htb_m hu'_ass hcoh
      have hut' : u ⊆ t' := (System.le_iff.mp hu'u).2.2.trans hu't'
      refine ⟨ZFSet.pair a₂ t',
        ZFSet.mem_sep.mpr ⟨mem_marked.mpr ht'_m, a₂, ha₂P, t', ht'_ass, rfl,
          .inr ⟨ha₂p₁, u', hu'_ass, hu't', hu'_in_a₂, hfm_a₂⟩⟩,
        (marked_le ht'_m hm).mpr
          ⟨fun _ h ↦ (prep_le.mp ha₂_ins).2.2 (ZFSet.mem_insert_of_mem _ h), hut'⟩⟩
    · exact ⟨ZFSet.pair (insert u a) u,
        ZFSet.mem_sep.mpr ⟨mem_marked.mpr hmq_ins, insert u a, hins_le.mem_left, u,
          hm.assignment, rfl, .inl hc⟩,
        hle_ins⟩
  obtain ⟨r, hrE, hrM₀, hqr⟩ := gm.master E hE_M₀ hE_dense
  obtain ⟨_, a, haP, u, _, rfl, hcase⟩ := ZFSet.mem_sep.mp hrE
  obtain ⟨haM₀, _⟩ :=
    elemSubmodel_pair_proj_mem gm.theta_mem gm.theta_reg gm.M₀_elem.2.2 hrM₀
  have hqa : P_prep.Le gm.q a :=
    prep_le.mpr ⟨gm.marked.family, haP,
      ((marked_le gm.marked (mem_marked.mp (distinguished_le.mp hqr).2.1)).mp hqr).1⟩
  have hu_t : u ⊆ gm.t :=
    ((marked_le gm.marked (mem_marked.mp (distinguished_le.mp hqr).2.1)).mp hqr).2
  have haG : a ∈ s.G := s.generic.upward gm.q_mem_G haP hqa
  rcases hcase with hnc | ⟨-, hex_u'⟩
  · exfalso
    obtain ⟨w, hwG, hwa, hwp⟩ := s.generic.directed haG hp₁G
    exact hnc ⟨w, s.generic.subset hwG, hwa, hwp⟩
  · obtain ⟨u', hu'M₀, hu'_ass, hu'u, hu'a, hfm⟩ :=
      threadsFilter_hu'_in_M₀_auto gm haM₀ h1θ haP hex_u'
    have hu'_P : u' ∈ (threads s.generic).P :=
      (threads_P s.generic).symm ▸ mem_anchors.mpr ⟨a, haG, hu'a⟩
    have hu'_N : u' ∈ gm.middleSubmodel := gm.M₀_subset_middleSubmodel h1θ hu'M₀
    have hu'_D : u' ∈ D := by
      have hu'_m : u' ∈ s.ground.carrier := ((mem_assignments hκ).mp hu'_ass).1
      have htr := truth_mem s.generic (check_mem P_prep.one_mem hu'_m) hτ_m
        (isName_check P_prep.one_mem_P u') hτN
      rw [val_check s.generic.one_mem, hτV] at htr
      exact htr.mpr ⟨a, haG, hfm⟩
    exact ⟨u', ⟨hu'_P, hu'_N, hu'u.trans hu_t⟩, hu'_D⟩

/-- `WideHooksPrepGoodModel.hgm_of_of_ground_params` with `hthreads`
discharged unconditionally via `threadsFilter_isElemGeneric_auto`. -/
theorem hgm_of_of_ground_params_auto {s : WideSource.{u}}
    {c : Construction s.ground.carrier} {P_tag : TagPartition s.middle}
    {δ : ZFSet.{u}} (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hδ_H : δ ∈ heredCardLtIn s.ground.carrier T.θ)
    (hkinds_H : S.kinds ∈ heredCardLtIn s.ground.carrier T.θ)
    (hparams_H : params ∈ heredCardLtIn s.ground.carrier T.θ)
    {Bset : ZFSet.{u}} (hBM : Bset ∈ s.ground.carrier)
    (hBH : Bset ⊆ heredCardLtIn s.ground.carrier T.θ)
    (hBC : IsCountableIn s.ground.carrier Bset)
    (hBin : ∀ n, S.books n ∈ Bset)
    {Mset : ZFSet.{u}} (hMM : Mset ∈ s.middle.carrier)
    (hMH : Mset ⊆ heredCardLtIn s.middle.carrier T.θ)
    (hMC : IsCountableIn s.middle.carrier Mset)
    (hMin : ∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
      (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset)
    (hEmbin : ∀ n k, (S.emb n k).fn ∈ Mset) :
    ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier T.θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s T.θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        extra ⊆ gm.middleSubmodel :=
  hgm_of_of_ground_params T S params hδ_H hkinds_H hparams_H hBM hBH hBC hBin
    hMM hMH hMC hMin hEmbin (fun gm hPN hLN ↦ threadsFilter_isElemGeneric_auto T gm hPN hLN)

end TopologyByExample.Forcing.CaptureWideModels
