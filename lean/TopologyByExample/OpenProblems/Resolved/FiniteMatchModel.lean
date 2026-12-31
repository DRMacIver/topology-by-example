/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InaccessibleModel
public import TopologyByExample.OpenProblems.Resolved.FiniteMatchForcing

/-!
# A model with finite matches in which the continuum is a regular limit cardinal

After adding `κ` Cohen reals to a model in which `κ` is supercompact, `κ` is the continuum, it is
still a regular limit cardinal, and small families of sequences of pairwise disjoint finite partial
functions have a common match.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteMatch

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry CohenMatch InaccessibleContinuum

/-- For every family of sequences of disjoint finite partial functions on an element of `κ` there
is one subset whose characteristic function extends a member of each sequence. -/
def FiniteMatchIn (N : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ R ∈ N, ∀ S ∈ N, IsFamily α R S → ∃ g ∈ N, ∀ ξ ∈ α, ∃ k ∈ ZFSet.omega, ∀ η ∈ α,
    (Bit R ξ k η → η ∈ g) ∧ (Bit S ξ k η → η ∉ g)

/-- Inside a transitive model, some regular limit cardinal is equipotent to the reals and has the
finite matching property. -/
def HypothesisIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ κ ∈ N, ZFSet.IsOrdinal κ ∧ HasInjectionIn N κ (powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (powersetIn N ZFSet.omega) κ ∧ (∀ α ∈ κ, ¬ HasInjectionIn N κ α) ∧
    (∀ α ∈ κ, ∃ β ∈ κ, ¬ HasInjectionIn N β α) ∧ BoundedIn N κ ∧ FiniteMatchIn N κ

/-- Small families have a common match in the extension. -/
theorem finiteMatchIn_extension (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hreg : IsRegularCardinalIn M.carrier κ) (hω : ZFSet.omega ∈ κ)
    (hlim : ∀ β ∈ κ, cardSuccIn M.carrier β ∈ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    FiniteMatchIn (M.extend _ hG).carrier κ := by
  intro α hα R hR S hS hRS
  let P := cohenPoset M.carrier κ hκ
  let E := (M.extend P hG).carrier
  have up {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ E := subset_genericExtension P hG.one_mem hx
  have ho : ZFSet.omega ∈ M.carrier := omega_mem
  have hαM := trans hκ hα
  obtain ⟨μ, hμ, hμc, hωμ, hαμ⟩ := exists_size M hκ hreg hω hlim hα
  have hμM := trans hκ hμ
  let V := (cohenPoset M.carrier μ hμM).P
  have hV : V ∈ M.carrier := (cohenPoset M.carrier μ hμM).P_mem
  have hW : ZFSet.prod α ZFSet.omega ∈ M.carrier := prod_mem hαM ho
  let F := ZFSet.pairSep (Codes α R S) (ZFSet.prod α ZFSet.omega) V
  have hF : F ∈ E := pairSep_mem (codes_def (up hαM) hR hS) (up hW) (up hV)
  have hFi (d v) (hd : d ∈ ZFSet.prod α ZFSet.omega) (hv : v ∈ V) :
      ZFSet.pair d v ∈ F ↔ Codes α R S d v := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨d, hd, v, hv, rfl, h⟩⟩
    rintro ⟨_, _, _, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨H, hH, γ, hγ, hb, hhit⟩ := exists_bounded_hits M hκ hreg hω hG
    (prod_mem hW hV) hμ hμc hωμ
    (hasInjectionIn_prod_of_bounds hμM hμc hωμ hW hV
      (hasInjectionIn_prod_of_bounds hμM hμc hωμ hαM ho (hasInjectionIn_of_subset hαM hαμ)
        (hasInjectionIn_of_subset ho hωμ)) (hasInjectionIn_cohenPoset_card hμM hμc hωμ)) hF
  obtain ⟨j, hj, hji, hjγ⟩ := exists_shift hκ hreg hω hγ hμ
  let c := ZFSet.sUnion (genericSet P G)
  have hc : c ∈ E := sUnion_mem (genericSet_mem_genericExtension P hG.toIsFilter)
  have hcm {x : ZFSet.{u}} : x ∈ c ↔ ∃ p ∈ G, x ∈ p := by
    rw [ZFSet.mem_sUnion]
    exact exists_congr fun p ↦ and_congr_left' (mem_genericSet hG.subset)
  have hcf {i n b b' : ZFSet.{u}} (h : Bit c i n b) (h' : Bit c i n b') : b = b' := by
    obtain ⟨p, hp, h⟩ := hcm.mp h
    obtain ⟨q, hq, h'⟩ := hcm.mp h'
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ((mem_cohenPoset_P hκ).mp (hG.subset hr)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff hκ).mp hrp).2.2 h) (((cohenPoset_le_iff hκ).mp hrq).2.2 h')
  have h01 : zfNat.{u} 1 ≠ zfNat 0 := zfNat_ne_of_ne one_ne_zero
  have hd : Definable1 E (fun η ↦ ∃ i ∈ E, ZFSet.pair η i ∈ j ∧
      Bit c i (zfNat 0) (zfNat 1)) :=
    DefinablePred.ex ((Delta0Pred.pair_mem_const trans nonempty (up hj) 1 0).toDefinable.and
      ((((bit_def 0 3 1 2).spec hc).spec (up (trans ho (zfNat_mem_omega 0)))).spec
        (up (trans ho (zfNat_mem_omega 1)))))
  refine ⟨_, sep_mem_of_definable hd (up hαM), fun ξ hξ ↦ ?_⟩
  obtain ⟨r, hr, k, hk, v, hv, ⟨a, haP, haH, hra⟩, hm⟩ :=
    hG.meets_of_refinements (decides_def M P hαM hV hH hj (trans hαM hξ)) fun p hp ↦
      exists_decides M hκ hG hμM hαμ hji hjγ hb hhit hFi hRS hξ hp
  have hdk := ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩
  have hcode := (hFi _ _ hdk hv).mp ((hhit _ (ZFSet.pair_mem_prod.mpr ⟨hdk, hv⟩)).mpr
    ⟨a, hG.upward hr haP hra, haH⟩)
  refine ⟨k, hk, fun η hη ↦ ⟨fun h ↦ ?_, fun h h' ↦ ?_⟩⟩
  · obtain ⟨i, hi, hb⟩ := (hm η hη).1 ((hcode η hη).1.mpr h)
    exact ZFSet.mem_sep.mpr ⟨hη, i, snd_mem (trans (up hj) hi), hi, hcm.mpr ⟨r, hr, hb⟩⟩
  · obtain ⟨i, hi, hb⟩ := (hm η hη).2 ((hcode η hη).2.mpr h)
    obtain ⟨-, i', -, hi', hb'⟩ := ZFSet.mem_sep.mp h'
    rw [(isFunction_of_isFunc hji.1).2 _ _ _ hi' hi] at hb'
    exact h01 (hcf hb' (hcm.mpr ⟨r, hr, hb⟩))

/-- A model with a supercompact cardinal has an extension satisfying the principle. -/
theorem exists_model (M : CTM.{u}) {κ : ZFSet.{u}} (h : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{u}, HypothesisIn N.carrier := by
  obtain ⟨hreg, hpow, -⟩ := isStronglyInaccessibleIn_of_isSupercompactIn h
  have hκ := h.1
  have hω := h.2.1
  have hωκ : ZFSet.omega ⊆ κ := hreg.2.1
  have hκo := hreg.1.1
  have hlim (β : ZFSet.{u}) (hβ : β ∈ κ) : cardSuccIn M.carrier β ∈ κ := by
    have hβM := trans hκ hβ
    have hs := cardSuccIn_mem hβM
    obtain ⟨γ, hγ, hi⟩ := hpow β hβ
    have hγM := trans hκ hγ
    have hsγ := hasInjectionIn_trans hs (powersetIn_mem hβM) hγM
      (hasInjectionIn_cardSuccIn_powersetIn hβM) hi
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hβM) hκo with h | h | h
    · exact h
    · exact (hreg.1.2 γ hγ (h ▸ hsγ)).elim
    · exact (hreg.1.2 γ hγ (hasInjectionIn_trans hκ hs hγM (hasInjectionIn_of_subset hκ
        ((isOrdinal_cardSuccIn hβM).isTransitive _ h)) hsγ)).elim
  have hseq := hasInjectionIn_sequences h hlim
  let P := cohenPoset M.carrier κ hκ
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  have hanti := FanReflection.hasInjectionIn_antichains hκ hωκ hseq P hccc
    (hasInjectionIn_cohenPoset_card hκ hreg.1 hωκ)
  have hA := antichainsIn_mem P
  have hW : ZFSet.omega ∈ M.carrier := omega_mem
  have hF := funsIn_mem hW hA
  have hbound := hasInjectionIn_trans hF (funsIn_mem hW hκ) hκ
    (hasInjectionIn_funsIn_of_codomain hW hA hκ hanti) hseq
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have up {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ N.carrier :=
    subset_genericExtension P hG.one_mem hx
  have hPN : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  refine ⟨N, κ, up hκ, hκo, cohenPoset_hasInjectionIn_powersetIn_omega M hκ hG, ?_,
    (ccc_preserves_cardinals M P hccc hG hκ hreg.1).2, fun α hα ↦ ?_,
    boundedIn_extension M hκ hreg hω hlim hG, finiteMatchIn_extension M hκ hreg hω hlim hG⟩
  · obtain ⟨f, hf, hfi⟩ := hbound
    exact hasInjectionIn_trans hPN (up hF) (up hκ)
      (ccc_powersetIn_injects_funsIn_antichains M P hG hW) ⟨f, up hf, hfi⟩
  · have hαM := trans hκ hα
    exact ⟨_, hlim α hα, (ccc_preserves_cardinals M P hccc hG (cardSuccIn_mem hαM)
      (isCardinalIn_cardSuccIn hαM)).2 α (mem_cardSuccIn_of_isOrdinal hαM (hκo.mem hα))⟩

end TopologyByExample.OpenProblems.Resolved.FiniteMatch
