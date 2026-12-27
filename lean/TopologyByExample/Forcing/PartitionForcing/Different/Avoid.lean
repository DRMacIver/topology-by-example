/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Families of closed sets in mixed iterations

Consider a countable support iteration of length `ω₂` with small conditions which uses the forcing
with thin trees at the stages chosen by a bookkeeping function, and any proper posets at the other
stages. We show that point-countable families of `ℵ₁` closed sets omit points in the last model.
The proof is the one for the iteration of the forcings with thin trees alone. We also bound `2^ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel
open ProperIteration (upTo generic_upTo upTo_subset exists_step iter_aleph1)

theorem exists_point {N : Set ZFSet.{u}} [TransitiveModel N] : ∃ y, y ∈ N ∧ IsPoint y := by
  have hw := omega_mem (M := N)
  refine ⟨ZFSet.prod ZFSet.omega (zfNat 1), prod_mem hw (trans hw (zfNat_mem_omega 1)),
    fun z hz ↦ ?_, fun n hn ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_insert _ _⟩,
      fun y hy ↦ ?_⟩⟩
  · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_insert_of_mem _ hy⟩
  · exact (ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp hy).2).resolve_right
      (ZFSet.notMem_empty y)

variable {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier) {G : Set ZFSet.{u}}
  {S : CSIterSpec M (aleph2In M.carrier)}

/-- A set of nodes of size at most `ℵ₁` in the final model is coded by a small set. -/
theorem exists_smallName_of_small
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {X Z : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hZs : Z ⊆ Small M.carrier)
    (hZ1 : HasInjectionIn M.carrier Z (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier) :
    ∃ E ∈ Small M.carrier, ∃ α ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, α ⊆ β →
      ∀ z ∈ Z, z ∈ X ↔ ∃ p ∈ upTo (S := S) β G, ZFSet.pair p z ∈ E := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  have hP := P.P_mem
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  obtain ⟨τ, hτ, hτn, rfl⟩ := hX
  obtain ⟨F, hF, -, hFv⟩ := ccc_nice_antichain_map M P hZ hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hZ (antichainsIn_mem P)).mp hF
  have hFn := isFunction_of_isFunc hFf
  have hFa {z} (hz : z ∈ Z) : ZFSet.pair z (apply F z) ∈ F :=
    pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hz)
  have hanti {z} (hz : z ∈ Z) := (mem_antichainsIn P).mp (apply_mem_codomain hFf hz)
  let U := ZFSet.sUnion (ran F)
  have hU : U ∈ M.carrier := sUnion_mem (ran_mem hFM)
  have hUi {p} : p ∈ U ↔ ∃ z ∈ Z, p ∈ apply F z := by
    constructor
    · intro hp
      obtain ⟨A, hA, hp⟩ := ZFSet.mem_sUnion.mp hp
      obtain ⟨z, hz⟩ := mem_ran.mp hA
      exact ⟨z, (ZFSet.pair_mem_prod.mp (hFf.1 hz)).1, (apply_eq_of_mem hFn hz).symm ▸ hp⟩
    · exact fun ⟨z, hz, hp⟩ ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨z, hFa hz⟩, hp⟩
  have hUP : U ⊆ P.P := fun p hp ↦ by
    obtain ⟨z, hz, hp⟩ := hUi.mp hp
    exact (hanti hz).2.1 hp
  have hU1 : HasInjectionIn M.carrier U (aleph1In M.carrier) :=
    hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      hZ hZ1 hFM hFn (dom_eq_of_isFunc hFf) fun z hz ↦ hcc _ (hanti hz).1 (hanti hz).2
  obtain ⟨α, hα, hUα⟩ := csIter_exists_stage_containing S hU hUP hU1
  let E := ZFSet.pairSep (fun p z ↦ ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ p ∈ A) U Z
  have hr := ran_mem hFM
  have hE : E ∈ M.carrier := pairSep_mem (by zfdef) hU hZ
  have hEi {p z} : ZFSet.pair p z ∈ E ↔ z ∈ Z ∧ p ∈ apply F z := by
    constructor
    · intro h
      obtain ⟨_, -, _, hz, he, A, -, hA, hp⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hz, (apply_eq_of_mem hFn hA).symm ▸ hp⟩
    · exact fun ⟨hz, hp⟩ ↦ ZFSet.mem_pairSep.mpr
        ⟨p, hUi.mpr ⟨z, hz, hp⟩, z, hz, rfl, _, mem_ran.mpr ⟨z, hFa hz⟩, hFa hz, hp⟩
  have hprod := prod_mem hU hZ
  have hEs : E ⊆ ZFSet.prod U Z := fun x hx ↦ by
    obtain ⟨p, hp, z, hz, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hz⟩
  refine ⟨E, small_of_subset hE (fun x hx ↦ ?_) ?_, α, hα, fun β hβ hαβ z hz ↦ ?_⟩
  · obtain ⟨p, hp, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hEs hx)
    exact small_pair (hPs (hUP hp)) (hZs hz)
  · exact hasInjectionIn_trans hE hprod h1 (hasInjectionIn_of_subset hE hEs)
      (hasInjectionIn_trans hprod (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hU hZ h1 h1 hU1 hZ1)
        (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
  · rw [hFv z hz G hG]
    constructor
    · rintro ⟨p, hp, hpG⟩
      exact ⟨p, ⟨csIterP_mono _ (trans h2 hα) (trans h2 hβ) hαβ (hUα (hUi.mpr ⟨z, hz, hp⟩)), hpG⟩,
        hEi.mpr ⟨hz, hp⟩⟩
    · rintro ⟨p, ⟨-, hpG⟩, hp⟩
      exact ⟨p, (hEi.mp hp).2, hpG⟩

include hb in
/-- **Bookkeeping in mixed iterations.** Let the bookkeeping function take all small values
arbitrarily late. If an iteration with small conditions uses the forcing with thin trees at all
stages where the bookkeeping gives a nonempty set, then point-countable families omit points in the
last model. The other iterands are arbitrary. -/
theorem avoiding_of_stages (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    (hst : ∀ β (hβ : β ∈ aleph2In M.carrier), entry b β ≠ ∅ → ∀ K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
        (csIterStageQ M S hβ).eval hK = stagePoset M _ hK hb (trans aleph2In_mem hβ))
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (Small M.carrier) b)
    (hbs : ∀ x ∈ Small M.carrier, ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier,
      α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier := by
  intro R hR hc ⟨T, hT⟩
  let W := (M.extend _ hG).carrier
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h1W : aleph1In W = aleph1In M.carrier :=
    iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hBf : (finSeqs ZFSet.omega.{u}) ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hB1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hBf h1 (hasInjectionIn_of_subset hB rndBinSeqs_subset_finSeqs)
      (hasInjectionIn_trans hBf omega_mem h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem hsub))
  have hBs : rndBinSeqs.{u} ⊆ Small M.carrier := fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small)
    (rndBinSeqs_subset_finSeqs ht)
  have hZ := prod_mem h1 hB
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hB h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) hB1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  obtain ⟨E, hE, α, hα, hER⟩ := exists_smallName_of_small hcc hPs hG hZ (fun z hz ↦ by
    obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)) (hBs ht)) hZ1 hR
  have hB0 : (∅ : ZFSet.{u}) ∈ rndBinSeqs := mem_finSeqs.mpr
    ⟨∅, ZFSet.omega_zero, ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  by_cases hE0 : E = ∅
  · -- the family is empty
    obtain ⟨y, hy⟩ := exists_point (N := W)
    refine ⟨y, hy.1, hy.2, fun i hi hr ↦ ?_⟩
    obtain ⟨p, -, hp⟩ := (hER α hα (fun _ h ↦ h) _ (ZFSet.pair_mem_prod.mpr
      ⟨h1W ▸ hi, hB0⟩)).mp (hr ∅ hB0 (ZFSet.empty_subset _))
    exact ZFSet.notMem_empty _ (hE0 ▸ hp)
  obtain ⟨E', hE', α', hα', hET⟩ := exists_smallName_of_small hcc hPs hG hB hBs hB1 hT.1.1
  obtain ⟨δ, hδ, hαδ, hαδ'⟩ : ∃ δ ∈ aleph2In M.carrier, α ⊆ δ ∧ α' ⊆ δ := by
    have ho := isOrdinal_aleph2In (M := M.carrier)
    rcases (ho.mem hα).mem_trichotomous (ho.mem hα') with h | rfl | h
    · exact ⟨α', hα', (ho.mem hα').isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
  obtain ⟨β, hβ, hδβ, hbβ⟩ := hbs E hE δ hδ
  have hαβ : α ⊆ β := fun _ h ↦ hδβ (hαδ h)
  have hαβ' : α' ⊆ β := fun _ h ↦ hδβ (hαδ' h)
  have hβM : β ∈ M.carrier := trans h2 hβ
  have hK := generic_upTo hG hβ
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
  let K := upTo (S := S) β G
  let N := (M.extend P hK).carrier
  have hNW : N ⊆ W := upTo_subset hG hβ
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := iter_aleph1 hprop _ hK
  have hen : entry b β = E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hgK {p} : p ∈ genericSet P K ↔ p ∈ K := mem_genericSet hK.subset
  let R' := family M P b β K
  have hR' : ∀ i ∈ aleph1In N, ∀ t ∈ rndBinSeqs.{u}, ZFSet.pair i t ∈ R' ↔
      ZFSet.pair i t ∈ R := fun i hi t ht ↦ by
    have hi' : i ∈ aleph1In M.carrier := h1N ▸ hi
    refine (pair_mem_decode hi' ht).trans ?_
    rw [hen, hER β hβ hαβ _ (ZFSet.pair_mem_prod.mpr ⟨hi', ht⟩)]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ hgK
  have hc' : PointCountable N (aleph1In N) R' := hc.down hNW (h1W.trans h1N.symm) hR'
  have hTN : T ∈ N := by
    have hE'N : E' ∈ N := hMN (trans small_mem hE')
    have hgN : genericSet P K ∈ N := genericSet_mem_genericExtension _ hK.toIsFilter
    have : T = ZFSet.sep (fun t ↦ ∃ p ∈ genericSet P K, ZFSet.pair p t ∈ E') rndBinSeqs.{u} := by
      ext t
      rw [ZFSet.mem_sep]
      constructor
      · intro ht
        obtain ⟨p, hp, h⟩ := (hET β hβ hαβ' t (hT.1.2.1 ht)).mp ht
        exact ⟨hT.1.2.1 ht, p, hgK.mpr hp, h⟩
      · rintro ⟨ht, p, hp, h⟩
        exact (hET β hβ hαβ' t ht).mpr ⟨p, hgK.mp hp, h⟩
    rw [this]
    exact sep_mem_of_definable (by zfdef) rndBinSeqs_mem
  have hT' : IsThin N (aleph1In N) R' T := by
    refine ⟨⟨hTN, hT.1.2⟩, fun i hi t ht ↦ ?_⟩
    obtain ⟨s, hs, hts, h⟩ := hT.2 i ((h1W.trans h1N.symm) ▸ hi) t ht
    exact ⟨s, hs, hts, fun h' ↦ h ((hR' i hi s (hT.1.2.1 hs)).mp h')⟩
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hev := hst β hβ (hen.symm ▸ hE0) _ hK
  revert hH
  rw [hev]
  intro hH hsubW
  rw [h1N] at hc' hT'
  obtain ⟨y, hy, hyp, hyn⟩ := exists_new_point (M.extend P hK) _ _ hc' hT' hH
  refine ⟨y, hsubW hy, hyp, fun i hi hr ↦ ?_⟩
  have hi' : i ∈ aleph1In M.carrier := h1W ▸ hi
  exact hyn i hi' fun t ht hty ↦ (hR' i (h1N.symm ▸ hi') t ht).mpr (hr t ht hty)

/-- Under GCH in the ground model, `2^ℵ₁ ≤ ℵ₂` in the extension by an iteration with small
conditions and the `ℵ₂`-chain condition. -/
theorem powerset_aleph1_le (hGCH : GCHIn M.carrier) (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier
      (aleph1In (M.extend _ hG).carrier)) (aleph2In (M.extend _ hG).carrier) := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  let W := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hal := proper_and_aleph2CC_preserves_alephNat M P (csIter_isProper S hprop) hcc hG
  have e1 : aleph1In W = aleph1In M.carrier := hal 1
  have e2 : aleph2In W = aleph2In M.carrier := hal 2
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hA := antichainsIn_mem P
  have hP2 : HasInjectionIn M.carrier P.P (aleph2In M.carrier) :=
    hasInjectionIn_trans P.P_mem small_mem h2 (hasInjectionIn_of_subset P.P_mem hPs)
      (small_card hGCH)
  have hA2 : HasInjectionIn M.carrier (antichainsIn M.carrier P) (aleph2In M.carrier) :=
    hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hA P.P_mem hP2
      (fun A hA ↦ let ⟨hAM, h⟩ := (mem_antichainsIn P).mp hA
        (mem_powersetIn P.P_mem).mpr ⟨hAM, h.1⟩)
      fun A hA ↦ let ⟨hAM, h⟩ := (mem_antichainsIn P).mp hA; hcc A hAM h
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans (funsIn_mem h1 hA) (funsIn_mem h1 h2) h2
    (hasInjectionIn_funsIn_of_codomain h1 hA h2 hA2)
    (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
  change HasInjectionIn W (powersetIn W (aleph1In W)) (aleph2In W)
  rw [e1, e2]
  exact hasInjectionIn_trans (powersetIn_mem (hsub h1)) (hsub (funsIn_mem h1 hA)) (hsub h2)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h1) ⟨f, hsub hf, hfi⟩

end TopologyByExample.Forcing.PartitionForcing.Different
