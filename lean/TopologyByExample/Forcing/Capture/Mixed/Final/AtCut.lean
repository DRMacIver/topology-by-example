/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.VStageReflect
public import TopologyByExample.Forcing.Capture.Mixed.Final.BridgeFins
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Recursion
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recursion
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Selection
public import TopologyByExample.Forcing.Internal.HTheta

/-!
# `IsAtCut` invariance under `PaneBridge`

Re-exports `Elementary.{bridge_fixes_vStageIn, subformulas, self_mem_subformulas,
mem_subformulas_of_and, mem_subformulas_of_not, mem_subformulas_of_ex, exists_vStage_reflecting}`
and proves `IsAtCut`, `isAtCut_uniform`, `isAtCut_iff`, and `bridge_maps_atCut`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

export Elementary (bridge_fixes_vStageIn subformulas self_mem_subformulas
  mem_subformulas_of_and mem_subformulas_of_not mem_subformulas_of_ex exists_vStage_reflecting)

open TransitiveModel Elementary CaptureStages CaptureCanonical CaptureFormula
  TreePoset ZFFormula FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}

/-- A single uniform relation characterizing `c = atCut Φ he ht i`. -/
def IsAtCut (Φ : Recipe.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (E T i c : ZFSet.{u}) : Prop :=
  ∃ g ∈ V, IsFunction g ∧ (∀ x ∈ dom g, ∀ y ∈ x, y ∈ dom g) ∧
    i ∈ dom g ∧ apply g i = c ∧
    ∀ x ∈ dom g,
      Select V (Rule Φ V E T x
        (ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g)) (apply g x)

/-- `IsAtCut Φ` is a uniform formula independent of `V`. -/
theorem isAtCut_uniform (Φ : Recipe.{u}) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ IsAtCut Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hSel : TreePoset.Uniform.{u} fun V _ ρ ↦
      Select V (Rule Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) (ρ 4) :=
    (CaptureCanonical.selection (S := fun V _ ρ ↦ Rule Φ V (ρ 1) (ρ 2) (ρ 3) (ρ 4))
      ((rule Φ).reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 0))).reindex
      (fun | 0 => 4 | 1 => 0 | 2 => 1 | 3 => 2 | _ => 3)
  have hTr : TreePoset.Uniform.{u} fun _ _ ρ ↦ ∀ x ∈ dom (ρ 0), ∀ y ∈ x, y ∈ dom (ρ 0) :=
    CaptureFormula.ball (CaptureFormula.Term.domain (.var 0))
      (CaptureFormula.ball (.var 0)
        (CaptureFormula.mem (.var 0) (CaptureFormula.Term.domain (.var 2))))
  have hIn : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 3 ∈ dom (ρ 0) :=
    CaptureFormula.mem (.var 3) (CaptureFormula.Term.domain (.var 0))
  have hAp : TreePoset.Uniform.{u} fun _ _ ρ ↦ apply (ρ 0) (ρ 3) = ρ 4 :=
    CaptureFormula.eq (CaptureFormula.Term.value (.var 0) (.var 3)) (.var 4)
  have hSep : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ p ∈ V, p ∈ ρ 0 ↔ p ∈ ρ 2 ∧ ∃ y ∈ ρ 1, ∃ w ∈ V, p = ZFSet.pair y w :=
    CaptureFormula.all ((CaptureFormula.mem (.var 0) (.var 1)).iff
      ((CaptureFormula.mem (.var 0) (.var 3)).and
        (CaptureFormula.bex (.var 2) (TreePoset.Uniform.ex
          (CaptureFormula.eq (.var 2) (CaptureFormula.Term.pair (.var 1) (.var 0)))))))
  have hSelAp : TreePoset.Uniform.{u} fun V _ ρ ↦
      Select V (Rule Φ V (ρ 3) (ρ 4) (ρ 1) (ρ 0)) (apply (ρ 2) (ρ 1)) :=
    (TreePoset.Uniform.ex
      ((CaptureFormula.eq (.var 0) (CaptureFormula.Term.value (.var 3) (.var 2))).and
        (hSel.reindex (fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 1 | _ => 0)))).of_iff
      fun _ _ ρ hρ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, hw, hs⟩ ↦ by rwa [hw] at hs,
          fun hs ↦ ⟨apply (ρ 2) (ρ 1), apply_mem (hρ 2) (hρ 1), rfl, hs⟩⟩
  have hBody : TreePoset.Uniform.{u} fun V _ ρ ↦
      ρ 0 ∈ dom (ρ 1) →
        ∃ s ∈ V, (∀ p ∈ V, p ∈ s ↔ p ∈ ρ 1 ∧ ∃ y ∈ ρ 0, ∃ w ∈ V, p = ZFSet.pair y w) ∧
          Select V (Rule Φ V (ρ 2) (ρ 3) (ρ 0) s) (apply (ρ 1) (ρ 0)) :=
    ((CaptureFormula.mem (.var 0) (CaptureFormula.Term.domain (.var 1))).not.or
      (TreePoset.Uniform.ex
        ((hSep.reindex fun | 0 => 0 | 1 => 1 | _ => 2).and hSelAp))).of_iff
      fun _ _ _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, imp_iff_not_or]
  have hAll : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ x ∈ V, x ∈ dom (ρ 0) →
        ∃ s ∈ V, (∀ p ∈ V, p ∈ s ↔ p ∈ ρ 0 ∧ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) ∧
          Select V (Rule Φ V (ρ 1) (ρ 2) x s) (apply (ρ 0) x) :=
    (TreePoset.Uniform.ex hBody.not).not.of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ, not_exists, not_and, not_not]
  refine (TreePoset.Uniform.ex (CaptureCanonical.function.and
    (hTr.and (hIn.and (hAp.and hAll))))).of_iff
    fun V _ ρ _ ↦ exists_congr fun g ↦ and_congr_right fun hgV ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦
        ⟨fun h x hx ↦ by
            obtain ⟨s, hsV, hsiff, hsel⟩ := h x (trans (dom_mem hgV) hx) hx
            have : s = ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g :=
              ZFSet.ext fun p ↦ by
                by_cases hp : p ∈ V
                · exact (hsiff p hp).trans
                    (ZFSet.mem_sep (p := fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w)).symm
                · exact ⟨fun h' ↦ (hp (trans hsV h')).elim,
                    fun h' ↦ (hp (trans hgV (ZFSet.mem_sep.mp h').1)).elim⟩
            exact this ▸ hsel,
         fun h x _ hx ↦ by
            have hsep_mem : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g ∈ V :=
              sep_mem_of_definable ((DefinablePred.bex_const trans (trans (dom_mem hgV) hx)
                (DefinablePred.ex (Delta0Pred.isPair trans nonempty 1 0 2).toDefinable)).of_iff
                fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hgV
            exact ⟨_, hsep_mem, fun _ _ ↦ ZFSet.mem_sep, h x hx⟩⟩

private theorem insert_tc_trans {x y z : ZFSet.{u}}
    (hy : y ∈ insert x (tc x)) (hz : z ∈ y) : z ∈ insert x (tc x) :=
  ZFSet.mem_insert_of_mem _ ((ZFSet.mem_insert_iff.mp hy).elim
    (fun he ↦ subset_tc x (he ▸ hz)) fun h ↦ isTransitive_tc x _ h hz)

/-- For every `i ∈ V`, `IsAtCut Φ V E T i c` holds iff `c = atCut Φ he ht i`. -/
theorem isAtCut_iff (Φ : Recipe.{u}) {E T i c : ZFSet.{u}}
    (he : E ∈ V) (ht : T ∈ V) (hi : i ∈ V) :
    IsAtCut Φ V E T i c ↔ c = atCut Φ he ht i := by
  constructor
  · rintro ⟨g, hgV, hgfn, hgtr, hid, happi, hrec⟩
    have hval : ∀ x, x ∈ dom g → apply g x = atCut Φ he ht x := fun x ↦ by
      induction x using ZFSet.inductionOn with
      | h x ih =>
        intro hxd
        have htab : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g =
            table Φ he ht x := ZFSet.ext fun p ↦ by
          rw [ZFSet.mem_sep, table, mem_wfRecGraph]
          exact ⟨fun ⟨hpg, y, hyx, _, _, hp⟩ ↦ hp ▸ ⟨y, hyx, congrArg (ZFSet.pair y)
                ((apply_eq_of_mem hgfn (hp ▸ hpg)).symm.trans (ih y hyx (hgtr x hxd y hyx)))⟩,
            fun ⟨y, hyx, hp⟩ ↦ hp ▸
              ⟨by change ZFSet.pair y (atCut Φ he ht y) ∈ g
                  rw [← ih y hyx (hgtr x hxd y hyx)]; exact pair_apply_mem hgfn (hgtr x hxd y hyx),
                y, hyx, atCut Φ he ht y,
                by rw [← ih y hyx (hgtr x hxd y hyx)]
                   exact apply_mem hgV (trans (dom_mem hgV) (hgtr x hxd y hyx)),
                rfl⟩⟩
        have hs1 := hrec x hxd; rw [htab] at hs1
        change apply g x = wfRec (step Φ he ht) x; rw [wfRec_eq]
        exact Select.unique (apply_mem hgV (trans (dom_mem hgV) hxd))
          (step_mem Φ he ht x (trans (dom_mem hgV) hxd) _
            (table_mem Φ he ht (trans (dom_mem hgV) hxd)))
          hs1
          (step_spec Φ he ht (trans (dom_mem hgV) hxd)
            (table_mem Φ he ht (trans (dom_mem hgV) hxd))).2
    exact happi.symm.trans (hval i hid)
  · rintro rfl
    let t := insert i (tc i); have htV := TransitiveModel.insert_mem hi (tc_mem hi)
    have hfn := csIter_isFunction_wfRecGraph (step Φ he ht) t
    have hdom : ∀ x, x ∈ dom (wfRecGraph (step Φ he ht) t) ↔ x ∈ t := fun x ↦ by
      rw [mem_dom]
      exact ⟨fun ⟨_, hv⟩ ↦ let ⟨_, hx', hp⟩ := mem_wfRecGraph.mp hv; (ZFSet.pair_inj.mp hp).1 ▸ hx',
        fun hx ↦ ⟨atCut Φ he ht x, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩⟩
    refine ⟨wfRecGraph (step Φ he ht) t, wfRecGraph_mem (step_mem Φ he ht) (step_def Φ he ht) htV,
      hfn, fun _ hxd _ hyx ↦ (hdom _).mpr (insert_tc_trans ((hdom _).mp hxd) hyx),
      (hdom i).mpr (ZFSet.mem_insert _ _),
      apply_eq_of_mem hfn (mem_wfRecGraph.mpr ⟨i, ZFSet.mem_insert _ _, rfl⟩), fun x hxd ↦ ?_⟩
    have hxt := (hdom x).mp hxd; have hxV := trans htV hxt
    have htab : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w)
        (wfRecGraph (step Φ he ht) t) = table Φ he ht x := ZFSet.ext fun p ↦ by
      rw [ZFSet.mem_sep, mem_wfRecGraph, table, mem_wfRecGraph]
      exact ⟨fun ⟨⟨_, _, hp⟩, y, hyx, _, _, e⟩ ↦ by
          rw [e] at hp ⊢; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨y, hyx, rfl⟩,
        fun ⟨y, hyx, e⟩ ↦ e ▸ ⟨⟨y, insert_tc_trans hxt hyx, rfl⟩, y, hyx, atCut Φ he ht y,
          atCut_mem Φ he ht (trans htV (insert_tc_trans hxt hyx)), rfl⟩⟩
    rw [htab, apply_eq_of_mem hfn (mem_wfRecGraph.mpr ⟨x, hxt, rfl⟩)]
    change Select V (Rule Φ V E T x (table Φ he ht x)) (wfRec (step Φ he ht) x); rw [wfRec_eq]
    exact (step_spec Φ he ht hxV (table_mem Φ he ht hxV)).2

