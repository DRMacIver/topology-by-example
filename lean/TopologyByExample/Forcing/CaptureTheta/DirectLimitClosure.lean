/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.DirectLimit
public import TopologyByExample.Forcing.CaptureWideModels.WideCalendar
public import TopologyByExample.Forcing.CaptureFrame.Localization
public import TopologyByExample.Forcing.CreatureQSet.Class
public import TopologyByExample.Forcing.Layer016

/-!
# Uncountable-cofinality closure for `DirectSystem` at `δ = ω₂`

Building on `CaptureTheta/DirectLimit.lean` and `CaptureWideModels/WideCalendar.lean`,
we prove that when `δ = aleph2In M.carrier` and every stage `S.stage i hi` satisfies
`HasCCC M.carrier`, the direct limit `S.poset` inherits all key properties from
its earlier stages:

1. `stage_generic`, `stage_generic_mono`, `stage_ext_sub`: pulled-back generics
   `G_i := (S.stageEmbed i hi).preimage G` are coherent and sit inside `M[G]`.
2. `aleph1_of_omega2`: `S.poset` preserves `ω₁`.
3. `subset_at_stage`: every subset `A ⊆ T` in `M[G]` of any ground set
   `T ∈ M.carrier` with `HasInjectionIn M.carrier T (aleph1In M.carrier)`
   already belongs to `M[G_γ]` for some `γ ∈ ω₂` (and for all larger `j ∈ ω₂`).
4. `omega_fun_at_stage`: every `f : ω → ω` in `M[G]` already belongs to
   `M[G_γ]` for some `γ ∈ ω₂`.
5. `localizes_of_omega2`: `LocalizesIn` transfers directly from stages to `M[G]`.
6. `sections_of_omega2`: `CaptureTraces.Sections` transfers directly from
   stages to `M[G]` once every Borel set lies in an earlier stage.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWideModels
open CaptureIteration CaptureIteration.Plan
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {δ i j γ T A X : ZFSet.{u}}

namespace DirectSystem

variable (S : DirectSystem M δ)
include S

/-- Pulled-back filter at stage `i ∈ δ`. -/
def stageFilter (i : ZFSet.{u}) (hi : i ∈ δ) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  (S.stageEmbed i hi).preimage G

/-- Pulled-back filter at stage `i ∈ δ` is generic for `S.stage i hi`. -/
theorem stage_generic (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G) :
    IsGeneric (S.stage i hi) (S.stageFilter i hi G) :=
  (S.stageEmbed i hi).preimage_isGeneric hG

/-- Helper: `S.stageEmbed i hi` maps `p` to a condition order-equivalent to
`ZFSet.pair i p`. -/
theorem stageEmbed_equiv_pair (i : ZFSet.{u}) (hi : i ∈ δ) {p : ZFSet.{u}}
    (hp : p ∈ (S.stage i hi).P) :
    S.poset.Le (apply (S.stageEmbed i hi).fn p) (ZFSet.pair i p) ∧
    S.poset.Le (ZFSet.pair i p) (apply (S.stageEmbed i hi).fn p) := by
  let P := S.stage i hi
  by_cases h1 : p = P.one
  · subst h1
    rw [(S.stageEmbed i hi).map_one]
    have h0i : (∅ : ZFSet.{u}) ⊆ i := ZFSet.empty_subset i
    refine ⟨S.poset_le.mpr ⟨S.poset.one_mem_P,
        S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩,
        ∅, S.zero_mem, _, (S.stage ∅ S.zero_mem).one_mem_P,
        i, hi, P.one, P.one_mem_P, rfl, rfl, i, hi, h0i, fun _ h ↦ h, ?_⟩,
      S.poset.le_one _ (S.mem_carrier.mpr ⟨i, hi, P.one, P.one_mem_P, rfl⟩)⟩
    rw [(S.emb ∅ S.zero_mem i hi h0i).map_one, S.emb_refl i hi P.one P.one_mem_P]
    exact P.le_refl P.one P.one_mem_P
  · have hgp := pair_apply_mem (isFunction_of_isFunc (S.stageEmbed i hi).isFunc)
      ((dom_eq_of_isFunc (S.stageEmbed i hi).isFunc).symm ▸ hp)
    have hne : apply (S.stageEmbed i hi).fn p = ZFSet.pair i p := by
      rcases (Filling.pair_mem_pairSep.mp hgp).2.2 with ⟨he, _⟩ | ⟨_, hz⟩
      · exact (h1 he).elim
      · exact hz
    rw [hne]
    exact ⟨S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩),
      S.poset.le_refl _ (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩)⟩

