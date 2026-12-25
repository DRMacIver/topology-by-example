/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.DirectSystem
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Examples.SuslinNSVModel
public import TopologyByExample.Forcing.Universe.Properties

/-!
# `ω₂` closure and transfer theorems for coherent direct limits

Built natively on `DirectSystem.lean` and `Bookkeeping.lean`:
- `ccc_of_omega2` and `aleph1_of_omega2`.
- `subset_at_stage` and `omega_fun_at_stage`.
- `localizes_of_omega2`, `sections_of_omega2`, `appears_family_omega2`,
  `not_bounding_omega2`, `not_splitting_omega2`, and `qset_omega2`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading.DirectSystem

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {δ T A : ZFSet.{u}}
variable (S : DirectSystem M δ)
include S

/-- When `δ = ω₂` and every stage is ccc, the direct limit is ccc. -/
theorem ccc_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi)) :
    HasCCC M.carrier S.poset := by
  intro A hA hanti; by_contra hunc
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  obtain ⟨inj, hinjM, hinj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  let B := ran inj
  have hBm : B ∈ M.carrier := ran_mem hinjM
  have hBA : B ⊆ A := fun _ hb ↦
    let ⟨_, hα⟩ := mem_ran.mp hb; (ZFSet.pair_mem_prod.mp (hinj.1.1 hα)).2
  have hBanti : S.poset.IsAntichain B :=
    ⟨hBA.trans hanti.1, fun x hx y hy hne hc ↦ hanti.2 x (hBA hx) y (hBA hy) hne hc⟩
  have hB1 : HasInjectionIn M.carrier B (aleph1In M.carrier) :=
    hasInjectionIn_of_hasSurjectionIn hBm aleph1In_mem
      ⟨inj, hinjM, ⟨fun z hz ↦ by
          obtain ⟨α, hα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hinj.1.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, hinj.1.2⟩,
        fun b hb ↦ let ⟨α, hα⟩ := mem_ran.mp hb
          ⟨α, (ZFSet.pair_mem_prod.mp (hinj.1.1 hα)).1, hα⟩⟩
  let Idx := ZFSet.sep (fun i ↦ ∃ p ∈ S.pool, ZFSet.pair i p ∈ B) δ
  have hpool : S.pool ∈ M.carrier := sUnion_mem (ran_mem S.P_fn_mem)
  have hIdxM : Idx ∈ M.carrier := sep_mem_of_definable
    (def1_spec3 (Q := fun _ _ i pl b ↦ ∃ p ∈ pl, ZFSet.pair i p ∈ b)
      (by uform_auto) hpool hBm) S.δ_mem
  have hIdxSmall : HasInjectionIn M.carrier Idx (aleph1In M.carrier) := by
    have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
        ρ 1 ∈ ρ 2 ∧ ∃ p ∈ ρ 3, ρ 1 = ZFSet.pair (ρ 0) p := by uform_auto
    have hdef : Definable2 M.carrier fun i z ↦ z ∈ B ∧ ∃ p ∈ S.pool, z = ZFSet.pair i p :=
      ((((uniform_toDefinablePred hu M.carrier).reindex
        fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0).spec hpool).spec hBm).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    obtain ⟨sel, hselM, hselF, hselR⟩ := exists_selector_of_definable hIdxM hBm hdef
      fun i hi ↦ let ⟨_, p, hp, hm⟩ := ZFSet.mem_sep.mp hi; ⟨ZFSet.pair i p, hm, hm, p, hp, rfl⟩
    refine hasInjectionIn_trans hIdxM hBm aleph1In_mem ⟨sel, hselM,
      isInjection_of_apply_inj hselF fun i₁ hi₁ i₂ hi₂ heq ↦ ?_⟩ hB1
    obtain ⟨-, p₁, -, h1⟩ := hselR i₁ hi₁; obtain ⟨-, p₂, -, h2⟩ := hselR i₂ hi₂
    exact (ZFSet.pair_inj.mp (h1.symm.trans (heq.trans h2))).1
  obtain ⟨γ, hγ, hbound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hIdxM (hδ ▸ ZFSet.sep_subset) hIdxSmall
  have hγδ : γ ∈ δ := hδ.symm ▸ hγ
  have hle_γ : ∀ i ∈ Idx, i ⊆ γ := fun i hi ↦ (isOrdinal_aleph2In.mem hγ).isTransitive i (hbound hi)
  have huR : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∃ i ∈ ρ 2, ∃ p ∈ apply (ρ 3) i, i ⊆ ρ 5 ∧ ρ 0 = ZFSet.pair i p ∧
        ρ 1 = apply (apply (ρ 4) (ZFSet.pair i (ρ 5))) p := by uform_auto
  let R (z q : ZFSet.{u}) := ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i, i ⊆ γ ∧ z = ZFSet.pair i p ∧
    q = apply (apply S.emb_fn (ZFSet.pair i γ)) p
  have hRdef : Definable2 M.carrier R :=
    (((((uniform_toDefinablePred huR M.carrier).reindex
      fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | 4 => 1 | _ => 0).spec (hT S.δ_mem hγδ)).spec
      S.emb_fn_mem).spec S.P_fn_mem |>.spec S.δ_mem).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ, R]
  obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable hBm (S.stage γ hγδ).P_mem hRdef
    fun z hz ↦ by
      obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp (hBanti.1 hz)
      have hp_pool : p ∈ S.pool := ZFSet.mem_sUnion.mpr ⟨(S.stage i hi).P,
        mem_ran.mpr ⟨i, by
          rw [← S.apply_P i hi]; exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi)⟩, hp⟩
      have hiγ : i ⊆ γ := hle_γ i (ZFSet.mem_sep.mpr ⟨hi, p, hp_pool, hz⟩)
      exact ⟨_, (S.emb i hi γ hγδ hiγ).apply_mem_P hp, i, hi, p, by rwa [S.apply_P i hi], hiγ, rfl,
        by rw [S.apply_emb i hi γ hγδ hiγ]⟩
  have hran_anti : (S.stage γ hγδ).IsAntichain (ran f) :=
    ⟨fun _ hq ↦ let ⟨_, ha⟩ := mem_ran.mp hq; (ZFSet.pair_mem_prod.mp (hff.1 ha)).2,
      fun q₁ hq₁ q₂ hq₂ hne hcmp ↦ by
        obtain ⟨a₁, ha₁⟩ := mem_ran.mp hq₁; obtain ⟨a₂, ha₂⟩ := mem_ran.mp hq₂
        have ha₁B := (ZFSet.pair_mem_prod.mp (hff.1 ha₁)).1
        have ha₂B := (ZFSet.pair_mem_prod.mp (hff.1 ha₂)).1
        obtain ⟨i₁, hi₁, p₁, hp₁, hi₁γ, rfl, hq₁e⟩ := hfR a₁ ha₁B
        obtain ⟨i₂, hi₂, p₂, hp₂, hi₂γ, rfl, hq₂e⟩ := hfR a₂ ha₂B
        rw [S.apply_P i₁ hi₁] at hp₁; rw [S.apply_P i₂ hi₂] at hp₂
        rw [S.apply_emb i₁ hi₁ γ hγδ hi₁γ] at hq₁e; rw [S.apply_emb i₂ hi₂ γ hγδ hi₂γ] at hq₂e
        have he1 := (apply_eq_of_mem (isFunction_of_isFunc hff) ha₁).symm.trans hq₁e
        have he2 := (apply_eq_of_mem (isFunction_of_isFunc hff) ha₂).symm.trans hq₂e
        exact hBanti.2 _ ha₁B _ ha₂B (fun he ↦ hne ((apply_eq_of_mem (isFunction_of_isFunc hff)
          ha₁).symm.trans (he ▸ apply_eq_of_mem (isFunction_of_isFunc hff) ha₂)))
          ((S.compat_iff_at hi₁ hp₁ hi₂ hp₂ hγδ hi₁γ hi₂γ).mpr (he1 ▸ he2 ▸ hcmp))⟩
  have hfinj : IsInjection B (ran f) f :=
    isInjection_of_apply_inj
      ⟨fun z hz ↦ by
          obtain ⟨a, ha, _, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩, hff.2⟩
      fun a₁ ha₁ a₂ ha₂ heq ↦ by_contra fun hne ↦ by
        obtain ⟨i₁, hi₁, p₁, hp₁, hi₁γ, rfl, hq₁⟩ := hfR a₁ ha₁
        obtain ⟨i₂, hi₂, p₂, hp₂, hi₂γ, rfl, hq₂⟩ := hfR a₂ ha₂
        rw [S.apply_P i₁ hi₁] at hp₁; rw [S.apply_P i₂ hi₂] at hp₂
        rw [S.apply_emb i₁ hi₁ γ hγδ hi₁γ] at hq₁; rw [S.apply_emb i₂ hi₂ γ hγδ hi₂γ] at hq₂
        exact hBanti.2 _ ha₁ _ ha₂ hne ((S.compat_iff_at hi₁ hp₁ hi₂ hp₂ hγδ hi₁γ hi₂γ).mpr
          (by rw [← hq₁, ← hq₂, heq]; exact .refl (apply_mem_codomain hff ha₂)))
  exact not_isCountableIn_aleph1In (M := M.carrier) (hasInjectionIn_trans aleph1In_mem hBm omega_mem
    ⟨inj, hinjM, ⟨fun z hz ↦ by
        obtain ⟨α, hα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hinj.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, hinj.1.2⟩,
      fun x₁ hx₁ x₂ hx₂ y hy ↦ hinj.2 x₁ hx₁ x₂ hx₂ y (hBA hy)⟩
    (hasInjectionIn_trans hBm (ran_mem hfm) omega_mem ⟨f, hfm, hfinj⟩
      (hccc γ hγδ (ran f) (ran_mem hfm) hran_anti)))