/-- Any `PaneBridge V V θ K` fixing a reflecting stage `vStageIn V α` carries
`atCut Φ hE₁ hT₁ i` to `atCut Φ hE₂ hT₂ i`. -/
theorem bridge_maps_atCut (Φ : Recipe.{u}) (b : PaneBridge V V θ K) {φ : ZFFormula}
    (hφ : ∀ {U : Set ZFSet.{u}} [TransitiveModel U] (ρ : ℕ → ZFSet.{u}),
      (∀ k, ρ k ∈ U) → (Realize U φ ρ ↔ IsAtCut Φ U (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    {α : ZFSet.{u}} (hαV : α ∈ V) (hαO : α.IsOrdinal)
    (hVαK : vStageIn V α ∈ K) (hmap_Vα : b.map (vStageIn V α) = vStageIn V α)
    (hrefl : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn V α) →
      (Realize { z | z ∈ vStageIn V α } φ ρ ↔ Realize V φ ρ))
    {E₁ E₂ T₁ T₂ i : ZFSet.{u}}
    (hE₁ : E₁ ∈ V) (hE₂ : E₂ ∈ V) (hT₁ : T₁ ∈ V) (hT₂ : T₂ ∈ V) (hi : i ∈ V)
    (hE₁K : E₁ ∈ K) (hT₁K : T₁ ∈ K) (hiK : i ∈ K)
    (hmapE : b.map E₁ = E₂) (hmapT : b.map T₁ = T₂) (hmapi : b.map i = i)
    (hE₁A : E₁ ∈ vStageIn V α) (hT₁A : T₁ ∈ vStageIn V α) (hiA : i ∈ vStageIn V α)
    (hc₁K : atCut Φ hE₁ hT₁ i ∈ K) (hc₁A : atCut Φ hE₁ hT₁ i ∈ vStageIn V α) :
    b.map (atCut Φ hE₁ hT₁ i) = atCut Φ hE₂ hT₂ i := by
  let c₁ := atCut Φ hE₁ hT₁ i
  have hrel : ∀ (χ : ZFFormula) (s : ℕ), ∃ ψ : ZFFormula,
      ∀ ρ : ℕ → ZFSet.{u}, ρ s ∈ HThetaSpace V θ →
        (Realize (HThetaSpace V θ) ψ ρ ↔ Realize { z | z ∈ ρ s } χ ρ) := fun χ ↦ by
    induction χ with
    | eq j k => exact fun _ ↦ ⟨.eq j k, fun _ _ ↦ Iff.rfl⟩
    | mem j k => exact fun _ ↦ ⟨.mem j k, fun _ _ ↦ Iff.rfl⟩
    | and _ _ ih₁ ih₂ => exact fun s ↦ let ⟨ψ₁, h₁⟩ := ih₁ s; let ⟨ψ₂, h₂⟩ := ih₂ s
        ⟨.and ψ₁ ψ₂, fun ρ hρ ↦ and_congr (h₁ ρ hρ) (h₂ ρ hρ)⟩
    | not _ ih => exact fun s ↦ let ⟨ψ, h⟩ := ih s; ⟨.not ψ, fun ρ hρ ↦ not_congr (h ρ hρ)⟩
    | ex _ ih => exact fun s ↦ let ⟨ψ, h⟩ := ih (s + 1)
        ⟨.ex ((ZFFormula.mem 0 (s + 1)).and ψ), fun ρ hρ ↦
          ⟨fun ⟨x, _, hxs, hxR⟩ ↦ ⟨x, hxs, (h (envCons x ρ) hρ).mp hxR⟩,
           fun ⟨x, hxs, hxR⟩ ↦ ⟨x, b.source.down hρ hxs, hxs, (h (envCons x ρ) hρ).mpr hxR⟩⟩⟩
  let s := max 4 φ.freeBound
  have hs0 : 0 ≠ s := by omega
  have hs1 : 1 ≠ s := by omega
  have hs2 : 2 ≠ s := by omega
  have hs3 : 3 ≠ s := by omega
  let ρ : ℕ → ZFSet.{u} := fun k ↦
    if k = 0 then E₁ else if k = 1 then T₁ else if k = 2 then i
    else if k = 3 then c₁ else if k = s then vStageIn V α else ∅
  have hρK : ∀ k, ρ k ∈ K := fun k ↦ by
    simp only [ρ]; split_ifs <;> first | assumption | exact b.source.empty
  have h0A : ∅ ∈ vStageIn V α := (mem_vStageIn_iff hαV hαO).mpr ⟨empty_mem _, by
    have hαne : α ≠ ∅ := fun he ↦ by
      have := ((mem_vStageIn_iff hαV hαO).mp hiA).2; simp [he] at this
    have h0a := ((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem hαO).mp
      (ZFSet.empty_subset _)).resolve_left hαne.symm
    simpa using ZFSet.rank_lt_of_mem h0a⟩
  let ρ₀ : ℕ → ZFSet.{u} := fun k ↦ if k = s then ∅ else ρ k
  have hρ₀A : ∀ k, ρ₀ k ∈ vStageIn V α := fun k ↦ by
    by_cases hks : k = s
    · simpa [ρ₀, hks] using h0A
    · simp only [ρ₀, ρ, hks, ↓reduceIte]; split_ifs <;> assumption
  have h1 : Realize { z | z ∈ vStageIn V α } φ ρ :=
    (realize_congr fun k hk ↦ by
      have : k ≠ s := by omega
      simp [ρ₀, this]).mpr
      ((hrefl ρ₀ hρ₀A).mpr ((hφ ρ₀ fun k ↦ trans (vStageIn_mem hαV) (hρ₀A k)).mpr
        (by simpa [ρ₀, ρ, hs0, hs1, hs2, hs3] using (isAtCut_iff Φ hE₁ hT₁ hi).mpr rfl)))
  obtain ⟨ψ, hψ⟩ := hrel φ s
  have hρs : ρ s = vStageIn V α := by simp [ρ, hs0.symm, hs1.symm, hs2.symm, hs3.symm]
  have h2 : Realize { z | z ∈ vStageIn V α } φ (b.map ∘ ρ) := by
    have hms : (b.map ∘ ρ) s = vStageIn V α := by
      change b.map (ρ s) = vStageIn V α; rw [hρs, hmap_Vα]
    exact hms ▸ (hψ (b.map ∘ ρ) (b.image (hρK s))).mp
      ((b.transfer ψ ρ hρK).mp ((hψ ρ (b.source.member (hρK s))).mpr (hρs.symm ▸ h1)))
  let ρ₁ : ℕ → ZFSet.{u} := fun k ↦ if k = s then ∅ else (b.map ∘ ρ) k
  have hρ₁A : ∀ k, ρ₁ k ∈ vStageIn V α := fun k ↦ by
    by_cases hks : k = s
    · simpa [ρ₁, hks] using h0A
    · simp only [ρ₁, hks, ↓reduceIte, Function.comp_apply]
      rw [← hmap_Vα]; exact (b.mem (hρK k) hVαK).mp (by simpa [ρ₀, hks] using hρ₀A k)
  have h3 := (hφ ρ₁ fun k ↦ trans (vStageIn_mem hαV) (hρ₁A k)).mp
    ((hrefl ρ₁ hρ₁A).mp ((realize_congr fun k hk ↦ by
      have : k ≠ s := by omega
      simp [ρ₁, this]).mp h2))
  have hρ₁0 : ρ₁ 0 = E₂ := by simp [ρ₁, ρ, hs0, hmapE]
  have hρ₁1 : ρ₁ 1 = T₂ := by simp [ρ₁, ρ, hs1, hmapT]
  have hρ₁2 : ρ₁ 2 = i := by simp [ρ₁, ρ, hs2, hmapi]
  have hρ₁3 : ρ₁ 3 = b.map c₁ := by simp [ρ₁, ρ, hs3]
  rw [hρ₁0, hρ₁1, hρ₁2, hρ₁3] at h3
  exact (isAtCut_iff Φ hE₂ hT₂ hi).mp h3

end TopologyByExample.Forcing.CaptureFinal
