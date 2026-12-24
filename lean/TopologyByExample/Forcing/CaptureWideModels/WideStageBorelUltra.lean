/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorelCompat
public import TopologyByExample.Forcing.CaptureBorelStep.PrincipalMix
public import TopologyByExample.Forcing.CaptureBorelStep.Table

/-!
# Maximal Borel-table construction and `normPoset` embeddings

Provides the core Case 2 (`C_l ↾ B`) maximal-guide toolkit:

1. `normEmbed`, `unnormEmbed`, `genericExtension_normFilter_eq`, and
   `normFilter_carrier_mono`: order-isomorphism embeddings between `P` and
   `normPoset P`, discharging the `hW₀W₁` hypothesis of
   `PairStageData.borel_compat_meet` unconditionally.
2. `ccc_small_preserves_chIn`: a ccc poset of size at most `ℵ₁` preserves
   `CHIn`.
3. `uniform_isPosCode` and `isBorelUltraReq`: uniform definability of
   maximal Borel filters extending a given filter, expressed via `HasEval`
   and `Positive`.
4. `exists_borel_table_ultra_with_mix`: builds a complete
   `BorelTable P X l B T` whose guide fibers are maximal (`IsBorelUltra`)
   and which supports simultaneous antichain mixing at every guide index
   `n ∈ aleph1In M.carrier` (following `notes/forcing/eight-models/extensions.md`
   lines 265–290).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta CaptureWide
open CaptureFormula TreePoset

/-! ### 1. `normPoset` embeddings and generic extension equality -/

section NormEmbed

variable {M : CTM.{u}}

/-- First-order definability of `x = normElem one p`. -/
theorem def_normElem_eq_bu (one : ZFSet.{u}) (hone : one ∈ M.carrier) :
    Definable2 M.carrier fun x p ↦ x = normElem one p := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hsing : Definable2 M.carrier fun x p ↦ ∀ z ∈ M.carrier, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 M.carrier fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ M.carrier, z ∈ x ↔ z = p) := by zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    dsimp only; rw [hs_iff]
    unfold normElem; split_ifs with h <;> simp [h]

/-- Helper: `normElem P.one` as an internal function `P.P → (normPoset P).P`. -/
def normEmbed (P : ForcingPoset M.carrier) : CompleteEmbedding P (normPoset P) where
  fn := ZFSet.pairSep (fun p x ↦ x = normElem P.one p) P.P (normPoset P).P
  fn_mem := by
    have hne := def_normElem_eq_bu P.one P.one_mem
    have hne' : Definable2 M.carrier fun p x ↦ x = normElem P.one p :=
      (hne.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    exact pairSep_mem hne' P.P_mem (normPoset P).P_mem
  isFunc := ⟨Filling.pairSep_subset, fun p hp ↦
    ⟨normElem P.one p,
      Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩,
      fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  map_one := by
    have hfn : IsFunction (ZFSet.pairSep (fun p x ↦ x = normElem P.one p) P.P (normPoset P).P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun p hp ↦
        ⟨normElem P.one p,
          Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    exact apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr
      ⟨P.one_mem_P, (normPoset P).one_mem_P, by simp [normElem, normPoset_one]⟩)
  mono := fun p hp q hq hle ↦ by
    have hfn : IsFunction (ZFSet.pairSep (fun p x ↦ x = normElem P.one p) P.P (normPoset P).P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun r hr ↦
        ⟨normElem P.one r,
          Filling.pair_mem_pairSep.mpr ⟨hr, mem_normDom.mpr ⟨r, hr, rfl⟩, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    rw [apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩),
        apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hq, mem_normDom.mpr ⟨q, hq, rfl⟩, rfl⟩)]
    exact (normPoset_le hp hq).mpr hle
  incompat := fun p hp q hq hinc hc ↦ by
    have hfn : IsFunction (ZFSet.pairSep (fun p x ↦ x = normElem P.one p) P.P (normPoset P).P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun r hr ↦
        ⟨normElem P.one r,
          Filling.pair_mem_pairSep.mpr ⟨hr, mem_normDom.mpr ⟨r, hr, rfl⟩, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    rw [apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩),
        apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hq, mem_normDom.mpr ⟨q, hq, rfl⟩, rfl⟩)]
      at hc
    exact hinc ((normPoset_compat hp hq).mp hc)
  reduction := fun x hx ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    have hfn : IsFunction (ZFSet.pairSep (fun p x ↦ x = normElem P.one p) P.P (normPoset P).P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun r hr ↦
        ⟨normElem P.one r,
          Filling.pair_mem_pairSep.mpr ⟨hr, mem_normDom.mpr ⟨r, hr, rfl⟩, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    refine ⟨p, hp, fun q hq hqp ↦ ?_⟩
    rw [apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hq, mem_normDom.mpr ⟨q, hq, rfl⟩, rfl⟩)]
    exact ⟨normElem P.one q, mem_normDom.mpr ⟨q, hq, rfl⟩,
      (normPoset P).le_refl _ (mem_normDom.mpr ⟨q, hq, rfl⟩), (normPoset_le hq hp).mpr hqp⟩

