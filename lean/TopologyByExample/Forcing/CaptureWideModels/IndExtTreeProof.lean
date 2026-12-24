/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeGen

/-!
# Statements 2 & 3 (`IndGenAt`, `ElemExtAt`, `HasIndExt`) for Case 1 `S` steps (Part 2)

Completes the Case 1 Souslin-tree (`S`) successor step `δ → insert δ δ`:

1. `D0F.subD0`, `D0F.interNodeD0`: bounded forcing formulas for `R₁ ⊆ R₂`
   and `node ∈ R₃ ∧ R₃ ⊆ R₁ ∧ R₃ ⊆ R₂`.
2. `treeBranchNodes_mem_ext`: membership of `b_K` in `s.middle[G₀']`.
3. `row_of_forces_sub`, `forces_mem_of_row`, `forces_mem_of_cone`:
   bridges between `CaptureBranch.Table` comparison rows and `D0F`/`ForcesMem`.
4. `elem_entry_inter_in_gx`: finds `r'' ∈ G_x` and `e₃ ∈ entries ∩ N`
   forcing `node ∈ R_{e₃} ⊆ R_{e₁} ∩ R_{e₂}`.
5. `coupleTreeFilter_isElemGeneric`, `coupleTreeFilter_extendsElem`,
   `G₀'_elem_eq_couple`.
6. `indGenAt_tree_step`, `elemExtAt_tree_step`, `hasIndExt_tree_step`
   (preserving the forbidden set `V₀' = V₀`).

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

/-! ### 1. `D0F` inclusion formulas and row/cone bridges -/

/-- `D0F` formula for `ρ 0 ⊆ ρ 1`. -/
def D0F.subD0 : D0F := D0F.ball 0 (D0F.mem 0 2)

/-- Semantic equivalence for `D0F.subD0`. -/
theorem D0F.eval_subD0 (ρ : ℕ → ZFSet.{u}) :
    D0F.subD0.eval ρ ↔ ρ 0 ⊆ ρ 1 := by
  simp only [D0F.subD0, D0F.eval_ball, D0F.eval, envCons_zero, envCons_succ]; rfl

/-- `D0F` formula for `ρ 0 ∈ ρ 1 ∧ ρ 1 ⊆ ρ 2 ∧ ρ 1 ⊆ ρ 3`. -/
def D0F.interNodeD0 : D0F :=
  (D0F.mem 0 1).and
    ((D0F.subD0.reindex fun | 0 => 1 | _ => 2).and
     (D0F.subD0.reindex fun | 0 => 1 | _ => 3))

/-- Semantic equivalence for `D0F.interNodeD0`. -/
theorem D0F.eval_interNodeD0 (ρ : ℕ → ZFSet.{u}) :
    D0F.interNodeD0.eval ρ ↔ ρ 0 ∈ ρ 1 ∧ ρ 1 ⊆ ρ 2 ∧ ρ 1 ⊆ ρ 3 := by
  simp only [D0F.interNodeD0, D0F.eval, D0F.eval_reindex, D0F.eval_subD0]
  rfl

