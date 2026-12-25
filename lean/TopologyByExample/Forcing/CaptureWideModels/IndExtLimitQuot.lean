/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitBase

/-!
# Deriving `TowerRO.quotient` from the two tuple-code laws

Proves `towerRO_quotient_of_code_laws`: for **any** `S : RemapStageData s c P_tag δ`,
the `TowerRO.quotient` field follows unconditionally from `code_nonpos_false` and
`code_pos_mem_quotient`:

1. `restrictNameL`: restricts a `Q`-name to conditions in `res`, preserving
   `val G` whenever `G ⊆ res`.
2. `pairNameL`, `dropFirstNameL`: constructs a `QP`-name in `W_n` evaluating to
   `dropFirst n k (val G₁ (iterZName S (n + k)))` in every `Q`-generic extension
   projecting to `H`.
3. `pointwiseEvalZFF`: an explicit `ZFFormula` expressing
   `IsPointwiseEvalRk W C k y (zfNat 1)` across every transitive model `W`.
4. `towerRO_quotient_of_code_laws`: uses `Layer011.definable_forces`,
   `Layer015.forces_iff_forall_generic`, `exists_generic_of_mem_quotient`,
   `quotient_generic_of_proj`, and `exists_selector_of_definable` in `W_n`.
5. `towerRO_of_code_laws_and_read_tab`: packages `code_nonpos_false`,
   `code_pos_mem_quotient`, `read_tab`, `read_cond`, and `quotient` into `TowerRO S`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open ZFFormula

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Restricting a name to a subposet -/

/-- Recursively restrict a forcing name `τ` to conditions in `res`. -/
def restrictNameL (res τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun p : { z // z ∈ τ ∧ ∃ σ q, z = ZFSet.pair σ q ∧ q ∈ res } ↦
    let σ := Classical.choose p.property.2
    let q := Classical.choose (Classical.choose_spec p.property.2)
    ZFSet.pair (restrictNameL res σ) q
termination_by τ.rank
decreasing_by
  have hp := Classical.choose_spec (Classical.choose_spec p.property.2)
  exact rank_lt_of_pair_mem_left (hp.1 ▸ p.property.1)

/-- Membership in `restrictNameL`. -/
theorem mem_restrictNameL {res τ z : ZFSet.{u}} :
    z ∈ restrictNameL res τ ↔ ∃ σ q, ZFSet.pair σ q ∈ τ ∧ q ∈ res ∧
      z = ZFSet.pair (restrictNameL res σ) q := by
  conv_lhs => unfold restrictNameL
  rw [ZFSet.mem_range]; constructor
  · rintro ⟨⟨w, hw, hex⟩, rfl⟩
    have hsp := Classical.choose_spec (Classical.choose_spec hex)
    exact ⟨_, _, hsp.1 ▸ hw, hsp.2, rfl⟩
  · rintro ⟨σ, q, hsq, hqr, rfl⟩
    let hex : ∃ σ' q', ZFSet.pair σ q = ZFSet.pair σ' q' ∧ q' ∈ res := ⟨σ, q, rfl, hqr⟩
    have hsp := Classical.choose_spec (Classical.choose_spec hex)
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hsp.1
    exact ⟨⟨ZFSet.pair σ q, hsq, hex⟩, by
      dsimp only
      exact congrArg₂ ZFSet.pair (congrArg (restrictNameL res) h1.symm) h2.symm⟩

/-- `restrictNameL res τ` is always a `res`-name. -/
theorem restrictNameL_isName {res τ : ZFSet.{u}} :
    IsName res (restrictNameL res τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind _ ih =>
    refine isName_iff.mpr fun z hz ↦ ?_
    obtain ⟨σ, q, hsq, hqr, rfl⟩ := mem_restrictNameL.mp hz
    exact ⟨restrictNameL res σ, q, rfl, hqr,
      ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsq) rfl⟩

/-- `restrictNameL res τ` preserves `val G` whenever `G ⊆ res`. -/
theorem val_restrictNameL {res τ : ZFSet.{u}} {G : Set ZFSet.{u}} (hG : G ⊆ res) :
    val G (restrictNameL res τ) = val G τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind _ ih =>
    ext x; simp only [mem_val]; constructor
    · rintro ⟨σ', q, hsq, hqG, rfl⟩
      obtain ⟨σ, q', hsq', _, heq⟩ := mem_restrictNameL.mp hsq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨σ, q, hsq', hqG,
        (ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsq') rfl).symm⟩
    · rintro ⟨σ, q, hsq, hqG, rfl⟩
      exact ⟨restrictNameL res σ, q, mem_restrictNameL.mpr ⟨σ, q, hsq, hG hqG, rfl⟩, hqG,
        ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsq) rfl⟩

private def IsResApproxL (res F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ q ∈ res, ZFSet.pair σ q ∈ x ∧ z = ZFSet.pair (apply F σ) q)

private theorem resApproxL_agree {res F : ZFSet.{u}} (hF : IsResApproxL res F)
    {x : ZFSet.{u}} (hx : x ∈ dom F) : apply F x = restrictNameL res x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind _ ih =>
    ext z; rw [hF.2.2 x hx, mem_restrictNameL]; constructor
    · rintro ⟨σ, hσ, q, hqr, hsq, rfl⟩
      rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hF.2.1 x hx σ hσ) rfl]
      exact ⟨σ, q, hsq, hqr, rfl⟩
    · rintro ⟨σ, q, hsq, hqr, rfl⟩
      have hσ : σ ∈ dom x := mem_dom.mpr ⟨q, hsq⟩
      rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hF.2.1 x hx σ hσ) rfl]
      exact ⟨σ, hσ, q, hqr, hsq, rfl⟩

/-- `restrictNameL res τ ∈ W` whenever `res, τ ∈ W`. -/
theorem restrictNameL_mem {W : Set ZFSet.{u}} [TransitiveModel W]
    {res τ : ZFSet.{u}} (hres : res ∈ W) (hτ : τ ∈ W) :
    restrictNameL res τ ∈ W := by
  have hdom_d : Definable2 W fun a b ↦ a ∈ dom b := by
    have h : Definable2 W fun a b ↦ ∃ y ∈ W, ZFSet.pair a y ∈ b := by zfdef
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
       fun h ↦ by
         obtain ⟨y, hy⟩ := mem_dom.mp h
         have hyW := TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨ρ 0, hy⟩)
         exact ⟨y, hyW, hy⟩⟩
  have hfn_d : Definable1 W IsFunction := by
    have h1 : Definable1 W fun F ↦
        (∀ z ∈ F, ∃ a ∈ W, ∃ b ∈ W, z = ZFSet.pair a b) ∧
        ∀ a ∈ W, ∀ b₁ ∈ W, ∀ b₂ ∈ W, ZFSet.pair a b₁ ∈ F → ZFSet.pair a b₂ ∈ F → b₁ = b₂ := by
      zfdef
    refine h1.of_iff fun ρ hρ ↦ and_congr ?_ ?_
    · refine forall_congr' fun z ↦ imp_congr_right fun hz ↦
        ⟨fun ⟨a, _, b, _, he⟩ ↦ ⟨a, b, he⟩, fun ⟨a, b, he⟩ ↦ ?_⟩
      have hp := he ▸ TransitiveModel.trans (hρ 0) hz
      exact ⟨a, TransitiveModel.trans (TransitiveModel.trans hp (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl),
        b, TransitiveModel.trans (TransitiveModel.trans hp (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_pair.mpr (.inr rfl)), he⟩
    · constructor
      · intro h a b₁ b₂ h1' h2'
        have ha := TransitiveModel.trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨b₁, h1'⟩)
        have hb₁ := TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h1'⟩)
        have hb₂ := TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h2'⟩)
        exact h a ha b₁ hb₁ b₂ hb₂ h1' h2'
      · intro h a _ b₁ _ b₂ _ h1' h2'; exact h a b₁ b₂ h1' h2'
  have hdef : Definable1 W (IsResApproxL res) := by
    have _ := hres
    have h2 : Definable1 W fun F ↦ IsFunction F ∧
        (∀ x ∈ W, x ∈ dom F → ∀ σ ∈ W, σ ∈ dom x → σ ∈ dom F) ∧
        (∀ x ∈ W, x ∈ dom F → ∀ z ∈ W, z ∈ apply F x ↔
          ∃ σ ∈ W, σ ∈ dom x ∧ ∃ q ∈ res, ZFSet.pair σ q ∈ x ∧
            z = ZFSet.pair (apply F σ) q) := by
      zfdef [hfn_d, hdom_d, def_app, app_mem]
    refine h2.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ and_congr ?_ ?_
    · exact ⟨fun h x hx σ hσ ↦
        h x (TransitiveModel.trans (dom_mem (hρ 0)) hx) hx
          σ (TransitiveModel.trans (dom_mem (TransitiveModel.trans (dom_mem (hρ 0)) hx)) hσ) hσ,
       fun h x _ hx σ _ hσ ↦ h x hx σ hσ⟩
    · refine ⟨fun h x hx z ↦ ?_, fun h x _ hx z _ ↦ ?_⟩
      · have hxm := TransitiveModel.trans (dom_mem (hρ 0)) hx
        have haz := apply_mem (hρ 0) hxm
        by_cases hz : z ∈ W
        · rw [h x hxm hx z hz]
          exact ⟨fun ⟨σ, _, hσ, q, hqr, hsq, he⟩ ↦ ⟨σ, hσ, q, hqr, hsq, he⟩,
            fun ⟨σ, hσ, q, hqr, hsq, he⟩ ↦
              ⟨σ, TransitiveModel.trans (dom_mem hxm) hσ, hσ, q, hqr, hsq, he⟩⟩
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans haz hm)).elim,
            fun ⟨σ, hσ, q, hqr, _, he⟩ ↦
              (hz (he ▸ pair_mem (apply_mem (hρ 0) (TransitiveModel.trans (dom_mem hxm) hσ))
                (TransitiveModel.trans hres hqr))).elim⟩
      · rw [h x hx z]
        exact ⟨fun ⟨σ, hσ, q, hqr, hsq, he⟩ ↦
            ⟨σ, TransitiveModel.trans (dom_mem (TransitiveModel.trans (dom_mem (hρ 0)) hx)) hσ,
              hσ, q, hqr, hsq, he⟩,
          fun ⟨σ, _, hσ, q, hqr, hsq, he⟩ ↦ ⟨σ, hσ, q, hqr, hsq, he⟩⟩
  suffices hEx : ∀ x ∈ W, ∃ F ∈ W, IsResApproxL res F ∧ x ∈ dom F by
    obtain ⟨F, hFm, hF, hdom⟩ := hEx τ hτ
    rw [← resApproxL_agree hF hdom]
    exact apply_mem hFm (TransitiveModel.trans (dom_mem hFm) hdom)
  intro x
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind _ ih =>
    intro hxW
    have hD_m : dom x ∈ W := dom_mem hxW
    have hR_def : Definable2 W fun σ F ↦ IsResApproxL res F ∧ σ ∈ dom F :=
      ((hdef.reindex (fun _ ↦ 1)).and hdom_d).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨S, hSm, hSspec⟩ := TransitiveModel.collection_of_definable hR_def hD_m fun σ hσ ↦
      ih σ.rank (by rw [← hr]; exact rank_lt_of_mem_dom hσ) σ rfl (TransitiveModel.trans hD_m hσ)
    let U := ZFSet.sUnion (ZFSet.sep (IsResApproxL res) S)
    have hUm : U ∈ W := sUnion_mem (sep_mem_of_definable hdef hSm)
    have hUfn : IsFunction U := by
      refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h1 h2 ↦ ?_⟩
      · obtain ⟨F, hF, hFz⟩ := ZFSet.mem_sUnion.mp hz
        exact (ZFSet.mem_sep.mp hF).2.1.1 z hFz
      · obtain ⟨F₁, hF₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
        obtain ⟨F₂, hF₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
        have h1a := (ZFSet.mem_sep.mp hF₁).2
        have h2a := (ZFSet.mem_sep.mp hF₂).2
        rw [← apply_eq_of_mem h1a.1 h1', ← apply_eq_of_mem h2a.1 h2',
            resApproxL_agree h1a (mem_dom.mpr ⟨b₁, h1'⟩),
            resApproxL_agree h2a (mem_dom.mpr ⟨b₂, h2'⟩)]
    have hUapp : ∀ {F a : ZFSet.{u}}, F ∈ ZFSet.sep (IsResApproxL res) S → a ∈ dom F →
        apply U a = apply F a := fun {F a} hF ha ↦
      apply_eq_of_mem hUfn
        (ZFSet.mem_sUnion.mpr ⟨F, hF, pair_apply_mem (ZFSet.mem_sep.mp hF).2.1 ha⟩)
    have hUcl : ∀ a ∈ dom U, ∀ σ ∈ dom a, σ ∈ dom U := fun a ha σ hσ ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp ha
      obtain ⟨F, hF, hFy⟩ := ZFSet.mem_sUnion.mp hy
      obtain ⟨w, hw⟩ := mem_dom.mp ((ZFSet.mem_sep.mp hF).2.2.1 a (mem_dom.mpr ⟨y, hFy⟩) σ hσ)
      exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨F, hF, hw⟩⟩
    have hD_sub_U : ∀ σ ∈ dom x, σ ∈ dom U := fun σ hσ ↦ by
      obtain ⟨F, hFS, hFa, hσF⟩ := hSspec σ hσ
      obtain ⟨w, hw⟩ := mem_dom.mp hσF
      exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨F, ZFSet.mem_sep.mpr ⟨hFS, hFa⟩, hw⟩⟩
    let rx := ZFSet.sep (fun z ↦ ∃ σ ∈ dom x, ∃ q ∈ res, ZFSet.pair σ q ∈ x ∧
      z = ZFSet.pair (apply U σ) q) (ZFSet.prod (ran U) res)
    have hrxm : rx ∈ W := by
      have _ := ran_mem hUm
      exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem (ran_mem hUm) hres)
    have hrx_eq : ∀ z, z ∈ rx ↔ ∃ σ ∈ dom x, ∃ q ∈ res, ZFSet.pair σ q ∈ x ∧
        z = ZFSet.pair (apply U σ) q := fun z ↦ by
      simp only [rx, ZFSet.mem_sep]
      exact ⟨And.right, fun ⟨σ, hσ, q, hqr, hsq, hz⟩ ↦
        ⟨hz ▸ ZFSet.pair_mem_prod.mpr
          ⟨mem_ran.mpr ⟨σ, pair_apply_mem hUfn (hD_sub_U σ hσ)⟩, hqr⟩,
         σ, hσ, q, hqr, hsq, hz⟩⟩
    have hrx_val : rx = restrictNameL res x := by
      ext z; rw [hrx_eq, mem_restrictNameL]; constructor
      · rintro ⟨σ, hσ, q, hqr, hsq, rfl⟩
        obtain ⟨F₀, hF₀S, hF₀a, hσF₀⟩ := hSspec σ hσ
        have hF₀m := ZFSet.mem_sep.mpr ⟨hF₀S, hF₀a⟩
        rw [hUapp hF₀m hσF₀, resApproxL_agree hF₀a hσF₀]
        exact ⟨σ, q, hsq, hqr, rfl⟩
      · rintro ⟨σ, q, hsq, hqr, rfl⟩
        have hσ : σ ∈ dom x := mem_dom.mpr ⟨q, hsq⟩
        obtain ⟨F₀, hF₀S, hF₀a, hσF₀⟩ := hSspec σ hσ
        have hF₀m := ZFSet.mem_sep.mpr ⟨hF₀S, hF₀a⟩
        exact ⟨σ, hσ, q, hqr, hsq, by rw [hUapp hF₀m hσF₀, resApproxL_agree hF₀a hσF₀]⟩
    let F' := insert (ZFSet.pair x rx) U
    have hF'm : F' ∈ W := insert_mem (pair_mem hxW hrxm) hUm
    have hF'fn : IsFunction F' := by
      refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ ⟨x, rx, h⟩) (hUfn.1 z),
        fun a b₁ b₂ h1 h2 ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp h1 with e1 | u1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with e2 | u2
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · have hax := (ZFSet.pair_inj.mp e1).1; subst hax
        obtain ⟨F, hF, hFa⟩ := ZFSet.mem_sUnion.mp u2
        have hxa := (ZFSet.mem_sep.mp hF).2
        have h2eq : b₂ = restrictNameL res a :=
          (apply_eq_of_mem hxa.1 hFa).symm.trans (resApproxL_agree hxa (mem_dom.mpr ⟨b₂, hFa⟩))
        exact (ZFSet.pair_inj.mp e1).2.trans (hrx_val.trans h2eq.symm)
      · have hax := (ZFSet.pair_inj.mp e2).1; subst hax
        obtain ⟨F, hF, hFa⟩ := ZFSet.mem_sUnion.mp u1
        have hxa := (ZFSet.mem_sep.mp hF).2
        have h1eq : b₁ = restrictNameL res a :=
          (apply_eq_of_mem hxa.1 hFa).symm.trans (resApproxL_agree hxa (mem_dom.mpr ⟨b₁, hFa⟩))
        exact h1eq.trans (hrx_val.symm.trans (ZFSet.pair_inj.mp e2).2.symm)
      · exact hUfn.2 a b₁ b₂ u1 u2
    have hF'app_U : ∀ {a : ZFSet.{u}}, a ∈ dom U → apply F' a = apply U a := fun {a} ha ↦
      apply_eq_of_mem hF'fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hUfn ha))
    have hF'app_x : apply F' x = rx := apply_eq_of_mem hF'fn (ZFSet.mem_insert _ _)
    refine ⟨F', hF'm, ⟨hF'fn, ?_, ?_⟩, mem_dom.mpr ⟨rx, ZFSet.mem_insert _ _⟩⟩
    · intro a ha σ hσ
      obtain ⟨y, hy⟩ := mem_dom.mp ha
      rcases ZFSet.mem_insert_iff.mp hy with he | hu
      · have hax := (ZFSet.pair_inj.mp he).1; subst hax
        obtain ⟨w, hw⟩ := mem_dom.mp (hD_sub_U σ hσ)
        exact mem_dom.mpr ⟨w, ZFSet.mem_insert_of_mem _ hw⟩
      · obtain ⟨w, hw⟩ := mem_dom.mp (hUcl a (mem_dom.mpr ⟨y, hu⟩) σ hσ)
        exact mem_dom.mpr ⟨w, ZFSet.mem_insert_of_mem _ hw⟩
    · intro a ha z
      obtain ⟨y, hy⟩ := mem_dom.mp ha
      rcases ZFSet.mem_insert_iff.mp hy with he | hu
      · have hax := (ZFSet.pair_inj.mp he).1; subst hax
        rw [hF'app_x, hrx_eq]
        exact exists_congr fun σ ↦ and_congr_right fun hσ ↦
          exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            by rw [hF'app_U (hD_sub_U σ hσ)]
      · have haU := mem_dom.mpr ⟨y, hu⟩
        obtain ⟨F, hF, hFa⟩ := ZFSet.mem_sUnion.mp hu
        have hxa := (ZFSet.mem_sep.mp hF).2
        have haF := mem_dom.mpr ⟨y, hFa⟩
        rw [hF'app_U haU, hUapp hF haF, hxa.2.2 a haF]
        exact exists_congr fun σ ↦ and_congr_right fun hσ ↦
          exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
            have hσF := hxa.2.1 a haF σ hσ
            have hσU : σ ∈ dom U := by
              obtain ⟨w, hw⟩ := mem_dom.mp hσF
              exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨F, hF, hw⟩⟩
            rw [hF'app_U hσU, hUapp hF hσF]

/-! ### 2. Clean `ZFFormula` combinators and `pointwiseEvalZFF` -/

/-- Disjunction of two `ZFFormula`s. -/
def zfOr (φ ψ : ZFFormula) : ZFFormula := .not (.and (.not φ) (.not ψ))

/-- Semantics of `zfOr`. -/
theorem realize_zfOr {W : Set ZFSet.{u}} {φ ψ : ZFFormula} {ρ : ℕ → ZFSet.{u}} :
    Realize W (zfOr φ ψ) ρ ↔ Realize W φ ρ ∨ Realize W ψ ρ := by
  simp only [zfOr, realize_not, realize_and]; tauto

/-- Implication of two `ZFFormula`s. -/
def zfImp (φ ψ : ZFFormula) : ZFFormula := zfOr (.not φ) ψ

/-- Semantics of `zfImp`. -/
theorem realize_zfImp {W : Set ZFSet.{u}} {φ ψ : ZFFormula} {ρ : ℕ → ZFSet.{u}} :
    Realize W (zfImp φ ψ) ρ ↔ (Realize W φ ρ → Realize W ψ ρ) := by
  rw [zfImp, realize_zfOr, realize_not]; tauto

/-- Equivalence of two `ZFFormula`s. -/
def zfIff (φ ψ : ZFFormula) : ZFFormula := .and (zfImp φ ψ) (zfImp ψ φ)

/-- Semantics of `zfIff`. -/
theorem realize_zfIff {W : Set ZFSet.{u}} {φ ψ : ZFFormula} {ρ : ℕ → ZFSet.{u}} :
    Realize W (zfIff φ ψ) ρ ↔ (Realize W φ ρ ↔ Realize W ψ ρ) := by
  rw [zfIff, realize_and, realize_zfImp, realize_zfImp]; tauto

/-- Universal quantifier over `W`. -/
def zfAll (φ : ZFFormula) : ZFFormula := .not (.ex (.not φ))

/-- Semantics of `zfAll`. -/
theorem realize_zfAll {W : Set ZFSet.{u}} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} :
    Realize W (zfAll φ) ρ ↔ ∀ z ∈ W, Realize W φ (envCons z ρ) := by
  simp only [zfAll, realize_not, realize_ex]; push Not; exact Iff.rfl

/-- Bounded existential quantifier `∃ x ∈ ρ k, φ`. -/
def zfBEx (k : ℕ) (φ : ZFFormula) : ZFFormula := .ex (.and (.mem 0 (k + 1)) φ)

/-- Semantics of `zfBEx`. -/
theorem realize_zfBEx {W : Set ZFSet.{u}} [TransitiveModel W] {k : ℕ}
    {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hk : ρ k ∈ W) :
    Realize W (zfBEx k φ) ρ ↔ ∃ x ∈ ρ k, Realize W φ (envCons x ρ) := by
  simp only [zfBEx, realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ]
  exact ⟨fun ⟨x, _, hx, hp⟩ ↦ ⟨x, hx, hp⟩,
    fun ⟨x, hx, hp⟩ ↦ ⟨x, TransitiveModel.trans hk hx, hx, hp⟩⟩

/-- Bounded universal quantifier `∀ x ∈ ρ k, φ`. -/
def zfBAll (k : ℕ) (φ : ZFFormula) : ZFFormula := zfAll (zfImp (.mem 0 (k + 1)) φ)

/-- Semantics of `zfBAll`. -/
theorem realize_zfBAll {W : Set ZFSet.{u}} [TransitiveModel W] {k : ℕ}
    {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hk : ρ k ∈ W) :
    Realize W (zfBAll k φ) ρ ↔ ∀ x ∈ ρ k, Realize W φ (envCons x ρ) := by
  rw [zfBAll, realize_zfAll]
  exact ⟨fun h x hx ↦ (realize_zfImp.mp (h x (TransitiveModel.trans hk hx))) hx,
    fun h x _ ↦ realize_zfImp.mpr fun hx ↦ h x hx⟩

/-- `ρ p = ZFSet.pair (ρ x) (ρ y)`. -/
def zfPairEq (p x y : ℕ) : ZFFormula :=
  .ex (.ex (.and
    (zfAll (zfIff (.mem 0 2) (.eq 0 (x + 3))))
    (.and
      (zfAll (zfIff (.mem 0 1) (zfOr (.eq 0 (x + 3)) (.eq 0 (y + 3)))))
      (zfAll (zfIff (.mem 0 (p + 3)) (zfOr (.eq 0 2) (.eq 0 1)))))))

/-- Semantics of `zfPairEq`. -/
theorem realize_zfPairEq {W : Set ZFSet.{u}} [TransitiveModel W] {p x y : ℕ}
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ W) :
    Realize W (zfPairEq p x y) ρ ↔ ρ p = ZFSet.pair (ρ x) (ρ y) := by
  simp only [zfPairEq, realize_ex, realize_and, realize_zfAll, realize_zfIff,
    realize_zfOr, realize_mem, realize_eq, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨s, hs, t, ht, h1, h2, h3⟩
    have hse : s = {ρ x} := ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ W
      · exact (h1 z hz).trans ZFSet.mem_singleton.symm
      · exact ⟨fun h ↦ (hz (TransitiveModel.trans hs h)).elim,
          fun h ↦ (hz ((ZFSet.mem_singleton.mp h) ▸ hρ x)).elim⟩
    have hte : t = {ρ x, ρ y} := ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ W
      · exact (h2 z hz).trans ZFSet.mem_pair.symm
      · exact ⟨fun h ↦ (hz (TransitiveModel.trans ht h)).elim,
          fun h ↦ (hz ((ZFSet.mem_pair.mp h).elim (· ▸ hρ x) (· ▸ hρ y))).elim⟩
    subst hse hte
    refine ZFSet.ext fun z ↦ ?_
    by_cases hz : z ∈ W
    · exact (h3 z hz).trans ZFSet.mem_pair.symm
    · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ p) h)).elim,
        fun h ↦ (hz ((ZFSet.mem_pair.mp h).elim
          (· ▸ singleton_mem (hρ x)) (· ▸ upair_mem (hρ x) (hρ y)))).elim⟩
  · intro he
    refine ⟨{ρ x}, singleton_mem (hρ x), {ρ x, ρ y}, upair_mem (hρ x) (hρ y),
      fun z _ ↦ ZFSet.mem_singleton, fun z _ ↦ ZFSet.mem_pair, fun z _ ↦ ?_⟩
    rw [he]; exact ZFSet.mem_pair

/-- `ZFSet.pair (ρ x) (ρ y) ∈ ρ A`. -/
def zfPairMem (x y A : ℕ) : ZFFormula :=
  zfBEx A (zfPairEq 0 (x + 1) (y + 1))

/-- Semantics of `zfPairMem`. -/
theorem realize_zfPairMem {W : Set ZFSet.{u}} [TransitiveModel W] {x y A : ℕ}
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ W) :
    Realize W (zfPairMem x y A) ρ ↔ ZFSet.pair (ρ x) (ρ y) ∈ ρ A := by
  rw [zfPairMem, realize_zfBEx (hρ A)]
  constructor
  · rintro ⟨p, hp, hpe⟩
    exact (realize_zfPairEq (fun
      | 0 => TransitiveModel.trans (hρ A) hp | i + 1 => hρ i)).mp hpe ▸ hp
  · intro hm
    exact ⟨ZFSet.pair (ρ x) (ρ y), hm,
      (realize_zfPairEq (fun | 0 => pair_mem (hρ x) (hρ y) | i + 1 => hρ i)).mpr rfl⟩

