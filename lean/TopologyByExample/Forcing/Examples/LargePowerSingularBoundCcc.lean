/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularBound -- Internal bound
import TopologyByExample.Forcing.Examples.LargePowerPeakClosed -- Cardinality of ranges
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable powers in a ccc extension

Each countable sequence of ordinals in the extension takes its values in
the range of an old sequence, by the countable approximation lemma.
For each old sequence there are at most continuum many functions into
its range. This gives a bound on the countable powers of cardinals
above the new continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable2_sequences_on_range :
    Definable2 M (fun g F ↦ F = TransitiveModel.funsIn M ZFSet.omega (ran g)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hR : DefinablePred M (fun ρ ↦ ρ 0 = ran (ρ 1)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        (∀ z ∈ ρ 0, z ∈ ran (ρ 1)) ∧ (∀ z ∈ ran (ρ 1), z ∈ ρ 0)) :=
      (PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
        (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1))
    refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ ↦ ?_
    exact ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun z ↦ ⟨h z, h' z⟩,
      fun h ↦ h ▸ ⟨fun _ hz ↦ hz, fun _ hz ↦ hz⟩⟩
  have hf : DefinablePred M (fun ρ ↦
      ∀ f ∈ M, f ∈ ρ 2 ↔ ZFSet.IsFunc ZFSet.omega (ρ 0) f) :=
    DefinablePred.all (((Delta0Pred.mem hNe 0 3).iff
      ((Delta0Pred.isFunc hT hNe 0 2 1).spec hW)).toDefinable)
  have hDef : DefinablePred M (fun ρ ↦ ∃ S ∈ M, S = ran (ρ 0) ∧
      ∀ f ∈ M, f ∈ ρ 1 ↔ ZFSet.IsFunc ZFSet.omega S f) := DefinablePred.ex (hR.and hf)
  refine hDef.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, hs, rfl, h⟩
    ext f
    rw [TransitiveModel.mem_funsIn hW hs]
    exact ⟨fun hx ↦ ⟨hT (hρ 1) hx, (h f (hT (hρ 1) hx)).mp hx⟩,
      fun ⟨hxM, hx⟩ ↦ (h f hxM).mpr hx⟩
  · intro h
    refine ⟨_, ran_mem (hρ 0), rfl, fun f hx ↦ ?_⟩
    rw [h, TransitiveModel.mem_funsIn hW (ran_mem (hρ 0))]
    exact and_iff_right hx

/-- Every new countable sequence in an old set takes values in the range
of some old countable sequence in that set. -/
theorem ccc_sequence_in_range (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ f : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hf : f ∈ TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega κ) :
    ∃ g ∈ TransitiveModel.funsIn M.carrier ZFSet.omega κ,
      f ∈ TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega (ran g) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨hfM, hfunc⟩ := (TransitiveModel.mem_funsIn (hMN hW) (hMN hκ)).mp hf
  obtain ⟨F, hFM, hFn, hDom, hCount, hCover⟩ := ccc_countable_approx M P hc hG hW hκ hfM hfunc
  let S := ZFSet.sUnion (ran F)
  have hS : S ∈ M.carrier := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hcount : IsCountableIn M.carrier S := hasInjectionIn_sUnion_of_indexed_countable hW
    hasInjectionIn_omega_prod_omega hFM hFn hDom (fun n hn ↦ (hCount n hn).2)
  have hsub : S ⊆ κ := by
    intro y hy
    obtain ⟨T, ht, hyt⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨n, hn⟩ := mem_ran.mp ht
    have hnW : n ∈ ZFSet.omega := hDom ▸ mem_dom.mpr ⟨T, hn⟩
    exact (hCount n hnW).1 ((apply_eq_of_mem hFn hn).symm ▸ hyt)
  have hmem (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) : apply f n ∈ S :=
    ZFSet.mem_sUnion.mpr ⟨apply F n,
      mem_ran.mpr ⟨n, pair_apply_mem hFn (by rw [hDom]; exact hn)⟩, hCover n hn⟩
  obtain ⟨g, hg, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn hS hκ hsub hcount
    (hmem _ ZFSet.omega_zero)
  refine ⟨g, hg, ?_⟩
  rw [hr]
  refine (TransitiveModel.mem_funsIn (hMN hW) (hMN hS)).mpr ⟨hfM, ⟨?_, hfunc.2⟩⟩
  intro p hp
  obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfunc.1 hp)
  exact ZFSet.pair_mem_prod.mpr
    ⟨hn, (apply_eq_of_mem (isFunction_of_isFunc hfunc) hp) ▸ hmem n hn⟩

