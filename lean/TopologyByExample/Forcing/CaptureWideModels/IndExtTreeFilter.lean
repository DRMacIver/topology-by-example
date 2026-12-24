/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeProof

/-!
# Elementary genericity and projection compatibility of `coupleTreeFilter`

Proves that coupling an `N`-generic prefix filter `G_x` on `(S.iters n).poset`
with the branch nodes `b_K ∩ N` produces an `N`-generic filter on
`(S'.iters n).poset`:

1. `elem_entry_inter_in_gx`: finds `r'' ∈ G_x` and `e₃ ∈ entries ∩ N` forcing
   `node ∈ R_{e₃} ⊆ R_{e₁} ∩ R_{e₂}` whenever `r₁ ⊩ node ∈ R_{e₁}` and
   `r₂ ⊩ node ∈ R_{e₂}` for `r₁, r₂ ∈ G_x`.
2. `elem_dl_witness`: for any countable `𝒜 ∈ N` of conditions in
   `(S'.iters n).poset.P` forming a maximal antichain, and any `γ₀ ∈ Ω ∩ N`,
   `l₀ ∈ ω`, the node-hitting set `D_l` lies in `N` and is dense in
   `(S.iters n).poset`.
3. `coupleTreeFilter_isElemGeneric`: proves `IsElemGeneric (S'.iters n).poset N
   (coupleTreeFilter S S' X n N G_x b_K)`.
4. `coupleTreeFilter_extendsElem` and `G₀'_elem_eq_couple`: proves projection
   compatibility with `G₀' ∩ N`.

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

/-! ### 1. Elementary intersection witness and `D_l` density -/