/-- `row` membership from forcing `D0F.subD0`. -/
theorem row_of_forces_sub {P : ForcingPoset s.middle.carrier} {U X : ZFSet.{u}}
    (H : CaptureBranch.Table (normPoset P) U X)
    {r e₁ e₂ : ZFSet.{u}} (hr : r ∈ P.P)
    (he₁ : e₁ ∈ entries s.middle.carrier true) (he₂ : e₂ ∈ entries s.middle.carrier true)
    (hf : D0F.subD0.Forces (normPoset P) (normElem P.one r)
      (envCons (apply X e₁) (fun _ ↦ apply X e₂))) :
    ZFSet.pair (normElem P.one r) (ZFSet.pair e₁ e₂) ∈
      row s.middle.carrier (normPoset P).P (normPoset P).le X true := by
  have hnr : normElem P.one r ∈ (normPoset P).P := mem_normDom.mpr ⟨r, hr, rfl⟩
  refine (H.row_iff hnr he₁ he₂).mpr fun G hG hmem ↦ ?_
  have hρM : ∀ i, envCons (apply X e₁) (fun _ ↦ apply X e₂) i ∈ s.middle.carrier := fun i ↦ by
    cases i <;> exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) (by assumption))
  have hρN : ∀ i, IsName (normPoset P).P (envCons (apply X e₁) (fun _ ↦ apply X e₂) i) :=
    fun i ↦ by cases i <;> exact (H.name (by assumption)).isName
  have hev := (D0F.truth_lemma hG D0F.subD0 hρM hρN).mpr ⟨_, hmem, hf⟩
  simpa only [D0F.eval_subD0, Function.comp_apply, envCons_zero, envCons_succ] using hev

/-- Monotonicity of `ForcesMem` along a `CaptureBranch.Table` comparison row. -/
theorem forces_mem_of_row {P : ForcingPoset s.middle.carrier} {U X : ZFSet.{u}}
    (H : CaptureBranch.Table (normPoset P) U X)
    {r e₁ e₂ node : ZFSet.{u}} (hr : r ∈ P.P)
    (he₁ : e₁ ∈ entries s.middle.carrier true) (he₂ : e₂ ∈ entries s.middle.carrier true)
    (hnode : node ∈ s.middle.carrier)
    (hfm : ForcesMem (normPoset P) (normElem P.one r) (check (normPoset P).one node) (apply X e₁))
    (hrow : ZFSet.pair (normElem P.one r) (ZFSet.pair e₁ e₂) ∈
      row s.middle.carrier (normPoset P).P (normPoset P).le X true) :
    ForcesMem (normPoset P) (normElem P.one r) (check (normPoset P).one node) (apply X e₂) := by
  let PN := normPoset P
  have hnr : normElem P.one r ∈ PN.P := mem_normDom.mpr ⟨r, hr, rfl⟩
  have hckM : check PN.one node ∈ s.middle.carrier := check_mem PN.one_mem hnode
  have hckN : IsName PN.P (check PN.one node) := isName_check PN.one_mem_P node
  have h2M : apply X e₂ ∈ s.middle.carrier :=
    apply_mem H.mem (TransitiveModel.trans (entries_mem true) he₂)
  have h2N : IsName PN.P (apply X e₂) := (H.name he₂).isName
  have h1M : apply X e₁ ∈ s.middle.carrier :=
    apply_mem H.mem (TransitiveModel.trans (entries_mem true) he₁)
  have h1N : IsName PN.P (apply X e₁) := (H.name he₁).isName
  refine ForcesMem.of_dense hnr fun z hz hzr ↦ ?_
  obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
  obtain ⟨G, hG, htG⟩ := exists_generic s.middle P ht
  have hGn := normFilter_generic hG
  have hrG : normElem P.one r ∈ normFilter P G :=
    ⟨r, hG.upward htG hr ((normPoset_le ht hr).mp hzr), rfl⟩
  have hin1 : node ∈ val (normFilter P G) (apply X e₁) := by
    have htr := truth_mem hGn hckM h1M hckN h1N
    rw [val_check hGn.one_mem] at htr
    exact htr.mpr ⟨_, hrG, hfm⟩
  have hin2 : node ∈ val (normFilter P G) (apply X e₂) :=
    (H.row_iff hnr he₁ he₂).mp hrow _ hGn hrG hin1
  have htr2 := truth_mem hGn hckM h2M hckN h2N
  rw [val_check hGn.one_mem] at htr2
  obtain ⟨v, hvG, hvf⟩ := htr2.mp hin2
  obtain ⟨w, hwG, hwt, hwv⟩ := hGn.directed ⟨t, htG, rfl⟩ hvG
  exact ⟨w, hGn.subset hwG, hwt, hvf.mono hwv⟩