/-- `ρ x` is an ordinal. -/
def zfIsOrd (x : ℕ) : ZFFormula :=
  .and
    (zfBAll x (zfBAll 0 (.mem 0 (x + 2))))
    (zfBAll x (zfBAll 0 (zfBAll 0 (.mem 0 2))))

/-- Semantics of `zfIsOrd`. -/
theorem realize_zfIsOrd {W : Set ZFSet.{u}} [TransitiveModel W] {x : ℕ}
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ W) :
    Realize W (zfIsOrd x) ρ ↔ (ρ x).IsOrdinal := by
  rw [zfIsOrd, realize_and, realize_zfBAll (hρ x), realize_zfBAll (hρ x)]
  constructor
  · rintro ⟨htr, hmt⟩
    refine ⟨fun a ha b hb ↦ ?_, fun {y z w} hyz hzw hwx ↦ ?_⟩
    · have h1 := htr a ha
      rw [realize_zfBAll (TransitiveModel.trans (hρ x) ha)] at h1
      exact h1 b hb
    · have hwW := TransitiveModel.trans (hρ x) hwx
      have hzW := TransitiveModel.trans hwW hzw
      have h1 := hmt w hwx
      rw [realize_zfBAll hwW] at h1
      have h2 := h1 z hzw
      rw [realize_zfBAll hzW] at h2
      exact h2 y hyz
  · intro ho
    refine ⟨fun a ha ↦ ?_, fun w hwx ↦ ?_⟩
    · rw [realize_zfBAll (TransitiveModel.trans (hρ x) ha)]
      exact fun b hb ↦ ho.isTransitive a ha hb
    · rw [realize_zfBAll (TransitiveModel.trans (hρ x) hwx)]
      intro z hzw
      rw [realize_zfBAll (TransitiveModel.trans (TransitiveModel.trans (hρ x) hwx) hzw)]
      exact fun y hyz ↦ ho.mem_trans' hyz hzw hwx

/-- `ZFSet.IsFunc (ρ A) (ρ B) (ρ f)`. -/
def zfIsFunc (A B f : ℕ) : ZFFormula :=
  .and
    (zfBAll f (.ex (.ex (.and (.mem 1 (A + 3)) (.and (.mem 0 (B + 3))
      (zfPairEq 2 1 0))))))
    (zfBAll A (.ex (.and (.mem 0 (B + 2)) (.and (zfPairMem 1 0 (f + 2))
      (zfBAll (B + 2) (zfImp (zfPairMem 2 0 (f + 3)) (.eq 0 1)))))))