set_option linter.longDeclaration false in
/-- Helper: `row`-based `D0F.interNodeD0` witness in `G_x` and `entries ∩ N`. -/
theorem elem_entry_inter_in_gx {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (H : CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hXN : X n ∈ gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    {r₁ r₂ e₁ e₂ node : ZFSet.{u}}
    (hr₁ : r₁ ∈ G_x) (hr₂ : r₂ ∈ G_x)
    (he₁ : e₁ ∈ entries s.middle.carrier true) (he₁N : e₁ ∈ gm.middleSubmodel)
    (he₂ : e₂ ∈ entries s.middle.carrier true) (he₂N : e₂ ∈ gm.middleSubmodel)
    (hnodeM : node ∈ s.middle.carrier) (hnodeN : node ∈ gm.middleSubmodel)
    (hf₁ : ForcesMem (normPoset (S.iters n).poset)
      (normElem (S.iters n).poset.one r₁) (check (normPoset (S.iters n).poset).one node)
      (apply (X n) e₁))
    (hf₂ : ForcesMem (normPoset (S.iters n).poset)
      (normElem (S.iters n).poset.one r₂) (check (normPoset (S.iters n).poset).one node)
      (apply (X n) e₂)) :
    ∃ r'' ∈ G_x, ∃ e₃ ∈ entries s.middle.carrier true, e₃ ∈ gm.middleSubmodel ∧
      ForcesMem (normPoset (S.iters n).poset)
        (normElem (S.iters n).poset.one r'') (check (normPoset (S.iters n).poset).one node)
        (apply (X n) e₃) ∧
      ZFSet.pair (normElem (S.iters n).poset.one r'') (ZFSet.pair e₃ e₁) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true ∧
      ZFSet.pair (normElem (S.iters n).poset.one r'') (ZFSet.pair e₃ e₂) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true := by
  let P := (S.iters n).poset
  let PN := normPoset P
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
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
  have hentH := entries_mem_Hr mp
  have hentN := entries_mem_elem mp
  have hQPN := normPoset_P_mem_N hθM hθReg hωθ hEl P hPN h1PN
  have hQLN := normPoset_le_mem_N hθM hθReg hωθ hEl P hPN hLN h1PN
  have hcknN := check_mem_N hθM hθReg hωθ hEl h0N hnodeN
  have h1eq : PN.one = ∅ := normPoset_one P
  obtain ⟨r₀, hr₀G, hr₀₁, hr₀₂⟩ := hGx.directed hr₁ hr₂
  have hr₀P : r₀ ∈ P.P := (hGx.subset r₀ hr₀G).1
  have hr₀N : r₀ ∈ N := (hGx.subset r₀ hr₀G).2
  have hR₁N : apply (X n) e₁ ∈ N := elemSubmodel_apply_mem_h hθM hθReg hEl hXN he₁N
  have hR₂N : apply (X n) e₂ ∈ N := elemSubmodel_apply_mem_h hθM hθReg hEl hXN he₂N
  have hR₁M : apply (X n) e₁ ∈ s.middle.carrier :=
    apply_mem H.mem (TransitiveModel.trans (entries_mem true) he₁)
  have hR₂M : apply (X n) e₂ ∈ s.middle.carrier :=
    apply_mem H.mem (TransitiveModel.trans (entries_mem true) he₂)
  have hckM : check PN.one node ∈ s.middle.carrier := check_mem PN.one_mem hnodeM
  have hckN : IsName PN.P (check PN.one node) := isName_check PN.one_mem_P node
  let ρ_i (e : ZFSet.{u}) :=
    envCons (check PN.one node) (envCons (apply (X n) e)
      (envCons (apply (X n) e₁) (fun _ ↦ apply (X n) e₂)))
  let D := ZFSet.sep (fun r ↦ (¬ P.Compat r r₀) ∨
    ∃ e₃ ∈ entries s.middle.carrier true,
      D0F.interNodeD0.Forces PN (normElem P.one r) (ρ_i e₃)) P.P
  have hfi_def : Definable2 s.middle.carrier fun r R ↦
      D0F.interNodeD0.Forces PN (normElem P.one r)
        (envCons (check PN.one node) (envCons R
          (envCons (apply (X n) e₁) (fun _ ↦ apply (X n) e₂)))) := by
    have hfm := D0F.definable_forces PN PN.P_mem PN.le_mem PN.one_mem D0F.interNodeD0
    have hne := definable2_normElem_tg P.one P.one_mem
    have hcore : DefinablePred s.middle.carrier fun env ↦
        env 0 = normElem P.one (env 4) ∧
        env 1 = check PN.one node ∧
        env 2 = apply (X n) e₁ ∧
        env 3 = apply (X n) e₂ ∧
        D0F.interNodeD0.Forces PN (env 0)
          (envCons (env 1) (envCons (env 5) (envCons (env 2) (fun _ ↦ env 3)))) := by
      have h2 := hfm.reindex (fun | 0 => 0 | 1 => 1 | 2 => 5 | 3 => 2 | _ => 3)
      refine (hne.reindex fun | 0 => 0 | 1 => 4 | m => m).and
        ((DefinablePred.eq_const hckM 1).and
        ((DefinablePred.eq_const hR₁M 2).and
        ((DefinablePred.eq_const hR₂M 3).and
        (h2.of_iff fun env _ ↦ by
          have he : (fun i ↦ (env ∘ fun | 0 => 0 | 1 => 1 | 2 => 5 | 3 => 2 | _ => 3) (i + 1)) =
              envCons (env 1) (envCons (env 5) (envCons (env 2) (fun _ ↦ env 3))) := by
            funext i; rcases i with _ | _ | _ | _ <;> rfl
          change D0F.interNodeD0.Forces PN (env 0) _ ↔ _
          rw [he]))))
    have hex := DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex hcore)))
    refine hex.of_iff fun env henv ↦ ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨r2, _, r1, _, cn, _, nr, _, hnr, hcn, hr1, hr2, hf⟩
      rwa [hnr, hcn, hr1, hr2] at hf
    · intro hf
      have hnm : normElem P.one (env 0) ∈ s.middle.carrier := by
        unfold normElem; split_ifs
        · exact empty_mem _
        · exact singleton_mem (henv 0)
      exact ⟨apply (X n) e₂, hR₂M, apply (X n) e₁, hR₁M, check PN.one node, hckM,
        normElem P.one (env 0), hnm, rfl, rfl, rfl, rfl, hf⟩
  have hDM : D ∈ s.middle.carrier := by
    have _ := H.mem; have _ : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
    have _ : r₀ ∈ s.middle.carrier := TransitiveModel.trans P.P_mem hr₀P
    have hD_d : Definable1 s.middle.carrier fun r ↦
        (¬ P.Compat r r₀) ∨ ∃ e₃ ∈ entries s.middle.carrier true,
          ∃ R ∈ s.middle.carrier, R = apply (X n) e₃ ∧
            D0F.interNodeD0.Forces PN (normElem P.one r)
              (envCons (check PN.one node) (envCons R
                (envCons (apply (X n) e₁) (fun _ ↦ apply (X n) e₂)))) := by
      have hc_d : Definable1 s.middle.carrier fun r ↦ P.Compat r r₀ := by
        have _ := P.P_mem; have _ := P.le_mem
        change Definable1 s.middle.carrier fun r ↦
          ∃ w ∈ P.P, ZFSet.pair w r ∈ P.le ∧ ZFSet.pair w r₀ ∈ P.le
        zfdef
      zfdef [hfi_def, def_app, hc_d]
    exact sep_mem_of_definable (M := s.middle.carrier) (hD_d.of_iff fun ρ _ ↦
      or_congr_right (exists_congr fun e₃ ↦ and_congr_right fun he₃ ↦
        ⟨fun ⟨_, _, hR, hf⟩ ↦ by dsimp only [ρ_i]; rwa [← hR],
         fun hf ↦ ⟨_, apply_mem H.mem (TransitiveModel.trans (entries_mem true) he₃), rfl, hf⟩⟩))
      P.P_mem
  have hDD : P.IsDense D := fun q hq ↦ by
    by_cases hcomp : P.Compat q r₀
    · obtain ⟨q', hq'P, hq'q, hq'0⟩ := hcomp
      obtain ⟨G, hG, hqG⟩ := exists_generic s.middle P hq'P
      have hGn := normFilter_generic hG
      have hr₁G : normElem P.one r₁ ∈ normFilter P G :=
        ⟨r₁, hG.upward hqG (hGx.subset r₁ hr₁).1 (hq'0.trans hr₀₁), rfl⟩
      have hr₂G : normElem P.one r₂ ∈ normFilter P G :=
        ⟨r₂, hG.upward hqG (hGx.subset r₂ hr₂).1 (hq'0.trans hr₀₂), rfl⟩
      have hn1 : node ∈ val (normFilter P G) (apply (X n) e₁) := by
        have htr := truth_mem hGn hckM hR₁M hckN (H.name he₁).isName
        rw [val_check hGn.one_mem] at htr; exact htr.mpr ⟨_, hr₁G, hf₁⟩
      have hn2 : node ∈ val (normFilter P G) (apply (X n) e₂) := by
        have htr := truth_mem hGn hckM hR₂M hckN (H.name he₂).isName
        rw [val_check hGn.one_mem] at htr; exact htr.mpr ⟨_, hr₂G, hf₂⟩
      obtain ⟨η₁, hη₁, ξ₁, hξ₁, he₁_eq⟩ := ZFSet.mem_prod.mp he₁
      obtain ⟨η₂, hη₂, ξ₂, hξ₂, he₂_eq⟩ := ZFSet.mem_prod.mp he₂
      have hReg₁ := ((H.valid hGn hη₁ hξ₁).1 |> fun h ↦ by rwa [← he₁_eq] at h)
      have hReg₂ := ((H.valid hGn hη₂ hξ₂).1 |> fun h ↦ by rwa [← he₂_eq] at h)
      have hRinter := CaptureBranch.inter_mem (H.tree.system hGn).levels hReg₁ hReg₂ hn1 hn2
      obtain ⟨e₃, he₃, he₃_eq⟩ := H.entry hGn hRinter
      have hρM : ∀ i, ρ_i e₃ i ∈ s.middle.carrier := fun i ↦ by
        rcases i with _ | _ | _ | _
        · exact hckM
        · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) he₃)
        · exact hR₁M
        · exact hR₂M
      have hρN : ∀ i, IsName PN.P (ρ_i e₃ i) := fun i ↦ by
        rcases i with _ | _ | _ | _
        · exact hckN
        · exact (H.name he₃).isName
        · exact (H.name he₁).isName
        · exact (H.name he₂).isName
      have hev : D0F.interNodeD0.eval (val (normFilter P G) ∘ ρ_i e₃) := by
        rw [D0F.eval_interNodeD0]
        simp only [Function.comp_apply, ρ_i, envCons_zero, envCons_succ,
          val_check (one := PN.one) hGn.one_mem, he₃_eq]
        exact ⟨ZFSet.mem_inter.mpr ⟨hn1, hn2⟩,
          fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
      obtain ⟨v, hvG, hvf⟩ := (D0F.truth_lemma hGn D0F.interNodeD0 hρM hρN).mp hev
      obtain ⟨w, hwG, hwq, hwv⟩ := hGn.directed ⟨q', hqG, rfl⟩ hvG
      obtain ⟨r, hrG, rfl⟩ := hwG
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hG.subset hrG, .inr ⟨e₃, he₃, hvf.mono hwv⟩⟩,
        ((normPoset_le (hG.subset hrG) hq'P).mp hwq).trans hq'q⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hcomp⟩, P.le_refl q hq⟩
  obtain ⟨φF, hφF⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) D0F.interNodeD0
  have hPF_F : PureFormula (fun T ρ ↦ Realize T φF ρ) := ⟨φF, fun _ _ _ _ ↦ Iff.rfl⟩
  let hPF_D := (PureFormula.not (PureFormula.bex 12
      ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
       (PureDelta0.pair_mem 0 4 3).toPureFormula))).or
    (PureFormula.bex 1 (PureFormula.ex
      ((pfAppTG.reindex fun | 0 => 0 | 1 => 10 | _ => 1).and
      (PureFormula.ex ((pfNormElemTG.reindex fun | 0 => 0 | 1 => 9 | 2 => 3 | _ => 10).and
      (hPF_F.reindex fun
        | 0 => 7 | 1 => 8 | 2 => 0 | 3 => 12 | 4 => 1 | 5 => 13 | _ => 14))))))
  obtain ⟨φD, hφD⟩ := hPF_D
  let pvec : ℕ → ZFSet.{u} := fun i ↦ match i with
    | 0 => entries s.middle.carrier true | 1 => P.le | 2 => r₀
    | 3 => PN.P | 4 => PN.le | 5 => ∅ | 6 => P.one | 7 => X n
    | 8 => check ∅ node | 9 => apply (X n) e₁ | 10 => apply (X n) e₂ | _ => P.P
  have hpvN : ∀ i, pvec i ∈ N := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
  have hDH : D ∈ Hr :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
  have hDN : D ∈ N := by
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φD) (ρ := pvec) hpvN hPN hDH
      ZFSet.sep_subset fun r hrP ↦ ?_
    have hrH := hHTrans _ (hEl.1 hPN) hrP
    have hnrH := normElem_mem_Hr_tg hθM hθReg hωθ P (hEl.1 hPN) hrP
    rw [ZFSet.mem_sep, hφD { z | z ∈ Hr } hT (envCons r pvec)
      (fun i ↦ by cases i with | zero => exact hrH | succ j => exact hEl.1 (hpvN j))]
    simp only [pvec, envCons_zero, envCons_succ]
    have hre_app : ∀ e R, envCons R (envCons e (envCons r pvec)) ∘
        (fun | 0 => 0 | 1 => 10 | _ => 1) = envCons R (envCons (X n) (fun _ ↦ e)) :=
      fun _ _ ↦ by funext i; rcases i with _ | _ | _ <;> rfl
    have hre_ne : ∀ nr e R, envCons nr (envCons R (envCons e (envCons r pvec))) ∘
        (fun | 0 => 0 | 1 => 9 | 2 => 3 | _ => 10) =
        envCons nr (envCons ∅ (envCons r (fun _ ↦ P.one))) :=
      fun _ _ _ ↦ by funext i; rcases i with _ | _ | _ | _ <;> rfl
    have hre_F : ∀ nr e R, envCons nr (envCons R (envCons e (envCons r pvec))) ∘
        (fun | 0 => 7 | 1 => 8 | 2 => 0 | 3 => 12 | 4 => 1 | 5 => 13 | _ => 14) =
        envCons PN.P (envCons PN.le (envCons nr (envCons (check ∅ node)
          (envCons R (envCons (apply (X n) e₁) (fun _ ↦ apply (X n) e₂)))))) :=
      fun _ _ _ ↦ by funext i; rcases i with _ | _ | _ | _ | _ | _ | _ <;> rfl
    refine ⟨fun h ↦ h.2.imp id ?_, fun h ↦ ⟨hrP, h.imp id ?_⟩⟩
    · rintro ⟨e₃, he₃, hf⟩
      have he₃H := hHTrans _ (hEl.1 hentN) he₃
      have hRH := apply_mem_Hr_tg hθM hθReg (hEl.1 hXN) he₃H
      refine ⟨e₃, he₃, apply (X n) e₃, hRH, ?_, normElem P.one r, hnrH, ?_, ?_⟩
      · change ∀ z ∈ Hr, z ∈ _ ↔ _; rw [hre_app]
        exact (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) he₃H).mpr rfl
      · have h := (pfNormElemTG_iff hθM hθReg hnrH hrH).mpr rfl
        rw [hre_ne]; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using h
      · rw [hre_F]
        exact (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnrH | exact hEl.1 hcknN
                  | exact hRH | exact hEl.1 hR₁N | exact hEl.1 hR₂N)).mpr
          (by simpa only [ρ_i, h1eq, envCons_zero, envCons_succ] using hf)
    · rintro ⟨e₃, he₃, R, hRH, hRapp, nr, hnrH', hnrE, hf⟩
      have he₃H := hHTrans _ (hEl.1 hentN) he₃
      have hRapp' : ∀ z ∈ Hr, z ∈ R ↔ ∃ _ ∈ X n, ∃ w ∈ Hr, ZFSet.pair e₃ w ∈ X n ∧ z ∈ w := by
        change ∀ z ∈ Hr, z ∈ _ ↔ _ at hRapp; rw [hre_app] at hRapp
        simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hRapp
      have hReq := (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) he₃H).mp hRapp'
      have hnrE' : (r = P.one ∧ nr = ∅) ∨ (r ≠ P.one ∧ ∀ z ∈ Hr, z ∈ nr ↔ z = r) := by
        rw [hre_ne] at hnrE; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hnrE
      have hnreq := (pfNormElemTG_iff hθM hθReg hnrH' hrH).mp hnrE'
      rw [hReq] at hRH hf; rw [hnreq] at hnrH' hf
      rw [hre_F] at hf
      exact ⟨e₃, he₃, by
        simpa only [ρ_i, h1eq, envCons_zero, envCons_succ] using
          (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl
            (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
              first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnrH' | exact hEl.1 hcknN
                    | exact hRH | exact hEl.1 hR₁N | exact hEl.1 hR₂N)).mp hf⟩
  obtain ⟨r_hit, hr_hitG, hr_hitD⟩ := hGx.meets_dense D hDN hDD
  obtain ⟨r'', hr''G, hr''h, hr''0⟩ := hGx.directed hr_hitG hr₀G
  have hr''P : r'' ∈ P.P := (hGx.subset r'' hr''G).1
  have hr''N : r'' ∈ N := (hGx.subset r'' hr''G).2
  have hnr''H := normElem_mem_Hr_tg hθM hθReg hωθ P (hEl.1 hPN) hr''P
  have hnr''N : normElem P.one r'' ∈ N := by
    unfold normElem; split_ifs
    · exact h0N
    · exact elemSubmodel_insert_mem_h hθM hθReg hωθ hEl hr''N h0N
  rcases (ZFSet.mem_sep.mp hr_hitD).2 with hno | ⟨e₀, he₀, hf₀⟩
  · exact (hno ⟨r'', hr''P, hr''h, hr''0⟩).elim
  · have hf₀' : D0F.interNodeD0.Forces PN (normElem P.one r'') (ρ_i e₀) :=
      hf₀.mono ((normPoset_le hr''P (hGx.subset r_hit hr_hitG).1).mpr hr''h)
    let hPF_e := (PureDelta0.mem 0 1).toPureFormula.and (PureFormula.ex
      ((pfAppTG.reindex fun | 0 => 0 | 1 => 6 | _ => 1).and
      (hPF_F.reindex fun
        | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 7 | 4 => 0 | 5 => 8 | _ => 9)))
    obtain ⟨φe, hφe⟩ := hPF_e
    let pe : ℕ → ZFSet.{u} := fun i ↦ match i with
      | 0 => entries s.middle.carrier true | 1 => PN.P | 2 => PN.le | 3 => normElem P.one r''
      | 4 => X n | 5 => check ∅ node | 6 => apply (X n) e₁ | _ => apply (X n) e₂
    have hpeN : ∀ i, pe i ∈ N := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
    have hpe_iff : ∀ e ∈ Hr, Realize { z | z ∈ Hr } φe (envCons e pe) ↔
        e ∈ entries s.middle.carrier true ∧
          D0F.interNodeD0.Forces PN (normElem P.one r'') (ρ_i e) := by
      intro e heH
      rw [hφe { z | z ∈ Hr } hT (envCons e pe)
        (fun i ↦ by cases i with | zero => exact heH | succ j => exact hEl.1 (hpeN j))]
      simp only [envCons_zero, envCons_succ, pe]
      refine and_congr_right fun _ ↦ ?_
      have hre_app : ∀ R, envCons R (envCons e pe) ∘ (fun | 0 => 0 | 1 => 6 | _ => 1) =
          envCons R (envCons (X n) (fun _ ↦ e)) := fun _ ↦ by
        funext i; rcases i with _ | _ | _ <;> rfl
      have hre_F : ∀ R, envCons R (envCons e pe) ∘
          (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 7 | 4 => 0 | 5 => 8 | _ => 9) =
          envCons PN.P (envCons PN.le (envCons (normElem P.one r'') (envCons (check ∅ node)
            (envCons R (envCons (apply (X n) e₁) (fun _ ↦ apply (X n) e₂)))))) :=
        fun _ ↦ by funext i; rcases i with _ | _ | _ | _ | _ | _ | _ <;> rfl
      constructor
      · rintro ⟨R, hRH, hRapp, hf⟩
        have hRapp' : ∀ z ∈ Hr, z ∈ R ↔ ∃ _ ∈ X n, ∃ w ∈ Hr, ZFSet.pair e w ∈ X n ∧ z ∈ w := by
          change ∀ z ∈ Hr, z ∈ _ ↔ _ at hRapp; rw [hre_app] at hRapp
          simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hRapp
        have hReq := (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) heH).mp hRapp'
        rw [hReq] at hRH hf; rw [hre_F] at hf
        simpa only [ρ_i, h1eq, envCons_zero, envCons_succ] using
          (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl
            (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
              first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnr''H | exact hEl.1 hcknN
                    | exact hRH | exact hEl.1 hR₁N | exact hEl.1 hR₂N)).mp hf
      · intro hf
        have hRH := apply_mem_Hr_tg hθM hθReg (hEl.1 hXN) heH
        refine ⟨apply (X n) e, hRH, ?_, ?_⟩
        · change ∀ z ∈ Hr, z ∈ _ ↔ _; rw [hre_app]
          exact (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) heH).mpr rfl
        · rw [hre_F]
          exact (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl
            (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
              first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnr''H | exact hEl.1 hcknN
                    | exact hRH | exact hEl.1 hR₁N | exact hEl.1 hR₂N)).mpr
            (by simpa only [ρ_i, h1eq, envCons_zero, envCons_succ] using hf)
    obtain ⟨e₃, he₃N, he₃R⟩ := elemSubmodel_witness hEl hpeN
      ⟨e₀, hHTrans _ (hEl.1 hentN) he₀,
        (hpe_iff e₀ (hHTrans _ (hEl.1 hentN) he₀)).mpr ⟨he₀, hf₀'⟩⟩
    obtain ⟨he₃, hf₃⟩ := (hpe_iff e₃ (hEl.1 he₃N)).mp he₃R
    have hρM : ∀ i, ρ_i e₃ i ∈ s.middle.carrier := fun i ↦ by
      rcases i with _ | _ | _ | _
      · exact hckM
      · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) he₃)
      · exact hR₁M
      · exact hR₂M
    have hρN : ∀ i, IsName PN.P (ρ_i e₃ i) := fun i ↦ by
      rcases i with _ | _ | _ | _
      · exact hckN
      · exact (H.name he₃).isName
      · exact (H.name he₁).isName
      · exact (H.name he₂).isName
    have hmem_e₃ : ForcesMem PN (normElem P.one r'') (check PN.one node) (apply (X n) e₃) := by
      refine ForcesMem.of_dense (mem_normDom.mpr ⟨r'', hr''P, rfl⟩) fun z hz hzr ↦ ?_
      obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
      obtain ⟨G, hG, htG⟩ := exists_generic s.middle P ht
      have hGn := normFilter_generic hG
      have hrG : normElem P.one r'' ∈ normFilter P G :=
        ⟨r'', hG.upward htG hr''P ((normPoset_le ht hr''P).mp hzr), rfl⟩
      have hev := (D0F.truth_lemma hGn D0F.interNodeD0 hρM hρN).mpr ⟨_, hrG, hf₃⟩
      rw [D0F.eval_interNodeD0] at hev
      have hin : node ∈ val (normFilter P G) (apply (X n) e₃) := by
        simpa only [Function.comp_apply, ρ_i, envCons_zero, envCons_succ,
          val_check (one := PN.one) hGn.one_mem] using hev.1
      have htr := truth_mem hGn hckM (hρM 1) hckN (hρN 1)
      rw [val_check hGn.one_mem] at htr
      obtain ⟨v, hvG, hvf⟩ := htr.mp hin
      obtain ⟨w, hwG, hwt, hwv⟩ := hGn.directed ⟨t, htG, rfl⟩ hvG
      exact ⟨w, hGn.subset hwG, hwt, hvf.mono hwv⟩
    have hsub_row : ∀ {ea}, ea ∈ entries s.middle.carrier true →
        (∀ G, ∀ hG : IsGeneric PN G, normElem P.one r'' ∈ G →
          val G (apply (X n) e₃) ⊆ val G (apply (X n) ea)) →
        ZFSet.pair (normElem P.one r'') (ZFSet.pair e₃ ea) ∈
          row s.middle.carrier PN.P PN.le (X n) true := fun {ea} hea hsub ↦
      (H.row_iff (mem_normDom.mpr ⟨r'', hr''P, rfl⟩) he₃ hea).mpr hsub
    refine ⟨r'', hr''G, e₃, he₃, he₃N, hmem_e₃,
      hsub_row he₁ fun G hG hm ↦ by
        have hev := (D0F.truth_lemma hG D0F.interNodeD0 hρM hρN).mpr ⟨_, hm, hf₃⟩
        rw [D0F.eval_interNodeD0] at hev
        simpa only [Function.comp_apply, ρ_i, envCons_zero, envCons_succ] using hev.2.1,
      hsub_row he₂ fun G hG hm ↦ by
        have hev := (D0F.truth_lemma hG D0F.interNodeD0 hρM hρN).mpr ⟨_, hm, hf₃⟩
        rw [D0F.eval_interNodeD0] at hev
        simpa only [Function.comp_apply, ρ_i, envCons_zero, envCons_succ] using hev.2.2⟩

end TopologyByExample.Forcing.CaptureWideModels