/-- Forcing `apply X e = cone Ω (apply U Ω) γ l` implies forcing `(γ, l) ∈ apply X e`. -/
theorem forces_mem_of_cone {P : ForcingPoset s.middle.carrier} {U X : ZFSet.{u}}
    (H : CaptureBranch.Table (normPoset P) U X)
    {r e γ l : ZFSet.{u}} (hr : r ∈ P.P) (he : e ∈ entries s.middle.carrier true)
    (hγ : γ ∈ aleph1In s.middle.carrier) (hl : l ∈ ZFSet.omega.{u})
    (hfc : D0F.coneEqRecordD0.Forces (normPoset P) (normElem P.one r)
      (envCons (check (normPoset P).one (aleph1In s.middle.carrier))
        (envCons U (envCons (apply X e)
          (envCons (check (normPoset P).one γ)
            (envCons (check (normPoset P).one l)
              (fun _ ↦ check (normPoset P).one ZFSet.omega.{u}))))))) :
    ForcesMem (normPoset P) (normElem P.one r)
      (check (normPoset P).one (ZFSet.pair γ l)) (apply X e) := by
  let PN := normPoset P
  let Ω := aleph1In s.middle.carrier
  have hnr : normElem P.one r ∈ PN.P := mem_normDom.mpr ⟨r, hr, rfl⟩
  have hγM : γ ∈ s.middle.carrier := TransitiveModel.trans aleph1In_mem hγ
  have hlM : l ∈ s.middle.carrier := TransitiveModel.trans omega_mem hl
  have hckM := check_mem PN.one_mem (pair_mem hγM hlM)
  have hckN := isName_check PN.one_mem_P (ZFSet.pair γ l)
  have hRM := apply_mem H.mem (TransitiveModel.trans (entries_mem true) he)
  have hRN := (H.name he).isName
  let ρ := envCons (check PN.one Ω) (envCons U (envCons (apply X e)
    (envCons (check PN.one γ) (envCons (check PN.one l) (fun _ ↦ check PN.one ZFSet.omega.{u})))))
  have hρM : ∀ i, ρ i ∈ s.middle.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact check_mem PN.one_mem aleph1In_mem
    · exact H.tree.mem
    · exact hRM
    · exact check_mem PN.one_mem hγM
    · exact check_mem PN.one_mem hlM
    · exact check_mem PN.one_mem omega_mem
  have hρN : ∀ i, IsName PN.P (ρ i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact isName_check PN.one_mem_P Ω
    · exact H.tree.isName
    · exact hRN
    · exact isName_check PN.one_mem_P γ
    · exact isName_check PN.one_mem_P l
    · exact isName_check PN.one_mem_P ZFSet.omega.{u}
  refine ForcesMem.of_dense hnr fun z hz hzr ↦ ?_
  obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
  obtain ⟨G, hG, htG⟩ := exists_generic s.middle P ht
  have hGn := normFilter_generic hG
  have hrG : normElem P.one r ∈ normFilter P G :=
    ⟨r, hG.upward htG hr ((normPoset_le ht hr).mp hzr), rfl⟩
  have hev := (D0F.truth_lemma hGn D0F.coneEqRecordD0 hρM hρN).mpr ⟨_, hrG, hfc⟩
  have hc : val (normFilter P G) ∘ ρ =
      envCons Ω (envCons (val (normFilter P G) U)
        (envCons (val (normFilter P G) (apply X e))
          (envCons γ (envCons l (fun _ ↦ ZFSet.omega.{u}))))) := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
      simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ] <;>
      exact val_check (one := PN.one) hGn.one_mem _
  have heq := (D0F.eval_coneEqRecordD0 (H.tree.system hGn).levels hγ hl).mp (hc ▸ hev)
  have hin : ZFSet.pair γ l ∈ val (normFilter P G) (apply X e) :=
    heq ▸ CaptureBranch.root (H.tree.system hGn).levels hγ hl
  have htr := truth_mem hGn hckM hRM hckN hRN
  rw [val_check hGn.one_mem] at htr
  obtain ⟨v, hvG, hvf⟩ := htr.mp hin
  obtain ⟨w, hwG, hwt, hwv⟩ := hGn.directed ⟨t, htG, rfl⟩ hvG
  exact ⟨w, hGn.subset hwG, hwt, hvf.mono hwv⟩

