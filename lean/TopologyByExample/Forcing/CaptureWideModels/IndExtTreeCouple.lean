/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeFilter

/-!
# `coupleTreeFilter_isElemGeneric`, `coupleTreeFilter_extendsElem`, and `G₀'_elem_eq_couple`

Completes the elementary filter theory for Case 1 Souslin-tree (`S`) steps:

1. `pfRestrictTG`, `pfRestrictTG_iff`: `PureFormula` for `ur = restrict u δ`.
2. `elem_dl_hit`: for any countable predense `𝒜 ∈ N` of `(S'.iters n).poset`
   and any node `node₀ = (γ₀, l₀) ∈ b_K ∩ N` above the `exists_elem_from_bound`
   level of `𝒜`, `G_x` hits a condition witnessing some `(a, u) ∈ 𝒜 ∩ N`
   inside `coupleTreeFilter`.
3. `coupleTreeFilter_isElemGeneric`: `IsElemGeneric (S'.iters n).poset N
   (coupleTreeFilter S S' X n N G_x b_K)`.
4. `coupleTreeFilter_extendsElem` and `G₀'_elem_eq_couple`: projection
   compatibility across `S'.emb 0 n` and identification of `G₀' ∩ N`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition ZFFormula CaptureGuides

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. `PureFormula` for `restrict` and `elem_dl_hit` -/

/-- `PureFormula` for `ρ 0 = restrict (ρ 1) (ρ 2)` inside a transitive class `T`. -/
theorem pfRestrictTG : PureFormula (fun T ρ ↦
    ∀ z ∈ T, z ∈ ρ 0 ↔ z ∈ ρ 1 ∧ ∃ l ∈ ρ 2, ∃ y ∈ T, z = ZFSet.pair l y) :=
  (PureFormula.all (PureFormula.iff (PureDelta0.mem 0 1).toPureFormula
    ((PureDelta0.mem 0 2).toPureFormula.and
      (PureFormula.bex 3 (PureFormula.ex
        (PureDelta0.isPair 1 0 2).toPureFormula))))).of_iff fun _ _ _ _ ↦ by
    simp only [envCons_zero, envCons_succ]

