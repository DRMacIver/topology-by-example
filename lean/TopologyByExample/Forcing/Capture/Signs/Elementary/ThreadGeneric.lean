/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.GenericLift
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Fixed
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Threads

/-!
# Thread-pattern filters and density reflection

The threads which are part of a master thread meet every dense set of an elementary submodel:
- `patternFilter t K := { p | p ∈ K ∧ p ⊆ t }`.
- `sub_threads_mem`: any internal subset of a thread condition is a thread condition.
- `meets_dense_threads`: a master condition `(a*, t*)` makes `patternFilter t* K`
  meet every dense subset of `CaptureWide.threads hG` in `K = K₀[G]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel Elementary CapturePatterns CaptureWide

/-- The filter of patterns contained in `t` and belonging to `K`. -/
def patternFilter (t K : ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ K ∧ p ⊆ t }

/-- Membership in `patternFilter`. -/
theorem mem_patternFilter {t K p : ZFSet.{u}} :
    p ∈ patternFilter t K ↔ p ∈ K ∧ p ⊆ t := Iff.rfl

/-- Any internal subset of a thread condition is again a thread condition. -/
theorem sub_threads_mem {M : CTM.{u}} {D : ZFSet.{u}} {hD : D ∈ M.carrier}
    {G : Set ZFSet.{u}} {hG : IsGeneric (prep hD true) G} {p t : ZFSet.{u}}
    (hpW : p ∈ (M.extend (prep hD true) hG).carrier)
    (ht : t ∈ (threads hG).P) (hpt : p ⊆ t) : p ∈ (threads hG).P := by
  have hfix := fixed_closed (chain_prep hD) hG
  have hta : t ∈ anchors hG := (threads_P hG) ▸ ht
  have hts := (mem_assignments (hfix.sub hD)).mp
    (by rw [same_assignments hfix hD]; exact anchors_sub hG hta)
  have hp_fn : IsFunction p :=
    ⟨fun _ hz ↦ hts.2.2.1.1 _ (hpt hz), fun _ _ _ h1 h2 ↦ hts.2.2.1.2 _ _ _ (hpt h1) (hpt h2)⟩
  have hp_dom_sub : dom p ⊆ dom t := fun _ hx ↦
    let ⟨y, hy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, hpt hy⟩
  have hpA : p ∈ assignments M.carrier D true := by
    rw [← same_assignments hfix hD]
    exact (mem_assignments (hfix.sub hD)).mpr ⟨hpW, fun _ hz ↦ hts.2.1 (hpt hz), hp_fn,
      isCountableIn_of_subset (dom_mem hpW) (dom_mem (trans (threads hG).P_mem ht))
        hp_dom_sub hts.2.2.2⟩
  rw [threads_P]
  exact mem_anchors_of_coherent hpA fun v hv ↦
    ((generic_system hG).coh t hta v hv).mono hpt fun _ h ↦ h

/-- Shared `PureFormula` expressing `u ∈ A ∧ u ⊆ s ∧ ForcesMem P b (check P.one u) σ`. -/
private theorem pureFormula_mem_check_forces (M : CTM.{u}) {θ : ZFSet.{u}}
    (hθ : HThetaSize M.carrier θ) (P : ForcingPoset M.carrier)
    (hPow : TransitiveModel.powersetIn M.carrier P.P ∈ HThetaSpace M.carrier θ)
    (hLH : P.le ∈ HThetaSpace M.carrier θ) (h1H : P.one ∈ HThetaSpace M.carrier θ)
    {A σ : ZFSet.{u}} (hAH : A ∈ HThetaSpace M.carrier θ) (hσH : σ ∈ HThetaSpace M.carrier θ)
    (hσN : IsName P.P σ) :
    ∃ χW : ZFFormula, ∀ (u b s : ZFSet.{u}),
      u ∈ HThetaSpace M.carrier θ → b ∈ HThetaSpace M.carrier θ → s ∈ HThetaSpace M.carrier θ →
      (Realize (HThetaSpace M.carrier θ) χW
        (envCons u (fun k ↦ match k with
          | 0 => P.P | 1 => P.le | 2 => P.one | 3 => A | 4 => b | 5 => s | _ => σ)) ↔
        u ∈ A ∧ u ⊆ s ∧ ForcesMem P b (check P.one u) σ) := by
  have : TransitiveModel M.carrier := M.model
  have hPH := hθ.down hPow ((mem_powersetIn P.P_mem).mpr ⟨P.P_mem, fun _ h ↦ h⟩)
  obtain ⟨φM, hφM⟩ := pureFormula_forcesInHTheta (.mem 0 1)
  obtain ⟨φChk, hφChk⟩ := pureFormula_isCheck
  have hC : PureFormula fun T (ζ : ℕ → ZFSet.{u}) ↦
      Realize T φChk (ζ ∘ fun | 0 => 4 | 1 => 1 | _ => 0) :=
    ⟨φChk.reindex (fun | 0 => 4 | 1 => 1 | _ => 0), fun T _ ζ _ ↦ realize_reindex T _ φChk ζ⟩
  have hFm : PureFormula fun T (ζ : ℕ → ZFSet.{u}) ↦
      Realize T φM (ζ ∘ fun | 0 => 2 | 1 => 3 | 2 => 6 | 3 => 0 | _ => 8) :=
    ⟨φM.reindex (fun | 0 => 2 | 1 => 3 | 2 => 6 | 3 => 0 | _ => 8),
      fun T _ ζ _ ↦ realize_reindex T _ φM ζ⟩
  obtain ⟨χW, hχW⟩ := (PureDelta0.mem 0 4).toPureFormula.and
    ((PureDelta0.subset 0 6).toPureFormula.and (PureFormula.ex (hC.and hFm)))
  refine ⟨χW, fun u b s huH hbH hsH ↦ ?_⟩
  have hρH k : (envCons u (fun k ↦ match k with
      | 0 => P.P | 1 => P.le | 2 => P.one | 3 => A
      | 4 => b | 5 => s | _ => σ)) k ∈ HThetaSpace M.carrier θ := by
    rcases k with _ | _ | _ | _ | _ | _ | _ | _ <;>
      first | exact huH | exact hPH | exact hLH | exact h1H | exact hAH
            | exact hbH | exact hsH | exact hσH
  rw [hχW (HThetaSpace M.carrier θ) (fun _ _ hu hv ↦ hθ.down hu hv) _ hρH]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  have hcH := check_mem_heredCardLtIn hθ.mem hθ.regular hθ.omega h1H huH
  have hCIff c (hcH' : c ∈ HThetaSpace M.carrier θ) :
      Realize (HThetaSpace M.carrier θ) φChk (fun | 0 => P.one | 1 => u | _ => c) ↔
        c = check P.one u := by
    rw [hφChk (HThetaSpace M.carrier θ) (fun _ _ hu hv ↦ hθ.down hu hv) _
      (fun k ↦ by rcases k with _ | _ | _ <;> first | exact h1H | exact huH | exact hcH')]
    exact ⟨fun ⟨f, _, hf, hpD, hpz⟩ ↦ (apply_eq_of_mem hf.1 hpz).symm.trans (hf.apply_eq hpD),
      fun he ↦ he ▸ exists_checkApprox_mem_heredCardLtIn hθ.mem hθ.regular hθ.omega h1H huH⟩
  have hMIff := hφM hθ P hPow hLH hbH (ρ := fun | 0 => check P.one u | _ => σ)
    (fun k ↦ by cases k <;> [exact hcH; exact hσH])
    (fun k ↦ by cases k <;> [exact isName_check P.one_mem_P u; exact hσN])
  have hEqs (c : ZFSet.{u}) :
      (envCons c (envCons u (fun k ↦ match k with
        | 0 => P.P | 1 => P.le | 2 => P.one | 3 => A | 4 => b | 5 => s | _ => σ)) ∘
        fun | 0 => 4 | 1 => 1 | _ => 0) = (fun | 0 => P.one | 1 => u | _ => c) ∧
      (envCons c (envCons u (fun k ↦ match k with
        | 0 => P.P | 1 => P.le | 2 => P.one | 3 => A | 4 => b | 5 => s | _ => σ)) ∘
        fun | 0 => 2 | 1 => 3 | 2 => 6 | 3 => 0 | _ => 8) =
      envCons P.P (envCons P.le (envCons b (fun | 0 => c | _ => σ))) :=
    ⟨funext fun k ↦ by rcases k with _ | _ | _ <;> rfl,
     funext fun k ↦ by rcases k with _ | _ | _ | _ | _ <;> rfl⟩
  constructor
  · rintro ⟨c, hcH', hC', hM'⟩
    rw [(hEqs c).1] at hC'; rw [(hEqs c).2] at hM'
    obtain rfl := (hCIff c hcH').mp hC'; exact hMIff.mp hM'
  · intro hF
    refine ⟨check P.one u, hcH, ?_, ?_⟩
    · rw [(hEqs _).1]; exact (hCIff _ hcH).mpr rfl
    · rw [(hEqs _).2]; exact hMIff.mpr hF

/-- Density argument showing `patternFilter t* K` meets every dense `U ∈ K` of `threads hG`. -/
theorem meets_dense_threads (M : CTM.{u}) {D θ K₀ a t U : ZFSet.{u}}
    (hD : D ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (prep hD true) G)
    (hK₀ : CountableElemModel M.carrier θ K₀)
    (hPow : TransitiveModel.powersetIn M.carrier (prep hD true).P ∈ HThetaSpace M.carrier θ)
    (hPK : (prep hD true).P ∈ K₀) (hLK : (prep hD true).le ∈ K₀) (h1K : (prep hD true).one ∈ K₀)
    (hMK : (distinguished hD).P ∈ K₀) (hMLK : (distinguished hD).le ∈ K₀)
    (hAK : assignments M.carrier D true ∈ K₀)
    (hmeet : ∀ E ∈ K₀, (distinguished hD).IsDense E →
      ∃ p ∈ E, p ∈ K₀ ∧ (distinguished hD).Le (ZFSet.pair a t) p)
    (hma : Marked hD a t true) (haG : a ∈ G) (htP : t ∈ (threads hG).P)
    (hUK : U ∈ genericSubmodel (prep hD true) K₀ G) (hUD : (threads hG).IsDense U) :
    ∃ u ∈ patternFilter t (genericSubmodel (prep hD true) K₀ G), u ∈ U := by
  let P := prep hD true; let Q := distinguished hD; let A := assignments M.carrier D true
  have : TransitiveModel M.carrier := M.model
  have hPH := hK₀.member hPK; have hLH := hK₀.member hLK; have h1H := hK₀.member h1K
  have hMH := hK₀.member hMK; have hAH := hK₀.member hAK
  obtain ⟨σ, hσK, hσN, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hUK
  have hσH := hK₀.member hσK; have hσM := hK₀.inside hσK
  let Good (b s : ZFSet.{u}) : Prop := ∃ u ∈ A, u ⊆ s ∧ ForcesMem P b (check P.one u) σ
  let E := ZFSet.sep (fun p ↦
    (∃ b ∈ P.P, ∃ s ∈ A, p = ZFSet.pair b s ∧ Good b s) ∨
    ∀ b ∈ P.P, ∀ s ∈ A, p = ZFSet.pair b s →
      ∀ p' ∈ Q.P, Q.Le p' p → ∀ b' ∈ P.P, ∀ s' ∈ A, p' = ZFSet.pair b' s' → ¬ Good b' s') Q.P
  obtain ⟨χW, hχW⟩ := pureFormula_mem_check_forces M hK₀.toHThetaSize P hPow hLH h1H hAH hσH hσN
  have hGoodDef : Definable2 M.carrier Good := by
    have hAM := assignments_mem hD (wide := true)
    have hFE : Definable2 M.carrier (fun b c ↦ ForcesMem P b c σ) := by
      zfdef [definable3_forcesMem P]
    have hC : Definable2 M.carrier (fun u c ↦ c = check P.one u) := definable2_check P.one_mem
    have hd : Definable2 M.carrier (fun b s ↦
        ∃ u ∈ A, u ⊆ s ∧ ∃ c ∈ M.carrier, c = check P.one u ∧ ForcesMem P b c σ) := by
      zfdef [hC, hFE]
    exact hd.of_iff fun _ _ ↦ exists_congr fun u ↦ and_congr_right fun huA ↦
      and_congr_right fun _ ↦ ⟨fun ⟨c, _, hc, hF⟩ ↦ hc ▸ hF,
        fun hF ↦ ⟨_, check_mem P.one_mem (trans hAM huA), rfl, hF⟩⟩
  have hEM : E ∈ M.carrier := by
    have hPM := P.P_mem; have hAM := assignments_mem hD (wide := true)
    have hQM := Q.P_mem; have hQLM := Q.le_mem
    have hd : Definable1 M.carrier (fun p ↦
        (∃ b ∈ P.P, ∃ s ∈ A, p = ZFSet.pair b s ∧ Good b s) ∨
        ∀ b ∈ P.P, ∀ s ∈ A, p = ZFSet.pair b s →
          ∀ p' ∈ Q.P, ZFSet.pair p' p ∈ Q.le →
            ∀ b' ∈ P.P, ∀ s' ∈ A, p' = ZFSet.pair b' s' → ¬ Good b' s') := by
      zfdef [hGoodDef]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
  have hGood_ex (b s) (hbH : b ∈ HThetaSpace M.carrier θ) (hsH : s ∈ HThetaSpace M.carrier θ) :
      Realize (HThetaSpace M.carrier θ) (.ex χW)
        (fun k ↦ match k with
          | 0 => P.P | 1 => P.le | 2 => P.one | 3 => A | 4 => b | 5 => s | _ => σ) ↔
      Good b s :=
    exists_congr fun u ↦
      ⟨fun ⟨huH, hR⟩ ↦ (hχW u b s huH hbH hsH).mp hR,
       fun hG' ↦ ⟨hK₀.down hAH hG'.1, (hχW u b s (hK₀.down hAH hG'.1) hbH hsH).mpr hG'⟩⟩
  have hEK : E ∈ K₀ := by
    let params : ℕ → ZFSet.{u} :=
      fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => A | 4 => σ | 5 => Q.P | _ => Q.le
    have hParK i : params i ∈ K₀ := by rcases i with _ | _ | _ | _ | _ | _ | _ <;> assumption
    let sh1 : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 1 | 5 => 0 | _ => 7
    let sh2 : ℕ → ℕ := fun | 0 => 6 | 1 => 7 | 2 => 8 | 3 => 9 | 4 => 1 | 5 => 0 | _ => 10
    obtain ⟨χ, hχ⟩ := (PureFormula.bex 1 (PureFormula.bex 5
        ((PureDelta0.isPair 1 0 2).toPureFormula.and
          ⟨χW.ex.reindex sh1, fun T _ ζ _ ↦ realize_reindex T sh1 χW.ex ζ⟩))).or
      (PureFormula.ball 1 (PureFormula.ball 5
        ((PureDelta0.isPair 1 0 2).toPureFormula.imp
          (PureFormula.ball 8 ((PureDelta0.pair_mem 0 3 10).toPureFormula.imp
            (PureFormula.ball 4 (PureFormula.ball 8
              ((PureDelta0.isPair 1 0 2).toPureFormula.imp
                (PureFormula.not
                  ⟨χW.ex.reindex sh2, fun T _ ζ _ ↦ realize_reindex T sh2 χW.ex ζ⟩)))))))))
    refine elemSubmodel_sep_mem hK₀.elem (heredCardLtIn_isTransitive hK₀.mem hK₀.regular.1)
      (φ := χ) hParK hMK (hK₀.subset hEM hMH ZFSet.sep_subset) ZFSet.sep_subset fun p hpQ ↦ ?_
    have hpH := hK₀.down hMH hpQ
    have hr := hχ (HThetaSpace _ θ) (fun _ _ hu hv ↦ hK₀.down hu hv) (envCons p params)
      (fun k ↦ by cases k with | zero => exact hpH | succ k => exact hK₀.member (hParK k))
    rw [ZFSet.mem_sep, and_iff_right hpQ, hr]
    refine or_congr
      (exists_congr fun b ↦ and_congr_right fun hb ↦ exists_congr fun s ↦
        and_congr_right fun hs ↦ and_congr_right fun _ ↦ ?_)
      (forall_congr' fun b ↦ imp_congr_right fun hb ↦ forall_congr' fun s ↦
        imp_congr_right fun hs ↦ imp_congr_right fun _ ↦ forall_congr' fun p' ↦
        imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ forall_congr' fun b' ↦
        imp_congr_right fun hb' ↦ forall_congr' fun s' ↦ imp_congr_right fun hs' ↦
        imp_congr_right fun _ ↦ not_congr ?_)
    · rw [← hGood_ex b s (hK₀.down hPH hb) (hK₀.down hAH hs)]
      exact iff_of_eq (congrArg (Realize (HThetaSpace M.carrier θ) χW.ex)
        (funext fun k ↦ by rcases k with _ | _ | _ | _ | _ | _ | _ <;> rfl))
    · rw [← hGood_ex b' s' (hK₀.down hPH hb') (hK₀.down hAH hs')]
      exact iff_of_eq (congrArg (Realize (HThetaSpace M.carrier θ) χW.ex)
        (funext fun k ↦ by rcases k with _ | _ | _ | _ | _ | _ | _ <;> rfl))
  have hED : Q.IsDense E := fun p hp ↦ by
    by_cases h : ∃ p' ∈ Q.P, Q.Le p' p ∧
        ∃ b' ∈ P.P, ∃ s' ∈ A, p' = ZFSet.pair b' s' ∧ Good b' s'
    · obtain ⟨p', hp', hle, hex⟩ := h; exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', .inl hex⟩, hle⟩
    · refine ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun _ _ _ _ _ p' hp' hle b' hb' s' hs' he hG' ↦
        h ⟨p', hp', hle, b', hb', s', hs', he, hG'⟩⟩, Q.le_refl p hp⟩
  obtain ⟨p, hpE, hpK, hpL⟩ := hmeet E hEK hED
  obtain ⟨b, s, rfl, hmb⟩ := marked_cases (ZFSet.mem_sep.mp hpE).1
  have ⟨hbK, hsK⟩ := hK₀.unpair hpK
  have ⟨hba, hst⟩ := (marked_le hma hmb).mp hpL
  have hbG : b ∈ G := hG.upward haG hmb.family (prep_le.mpr ⟨hma.family, hmb.family, hba⟩)
  rcases (ZFSet.mem_sep.mp hpE).2 with ⟨b₀, -, s₀, -, he, hgood⟩ | hnone
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨u, huK, huR⟩ := elemSubmodel_witness hK₀.elem (φ := χW)
      (ρ := fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => A | 4 => b | 5 => s | _ => σ)
      (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;> assumption)
      ((hGood_ex b s (hK₀.member hbK) (hK₀.member hsK)).mpr hgood)
    obtain ⟨-, hus, huF⟩ := (hχW u b s (hK₀.member huK) (hK₀.member hbK) (hK₀.member hsK)).mp huR
    have huKW : u ∈ genericSubmodel P K₀ G :=
      (mem_genericSubmodel_iff P hG.one_mem).mpr
        ⟨check P.one u, check_mem_model hK₀.toElemModel h1K huK, isName_check P.one_mem_P u,
          val_check hG.one_mem u⟩
    have huU : u ∈ val G σ := by
      rw [← val_check hG.one_mem u]
      exact (truth_mem hG (check_mem P.one_mem (hK₀.inside huK)) hσM
        (isName_check P.one_mem_P u) hσN).mpr ⟨b, hbG, huF⟩
    exact ⟨u, ⟨huKW, fun _ hz ↦ hst (hus hz)⟩, huU⟩
  · have hsP : s ∈ (threads hG).P :=
      sub_threads_mem (subset_genericExtension _ hG.one_mem (hK₀.inside hsK)) htP hst
    obtain ⟨u, huU, hus⟩ := hUD s hsP
    have huA : u ∈ anchors hG := (threads_P hG) ▸ hus.mem_left
    obtain ⟨c₁, hc₁G, huc₁⟩ := mem_anchors.mp huA
    have hchkM := check_mem P.one_mem (trans (assignments_mem hD) (anchors_sub hG huA))
    obtain ⟨c₂, hc₂G, hc₂F⟩ := (truth_mem hG hchkM hσM (isName_check P.one_mem_P u) hσN).mp
      (by rwa [val_check hG.one_mem u])
    obtain ⟨b₁, hb₁G, hb₁b, hb₁c₁⟩ := hG.directed hbG hc₁G
    obtain ⟨b', hb'G, hb'1, hb'c₂⟩ := hG.directed hb₁G hc₂G
    have hub' : u ∈ b' := (prep_le.mp (hb'1.trans hb₁c₁)).2.2 huc₁
    obtain ⟨s', hms', hus'⟩ := exists_marked (hG.subset hb'G) (anchors_sub hG huA) fun v hv ↦
      (mem_prep.mp (hG.subset hb'G)).2.2.2 u hub' v hv
    exact (hnone b hmb.family s hmb.assignment rfl (ZFSet.pair b' s') (mem_marked.mpr hms')
      ((marked_le hms' hmb).mpr ⟨(prep_le.mp (hb'1.trans hb₁b)).2.2,
        fun _ hz ↦ hus' ((System.le_iff.mp hus).2.2 hz)⟩)
      b' (hG.subset hb'G) s' hms'.assignment rfl
      ⟨u, anchors_sub hG huA, hus', hc₂F.mono hb'c₂⟩).elim

end TopologyByExample.Forcing.GuidedIter