private theorem sequences_on_countable {S : ZFSet.{u}} (hS : S ∈ M)
    (hc : IsCountableIn M S) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega S)
      (TransitiveModel.powersetIn M ZFSet.omega) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hF := TransitiveModel.funsIn_mem hW hW
  have hP := TransitiveModel.powersetIn_mem hW
  refine hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hS) hF hP
    (hasInjectionIn_funsIn_right hW hS hW hc) ?_
  refine hasInjectionIn_trans hF (TransitiveModel.powersetIn_mem hWW) hP
    (hasInjectionIn_of_subset hF ?_)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega)
  intro f hf
  obtain ⟨hfM, hfunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hf
  exact (TransitiveModel.mem_powersetIn hWW).mpr ⟨hfM, hfunc.1⟩

/-- An infinite cardinal bounding both the old sequences and the new continuum
bounds all new sequences in the ccc extension. -/
theorem ccc_count_sequences (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hθ : θ ∈ (M.extend P hG).carrier)
    (hs : IsCardinalIn (M.extend P hG).carrier θ) (hω : ZFSet.omega ⊆ θ)
    (hR : HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.powersetIn (M.extend P hG).carrier ZFSet.omega) θ)
    (ho : HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.funsIn M.carrier ZFSet.omega κ) θ) :
    HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega κ) θ := by
  let N := (M.extend P hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hOld := hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκM)
  have hNew := TransitiveModel.funsIn_mem hW (hMN hκM)
  obtain ⟨F, hFM, hFn, hDom, hApp⟩ := mkFuncIn_mem hOld
    (fun g hg ↦ TransitiveModel.funsIn_mem hW (ran_mem (TransitiveModel.trans hOld hg)))
    definable2_sequences_on_range
  refine hasInjectionIn_trans hNew (TransitiveModel.sUnion_mem (ran_mem hFM)) hθ
    (hasInjectionIn_of_subset hNew ?_)
    (hasInjectionIn_sUnion_of_indexed_card hθ hs hω hOld ho hFM hFn hDom ?_)
  · intro f hf
    obtain ⟨g, hg, he⟩ := ccc_sequence_in_range M P hc hG hκM hf
    refine ZFSet.mem_sUnion.mpr ⟨apply F g,
      mem_ran.mpr ⟨g, pair_apply_mem hFn (by rw [hDom]; exact hg)⟩, ?_⟩
    rw [hApp g hg]
    exact he
  · intro g hg
    rw [hApp g hg]
    have hgN := TransitiveModel.trans hOld hg
    have hfun := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκM).mp hg).2
    have hCount := hasInjectionIn_ran_of_func hW hgN hfun
    have hPow := TransitiveModel.powersetIn_mem hW
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hW (ran_mem hgN)) hPow hθ
      (sequences_on_countable (ran_mem hgN) hCount) hR

/-- In a ccc extension, the old bound suffices above the new continuum. -/
theorem bound_ccc (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : OldBound M.carrier) : Bound (M.extend P hG).carrier := by
  intro κ hκ hk hω hR _
  have hκM := (isOrdinal_mem_genericExtension_iff hG hk.1).mp hκ
  have hSucc := cardSuccIn_mem hκ
  have hs := isCardinalIn_cardSuccIn hκ
  have hsub := hs.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hk.1)
  exact ccc_count_sequences M P hc hG hκM hSucc hs (fun _ hz ↦ hsub (hk.1.isTransitive _ hω hz))
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hκ hSucc
      hR (hasInjectionIn_of_subset hκ hsub))
    (oldBound_extension M P hG ho hκM hk hω)

assert_standard_axioms ccc_count_sequences
assert_standard_axioms bound_ccc

end TopologyByExample.Forcing.Singular