/-- Semantics of `zfIsFunc`. -/
theorem realize_zfIsFunc {W : Set ZFSet.{u}} [TransitiveModel W] {A B f : ℕ}
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ W) :
    Realize W (zfIsFunc A B f) ρ ↔ ZFSet.IsFunc (ρ A) (ρ B) (ρ f) := by
  rw [zfIsFunc, realize_and, realize_zfBAll (hρ f), realize_zfBAll (hρ A)]
  have hsub_iff :
      (∀ z ∈ ρ f, Realize W (.ex (.ex (.and (.mem 1 (A + 3)) (.and (.mem 0 (B + 3))
        (zfPairEq 2 1 0))))) (envCons z ρ)) ↔ ρ f ⊆ ZFSet.prod (ρ A) (ρ B) := by
    constructor
    · intro h z hz
      obtain ⟨a, haW, b, hbW, ha, hb, hpe⟩ := h z hz
      have hρ' : ∀ i, envCons b (envCons a (envCons z ρ)) i ∈ W := fun
        | 0 => hbW | 1 => haW | 2 => TransitiveModel.trans (hρ f) hz | i + 3 => hρ i
      exact ZFSet.mem_prod.mpr ⟨a, ha, b, hb, (realize_zfPairEq hρ').mp hpe⟩
    · intro h z hz
      obtain ⟨a, ha, b, hb, heq⟩ := ZFSet.mem_prod.mp (h hz)
      have haW := TransitiveModel.trans (hρ A) ha
      have hbW := TransitiveModel.trans (hρ B) hb
      have hρ' : ∀ i, envCons b (envCons a (envCons z ρ)) i ∈ W := fun
        | 0 => hbW | 1 => haW | 2 => TransitiveModel.trans (hρ f) hz | i + 3 => hρ i
      exact ⟨a, haW, b, hbW, ha, hb, (realize_zfPairEq hρ').mpr heq⟩
  constructor
  · rintro ⟨h1, h2⟩
    have hsub := hsub_iff.mp h1
    refine ⟨hsub, fun a ha ↦ ?_⟩
    have haW := TransitiveModel.trans (hρ A) ha
    obtain ⟨b, hbW, hb, hpm, hu⟩ := h2 a ha
    have hρ1 : ∀ i, envCons b (envCons a ρ) i ∈ W := fun | 0 => hbW | 1 => haW | i + 2 => hρ i
    refine ⟨b, (realize_zfPairMem hρ1).mp hpm, fun y hy ↦ ?_⟩
    have hyB : y ∈ ρ B := (ZFSet.pair_mem_prod.mp (hsub hy)).2
    have hρ2 : ∀ i, envCons y (envCons b (envCons a ρ)) i ∈ W := fun
      | 0 => TransitiveModel.trans (hρ B) hyB | 1 => hbW | 2 => haW | i + 3 => hρ i
    have hu' : ∀ y' ∈ ρ B, Realize W (zfImp (zfPairMem 2 0 (f + 3)) (.eq 0 1))
        (envCons y' (envCons b (envCons a ρ))) :=
      (realize_zfBAll (show envCons b (envCons a ρ) (B + 2) ∈ W from hρ B)).mp hu
    exact (realize_zfImp.mp (hu' y hyB)) ((realize_zfPairMem hρ2).mpr hy)
  · rintro ⟨hsub, htot⟩
    refine ⟨hsub_iff.mpr hsub, fun a ha ↦ ?_⟩
    have haW := TransitiveModel.trans (hρ A) ha
    obtain ⟨b, hpm, hu⟩ := htot a ha
    have hbB : b ∈ ρ B := (ZFSet.pair_mem_prod.mp (hsub hpm)).2
    have hbW := TransitiveModel.trans (hρ B) hbB
    have hρ1 : ∀ i, envCons b (envCons a ρ) i ∈ W := fun | 0 => hbW | 1 => haW | i + 2 => hρ i
    refine ⟨b, hbW, hbB, (realize_zfPairMem hρ1).mpr hpm, ?_⟩
    rw [realize_zfBAll (show envCons b (envCons a ρ) (B + 2) ∈ W from hρ B)]
    intro y hyB
    refine realize_zfImp.mpr fun hpy ↦ ?_
    have hρ2 : ∀ i, envCons y (envCons b (envCons a ρ)) i ∈ W := fun
      | 0 => TransitiveModel.trans (hρ B) hyB | 1 => hbW | 2 => haW | i + 3 => hρ i
    exact hu y ((realize_zfPairMem hρ2).mp hpy)

/-- Exact `ZFFormula` for `ρ t' = snocSeq (ρ t) (ρ m)`:
`∃ d, (∀ x, x ∈ d ↔ ∃ y, (x, y) ∈ t) ∧ ∀ w, w ∈ t' ↔ w ∈ t ∨ w = (d, m)`. -/
def zfSnoc (t' t m : ℕ) : ZFFormula :=
  .ex (.and
    (zfAll (zfIff (.mem 0 1) (.ex (zfPairMem 1 0 (t + 3)))))
    (zfAll (zfIff (.mem 0 (t' + 2)) (zfOr (.mem 0 (t + 2)) (zfPairEq 0 1 (m + 2))))))

/-- Semantics of `zfSnoc`. -/
theorem realize_zfSnoc {W : Set ZFSet.{u}} [TransitiveModel W] {t' t m : ℕ}
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ W) :
    Realize W (zfSnoc t' t m) ρ ↔ ρ t' = snocSeq (ρ t) (ρ m) := by
  rw [zfSnoc, realize_ex]
  constructor
  · rintro ⟨d, hdW, h1, h2⟩
    have hde : d = dom (ρ t) := ZFSet.ext fun x ↦ by
      by_cases hxW : x ∈ W
      · rw [mem_dom]
        have hx := realize_zfIff.mp (realize_zfAll.mp h1 x hxW)
        simp only [realize_mem, realize_ex, envCons_zero, envCons_succ] at hx
        rw [hx]
        exact ⟨fun ⟨y, hyW, hpy⟩ ↦ ⟨y, (realize_zfPairMem (fun
            | 0 => hyW | 1 => hxW | 2 => hdW | i + 3 => hρ i)).mp hpy⟩,
          fun ⟨y, hpy⟩ ↦
            let hyW := TransitiveModel.trans (ran_mem (hρ t)) (mem_ran.mpr ⟨x, hpy⟩)
            ⟨y, hyW, (realize_zfPairMem (fun
              | 0 => hyW | 1 => hxW | 2 => hdW | i + 3 => hρ i)).mpr hpy⟩⟩
      · exact ⟨fun h ↦ (hxW (TransitiveModel.trans hdW h)).elim,
          fun h ↦ (hxW (TransitiveModel.trans (dom_mem (hρ t)) h)).elim⟩
    subst hde
    refine ZFSet.ext fun w ↦ ?_
    by_cases hwW : w ∈ W
    · have hw := realize_zfIff.mp (realize_zfAll.mp h2 w hwW)
      have hρ' : ∀ i, envCons w (envCons (dom (ρ t)) ρ) i ∈ W := fun
        | 0 => hwW | 1 => dom_mem (hρ t) | i + 2 => hρ i
      rw [realize_zfOr, realize_zfPairEq hρ'] at hw
      simp only [realize_mem, envCons_zero, envCons_succ] at hw
      rw [hw]
      simp [snocSeq, ZFSet.mem_insert_iff, or_comm]
    · exact ⟨fun h ↦ (hwW (TransitiveModel.trans (hρ t') h)).elim,
        fun h ↦ by
          rcases ZFSet.mem_insert_iff.mp h with rfl | h'
          · exact (hwW (pair_mem (dom_mem (hρ t)) (hρ m))).elim
          · exact (hwW (TransitiveModel.trans (hρ t) h')).elim⟩
  · intro he
    have hdW := dom_mem (hρ t)
    refine ⟨dom (ρ t), hdW, realize_zfAll.mpr fun x hxW ↦ realize_zfIff.mpr ?_,
      realize_zfAll.mpr fun w hwW ↦ realize_zfIff.mpr ?_⟩
    · simp only [realize_mem, realize_ex, envCons_zero, envCons_succ, mem_dom]
      exact ⟨fun ⟨y, hpy⟩ ↦
          let hyW := TransitiveModel.trans (ran_mem (hρ t)) (mem_ran.mpr ⟨x, hpy⟩)
          ⟨y, hyW, (realize_zfPairMem (fun
            | 0 => hyW | 1 => hxW | 2 => hdW | i + 3 => hρ i)).mpr hpy⟩,
        fun ⟨y, hyW, hpy⟩ ↦ ⟨y, (realize_zfPairMem (fun
          | 0 => hyW | 1 => hxW | 2 => hdW | i + 3 => hρ i)).mp hpy⟩⟩
    · have hρ' : ∀ i, envCons w (envCons (dom (ρ t)) ρ) i ∈ W := fun
        | 0 => hwW | 1 => hdW | i + 2 => hρ i
      rw [realize_zfOr, realize_zfPairEq hρ']
      simp only [realize_mem, envCons_zero, envCons_succ, he, snocSeq, ZFSet.mem_insert_iff,
        or_comm]

/-- `ZFSet.pair (ρ t) (ZFSet.pair (ρ z2) (ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ v)))) ∈ ρ C`. -/
def zfLeafInC (t z2 i j v C : ℕ) : ZFFormula :=
  .ex (.ex (.ex (.and (zfPairEq 0 (j + 3) (v + 3))
    (.and (zfPairEq 1 (i + 3) 0)
      (.and (zfPairEq 2 (z2 + 3) 1) (zfPairMem (t + 3) 2 (C + 3)))))))

/-- Semantics of `zfLeafInC`. -/
theorem realize_zfLeafInC {W : Set ZFSet.{u}} [TransitiveModel W]
    {t z2 i j v C : ℕ} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ s, ρ s ∈ W) :
    Realize W (zfLeafInC t z2 i j v C) ρ ↔
      ZFSet.pair (ρ t) (ZFSet.pair (ρ z2) (ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ v)))) ∈ ρ C := by
  simp only [zfLeafInC, realize_ex, realize_and]
  constructor
  · rintro ⟨a, haW, b, hbW, c, hcW, h1, h2, h3, h4⟩
    have hρ' : ∀ s, envCons c (envCons b (envCons a ρ)) s ∈ W := fun
      | 0 => hcW | 1 => hbW | 2 => haW | s + 3 => hρ s
    rw [realize_zfPairEq hρ'] at h1 h2 h3
    rw [realize_zfPairMem hρ'] at h4
    simp only [envCons_zero, envCons_succ] at h1 h2 h3 h4
    rwa [← h1, ← h2, ← h3]
  · intro hm
    let c := ZFSet.pair (ρ j) (ρ v)
    let b := ZFSet.pair (ρ i) c
    let a := ZFSet.pair (ρ z2) b
    have hcW := pair_mem (hρ j) (hρ v)
    have hbW := pair_mem (hρ i) hcW
    have haW := pair_mem (hρ z2) hbW
    have hρ' : ∀ s, envCons c (envCons b (envCons a ρ)) s ∈ W := fun
      | 0 => hcW | 1 => hbW | 2 => haW | s + 3 => hρ s
    exact ⟨a, haW, b, hbW, c, hcW,
      (realize_zfPairEq hρ').mpr rfl, (realize_zfPairEq hρ').mpr rfl,
      (realize_zfPairEq hρ').mpr rfl, (realize_zfPairMem hρ').mpr hm⟩

/-- `∃ yi, (i, yi) ∈ y ∧ (j, v) ∈ yi` (equivalent to `apply (apply y i) j = v` for tuples of
Cantor reals). -/
def zfTupleBit (y i j v : ℕ) : ZFFormula :=
  .ex (.and (zfPairMem (i + 1) 0 (y + 1)) (zfPairMem (j + 1) (v + 1) 0))

/-- Semantics of `zfTupleBit`. -/
theorem realize_zfTupleBit {W : Set ZFSet.{u}} [TransitiveModel W]
    {y i j v : ℕ} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ s, ρ s ∈ W) :
    Realize W (zfTupleBit y i j v) ρ ↔
      ∃ yi, ZFSet.pair (ρ i) yi ∈ ρ y ∧ ZFSet.pair (ρ j) (ρ v) ∈ yi := by
  rw [zfTupleBit, realize_ex]; constructor
  · rintro ⟨yi, hyiW, h1, h2⟩
    have hρ' : ∀ s, envCons yi ρ s ∈ W := fun | 0 => hyiW | s + 1 => hρ s
    exact ⟨yi, (realize_zfPairMem hρ').mp h1, (realize_zfPairMem hρ').mp h2⟩
  · rintro ⟨yi, h1, h2⟩
    have hyiW := TransitiveModel.trans (ran_mem (hρ y)) (mem_ran.mpr ⟨ρ i, h1⟩)
    have hρ' : ∀ s, envCons yi ρ s ∈ W := fun | 0 => hyiW | s + 1 => hρ s
    exact ⟨yi, hyiW, (realize_zfPairMem hρ').mpr h1, (realize_zfPairMem hρ').mpr h2⟩

/-- Explicit `ZFFormula` expressing `IsPointwiseEvalRk W C k y z1` for tuples of Cantor reals.
Free variables: `0=C, 1=k, 2=y, 3=z0, 4=z1, 5=z2, 6=omega`. -/
def pointwiseEvalZFF : ZFFormula :=
  -- Quantify `D(3), α(2), f(1), rk(0)` → base vars shifted by +4:
  -- `4=C, 5=k, 6=y, 7=z0, 8=z1, 9=z2, 10=omega`.
  .ex (.ex (.ex (.ex
    (.and (zfIsOrd 2)
    (.and (zfIsFunc 3 9 1)
    (.and (zfIsFunc 3 2 0)
    (.and (.mem 7 3)
    (.and (zfPairMem 7 8 1)
    (zfBAll 3
      -- Inside `∀ t ∈ D`: `0=t, 1=rk, 2=f, 3=α, 4=D, 5=C, 6=k, 7=y, 8=z0, 9=z1, 10=z2, 11=omega`.
      (zfOr
        -- Case 1: leaf
        (zfBEx 6 (zfBEx 12 (zfBEx 13
          -- `0=v, 1=j, 2=i, 3=t, 4=rk, 5=f, 6=α, 7=D, 8=C, 9=k, 10=y, 11=z0, 12=z1, 13=z2, 14=ω`
          (.and (zfLeafInC 3 13 2 1 0 8)
            (zfOr
              (.and (zfTupleBit 10 2 1 0) (zfPairMem 3 12 5))
              (.and (.not (zfTupleBit 10 2 1 0)) (zfPairMem 3 11 5)))))))
      (zfOr
        -- Case 2: negation
        (.and (zfPairMem 0 8 5)
          (zfBEx 4
            -- `0=t', 1=t, 2=rk, 3=f, 4=α, 5=D, 6=C, 7=k, 8=y, 9=z0, 10=z1, 11=z2, 12=ω`
            (.and (zfSnoc 0 1 9)
              (.and (zfBEx 4 (zfBEx 0 (.and (zfPairMem 3 1 4) (zfPairMem 2 0 4))))
                (zfOr
                  (.and (zfPairMem 1 10 3) (zfPairMem 0 9 3))
                  (.and (zfPairMem 1 9 3) (zfPairMem 0 10 3)))))))
        -- Case 3: countable union
        (.and (zfPairMem 0 9 5)
          (.and
            (zfBAll 11 (zfBEx 5
              -- `0=t', 1=m, 2=t, 3=rk, 4=f, 5=α, 6=D, 7=C, 8=k, 9=y, 10=z0, 11=z1, 12=z2, 13=ω`
              (.and (zfSnoc 0 2 1)
                (zfBEx 5 (zfBEx 0 (.and (zfPairMem 4 1 5) (zfPairMem 2 0 5)))))))
            (zfOr
              (.and (zfPairMem 0 9 2)
                (zfBEx 11 (zfBEx 5 (.and (zfSnoc 0 2 1) (zfPairMem 0 11 4)))))
              (.and (zfPairMem 0 8 2)
                (zfBAll 11 (zfBEx 5 (.and (zfSnoc 0 2 1) (zfPairMem 0 10 4)))))))))))))))))))

set_option linter.longDeclaration false in
/-- Exact soundness & completeness of `pointwiseEvalZFF` against `IsPointwiseEvalRk`
on every tuple `y ∈ tuples W (cantorRealsIn W) (zfNat k)`. -/
theorem realize_pointwiseEvalZFF {W : Set ZFSet.{u}} [TransitiveModel W] {k : ℕ}
    {C y : ZFSet.{u}} (hCm : C ∈ W)
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat k)) :
    Realize W pointwiseEvalZFF
      (envCons C (envCons (zfNat k) (envCons y
        (envCons (zfNat 0) (envCons (zfNat 1) (envCons (zfNat 2)
          (envCons ZFSet.omega.{u} (fun _ ↦ ∅)))))))) ↔
      IsPointwiseEvalRk W C (zfNat k) y (zfNat 1) := by
  have hkm : zfNat.{u} k ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have h0m : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hym : y ∈ W := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _ hkm) hy
  have hyf : ZFSet.IsFunc (zfNat k) (cantorRealsIn W) y :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mp hy
  have hbit_iff : ∀ {i j v : ZFSet.{u}}, i ∈ zfNat k → j ∈ ZFSet.omega.{u} →
      ((∃ yi, ZFSet.pair i yi ∈ y ∧ ZFSet.pair j v ∈ yi) ↔ apply (apply y i) j = v) := by
    intro i j v hi hj
    have hyi_c : apply y i ∈ cantorRealsIn W := apply_mem_codomain hyf hi
    have hyi_f : ZFSet.IsFunc ZFSet.omega.{u} (zfNat 2) (apply y i) :=
      (mem_cantorRealsIn.mp hyi_c).2
    constructor
    · rintro ⟨yi, hiy, hjv⟩
      have hye : yi = apply y i := (apply_eq_of_mem (isFunction_of_isFunc hyf) hiy).symm
      subst hye
      exact apply_eq_of_mem (isFunction_of_isFunc hyi_f) hjv
    · rintro rfl
      exact ⟨apply y i, pair_apply_mem (isFunction_of_isFunc hyf)
          ((dom_eq_of_isFunc hyf).symm ▸ hi),
        pair_apply_mem (isFunction_of_isFunc hyi_f) ((dom_eq_of_isFunc hyi_f).symm ▸ hj)⟩
  let ρ0 : ℕ → ZFSet.{u} :=
    envCons C (envCons (zfNat k) (envCons y
      (envCons (zfNat 0) (envCons (zfNat 1) (envCons (zfNat 2)
        (envCons ZFSet.omega.{u} (fun _ ↦ ∅)))))))
  have hρ0 : ∀ s, ρ0 s ∈ W := fun
    | 0 => hCm | 1 => hkm | 2 => hym | 3 => h0m | 4 => h1m | 5 => h2m
    | 6 => omega_mem | _ + 7 => empty_mem _
  unfold pointwiseEvalZFF IsPointwiseEvalRk
  simp only [realize_ex, realize_and, realize_mem]
  refine exists_congr fun D ↦ and_congr_right fun hDm ↦
    exists_congr fun α ↦ and_congr_right fun hαm ↦
    exists_congr fun f ↦ and_congr_right fun hfm ↦
    exists_congr fun rk ↦ and_congr_right fun hrkm ↦ ?_
  let ρ4 : ℕ → ZFSet.{u} := envCons rk (envCons f (envCons α (envCons D ρ0)))
  have hρ4 : ∀ s, ρ4 s ∈ W := fun
    | 0 => hrkm | 1 => hfm | 2 => hαm | 3 => hDm | s + 4 => hρ0 s
  rw [realize_zfIsOrd hρ4, realize_zfIsFunc hρ4, realize_zfIsFunc hρ4,
    realize_zfPairMem hρ4, realize_zfBAll hDm]
  have hz0 : (∅ : ZFSet.{u}) = zfNat.{u} 0 := rfl
  simp only [ρ4, ρ0, envCons_zero, envCons_succ, ← hz0]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall_congr' fun t ↦ imp_congr_right fun htD ↦ ?_
  have htW := TransitiveModel.trans hDm htD
  let ρt : ℕ → ZFSet.{u} := envCons t ρ4
  have hρt : ∀ s, ρt s ∈ W := fun | 0 => htW | s + 1 => hρ4 s
  have ht_eq : envCons t (envCons rk (envCons f (envCons α (envCons D
      (envCons C (envCons (zfNat k) (envCons y
        (envCons ∅ (envCons (zfNat 1) (envCons (zfNat 2)
          (envCons ZFSet.omega.{u} fun _ ↦ ∅))))))))))) = ρt :=
    by funext s; match s with
      | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | _ + 12 => rfl
  rw [ht_eq, realize_zfOr, realize_zfOr]
  refine or_congr ?_ (or_congr ?_ ?_)
  · -- Case 1: leaf
    rw [realize_zfBEx (show ρt 6 ∈ W from hkm)]
    refine exists_congr fun i ↦ and_congr_right fun hi ↦ ?_
    have hiW := TransitiveModel.trans hkm hi
    rw [realize_zfBEx (show envCons i ρt 12 ∈ W from omega_mem)]
    refine exists_congr fun j ↦ and_congr_right fun hj ↦ ?_
    have hjW := TransitiveModel.trans (M := W) omega_mem hj
    rw [realize_zfBEx (show envCons j (envCons i ρt) 13 ∈ W from omega_mem)]
    refine exists_congr fun v ↦ and_congr_right fun hv ↦ ?_
    have hvW := TransitiveModel.trans (M := W) omega_mem hv
    let ρv : ℕ → ZFSet.{u} := envCons v (envCons j (envCons i ρt))
    have hρv : ∀ s, ρv s ∈ W := fun | 0 => hvW | 1 => hjW | 2 => hiW | s + 3 => hρt s
    rw [realize_and, realize_zfLeafInC hρv, realize_zfOr, realize_and, realize_and,
      realize_zfTupleBit hρv, realize_not, realize_zfTupleBit hρv,
      realize_zfPairMem hρv, realize_zfPairMem hρv]
    simp only [ρv, ρt, ρ4, ρ0, envCons_zero, envCons_succ, ← hz0]
    exact and_congr_right fun _ ↦ by rw [hbit_iff hi hj]
  · -- Case 2: negation
    rw [realize_and, realize_zfPairMem hρt, realize_zfBEx (show ρt 4 ∈ W from hDm)]
    refine and_congr_right fun _ ↦ exists_congr fun t' ↦ and_congr_right fun ht'D ↦ ?_
    have ht'W := TransitiveModel.trans hDm ht'D
    let ρt' : ℕ → ZFSet.{u} := envCons t' ρt
    have hρt' : ∀ s, ρt' s ∈ W := fun | 0 => ht'W | s + 1 => hρt s
    rw [realize_and, realize_zfSnoc hρt', realize_and,
      realize_zfBEx (show ρt' 4 ∈ W from hαm), realize_zfOr,
      realize_and, realize_and, realize_zfPairMem hρt', realize_zfPairMem hρt',
      realize_zfPairMem hρt', realize_zfPairMem hρt']
    refine and_congr_right fun _ ↦ and_congr ?_ Iff.rfl
    refine exists_congr fun γ ↦ and_congr_right fun hγα ↦ ?_
    have hγW := TransitiveModel.trans hαm hγα
    rw [realize_zfBEx (show envCons γ ρt' 0 ∈ W from hγW)]
    refine exists_congr fun γ' ↦ and_congr_right fun hγ'γ ↦ ?_
    have hρg : ∀ s, envCons γ' (envCons γ ρt') s ∈ W := fun
      | 0 => TransitiveModel.trans hγW hγ'γ | 1 => hγW | s + 2 => hρt' s
    rw [realize_and, realize_zfPairMem hρg, realize_zfPairMem hρg]
    simp only [envCons_zero, envCons_succ, ρt', ρt, ρ4, ρ0]
  · -- Case 3: countable union
    rw [realize_and, realize_zfPairMem hρt, realize_and,
      realize_zfBAll (show ρt 11 ∈ W from omega_mem), realize_zfOr]
    have hdom_iff :
        (∀ m ∈ ZFSet.omega.{u}, Realize W (zfBEx 5 (.and (zfSnoc 0 2 1)
          (zfBEx 5 (zfBEx 0 (.and (zfPairMem 4 1 5) (zfPairMem 2 0 5)))))) (envCons m ρt)) ↔
        (∀ m ∈ ZFSet.omega.{u}, ∃ t' ∈ D, t' = snocSeq t m ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair t' γ' ∈ rk) := by
      refine forall_congr' fun m ↦ imp_congr_right fun hm ↦ ?_
      have hmW := TransitiveModel.trans (M := W) omega_mem hm
      let ρm : ℕ → ZFSet.{u} := envCons m ρt
      have hρm : ∀ s, ρm s ∈ W := fun | 0 => hmW | s + 1 => hρt s
      rw [realize_zfBEx (show ρm 5 ∈ W from hDm)]
      refine exists_congr fun t' ↦ and_congr_right fun ht'D ↦ ?_
      have ht'W := TransitiveModel.trans hDm ht'D
      let ρt' : ℕ → ZFSet.{u} := envCons t' ρm
      have hρt' : ∀ s, ρt' s ∈ W := fun | 0 => ht'W | s + 1 => hρm s
      rw [realize_and, realize_zfSnoc hρt', realize_zfBEx (show ρt' 5 ∈ W from hαm)]
      refine and_congr_right fun _ ↦ exists_congr fun γ ↦ and_congr_right fun hγα ↦ ?_
      have hγW := TransitiveModel.trans hαm hγα
      rw [realize_zfBEx (show envCons γ ρt' 0 ∈ W from hγW)]
      refine exists_congr fun γ' ↦ and_congr_right fun hγ'γ ↦ ?_
      have hρg : ∀ s, envCons γ' (envCons γ ρt') s ∈ W := fun
        | 0 => TransitiveModel.trans hγW hγ'γ | 1 => hγW | s + 2 => hρt' s
      rw [realize_and, realize_zfPairMem hρg, realize_zfPairMem hρg]
      simp only [envCons_zero, envCons_succ, ρt', ρm, ρt, ρ4, ρ0]
    refine and_congr_right fun _ ↦ (and_congr hdom_iff Iff.rfl).trans ?_
    refine and_congr_right fun hdom ↦ or_congr ?_ ?_
    · rw [realize_and, realize_zfPairMem hρt, realize_zfBEx (show ρt 11 ∈ W from omega_mem)]
      refine and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
      have hmW := TransitiveModel.trans (M := W) omega_mem hm
      let ρm : ℕ → ZFSet.{u} := envCons m ρt
      have hρm : ∀ s, ρm s ∈ W := fun | 0 => hmW | s + 1 => hρt s
      rw [realize_zfBEx (show ρm 5 ∈ W from hDm)]
      obtain ⟨t₀, ht₀D, ht₀e, _⟩ := hdom m hm
      constructor
      · rintro ⟨t', ht'D, h⟩
        have hρt' : ∀ s, envCons t' ρm s ∈ W := fun
          | 0 => TransitiveModel.trans hDm ht'D | s + 1 => hρm s
        rw [realize_and, realize_zfSnoc hρt', realize_zfPairMem hρt'] at h
        exact h.1 ▸ h.2
      · intro hf1
        have hρt' : ∀ s, envCons t₀ ρm s ∈ W := fun
          | 0 => TransitiveModel.trans hDm ht₀D | s + 1 => hρm s
        refine ⟨t₀, ht₀D, ?_⟩
        rw [realize_and, realize_zfSnoc hρt', realize_zfPairMem hρt']
        exact ⟨ht₀e, ht₀e.symm ▸ hf1⟩
    · rw [realize_and, realize_zfPairMem hρt, realize_zfBAll (show ρt 11 ∈ W from omega_mem)]
      refine and_congr_right fun _ ↦ forall_congr' fun m ↦ imp_congr_right fun hm ↦ ?_
      have hmW := TransitiveModel.trans (M := W) omega_mem hm
      let ρm : ℕ → ZFSet.{u} := envCons m ρt
      have hρm : ∀ s, ρm s ∈ W := fun | 0 => hmW | s + 1 => hρt s
      rw [realize_zfBEx hDm]
      obtain ⟨t₀, ht₀D, ht₀e, _⟩ := hdom m hm
      constructor
      · rintro ⟨t', ht'D, h⟩
        have hρt' : ∀ s, envCons t' ρm s ∈ W := fun
          | 0 => TransitiveModel.trans hDm ht'D | s + 1 => hρm s
        rw [realize_and, realize_zfSnoc hρt', realize_zfPairMem hρt'] at h
        exact h.1 ▸ h.2
      · intro hf0
        have hρt' : ∀ s, envCons t₀ ρm s ∈ W := fun
          | 0 => TransitiveModel.trans hDm ht₀D | s + 1 => hρm s
        refine ⟨t₀, ht₀D, ?_⟩
        rw [realize_and, realize_zfSnoc hρt', realize_zfPairMem hρt']
        exact ⟨ht₀e, ht₀e.symm ▸ hf0⟩

/-! ### 3. Nice `QP`-name for `dropFirst n k (val G₁ z)` -/

/-- Canonical forcing name for the unordered pair `{σ, τ}`. -/
private def upairNameL (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  {ZFSet.pair σ one, ZFSet.pair τ one}

private theorem upairNameL_mem {W : Set ZFSet.{u}} [TransitiveModel W]
    {one σ τ : ZFSet.{u}} (ho : one ∈ W) (hσ : σ ∈ W) (hτ : τ ∈ W) :
    upairNameL one σ τ ∈ W :=
  upair_mem (pair_mem hσ ho) (pair_mem hτ ho)

private theorem isName_upairNameL {P one σ τ : ZFSet.{u}}
    (ho : one ∈ P) (hσ : IsName P σ) (hτ : IsName P τ) :
    IsName P (upairNameL one σ τ) :=
  isName_iff.mpr fun _ hz ↦ (ZFSet.mem_pair.mp hz).elim
    (fun h ↦ ⟨σ, one, h, ho, hσ⟩) (fun h ↦ ⟨τ, one, h, ho, hτ⟩)

private theorem val_upairNameL {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (ho : one ∈ G) :
    val G (upairNameL one σ τ) = {val G σ, val G τ} := by
  ext x; simp only [mem_val, upairNameL, ZFSet.mem_pair]
  constructor
  · rintro ⟨a, p, he, _, rfl⟩
    rcases he with he | he
    · exact .inl (congrArg (val G) (ZFSet.pair_inj.mp he).1)
    · exact .inr (congrArg (val G) (ZFSet.pair_inj.mp he).1)
  · rintro (rfl | rfl)
    · exact ⟨σ, one, .inl rfl, ho, rfl⟩
    · exact ⟨τ, one, .inr rfl, ho, rfl⟩

/-- Canonical forcing name for the Kuratowski ordered pair `ZFSet.pair σ τ`. -/
private def pairNameL (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  upairNameL one (upairNameL one σ σ) (upairNameL one σ τ)

private theorem pairNameL_mem {W : Set ZFSet.{u}} [TransitiveModel W]
    {one σ τ : ZFSet.{u}} (ho : one ∈ W) (hσ : σ ∈ W) (hτ : τ ∈ W) :
    pairNameL one σ τ ∈ W :=
  upairNameL_mem ho (upairNameL_mem ho hσ hσ) (upairNameL_mem ho hσ hτ)

private theorem isName_pairNameL {P one σ τ : ZFSet.{u}}
    (ho : one ∈ P) (hσ : IsName P σ) (hτ : IsName P τ) :
    IsName P (pairNameL one σ τ) :=
  isName_upairNameL ho (isName_upairNameL ho hσ hσ) (isName_upairNameL ho hσ hτ)

private theorem val_pairNameL {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (ho : one ∈ G) :
    val G (pairNameL one σ τ) = ZFSet.pair (val G σ) (val G τ) := by
  unfold pairNameL
  rw [val_upairNameL ho, val_upairNameL ho, val_upairNameL ho]
  exact ZFSet.ext fun z ↦ by simp [ZFSet.pair]

/-- Finite-prefix padding of a `ZFSet` sequence with `∅`. -/
private def padEmpty (n : ℕ) (ρ : ℕ → ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  if i < n then ρ i else ∅

/-- Definability of `Forces QP φ (ρ 0) (fun i ↦ padEmpty n ρ (i + 1))`
for any `n` and any `ZFFormula` `φ`. -/
private theorem definable_forces_pad {W : CTM.{u}} (QP : ForcingPoset W.carrier)
    (φ : ZFFormula) (n : ℕ) :
    DefinablePred W.carrier fun ρ ↦ Forces QP φ (ρ 0) (fun i ↦ padEmpty (n + 1) ρ (i + 1)) := by
  obtain ⟨ψ, σ, hσM, hψ⟩ := definable_forces QP φ
  refine ⟨ψ.reindex (fun m ↦ if m % 2 = 0 then
      let k := m / 2
      if k < n + 1 then 2 * k else 2 * 0 + 1
    else 2 * (m / 2 + 1) + 1),
    envCons ∅ σ, fun i ↦ by cases i with | zero => exact empty_mem _ | succ j => exact hσM j,
    fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envCons ∅ σ) ∘
      (fun m ↦ if m % 2 = 0 then
        let k := m / 2
        if k < n + 1 then 2 * k else 2 * 0 + 1
      else 2 * (m / 2 + 1) + 1) = interleave (padEmpty (n + 1) ρ) σ := by
    funext m
    by_cases hp : m % 2 = 0
    · have hm : m = 2 * (m / 2) := by omega
      have hpad : padEmpty (n + 1) ρ (m / 2) = if m / 2 < n + 1 then ρ (m / 2) else ∅ := rfl
      have hdiv : 2 * (m / 2) / 2 = m / 2 := by omega
      simp only [Function.comp_apply, hp, ↓reduceIte]
      rw [hm]; simp only [hdiv, interleave_even, hpad]
      by_cases hk : m / 2 < n + 1
      · simp only [hk, ↓reduceIte, interleave_even]
      · simp only [hk, ↓reduceIte, interleave_odd, envCons_zero]
    · have hm : m = 2 * (m / 2) + 1 := by omega
      have hdiv : (2 * (m / 2) + 1) / 2 = m / 2 := by omega
      simp only [Function.comp_apply, hp, ↓reduceIte]
      rw [hm]; simp only [hdiv, interleave_odd, envCons_succ]
  rw [hcomp]
  have hgM : ∀ i, padEmpty (n + 1) ρ i ∈ W.carrier := fun i ↦ by
    unfold padEmpty; split_ifs with h
    · exact hρ i
    · exact empty_mem _
  have heq0 : padEmpty (n + 1) ρ 0 = ρ 0 := by unfold padEmpty; simp
  simpa [heq0] using hψ (padEmpty (n + 1) ρ) hgM

set_option linter.longDeclaration false in
/-- Given a `QP`-name `τ_z` evaluating to a tuple of Cantor reals of length `n + k`,
build a `QP`-name `τ_drop ∈ W` evaluating to `dropFirst n k (val G τ_z)`. -/
private theorem exists_dropFirstNameL {W : CTM.{u}}
    (QP : ForcingPoset W.carrier) {τ_z : ZFSet.{u}} (hτm : τ_z ∈ W.carrier) (hτN : IsName QP.P τ_z)
    (n k : ℕ) :
    ∃ τ_d ∈ W.carrier, IsName QP.P τ_d ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric QP G),
        val G τ_z ∈ tuples (W.extend QP hG).carrier
          (cantorRealsIn (W.extend QP hG).carrier) (zfNat (n + k)) →
        val G τ_d = dropFirst n k (val G τ_z) := by
  let φ_bit : ZFFormula := zfTupleBit 0 1 2 3
  let envBit (t m j v : ZFSet.{u}) : ℕ → ZFSet.{u} :=
    fun i ↦ padEmpty 5 (envCons ∅ (envCons t (envCons m (envCons j (fun _ ↦ v))))) (i + 1)
  have hbit_def : DefinablePred W.carrier fun ρ ↦
      Forces QP φ_bit (ρ 0) (envBit τ_z (check QP.one (ρ 1))
        (check QP.one (ρ 2)) (check QP.one (ρ 3))) := by
    have hf4 := definable_forces_pad QP φ_bit 4
    have hc := definable2_check QP.one_mem
    have h1 : DefinablePred W.carrier fun ρ ↦
        ∃ sm ∈ W.carrier, sm = check QP.one (ρ 1) ∧
        ∃ sj ∈ W.carrier, sj = check QP.one (ρ 2) ∧
        ∃ sv ∈ W.carrier, sv = check QP.one (ρ 3) ∧
        ∃ t ∈ W.carrier, t = τ_z ∧
        Forces QP φ_bit (ρ 0)
          (fun i ↦ padEmpty 5 (envCons (ρ 0) (envCons t (envCons sm (envCons sj (fun _ ↦ sv)))))
            (i + 1)) := by
      have _ := hτm
      have hsm : DefinablePred W.carrier fun ρ ↦ ρ 3 = check QP.one (ρ 5) :=
        hc.reindex (fun | 0 => 5 | 1 => 3 | i => i)
      have hsj : DefinablePred W.carrier fun ρ ↦ ρ 2 = check QP.one (ρ 6) :=
        hc.reindex (fun | 0 => 6 | 1 => 2 | i => i)
      have hsv : DefinablePred W.carrier fun ρ ↦ ρ 1 = check QP.one (ρ 7) :=
        hc.reindex (fun | 0 => 7 | 1 => 1 | i => i)
      have ht : DefinablePred W.carrier fun ρ ↦ ρ 0 = τ_z := by zfdef
      have hf' : DefinablePred W.carrier fun ρ ↦
          Forces QP φ_bit (ρ 4)
            (fun i ↦ padEmpty 5 (envCons (ρ 4) (envCons (ρ 0) (envCons (ρ 3)
              (envCons (ρ 2) fun _ ↦ ρ 1)))) (i + 1)) :=
        (hf4.reindex (fun | 0 => 4 | 1 => 0 | 2 => 3 | 3 => 2 | _ => 1)).of_iff
          fun ρ _ ↦ iff_of_eq (congrArg (Forces QP φ_bit (ρ 4)) (funext fun i ↦ by
            match i with
            | 0 | 1 | 2 | 3 => simp [padEmpty]
            | k + 4 => simp [padEmpty]))
      have hall := hsm.and (hsj.and (hsv.and (ht.and hf')))
      exact (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex hall)))).of_iff
        fun ρ _ ↦ by
          constructor
          · rintro ⟨sm, hsm', sj, hsj', sv, hsv', t, ht', h1', h2', h3', h4', h5'⟩
            exact ⟨sm, hsm', h1', sj, hsj', h2', sv, hsv', h3', t, ht', h4', h5'⟩
          · rintro ⟨sm, hsm', h1', sj, hsj', h2', sv, hsv', h3', t, ht', h4', h5'⟩
            exact ⟨sm, hsm', sj, hsj', sv, hsv', t, ht', h1', h2', h3', h4', h5'⟩
    exact h1.of_iff fun ρ hρ ↦ by
      have heq : ∀ t, (fun i ↦ padEmpty 5
          (envCons (ρ 0) (envCons t (envCons (check QP.one (ρ 1))
            (envCons (check QP.one (ρ 2)) fun _ ↦ check QP.one (ρ 3))))) (i + 1)) =
          envBit t (check QP.one (ρ 1)) (check QP.one (ρ 2)) (check QP.one (ρ 3)) :=
        fun t ↦ funext fun i ↦ by
          match i with | 0 | 1 | 2 | 3 => rfl | k + 4 => simp [padEmpty, envBit]
      constructor
      · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, t, _, rfl, h⟩
        rwa [heq t] at h
      · intro h
        refine ⟨_, check_mem QP.one_mem (hρ 1), rfl, _, check_mem QP.one_mem (hρ 2), rfl,
          _, check_mem QP.one_mem (hρ 3), rfl, τ_z, hτm, rfl, ?_⟩
        rwa [heq τ_z]
  let domBit := ZFSet.prod ZFSet.omega.{u} (zfNat 2)
  have hdb_m : domBit ∈ W.carrier := prod_mem omega_mem
    (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
  have hcomp_ex : ∀ i : ℕ, ∃ σ_i ∈ W.carrier, IsName QP.P σ_i ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric QP G),
        val G τ_z ∈ tuples (W.extend QP hG).carrier
          (cantorRealsIn (W.extend QP hG).carrier) (zfNat (n + k)) →
        i < k →
        val G σ_i = apply (val G τ_z) (zfNat (n + i)) := fun i ↦ by
    let m := zfNat.{u} (n + i)
    have hmm : m ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega (n + i))
    have hc := definable2_check QP.one_mem
    let pairDom := ZFSet.prod domBit QP.P
    have hpd_m : pairDom ∈ W.carrier := prod_mem hdb_m QP.P_mem
    let Good (z y : ZFSet.{u}) : Prop :=
      ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ zfNat 2, ∃ p ∈ QP.P,
        z = ZFSet.pair (ZFSet.pair j v) p ∧
        ((Forces QP φ_bit p (envBit τ_z (check QP.one m) (check QP.one j) (check QP.one v)) ∧
          y = ZFSet.pair (check QP.one (ZFSet.pair j v)) p) ∨
         (¬ Forces QP φ_bit p (envBit τ_z (check QP.one m) (check QP.one j) (check QP.one v)) ∧
          y = ∅))
    have hGood_d : Definable2 W.carrier Good := by
      have _ := hτm; have _ := hmm; have _ := QP.P_mem
      have _ : ZFSet.omega.{u} ∈ W.carrier := omega_mem
      have _ : zfNat.{u} 2 ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
      have _ : (∅ : ZFSet.{u}) ∈ W.carrier := empty_mem _
      have hb' : DefinablePred W.carrier fun ρ ↦
          Forces QP φ_bit (ρ 0) (envBit τ_z (check QP.one m)
            (check QP.one (ρ 1)) (check QP.one (ρ 2))) := by
        have h_ex : DefinablePred W.carrier fun ρ ↦
            ∃ sm ∈ W.carrier, sm = m ∧
              Forces QP φ_bit (ρ 0) (envBit τ_z (check QP.one sm)
                (check QP.one (ρ 1)) (check QP.one (ρ 2))) := by
          have he : DefinablePred W.carrier fun ρ ↦ ρ 0 = m := by zfdef
          have hf' := hbit_def.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)
          exact (DefinablePred.ex (he.and hf')).of_iff fun ρ _ ↦
            exists_congr fun sm ↦ and_congr_right fun _ ↦ Iff.rfl
        exact h_ex.of_iff fun ρ _ ↦
          ⟨fun ⟨_, _, rfl, h'⟩ ↦ h', fun h' ↦ ⟨m, hmm, rfl, h'⟩⟩
      have hb_ord : DefinablePred W.carrier fun ρ ↦
          Forces QP φ_bit (ρ 0) (envBit τ_z (check QP.one m)
            (check QP.one (ρ 2)) (check QP.one (ρ 1))) :=
        hb'.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)
      have hchk_pair : DefinablePred W.carrier fun ρ ↦
          ρ 4 = ZFSet.pair (check QP.one (ZFSet.pair (ρ 2) (ρ 1))) (ρ 0) := by
        have h1 : DefinablePred W.carrier fun ρ ↦ ρ 0 = ZFSet.pair (ρ 3) (ρ 2) := by zfdef
        have h2 : DefinablePred W.carrier fun ρ ↦
            ∃ c ∈ W.carrier, c = check QP.one (ρ 0) ∧ ρ 5 = ZFSet.pair c (ρ 1) := by
          zfdef [hc]
        exact (DefinablePred.ex (h1.and h2)).of_iff fun ρ hρ ↦ by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun ⟨_, _, h1', _, _, h2', h3'⟩ ↦ by rw [← h1', ← h2']; exact h3',
            fun h ↦ ⟨ZFSet.pair (ρ 2) (ρ 1), pair_mem (hρ 2) (hρ 1), rfl,
              check QP.one (ZFSet.pair (ρ 2) (ρ 1)),
              check_mem QP.one_mem (pair_mem (hρ 2) (hρ 1)), rfl, h⟩⟩
      have hGood_raw : Definable2 W.carrier Good := by
        have hzeq : DefinablePred W.carrier fun ρ ↦
            ρ 3 = ZFSet.pair (ZFSet.pair (ρ 2) (ρ 1)) (ρ 0) := by zfdef
        have hyeq0 : DefinablePred W.carrier fun ρ ↦ ρ 4 = ∅ := by zfdef
        have hbody := hzeq.and ((hb_ord.and hchk_pair).or (hb_ord.not.and hyeq0))
        exact (DefinablePred.bex_const (TransitiveModel.trans (M := W.carrier))
          (omega_mem : ZFSet.omega.{u} ∈ W.carrier)
          (DefinablePred.bex_const (TransitiveModel.trans (M := W.carrier))
            (TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega 2))
            (DefinablePred.bex_const (TransitiveModel.trans (M := W.carrier))
              QP.P_mem hbody))).of_iff
          fun ρ _ ↦ exists_congr fun j ↦ and_congr_right fun _ ↦
            exists_congr fun v ↦ and_congr_right fun _ ↦
            exists_congr fun p ↦ and_congr_right fun _ ↦ by
              simp only [envCons_zero, envCons_succ]
      exact hGood_raw
    have hGood_ex : ∀ z ∈ pairDom, ∃ y ∈ W.carrier, Good z y ∧
        ∀ y', Good z y' → y' = y := fun z hz ↦ by
      obtain ⟨jv, hjv, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp hjv
      have hjm := TransitiveModel.trans (M := W.carrier) omega_mem hj
      have hvm := TransitiveModel.trans (M := W.carrier)
        (TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega 2)) hv
      have hpm := TransitiveModel.trans QP.P_mem hp
      by_cases hf : Forces QP φ_bit p
          (envBit τ_z (check QP.one m) (check QP.one j) (check QP.one v))
      · refine ⟨ZFSet.pair (check QP.one (ZFSet.pair j v)) p,
          pair_mem (check_mem QP.one_mem (pair_mem hjm hvm)) hpm,
          ⟨j, hj, v, hv, p, hp, rfl, .inl ⟨hf, rfl⟩⟩, ?_⟩
        rintro y' ⟨j', _, v', _, p', _, heq, hbr⟩
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact hbr.elim And.right (fun h ↦ (h.1 hf).elim)
      · refine ⟨∅, empty_mem W.carrier, ⟨j, hj, v, hv, p, hp, rfl, .inr ⟨hf, rfl⟩⟩, ?_⟩
        rintro y' ⟨j', _, v', _, p', _, heq, hbr⟩
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact hbr.elim (fun h ↦ (hf h.1).elim) And.right
    obtain ⟨raw, hraw_m, hraw_iff⟩ := replacement_of_definable hGood_d hpd_m
      fun z hz ↦ let ⟨y, hyW, hG, hu⟩ := hGood_ex z hz
        ⟨y, ⟨hyW, hG⟩, fun y' ⟨_, hG'⟩ ↦ hu y' hG'⟩
    let σ_i := ZFSet.sep (fun y ↦ y ≠ ∅) raw
    have hσm : σ_i ∈ W.carrier :=
      sep_mem_of_definable (by have _ := empty_mem W.carrier; zfdef) hraw_m
    have hσ_mem : ∀ y, y ∈ σ_i ↔ ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ zfNat 2, ∃ p ∈ QP.P,
        Forces QP φ_bit p (envBit τ_z (check QP.one m) (check QP.one j) (check QP.one v)) ∧
        y = ZFSet.pair (check QP.one (ZFSet.pair j v)) p := fun y ↦ by
      simp only [σ_i, ZFSet.mem_sep, hraw_iff]
      constructor
      · rintro ⟨⟨_, z, _, j, hj, v, hv, p, hp, rfl, hbr⟩, hne⟩
        rcases hbr with ⟨hf, rfl⟩ | ⟨_, rfl⟩
        · exact ⟨j, hj, v, hv, p, hp, hf, rfl⟩
        · exact (hne rfl).elim
      · rintro ⟨j, hj, v, hv, p, hp, hf, rfl⟩
        have hjm := TransitiveModel.trans (M := W.carrier) omega_mem hj
        have hvm := TransitiveModel.trans (M := W.carrier)
          (TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega 2)) hv
        have hpm := TransitiveModel.trans QP.P_mem hp
        refine ⟨⟨pair_mem (check_mem QP.one_mem (pair_mem hjm hvm)) hpm,
          ZFSet.pair (ZFSet.pair j v) p,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hv⟩, hp⟩,
          j, hj, v, hv, p, hp, rfl, .inl ⟨hf, rfl⟩⟩, ?_⟩
        intro he
        have hsing : ({check QP.one (ZFSet.pair j v)} : ZFSet.{u}) ∈ (∅ : ZFSet.{u}) :=
          he ▸ ZFSet.mem_pair.mpr (.inl rfl)
        exact ZFSet.notMem_empty _ hsing
    have hσN : IsName QP.P σ_i := isName_iff.mpr fun y hy ↦ by
      obtain ⟨j, _, v, _, p, hp, _, rfl⟩ := (hσ_mem y).mp hy
      exact ⟨check QP.one (ZFSet.pair j v), p, rfl, hp, isName_check QP.one_mem_P _⟩
    refine ⟨σ_i, hσm, hσN, fun G hG htz hik ↦ ?_⟩
    have htzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp htz
    have hmi : m ∈ zfNat (n + k) := zfNat_mem_iff.mpr (by omega)
    have hcf : ZFSet.IsFunc ZFSet.omega.{u} (zfNat 2) (apply (val G τ_z) m) :=
      (mem_cantorRealsIn.mp (apply_mem_codomain htzf hmi)).2
    have htr_bit : ∀ {j v}, j ∈ ZFSet.omega.{u} → v ∈ zfNat 2 →
        ((∃ p' ∈ G, Forces QP φ_bit p'
          (envBit τ_z (check QP.one m) (check QP.one j) (check QP.one v))) ↔
        ZFSet.pair j v ∈ apply (val G τ_z) m) := by
      intro j v hj hv
      have hjm := TransitiveModel.trans (M := W.carrier) omega_mem hj
      have hvm := TransitiveModel.trans (M := W.carrier)
        (TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega 2)) hv
      let ρ := envBit τ_z (check QP.one m) (check QP.one j) (check QP.one v)
      have hρM : ∀ s, ρ s ∈ W.carrier := fun
        | 0 => hτm | 1 => check_mem QP.one_mem hmm
        | 2 => check_mem QP.one_mem hjm | 3 => check_mem QP.one_mem hvm | _ + 4 => empty_mem _
      have hρN : ∀ s, IsName QP.P (ρ s) := fun
        | 0 => hτN | 1 => isName_check QP.one_mem_P m
        | 2 => isName_check QP.one_mem_P j | 3 => isName_check QP.one_mem_P v
        | _ + 4 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      have htl := (truth_lemma hG φ_bit hρM hρN).symm
      rw [htl]
      have hval_ρ : ∀ s, (val G ∘ ρ) s ∈ (W.extend QP hG).carrier := fun s ↦
        ⟨ρ s, hρM s, hρN s, rfl⟩
      change Realize (W.extend QP hG).carrier (zfTupleBit 0 1 2 3) (val G ∘ ρ) ↔ _
      rw [realize_zfTupleBit hval_ρ]
      simp only [Function.comp_apply, ρ, envBit, padEmpty, envCons_zero, envCons_succ,
        val_check hG.one_mem, show (1 < 5) by omega, show (2 < 5) by omega,
        show (3 < 5) by omega, show (4 < 5) by omega, ↓reduceIte]
      constructor
      · rintro ⟨yi, h1, h2⟩
        have he : apply (val G τ_z) m = yi := apply_eq_of_mem (isFunction_of_isFunc htzf) h1
        rwa [he]
      · intro h2
        exact ⟨apply (val G τ_z) m,
          pair_apply_mem (isFunction_of_isFunc htzf) ((dom_eq_of_isFunc htzf).symm ▸ hmi), h2⟩
    ext x; constructor
    · intro hx
      obtain ⟨σ, p, hσp, hpG, rfl⟩ := mem_val.mp hx
      obtain ⟨j, hj, v, hv, p', hp', hf, heq⟩ := (hσ_mem _).mp hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rw [val_check hG.one_mem]
      exact (htr_bit hj hv).mp ⟨p, hpG, hf⟩
    · intro hx
      obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hx)
      obtain ⟨p, hpG, hf⟩ := (htr_bit hj hv).mpr hx
      exact mem_val.mpr ⟨check QP.one (ZFSet.pair j v), p,
        (hσ_mem _).mpr ⟨j, hj, v, hv, p, hG.subset hpG, hf, rfl⟩, hpG, val_check hG.one_mem _⟩
  have hbuild : ∀ r : ℕ, r ≤ k → ∃ τ_r ∈ W.carrier, IsName QP.P τ_r ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric QP G),
        val G τ_z ∈ tuples (W.extend QP hG).carrier
          (cantorRealsIn (W.extend QP hG).carrier) (zfNat (n + k)) →
        val G τ_r = zfFinSeq r (fun i : Fin r ↦ apply (val G τ_z) (zfNat (n + i.val))) := by
    intro r; induction r with
    | zero =>
      intro _
      exact ⟨∅, empty_mem W.carrier, isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun G _ _ ↦ ZFSet.ext fun z ↦
          ⟨fun h ↦ by obtain ⟨_, _, hp, _, _⟩ := mem_val.mp h; exact (ZFSet.notMem_empty _ hp).elim,
           fun h ↦ (ZFSet.notMem_empty z h).elim⟩⟩
    | succ r ih =>
      intro hr
      obtain ⟨τ_r, hτrm, hτrN, hτrv⟩ := ih (Nat.le_of_succ_le hr)
      obtain ⟨σ_r, hσrm, hσrN, hσrv⟩ := hcomp_ex r
      let p_r := pairNameL QP.one (check QP.one (zfNat r)) σ_r
      have hprm := pairNameL_mem QP.one_mem
        (check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega r))) hσrm
      have hprN := isName_pairNameL QP.one_mem_P (isName_check QP.one_mem_P (zfNat r)) hσrN
      let τ_s := insert (ZFSet.pair p_r QP.one) τ_r
      have hτsm := insert_mem (pair_mem hprm QP.one_mem) hτrm
      have hτsN : IsName QP.P τ_s := isName_iff.mpr fun z hz ↦
        (ZFSet.mem_insert_iff.mp hz).elim
          (fun h ↦ ⟨p_r, QP.one, h, QP.one_mem_P, hprN⟩)
          (fun h ↦ (isName_iff.mp hτrN) z h)
      refine ⟨τ_s, hτsm, hτsN, fun G hG htz ↦ ?_⟩
      ext z; rw [mem_val]
      have h1 : (∃ σ p, ZFSet.pair σ p ∈ τ_s ∧ p ∈ G ∧ val G σ = z) ↔
          z ∈ insert (ZFSet.pair (zfNat r) (apply (val G τ_z) (zfNat (n + r))))
            (zfFinSeq r fun i : Fin r ↦ apply (val G τ_z) (zfNat (n + i.val))) := by
        rw [ZFSet.mem_insert_iff, ← hτrv G hG htz, mem_val]
        constructor
        · rintro ⟨σ, p, hmem, hpG, rfl⟩
          rcases ZFSet.mem_insert_iff.mp hmem with he | hτ
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            left
            rw [val_pairNameL hG.one_mem, val_check hG.one_mem, hσrv G hG htz (by omega)]
          · exact .inr ⟨σ, p, hτ, hpG, rfl⟩
        · rintro (rfl | ⟨σ, p, hτ, hpG, rfl⟩)
          · refine ⟨p_r, QP.one, ZFSet.mem_insert _ _, hG.one_mem, ?_⟩
            rw [val_pairNameL hG.one_mem, val_check hG.one_mem, hσrv G hG htz (by omega)]
          · exact ⟨σ, p, ZFSet.mem_insert_of_mem _ hτ, hpG, rfl⟩
      rw [h1]
      rfl
  exact hbuild k (Nat.le_refl k)

/-! ### 4. Deriving `TowerRO.quotient` from `code_nonpos_false` + `code_pos_mem_quotient` -/

set_option linter.longDeclaration false in
/-- Unconditional derivation of `TowerRO.quotient` on any `RemapStageData`
from `code_nonpos_false` and `code_pos_mem_quotient`. -/
theorem towerRO_quotient_of_code_laws (S : RemapStageData s c P_tag δ)
    (hnonpos : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))))
    (hpos_q : ∀ (n k : ℕ) (G₀ : Set ZFSet.{u})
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
            (dropFirst n k (val G₁ (iterZName S (n + k))))) :
    ∀ (n : ℕ) (G : Set ZFSet.{u})
      (hG : IsGeneric (roPoset (S.iters n).poset) G) (k : ℕ),
      ∃ e ∈ (s.middle.extend (roPoset (S.iters n).poset) hG).carrier,
        ZFSet.IsFunc
          (positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k))
          (quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
            (roProjGraph (S.emb n k)) G) e ∧
        ∀ A ∈ positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k),
          ∀ B ∈ positives (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k),
            (quotientPoset (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
              (roProjGraph (S.emb n k)) (hasProjection_roProj (S.emb n k)) hG).Compat
              (apply e A) (apply e B) →
            Positive (s.middle.extend (roPoset (S.iters n).poset) hG).carrier c.X (zfNat k)
              (A ∩ B) := by
  intro n H hH k
  let P := roPoset (S.iters n).poset
  let Q := roPoset (S.iters (n + k)).poset
  let π := roProjGraph (S.emb n k)
  let hπ : HasProjection P Q π := hasProjection_roProj (S.emb n k)
  let QP := quotientPoset P Q π hπ hH
  let W_n := s.middle.extend P hH
  have hMW : s.middle.carrier ⊆ W_n.carrier := subset_genericExtension P hH.one_mem
  have hXW : c.X ∈ W_n.carrier := hMW (s.ground_sub c.mem_X)
  have hXsubW : c.X ⊆ cantorRealsIn W_n.carrier := fun z hz ↦ by
    obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
    exact mem_cantorRealsIn.mpr ⟨hMW hzm, hzf⟩
  have hpos_m : positives W_n.carrier c.X (zfNat k) ∈ W_n.carrier :=
    positives_mem hXW (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
  cases k with
  | zero =>
    let e := ZFSet.pairSep (fun _ r ↦ r = QP.one)
      (positives W_n.carrier c.X (zfNat 0)) QP.P
    have hem : e ∈ W_n.carrier := by
      have _ := QP.one_mem; exact pairSep_mem (by zfdef) hpos_m QP.P_mem
    have hef : ZFSet.IsFunc (positives W_n.carrier c.X (zfNat 0)) QP.P e :=
      ⟨Filling.pairSep_subset, fun A hA ↦
        ⟨QP.one, Filling.pair_mem_pairSep.mpr ⟨hA, QP.one_mem_P, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    refine ⟨e, hem, hef, fun A hA B hB _ E hEm hEX hEc ↦ ?_⟩
    obtain ⟨tA, htA, _, _, htAm⟩ := (mem_positives.mp hA).2 E hEm hEX hEc
    obtain ⟨tB, htB, _, _, htBm⟩ := (mem_positives.mp hB).2 E hEm hEX hEc
    have heq0 : tA = tB := by
      have h1 := (mem_tuples hXW (zfNat_mem_omega 0)).mp htA
      have h2 := (mem_tuples hXW (zfNat_mem_omega 0)).mp htB
      refine ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
            obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp (h1.1 hz)
            exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ by
            obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp (h2.1 hz)
            exact (ZFSet.notMem_empty i hi).elim⟩
    subst heq0
    exact ⟨tA, htA, fun i hi ↦ (ZFSet.notMem_empty i hi).elim,
      fun i hi ↦ (ZFSet.notMem_empty i hi).elim, ZFSet.mem_inter.mpr ⟨htAm, htBm⟩⟩
  | succ k' =>
    let k := k' + 1
    let τ_res := restrictNameL QP.P (iterZName S (n + k))
    have hτrm : τ_res ∈ W_n.carrier :=
      restrictNameL_mem QP.P_mem (hMW (iterZName_isName S (n + k)).mem)
    have hτrN : IsName QP.P τ_res := restrictNameL_isName
    obtain ⟨τ_d, hτdm, hτdN, hτdv⟩ := exists_dropFirstNameL QP hτrm hτrN n k
    have hcb_m : codeBase.{u} (zfNat k) ∈ W_n.carrier :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
    have hT_c_m : tuples W_n.carrier (cantorRealsIn W_n.carrier) (zfNat k) ∈ W_n.carrier :=
      tuples_mem _ cantorRealsIn_mem _ (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
    have hT_x_m : tuples W_n.carrier c.X (zfNat k) ∈ W_n.carrier :=
      tuples_mem _ hXW _ (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
    let envEval (C : ZFSet.{u}) : ℕ → ZFSet.{u} :=
      fun i ↦ padEmpty 8 (envCons ∅ (envCons (check QP.one C)
        (envCons (check QP.one (zfNat k)) (envCons τ_d
          (envCons (check QP.one (zfNat 0)) (envCons (check QP.one (zfNat 1))
            (envCons (check QP.one (zfNat 2)) (fun _ ↦ check QP.one ZFSet.omega.{u}))))))))
        (i + 1)
    have hF_iff : ∀ {r C B : ZFSet.{u}}, r ∈ QP.P → C ∈ W_n.carrier →
        HasEval W_n.carrier (cantorRealsIn W_n.carrier) (zfNat k) C B →
        (Forces QP pointwiseEvalZFF r (envEval C) ↔
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric Q G₁),
          r ∈ G₁ → projImage P π G₁ = H →
          evalCodeOn (s.middle.extend Q hG₁).carrier k C
            (dropFirst n k (val G₁ (iterZName S (n + k))))) := fun {r C B} hrP hCm hEv ↦ by
      let ρ := envEval C
      have hρM : ∀ i, ρ i ∈ W_n.carrier := fun
        | 0 => check_mem QP.one_mem hCm
        | 1 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
        | 2 => hτdm
        | 3 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
        | 4 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
        | 5 => check_mem QP.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
        | 6 => check_mem QP.one_mem omega_mem
        | _ + 7 => empty_mem _
      have hρN : ∀ i, IsName QP.P (ρ i) := fun
        | 0 => isName_check QP.one_mem_P C
        | 1 => isName_check QP.one_mem_P (zfNat k)
        | 2 => hτdN
        | 3 => isName_check QP.one_mem_P (zfNat 0)
        | 4 => isName_check QP.one_mem_P (zfNat 1)
        | 5 => isName_check QP.one_mem_P (zfNat 2)
        | 6 => isName_check QP.one_mem_P ZFSet.omega.{u}
        | _ + 7 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      rw [forces_iff_forall_generic W_n QP pointwiseEvalZFF hrP hρM hρN]
      have hbridge : ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric Q G₁)
          (hproj : projImage P π G₁ = H) (hK : IsGeneric QP G₁)
          (hCE : (W_n.extend QP hK).carrier = (s.middle.extend Q hG₁).carrier),
          (Realize (W_n.extend QP hK).carrier pointwiseEvalZFF (val G₁ ∘ ρ) ↔
            evalCodeOn (s.middle.extend Q hG₁).carrier k C
              (dropFirst n k (val G₁ (iterZName S (n + k))))) := by
        intro G₁ hG₁ _ hK hCE
        have hzv_raw : val G₁ τ_res = val G₁ (iterZName S (n + k)) := val_restrictNameL hK.subset
        have hz_mem : val G₁ τ_res ∈ tuples (W_n.extend QP hK).carrier
            (cantorRealsIn (W_n.extend QP hK).carrier) (zfNat (n + k)) := by
          rw [hzv_raw]
          have hz := iterZName_mem_tuples S (n + k) hG₁
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → ∀ {z}, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (n + k)) →
                z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat (n + k)) := by
            rintro _ _ _ _ rfl _ h; exact h
          exact aux hCE.symm hz
        have hdv : val G₁ τ_d = dropFirst n k (val G₁ (iterZName S (n + k))) := by
          rw [hτdv G₁ hK hz_mem, hzv_raw]
        have hy_mem : val G₁ τ_d ∈ tuples (W_n.extend QP hK).carrier
            (cantorRealsIn (W_n.extend QP hK).carrier) (zfNat k) := by
          have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp hz_mem
          rw [hτdv G₁ hK hz_mem]
          exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mpr
            (tuple_func fun i ↦ apply_mem_codomain hzf (zfNat_mem_iff.mpr (by omega)))
        have hsubK : W_n.carrier ⊆ (W_n.extend QP hK).carrier :=
          subset_genericExtension QP hK.one_mem
        have hCW_k : C ∈ (W_n.extend QP hK).carrier := hsubK hCm
        have hval_eq : (val G₁ ∘ ρ) =
            envCons C (envCons (zfNat k) (envCons (val G₁ τ_d)
              (envCons (zfNat 0) (envCons (zfNat 1) (envCons (zfNat 2)
                (envCons ZFSet.omega.{u} (fun _ ↦ ∅))))))) := by
          funext i; match i with
          | 0 => simp [ρ, envEval, padEmpty, val_check hK.one_mem]
          | 1 => simp [ρ, envEval, padEmpty, val_check hK.one_mem]
          | 2 => simp [ρ, envEval, padEmpty]
          | 3 => simp [ρ, envEval, padEmpty, val_check hK.one_mem]
          | 4 => simp [ρ, envEval, padEmpty, val_check hK.one_mem]
          | 5 => simp [ρ, envEval, padEmpty, val_check hK.one_mem]
          | 6 => simp [ρ, envEval, padEmpty, val_check hK.one_mem]
          | _ + 7 =>
            simp only [ρ, envEval, padEmpty]
            exact ZFSet.ext fun z ↦
              ⟨fun h ↦ by
                  obtain ⟨_, _, h', _, _⟩ := mem_val.mp h
                  exact (ZFSet.notMem_empty _ h').elim,
               fun h ↦ (ZFSet.notMem_empty z h).elim⟩
        rw [hval_eq, realize_pointwiseEvalZFF hCW_k hy_mem, hdv]
        obtain ⟨BW, _, hEvW⟩ := hasEval_cantor_lift hsubK hCm hEv
        have hiff := (evalCodeOn_iff_pointwiseEvalRk hEvW (hdv ▸ hy_mem)).symm
        refine hiff.trans ?_
        have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
            V₁ = V₂ → ∀ (z : ZFSet.{u}), evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z := by
          rintro _ _ _ _ rfl _; exact Iff.rfl
        exact aux hCE _
      constructor
      · intro hall G₁ hG₁ hrG₁ hproj
        obtain ⟨hK, hCE⟩ := quotient_generic_of_proj hπ hG₁
        have haux : ∀ {H' : Set ZFSet.{u}} (hh : H' = H) (h1 : IsGeneric P H')
            (h2 : IsGeneric P H) (hk1 : IsGeneric (quotientPoset P Q π hπ h1) G₁)
            (heq : ((s.middle.extend P h1).extend (quotientPoset P Q π hπ h1) hk1).carrier =
              (s.middle.extend Q hG₁).carrier),
            evalCodeOn (s.middle.extend Q hG₁).carrier k C
              (dropFirst n k (val G₁ (iterZName S (n + k)))) := by
          rintro _ rfl _ _ hk1 heq
          exact (hbridge G₁ hG₁ hproj hk1 heq).mp (hall G₁ hk1 hrG₁)
        exact haux hproj (projImage_generic hπ hG₁) hH hK hCE
      · intro hall K hK hrK
        have hK_sub_Q : ∀ q ∈ K, q ∈ Q.P := fun q hq ↦
          ((mem_quotientCarrier (hπ := hπ) hH).mp (hK.subset hq)).1
        have hK_g_H : ∀ q ∈ K, apply π q ∈ H := fun q hq ↦
          ((mem_quotientCarrier (hπ := hπ) hH).mp (hK.subset hq)).2
        have hQ_filt : IsFilter Q K := by
          refine ⟨hK_sub_Q, ?_, ?_, ?_⟩
          · have h1 : Q.one ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hH).mpr
              ⟨Q.one_mem_P, by rw [hπ.map_one]; exact hH.one_mem⟩
            exact hK.upward hrK h1 (QP.le_one r (hK.subset hrK))
          · intro q₁ q₂ hq₁ hq₂ hle
            have hq₂Q : q₂ ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hH).mpr
              ⟨hq₂, hH.upward (hK_g_H q₁ hq₁) (apply_mem_codomain hπ.func hq₂)
                (hπ.mono q₁ (hK_sub_Q q₁ hq₁) q₂ hq₂ hle)⟩
            exact hK.upward hq₁ hq₂Q
              ((quotientPoset_le (hπ := hπ) hH).mpr ⟨hle, hK.subset hq₁, hq₂Q⟩)
          · intro q₁ q₂ hq₁ hq₂
            obtain ⟨u, huK, hu₁, hu₂⟩ := hK.directed hq₁ hq₂
            exact ⟨u, huK, ((quotientPoset_le (hπ := hπ) hH).mp hu₁).1,
              ((quotientPoset_le (hπ := hπ) hH).mp hu₂).1⟩
        have hG₁ : IsGeneric Q K := by
          refine ⟨hQ_filt, fun D hDm hDd ↦ ?_⟩
          let D' := ZFSet.sep (fun q ↦ q ∈ D) QP.P
          have hD'm : D' ∈ W_n.carrier := by
            have _ := hMW hDm; exact sep_mem_of_definable (by zfdef) QP.P_mem
          have hD'd : QP.IsDense D' := fun q hq ↦ by
            obtain ⟨hqQ, hqg⟩ := (mem_quotientCarrier (hπ := hπ) hH).mp hq
            let E := ZFSet.sep (fun p ↦ ¬ P.Compat p (apply π q) ∨
              ∃ d ∈ D, d ∈ Q.P ∧ Q.Le d q ∧ P.Le p (apply π d)) P.P
            have hEm : E ∈ s.middle.carrier := by
              have hgm' := hπ.mem; have hPm' := P.P_mem; have hPlm' := P.le_mem
              have hQm' := Q.P_mem; have hQlm' := Q.le_mem
              have hgqm := TransitiveModel.trans P.P_mem (apply_mem_codomain hπ.func hqQ)
              have hqm := TransitiveModel.trans Q.P_mem hqQ
              have hcomp : Definable1 s.middle.carrier fun p ↦ P.Compat p (apply π q) := by
                have h : Definable1 s.middle.carrier fun p ↦
                    ∃ u ∈ P.P, P.Le u p ∧ P.Le u (apply π q) := by
                  zfdef [CapturePatterns.le_def P]
                exact h
              have hdef : Definable1 s.middle.carrier fun p ↦
                  ¬ P.Compat p (apply π q) ∨
                    ∃ d ∈ D, d ∈ Q.P ∧ Q.Le d q ∧
                      ∃ gd ∈ P.P, ZFSet.pair d gd ∈ π ∧ P.Le p gd := by
                zfdef [hcomp, CapturePatterns.le_def Q, CapturePatterns.le_def P]
              have heq : E = ZFSet.sep (fun p ↦
                  ¬ P.Compat p (apply π q) ∨
                    ∃ d ∈ D, d ∈ Q.P ∧ Q.Le d q ∧
                      ∃ gd ∈ P.P, ZFSet.pair d gd ∈ π ∧ P.Le p gd) P.P := by
                ext p; simp only [E, ZFSet.mem_sep]
                refine and_congr_right fun _ ↦ or_congr_right
                  (exists_congr fun d ↦ and_congr_right fun _ ↦
                    and_congr_right fun hdQ ↦ and_congr_right fun _ ↦ ?_)
                exact ⟨fun hle ↦ ⟨apply π d, apply_mem_codomain hπ.func hdQ,
                    graph hπ.func hdQ, hle⟩,
                  fun ⟨gd, _, hdg, hle⟩ ↦
                    (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hdg).symm ▸ hle⟩
              rw [heq]; exact sep_mem_of_definable hdef P.P_mem
            have hEd : P.IsDense E := fun p hp ↦ by
              by_cases hc : P.Compat p (apply π q)
              · obtain ⟨u, hu, hup, huq⟩ := hc
                obtain ⟨q', hq'Q, hq'q, hgq'u⟩ := hπ.lift q hqQ u hu huq
                obtain ⟨d, hdD, hdq'⟩ := hDd q' hq'Q
                have hdQ := hdq'.mem_left
                exact ⟨apply π d, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπ.func hdQ,
                  .inr ⟨d, hdD, hdQ, hdq'.trans hq'q,
                    P.le_refl _ (apply_mem_codomain hπ.func hdQ)⟩⟩,
                  (hπ.mono d hdQ q' hq'Q hdq').trans (hgq'u.trans hup)⟩
              · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl hc⟩, P.le_refl p hp⟩
            obtain ⟨p, hpH, hpE⟩ := hH.meets_dense E hEm hEd
            rcases (ZFSet.mem_sep.mp hpE).2 with hnc | ⟨d, hdD, hdQ, hdq, hpgd⟩
            · obtain ⟨u, huH, hup, huq⟩ := hH.directed hpH hqg
              exact (hnc ⟨u, hH.subset huH, hup, huq⟩).elim
            · have hdQC : d ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hH).mpr
                ⟨hdQ, hH.upward hpH (apply_mem_codomain hπ.func hdQ) hpgd⟩
              exact ⟨d, ZFSet.mem_sep.mpr ⟨hdQC, hdD⟩,
                (quotientPoset_le (hπ := hπ) hH).mpr ⟨hdq, hdQC, hq⟩⟩
          obtain ⟨d, hdK, hdD'⟩ := hK.meets_dense D' hD'm hD'd
          exact ⟨d, hdK, (ZFSet.mem_sep.mp hdD').2⟩
        have hproj : projImage P π K = H := Set.ext fun p ↦ by
          constructor
          · rintro ⟨hpP, q, hqK, hle⟩
            exact hH.upward (hK_g_H q hqK) hpP hle
          · intro hpH
            have hpP := hH.subset hpH
            let D_p := ZFSet.sep (fun q ↦ P.Le (apply π q) p) QP.P
            have hDpm : D_p ∈ W_n.carrier := by
              have hPmN := hMW P.P_mem; have hlmN := hMW P.le_mem
              have hgN := hMW hπ.mem; have hpN := hMW (TransitiveModel.trans P.P_mem hpP)
              have hdef : Definable1 W_n.carrier fun q ↦
                  ∃ gq ∈ P.P, ZFSet.pair q gq ∈ π ∧ ZFSet.pair gq p ∈ P.le := by zfdef
              have heq : D_p = ZFSet.sep (fun q ↦
                  ∃ gq ∈ P.P, ZFSet.pair q gq ∈ π ∧ P.Le gq p) QP.P := by
                ext q; simp only [D_p, ZFSet.mem_sep]
                refine and_congr_right fun hq ↦ ?_
                have hqQ := ((mem_quotientCarrier (hπ := hπ) hH).mp hq).1
                exact ⟨fun hle ↦ ⟨apply π q, apply_mem_codomain hπ.func hqQ,
                    graph hπ.func hqQ, hle⟩,
                  fun ⟨gq, _, hqg, hle⟩ ↦
                    (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hqg).symm ▸ hle⟩
              rw [heq]; exact sep_mem_of_definable hdef QP.P_mem
            have hDpd : QP.IsDense D_p := fun q hq ↦ by
              obtain ⟨hqQ, hqg⟩ := (mem_quotientCarrier (hπ := hπ) hH).mp hq
              let E_p := ZFSet.sep (fun u ↦
                ¬ P.Compat u (apply π q) ∨ ¬ P.Compat u p ∨
                ∃ r' ∈ Q.P, Q.Le r' q ∧ P.Le (apply π r') p ∧ P.Le u (apply π r')) P.P
              have hEpm : E_p ∈ s.middle.carrier := by
                have hPm := P.P_mem; have hQm := Q.P_mem
                have hPlm := P.le_mem; have hQlm := Q.le_mem; have hgm := hπ.mem
                have hgqm := TransitiveModel.trans hPm (apply_mem_codomain hπ.func hqQ)
                have hpm := TransitiveModel.trans hPm hpP
                have hqm := TransitiveModel.trans hQm hqQ
                have hcomp1 : Definable1 s.middle.carrier fun u ↦ P.Compat u (apply π q) := by
                  have h : Definable1 s.middle.carrier fun u ↦
                      ∃ w ∈ P.P, P.Le w u ∧ P.Le w (apply π q) := by
                    zfdef [CapturePatterns.le_def P]
                  exact h
                have hcomp2 : Definable1 s.middle.carrier fun u ↦ P.Compat u p := by
                  have h : Definable1 s.middle.carrier fun u ↦
                      ∃ w ∈ P.P, P.Le w u ∧ P.Le w p := by
                    zfdef [CapturePatterns.le_def P]
                  exact h
                have hdef : Definable1 s.middle.carrier fun u ↦
                    ¬ P.Compat u (apply π q) ∨ ¬ P.Compat u p ∨
                    ∃ r' ∈ Q.P, Q.Le r' q ∧ ∃ gr ∈ P.P, ZFSet.pair r' gr ∈ π ∧
                      P.Le gr p ∧ P.Le u gr := by
                  zfdef [hcomp1, hcomp2, CapturePatterns.le_def P, CapturePatterns.le_def Q]
                have heq : E_p = ZFSet.sep (fun u ↦
                    ¬ P.Compat u (apply π q) ∨ ¬ P.Compat u p ∨
                    ∃ r' ∈ Q.P, Q.Le r' q ∧ ∃ gr ∈ P.P, ZFSet.pair r' gr ∈ π ∧
                      P.Le gr p ∧ P.Le u gr) P.P := by
                  ext u; simp only [E_p, ZFSet.mem_sep]
                  refine and_congr_right fun _ ↦ or_congr_right (or_congr_right
                    (exists_congr fun r' ↦ and_congr_right fun hr' ↦ and_congr_right fun _ ↦ ?_))
                  exact ⟨fun ⟨h1, h2⟩ ↦ ⟨apply π r', apply_mem_codomain hπ.func hr',
                      graph hπ.func hr', h1, h2⟩,
                    fun ⟨gr, _, hrg, h1, h2⟩ ↦
                      (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hrg).symm ▸ ⟨h1, h2⟩⟩
                rw [heq]; exact sep_mem_of_definable hdef hPm
              have hEpd : P.IsDense E_p := fun v hv ↦ by
                by_cases hc1 : P.Compat v (apply π q)
                · obtain ⟨w, hw, hwv, hwq⟩ := hc1
                  by_cases hc2 : P.Compat w p
                  · obtain ⟨z, hz, hzw, hzp⟩ := hc2
                    obtain ⟨r', hr'Q, hr'q, hgr'z⟩ := hπ.lift q hqQ z hz (hzw.trans hwq)
                    have hgr'P := apply_mem_codomain hπ.func hr'Q
                    exact ⟨apply π r', ZFSet.mem_sep.mpr ⟨hgr'P, .inr (.inr
                      ⟨r', hr'Q, hr'q, hgr'z.trans hzp, P.le_refl _ hgr'P⟩)⟩,
                      hgr'z.trans (hzw.trans hwv)⟩
                  · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr (.inl hc2)⟩, hwv⟩
                · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl hc1⟩, P.le_refl v hv⟩
              obtain ⟨u, huH, huE⟩ := hH.meets_dense E_p hEpm hEpd
              rcases (ZFSet.mem_sep.mp huE).2 with hnc1 | hnc2 | ⟨r', hr'Q, hr'q, hgrp, hugr⟩
              · obtain ⟨w, hwH, hwu, hwq⟩ := hH.directed huH hqg
                exact (hnc1 ⟨w, hH.subset hwH, hwu, hwq⟩).elim
              · obtain ⟨w, hwH, hwu, hwp⟩ := hH.directed huH hpH
                exact (hnc2 ⟨w, hH.subset hwH, hwu, hwp⟩).elim
              · have hr'QC : r' ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hH).mpr
                  ⟨hr'Q, hH.upward huH (apply_mem_codomain hπ.func hr'Q) hugr⟩
                exact ⟨r', ZFSet.mem_sep.mpr ⟨hr'QC, hgrp⟩,
                  (quotientPoset_le (hπ := hπ) hH).mpr ⟨hr'q, hr'QC, hq⟩⟩
            obtain ⟨q, hqK, hqD⟩ := hK.meets_dense D_p hDpm hDpd
            exact ⟨hpP, q, hqK, (ZFSet.mem_sep.mp hqD).2⟩
        obtain ⟨hK', hCE⟩ := quotient_generic_of_proj hπ hG₁
        have hCE' : (W_n.extend QP hK).carrier = (s.middle.extend Q hG₁).carrier := by
          have aux : ∀ {H' : Set ZFSet.{u}} (hh : H' = H) (h1 : IsGeneric P H')
              (h2 : IsGeneric P H) (hk1 : IsGeneric (quotientPoset P Q π hπ h1) K)
              (hk2 : IsGeneric (quotientPoset P Q π hπ h2) K),
              ((s.middle.extend P h2).extend (quotientPoset P Q π hπ h2) hk2).carrier =
              ((s.middle.extend P h1).extend (quotientPoset P Q π hπ h1) hk1).carrier := by
            rintro _ rfl _ _ _ _; rfl
          exact (aux hproj (projImage_generic hπ hG₁) hH hK' hK).trans hCE
        exact (hbridge K hG₁ hproj hK hCE').mpr (hall K hG₁ hrK hproj)
    -- Select a witness `(C, B, r)` for each positive `A` using `Singular.select_rel`.
    let Rel (A r : ZFSet.{u}) : Prop :=
      ∃ C ∈ powersetIn W_n.carrier (codeBase (zfNat k)),
      ∃ B ∈ powersetIn W_n.carrier (tuples W_n.carrier (cantorRealsIn W_n.carrier) (zfNat k)),
        HasEval W_n.carrier (cantorRealsIn W_n.carrier) (zfNat k) C B ∧
        B ∩ tuples W_n.carrier c.X (zfNat k) = A ∧
        Forces QP pointwiseEvalZFF r (envEval C)
    have hRel_def : Definable2 W_n.carrier Rel := by
      have hf := definable_forces_pad QP pointwiseEvalZFF 7
      have hc := definable2_check QP.one_mem
      have hhe := CaptureBorelStep.def_hasEval cantorRealsIn_mem
        (TransitiveModel.trans (M := W_n.carrier) omega_mem (zfNat_mem_omega k))
      have _ := powersetIn_mem hcb_m
      have _ := powersetIn_mem hT_c_m
      have _ := hT_x_m
      have _ := hτdm
      have h0m : zfNat.{u} 0 ∈ W_n.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
      have h1m : zfNat.{u} 1 ∈ W_n.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
      have h2m : zfNat.{u} 2 ∈ W_n.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
      have hkm : zfNat.{u} k ∈ W_n.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
      let ck := check QP.one (zfNat k)
      let c0 := check QP.one (zfNat 0)
      let c1 := check QP.one (zfNat 1)
      let c2 := check QP.one (zfNat 2)
      let cw := check QP.one ZFSet.omega.{u}
      have hckm : ck ∈ W_n.carrier := check_mem QP.one_mem hkm
      have hc0m : c0 ∈ W_n.carrier := check_mem QP.one_mem h0m
      have hc1m : c1 ∈ W_n.carrier := check_mem QP.one_mem h1m
      have hc2m : c2 ∈ W_n.carrier := check_mem QP.one_mem h2m
      have hcwm : cw ∈ W_n.carrier := check_mem QP.one_mem omega_mem
      have hf_sub : Definable2 W_n.carrier fun r C ↦
          Forces QP pointwiseEvalZFF r (envEval C) := by
        have h1 : DefinablePred W_n.carrier fun ρ ↦
            ∃ cc ∈ W_n.carrier, cc = check QP.one (ρ 1) ∧
            ∃ v1 ∈ W_n.carrier, v1 = ck ∧ ∃ v2 ∈ W_n.carrier, v2 = τ_d ∧
            ∃ v3 ∈ W_n.carrier, v3 = c0 ∧ ∃ v4 ∈ W_n.carrier, v4 = c1 ∧
            ∃ v5 ∈ W_n.carrier, v5 = c2 ∧ ∃ v6 ∈ W_n.carrier, v6 = cw ∧
            Forces QP pointwiseEvalZFF (ρ 0)
              (fun i ↦ padEmpty 8 (envCons (ρ 0) (envCons cc (envCons v1 (envCons v2
                (envCons v3 (envCons v4 (envCons v5 (fun _ ↦ v6)))))))) (i + 1)) := by
          have hcc : DefinablePred W_n.carrier fun ρ ↦ ρ 6 = check QP.one (ρ 8) :=
            hc.reindex (fun | 0 => 8 | 1 => 6 | i => i)
          have hv1 : DefinablePred W_n.carrier fun ρ ↦ ρ 5 = ck := by zfdef
          have hv2 : DefinablePred W_n.carrier fun ρ ↦ ρ 4 = τ_d := by zfdef
          have hv3 : DefinablePred W_n.carrier fun ρ ↦ ρ 3 = c0 := by zfdef
          have hv4 : DefinablePred W_n.carrier fun ρ ↦ ρ 2 = c1 := by zfdef
          have hv5 : DefinablePred W_n.carrier fun ρ ↦ ρ 1 = c2 := by zfdef
          have hv6 : DefinablePred W_n.carrier fun ρ ↦ ρ 0 = cw := by zfdef
          have hff : DefinablePred W_n.carrier fun ρ ↦
              Forces QP pointwiseEvalZFF (ρ 7)
                (fun i ↦ padEmpty 8 (envCons (ρ 7) (envCons (ρ 6) (envCons (ρ 5) (envCons (ρ 4)
                  (envCons (ρ 3) (envCons (ρ 2) (envCons (ρ 1) (fun _ ↦ ρ 0)))))))) (i + 1)) :=
            (hf.reindex (fun i ↦ match i with
              | 0 => 7 | 1 => 6 | 2 => 5 | 3 => 4 | 4 => 3 | 5 => 2 | 6 => 1 | _ => 0)).of_iff
              fun ρ _ ↦ iff_of_eq (congrArg (Forces QP pointwiseEvalZFF (ρ 7)) (funext fun i ↦ by
                match i with
                | 0 | 1 | 2 | 3 | 4 | 5 | 6 => simp [padEmpty]
                | _ + 7 => simp [padEmpty]))
          have hall := hcc.and (hv1.and (hv2.and (hv3.and (hv4.and (hv5.and (hv6.and hff))))))
          exact (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
            (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex hall))))))).of_iff fun ρ _ ↦ by
              constructor
              · rintro ⟨cc, hcc', v1, hv1', v2, hv2', v3, hv3', v4, hv4', v5, hv5', v6, hv6',
                    a, b, c, d, e, f, g, h⟩
                exact ⟨cc, hcc', a, v1, hv1', b, v2, hv2', c, v3, hv3', d, v4, hv4', e,
                  v5, hv5', f, v6, hv6', g, h⟩
              · rintro ⟨cc, hcc', a, v1, hv1', b, v2, hv2', c, v3, hv3', d, v4, hv4', e,
                    v5, hv5', f, v6, hv6', g, h⟩
                exact ⟨cc, hcc', v1, hv1', v2, hv2', v3, hv3', v4, hv4', v5, hv5', v6, hv6',
                  a, b, c, d, e, f, g, h⟩
        exact h1.of_iff fun ρ hρ ↦ by
          have heq : ∀ C, (fun i ↦ padEmpty 8
              (envCons (ρ 0) (envCons (check QP.one C) (envCons ck (envCons τ_d
                (envCons c0 (envCons c1 (envCons c2 fun _ ↦ cw))))))) (i + 1)) = envEval C :=
            fun C ↦ funext fun i ↦ by
              match i with
              | 0 | 1 | 2 | 3 | 4 | 5 | 6 => rfl
              | _ + 7 => rfl
          exact ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl,
              _, _, rfl, h⟩ ↦ by rwa [heq (ρ 1)] at h,
            fun h ↦ ⟨_, check_mem QP.one_mem (hρ 1), rfl, ck, hckm, rfl, τ_d, hτdm, rfl,
              c0, hc0m, rfl, c1, hc1m, rfl, c2, hc2m, rfl, cw, hcwm, rfl,
              by rwa [heq (ρ 1)]⟩⟩
      have hinter_eq : DefinablePred W_n.carrier fun ρ ↦
          ρ 0 ∩ tuples W_n.carrier c.X (zfNat k) = ρ 1 := by
        have h : DefinablePred W_n.carrier fun ρ ↦
            ∀ y ∈ W_n.carrier, (y ∈ ρ 0 ∧ y ∈ tuples W_n.carrier c.X (zfNat k)) ↔ y ∈ ρ 1 := by
          zfdef
        exact h.of_iff fun ρ hρ ↦ by
          constructor
          · intro hall; refine ZFSet.ext fun y ↦ ?_
            by_cases hy : y ∈ W_n.carrier
            · rw [ZFSet.mem_inter]; exact hall y hy
            · exact ⟨fun h' ↦ (hy (TransitiveModel.trans (hρ 0) (ZFSet.mem_inter.mp h').1)).elim,
                fun h' ↦ (hy (TransitiveModel.trans (hρ 1) h')).elim⟩
          · intro he y _; rw [← he, ZFSet.mem_inter]
      have hRel_body : DefinablePred W_n.carrier fun ρ ↦
          HasEval W_n.carrier (cantorRealsIn W_n.carrier) (zfNat k) (ρ 1) (ρ 0) ∧
          ρ 0 ∩ tuples W_n.carrier c.X (zfNat k) = ρ 2 ∧
          Forces QP pointwiseEvalZFF (ρ 3) (envEval (ρ 1)) :=
        (hhe.reindex (fun | 0 => 1 | 1 => 0 | i => i)).and
          ((hinter_eq.reindex (fun | 0 => 0 | 1 => 2 | i => i)).and
            (hf_sub.reindex (fun | 0 => 3 | 1 => 1 | i => i)))
      exact (DefinablePred.bex_const (TransitiveModel.trans (M := W_n.carrier))
        (powersetIn_mem hcb_m)
        (DefinablePred.bex_const (TransitiveModel.trans (M := W_n.carrier))
          (powersetIn_mem hT_c_m) hRel_body)).of_iff fun ρ _ ↦
        exists_congr fun C ↦ and_congr_right fun _ ↦
          exists_congr fun B ↦ and_congr_right fun _ ↦ by
            simp only [envCons_zero, envCons_succ]
    have hRel_ex : ∀ A ∈ positives W_n.carrier c.X (zfNat k), ∃ r ∈ QP.P, Rel A r := by
      intro A hA
      obtain ⟨hAb, hApos⟩ := mem_positives.mp hA
      obtain ⟨C, hCm, B, hBb, hEv, hBA⟩ :=
        exists_cantor_code_of_borel hXW hXsubW (Nat.succ_pos k') hAb
      have hEvX := hasEval_trace hXW hXsubW hEv
      rw [hBA] at hEvX
      obtain ⟨r, hrQ, hrall⟩ := hpos_q n k H hH C A hCm hEvX hApos
      have hBm : B ∈ W_n.carrier := by
        obtain ⟨_, _, E, hEm, _, _, _, _, _, hroot, hval⟩ := hEv
        exact hval ▸ apply_mem hEm (TransitiveModel.trans (dom_mem hEm) hroot)
      have hBsub : B ⊆ tuples W_n.carrier (cantorRealsIn W_n.carrier) (zfNat k) := by
        obtain ⟨_, _, E, hEm, _, _, _, _, hce, hroot, hval⟩ := hEv
        rw [← hval]
        rcases hce.node ∅ hroot with ⟨_, _, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
        · rw [hE]; exact ZFSet.sep_subset
        · rw [hE]; exact fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
        · rw [hE]; exact ZFSet.sep_subset
      exact ⟨r, hrQ, C, (mem_powersetIn hcb_m).mpr ⟨hCm, hEv.1⟩,
        B, (mem_powersetIn hT_c_m).mpr ⟨hBm, hBsub⟩, hEv, hBA, (hF_iff hrQ hCm hEv).mpr hrall⟩
    obtain ⟨e, hem, hef, heR⟩ := Singular.select_rel hpos_m QP.P_mem hRel_def hRel_ex
    refine ⟨e, hem, hef, fun A₁ hA₁ A₂ hA₂ hcomp ↦ ?_⟩
    obtain ⟨C₁, hC₁p, B₁, _, hEv₁, hB₁A, hF₁⟩ := heR A₁ (apply e A₁)
      (pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hA₁))
    obtain ⟨C₂, hC₂p, B₂, _, hEv₂, hB₂A, hF₂⟩ := heR A₂ (apply e A₂)
      (pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hA₂))
    have hC₁m := ((mem_powersetIn hcb_m).mp hC₁p).1
    have hC₂m := ((mem_powersetIn hcb_m).mp hC₂p).1
    have hr₁P := apply_mem_codomain hef hA₁
    have hr₂P := apply_mem_codomain hef hA₂
    obtain ⟨u, huP, hu₁, hu₂⟩ := hcomp
    obtain ⟨G₁, hG₁, huG₁, hproj⟩ := exists_generic_of_mem_quotient hπ hH huP
    have hr₁G₁ := hG₁.upward huG₁ ((mem_quotientCarrier (hπ := hπ) hH).mp hr₁P).1
      ((quotientPoset_le (hπ := hπ) hH).mp hu₁).1
    have hr₂G₁ := hG₁.upward huG₁ ((mem_quotientCarrier (hπ := hπ) hH).mp hr₂P).1
      ((quotientPoset_le (hπ := hπ) hH).mp hu₂).1
    have hev₁ := (hF_iff hr₁P hC₁m hEv₁).mp hF₁ G₁ hG₁ hr₁G₁ hproj
    have hev₂ := (hF_iff hr₂P hC₂m hEv₂).mp hF₂ G₁ hG₁ hr₂G₁ hproj
    have hEv₁X := hasEval_trace hXW hXsubW hEv₁
    have hEv₂X := hasEval_trace hXW hXsubW hEv₂
    rw [hB₁A] at hEv₁X; rw [hB₂A] at hEv₂X
    have hEvI_X := hasEval_pairInterCode hXW hC₁m hC₂m hEv₁X hEv₂X
    have hsub01 : W_n.carrier ⊆ (s.middle.extend Q hG₁).carrier := by
      have ⟨hK, hCE⟩ := quotient_generic_of_proj hπ hG₁
      have hsub := subset_genericExtension (quotientPoset P Q π hπ (projImage_generic hπ hG₁))
        hK.one_mem
      have hEq : W_n.carrier = (s.middle.extend P (projImage_generic hπ hG₁)).carrier := by
        have aux : ∀ {H' : Set ZFSet.{u}} (_hh : H' = H)
            (h1g : IsGeneric P H') (h2g : IsGeneric P H),
            (s.middle.extend P h2g).carrier = (s.middle.extend P h1g).carrier := by
          rintro _ rfl _ _; rfl
        exact aux hproj (projImage_generic hπ hG₁) hH
      exact fun x hx ↦ hCE ▸ hsub (hEq ▸ hx)
    obtain ⟨B₁', _, hEv₁'⟩ := hasEval_cantor_lift hsub01 hC₁m hEv₁
    obtain ⟨B₂', _, hEv₂'⟩ := hasEval_cantor_lift hsub01 hC₂m hEv₂
    have hpi_mem : pairInterCode W_n.carrier k C₁ C₂ ∈ W_n.carrier := by
      have hnc₁ : negCode C₁ ∈ W_n.carrier := negCode_mem hC₁m
      have hnc₂ : negCode C₂ ∈ W_n.carrier := negCode_mem hC₂m
      have h0m : zfNat.{u} 0 ∈ W_n.carrier :=
        TransitiveModel.trans (M := W_n.carrier) omega_mem (zfNat_mem_omega 0)
      unfold pairInterCode pairUnionCode
      refine negCode_mem (unionCode_mem k (pairSep_mem ?_ omega_mem (powersetIn_mem hcb_m)))
      zfdef
    have hpi_eq : pairInterCode W_n.carrier k C₁ C₂ =
        pairInterCode (s.middle.extend Q hG₁).carrier k C₁ C₂ := by
      let Wk := (s.middle.extend Q hG₁).carrier
      have hcb_wk : codeBase.{u} (zfNat k) ∈ Wk := hsub01 hcb_m
      have hnc₁_m : negCode C₁ ∈ W_n.carrier := negCode_mem hC₁m
      have hnc₂_m : negCode C₂ ∈ W_n.carrier := negCode_mem hC₂m
      have hnc₁_sub : negCode C₁ ⊆ codeBase (zfNat k) := (hasEval_negCode hXW hEv₁X).1
      have hnc₂_sub : negCode C₂ ⊆ codeBase (zfNat k) := (hasEval_negCode hXW hEv₂X).1
      classical
      have hF_app : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
          negCode C₁ ∈ V → negCode C₂ ∈ V → codeBase (zfNat k) ∈ V →
          ∀ m ∈ ZFSet.omega.{u},
            apply (ZFSet.pairSep (fun k' C ↦ (k' = zfNat 0 ∧ C = negCode C₁) ∨
              (k' ≠ zfNat 0 ∧ C = negCode C₂)) ZFSet.omega.{u}
              (powersetIn V (codeBase (zfNat k)))) m =
            (if m = zfNat 0 then negCode C₁ else negCode C₂) := by
        intro V _ h1V h2V hcbV m hm
        have hfn : IsFunction (ZFSet.pairSep (fun k' C ↦ (k' = zfNat 0 ∧ C = negCode C₁) ∨
            (k' ≠ zfNat 0 ∧ C = negCode C₂)) ZFSet.omega.{u}
            (powersetIn V (codeBase (zfNat k)))) :=
          ⟨fun _ hz ↦ let ⟨_, _, _, _, he, _⟩ := ZFSet.mem_pairSep.mp hz; ⟨_, _, he⟩,
           fun _ _ _ ha hb ↦ by
             rcases (Filling.pair_mem_pairSep.mp ha).2.2 with ⟨rfl, rfl⟩ | ⟨h1, rfl⟩ <;>
             rcases (Filling.pair_mem_pairSep.mp hb).2.2 with ⟨h2, rfl⟩ | ⟨h2, rfl⟩
             · rfl
             · exact (h2 rfl).elim
             · exact (h1 h2).elim
             · rfl⟩
        by_cases h0 : m = zfNat 0
        · subst h0; rw [ite_eq_left rfl]
          exact apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr
            ⟨hm, (mem_powersetIn hcbV).mpr ⟨h1V, hnc₁_sub⟩, .inl ⟨rfl, rfl⟩⟩)
        · rw [ite_eq_right h0]
          exact apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr
            ⟨hm, (mem_powersetIn hcbV).mpr ⟨h2V, hnc₂_sub⟩, .inr ⟨h0, rfl⟩⟩)
      have hF_app' := fun (V : Set ZFSet.{u}) [TransitiveModel V] h1V h2V hcbV m hm ↦ by
        simpa only [negCode] using hF_app V h1V h2V hcbV m hm
      unfold pairInterCode pairUnionCode unionCode negCode
      refine congrArg (fun S ↦ insert (ZFSet.pair ∅ (zfNat 0)) (shiftRel (zfNat 0)
        (insert (ZFSet.pair ∅ (zfNat 1)) S))) (ZFSet.ext fun w ↦ ?_)
      simp only [ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦
        exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
      rw [hF_app' W_n.carrier hnc₁_m hnc₂_m hcb_m m hm,
          hF_app' Wk (hsub01 hnc₁_m) (hsub01 hnc₂_m) hcb_wk m hm]
    have hevI : evalCodeOn (s.middle.extend Q hG₁).carrier k (pairInterCode W_n.carrier k C₁ C₂)
        (dropFirst n k (val G₁ (iterZName S (n + k)))) := by
      rw [hpi_eq]
      exact (evalCodeOn_pairInterCode (W := (s.middle.extend Q hG₁).carrier)
        (hsub01 hC₁m) (hsub01 hC₂m) hEv₁' hEv₂').mpr ⟨hev₁, hev₂⟩
    by_contra hnp
    exact hnonpos n k H hH (pairInterCode W_n.carrier k C₁ C₂) (A₁ ∩ A₂)
      hpi_mem hEvI_X hnp G₁ hG₁ hproj hevI

end TopologyByExample.Forcing.CaptureWideModels