/-- When `δ = ω₂` and every stage is ccc, the direct limit preserves `ω₁`. -/
theorem aleph1_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) :
    aleph1In (M.extend S.poset hG).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M S.poset (S.ccc_of_omega2 hδ hccc) hG

/-- When `δ = ω₂` and every stage is ccc, every subset `A ⊆ T` in `M[G]` of an
`ℵ₁`-sized ground set `T` already belongs to some earlier stage `M[G_γ]`. -/
theorem subset_at_stage (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hT : T ∈ M.carrier) (hTsmall : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hA : A ∈ (M.extend S.poset hG).carrier) (hAT : A ⊆ T) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      A ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  have hc := S.ccc_of_omega2 hδ hccc
  obtain ⟨a, ha, rfl⟩ := wide_catalog_read hc hG hT hA hAT
  have hsup_small := wideCatalog_support_small S.carrier_mem hT hTsmall ha
  obtain ⟨ham, haf⟩ := (mem_funsIn hT (ctbl_mem S.carrier_mem)).mp ha
  have hsup_sub : ZFSet.sUnion (ran a) ⊆ S.carrier := fun _ hz ↦ by
    obtain ⟨C, hC, hzC⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_ctbl S.carrier_mem).mp
      (ZFSet.pair_mem_prod.mp (haf.1 (mem_ran.mp hC).choose_spec)).2).2.1 hzC
  have hpool := sUnion_mem (ran_mem S.P_fn_mem)
  have hsupm := sUnion_mem (ran_mem ham)
  let Idx := ZFSet.sep (fun i ↦ ∃ p ∈ S.pool, ZFSet.pair i p ∈ ZFSet.sUnion (ran a)) δ
  have hIdxM : Idx ∈ M.carrier := sep_mem_of_definable
    (def1_spec3 (Q := fun _ _ i pl b ↦ ∃ p ∈ pl, ZFSet.pair i p ∈ b)
      (by uform_auto) hpool hsupm) S.δ_mem
  have hIdxSmall : HasInjectionIn M.carrier Idx (aleph1In M.carrier) := by
    have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
        ρ 1 ∈ ρ 2 ∧ ∃ p ∈ ρ 3, ρ 1 = ZFSet.pair (ρ 0) p := by uform_auto
    have hdef : Definable2 M.carrier fun i z ↦
        z ∈ ZFSet.sUnion (ran a) ∧ ∃ p ∈ S.pool, z = ZFSet.pair i p :=
      ((((uniform_toDefinablePred hu M.carrier).reindex
        fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0).spec hpool).spec hsupm).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ, pool]
    obtain ⟨sel, hselM, hselF, hselR⟩ := exists_selector_of_definable hIdxM hsupm hdef
      fun i hi ↦ let ⟨_, p, hp, hm⟩ := ZFSet.mem_sep.mp hi; ⟨ZFSet.pair i p, hm, hm, p, hp, rfl⟩
    refine hasInjectionIn_trans hIdxM hsupm aleph1In_mem ⟨sel, hselM,
      isInjection_of_apply_inj hselF fun i₁ hi₁ i₂ hi₂ heq ↦ ?_⟩ hsup_small
    obtain ⟨-, p₁, -, h1⟩ := hselR i₁ hi₁; obtain ⟨-, p₂, -, h2⟩ := hselR i₂ hi₂
    exact (ZFSet.pair_inj.mp (h1.symm.trans (heq.trans h2))).1
  obtain ⟨γ, hγ, hbound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hIdxM (hδ ▸ ZFSet.sep_subset) hIdxSmall
  have hγδ : γ ∈ δ := hδ.symm ▸ hγ
  have hle_γ : ∀ i ∈ Idx, i ⊆ γ := fun i hi ↦ (isOrdinal_aleph2In.mem hγ).isTransitive i (hbound hi)
  let Wγ := (M.extend (S.stage γ hγδ) (S.stage_generic γ hγδ hG)).carrier
  have hsubγ := subset_genericExtension (S.stage γ hγδ) (S.stage_generic γ hγδ hG).one_mem
  have hGγm := genericSet_mem_genericExtension (S.stage γ hγδ) (S.stage_generic γ hγδ hG).toIsFilter
  have hmem_idx : ∀ z ∈ ZFSet.sUnion (ran a),
      ∃ i, ∃ hi : i ∈ δ, ∃ p ∈ (S.stage i hi).P, z = ZFSet.pair i p ∧ i ⊆ γ := fun _ hz ↦ by
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp (hsup_sub hz)
    refine ⟨i, hi, p, hp, rfl, hle_γ i (ZFSet.mem_sep.mpr ⟨hi, p, ZFSet.mem_sUnion.mpr
      ⟨(S.stage i hi).P, mem_ran.mpr ⟨i, by
          rw [← S.apply_P i hi]; exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi)⟩,
        hp⟩, hz⟩)⟩
  refine ⟨γ, hγδ, ?_⟩
  have heq : wideDecoded T a G =
      ZFSet.sep (fun t ↦ ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i, ZFSet.pair i p ∈ apply a t ∧
        ∃ q ∈ genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G),
          ZFSet.pair p q ∈ apply S.emb_fn (ZFSet.pair i γ)) T := by
    ext t; rw [mem_wideDecoded, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    have hat : apply a t ∈ ran a := mem_ran.mpr ⟨t, pair_apply_mem (isFunction_of_isFunc haf)
      ((dom_eq_of_isFunc haf).symm ▸ ht)⟩
    constructor
    · rintro ⟨z, hzG, hza⟩
      obtain ⟨i, hi, p, hp, rfl, hiγ⟩ := hmem_idx z (ZFSet.mem_sUnion.mpr ⟨apply a t, hat, hza⟩)
      have hqG : apply (S.emb i hi γ hγδ hiγ).fn p ∈ S.stageFilter γ hγδ G := by
        have := (S.mem_stageFilter_iff i hi hG hp).mpr hzG
        rw [← S.stage_generic_mono i hi γ hγδ hiγ hG] at this; exact this.2
      exact ⟨i, hi, p, by rwa [S.apply_P i hi], hza, _,
        (mem_genericSet (S.stage_generic γ hγδ hG).subset).mpr hqG,
        by rw [S.apply_emb i hi γ hγδ hiγ]; exact (S.emb i hi γ hγδ hiγ).graph_pair hp⟩
    · rintro ⟨i, hi, p, hp, hza, q, hqG, hpair⟩
      rw [S.apply_P i hi] at hp
      obtain ⟨_, _, _, _, he, hiγ⟩ := hmem_idx (ZFSet.pair i p)
        (ZFSet.mem_sUnion.mpr ⟨apply a t, hat, hza⟩)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [S.apply_emb i hi γ hγδ hiγ] at hpair
      have hqeq := (apply_eq_of_mem (isFunction_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc) hpair).symm
      subst hqeq
      have hpi : p ∈ S.stageFilter i hi G := by
        rw [← S.stage_generic_mono i hi γ hγδ hiγ hG]
        exact ⟨hp, (mem_genericSet (S.stage_generic γ hγδ hG).subset).mp hqG⟩
      exact ⟨ZFSet.pair i p, (S.mem_stageFilter_iff i hi hG hp).mp hpi, hza⟩
  rw [heq]
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∃ i ∈ ρ 1, ∃ p ∈ apply (ρ 2) i, ZFSet.pair i p ∈ apply (ρ 3) (ρ 0) ∧
        ∃ q ∈ ρ 4, ZFSet.pair p q ∈ apply (ρ 5) (ZFSet.pair i (ρ 6)) := by uform_auto
  let := transitiveModel_genericExtension (S.stage_generic γ hγδ hG)
  exact sep_mem_of_definable (M := Wγ)
    ((((((((uniform_toDefinablePred hu Wγ).reindex
      fun | 0 => 6 | 1 => 5 | 2 => 4 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 0).spec
      (hsubγ (TransitiveModel.trans S.δ_mem hγδ))).spec (hsubγ S.emb_fn_mem)).spec hGγm).spec
      (hsubγ ham)).spec (hsubγ S.P_fn_mem)).spec (hsubγ S.δ_mem) |>.of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]) (hsubγ hT)