/-- Inverse order-isomorphism embedding `normPoset P → P`. -/
def unnormEmbed (P : ForcingPoset M.carrier) : CompleteEmbedding (normPoset P) P where
  fn := ZFSet.pairSep (fun x p ↦ x = normElem P.one p) (normPoset P).P P.P
  fn_mem := pairSep_mem (def_normElem_eq_bu P.one P.one_mem) (normPoset P).P_mem P.P_mem
  isFunc := ⟨Filling.pairSep_subset, fun x hx ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hx, hp, rfl⟩,
      fun _ h ↦ normElem_inj (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
  map_one := by
    have hfn : IsFunction (ZFSet.pairSep (fun x p ↦ x = normElem P.one p) (normPoset P).P P.P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun x hx ↦ by
        obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
        exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hx, hp, rfl⟩,
          fun _ h ↦ normElem_inj (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
    exact apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr
      ⟨(normPoset P).one_mem_P, P.one_mem_P, by simp [normElem, normPoset_one]⟩)
  mono := fun x hx y hy hle ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
    have hfn : IsFunction (ZFSet.pairSep (fun x p ↦ x = normElem P.one p) (normPoset P).P P.P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun z hz ↦ by
        obtain ⟨r, hr, rfl⟩ := mem_normDom.mp hz
        exact ⟨r, Filling.pair_mem_pairSep.mpr ⟨hz, hr, rfl⟩,
          fun _ h ↦ normElem_inj (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
    rw [apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hx, hp, rfl⟩),
        apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hy, hq, rfl⟩)]
    exact (normPoset_le hp hq).mp hle
  incompat := fun x hx y hy hinc hc ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
    have hfn : IsFunction (ZFSet.pairSep (fun x p ↦ x = normElem P.one p) (normPoset P).P P.P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun z hz ↦ by
        obtain ⟨r, hr, rfl⟩ := mem_normDom.mp hz
        exact ⟨r, Filling.pair_mem_pairSep.mpr ⟨hz, hr, rfl⟩,
          fun _ h ↦ normElem_inj (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
    rw [apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hx, hp, rfl⟩),
        apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hy, hq, rfl⟩)] at hc
    exact hinc ((normPoset_compat hp hq).mpr hc)
  reduction := fun p hp ↦ by
    have hfn : IsFunction (ZFSet.pairSep (fun x p ↦ x = normElem P.one p) (normPoset P).P P.P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun z hz ↦ by
        obtain ⟨r, hr, rfl⟩ := mem_normDom.mp hz
        exact ⟨r, Filling.pair_mem_pairSep.mpr ⟨hz, hr, rfl⟩,
          fun _ h ↦ normElem_inj (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
    refine ⟨normElem P.one p, mem_normDom.mpr ⟨p, hp, rfl⟩, fun x hx hle ↦ ?_⟩
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hx
    rw [apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr ⟨hx, hq, rfl⟩)]
    exact ⟨q, hq, P.le_refl q hq, (normPoset_le hq hp).mp hle⟩

/-- `preimage` of `normFilter P G` along `normEmbed P` equals `G`. -/
theorem normEmbed_preimage {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    (normEmbed P).preimage (normFilter P G) = G := by
  ext p; constructor
  · rintro ⟨hp, q, hqG, heq⟩
    have h1 := apply_eq_of_mem (isFunction_of_isFunc (normEmbed P).isFunc)
      (Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩)
    rw [h1] at heq
    exact normElem_inj heq ▸ hqG
  · intro hpG
    have hp := hG.subset hpG
    refine ⟨hp, p, hpG, ?_⟩
    exact apply_eq_of_mem (isFunction_of_isFunc (normEmbed P).isFunc)
      (Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩)

/-- `preimage` of `G` along `unnormEmbed P` equals `normFilter P G`. -/
theorem unnormEmbed_preimage {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    (unnormEmbed P).preimage G = normFilter P G := by
  ext x; constructor
  · rintro ⟨hx, hG'⟩
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    have h1 := apply_eq_of_mem (isFunction_of_isFunc (unnormEmbed P).isFunc)
      (Filling.pair_mem_pairSep.mpr ⟨hx, hp, rfl⟩)
    rw [h1] at hG'
    exact ⟨p, hG', rfl⟩
  · rintro ⟨p, hpG, rfl⟩
    have hp := hG.subset hpG
    have hx := mem_normDom.mpr ⟨p, hp, rfl⟩
    refine ⟨hx, ?_⟩
    have h1 := apply_eq_of_mem (isFunction_of_isFunc (unnormEmbed P).isFunc)
      (Filling.pair_mem_pairSep.mpr ⟨hx, hp, rfl⟩)
    rwa [h1]

/-- The generic extension by `normFilter P G` equals the generic extension by `G`. -/
theorem genericExtension_normFilter_eq {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    (M.extend (normPoset P) (normFilter_generic hG)).carrier =
      (M.extend P hG).carrier := by
  ext x; constructor
  · intro hx
    have hsub := (unnormEmbed P).genericExtension_subset G
    rw [unnormEmbed_preimage hG] at hsub
    exact hsub hx
  · intro hx
    have hsub := (normEmbed P).genericExtension_subset (normFilter P G)
    rw [normEmbed_preimage hG] at hsub
    exact hsub hx

/-- Monotonicity of `normFilter` generic extensions along any `CompleteEmbedding`. -/
theorem normFilter_carrier_mono {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    (M.extend (normPoset Q) (normFilter_generic (i.preimage_isGeneric hG))).carrier ⊆
      (M.extend (normPoset P) (normFilter_generic hG)).carrier := by
  rw [genericExtension_normFilter_eq (i.preimage_isGeneric hG),
      genericExtension_normFilter_eq hG]
  exact i.genericExtension_subset G

/-- A ccc poset of size at most `ℵ₁` preserves `CHIn`. -/
theorem ccc_small_preserves_chIn (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) (hP : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hCH : CHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    CHIn (M.extend P hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hA : antichainsIn M.carrier P ∈ M.carrier := antichainsIn_mem P
  have hA1 : HasInjectionIn M.carrier (antichainsIn M.carrier P) (aleph1In M.carrier) :=
    hasInjectionIn_antichains_of_countable_power h1 isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
      (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH 0) P hccc hP
  have hFA : funsIn M.carrier ZFSet.omega.{u} (antichainsIn M.carrier P) ∈ M.carrier :=
    funsIn_mem hω hA
  have hFA1 : HasInjectionIn M.carrier
      (funsIn M.carrier ZFSet.omega.{u} (antichainsIn M.carrier P)) (aleph1In M.carrier) :=
    hasInjectionIn_trans hFA (funsIn_mem hω h1) h1
      (hasInjectionIn_funsIn_of_codomain hω hA h1 hA1)
      (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH 0)
  have hω_pow := ccc_powersetIn_injects_funsIn_antichains M P hG hω
  have hκ_eq : aleph1In (M.extend P hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M P hccc hG
  unfold CHIn; rw [hκ_eq]
  exact hasInjectionIn_trans (powersetIn_mem omega_mem) (hsub hFA) (hsub h1)
    hω_pow (hFA1.in_larger_model hsub)

end NormEmbed

/-! ### 2. Uniform definability of `IsBorelUltra` via `HasEval` and `Positive` -/

section UniformUltra

/-- `Uniform` predicate for `(∃ c ∈ V, HasEval V X l c A) ∧ Positive V X l A`
with `(A, X, l)` at `(ρ 0, ρ 1, ρ 2)`. -/
private theorem uniform_isPosCode :
    Uniform.{u} fun V _ ρ ↦
      (∃ c ∈ V, HasEval V (ρ 1) (ρ 2) c (ρ 0)) ∧ Positive V (ρ 1) (ρ 2) (ρ 0) := by
  have hev : Uniform.{u} fun V _ ρ ↦ HasEval V (ρ 2) (ρ 3) (ρ 0) (ρ 1) :=
    (uniform_hasEval.reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1)).of_iff fun _ _ _ _ ↦ Iff.rfl
  have hpos : Uniform.{u} fun V _ ρ ↦ Positive V (ρ 1) (ρ 2) (ρ 0) :=
    (uniform_positive.reindex
      (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ _ _ ↦ Iff.rfl
  exact (ex hev).and hpos

/-- Helper: in any transitive model `V` with `X ∈ V`, `l ∈ ω`, `∅ ∈ l`,
and `X ⊆ ω^ω`, `HasEval`-coded positivity agrees with `positives V X l`. -/
private theorem isPosCode_iff_mem_positives {V : Set ZFSet.{u}} [TransitiveModel V]
    {X l A : ZFSet.{u}} (hx : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    (h0l : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u}) :
    ((∃ c ∈ V, HasEval V X l c A) ∧ Positive V X l A) ↔ A ∈ positives V X l := by
  have hlv : l ∈ V := TransitiveModel.trans omega_mem hl
  rw [mem_positives]
  constructor
  · rintro ⟨⟨c, _, he⟩, hp⟩; exact ⟨he.borel hx hlv, hp⟩
  · rintro ⟨hb, hp⟩
    have hreal : ∀ t ∈ tuples V X l, apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := fun t ht ↦ by
      have htf := (mem_tuples hx hl).mp ht
      exact apply_mem_codomain (ZFSet.mem_funs.mp (hreals _ (apply_mem_codomain htf h0l)))
        (zfNat_mem_omega 0)
    exact ⟨exists_code_of_borel hx hl h0l hreal hb, hp⟩

/-- Uniform requirement stating that `F` is a maximal Borel filter on `B`
extending `F₀` (parameterized by `xl = ZFSet.pair X l`). -/
def isBorelUltraReq : Requirement.{u} where
  test := fun V _ F F₀ B xl ↦
    ∃ X ∈ V, ∃ l ∈ V, xl = ZFSet.pair X l ∧
      F₀ ⊆ F ∧
      (∀ A ∈ V, A ∈ F → (∃ c ∈ V, HasEval V X l c A) ∧ Positive V X l A ∧ A ⊆ B) ∧
      B ∈ F ∧
      (∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ F → A₂ ∈ F → A₁ ∩ A₂ ∈ F) ∧
      (∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ F →
        (∃ c ∈ V, HasEval V X l c A₂) ∧ Positive V X l A₂ → A₂ ⊆ B → A₁ ⊆ A₂ → A₂ ∈ F) ∧
      (∀ A ∈ V, (∃ c ∈ V, HasEval V X l c A) ∧ Positive V X l A → A ⊆ B →
        A ∈ F ∨ (B \ A) ∈ F)
  uniform := by
    have hPC0 : Uniform.{u} fun V _ ρ ↦
        (∃ c ∈ V, HasEval V (ρ 1) (ρ 2) c (ρ 0)) ∧ Positive V (ρ 1) (ρ 2) (ρ 0) :=
      uniform_isPosCode
    have h1 : Uniform.{u} fun V _ ρ ↦
        ∀ A ∈ V, A ∈ ρ 2 →
          ((∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A) ∧ Positive V (ρ 1) (ρ 0) A) ∧ A ⊆ ρ 4 :=
      all (imp (mem (.var 0) (.var 3))
        ((hPC0.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)).and (sub (.var 0) (.var 5))))
    have hinter : Uniform.{u} fun V _ ρ ↦
        ∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ ρ 2 → A₂ ∈ ρ 2 →
          ∃ C ∈ V, C ∈ ρ 2 ∧ ∀ z ∈ V, z ∈ C ↔ z ∈ A₁ ∧ z ∈ A₂ :=
      all (all (imp (mem (.var 1) (.var 4)) (imp (mem (.var 0) (.var 4))
        (ex ((mem (.var 0) (.var 5)).and
          (all (((imp (mem (.var 0) (.var 1))
            ((mem (.var 0) (.var 3)).and (mem (.var 0) (.var 2)))).and
            (imp ((mem (.var 0) (.var 3)).and (mem (.var 0) (.var 2)))
              (mem (.var 0) (.var 1)))).of_iff fun _ _ _ _ ↦ iff_iff_implies_and_implies.symm)))))))
    have hup : Uniform.{u} fun V _ ρ ↦
        ∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ ρ 2 →
          ((∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A₂) ∧ Positive V (ρ 1) (ρ 0) A₂) →
          A₂ ⊆ ρ 4 → A₁ ⊆ A₂ → A₂ ∈ ρ 2 :=
      all (all (imp (mem (.var 1) (.var 4))
        (imp (hPC0.reindex (fun | 0 => 0 | 1 => 3 | _ => 2))
          (imp (sub (.var 0) (.var 6)) (imp (sub (.var 1) (.var 0)) (mem (.var 0) (.var 4)))))))
    have hdec : Uniform.{u} fun V _ ρ ↦
        ∀ A ∈ V, ((∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A) ∧ Positive V (ρ 1) (ρ 0) A) →
          A ⊆ ρ 4 → A ∈ ρ 2 ∨
          ∃ C ∈ V, C ∈ ρ 2 ∧ ∀ z ∈ V, z ∈ C ↔ z ∈ ρ 4 ∧ z ∉ A :=
      all (imp (hPC0.reindex (fun | 0 => 0 | 1 => 2 | _ => 1))
        (imp (sub (.var 0) (.var 5))
          ((mem (.var 0) (.var 3)).or
            (ex ((mem (.var 0) (.var 4)).and
              (all (((imp (mem (.var 0) (.var 1))
                ((mem (.var 0) (.var 7)).and (mem (.var 0) (.var 2)).not)).and
                (imp ((mem (.var 0) (.var 7)).and (mem (.var 0) (.var 2)).not)
                  (mem (.var 0) (.var 1)))).of_iff fun _ _ _ _ ↦
                    iff_iff_implies_and_implies.symm)))))))
    have hbody : Uniform.{u} fun V _ ρ ↦
        ρ 5 = ZFSet.pair (ρ 1) (ρ 0) ∧
        ρ 3 ⊆ ρ 2 ∧
        (∀ A ∈ V, A ∈ ρ 2 → (∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A) ∧ Positive V (ρ 1) (ρ 0) A ∧
          A ⊆ ρ 4) ∧
        ρ 4 ∈ ρ 2 ∧
        (∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ ρ 2 → A₂ ∈ ρ 2 → A₁ ∩ A₂ ∈ ρ 2) ∧
        (∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ ρ 2 →
          (∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A₂) ∧ Positive V (ρ 1) (ρ 0) A₂ →
          A₂ ⊆ ρ 4 → A₁ ⊆ A₂ → A₂ ∈ ρ 2) ∧
        (∀ A ∈ V, (∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A) ∧ Positive V (ρ 1) (ρ 0) A →
          A ⊆ ρ 4 → A ∈ ρ 2 ∨ (ρ 4 \ A) ∈ ρ 2) :=
      ((eq (.var 5) (Term.pair (.var 1) (.var 0))).and
        ((sub (.var 3) (.var 2)).and (h1.and ((mem (.var 4) (.var 2)).and
          (hinter.and (hup.and hdec)))))).of_iff fun V _ ρ hρ ↦ by
        have hBm := hρ 4
        have h1' : (∀ A ∈ V, A ∈ ρ 2 →
              ((∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A) ∧ Positive V (ρ 1) (ρ 0) A) ∧ A ⊆ ρ 4) ↔
            (∀ A ∈ V, A ∈ ρ 2 →
              (∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A) ∧ Positive V (ρ 1) (ρ 0) A ∧ A ⊆ ρ 4) :=
          forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ and_assoc
        have hinter' : (∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ ρ 2 → A₂ ∈ ρ 2 →
              ∃ C ∈ V, C ∈ ρ 2 ∧ ∀ z ∈ V, z ∈ C ↔ z ∈ A₁ ∧ z ∈ A₂) ↔
            (∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ ρ 2 → A₂ ∈ ρ 2 → A₁ ∩ A₂ ∈ ρ 2) :=
          forall₂_congr fun A₁ h₁m ↦ forall₂_congr fun A₂ h₂m ↦
            imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
            ⟨fun ⟨C, hCm, hCF, hz⟩ ↦ by
              have hEq : C = A₁ ∩ A₂ := ZFSet.ext fun z ↦ by
                by_cases hzm : z ∈ V
                · rw [hz z hzm, ZFSet.mem_inter]
                · exact ⟨fun h ↦ (hzm (TransitiveModel.trans hCm h)).elim,
                    fun h ↦ (hzm (TransitiveModel.trans h₁m (ZFSet.mem_inter.mp h).1)).elim⟩
              rwa [← hEq],
             fun hmem ↦ ⟨A₁ ∩ A₂, inter_mem h₁m h₂m, hmem, fun z _ ↦ ZFSet.mem_inter⟩⟩
        have hdec' : (∀ A ∈ V, ((∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A) ∧ Positive V (ρ 1) (ρ 0) A) →
              A ⊆ ρ 4 → A ∈ ρ 2 ∨
              ∃ C ∈ V, C ∈ ρ 2 ∧ ∀ z ∈ V, z ∈ C ↔ z ∈ ρ 4 ∧ z ∉ A) ↔
            (∀ A ∈ V, (∃ c ∈ V, HasEval V (ρ 1) (ρ 0) c A) ∧ Positive V (ρ 1) (ρ 0) A → A ⊆ ρ 4 →
              A ∈ ρ 2 ∨ (ρ 4 \ A) ∈ ρ 2) :=
          forall₂_congr fun A hAm ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
            or_congr_right
              ⟨fun ⟨C, hCm, hCF, hz⟩ ↦ by
                have hEq : C = ρ 4 \ A := ZFSet.ext fun z ↦ by
                  by_cases hzm : z ∈ V
                  · rw [hz z hzm, ZFSet.mem_sdiff]
                  · exact ⟨fun h ↦ (hzm (TransitiveModel.trans hCm h)).elim,
                      fun h ↦ (hzm (TransitiveModel.trans hBm (ZFSet.mem_sdiff.mp h).1)).elim⟩
                rwa [← hEq],
               fun hmem ↦ ⟨ρ 4 \ A, sdiff_mem hBm hAm, hmem, fun z _ ↦ ZFSet.mem_sdiff⟩⟩
        exact and_congr Iff.rfl (and_congr Iff.rfl (and_congr h1'
          (and_congr Iff.rfl (and_congr hinter' (and_congr Iff.rfl hdec')))))
    have hbody1 : Uniform.{u} fun V _ ρ ↦
        ∃ l ∈ V,
          ρ 4 = ZFSet.pair (ρ 0) l ∧
          ρ 2 ⊆ ρ 1 ∧
          (∀ A ∈ V, A ∈ ρ 1 → (∃ c ∈ V, HasEval V (ρ 0) l c A) ∧ Positive V (ρ 0) l A ∧
            A ⊆ ρ 3) ∧
          ρ 3 ∈ ρ 1 ∧
          (∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ ρ 1 → A₂ ∈ ρ 1 → A₁ ∩ A₂ ∈ ρ 1) ∧
          (∀ A₁ ∈ V, ∀ A₂ ∈ V, A₁ ∈ ρ 1 →
            (∃ c ∈ V, HasEval V (ρ 0) l c A₂) ∧ Positive V (ρ 0) l A₂ →
            A₂ ⊆ ρ 3 → A₁ ⊆ A₂ → A₂ ∈ ρ 1) ∧
          (∀ A ∈ V, (∃ c ∈ V, HasEval V (ρ 0) l c A) ∧ Positive V (ρ 0) l A →
            A ⊆ ρ 3 → A ∈ ρ 1 ∨ (ρ 3 \ A) ∈ ρ 1) :=
      ex hbody
    exact (ex hbody1).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Translate `isBorelUltraReq.test` to `F₀ ⊆ F ∧ IsBorelUltra V X l B F`
inside any transitive model with `X ∈ V`, `l ∈ ω`, `∅ ∈ l`, `X ⊆ ω^ω`. -/
private theorem isBorelUltraReq_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    {X l B F₀ F : ZFSet.{u}} (hx : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    (h0l : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hFm : F ∈ V) :
    isBorelUltraReq.test V F F₀ B (ZFSet.pair X l) ↔
      F₀ ⊆ F ∧ IsBorelUltra V X l B F := by
  have hlv : l ∈ V := TransitiveModel.trans omega_mem hl
  have hiff := @isPosCode_iff_mem_positives V _ X l
  constructor
  · rintro ⟨X', -, l', -, hp, hsub, h1, htop, hinter, hup, hdec⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    refine ⟨hsub, ⟨⟨?_, htop, ?_, ?_⟩, ?_⟩⟩
    · intro A hA
      have h := h1 A (TransitiveModel.trans hFm hA) hA
      exact ⟨(hiff hx hl h0l hreals).mp ⟨h.1, h.2.1⟩, h.2.2⟩
    · intro A₁ h₁ A₂ h₂
      exact hinter A₁ (TransitiveModel.trans hFm h₁) A₂ (TransitiveModel.trans hFm h₂) h₁ h₂
    · intro A₁ h₁ A₂ h₂p h₂B h12
      have hpos := (hiff hx hl h0l hreals).mpr h₂p
      exact hup A₁ (TransitiveModel.trans hFm h₁) A₂
        (TransitiveModel.trans (positives_mem hx hlv) h₂p) h₁ hpos h₂B h12
    · intro A hAp hAB
      exact hdec A (TransitiveModel.trans (positives_mem hx hlv) hAp)
        ((hiff hx hl h0l hreals).mpr hAp) hAB
  · rintro ⟨hsub, hU⟩
    refine ⟨X, hx, l, hlv, rfl, hsub, ?_, hU.top_mem, ?_, ?_, ?_⟩
    · intro A _ hA
      have h := hU.sub A hA
      have hp := (hiff hx hl h0l hreals).mpr h.1
      exact ⟨hp.1, hp.2, h.2⟩
    · intro A₁ _ A₂ _ h₁ h₂; exact hU.inter_mem A₁ h₁ A₂ h₂
    · intro A₁ _ A₂ _ h₁ h2p h2B h12
      exact hU.upward A₁ h₁ A₂ ((hiff hx hl h0l hreals).mp h2p) h2B h12
    · intro A _ hAp hAB
      exact hU.decide A ((hiff hx hl h0l hreals).mp hAp) hAB

private def memTestBU : Requirement.{u} where
  test := fun _ _ x a _ _ ↦ x ∈ a
  uniform := by uform

private def hasEvalPairTestBU : Requirement.{u} where
  test := fun V _ a b xl _ ↦
    ∃ X ∈ V, ∃ l ∈ V, xl = ZFSet.pair X l ∧ HasEval V X l a b
  uniform := by
    have hev : Uniform.{u} fun V _ ρ ↦ HasEval V (ρ 1) (ρ 0) (ρ 2) (ρ 3) :=
      (uniform_hasEval.reindex
        (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).of_iff fun _ _ _ _ ↦ Iff.rfl
    have hbody := (eq (.var 4) (Term.pair (.var 1) (.var 0))).and hev
    exact (ex (ex hbody)).of_iff fun _ _ _ _ ↦ Iff.rfl

private theorem clip_to_codeBase_bu {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {l : ZFSet.{u}} (ho : P.one = ∅) (hl : l ∈ M.carrier)
    {c₀ : ZFSet.{u}} (hc : Name P c₀) :
    ∃ c₁ ∈ checkPool M P (codeBase l),
      ∀ H, IsGeneric P H → val H c₁ = val H c₀ ∩ codeBase l := by
  have hB := codeBase_mem (V := M.carrier) hl
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have hfdef : Definable2 M.carrier
      (fun p t ↦ memTestBU.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀) :=
    memTestBU.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const hc.mem) (.const hc.mem) (.const hc.mem)
  let c₁ := ZFSet.sep (fun z ↦ ∃ t ∈ codeBase l, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      memTestBU.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀)
    (ZFSet.prod (RandomGuess.checks ∅ (codeBase l)) P.P)
  have hc₁m : c₁ ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hck, hcm, hfdef])
      (prod_mem (RandomGuess.checks_mem (empty_mem M.carrier) hB) hPm)
  refine ⟨c₁, (mem_powersetIn
      (prod_mem (RandomGuess.checks_mem (empty_mem M.carrier) hB) hPm)).mpr
    ⟨hc₁m, ZFSet.sep_subset⟩, fun H hH ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ H := ho ▸ hH.one_mem
  ext t
  rw [ZFSet.mem_inter]
  constructor
  · intro ht
    obtain ⟨c, p, hcp, hpH, heq⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, t₀, ht₀, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    have hmem := (memTestBU.forced_iff
      (check_name ho (TransitiveModel.trans hB ht₀)) hc hc hc hp₀).mp hf H hH hpH
    change val H (check ∅ t) ∈ val H c₀ at hmem
    exact ⟨by rwa [val_check h0] at hmem, ht₀⟩
  · rintro ⟨htc, htB⟩
    have hchk := check_name ho (TransitiveModel.trans hB htB)
    have hmem : val H (check ∅ t) ∈ val H c₀ := by rwa [val_check h0]
    obtain ⟨p, hpH, hf⟩ := (memTestBU.truth hchk hc hc hc hH).mp hmem
    exact Forcing.mem_val.mpr ⟨check ∅ t, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨t, htB, rfl⟩, hH.subset hpH⟩,
        t, htB, p, hH.subset hpH, rfl, hf⟩, hpH, val_check h0 t⟩

/-- Helper: `apply T (pair n ξ)` is definable in `(c, ξ)` for fixed `T, n`. -/
private theorem def_apply_pair_bu {M : CTM.{u}} {T n : ZFSet.{u}}
    (hT : T ∈ M.carrier) (hn : n ∈ M.carrier) :
    Definable2 M.carrier fun c ξ ↦ c = apply T (ZFSet.pair n ξ) := by
  have _ := hT; have _ := hn
  zfdef [def_app, app_mem]

set_option linter.longDeclaration false in
/-- Helper: `BorelTable` mixing at a fixed guide index `n` whenever
`val G (apply f n) ∈ val G (apply g n)` for all generics `G`. -/
private theorem table_mix_at_guide_bu {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X l B : ZFSet.{u}} (cone : BorelConeName P X l B)
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    {T g f : ZFSet.{u}} (hT : BorelTable P X l B T)
    (hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g n)))
    (hT_guide : ∀ G, ∀ _hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier, ∀ A,
      (∃ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair n ξ)) = A) ↔
        A ∈ val G (apply g n))
    (hT_code : ∀ n ∈ aleph1In M.carrier, ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ ξ ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
        ∀ A ∈ val G (apply g n),
          HasEval (M.extend _ hg).carrier X l (val G a) A →
            val G (apply T (ZFSet.pair n ξ)) = A)
    {n : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier)
    (hfn : Name P (apply f n))
    (hf_in : ∀ G, ∀ _hg : IsGeneric P G, val G (apply f n) ∈ val G (apply g n))
    {A : ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable2 M.carrier A)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        A p e → A q e' → e = e') :
    ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∀ G, ∀ _hg : IsGeneric P G, p ∈ G →
        val G (apply T (ZFSet.pair n ξ)) = val G (apply T e) := by
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem
  have hlem := P.le_mem
  have ho : P.one = ∅ := cone.top
  have hoP : P.one ∈ P.P := P.one_mem_P
  have hnm : n ∈ M.carrier := TransitiveModel.trans hκ hn
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName hoP (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have h0N : Name P ∅ := ⟨h0m, by
    rw [isName_iff]; intro z hz; exact (ZFSet.notMem_empty z hz).elim⟩
  have hT_app_m : ∀ ξ ∈ M.carrier, apply T (ZFSet.pair n ξ) ∈ M.carrier :=
    fun ξ hξ ↦ app_mem _ hT.mem _ (pair_mem hnm hξ)
  have hT_app_name : ∀ ξ ∈ aleph1In M.carrier, Name P (apply T (ZFSet.pair n ξ)) :=
    fun ξ hξ ↦ hT.name ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩)
  let IsTarget (q ξ : ZFSet.{u}) : Prop :=
    ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ P.P, P.Le q p ∧ A p (ZFSet.pair n ξ)
  have hIsTarget_def : Definable2 M.carrier IsTarget := by
    unfold IsTarget; zfdef [hA, le_def P]
  have hTgt_uniq {q ξ₁ ξ₂ : ZFSet.{u}} (hq : q ∈ P.P)
      (h1 : IsTarget q ξ₁) (h2 : IsTarget q ξ₂) : ξ₁ = ξ₂ := by
    obtain ⟨hξ₁, p₁, hp₁, hle₁, hA₁⟩ := h1
    obtain ⟨hξ₂, p₂, hp₂, hle₂, hA₂⟩ := h2
    have hcomp : P.Compat p₁ p₂ := ⟨q, hq, hle₁, hle₂⟩
    exact (ZFSet.pair_inj.mp (huniq p₁ hp₁ p₂ hp₂ hcomp _
      ((mem_entries (wide := true)).mpr ⟨hn, hξ₁⟩) _
      ((mem_entries (wide := true)).mpr ⟨hn, hξ₂⟩) hA₁ hA₂)).2
  have hforc_def : Definable3 M.carrier fun q c b ↦
      hasEvalPairTestBU.Forced M.carrier P.P P.le q c b xl ∅ :=
    hasEvalPairTestBU.forced_term (.const hPm) (.const hlem) (.var 0)
      (.var 1) (.var 2) (.const hxl.mem) (.const h0m)
  have hforc_T_def : Definable3 M.carrier fun q c ξ ↦
      hasEvalPairTestBU.Forced M.carrier P.P P.le q c (apply T (ZFSet.pair n ξ)) xl ∅ := by
    have _ := hT.mem
    have h : Definable3 M.carrier fun q c ξ ↦
        ∃ b ∈ M.carrier, b = apply T (ZFSet.pair n ξ) ∧
          hasEvalPairTestBU.Forced M.carrier P.P P.le q c b xl ∅ := by
      zfdef [def_apply_pair_bu hT.mem hnm, hT_app_m, hforc_def]
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, hf⟩ ↦ by
          change _ = apply T (ZFSet.pair n (ρ 2)) at he
          rwa [← he],
       fun hf ↦ ⟨_, hT_app_m _ (hρ 2), rfl, hf⟩⟩
  let Good (q c : ZFSet.{u}) : Prop :=
    c ∈ niceCodeNames M.carrier P.P P.le l ∧
    ((∃ ξ ∈ aleph1In M.carrier, IsTarget q ξ ∧
        hasEvalPairTestBU.Forced M.carrier P.P P.le q c (apply T (ZFSet.pair n ξ)) xl ∅) ∨
     ((∀ q' ∈ P.P, P.Le q' q → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ) ∧
        hasEvalPairTestBU.Forced M.carrier P.P P.le q c (apply f n) xl ∅))
  have hGood_def : Definable2 M.carrier Good := by
    have _ := hfn.mem
    have hf_f : Definable2 M.carrier fun q c ↦
        hasEvalPairTestBU.Forced M.carrier P.P P.le q c (apply f n) xl ∅ :=
      hasEvalPairTestBU.forced_term (.const hPm) (.const hlem) (.var 0)
        (.var 1) (.const hfn.mem) (.const hxl.mem) (.const h0m)
    unfold Good
    zfdef [hIsTarget_def, hforc_T_def, hf_f, le_def P]
  let S := ZFSet.sep (fun q ↦ ∃ c ∈ niceCodeNames M.carrier P.P P.le l, Good q c) P.P
  have hSm : S ∈ M.carrier := sep_mem_of_definable (by zfdef [hGood_def]) hPm
  have hS_dense : ∀ q₀ ∈ P.P, ∃ q ∈ S, P.Le q q₀ := by
    intro q₀ hq₀
    have hpick : ∃ q₁ ∈ P.P, P.Le q₁ q₀ ∧
        ((∃ ξ ∈ aleph1In M.carrier, IsTarget q₁ ξ) ∨
          ∀ q' ∈ P.P, P.Le q' q₁ → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ) := by
      by_cases h : ∃ q' ∈ P.P, P.Le q' q₀ ∧ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ
      · obtain ⟨q₁, hq₁, hle, hξ⟩ := h; exact ⟨q₁, hq₁, hle, .inl hξ⟩
      · push Not at h
        exact ⟨q₀, hq₀, P.le_refl q₀ hq₀, .inr fun q' hq' hle ⟨ξ, hξ, htg⟩ ↦ h q' hq' hle ξ hξ htg⟩
    obtain ⟨q₁, hq₁, hq₁0, hbr⟩ := hpick
    obtain ⟨G, hG, hq₁G⟩ := exists_generic M P hq₁
    have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
    have hreal : ∀ t ∈ tuples (M.extend P hG).carrier X l,
        apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := fun t ht ↦ by
      have htf := (mem_tuples (hsub cone.hx) cone.hl).mp ht
      exact apply_mem_codomain (ZFSet.mem_funs.mp (hreals _ (apply_mem_codomain htf hl0)))
        (zfNat_mem_omega 0)
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hG.one_mem, val_check (ho ▸ hG.one_mem), val_check (ho ▸ hG.one_mem)]
    have hget_code : ∀ {b : ZFSet.{u}}, Name P b → val G b ∈ val G (apply g n) →
        ∃ q ∈ G, P.Le q q₁ ∧ ∃ c ∈ niceCodeNames M.carrier P.P P.le l,
          hasEvalPairTestBU.Forced M.carrier P.P P.le q c b xl ∅ := by
      intro b hb hbg
      have hbB := (mem_positives.mp ((hgFil G hG n hn).sub _ hbg).1).1
      obtain ⟨C, hCm, hCE⟩ := exists_code_of_borel (hsub cone.hx) cone.hl hl0 hreal hbB
      obtain ⟨c₀, hc₀m, hc₀n, rfl⟩ := hCm
      obtain ⟨c₁, hc₁P, hc₁_val⟩ := clip_to_codeBase_bu ho hlv ⟨hc₀m, hc₀n⟩
      have hc₁_eq : val G c₁ = val G c₀ := by
        rw [hc₁_val G hG]
        exact ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
          fun h ↦ ZFSet.mem_inter.mpr ⟨h, hCE.1 h⟩⟩
      obtain ⟨c, hc, hval_eq⟩ := niceCodeNames_represents ho hlv
        (isName_of_mem_checkPool ho (codeBase_mem hlv) hc₁P)
        (fun H hH ↦ by rw [hc₁_val H hH]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      have hcN : Name P c := niceCodeName_isName ho hlv hc
      have htest : hasEvalPairTestBU.test (M.extend P hG).carrier
          (val G c) (val G b) (val G xl) (val G ∅) :=
        ⟨X, hsub cone.hx, l, hsub hlv, hxlV, by rwa [hval_eq G hG, hc₁_eq]⟩
      obtain ⟨q₂, hq₂G, hf₂⟩ := (hasEvalPairTestBU.truth hcN hb hxl h0N hG).mp htest
      obtain ⟨q, hqG, hqq₁, hqq₂⟩ := hG.directed hq₁G hq₂G
      exact ⟨q, hqG, hqq₁, c, hc,
        (hasEvalPairTestBU.forced_iff hcN hb hxl h0N (hG.subset hqG)).mpr
          fun H hH hqH ↦ (hasEvalPairTestBU.forced_iff hcN hb hxl h0N (hG.subset hq₂G)).mp hf₂
            H hH (hH.upward hqH (hG.subset hq₂G) hqq₂)⟩
    rcases hbr with ⟨ξ, hξ, hTgt⟩ | hnone
    · have hbn := hT_app_name ξ hξ
      have hbg : val G (apply T (ZFSet.pair n ξ)) ∈ val G (apply g n) :=
        (hT_guide G hG n hn _).mp ⟨ξ, hξ, rfl⟩
      obtain ⟨q, hqG, hqq₁, c, hc, hf⟩ := hget_code hbn hbg
      have hTgt_q : IsTarget q ξ := by
        obtain ⟨hξ', p, hp, hle, hA'⟩ := hTgt; exact ⟨hξ', p, hp, hqq₁.trans hle, hA'⟩
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hc, .inl ⟨ξ, hξ, hTgt_q, hf⟩⟩,
        hqq₁.trans hq₁0⟩
    · obtain ⟨q, hqG, hqq₁, c, hc, hf⟩ := hget_code hfn (hf_in G hG)
      have hnone_q : ∀ q' ∈ P.P, P.Le q' q → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ :=
        fun q' hq' hle ↦ hnone q' hq' (hle.trans hqq₁)
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hc, .inr ⟨hnone_q, hf⟩⟩,
        hqq₁.trans hq₁0⟩
  obtain ⟨E, hE, hES, hEmax⟩ := exists_max_antichain_in_subset P hSm ZFSet.sep_subset
  have hE_predense : ∀ r ∈ P.P, ∃ q ∈ E, P.Compat r q := fun r hr ↦ by
    obtain ⟨q₀, hq₀S, hq₀r⟩ := hS_dense r hr
    obtain ⟨q, hqE, w, hw, hwk, hwq⟩ := hEmax q₀ hq₀S
    exact ⟨q, hqE, w, hw, hwk.trans hq₀r, hwq⟩
  obtain ⟨hEm, hEanti⟩ := (mem_antichainsIn P).mp hE
  have hEP : E ⊆ P.P := fun _ hq ↦ ZFSet.sep_subset (hES hq)
  obtain ⟨cfn, hcfn_m, hcfn_f, hcfn_spec⟩ :=
    exists_selector_of_definable hEm hNC hGood_def fun q hq ↦ (ZFSet.mem_sep.mp (hES hq)).2
  let c_mix := ZFSet.sep (fun z ↦ ∃ w ∈ codeBaseCk l, ∃ r ∈ P.P,
    z = ZFSet.pair w r ∧ ∃ q ∈ E, P.Le r q ∧ ∃ r' ∈ P.P, P.Le r r' ∧
      ZFSet.pair w r' ∈ apply cfn q)
    (ZFSet.prod (codeBaseCk l) P.P)
  have hc_mix_m : c_mix ∈ M.carrier := by
    have _ := hcfn_m; have _ := hEm
    exact sep_mem_of_definable (by zfdef [def_app, app_mem, le_def P]) (prod_mem hC hPm)
  have hc_mix_name : Name P c_mix := ⟨hc_mix_m, by
    rw [isName_iff]; intro z hz
    obtain ⟨-, w, hw, r, hr, rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨w₀, hw₀, rfl⟩ := RandomGuess.mem_checks.mp hw
    exact ⟨check ∅ w₀, r, rfl, hr,
      (check_name ho (TransitiveModel.trans (codeBase_mem hlv) hw₀)).isName⟩⟩
  have hcmix_val : ∀ G, ∀ _hg : IsGeneric P G,
      ∀ q ∈ E, q ∈ G → val G c_mix = val G (apply cfn q) := by
    intro G hg q hqE hqG
    have hcq : apply cfn q ∈ niceCodeNames M.carrier P.P P.le l :=
      apply_mem_codomain hcfn_f hqE
    obtain ⟨_, hcq_sub, _⟩ := (mem_niceCodeNames hPm hlv).mp hcq
    ext x
    constructor
    · intro hx
      obtain ⟨w, r, hwr, hrG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨-, w₀, -, r₀, -, hpair, q', hq'E, hreq, r', hr'P, hrr', hmem'⟩ := ZFSet.mem_sep.mp hwr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hq'G : q' ∈ G := hg.upward hrG (hEP hq'E) hreq
      have hqq' : q' = q := by
        by_contra hne
        exact hEanti.2 q' hq'E q hqE hne
          (let ⟨z, hzG, hz1, hz2⟩ := hg.directed hq'G hqG; ⟨z, hg.subset hzG, hz1, hz2⟩)
      subst hqq'
      exact Forcing.mem_val.mpr ⟨w, r', hmem', hg.upward hrG hr'P hrr', rfl⟩
    · intro hx
      obtain ⟨w, r, hwr, hrG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨hwC, hrP⟩ := ZFSet.pair_mem_prod.mp (hcq_sub hwr)
      obtain ⟨z, hzG, hzr, hzq⟩ := hg.directed hrG hqG
      have hzP := hg.subset hzG
      exact Forcing.mem_val.mpr ⟨w, z, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hwC, hzP⟩, w, hwC, z, hzP, rfl, q, hqE, hzq, r, hrP, hzr, hwr⟩,
        hzG, rfl⟩
  have hcmix_sub : ∀ G, ∀ hg : IsGeneric P G, val G c_mix ⊆ codeBase l := by
    intro G hg
    have hD_Em : ZFSet.sep (fun r ↦ ∃ q ∈ E, P.Le r q) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [le_def P]) hPm
    obtain ⟨r, hrG, hrD⟩ := hg.meets_dense _ hD_Em fun r₀ hr₀ ↦ by
      obtain ⟨q, hqE, w, hw, hwr, hwq⟩ := hE_predense r₀ hr₀
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hwr⟩
    obtain ⟨q, hqE, hrq⟩ := (ZFSet.mem_sep.mp hrD).2
    have hqG : q ∈ G := hg.upward hrG (hEP hqE) hrq
    rw [hcmix_val G hg q hqE hqG]
    have hcq := apply_mem_codomain hcfn_f hqE
    intro x hx
    obtain ⟨w, s, hws, hsG, rfl⟩ := Forcing.mem_val.mp hx
    have hwC : w ∈ codeBaseCk l :=
      (ZFSet.pair_mem_prod.mp (((mem_niceCodeNames hPm hlv).mp hcq).2.1 hws)).1
    obtain ⟨w₀, hw₀, rfl⟩ := RandomGuess.mem_checks.mp hwC
    rwa [val_check (ho ▸ hg.one_mem)]
  obtain ⟨a_mix, ha_mix, hval_amix⟩ := niceCodeNames_represents ho hlv hc_mix_name hcmix_sub
  obtain ⟨ξ_mix, hξ_mix, hmix_eq⟩ := hT_code n hn a_mix ha_mix
  refine ⟨ξ_mix, hξ_mix, fun p hp e he hAe G hg hpG ↦ ?_⟩
  obtain ⟨ξ, hξ, rfl⟩ := hnum p hp e he hAe
  have hD_Em : ZFSet.sep (fun r ↦ ∃ q ∈ E, P.Le r q) P.P ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [le_def P]) hPm
  obtain ⟨r, hrG, hrD⟩ := hg.meets_dense _ hD_Em fun r₀ hr₀ ↦ by
    obtain ⟨q, hqE, w, hw, hwr, hwq⟩ := hE_predense r₀ hr₀
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hwr⟩
  obtain ⟨q, hqE, hrq⟩ := (ZFSet.mem_sep.mp hrD).2
  have hqG : q ∈ G := hg.upward hrG (hEP hqE) hrq
  have hcN : Name P (apply cfn q) := niceCodeName_isName ho hlv (apply_mem_codomain hcfn_f hqE)
  have hxlV : val G xl = ZFSet.pair X l := by
    rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
  obtain ⟨w, hwG, hwp, hwq⟩ := hg.directed hpG hqG
  have hTgt_w : IsTarget w ξ := ⟨hξ, p, hp, hwp, hAe⟩
  rcases (hcfn_spec q hqE).2 with ⟨ξ', hξ', hTgt_q, hforc⟩ | ⟨hnone, -⟩
  · have hξeq : ξ' = ξ :=
      hTgt_uniq (hg.subset hwG)
        (let ⟨h1, p', hp', hle', hA'⟩ := hTgt_q; ⟨h1, p', hp', hwq.trans hle', hA'⟩)
        hTgt_w
    subst hξeq
    have htest := (hasEvalPairTestBU.forced_iff hcN (hT_app_name ξ' hξ') hxl h0N (hEP hqE)).mp
      hforc G hg hqG
    obtain ⟨X', -, l', -, hxl', hEv⟩ := htest
    rw [hxlV] at hxl'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxl'
    have hEv' : HasEval (M.extend P hg).carrier X l (val G a_mix)
        (val G (apply T (ZFSet.pair n ξ'))) := by
      rwa [hval_amix G hg, hcmix_val G hg q hqE hqG]
    exact hmix_eq G hg _ ((hT_guide G hg n hn _).mp ⟨ξ', hξ', rfl⟩) hEv'
  · exact (hnone w (hg.subset hwG) hwq ⟨ξ, hξ, hTgt_w⟩).elim

set_option linter.longDeclaration false in
/-- Every `BorelConeName P X l B` (with `∅ ∈ l`, `X ⊆ ω^ω`, `CHIn`, `|P| ≤ ℵ₁`)
admits a complete `BorelTable P X l B T` whose guide fibers are maximal
(`IsBorelUltra`) and which supports simultaneous antichain mixing at every
guide index `n ∈ aleph1In M.carrier`. -/
theorem exists_borel_table_ultra_with_mix {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X l B : ZFSet.{u}} (cone : BorelConeName P X l B)
    (hCH : CHIn M.carrier) (hsize : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u}) :
    ∃ T, BorelTable P X l B T ∧
      (∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier, ∃ F,
        IsBorelUltra (M.extend _ hg).carrier X l (val G B) F ∧
        ∀ A ∈ F, ∃ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair n ξ)) = A) ∧
      ∀ n ∈ aleph1In M.carrier, ∀ A : ZFSet.{u} → ZFSet.{u} → Prop,
        Definable2 M.carrier A →
        (∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
          ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ) →
        (∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q →
          ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
            A p e → A q e' → e = e') →
        ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
          ∀ G, ∀ _hg : IsGeneric P G, p ∈ G →
            val G (apply T (ZFSet.pair n ξ)) = val G (apply T e) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem
  have hlem := P.le_mem
  have ho : P.one = ∅ := cone.top
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hNC_size := niceCodeNames_size hCH cone.ccc hsize cone.hl
  have hBsub : ∀ G, IsGeneric P G → val G B ⊆ D := fun G hg ↦ by
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    change val G B ⊆ tuples M.carrier X l
    rw [← tuples_eq_ground cone.hx cone.hl hg]
    exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1
  obtain ⟨b₀, hb₀, hb₀_val⟩ := normalize_to_checkPool ho hD cone.bName hBsub
  let basePool := insert b₀
    (ZFSet.sep (fun c ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l, c = decPos P X l B a)
      (checkPool M P D))
  have hd_dec := def_decPos cone
  have hbm : b₀ ∈ M.carrier := TransitiveModel.trans hCP hb₀
  have hbp_mem : basePool ∈ M.carrier :=
    insert_mem hbm (sep_mem_of_definable (by zfdef [hd_dec]) hCP)
  have hbp_sub : basePool ⊆ checkPool M P D :=
    fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hb₀) (ZFSet.sep_subset ·)
  obtain ⟨ncInj, _, hncF, hncI⟩ := hNC_size
  let R (n c : ZFSet.{u}) : Prop :=
    (∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∈ ncInj ∧ c = decPos P X l B a) ∨
    ((∀ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∉ ncInj) ∧ c = b₀)
  have hR : Definable2 M.carrier R := by unfold R; zfdef [hd_dec]
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hκ hbp_mem hR fun n _ ↦ by
    by_cases h : ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∈ ncInj
    · obtain ⟨a, ha, hap⟩ := h
      exact ⟨decPos P X l B a, ZFSet.mem_insert_of_mem b₀
        (ZFSet.mem_sep.mpr ⟨decPos_mem_checkPool cone (TransitiveModel.trans hNC ha), a, ha, rfl⟩),
        .inl ⟨a, ha, hap, rfl⟩⟩
    · push Not at h
      exact ⟨b₀, ZFSet.mem_insert b₀ _, .inr ⟨h, rfl⟩⟩
  have hf_onto : ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ n ∈ aleph1In M.carrier, apply f n = decPos P X l B a := by
    intro a ha
    let n := apply ncInj a
    have hn : n ∈ aleph1In M.carrier := apply_mem_codomain hncF ha
    have h2 : ZFSet.pair a n ∈ ncInj := graph hncF ha
    refine ⟨n, hn, ?_⟩
    rcases hfr n hn with ⟨a', ha', hap', heq⟩ | ⟨hno, -⟩
    · rw [heq, hncI a' ha' a ha n hn hap' h2]
    · exact (hno a ha h2).elim
  have hf_pos : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      val G (apply f n) ∈ (cone.poset hg).P := by
    intro G hg n hn
    rcases hfr n hn with ⟨a, ha, -, heq⟩ | ⟨-, heq⟩
    · rw [heq]; exact val_decPos_mem cone ha hg
    · rw [heq, hb₀_val G hg]; exact mem_restrictBelow.mpr ⟨cone.pos G hg, fun _ h ↦ h⟩
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName P.one_mem_P (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have hprinc_def : Definable2 M.carrier fun y b ↦ y = princFilterName P X l B b := by
    have hdec_m : ∀ x ∈ M.carrier, decPos P X l B x ∈ M.carrier :=
      fun x hx ↦ TransitiveModel.trans hCP (decPos_mem_checkPool cone hx)
    refine CaptureTraces.definable_op₁ (princFilterName P X l B)
      (fun b hb ↦ by
        have hf2 : Definable2 M.carrier fun p c ↦
            princMemTest.Forced M.carrier P.P P.le p c b b b :=
          princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
            (.const hb) (.const hb) (.const hb)
        dsimp only [princFilterName]
        exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCP hPm)) ?_
    have hf3 : Definable3 M.carrier fun p c b ↦
        princMemTest.Forced M.carrier P.P P.le p c b b b :=
      princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
        (.var 2) (.var 2) (.var 2)
    have hpr := prod_mem hCP hPm
    have h : Definable2 M.carrier fun z b ↦
        z ∈ ZFSet.prod (checkPool M P D) P.P ∧
        ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
          z = ZFSet.pair (decPos P X l B a) p ∧
            princMemTest.Forced M.carrier P.P P.le p (decPos P X l B a) b b b := by
      zfdef [hd_dec, hdec_m, hf3]
    exact h.of_iff fun _ _ ↦ by
      change (_ ∈ _ ∧ _) ↔ _ ∈ princFilterName P X l B _
      dsimp only [princFilterName]
      rw [ZFSet.mem_sep]
  have hultra_ext : ∀ n ∈ aleph1In M.carrier,
      ∃ u' ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P),
        isBorelUltraReq.Forced M.carrier P.P P.le P.one u'
          (princFilterName P X l B (apply f n)) B xl := by
    intro n hn
    have hbn := hbp_sub (apply_mem_codomain hff hn)
    have hpn := (princFilterName_spec cone hl0 hreals hbn).1
    obtain ⟨u, huN, hu_test⟩ := isBorelUltraReq.maximum hpn cone.bName hxl fun G hg ↦ by
      have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
      have hCH_ext : CHIn (M.extend P hg).carrier :=
        ccc_small_preserves_chIn P cone.ccc hsize hCH hg
      have hinj_ext := positives_size_aleph1 hCH_ext (hsub cone.hx) cone.hl
      have hF0_fil : BorelFilter (M.extend P hg).carrier X l (val G B)
          (val G (princFilterName P X l B (apply f n))) := by
        rw [(princFilterName_spec cone hl0 hreals hbn).2 G hg]
        obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp (hf_pos G hg n hn)
        exact principalFilter_isBorelFilter (hsub cone.hx) (hsub hlv) (cone.pos G hg) hp hAB
      have hF0_m : val G (princFilterName P X l B (apply f n)) ∈ (M.extend P hg).carrier :=
        hpn.value hg
      obtain ⟨F, hFm, hFsub, hFu⟩ := exists_borelUltra_extending
        (hsub cone.hx) (hsub hlv) (cone.pos G hg) hinj_ext hF0_m hF0_fil
      have hxlV : val G xl = ZFSet.pair X l := by
        rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
      refine ⟨F, hFm, ?_⟩
      rw [hxlV]
      exact (isBorelUltraReq_iff (hsub cone.hx) cone.hl hl0 hreals hFm).mpr ⟨hFsub, hFu⟩
    -- Normalize `u` to a subset of `checkPool M P D × P.P`.
    let u' := ZFSet.sep (fun z ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
      z = ZFSet.pair (decPos P X l B a) p ∧
        memTestBU.Forced M.carrier P.P P.le p (decPos P X l B a) u u u)
      (ZFSet.prod (checkPool M P D) P.P)
    have hu'm : u' ∈ M.carrier := by
      have hdec_m : ∀ x ∈ M.carrier, decPos P X l B x ∈ M.carrier :=
        fun x hx ↦ TransitiveModel.trans hCP (decPos_mem_checkPool cone hx)
      have hf2 : Definable2 M.carrier fun p c ↦
          memTestBU.Forced M.carrier P.P P.le p c u u u :=
        memTestBU.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
          (.const huN.mem) (.const huN.mem) (.const huN.mem)
      exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCP hPm)
    have hu'pow : u' ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P) :=
      (mem_powersetIn (prod_mem hCP hPm)).mpr ⟨hu'm, ZFSet.sep_subset⟩
    have hu'N : Name P u' := ⟨hu'm, isName_iff.mpr fun z hz ↦ by
      obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool ho hD hc).isName⟩⟩
    have hu'_val : ∀ G, ∀ hg : IsGeneric P G, val G u' = val G u := fun G hg ↦ by
      have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
      have hxlV : val G xl = ZFSet.pair X l := by
        rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
      have hUu : IsBorelUltra (M.extend P hg).carrier X l (val G B) (val G u) :=
        ((isBorelUltraReq_iff (hsub cone.hx) cone.hl hl0 hreals (huN.value hg)).mp
          (by rw [← hxlV]; exact hu_test G hg)).2
      ext A; constructor
      · intro hA
        obtain ⟨c, p, hcp, hpG, rfl⟩ := Forcing.mem_val.mp hA
        obtain ⟨-, a, ha, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp hcp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hcN := isName_of_mem_checkPool ho hD
          (decPos_mem_checkPool cone (TransitiveModel.trans hNC ha))
        exact (memTestBU.forced_iff hcN huN huN huN hp₀).mp hf G hg hpG
      · intro hA
        obtain ⟨hAp, hAB⟩ := hUu.sub A hA
        obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone hl0 hreals hg
          (mem_restrictBelow.mpr ⟨hAp, hAB⟩)
        have hcCP := decPos_mem_checkPool cone (TransitiveModel.trans hNC ha)
        have hcN := isName_of_mem_checkPool ho hD hcCP
        obtain ⟨p, hpG, hf⟩ := (memTestBU.truth hcN huN huN huN hg).mp
          (show val G (decPos P X l B a) ∈ val G u by rwa [hval])
        exact Forcing.mem_val.mpr ⟨decPos P X l B a, p, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hcCP, hg.subset hpG⟩, a, ha, p, hg.subset hpG, rfl, hf⟩,
          hpG, hval⟩
    refine ⟨u', hu'pow,
      (isBorelUltraReq.forced_iff hu'N hpn cone.bName hxl P.one_mem_P).mpr fun G hg _ ↦ ?_⟩
    rw [hu'_val G hg]; exact hu_test G hg
  let UR (n u' : ZFSet.{u}) : Prop :=
    ∃ b ∈ basePool, ZFSet.pair n b ∈ f ∧
      isBorelUltraReq.Forced M.carrier P.P P.le P.one u'
        (princFilterName P X l B b) B xl
  have hUR_def : Definable2 M.carrier UR := by
    have _ := hfm; have _ := hbp_mem
    have hfp : Definable2 M.carrier fun u' p₀ ↦
        isBorelUltraReq.Forced M.carrier P.P P.le P.one u' p₀ B xl :=
      isBorelUltraReq.forced_term (.const hPm) (.const hlem) (.const P.one_mem)
        (.var 0) (.var 1) (.const cone.bName.mem) (.const hxl.mem)
    have hpr_m : ∀ b ∈ M.carrier, princFilterName P X l B b ∈ M.carrier := fun b hb ↦ by
      have hd_dec := def_decPos cone
      have hdec_m : ∀ x ∈ M.carrier, decPos P X l B x ∈ M.carrier :=
        fun x hx ↦ TransitiveModel.trans hCP (decPos_mem_checkPool cone hx)
      have hf2 : Definable2 M.carrier fun p c ↦
          princMemTest.Forced M.carrier P.P P.le p c b b b :=
        princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
          (.const hb) (.const hb) (.const hb)
      dsimp only [princFilterName]
      exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCP hPm)
    have h : Definable2 M.carrier fun n u' ↦
        ∃ b ∈ basePool, ZFSet.pair n b ∈ f ∧
          ∃ p₀ ∈ M.carrier, p₀ = princFilterName P X l B b ∧
            isBorelUltraReq.Forced M.carrier P.P P.le P.one u' p₀ B xl := by
      zfdef [hprinc_def, hpr_m, hfp]
    exact h.of_iff fun ρ hρ ↦
      exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
         fun hf ↦ ⟨_, hpr_m b (TransitiveModel.trans hbp_mem hb), rfl, hf⟩⟩
  obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hκ
    (powersetIn_mem (prod_mem hCP hPm)) hUR_def fun n hn ↦ by
      obtain ⟨u', hu'pow, hf⟩ := hultra_ext n hn
      exact ⟨u', hu'pow, apply f n, apply_mem_codomain hff hn, graph hff hn, hf⟩
  have hgName : ∀ n ∈ aleph1In M.carrier, Name P (apply g n) := fun n hn ↦ by
    have hpow := apply_mem_codomain hgf hn
    obtain ⟨hm, hsub⟩ := (mem_powersetIn (prod_mem hCP hPm)).mp hpow
    exact ⟨hm, isName_iff.mpr fun z hz ↦ by
      obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool ho hD hc).isName⟩⟩
  have hgUltra : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      val G (princFilterName P X l B (apply f n)) ⊆ val G (apply g n) ∧
      IsBorelUltra (M.extend _ hg).carrier X l (val G B) (val G (apply g n)) := by
    intro G hg n hn
    obtain ⟨b, -, hnb, hf⟩ := hgr n hn
    have hbeq : b = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hff) hnb).symm
    subst hbeq
    have hbn := hbp_sub (apply_mem_codomain hff hn)
    have hpn := (princFilterName_spec cone hl0 hreals hbn).1
    have htest := (isBorelUltraReq.forced_iff (hgName n hn) hpn cone.bName hxl P.one_mem_P).mp
      hf G hg hg.one_mem
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
    rw [hxlV] at htest
    exact (isBorelUltraReq_iff (hsub cone.hx) cone.hl hl0 hreals ((hgName n hn).value hg)).mp htest
  have hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g n)) :=
    fun G hg n hn ↦ (hgUltra G hg n hn).2.toBorelFilter
  have hf_in : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      val G (apply f n) ∈ val G (apply g n) := fun G hg n hn ↦ by
    apply (hgUltra G hg n hn).1
    have hbn := hbp_sub (apply_mem_codomain hff hn)
    rw [(princFilterName_spec cone hl0 hreals hbn).2 G hg]
    obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp (hf_pos G hg n hn)
    exact mem_self_principalFilter hp hAB
  obtain ⟨T, hT, hT_guide, hT_code⟩ := exists_borel_table_of_guides_code cone hCH hsize hl0 hreals
    hgm (isFunction_of_isFunc hgf) (fun n hn ↦ (dom_eq_of_isFunc hgf).symm ▸ hn)
    hgName hgFil
    (fun G hg A hA ↦ by
      obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone hl0 hreals hg hA
      obtain ⟨n, hn, hfn⟩ := hf_onto a ha
      refine ⟨n, hn, ?_⟩
      have hmem := hf_in G hg n hn
      rwa [hfn, hval] at hmem)
  refine ⟨T, hT,
    fun G hg n hn ↦ ⟨val G (apply g n), (hgUltra G hg n hn).2,
      fun A hAF ↦ (hT_guide G hg n hn A).mpr hAF⟩,
    fun n hn A hA hnum huniq ↦ ?_⟩
  have hbn := hbp_sub (apply_mem_codomain hff hn)
  exact table_mix_at_guide_bu cone hl0 hreals hT hgFil hT_guide hT_code hn
    (isName_of_mem_checkPool cone.top hD hbn) (fun G hg ↦ hf_in G hg n hn) hA hnum huniq

end UniformUltra

end TopologyByExample.Forcing.CaptureWideModels
