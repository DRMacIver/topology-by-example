/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Recipe
import TopologyByExample.Forcing.CohenSymmetry.Bounds
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.Layer026
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Bookkeeping for the iteration of length `ω₂`

Under CH the names for all conditions and reals of an iteration of length `ω₂` belong to a set of
size `ℵ₂` in the ground model. A function in the ground model takes each of its elements as a value
at cofinally many stages.

* `exists_cofinal_function`: a function on `ω₂` which takes each value cofinally often.
* `exists_catalogue_book`: a catalogue with such a function.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel Hechler

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {C U : ZFSet.{u}}

/-- A function on `ω₂` in the model which takes each element of a given set of size at most `ℵ₂` as
a value at cofinally many arguments. -/
theorem exists_cofinal_function (hC : C ∈ M) (hne : C.Nonempty)
    (hCs : HasInjectionIn M C (aleph2In M)) : ∃ f ∈ M, ZFSet.IsFunc (aleph2In M) C f ∧
      ∀ c ∈ C, ∀ β ∈ aleph2In M, ∃ j ∈ aleph2In M, β ⊆ j ∧ ZFSet.pair j c ∈ f := by
  have h2 := aleph2In_mem (M := M)
  have ho := isOrdinal_aleph2In (M := M)
  have hω2 := omega_subset_alephNatIn (M := M) 2
  have hPM := prod_mem h2 hC
  obtain ⟨c₀, hc₀⟩ := hne
  have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M := hω2 (zfNat_mem_omega 0)
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn hPM h2
    (ZFSet.pair_mem_prod.mpr ⟨h0, hc₀⟩) (hasInjectionIn_prod_of_bounds h2 isCardinalIn_aleph2In hω2
      h2 hC (hasInjectionIn_refl h2) hCs)
  have hsF := isFunction_of_isFunc hsf
  let f := ZFSet.pairSep (fun j c ↦ ∃ i ∈ aleph2In M, ZFSet.pair j (ZFSet.pair i c) ∈ s)
    (aleph2In M) C
  have hfm {j c : ZFSet.{u}} : ZFSet.pair j c ∈ f ↔ j ∈ aleph2In M ∧ c ∈ C ∧
      ∃ i ∈ aleph2In M, ZFSet.pair j (ZFSet.pair i c) ∈ s := pair_mem_pairSep_iff
  refine ⟨f, pairSep_mem (by zfdef) h2 hC, ⟨fun z hz ↦ ?_, fun j hj ↦ ?_⟩, fun c hc β hβ ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · have hj' := pair_apply_mem hsF ((dom_eq_of_isFunc hsf).symm ▸ hj)
    obtain ⟨i, hi, c, hc, he⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hsf.1 hj')).2
    rw [he] at hj'
    refine ⟨c, hfm.mpr ⟨hj, hc, i, hi, hj'⟩, fun c' hc' ↦ ?_⟩
    obtain ⟨-, -, i', -, h⟩ := hfm.mp hc'
    exact (ZFSet.pair_inj.mp (hsF.2 _ _ _ h hj')).2
  · by_contra! hno
    have hcM := trans hC hc
    have hβM := trans h2 hβ
    obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel (X := aleph2In M) (Y := β)
      (R := fun i j ↦ ZFSet.pair j (ZFSet.pair i c) ∈ s) h2 hβM (by zfdef) fun i hi ↦ by
        obtain ⟨j, hj, hji⟩ := hss _ (ZFSet.pair_mem_prod.mpr ⟨hi, hc⟩)
        refine ⟨j, ?_, hji⟩
        by_contra hjβ
        refine hno j hj ?_ (hfm.mpr ⟨hj, hc, i, hi, hji⟩)
        rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hβ) (ho.mem hj) with h | h | h
        exacts [(ho.mem hj).isTransitive _ h, h ▸ fun _ h ↦ h, (hjβ h).elim]
    refine isCardinalIn_aleph2In.2 β hβ ⟨g, hg, hgf, fun i _ i' _ j _ h h' ↦ ?_⟩
    exact (ZFSet.pair_inj.mp (hsF.2 _ _ _ (hgs _ _ h) (hgs _ _ h'))).1

/-- Under CH a set of size at most `ℵ₂` has at most `ℵ₂` countable subsets. -/
theorem countable_subsets_aleph2 (hCH : CHIn M) (hU : U ∈ M)
    (hUs : HasInjectionIn M U (aleph2In M)) :
    HasInjectionIn M (cntSubsetsIn M U) (aleph2In M) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 := aleph2In_mem (M := M)
  have hω2 := omega_subset_alephNatIn (M := M) 2
  have hs := cntSubsetsIn_mem hU
  have hU1 := singleton_mem hU
  have hV := union_mem hU hU1
  have hf := funsIn_mem hw hV
  have hUU : U ∈ U ∪ {U} := ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))
  have hdef : Definable2 M fun S g ↦ ran g = S ∪ {U} := by
    have h : Definable2 M fun S g ↦ (∀ a ∈ M, ∀ x ∈ M, ZFSet.pair a x ∈ g → x ∈ S ∨ x = U) ∧
        (∀ x ∈ S, ∃ a ∈ M, ZFSet.pair a x ∈ g) ∧ ∃ a ∈ M, ZFSet.pair a U ∈ g := by zfdef
    refine h.of_iff fun ρ hρ ↦ ?_
    have hr {x : ZFSet.{u}} : (∃ a ∈ M, ZFSet.pair a x ∈ ρ 1) ↔ x ∈ ran (ρ 1) := by
      rw [mem_ran]
      exact ⟨fun ⟨a, _, h⟩ ↦ ⟨a, h⟩, fun ⟨a, h⟩ ↦ ⟨a, (of_pair_mem (trans (hρ 1) h)).1, h⟩⟩
    constructor
    · rintro ⟨h1, h2, h3⟩
      ext x
      rw [ZFSet.mem_union, ZFSet.mem_singleton]
      refine ⟨fun hx ↦ ?_, fun hx ↦ hx.elim (fun hx ↦ hr.mp (h2 x hx)) fun hx ↦ hx ▸ hr.mp h3⟩
      obtain ⟨a, ha, hax⟩ := hr.mpr hx
      exact h1 a ha x (of_pair_mem (trans (hρ 1) hax)).2 hax
    · intro h
      refine ⟨fun a _ x _ hax ↦ ?_, fun x hx ↦ hr.mpr ?_, hr.mpr ?_⟩
      · exact (ZFSet.mem_union.mp (h ▸ mem_ran.mpr ⟨a, hax⟩)).imp_right ZFSet.mem_singleton.mp
      · exact h ▸ ZFSet.mem_union.mpr (.inl hx)
      · exact h ▸ ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨g, hg, hgf, hgr⟩ := Singular.select_rel hs hf hdef (by
    intro S hS
    obtain ⟨hSM, hSub, hCnt⟩ := (mem_cntSubsetsIn hU).mp hS
    exact exists_funsIn_ran_eq_of_isCountableIn (union_mem hSM hU1) hV
      (fun x hx ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_left (hSub ·)))
      (isCountableIn_union hSM hU1 hCnt (isCountableIn_singleton hU))
      (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))))
  refine hasInjectionIn_trans hs hf h2 ⟨g, hg, hgf, fun S hS S' hS' y _ hx hy ↦ ?_⟩
    (hasInjectionIn_trans hf (funsIn_mem hw h2) h2 (hasInjectionIn_funsIn_of_codomain hw hV h2
      (hasInjectionIn_union_card h2 isCardinalIn_aleph2In hω2 hU hU1 hUs
        (hasInjectionIn_trans hU1 hw h2 (isCountableIn_singleton hU)
          (hasInjectionIn_of_subset hw hω2)))) (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH))
  have key {S S' : ZFSet.{u}} (hS : S ∈ cntSubsetsIn M U) (h : S ∪ {U} = S' ∪ {U}) : S ⊆ S' := by
    intro x hx
    have hxU := ((mem_cntSubsetsIn hU).mp hS).2.1 hx
    refine (ZFSet.mem_union.mp (h ▸ ZFSet.mem_union.mpr (.inl hx) : x ∈ S' ∪ {U})).elim id
      fun h ↦ ?_
    exact (ZFSet.mem_irrefl U ((ZFSet.mem_singleton.mp h) ▸ hxU)).elim
  have h := (hgr _ _ hx).symm.trans (hgr _ _ hy)
  exact (key hS h).antisymm (key hS' h.symm)

end

variable {M : CTM.{u}}

/-- **The catalogue with its bookkeeping function.** Under CH there is a catalogue of size `ℵ₂` for
the iterations of length `ω₂`, together with a function on `ω₂` which takes each of its elements as
a value at cofinally many stages. -/
theorem exists_catalogue_book (hCH : CHIn M.carrier) (Z : ForcingPoset M.carrier)
    (hZ : HasInjectionIn M.carrier Z.P (aleph2In M.carrier)) :
    ∃ B e f, Catalogue M (aleph2In M.carrier) aleph2In_mem Z B e ∧ f ∈ M.carrier ∧
      ZFSet.IsFunc (aleph2In M.carrier) B f ∧ ∀ c ∈ B, ∀ β ∈ aleph2In M.carrier,
        ∃ j ∈ aleph2In M.carrier, β ⊆ j ∧ ZFSet.pair j c ∈ f := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have hω2 := omega_subset_alephNatIn (M := M.carrier) 2
  have hc := isCardinalIn_aleph2In (M := M.carrier)
  obtain ⟨B, hB, hAB, hBs⟩ := exists_isHull_card (union_mem (union_mem hF hw)
    (union_mem h2 Z.P_mem))
  have hs := hBs _ h2 hc (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
    (fun U hU hUs ↦ countable_subsets_aleph2 hCH hU hUs)
    (hasInjectionIn_union_card h2 hc hω2 (union_mem hF hw) (union_mem h2 Z.P_mem)
      (hasInjectionIn_union_card h2 hc hω2 hF hw (hasInjectionIn_trans hF hw h2
        isCountableIn_finSeqs_omega (hasInjectionIn_of_subset hw hω2))
        (hasInjectionIn_of_subset hw hω2))
      (hasInjectionIn_union_card h2 hc hω2 h2 Z.P_mem (hasInjectionIn_refl h2) hZ))
  have hωB : ZFSet.omega.{u} ⊆ B := fun z hz ↦
    hAB (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hz))))
  obtain ⟨f, hf, hff, hfc⟩ := exists_cofinal_function hB.mem ⟨_, hωB (zfNat_mem_omega 0)⟩ hs
  have hP := prod_mem hB.mem (cntPartialFunsIn_mem (M := M.carrier) h2 FS_mem)
  obtain ⟨γ, -, hγ, e, he, hef, hes⟩ := TransitiveModel.choice (powersetIn_mem hP)
  refine ⟨B, e, f, ⟨hB,
    fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hz)))), hωB,
    fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hz)))),
    fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hz)))),
    he, isFunction_of_isFunc hef, (dom_eq_of_isFunc hef).symm ▸ hγ,
    fun x hx hxs ↦ ?_⟩, hf, hff, hfc⟩
  obtain ⟨ξ, -, h⟩ := hes x ((mem_powersetIn hP).mpr ⟨hx, hxs⟩)
  exact ⟨ξ, h⟩

end TopologyByExample.Forcing.EightModels

end