/-- Every function `f : ω → ω` in `M[G]` belongs to some earlier stage `M[G_γ]`. -/
theorem omega_fun_at_stage (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) {f : ZFSet.{u}}
    (hf : f ∈ omegaFunsIn (M.extend S.poset hG).carrier) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      f ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  obtain ⟨hfm, hfunc⟩ := mem_omegaFunsIn.mp hf
  have hsp : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier := prod_mem omega_mem omega_mem
  obtain ⟨γ, hγ, hfγ⟩ := S.subset_at_stage hδ hccc hG hsp
    (hasInjectionIn_trans hsp omega_mem aleph1In_mem
      (isCountableIn_prod omega_mem omega_mem
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h))
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hfm hfunc.1
  exact ⟨γ, hγ, mem_omegaFunsIn.mpr ⟨hfγ, hfunc⟩⟩

/-- General `ω₂` localization transfer from stages to `M[G]`. -/
theorem localizes_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) {P : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hstage : ∀ γ (hγ : γ ∈ δ) F, F ∈ M.carrier →
      HasInjectionIn M.carrier F (aleph1In M.carrier) →
      ∀ f ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
        f ⊆ F → P (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier F f)
    (hmono : ∀ γ (hγ : γ ∈ δ) F f,
      P (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier F f →
      P (M.extend S.poset hG).carrier F f)
    {F f : ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFsmall : HasInjectionIn M.carrier F (aleph1In M.carrier))
    (hf : f ∈ (M.extend S.poset hG).carrier) (hfF : f ⊆ F) :
    P (M.extend S.poset hG).carrier F f :=
  let ⟨γ, hγ, hfγ⟩ := S.subset_at_stage hδ hccc hG hF hFsmall hf hfF
  hmono γ hγ F f (hstage γ hγ F hF hFsmall f hfγ hfF)

/-- General `ω₂` section transfer from stages to `M[G]`. -/
theorem sections_of_omega2 (hG : IsGeneric S.poset G)
    {B HasSec : Set ZFSet.{u} → ZFSet.{u} → Prop}
    (hsec : ∀ i (hi : i ∈ δ) A,
      B (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier A →
      HasSec (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier A)
    (hmono : ∀ i (hi : i ∈ δ) A,
      HasSec (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier A →
      HasSec (M.extend S.poset hG).carrier A)
    (hstage : ∀ A, B (M.extend S.poset hG).carrier A →
      ∃ i, ∃ hi : i ∈ δ, B (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier A)
    {A : ZFSet.{u}} (hA : B (M.extend S.poset hG).carrier A) :
    HasSec (M.extend S.poset hG).carrier A :=
  let ⟨i, hi, hAi⟩ := hstage A hA; hmono i hi A (hsec i hi A hAi)

/-- Every `ℵ₁`-sized family of subsets of an `ℵ₁`-sized ground set `T` in `M[G]`
lies in a single earlier stage `M[G_γ]`. -/
theorem appears_family_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) (hT : T ∈ M.carrier)
    (hTsmall : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hA : A ∈ (M.extend S.poset hG).carrier) (hs : ∀ x ∈ A, x ⊆ T)
    (ha : HasInjectionIn (M.extend S.poset hG).carrier A (aleph1In (M.extend S.poset hG).carrier)) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      ∀ x ∈ A, x ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  let W := (M.extend S.poset hG).carrier
  rw [S.aleph1_of_omega2 hδ hccc hG] at ha
  have hg := subset_genericExtension S.poset hG.one_mem
  obtain ⟨f, hfm, hfinj⟩ := ha
  let E := ZFSet.sep (fun z ↦ ∃ j ∈ aleph1In M.carrier, ∃ t ∈ T, ∃ x ∈ A,
      z = ZFSet.pair j t ∧ ZFSet.pair x j ∈ f ∧ t ∈ x) (ZFSet.prod (aleph1In M.carrier) T)
  have huE : TreePoset.Uniform.{u} fun _ _ ρ ↦ ∃ j ∈ ρ 1, ∃ t ∈ ρ 2, ∃ x ∈ ρ 3,
      ρ 0 = ZFSet.pair j t ∧ ZFSet.pair x j ∈ ρ 4 ∧ t ∈ x := by uform_auto
  have hEm : E ∈ W := sep_mem_of_definable (M := W)
    (((((uniform_toDefinablePred huE W).reindex
      fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0).spec hfm).spec hA).spec
      (hg hT) |>.spec (hg aleph1In_mem) |>.of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ])
    (prod_mem (hg aleph1In_mem) (hg hT))
  have hp := hasInjectionIn_trans (prod_mem aleph1In_mem hT) (prod_mem aleph1In_mem aleph1In_mem)
    aleph1In_mem (hasInjectionIn_prod_map aleph1In_mem hT aleph1In_mem aleph1In_mem
      (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h) hTsmall)
    (hasInjectionIn_card_prod_self aleph1In_mem (isCardinalIn_alephNatIn 1)
      (omega_subset_alephNatIn 1))
  obtain ⟨γ, hγ, hEγ⟩ :=
    S.subset_at_stage hδ hccc hG (prod_mem aleph1In_mem hT) hp hEm ZFSet.sep_subset
  let Wγ := (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier
  have hsubγ := subset_genericExtension (S.stage γ hγ) (S.stage_generic γ hγ hG).one_mem
  refine ⟨γ, hγ, fun x hx ↦ ?_⟩
  let j := apply f x
  have hj : j ∈ aleph1In M.carrier := apply_mem_codomain hfinj.1 hx
  have hxeq : x = ZFSet.sep (fun t ↦ ZFSet.pair j t ∈ E) T := ZFSet.ext fun t ↦ by
    rw [ZFSet.mem_sep]
    exact ⟨fun ht ↦ ⟨hs x hx ht, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hs x hx ht⟩,
        j, hj, t, hs x hx ht, x, hx, rfl,
        pair_apply_mem (isFunction_of_isFunc hfinj.1) ((dom_eq_of_isFunc hfinj.1).symm ▸ hx), ht⟩⟩,
      fun ⟨_, hm⟩ ↦ by
        obtain ⟨-, _, _, _, _, x', hx', heq, hfx', htx'⟩ := ZFSet.mem_sep.mp hm
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        rwa [← hfinj.apply_inj hx' hx (apply_eq_of_mem (isFunction_of_isFunc hfinj.1) hfx')]⟩
  rw [hxeq]
  exact sep_mem_of_definable (M := Wγ)
    (def1_spec3 (Q := fun _ _ t j' e ↦ ZFSet.pair j' t ∈ e) (by uform_auto)
      (hsubγ (trans aleph1In_mem hj)) hEγ) (hsubγ hT)

/-- If every stage `γ ∈ ω₂` is followed by a dominating real, then `𝔟 > ℵ₁`. -/
theorem not_bounding_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hdom : ∀ γ (hγ : γ ∈ δ), ∃ g ∈ omegaFunsIn (M.extend S.poset hG).carrier,
      ∀ x ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
        EventuallyLe x g) :
    ¬ BoundingNumberEqAleph1In (M.extend S.poset hG).carrier := by
  rintro ⟨A, hA, ha, hsub, hu⟩
  have hsp : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier := prod_mem omega_mem omega_mem
  obtain ⟨γ, hγ, hh⟩ := S.appears_family_omega2 hδ hccc hG hsp
    (hasInjectionIn_trans hsp omega_mem aleph1In_mem
      (isCountableIn_prod omega_mem omega_mem
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h))
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hA
    (fun _ h ↦ (mem_omegaFunsIn.mp (hsub h)).2.1) ha
  obtain ⟨g, hg, hd⟩ := hdom γ hγ
  obtain ⟨x, hx, hn⟩ := hu _ hg
  exact hn (hd x (mem_omegaFunsIn.mpr ⟨hh x hx, (mem_omegaFunsIn.mp (hsub hx)).2⟩))

/-- If every stage `γ ∈ ω₂` has an infinite `Y ⊆ ω` left unsplit by `M[G_γ]`, then `𝔰 > ℵ₁`. -/
theorem not_splitting_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hunsplit : ∀ γ (hγ : γ ∈ δ), ∃ Y ∈ (M.extend S.poset hG).carrier, IsInfiniteSubOmega Y ∧
      ∀ B ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
        ¬ (IsInfiniteSubOmega (Y ∩ B) ∧ IsInfiniteSubOmega (Y \ B))) :
    ¬ SplittingNumberEqAleph1In (M.extend S.poset hG).carrier := by
  rintro ⟨A, hA, hs, ha, hu⟩
  obtain ⟨γ, hγ, hh⟩ := S.appears_family_omega2 hδ hccc hG omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hA (fun _ h ↦ (hs _ h).1) ha
  obtain ⟨Y, hY, hinf, hn⟩ := hunsplit γ hγ
  obtain ⟨x, hx, h⟩ := hu Y ((mem_powersetIn omega_mem).mpr ⟨hY, hinf.1⟩) hinf
  exact hn x (hh _ hx) h

/-- General `ω₂` Q-set endpoint lifting an `ω₁`-coding principle from `N ⊆ M` to `M[G]`. -/
theorem qset_omega2 {N : Set ZFSet.{u}} [TransitiveModel N]
    {Codes : ZFSet.{u} → ZFSet.{u} → Prop}
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) (hNM : N ⊆ M.carrier) (h₁ : aleph1In M.carrier = aleph1In N)
    (hbuild : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], N ⊆ W → aleph1In W = aleph1In N →
      (∀ Y ∈ W, Y ⊆ aleph1In N → ∃ U, Codes Y U ∧
        ∃ L ∈ W, IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A) → ExistsQSetIn W)
    (hcode : ∀ Y ∈ (M.extend S.poset hG).carrier, Y ⊆ aleph1In N → ∃ U, Codes Y U ∧
      ∃ L ∈ (M.extend S.poset hG).carrier,
        IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A) :
    ExistsQSetIn (M.extend S.poset hG).carrier :=
  hbuild (M.extend S.poset hG).carrier (hNM.trans (subset_genericExtension S.poset hG.one_mem))
    ((S.aleph1_of_omega2 hδ hccc hG).trans h₁) hcode

end TopologyByExample.Forcing.Boolean.Reading.DirectSystem