/-- `treeBranchNodes Ω π K` is represented by a set in any transitive extension
containing `Ω`, `π`, and `genericSet T K`. -/
theorem treeBranchNodes_mem_ext {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π : ZFSet.{u}} (L : Levels W Ω π)
    {K : Set ZFSet.{u}} (hK : IsGeneric (CaptureBranch.order L) K)
    {V : Set ZFSet.{u}} [TransitiveModel V]
    (hΩV : Ω ∈ V) (hπV : π ∈ V) (hKV : genericSet (CaptureBranch.order L) K ∈ V) :
    ∃ b ∈ V, ∀ node, node ∈ treeBranchNodes Ω π K ↔ node ∈ b := by
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hnodes : nodes Ω ∈ V := prod_mem hΩV omega_mem
  have hcone_d : Definable3 V fun c α k ↦
      α ∈ Ω ∧ k ∈ ZFSet.omega.{u} ∧ c = cone Ω π α k := by
    have hdown_d : Definable3 V fun f β α ↦
        ∀ z ∈ V, z ∈ f ↔ ∃ g ∈ V, ZFSet.pair (ZFSet.pair β α) g ∈ π ∧ z ∈ g := by
      zfdef
    let _ := hdown_d
    have h1 : Definable3 V fun c α k ↦
        α ∈ Ω ∧ k ∈ ZFSet.omega.{u} ∧
        ∀ z ∈ V, z ∈ c ↔ ∃ β ∈ Ω, ∃ l ∈ ZFSet.omega.{u},
          z = ZFSet.pair β l ∧ α ⊆ β ∧
          ∃ g ∈ V, ZFSet.pair (ZFSet.pair β α) g ∈ π ∧ ZFSet.pair l k ∈ g := by
      zfdef
    exact h1.of_iff fun ρ hρ ↦ and_congr_right fun hα ↦ and_congr_right fun hk ↦ by
      have hpair_iff : ∀ z,
          z ∈ cone Ω π (ρ 1) (ρ 2) ↔
            ∃ β ∈ Ω, ∃ l ∈ ZFSet.omega.{u}, z = ZFSet.pair β l ∧ (ρ 1) ⊆ β ∧
              ∃ g ∈ V, ZFSet.pair (ZFSet.pair β (ρ 1)) g ∈ π ∧ ZFSet.pair l (ρ 2) ∈ g := by
        intro z; constructor
        · intro hc
          unfold cone above at hc
          obtain ⟨β, hβ, l, hl, rfl, hαβ, hd⟩ := ZFSet.mem_pairSep.mp hc
          have hf := L.func β hβ (ρ 1) hα hαβ
          have hkl : ZFSet.pair l (ρ 2) ∈ apply π (ZFSet.pair β (ρ 1)) := by
            have hdom_l : l ∈ dom (apply π (ZFSet.pair β (ρ 1))) := by
              obtain ⟨y, hy, _⟩ := hf.2 l hl; exact mem_dom.mpr ⟨y, hy⟩
            rw [← ZFSet.mem_singleton.mp hd]
            exact pair_apply_mem (isFunction_of_isFunc hf) hdom_l
          rw [apply, ZFSet.mem_sUnion] at hkl
          obtain ⟨g, hg, hkl'⟩ := hkl
          exact ⟨β, hβ, l, hl, rfl, hαβ, g,
            TransitiveModel.trans (ran_mem hπV) (ZFSet.mem_sep.mp hg).1,
            (ZFSet.mem_sep.mp hg).2, hkl'⟩
        · rintro ⟨β, hβ, l, hl, rfl, hαβ, g, _, hbg, hkl⟩
          have hf := L.func β hβ (ρ 1) hα hαβ
          exact mem_cone.mpr ⟨hβ, hl, hαβ, apply_eq_of_mem (isFunction_of_isFunc hf) (by
            rw [apply, ZFSet.mem_sUnion]
            exact ⟨g, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hbg⟩, hbg⟩, hkl⟩)⟩
      have hcm : cone Ω π (ρ 1) (ρ 2) ∈ V := by
        have hdef_z : Definable1 V fun z ↦
            ∃ β ∈ Ω, ∃ l ∈ ZFSet.omega.{u}, z = ZFSet.pair β l ∧ (ρ 1) ⊆ β ∧
              ∃ g ∈ V, ZFSet.pair (ZFSet.pair β (ρ 1)) g ∈ π ∧ ZFSet.pair l (ρ 2) ∈ g := by
          have _ : ρ 1 ∈ V := hρ 1; have _ : ρ 2 ∈ V := hρ 2
          have _ := hπV; have _ := hΩV; zfdef
        have hs' : ZFSet.sep (fun z ↦
            ∃ β ∈ Ω, ∃ l ∈ ZFSet.omega.{u}, z = ZFSet.pair β l ∧ (ρ 1) ⊆ β ∧
              ∃ g ∈ V, ZFSet.pair (ZFSet.pair β (ρ 1)) g ∈ π ∧ ZFSet.pair l (ρ 2) ∈ g)
            (nodes Ω) ∈ V := sep_mem_of_definable hdef_z hnodes
        have heq : cone Ω π (ρ 1) (ρ 2) =
            ZFSet.sep (fun z ↦
              ∃ β ∈ Ω, ∃ l ∈ ZFSet.omega.{u}, z = ZFSet.pair β l ∧ (ρ 1) ⊆ β ∧
                ∃ g ∈ V, ZFSet.pair (ZFSet.pair β (ρ 1)) g ∈ π ∧ ZFSet.pair l (ρ 2) ∈ g)
              (nodes Ω) := by
          ext z; rw [ZFSet.mem_sep, hpair_iff z]
          exact ⟨fun h ↦ ⟨by
              obtain ⟨β, hβ, l, hl, rfl, -, -⟩ := h
              exact ZFSet.pair_mem_prod.mpr ⟨hβ, hl⟩, h⟩, fun h ↦ h.2⟩
        exact heq ▸ hs'
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ V
        · exact (hall z hz).trans (hpair_iff z).symm
        · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
            fun h ↦ (hz (TransitiveModel.trans hcm h)).elim⟩
      · intro he z _; rw [he]; exact hpair_iff z
  let b := ZFSet.sep (fun node ↦
    ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u}, node = ZFSet.pair α k ∧
      ∃ c ∈ genericSet (CaptureBranch.order L) K, α ∈ Ω ∧ k ∈ ZFSet.omega.{u} ∧
        c = cone Ω π α k) (nodes Ω)
  have hbm : b ∈ V := sep_mem_of_definable (by zfdef [hcone_d]) hnodes
  refine ⟨b, hbm, fun node ↦ ?_⟩
  simp only [treeBranchNodes, b, Set.mem_ofPred_eq, ZFSet.mem_sep, mem_genericSet hK.subset]
  exact and_congr_right fun _ ↦ exists_congr fun α ↦ and_congr_right fun hα ↦
    exists_congr fun k ↦ and_congr_right fun hk ↦ and_congr_right fun _ ↦
      ⟨fun hc ↦ ⟨cone Ω π α k, hc, hα, hk, rfl⟩, fun ⟨_, hc, _, _, he⟩ ↦ he ▸ hc⟩

end TopologyByExample.Forcing.CaptureWideModels
