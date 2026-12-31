/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Slices
public import TopologyByExample.Forcing.OpenColouring.CliquePoset
public import TopologyByExample.Forcing.OpenColouringRow.NamedSlices
public import TopologyByExample.Forcing.Preservation.ProductCCC

/-!
# A clique poset compatible with a prescribed ccc poset

Suppose an `ω₁`-sequence of pairs has an earlier model for each entry. This model contains
all preceding entries but no separator of the current pair. Every countable name, in the
prescribed poset, for a set of finite tuples is eventually in these earlier models.

After forcing with the prescribed poset every tuple family still has a bound for avoidance
of its bad slices. Indeed a bad slice gives a bad slice in a shadow of the name. The shadow
and all other parameters are in the earlier model, hence so is the separator built from them.
This proves the countable chain condition for the product of the two posets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel KeptPair

/-- The earlier stages needed to check eventual avoidance after forcing with `T`. -/
structure Stages (K : CTM.{u}) (T : ForcingPoset K.carrier) (X y : ZFSet.{u}) where
  /-- An earlier model for each index. -/
  stage : ZFSet.{u} → CTM.{u}
  /-- Each of these models is a submodel of the present one. -/
  sub (α) : α ∈ aleph1In K.carrier → (stage α).carrier ⊆ K.carrier
  /-- The prescribed poset is present from the start. -/
  poset (α) : α ∈ aleph1In K.carrier →
    T.P ∈ (stage α).carrier ∧ T.le ∈ (stage α).carrier
  /-- All preceding pairs belong to the earlier model. -/
  prev (α) : α ∈ aleph1In K.carrier →
    ∀ β ∈ α, apply y β ∈ (stage α).carrier
  /-- No real in the earlier model separates the current pair. -/
  avoids (α) : α ∈ aleph1In K.carrier →
    ∀ w ∈ powersetIn (stage α).carrier ZFSet.omega, ¬ Separates w (apply y α)
  /-- Each countable relation naming a tuple family belongs to all late stages. -/
  late (R) : R ∈ cntSubsetsIn K.carrier (ZFSet.prod T.P (finSeqs X)) →
    ∃ δ ∈ aleph1In K.carrier, ∀ α ∈ aleph1In K.carrier, δ ∈ α → R ∈ (stage α).carrier

variable {K : CTM.{u}} {T : ForcingPoset K.carrier} {X y : ZFSet.{u}}

private theorem shadow_mem_of_ran {M : Set ZFSet.{u}} [TransitiveModel M]
    {R p Z : ZFSet.{u}} (hP : T.P ∈ M) (hle : T.le ∈ M) (hR : R ∈ M)
    (hsub : R ⊆ ZFSet.prod T.P Z) (hp : p ∈ T.P) : shadow T Z R p ∈ M := by
  have hpm := trans hP hp
  have he : shadow T Z R p = shadow T (ran R) R p := by
    ext u
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨-, a, ha, hu, hc⟩ := ZFSet.mem_sep.mp h
      exact ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨a, hu⟩, a, ha, hu, hc⟩
    · obtain ⟨-, a, ha, hu, hc⟩ := ZFSet.mem_sep.mp h
      exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hsub hu)).2, a, ha, hu, hc⟩
  rw [he]
  exact sep_mem_of_definable (by zfdef) (ran_mem hR)

private theorem Stages.tuple_mem (S : Stages K T X y) {α z : ZFSet.{u}}
    (hα : α ∈ aleph1In K.carrier) (hyi : IsInjection (aleph1In K.carrier) X y)
    (hX : X ⊆ omegaFunsIn K.carrier) (hz : z ∈ finSeqs (ran (restrict y α))) :
    z ∈ (S.stage α).carrier := by
  have hsub : ran (restrict y α) ⊆ omegaFunsIn (S.stage α).carrier := by
    intro x hx
    obtain ⟨β, hm⟩ := mem_ran.mp hx
    obtain ⟨hy, hβ⟩ := pair_mem_restrict.mp hm
    have hfx := (mem_omegaFunsIn.mp (hX (ZFSet.pair_mem_prod.mp (hyi.1.1 hy)).2)).2
    exact mem_omegaFunsIn.mpr
      ⟨apply_eq_of_mem (isFunction_of_isFunc hyi.1) hy ▸ S.prev _ hα _ hβ, hfx⟩
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hz
  refine trans (finSeqs_mem_of_mem omegaFunsIn_mem)
    (mem_finSeqs.mpr ⟨n, hn, ?_, hf.2⟩)
  intro p hp
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hsub hx⟩

/-- Eventual avoidance survives forcing with the prescribed ccc poset. -/
theorem Stages.eventuallyAvoids (S : Stages K T X y) (hT : HasCCC K.carrier T)
    (hX : X ∈ K.carrier) (hXs : X ⊆ omegaFunsIn K.carrier)
    (hyi : IsInjection (aleph1In K.carrier) X y)
    {H : Set ZFSet.{u}} (hH : IsGeneric T H) :
    OCAEventuallyAvoids (K.extend T hH).carrier X (basis false) y := by
  have h1 := ccc_aleph1In_eq K T hT hH
  have hF := finSeqs_mem_of_mem hX
  have hFN : finSeqs X ∈ (K.extend T hH).carrier := subset_genericExtension T hH.one_mem hF
  intro W hW
  obtain ⟨hWN, hWs, hWc⟩ := (mem_cntSubsetsIn hFN).mp hW
  obtain ⟨R, hR, hRs, hRc, hRw⟩ := exists_countable_name hT hH hF hWN hWs hWc
  obtain ⟨δ, hδ, hl⟩ := S.late R ((mem_cntSubsetsIn (prod_mem T.P_mem hF)).mpr
    ⟨hR, hRs, hRc⟩)
  rw [h1]
  refine ⟨δ, hδ, ?_⟩
  intro α hα hδα n hn k hk z hz _ V hV _ hb
  have hVK := trans (finSeqs_mem_of_mem (M := K.carrier) (finSeqs_mem_of_mem omega_mem)) hV
  have hzS := S.tuple_mem hα hyi hXs hz
  have hzK := S.sub _ hα hzS
  have hx := apply_mem_codomain hyi.1 hα
  obtain ⟨p, hp, hpbad⟩ := exists_bad_shadow hH hX (basis_mem false) (trans hX hx) hR
    (fun u ↦ (and_iff_right_of_imp (show u ∈ W → u ∈ finSeqs X from fun h ↦ hWs h)).symm.trans
      (and_congr_right fun _ ↦ hRw u)) hn hk hVK hzK hb
  obtain ⟨hP, hle⟩ := S.poset _ hα
  have hw := shadow_mem_of_ran hP hle (hl _ hα hδα) hRs (hH.subset hp)
  have hVS := trans (finSeqs_mem_of_mem (M := (S.stage α).carrier)
    (finSeqs_mem_of_mem omega_mem)) hV
  exact S.avoids _ hα _ (separator_mem hw (trans omega_mem hn) (trans (trans omega_mem hn) hk)
    hzS hVS) (separates_of_bad hXs ZFSet.sep_subset hk hx hpbad)

end TopologyByExample.Forcing.LabelledPairs