/-- Equivalence between `pfRestrictTG` and `ur = restrict u δ` in `heredCardLtIn M θ`. -/
theorem pfRestrictTG_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ ur u δ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hurH : ur ∈ heredCardLtIn M θ) (huH : u ∈ heredCardLtIn M θ) (hδH : δ ∈ heredCardLtIn M θ) :
    (∀ z ∈ heredCardLtIn M θ,
      z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ heredCardLtIn M θ, z = ZFSet.pair l y) ↔
      ur = restrict u δ := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have huM := ((mem_heredCardLtIn hθM hθReg.1).mp huH).1
  have hδM := ((mem_heredCardLtIn hθM hθReg.1).mp hδH).1
  have hrm : restrict u δ ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (restrict_mem huM hδM) huH
      (fun _ h ↦ (mem_restrict.mp h).1)
  constructor
  · intro h; refine ZFSet.ext fun z ↦ ?_
    by_cases hzH : z ∈ heredCardLtIn M θ
    · rw [h z hzH, mem_restrict]
      exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
          ⟨hHTrans _ (hHTrans _ (hHTrans _ huH (he ▸ hzu)) (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem l (ZFSet.mem_singleton.mpr rfl)), he⟩⟩
    · exact ⟨fun h' ↦ (hzH (hHTrans _ hurH h')).elim,
        fun h' ↦ (hzH (hHTrans _ hrm h')).elim⟩
  · intro he z hzH
    rw [he, mem_restrict]
    exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ ⟨fun he' ↦
        ⟨hHTrans _ (hHTrans _ (hHTrans _ huH (he' ▸ hzu)) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem l (ZFSet.mem_singleton.mpr rfl)), he'⟩,
        fun ⟨_, he'⟩ ↦ he'⟩

/-- Helper: `ForcesMem` for a node `(γ, l)` and a `FromAbove` condition on a region
containing a subset of `cone Ω π γ l` forces `(γ, l) ∈ R`. -/
theorem forces_node_of_cone_sub_and_fromAbove
    {P : ForcingPoset s.middle.carrier} {U X : ZFSet.{u}}
    (H : CaptureBranch.Table (normPoset P) U X)
    {r e_u e_w γ l : ZFSet.{u}} (hr : r ∈ P.P)
    (he_u : e_u ∈ entries s.middle.carrier true) (he_w : e_w ∈ entries s.middle.carrier true)
    (hγ : γ ∈ aleph1In s.middle.carrier) (hl : l ∈ ZFSet.omega.{u})
    (hfa : D0F.fromAboveRecordD0.Forces (normPoset P) (normElem P.one r)
      (envCons (check (normPoset P).one (aleph1In s.middle.carrier))
        (envCons U (envCons (apply X e_u)
          (envCons (check (normPoset P).one γ)
            (fun _ ↦ check (normPoset P).one ZFSet.omega.{u}))))))
    (hsub_u : ZFSet.pair (normElem P.one r) (ZFSet.pair e_w e_u) ∈
      row s.middle.carrier (normPoset P).P (normPoset P).le X true)
    (hsub_c : ∀ G, ∀ _hG : IsGeneric (normPoset P) G, normElem P.one r ∈ G →
      val G (apply X e_w) ⊆
        cone (aleph1In s.middle.carrier) (apply (val G U) (aleph1In s.middle.carrier)) γ l) :
    ForcesMem (normPoset P) (normElem P.one r)
      (check (normPoset P).one (ZFSet.pair γ l)) (apply X e_u) := by
  let PN := normPoset P
  let Ω := aleph1In s.middle.carrier
  have hnr : normElem P.one r ∈ PN.P := mem_normDom.mpr ⟨r, hr, rfl⟩
  have hγM : γ ∈ s.middle.carrier := TransitiveModel.trans aleph1In_mem hγ
  have hlM : l ∈ s.middle.carrier := TransitiveModel.trans omega_mem hl
  have hckM : check PN.one (ZFSet.pair γ l) ∈ s.middle.carrier :=
    check_mem PN.one_mem (pair_mem hγM hlM)
  have hRM : apply X e_u ∈ s.middle.carrier :=
    apply_mem H.mem (TransitiveModel.trans (entries_mem true) he_u)
  have hρM : ∀ i, envCons (check PN.one Ω) (envCons U (envCons (apply X e_u)
      (envCons (check PN.one γ) (fun _ ↦ check PN.one ZFSet.omega.{u})))) i ∈ s.middle.carrier :=
    fun i ↦ by rcases i with _ | _ | _ | _ | _ <;>
      first | exact check_mem PN.one_mem aleph1In_mem | exact H.tree.mem
            | exact hRM | exact check_mem PN.one_mem hγM | exact check_mem PN.one_mem omega_mem
  have hρN : ∀ i, IsName PN.P (envCons (check PN.one Ω) (envCons U (envCons (apply X e_u)
      (envCons (check PN.one γ) (fun _ ↦ check PN.one ZFSet.omega.{u})))) i) :=
    fun i ↦ by rcases i with _ | _ | _ | _ | _ <;>
      first | exact isName_check PN.one_mem_P Ω | exact H.tree.isName
            | exact (H.name he_u).isName | exact isName_check PN.one_mem_P γ
            | exact isName_check PN.one_mem_P ZFSet.omega.{u}
  refine ForcesMem.of_dense hnr fun z hz hzr ↦ ?_
  obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
  obtain ⟨G, hG, htG⟩ := exists_generic s.middle P ht
  have hGn := normFilter_generic hG
  have hrG : normElem P.one r ∈ normFilter P G :=
    ⟨r, hG.upward htG hr ((normPoset_le ht hr).mp hzr), rfl⟩
  have hev := (D0F.truth_lemma hGn D0F.fromAboveRecordD0 hρM hρN).mpr ⟨_, hrG, hfa⟩
  have hc : val (normFilter P G) ∘ envCons (check PN.one Ω) (envCons U (envCons (apply X e_u)
      (envCons (check PN.one γ) (fun _ ↦ check PN.one ZFSet.omega.{u})))) =
      envCons Ω (envCons (val (normFilter P G) U) (envCons (val (normFilter P G) (apply X e_u))
        (envCons γ (fun _ ↦ ZFSet.omega.{u})))) := by
    funext i; rcases i with _ | _ | _ | _ | _ <;>
      simp only [Function.comp_apply, envCons_zero, envCons_succ] <;>
      exact val_check (one := PN.one) hGn.one_mem _
  have hfa_G := (D0F.eval_fromAboveRecordD0 (H.tree.system hGn).levels hγ).mp (hc ▸ hev)
  obtain ⟨ηw, hηw, ξw, hξw, hw_eq⟩ := ZFSet.mem_prod.mp he_w
  have hRw := (H.valid hGn hηw hξw).1
  rw [← hw_eq] at hRw
  obtain ⟨β, hβ, k, hk, hβk_w⟩ :=
    CaptureBranch.exists_cone (H.tree.system hGn).levels (H.condition hGn he_w)
  have hβk_in_w : ZFSet.pair β k ∈ val (normFilter P G) (apply X e_w) :=
    ((CaptureBranch.le_order (H.tree.system hGn).levels).mp hβk_w).2.2
      (CaptureBranch.root (H.tree.system hGn).levels hβ hk)
  have hβk_in_c := hsub_c _ hGn hrG hβk_in_w
  obtain ⟨-, -, hγβ, hd⟩ := mem_cone.mp hβk_in_c
  have hβk_in_u := (H.row_iff hnr he_w he_u).mp hsub_u _ hGn hrG hβk_in_w
  have hγl_in_u : ZFSet.pair γ l ∈ val (normFilter P G) (apply X e_u) := by
    rw [← hd]; exact (hfa_G β hβ hγβ k hk).mp hβk_in_u
  have htr := truth_mem hGn hckM hRM (isName_check PN.one_mem_P (ZFSet.pair γ l))
    (H.name he_u).isName
  rw [val_check hGn.one_mem] at htr
  obtain ⟨v, hvG, hvf⟩ := htr.mp hγl_in_u
  obtain ⟨w, hwG, hwt, hwv⟩ := hGn.directed ⟨t, htG, rfl⟩ hvG
  exact ⟨w, hGn.subset hwG, hwt, hvf.mono hwv⟩

set_option linter.longDeclaration false in
/-- Helper: for any countable `𝒜 ∈ N` of conditions in `(S'.iters n).poset.P`
that is predense in `(S'.iters n).poset`, and any `node₀ = (γ₀, l₀) ∈ b_K ∩ N`
with `γ₀` bounding `FromAbove` of `𝒜`, `G_x` hits a condition witnessing some
`(a, u) ∈ 𝒜 ∩ N` belonging to `coupleTreeFilter`. -/
theorem elem_dl_hit {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (H : CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (htest_iff : ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (_hUN : U n ∈ gm.middleSubmodel) (hXN : X n ∈ gm.middleSubmodel)
    {G_x b_K : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    {𝒜 : ZFSet.{u}} (h𝒜N : 𝒜 ∈ gm.middleSubmodel)
    (h𝒜sub : 𝒜 ⊆ (S'.iters n).poset.P) (h𝒜cnt : IsCountableIn s.middle.carrier 𝒜)
    (h𝒜pre : ∀ p ∈ (S'.iters n).poset.P, ∃ q ∈ 𝒜, (S'.iters n).poset.Compat p q)
    {γ₀ l₀ : ZFSet.{u}} (hγ₀ : γ₀ ∈ aleph1In s.middle.carrier)
    (hγ₀N : γ₀ ∈ gm.middleSubmodel) (hl₀ : l₀ ∈ ZFSet.omega.{u})
    (hnodeK : ZFSet.pair γ₀ l₀ ∈ b_K)
    (hbound : ∀ a u, ZFSet.pair a u ∈ 𝒜 → δ ∈ dom u →
      ∀ q ∈ (S.iters n).poset.P, ∃ r ∈ (S.iters n).poset.P,
        (S.iters n).poset.Le r q ∧
        D0F.fromAboveRecordD0.Forces (normPoset (S.iters n).poset)
          (normElem (S.iters n).poset.one r)
          (envCons (check (normPoset (S.iters n).poset).one (aleph1In s.middle.carrier))
            (envCons (U n) (envCons (apply (X n) (apply u δ))
              (envCons (check (normPoset (S.iters n).poset).one γ₀)
                (fun _ ↦ check (normPoset (S.iters n).poset).one ZFSet.omega.{u})))))) :
    ∃ p ∈ 𝒜, p ∈ coupleTreeFilter S S' X n gm.middleSubmodel G_x b_K := by
  let P := (S.iters n).poset
  let P' := (S'.iters n).poset
  let PN := normPoset P
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  let node₀ := ZFSet.pair γ₀ l₀
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have hPN := mp.iterP_mem n
  have hLN := mp.iterLe_mem n
  have h1PN := iter_one_mem_elem mp n
  have h0N := empty_mem_elem mp
  have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨P.P, hPN⟩
  have hl₀N : l₀ ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hl₀
  have hnodeN : node₀ ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl hγ₀N hl₀N
  have hnodeM : node₀ ∈ s.middle.carrier :=
    pair_mem (TransitiveModel.trans aleph1In_mem hγ₀) (TransitiveModel.trans omega_mem hl₀)
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have hQPN := normPoset_P_mem_N hθM hθReg hωθ hEl P hPN h1PN
  have hQLN := normPoset_le_mem_N hθM hθReg hωθ hEl P hPN hLN h1PN
  have hcknN := check_mem_N hθM hθReg hωθ hEl h0N hnodeN
  have h1eq : PN.one = ∅ := normPoset_one P
  have h𝒜subN : 𝒜 ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl h𝒜N h𝒜cnt
  have hlt_eq : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  let D_l := ZFSet.sep (fun r ↦ ∃ a ∈ (extraZeroLift s c n).P,
    ∃ u ∈ s.base.pool (insert δ δ), ZFSet.pair a u ∈ 𝒜 ∧
      P.Le r (ZFSet.pair a (restrict u δ)) ∧
      (δ ∈ dom u → ForcesMem PN (normElem P.one r) (check PN.one node₀)
        (apply (X n) (apply u δ)))) P.P
  have hDM : D_l ∈ s.middle.carrier := by
    have _ := (extraZeroLift s c n).P_mem
    have _ := s.base.pool_mem (S'.iters n).mem
    have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h𝒜N)).1
    have _ := H.mem; have _ : check PN.one node₀ ∈ s.middle.carrier := check_mem PN.one_mem hnodeM
    have _ : δ ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
    have hne := definable2_normElem_tg P.one P.one_mem
    have hfm := definable3_forcesMem PN
    have hres_d : Definable2 s.middle.carrier fun ur u ↦ ur = restrict u δ := by
      have hd : Definable2 s.middle.carrier fun ur u ↦ ∀ z ∈ s.middle.carrier,
          z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ s.middle.carrier, z = ZFSet.pair l y := by zfdef
      exact hd.of_iff fun ρ hρ ↦ by
        have hrm := restrict_mem (hρ 1) (by assumption)
        dsimp only; rw [internal_ext (hρ 0) hrm]
        exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
          rw [mem_restrict]
          exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
              ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he ▸ hzu⟩), he⟩⟩)
    have hdom_d : Definable1 s.middle.carrier fun u ↦ δ ∈ dom u := by
      have hd : Definable1 s.middle.carrier fun u ↦
          ∃ y ∈ s.middle.carrier, ZFSet.pair δ y ∈ u := by zfdef
      exact hd.of_iff fun ρ hρ ↦
        ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
         fun h ↦ by
           obtain ⟨y, hy⟩ := mem_dom.mp h
           exact ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩
    have hfm_r : Definable2 s.middle.carrier fun r R ↦
        ForcesMem PN (normElem P.one r) (check PN.one node₀) R := by
      have hc : DefinablePred s.middle.carrier fun env ↦
          env 0 = normElem P.one (env 2) ∧ env 1 = check PN.one node₀ ∧
          ForcesMem PN (env 0) (env 1) (env 3) :=
        (hne.reindex fun | 0 => 0 | 1 => 2 | m => m).and
          ((DefinablePred.eq_const (check_mem PN.one_mem hnodeM) 1).and
          (hfm.reindex fun | 0 => 0 | 1 => 1 | _ => 3))
      exact (DefinablePred.ex (DefinablePred.ex hc)).of_iff fun env henv ↦ by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨cn, _, nr, _, hnr, hcn, hf⟩; rwa [hnr, hcn] at hf
        · intro hf
          have hnm : normElem P.one (env 0) ∈ s.middle.carrier := by
            unfold normElem; split_ifs
            · exact empty_mem _
            · exact singleton_mem (henv 0)
          exact ⟨check PN.one node₀, check_mem PN.one_mem hnodeM,
            normElem P.one (env 0), hnm, rfl, rfl, hf⟩
    have hD_d : Definable1 s.middle.carrier fun r ↦
        ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
          ZFSet.pair a u ∈ 𝒜 ∧
          ∃ ur ∈ s.middle.carrier, ur = restrict u δ ∧
            P.Le r (ZFSet.pair a ur) ∧
          (δ ∈ dom u → ∃ R ∈ s.middle.carrier, R = apply (X n) (apply u δ) ∧
            ForcesMem PN (normElem P.one r) (check PN.one node₀) R) := by
      zfdef [hres_d, hdom_d, hfm_r, def_app, app_mem, CapturePatterns.le_def P]
    have hD_eq : Definable1 s.middle.carrier fun r ↦
        ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
          ZFSet.pair a u ∈ 𝒜 ∧ P.Le r (ZFSet.pair a (restrict u δ)) ∧
          (δ ∈ dom u → ForcesMem PN (normElem P.one r) (check PN.one node₀)
            (apply (X n) (apply u δ))) :=
      hD_d.of_iff fun ρ _ ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr_right fun _ ↦ by
          have hum : u ∈ s.middle.carrier :=
            TransitiveModel.trans (s.base.pool_mem (S'.iters n).mem) hu
          have hδm : δ ∈ s.middle.carrier :=
            ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
          constructor
          · rintro ⟨_, _, hur, hle, hhit⟩
            exact ⟨hur ▸ hle, fun hδu ↦ by
              obtain ⟨_, _, hR, hf⟩ := hhit hδu; rwa [← hR]⟩
          · rintro ⟨hle, hhit⟩
            exact ⟨_, restrict_mem hum hδm, rfl, hle, fun hδu ↦
              ⟨_, apply_mem H.mem (apply_mem hum hδm), rfl, hhit hδu⟩⟩
    exact sep_mem_of_definable hD_eq P.P_mem
  have hDD : P.IsDense D_l := fun r hr ↦ by
    obtain ⟨G, hG, hrG⟩ := exists_generic s.middle P hr
    have hGn := normFilter_generic hG
    obtain ⟨e_c, he_c, he_c_eq⟩ :=
      H.entry hGn (CaptureBranch.mem_cones (H.tree.system hGn).levels hγ₀ hl₀)
    have hρM_c : ∀ i, envCons (check PN.one (aleph1In s.middle.carrier)) (envCons (U n)
        (envCons (apply (X n) e_c) (envCons (check PN.one γ₀) (envCons (check PN.one l₀)
          (fun _ ↦ check PN.one ZFSet.omega.{u}))))) i ∈ s.middle.carrier := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _
      · exact check_mem PN.one_mem aleph1In_mem
      · exact H.tree.mem
      · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) he_c)
      · exact check_mem PN.one_mem (TransitiveModel.trans aleph1In_mem hγ₀)
      · exact check_mem PN.one_mem (TransitiveModel.trans omega_mem hl₀)
      · exact check_mem PN.one_mem omega_mem
    have hρN_c : ∀ i, IsName PN.P (envCons (check PN.one (aleph1In s.middle.carrier))
        (envCons (U n) (envCons (apply (X n) e_c) (envCons (check PN.one γ₀)
          (envCons (check PN.one l₀) (fun _ ↦ check PN.one ZFSet.omega.{u}))))) i) := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _
      · exact isName_check PN.one_mem_P _
      · exact H.tree.isName
      · exact (H.name he_c).isName
      · exact isName_check PN.one_mem_P γ₀
      · exact isName_check PN.one_mem_P l₀
      · exact isName_check PN.one_mem_P ZFSet.omega.{u}
    have hev_c : D0F.coneEqRecordD0.eval (val (normFilter P G) ∘
        envCons (check PN.one (aleph1In s.middle.carrier)) (envCons (U n)
          (envCons (apply (X n) e_c) (envCons (check PN.one γ₀) (envCons (check PN.one l₀)
            (fun _ ↦ check PN.one ZFSet.omega.{u})))))) := by
      have hc : val (normFilter P G) ∘
          envCons (check PN.one (aleph1In s.middle.carrier)) (envCons (U n)
            (envCons (apply (X n) e_c) (envCons (check PN.one γ₀) (envCons (check PN.one l₀)
              (fun _ ↦ check PN.one ZFSet.omega.{u}))))) =
          envCons (aleph1In s.middle.carrier) (envCons (val (normFilter P G) (U n))
            (envCons (val (normFilter P G) (apply (X n) e_c))
              (envCons γ₀ (envCons l₀ (fun _ ↦ ZFSet.omega.{u}))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ] <;>
          exact val_check (one := PN.one) hGn.one_mem _
      rw [hc]; exact (D0F.eval_coneEqRecordD0 (H.tree.system hGn).levels hγ₀ hl₀).mpr he_c_eq
    obtain ⟨v_c, hv_cG, hv_cf⟩ :=
      (D0F.truth_lemma hGn D0F.coneEqRecordD0 hρM_c hρN_c).mp hev_c
    obtain ⟨z₁, hz₁G, hz₁r, hz₁v⟩ := hGn.directed ⟨r, hrG, rfl⟩ hv_cG
    obtain ⟨r₁, hr₁G, rfl⟩ := hz₁G
    have hr₁P := hG.subset hr₁G
    obtain ⟨a₁, ha₁, u₁, hu₁, r₁_eq⟩ := ZFSet.mem_prod.mp hr₁P
    have hfc₁ := hv_cf.mono hz₁v
    rw [r₁_eq] at hfc₁ hr₁P hz₁r
    have ⟨hp₁, hp₁_le⟩ := le_insert_entry_iet (S'.iters n) hδ ha₁ hu₁ he_c
    obtain ⟨q, hq𝒜, w_c, hw_cP, hwc1, hwc2⟩ := h𝒜pre _ hp₁
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (h𝒜sub hq𝒜)
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp hw_cP
    have hδw : δ ∈ dom w :=
      ((S'.iters n).le_iff.mp hwc1).2.2.2.2.2.1 (mem_dom.mpr ⟨e_c, ZFSet.mem_insert _ _⟩)
    have hew : apply w δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hw).sub
        (pair_apply_mem (mem_pool.mp hw).fn hδw))).2
    let r₂ := ZFSet.pair b (restrict w δ)
    have hr₂P : r₂ ∈ P.P :=
      ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hw).cut (S.iters n).mem)⟩
    have hr₂_le_r₁ : P.Le r₂ (ZFSet.pair a₁ u₁) := by
      have h1 := (S'.iters n).le_iff.mp hwc1
      refine (S.iters n).le_iff.mpr ⟨hb, (ZFSet.pair_mem_prod.mp hr₂P).2, ha₁, hu₁, h1.2.2.2.2.1,
        fun l hl ↦ ?_, fun l hl ↦ ?_⟩
      · have hld := (mem_pool.mp hu₁).bound hl
        have hli : l ∈ dom (insert (ZFSet.pair δ e_c) u₁) := by
          obtain ⟨y, hy⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
        obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hli)
        exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩
      · have hld := (mem_pool.mp hu₁).bound hl
        have hli : l ∈ dom (insert (ZFSet.pair δ e_c) u₁) := by
          obtain ⟨y, hy⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
        have hpt := h1.2.2.2.2.2.2 l hli
        have hrl : restrict (restrict w δ) l = restrict w l := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
            fun ⟨h1, j, hj, y, he⟩ ↦
              ⟨⟨h1, j, (S.iters n).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
        have hal : apply (restrict w δ) l = apply w l :=
          apply_eq_of_mem ((mem_pool.mp hw).cut (S.iters n).mem).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn (h1.2.2.2.2.2.1 hli), hld⟩)
        have ha1l : apply (insert (ZFSet.pair δ e_c) u₁) l = apply u₁ l :=
          apply_eq_of_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hp₁).2).fn
            (ZFSet.mem_insert_of_mem _ (pair_apply_mem (mem_pool.mp hu₁).fn hl))
        rw [hrl, hal]; rw [ha1l] at hpt
        simpa only [PairTest, hlt_eq l hld] using hpt
    have hr₂_le_au : P.Le r₂ (ZFSet.pair a (restrict u δ)) := by
      have h2 := (S'.iters n).le_iff.mp hwc2
      have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
      refine (S.iters n).le_iff.mpr ⟨hb, (ZFSet.pair_mem_prod.mp hr₂P).2, ha, hur, h2.2.2.2.2.1,
        fun l hl ↦ ?_, fun l hl ↦ ?_⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyu, j, hj, v, he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        obtain ⟨y', hy'⟩ := mem_dom.mp (h2.2.2.2.2.2.1 (mem_dom.mpr ⟨y, hyu⟩))
        exact mem_dom.mpr ⟨y', pair_mem_restrict.mpr ⟨hy', hld⟩⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyu, j, hj, v, he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        have hlu : l ∈ dom u := mem_dom.mpr ⟨y, hyu⟩
        have hpt := h2.2.2.2.2.2.2 l hlu
        have hrl : restrict (restrict w δ) l = restrict w l := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨h1, _⟩, j, hj, y', he⟩ ↦ ⟨h1, j, hj, y', he⟩,
            fun ⟨h1, j, hj, y', he⟩ ↦
              ⟨⟨h1, j, (S.iters n).ord.isTransitive l hld hj, y', he⟩, j, hj, y', he⟩⟩
        have hal : apply (restrict w δ) l = apply w l :=
          apply_eq_of_mem ((mem_pool.mp hw).cut (S.iters n).mem).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn (h2.2.2.2.2.2.1 hlu), hld⟩)
        have haul : apply (restrict u δ) l = apply u l :=
          apply_eq_of_mem (mem_pool.mp hur).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu).fn hlu, hld⟩)
        rw [hrl, hal, haul]
        simpa only [PairTest, hlt_eq l hld] using hpt
    have hr₂_sub_c : ZFSet.pair (normElem P.one r₂) (ZFSet.pair (apply w δ) e_c) ∈
        row s.middle.carrier PN.P PN.le (X n) true := by
      have h1 := (S'.iters n).le_iff.mp hwc1
      have hpt := h1.2.2.2.2.2.2 δ (mem_dom.mpr ⟨e_c, ZFSet.mem_insert _ _⟩)
      rw [apply_insert_self_iet hu₁] at hpt
      exact (htest_iff b hb (restrict w δ) (ZFSet.pair_mem_prod.mp hr₂P).2
        (apply w δ) hew e_c he_c).mp hpt
    by_cases hδu : δ ∈ dom u
    · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
        (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
      obtain ⟨r₃, hr₃P, hr₃₂, hfa₃⟩ := hbound a u hq𝒜 hδu r₂ hr₂P
      have hnr₃_le_nr₂ : PN.Le (normElem P.one r₃) (normElem P.one r₂) :=
        (normPoset_le hr₃P hr₂P).mpr hr₃₂
      have hsub_u : ZFSet.pair (normElem P.one r₃) (ZFSet.pair (apply w δ) (apply u δ)) ∈
          row s.middle.carrier PN.P PN.le (X n) true := by
        have h2 := (S'.iters n).le_iff.mp hwc2
        have hpt := h2.2.2.2.2.2.2 δ hδu
        have hrow₂ := (htest_iff b hb (restrict w δ) (ZFSet.pair_mem_prod.mp hr₂P).2
          (apply w δ) hew (apply u δ) heu).mp hpt
        exact (H.row_iff (mem_normDom.mpr ⟨r₃, hr₃P, rfl⟩) hew heu).mpr fun G' hG' hm ↦
          (H.row_iff (mem_normDom.mpr ⟨r₂, hr₂P, rfl⟩) hew heu).mp hrow₂ G' hG'
            (hG'.upward hm (mem_normDom.mpr ⟨r₂, hr₂P, rfl⟩) hnr₃_le_nr₂)
      have hsub_c : ∀ G', ∀ hG' : IsGeneric PN G', normElem P.one r₃ ∈ G' →
          val G' (apply (X n) (apply w δ)) ⊆
            cone (aleph1In s.middle.carrier) (apply (val G' (U n)) (aleph1In s.middle.carrier))
              γ₀ l₀ := fun G' hG' hm ↦ by
        have hr₂G' : normElem P.one r₂ ∈ G' :=
          hG'.upward hm (mem_normDom.mpr ⟨r₂, hr₂P, rfl⟩) hnr₃_le_nr₂
        have hr₁G' : normElem P.one (ZFSet.pair a₁ u₁) ∈ G' :=
          hG'.upward hr₂G' (mem_normDom.mpr ⟨ZFSet.pair a₁ u₁, hr₁P, rfl⟩)
            ((normPoset_le hr₂P hr₁P).mpr hr₂_le_r₁)
        have hev := (D0F.truth_lemma hG' D0F.coneEqRecordD0 hρM_c hρN_c).mpr ⟨_, hr₁G', hfc₁⟩
        have hc : val G' ∘
            envCons (check PN.one (aleph1In s.middle.carrier)) (envCons (U n)
              (envCons (apply (X n) e_c) (envCons (check PN.one γ₀) (envCons (check PN.one l₀)
                (fun _ ↦ check PN.one ZFSet.omega.{u}))))) =
            envCons (aleph1In s.middle.carrier) (envCons (val G' (U n))
              (envCons (val G' (apply (X n) e_c))
                (envCons γ₀ (envCons l₀ (fun _ ↦ ZFSet.omega.{u}))))) := by
          funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ] <;>
            exact val_check (one := PN.one) hG'.one_mem _
        rw [← (D0F.eval_coneEqRecordD0 (H.tree.system hG').levels hγ₀ hl₀).mp (hc ▸ hev)]
        exact (H.row_iff (mem_normDom.mpr ⟨r₂, hr₂P, rfl⟩) hew he_c).mp hr₂_sub_c G' hG' hr₂G'
      have hfm₃ := forces_node_of_cone_sub_and_fromAbove H hr₃P heu hew hγ₀ hl₀
        hfa₃ hsub_u hsub_c
      exact ⟨r₃, ZFSet.mem_sep.mpr ⟨hr₃P, a, ha, u, hu, hq𝒜, hr₃₂.trans hr₂_le_au, fun _ ↦ hfm₃⟩,
        (hr₃₂.trans hr₂_le_r₁).trans ((normPoset_le hr₁P hr).mp hz₁r)⟩
    · exact ⟨r₂, ZFSet.mem_sep.mpr ⟨hr₂P, a, ha, u, hu, hq𝒜, hr₂_le_au, fun h ↦ (hδu h).elim⟩,
        hr₂_le_r₁.trans ((normPoset_le hr₁P hr).mp hz₁r)⟩
  -- Reflect `D_l ∈ N` via `exists_formula_forcesMem_H`, `pfRestrictTG`, `pfAppTG`, `pfNormElemTG`.
  obtain ⟨φFM, hφFM⟩ := exists_formula_forcesMem_H (M := s.middle.carrier)
  have hPF_FM : PureFormula (fun T ρ ↦ Realize T φFM ρ) := ⟨φFM, fun _ _ _ _ ↦ Iff.rfl⟩
  let hPF_dl := PureFormula.bex 1 (PureFormula.all (PureFormula.all
    ((PureDelta0.isPair 1 0 2).toPureFormula.imp
    (PureFormula.ex ((pfRestrictTG.reindex fun | 0 => 0 | 1 => 1 | _ => 6).and
    (PureFormula.ex ((PureDelta0.isPair 3 1 0).toPureFormula.and
    ((PureDelta0.pair_mem 5 0 8).toPureFormula.and
    ((PureFormula.ex (PureDelta0.pair_mem 8 0 3).toPureFormula).imp
    (PureFormula.ex ((pfAppTG.reindex fun | 0 => 0 | 1 => 3 | _ => 8).and
    (PureFormula.ex ((pfAppTG.reindex fun | 0 => 0 | 1 => 15 | _ => 1).and
    (PureFormula.ex ((pfNormElemTG.reindex fun | 0 => 0 | 1 => 14 | 2 => 8 | _ => 15).and
    (hPF_FM.reindex fun | 0 => 12 | 1 => 13 | 2 => 0 | 3 => 17 | _ => 1))))))))))))))))
  obtain ⟨φD, hφD⟩ := hPF_dl
  let pvec : ℕ → ZFSet.{u} := fun i ↦ match i with
    | 0 => 𝒜 | 1 => δ | 2 => P.le | 3 => PN.P | 4 => PN.le | 5 => ∅ | 6 => P.one
    | 7 => X n | _ => check ∅ node₀
  have hpvN : ∀ i, pvec i ∈ N := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
  have hDH : D_l ∈ Hr :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
  have hDN : D_l ∈ N := by
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φD) (ρ := pvec) hpvN hPN hDH
      ZFSet.sep_subset fun r hrP ↦ ?_
    have hrH := hHTrans _ (hEl.1 hPN) hrP
    have hnrH := normElem_mem_Hr_tg hθM hθReg hωθ P (hEl.1 hPN) hrP
    rw [ZFSet.mem_sep, hφD { z | z ∈ Hr } hT (envCons r pvec)
      (fun i ↦ by cases i with | zero => exact hrH | succ j => exact hEl.1 (hpvN j))]
    simp only [pvec, envCons_zero, envCons_succ]
    refine ⟨fun ⟨_, a, ha, u, hu, hau, hle, hhit⟩ ↦ ?_, fun h ↦ ⟨hrP, ?_⟩⟩
    · have hauH := hHTrans _ (hEl.1 h𝒜N) hau
      have haH := hHTrans _ (hHTrans _ hauH (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have huH := hHTrans _ (hHTrans _ hauH (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem a (ZFSet.mem_singleton.mpr rfl))
      have hurH : restrict u δ ∈ Hr :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1
          (restrict_mem ((mem_heredCardLtIn hθM hθReg.1).mp huH).1
            ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1) huH
          (fun _ h ↦ (mem_restrict.mp h).1)
      have hprH := pair_mem_heredCardLtIn hθM hθReg hωθ haH hurH
      refine ⟨ZFSet.pair a u, hau, fun a' ha'H u' hu'H hpe ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      refine ⟨restrict u δ, hurH, ?_, ZFSet.pair a (restrict u δ), hprH, rfl, hle,
        fun ⟨y, _, hy⟩ ↦ ?_⟩
      · have hre : envCons (restrict u δ) (envCons u (envCons a (envCons (ZFSet.pair a u)
            (envCons r pvec)))) ∘ (fun | 0 => 0 | 1 => 1 | _ => 6) =
            envCons (restrict u δ) (envCons u (fun _ ↦ δ)) := by
          funext i; rcases i with _ | _ | _ <;> rfl
        change ∀ z ∈ Hr, z ∈ _ ↔ _; rw [hre]
        exact (pfRestrictTG_iff hθM hθReg hurH huH (hEl.1 hδN)).mpr rfl
      · have hδu : δ ∈ dom u := mem_dom.mpr ⟨y, hy⟩
        have heH := apply_mem_Hr_tg hθM hθReg huH (hEl.1 hδN)
        have hRH := apply_mem_Hr_tg hθM hθReg (hEl.1 hXN) heH
        refine ⟨apply u δ, heH, ?_, apply (X n) (apply u δ), hRH, ?_,
          normElem P.one r, hnrH, ?_, ?_⟩
        · have hre : envCons (apply u δ) (envCons (ZFSet.pair a (restrict u δ))
              (envCons (restrict u δ) (envCons u (envCons a (envCons (ZFSet.pair a u)
              (envCons r pvec)))))) ∘ (fun | 0 => 0 | 1 => 3 | _ => 8) =
              envCons (apply u δ) (envCons u (fun _ ↦ δ)) := by
            funext i; rcases i with _ | _ | _ <;> rfl
          change ∀ z ∈ Hr, z ∈ _ ↔ _; rw [hre]
          exact (pfAppTG_iff hθM hθReg heH huH (hEl.1 hδN)).mpr rfl
        · have hre : envCons (apply (X n) (apply u δ)) (envCons (apply u δ)
              (envCons (ZFSet.pair a (restrict u δ)) (envCons (restrict u δ) (envCons u
              (envCons a (envCons (ZFSet.pair a u) (envCons r pvec))))))) ∘
              (fun | 0 => 0 | 1 => 15 | _ => 1) =
              envCons (apply (X n) (apply u δ)) (envCons (X n) (fun _ ↦ apply u δ)) := by
            funext i; rcases i with _ | _ | _ <;> rfl
          change ∀ z ∈ Hr, z ∈ _ ↔ _; rw [hre]
          exact (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) heH).mpr rfl
        · have hre : envCons (normElem P.one r) (envCons (apply (X n) (apply u δ))
              (envCons (apply u δ) (envCons (ZFSet.pair a (restrict u δ)) (envCons (restrict u δ)
              (envCons u (envCons a (envCons (ZFSet.pair a u) (envCons r pvec)))))))) ∘
              (fun | 0 => 0 | 1 => 14 | 2 => 8 | _ => 15) =
              envCons (normElem P.one r) (envCons ∅ (envCons r (fun _ ↦ P.one))) := by
            funext i; rcases i with _ | _ | _ | _ <;> rfl
          rw [hre]; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using
            (pfNormElemTG_iff hθM hθReg hnrH hrH).mpr rfl
        · have hre : envCons (normElem P.one r) (envCons (apply (X n) (apply u δ))
              (envCons (apply u δ) (envCons (ZFSet.pair a (restrict u δ)) (envCons (restrict u δ)
              (envCons u (envCons a (envCons (ZFSet.pair a u) (envCons r pvec)))))))) ∘
              (fun | 0 => 12 | 1 => 13 | 2 => 0 | 3 => 17 | _ => 1) =
              envCons PN.P (envCons PN.le (envCons (normElem P.one r)
                (envCons (check ∅ node₀) (fun _ ↦ apply (X n) (apply u δ))))) := by
            funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
          rw [hre]
          exact (hφFM hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) hnrH (hEl.1 hcknN) hRH _
            rfl rfl rfl rfl rfl
            (fun i ↦ by rcases i with _ | _ | _ | _ | _ <;>
              first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnrH
                    | exact hEl.1 hcknN | exact hRH)).mpr
            (by simpa only [h1eq] using hhit hδu)
    · obtain ⟨pr, hpr𝒜, hall⟩ := h
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (h𝒜sub hpr𝒜)
      have hprH := hHTrans _ (hEl.1 h𝒜N) hpr𝒜
      have haH := hHTrans _ (hHTrans _ hprH (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have huH := hHTrans _ (hHTrans _ hprH (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem a (ZFSet.mem_singleton.mpr rfl))
      obtain ⟨ur, hurH, hres_r, pr', hpr'H, hpr'e, hle, hhit⟩ := hall a haH u huH rfl
      have hres_r' : ∀ z ∈ Hr, z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ Hr, z = ZFSet.pair l y := by
        have hre : envCons ur (envCons u (envCons a (envCons (ZFSet.pair a u)
            (envCons r pvec)))) ∘ (fun | 0 => 0 | 1 => 1 | _ => 6) =
            envCons ur (envCons u (fun _ ↦ δ)) := by funext i; rcases i with _ | _ | _ <;> rfl
        change ∀ z ∈ Hr, z ∈ _ ↔ _ at hres_r; rw [hre] at hres_r
        simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hres_r
      have hureq := (pfRestrictTG_iff hθM hθReg hurH huH (hEl.1 hδN)).mp hres_r'
      have hpr'eq : pr' = ZFSet.pair a (restrict u δ) := hureq ▸ hpr'e
      rw [hpr'eq] at hle
      refine ⟨a, ha, u, hu, hpr𝒜, hle, fun hδu ↦ ?_⟩
      obtain ⟨y, hy⟩ := mem_dom.mp hδu
      have hyH := hHTrans _ (hHTrans _ (hHTrans _ huH hy) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem δ (ZFSet.mem_singleton.mpr rfl))
      obtain ⟨e, heH, heApp, R, hRH, hRApp, nr, hnrH', hnrE, hf⟩ := hhit ⟨y, hyH, hy⟩
      have heApp' : ∀ z ∈ Hr, z ∈ e ↔ ∃ _ ∈ u, ∃ w ∈ Hr, ZFSet.pair δ w ∈ u ∧ z ∈ w := by
        have hre : envCons e (envCons pr' (envCons ur (envCons u (envCons a
            (envCons (ZFSet.pair a u) (envCons r pvec)))))) ∘
            (fun | 0 => 0 | 1 => 3 | _ => 8) = envCons e (envCons u (fun _ ↦ δ)) := by
          funext i; rcases i with _ | _ | _ <;> rfl
        change ∀ z ∈ Hr, z ∈ _ ↔ _ at heApp; rw [hre] at heApp
        simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using heApp
      have heeq := (pfAppTG_iff hθM hθReg heH huH (hEl.1 hδN)).mp heApp'
      have hRApp' : ∀ z ∈ Hr, z ∈ R ↔ ∃ _ ∈ X n, ∃ w ∈ Hr, ZFSet.pair e w ∈ X n ∧ z ∈ w := by
        have hre : envCons R (envCons e (envCons pr' (envCons ur (envCons u (envCons a
            (envCons (ZFSet.pair a u) (envCons r pvec))))))) ∘
            (fun | 0 => 0 | 1 => 15 | _ => 1) = envCons R (envCons (X n) (fun _ ↦ e)) := by
          funext i; rcases i with _ | _ | _ <;> rfl
        change ∀ z ∈ Hr, z ∈ _ ↔ _ at hRApp; rw [hre] at hRApp
        simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hRApp
      have hReq := (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) heH).mp hRApp'
      have hnrE' : (r = P.one ∧ nr = ∅) ∨ (r ≠ P.one ∧ ∀ z ∈ Hr, z ∈ nr ↔ z = r) := by
        have hre : envCons nr (envCons R (envCons e (envCons pr' (envCons ur (envCons u
            (envCons a (envCons (ZFSet.pair a u) (envCons r pvec)))))))) ∘
            (fun | 0 => 0 | 1 => 14 | 2 => 8 | _ => 15) =
            envCons nr (envCons ∅ (envCons r (fun _ ↦ P.one))) := by
          funext i; rcases i with _ | _ | _ | _ <;> rfl
        rw [hre] at hnrE; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hnrE
      have hnreq := (pfNormElemTG_iff hθM hθReg hnrH' hrH).mp hnrE'
      rw [heeq] at hReq; rw [hReq] at hRH hf; rw [hnreq] at hnrH' hf
      have hre : envCons (normElem P.one r) (envCons (apply (X n) (apply u δ)) (envCons e
          (envCons pr' (envCons ur (envCons u (envCons a (envCons (ZFSet.pair a u)
          (envCons r pvec)))))))) ∘ (fun | 0 => 12 | 1 => 13 | 2 => 0 | 3 => 17 | _ => 1) =
          envCons PN.P (envCons PN.le (envCons (normElem P.one r)
            (envCons (check ∅ node₀) (fun _ ↦ apply (X n) (apply u δ))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
      rw [hre] at hf
      simpa only [h1eq] using (hφFM hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) hnrH'
        (hEl.1 hcknN) hRH _ rfl rfl rfl rfl rfl
        (fun i ↦ by rcases i with _ | _ | _ | _ | _ <;>
          first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnrH'
                | exact hEl.1 hcknN | exact hRH)).mp hf
  obtain ⟨r, hrG, hrD⟩ := hGx.meets_dense D_l hDN hDD
  obtain ⟨_, a, ha, u, hu, hau𝒜, hle, hhit⟩ := ZFSet.mem_sep.mp hrD
  have hauN : ZFSet.pair a u ∈ N := h𝒜subN hau𝒜
  have ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hauN
  have hurN := elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN
  have hprN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN hurN
  have hprP : ZFSet.pair a (restrict u δ) ∈ P.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩
  refine ⟨ZFSet.pair a u, hau𝒜, h𝒜sub hau𝒜, hauN, a, u, rfl,
    hGx.upward hrG hprP hprN hle, fun hδu ↦ ⟨node₀, hnodeK, hnodeN, r, hrG, hhit hδu⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