/-- Membership in `stageFilter i hi G` equals membership of `ZFSet.pair i p` in `G`. -/
theorem mem_stageFilter_iff (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G)
    {p : ZFSet.{u}} (hp : p ∈ (S.stage i hi).P) :
    p ∈ S.stageFilter i hi G ↔ ZFSet.pair i p ∈ G := by
  have heq := S.stageEmbed_equiv_pair i hi hp
  constructor
  · rintro ⟨_, hpG⟩
    exact hG.upward hpG (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩) heq.1
  · intro hpG
    exact ⟨hp, hG.upward hpG ((S.stageEmbed i hi).apply_mem_P hp) heq.2⟩

/-- Pulled-back generics are coherent along transition embeddings `i ⊆ j`. -/
theorem stage_generic_mono (i : ZFSet.{u}) (hi : i ∈ δ) (j : ZFSet.{u}) (hj : j ∈ δ)
    (hij : i ⊆ j) (hG : IsGeneric S.poset G) :
    (S.emb i hi j hj hij).preimage (S.stageFilter j hj G) = S.stageFilter i hi G := by
  ext p
  simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hp, hmem⟩
    rw [S.mem_stageFilter_iff j hj hG ((S.emb i hi j hj hij).apply_mem_P hp)] at hmem
    rw [S.mem_stageFilter_iff i hi hG hp]
    refine hG.upward hmem (S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩) ?_
    refine S.poset_le.mpr ⟨S.mem_carrier.mpr ⟨j, hj, _,
        (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩,
      S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
      j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp,
      i, hi, p, hp, rfl, rfl, j, hj, fun _ h ↦ h, hij, ?_⟩
    rw [S.emb_refl j hj _ ((S.emb i hi j hj hij).apply_mem_P hp)]
    exact (S.stage j hj).le_refl _ ((S.emb i hi j hj hij).apply_mem_P hp)
  · intro hmem
    have hp : p ∈ (S.stage i hi).P := hmem.1
    rw [S.mem_stageFilter_iff i hi hG hp] at hmem
    refine ⟨hp, (S.mem_stageFilter_iff j hj hG ((S.emb i hi j hj hij).apply_mem_P hp)).mpr ?_⟩
    refine hG.upward hmem (S.mem_carrier.mpr ⟨j, hj, _,
        (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩) ?_
    refine S.poset_le.mpr ⟨S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩,
      S.mem_carrier.mpr ⟨j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp, rfl⟩,
      i, hi, p, hp, j, hj, _, (S.emb i hi j hj hij).apply_mem_P hp,
      rfl, rfl, j, hj, hij, fun _ h ↦ h, ?_⟩
    rw [S.emb_refl j hj _ ((S.emb i hi j hj hij).apply_mem_P hp)]
    exact (S.stage j hj).le_refl _ ((S.emb i hi j hj hij).apply_mem_P hp)

/-- Every stage generic extension sits inside the direct-limit extension. -/
theorem stage_ext_sub (i : ZFSet.{u}) (hi : i ∈ δ) (hG : IsGeneric S.poset G) :
    (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier ⊆
      (M.extend S.poset hG).carrier := by
  let P := S.stage i hi
  let Gi := S.stageFilter i hi G
  have hGi := S.stage_generic i hi hG
  refine genericExtension_subset_of_mem _ hGi.subset
    (subset_genericExtension S.poset hG.one_mem) ?_
  have heq : genericSet P Gi =
      ZFSet.sep (fun p ↦ ZFSet.pair i p ∈ genericSet S.poset G) P.P := by
    ext p
    rw [mem_genericSet hGi.subset, ZFSet.mem_sep]
    exact ⟨fun hm ↦ ⟨hm.1, (mem_genericSet hG.subset).mpr
        ((S.mem_stageFilter_iff i hi hG hm.1).mp hm)⟩,
      fun ⟨hp, hm⟩ ↦ (S.mem_stageFilter_iff i hi hG hp).mpr
        ((mem_genericSet hG.subset).mp hm)⟩
  rw [heq]
  let W := (M.extend S.poset hG).carrier
  have hsub := subset_genericExtension S.poset hG.one_mem
  have hGm : genericSet S.poset G ∈ W := genericSet_mem_genericExtension S.poset hG.toIsFilter
  have him : i ∈ W := hsub (trans S.δ_mem hi)
  have hdef : Definable1 W fun p ↦ ZFSet.pair i p ∈ genericSet S.poset G := by zfdef
  exact sep_mem_of_definable (M := W) hdef (hsub P.P_mem)

/-- When `δ = ω₂` and every stage is ccc, the direct limit preserves `ω₁`. -/
theorem aleph1_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) :
    aleph1In (M.extend S.poset hG).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M S.poset (S.ccc_of_omega2 hδ hccc) hG

/-- When `δ = ω₂` and every stage is ccc, every subset `A ⊆ T` in `M[G]` of a
ground set `T` of size `≤ ℵ₁` already belongs to some earlier stage `M[G_γ]`. -/
theorem subset_at_stage (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hT : T ∈ M.carrier) (hTsmall : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hA : A ∈ (M.extend S.poset hG).carrier) (hAT : A ⊆ T) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      A ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  have hc := S.ccc_of_omega2 hδ hccc
  obtain ⟨a, ha, rfl⟩ := wide_catalog_read hc hG hT hA hAT
  have hsup_small : HasInjectionIn M.carrier (ZFSet.sUnion (ran a)) (aleph1In M.carrier) :=
    wideCatalog_support_small S.carrier_mem hT hTsmall ha
  obtain ⟨ham, haf⟩ := (mem_funsIn hT (ctbl_mem S.carrier_mem)).mp ha
  have hsup_sub : ZFSet.sUnion (ran a) ⊆ S.carrier := by
    intro z hz
    obtain ⟨C, hC, hzC⟩ := ZFSet.mem_sUnion.mp hz
    have hCct := (ZFSet.pair_mem_prod.mp (haf.1 (mem_ran.mp hC).choose_spec)).2
    exact ((mem_ctbl S.carrier_mem).mp hCct).2.1 hzC
  have hsup_mem : ZFSet.sUnion (ran a) ∈ M.carrier := sUnion_mem (ran_mem ham)
  let Idx := ZFSet.sep (fun i ↦ ∃ p ∈ S.pool, ZFSet.pair i p ∈ ZFSet.sUnion (ran a)) δ
  have hpool : S.pool ∈ M.carrier := sUnion_mem (ran_mem S.P_fn_mem)
  have hIdxM : Idx ∈ M.carrier := sep_mem_of_definable (by zfdef) S.δ_mem
  have hIdxSmall : HasInjectionIn M.carrier Idx (aleph1In M.carrier) := by
    have hdef : Definable2 M.carrier fun i z ↦
        z ∈ ZFSet.sUnion (ran a) ∧ ∃ p ∈ S.pool, z = ZFSet.pair i p := by zfdef
    obtain ⟨sel, hselM, hselF, hselR⟩ := exists_selector_of_definable hIdxM hsup_mem hdef
      fun i hi ↦ by
        obtain ⟨_, p, hp, hmem⟩ := ZFSet.mem_sep.mp hi
        exact ⟨ZFSet.pair i p, hmem, hmem, p, hp, rfl⟩
    refine hasInjectionIn_trans hIdxM hsup_mem aleph1In_mem
      ⟨sel, hselM, isInjection_of_apply_inj hselF fun i₁ hi₁ i₂ hi₂ heq ↦ ?_⟩ hsup_small
    obtain ⟨-, p₁, -, h1⟩ := hselR i₁ hi₁
    obtain ⟨-, p₂, -, h2⟩ := hselR i₂ hi₂
    exact (ZFSet.pair_inj.mp (h1.symm.trans (heq.trans h2))).1
  obtain ⟨γ, hγ, hbound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hIdxM (hδ ▸ ZFSet.sep_subset) hIdxSmall
  have hγδ : γ ∈ δ := hδ.symm ▸ hγ
  have hle_γ : ∀ i ∈ Idx, i ⊆ γ := fun i hi ↦
    (isOrdinal_aleph2In.mem hγ).isTransitive i (hbound hi)
  have hmem_idx : ∀ z ∈ ZFSet.sUnion (ran a),
      ∃ i, ∃ hi : i ∈ δ, ∃ p ∈ (S.stage i hi).P, z = ZFSet.pair i p ∧ i ⊆ γ := by
    intro z hz
    obtain ⟨i, hi, p, hp, rfl⟩ := S.mem_carrier.mp (hsup_sub hz)
    have hp_pool : p ∈ S.pool := ZFSet.mem_sUnion.mpr ⟨(S.stage i hi).P,
      mem_ran.mpr ⟨i, by
        rw [← S.apply_P i hi]; exact pair_apply_mem S.P_fn_func (S.P_fn_dom hi)⟩, hp⟩
    exact ⟨i, hi, p, hp, rfl, hle_γ i (ZFSet.mem_sep.mpr ⟨hi, p, hp_pool, hz⟩)⟩
  -- Translate each condition `(i, p) ∈ apply a t` into `stage γ hγδ`
  let Wγ := (M.extend (S.stage γ hγδ) (S.stage_generic γ hγδ hG)).carrier
  have hsubγ := subset_genericExtension (S.stage γ hγδ) (S.stage_generic γ hγδ hG).one_mem
  have hGγm : genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G) ∈ Wγ :=
    genericSet_mem_genericExtension (S.stage γ hγδ) (S.stage_generic γ hγδ hG).toIsFilter
  have hmem_eq : wideDecoded T a G =
      ZFSet.sep (fun t ↦ ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i,
        ZFSet.pair i p ∈ apply a t ∧
        ∃ q ∈ genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G),
          ZFSet.pair p q ∈ apply S.emb_fn (ZFSet.pair i γ)) T := by
    ext t
    rw [mem_wideDecoded, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    have hat : apply a t ∈ ran a := mem_ran.mpr ⟨t, pair_apply_mem (isFunction_of_isFunc haf)
      ((dom_eq_of_isFunc haf).symm ▸ ht)⟩
    constructor
    · rintro ⟨z, hzG, hza⟩
      obtain ⟨i, hi, p, hp, rfl, hiγ⟩ := hmem_idx z (ZFSet.mem_sUnion.mpr ⟨apply a t, hat, hza⟩)
      have hfi : p ∈ S.stageFilter i hi G := (S.mem_stageFilter_iff i hi hG hp).mpr hzG
      have hqG : apply (S.emb i hi γ hγδ hiγ).fn p ∈ S.stageFilter γ hγδ G := by
        rw [← S.stage_generic_mono i hi γ hγδ hiγ hG] at hfi
        exact hfi.2
      refine ⟨i, hi, p, by rwa [S.apply_P i hi], hza,
        apply (S.emb i hi γ hγδ hiγ).fn p,
        (mem_genericSet (S.stage_generic γ hγδ hG).subset).mpr hqG, ?_⟩
      rw [S.apply_emb i hi γ hγδ hiγ]
      exact pair_apply_mem (isFunction_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc)
        ((dom_eq_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc).symm ▸ hp)
    · rintro ⟨i, hi, p, hp, hza, q, hqG, hpair⟩
      rw [S.apply_P i hi] at hp
      obtain ⟨i', hi', p', hp', he, hiγ⟩ :=
        hmem_idx (ZFSet.pair i p) (ZFSet.mem_sUnion.mpr ⟨apply a t, hat, hza⟩)
      obtain ⟨hei, hep⟩ := ZFSet.pair_inj.mp he
      subst hei; subst hep
      rw [S.apply_emb i hi γ hγδ hiγ] at hpair
      have hqeq : q = apply (S.emb i hi γ hγδ hiγ).fn p :=
        (apply_eq_of_mem (isFunction_of_isFunc (S.emb i hi γ hγδ hiγ).isFunc) hpair).symm
      subst hqeq
      have hq_mem : apply (S.emb i hi γ hγδ hiγ).fn p ∈ S.stageFilter γ hγδ G :=
        (mem_genericSet (S.stage_generic γ hγδ hG).subset).mp hqG
      have hpi : p ∈ S.stageFilter i hi G := by
        rw [← S.stage_generic_mono i hi γ hγδ hiγ hG]
        exact ⟨hp, hq_mem⟩
      exact ⟨ZFSet.pair i p, (S.mem_stageFilter_iff i hi hG hp).mp hpi, hza⟩
  refine ⟨γ, hγδ, ?_⟩
  rw [hmem_eq]
  have hδW := hsubγ S.δ_mem
  have hPW := hsubγ S.P_fn_mem
  have hEW := hsubγ S.emb_fn_mem
  have haW := hsubγ ham
  have hγW := hsubγ (TransitiveModel.trans S.δ_mem hγδ)
  have hTW := hsubγ hT
  have hdef : Definable1 Wγ fun t ↦ ∃ i ∈ δ, ∃ p ∈ apply S.P_fn i,
      ZFSet.pair i p ∈ apply a t ∧
      ∃ q ∈ genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G),
        ZFSet.pair p q ∈ apply S.emb_fn (ZFSet.pair i γ) := by
    have hT' := TransitiveModel.trans (M := Wγ)
    have hN' := TransitiveModel.nonempty (M := Wγ)
    have h2 := Delta0Pred.pair_mem_const hT' hN' haW 4 0
    have h3 := Delta0Pred.pair_mem hT' hN' 3 1 0
    have h4 := Delta0Pred.pair_mem hT' hN' 3 1 0
    have hpair_iγ : DefinablePred Wγ fun ρ ↦
        ∃ w ∈ Wγ, w = ZFSet.pair (ρ 5) γ ∧ ZFSet.pair w (ρ 0) ∈ S.emb_fn := by
      -- Under ∃ u, ∃ w: 0=w, 1=u, 2=E, 3=q, 4=C, 5=p, 6=P_i, 7=i, 8=t
      have hw := (Delta0Pred.isPair hT' hN' 7 1 0).and (Delta0Pred.pair_mem_const hT' hN' hEW 0 2)
      have h := DefinablePred.ex ((Delta0Pred.eq_const hγW 0).toDefinable.and
        (DefinablePred.ex hw.toDefinable))
      exact h.of_iff fun ρ _ ↦
        ⟨fun ⟨_, _, rfl, w, hw, hwe, hmem⟩ ↦ ⟨w, hw, hwe, hmem⟩,
         fun ⟨w, hw, hwe, hmem⟩ ↦ ⟨γ, hγW, rfl, w, hw, hwe, hmem⟩⟩
    have hd : Definable1 Wγ fun t ↦ ∃ i ∈ δ, ∃ P_i ∈ Wγ, ZFSet.pair i P_i ∈ S.P_fn ∧
        ∃ p ∈ P_i, ∃ C ∈ Wγ, ZFSet.pair t C ∈ a ∧ ZFSet.pair i p ∈ C ∧
        ∃ q ∈ genericSet (S.stage γ hγδ) (S.stageFilter γ hγδ G),
        ∃ E ∈ Wγ, (∃ w ∈ Wγ, w = ZFSet.pair i γ ∧ ZFSet.pair w E ∈ S.emb_fn) ∧
          ZFSet.pair p q ∈ E :=
      (DefinablePred.bex_const hT' hδW (DefinablePred.ex (
        (Delta0Pred.pair_mem_const hT' hN' hPW 1 0).toDefinable.and
        (DefinablePred.bex hT' 0 (DefinablePred.ex (h2.toDefinable.and (h3.toDefinable.and
          (DefinablePred.bex_const hT' hGγm
            (DefinablePred.ex (hpair_iγ.and h4.toDefinable)))))))))).of_iff
        fun ρ _ ↦ by
          refine exists_congr fun i ↦ and_congr_right fun _ ↦
            exists_congr fun P_i ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun p ↦ and_congr_right fun _ ↦
            exists_congr fun C ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ exists_congr fun q ↦ and_congr_right fun _ ↦
            exists_congr fun E ↦ and_congr_right fun _ ↦ Iff.rfl
    exact hd.of_iff fun ρ _ ↦ by
      refine exists_congr fun i ↦ and_congr_right fun hi ↦ ?_
      have hPi : ZFSet.pair i (apply S.P_fn i) ∈ S.P_fn :=
        pair_apply_mem S.P_fn_func (S.P_fn_dom hi)
      have hPiW : apply S.P_fn i ∈ Wγ :=
        hsubγ (apply_mem S.P_fn_mem (TransitiveModel.trans S.δ_mem hi))
      have hCt : ∀ {C : ZFSet.{u}}, ZFSet.pair (ρ 0) C ∈ a → C = apply a (ρ 0) :=
        fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc haf) h).symm
      have hE_eq : ∀ {E : ZFSet.{u}}, ZFSet.pair (ZFSet.pair i γ) E ∈ S.emb_fn →
          E = apply S.emb_fn (ZFSet.pair i γ) :=
        fun h ↦ (apply_eq_of_mem S.emb_fn_func h).symm
      constructor
      · rintro ⟨P_i, -, hPi', p, hp, C, -, htC, hC, q, hq, E, -, ⟨w, -, rfl, hE'⟩, hpq⟩
        have hPe := (apply_eq_of_mem S.P_fn_func hPi').symm
        rw [hPe] at hp; rw [hCt htC] at hC; rw [hE_eq hE'] at hpq
        exact ⟨p, hp, hC, q, hq, hpq⟩
      · rintro ⟨p, hp, hC, q, hq, hpq⟩
        rw [S.apply_P i hi] at hp
        by_cases ht : ρ 0 ∈ T
        · have ht_pair : ZFSet.pair (ρ 0) (apply a (ρ 0)) ∈ a :=
            pair_apply_mem (isFunction_of_isFunc haf) ((dom_eq_of_isFunc haf).symm ▸ ht)
          have hCW : apply a (ρ 0) ∈ Wγ := hsubγ (apply_mem ham (TransitiveModel.trans hT ht))
          obtain ⟨i', hi', p', hp', he, hiγ⟩ :=
            hmem_idx (ZFSet.pair i p) (ZFSet.mem_sUnion.mpr ⟨apply a (ρ 0),
              mem_ran.mpr ⟨ρ 0, ht_pair⟩, hC⟩)
          obtain ⟨hei, hep⟩ := ZFSet.pair_inj.mp he
          subst hei; subst hep
          have hE_pair : ZFSet.pair (ZFSet.pair i γ) (apply S.emb_fn (ZFSet.pair i γ)) ∈ S.emb_fn :=
            pair_apply_mem S.emb_fn_func (S.emb_dom i hi γ hγδ hiγ)
          have hiγW : ZFSet.pair i γ ∈ Wγ := pair_mem (hsubγ (TransitiveModel.trans S.δ_mem hi)) hγW
          have hEW' : apply S.emb_fn (ZFSet.pair i γ) ∈ Wγ :=
            hsubγ (apply_mem S.emb_fn_mem (pair_mem (TransitiveModel.trans S.δ_mem hi)
              (TransitiveModel.trans S.δ_mem hγδ)))
          exact ⟨apply S.P_fn i, hPiW, hPi, p, by rwa [S.apply_P i hi],
            apply a (ρ 0), hCW, ht_pair, hC, q, hq,
            apply S.emb_fn (ZFSet.pair i γ), hEW', ⟨ZFSet.pair i γ, hiγW, rfl, hE_pair⟩, hpq⟩
        · exfalso
          have hndom : ρ 0 ∉ dom a := by rwa [dom_eq_of_isFunc haf]
          have hno : apply a (ρ 0) = ∅ := ZFSet.ext fun z ↦ by
            simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
            rintro ⟨b, ⟨_, hpair⟩, _⟩
            exact hndom (mem_dom.mpr ⟨b, hpair⟩)
          rw [hno] at hC
          exact ZFSet.notMem_empty _ hC
  exact sep_mem_of_definable (M := Wγ) hdef hTW

/-- When `δ = ω₂` and every stage is ccc, every function `f : ω → ω` in `M[G]`
already belongs to some earlier stage `M[G_γ]`. -/
theorem omega_fun_at_stage (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G) {f : ZFSet.{u}}
    (hf : f ∈ omegaFunsIn (M.extend S.poset hG).carrier) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      f ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  obtain ⟨hfm, hfunc⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨γ, hγ, hfγ⟩ := S.subset_at_stage hδ hccc hG speeds_mem
    (small_countable speeds_mem speeds_countable) hfm hfunc.1
  exact ⟨γ, hγ, mem_omegaFunsIn.mpr ⟨hfγ, hfunc⟩⟩

/-- When `δ = ω₂` and every stage is ccc and satisfies `LocalizesIn` for ground
widths and bounds (with `F` of size `≤ ℵ₁`), the direct limit `M[G]` also
satisfies `LocalizesIn`. -/
theorem localizes_of_omega2 (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    {𝒲 : CreatureQSet.WidthClass M.carrier} {𝓑 : (ℕ → ℕ) → Prop}
    (hbound_small : ∀ F ∈ M.carrier, CreatureQSet.BoundedIn 𝓑 F →
      HasInjectionIn M.carrier F (aleph1In M.carrier))
    (hloc : ∀ i (hi : i ∈ δ),
      CreatureQSet.LocalizesIn 𝒲 𝓑 M.carrier
        (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier) :
    CreatureQSet.LocalizesIn 𝒲 𝓑 M.carrier (M.extend S.poset hG).carrier := by
  intro c γ hc hg h1 hw X hX F hF hFX hFb f hf hfun hfF
  obtain ⟨α, hα, hfα⟩ := S.subset_at_stage hδ hccc hG hF (hbound_small F hF hFb) hf hfF
  exact hloc α hα c γ hc hg h1 hw X hX F hF hFX hFb f hfα hfun hfF

/-- `CaptureTraces.Sections` transfers from stages to `M[G]` at `δ = ω₂`
whenever every Borel relation `A ∈ borel M[G] X (more n)` already lies in
some earlier stage `M[G_i]`. -/
theorem sections_of_omega2 (hG : IsGeneric S.poset G)
    (hsec : ∀ i (hi : i ∈ δ),
      CaptureTraces.Sections (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier X)
    (hstage : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (M.extend S.poset hG).carrier X (more n),
        ∃ i, ∃ hi : i ∈ δ,
          A ∈ borel (M.extend (S.stage i hi) (S.stage_generic i hi hG)).carrier X (more n)) :
    CaptureTraces.Sections (M.extend S.poset hG).carrier X := by
  intro n hn A hA
  obtain ⟨i, hi, hAi⟩ := hstage n hn A hA
  obtain ⟨Y, hYm, hYX, hYc, hH⟩ := hsec i hi n hn A hAi
  obtain ⟨e, he, hinj⟩ := hYc
  exact ⟨Y, S.stage_ext_sub i hi hG hYm, hYX, ⟨e, S.stage_ext_sub i hi hG he, hinj⟩, hH⟩

end DirectSystem

end TopologyByExample.Forcing.CaptureTheta
