/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Transfer
public import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Compact L-spaces after collapsing the power of `ω₁`

The tests on the nodes giving a compact L-space only use relations on sets of size at most
`ℵ₁`. These relations are unchanged by a collapse which adds no new sequences of length `ω₁`.
This is the intended last step towards a compact L-space in the plain Filter–Miller profile; the
model with a large power of `ω₁` containing one is not constructed here.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces

/-- An extension without new sequences of length `ω₁` preserves the internal compact L-space
principle. -/
theorem NoNewAleph1Sequences.compactLSpaceIn {V W : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] (h : NoNewAleph1Sequences V W) (hV : CompactLSpaceIn V) :
    CompactLSpaceIn W := by
  classical
  obtain ⟨S, hS, hnode⟩ := hV
  let o := aleph1In V
  have ho : o ∈ V := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hωo : ZFSet.omega.{u} ⊆ o := omega_subset_aleph1In
  have hF : finSets V ∈ V := finSets_mem
  have ho' : SmallIn V o := hasInjectionIn_refl ho
  have hω' : SmallIn V ZFSet.omega := hasInjectionIn_of_subset hω hωo
  have hF' : SmallIn V (finSets V) :=
    hasInjectionIn_finSubsetsIn ho ho isCardinalIn_aleph1In hωo ho'
  have subset_mem {X Y : ZFSet.{u}} (hX : X ∈ V) (hs : SmallIn V X)
      (hY : Y ∈ W) (hYX : Y ⊆ X) : Y ∈ V :=
    (h.small_mem hY hX hYX (hasInjectionIn_trans hY (h.subset hX) aleph1In_mem
      (hasInjectionIn_of_subset hY hYX) (h.small_up hs))).1
  have hfin {a : ZFSet.{u}} (ha : a ∈ W) :
      FinPart W o ZFSet.omega a ↔ a ∈ finSets V := by
    change FinPart W (aleph1In V) ZFSet.omega a ↔ a ∈ finSets V
    rw [← h.aleph1In_eq, finPart_iff ha, finSets_congr h.aleph1In_eq]
  refine ⟨S, h.subset hS, ?_⟩
  rw [h.aleph1In_eq]
  refine ⟨hnode.coherent, hnode.active, ?_, ?_⟩
  · intro e he U hU hUf
    let P := ZFSet.prod ZFSet.omega o
    have hP : P ∈ V := prod_mem hω ho
    let U' := U ∩ P
    have hU' : U' ∈ V :=
      subset_mem hP (smallIn_prod hω ho hω' ho') (inter_mem hU (h.subset hP))
        fun _ hz ↦ (ZFSet.mem_inter.mp hz).2
    have hmem {k x : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hx : x ∈ o) :
        ZFSet.pair k x ∈ U' ↔ ZFSet.pair k x ∈ U :=
      ⟨fun h' ↦ (ZFSet.mem_inter.mp h').1, fun h' ↦
        ZFSet.mem_inter.mpr ⟨h', ZFSet.pair_mem_prod.mpr ⟨hk, hx⟩⟩⟩
    obtain ⟨b, hb, hread⟩ := hnode.reading e he U' hU' fun k hk ↦ by
      obtain ⟨c, hc, hcf, hcontain⟩ := hUf k hk
      have hcF := (hfin hc).mp hcf
      have hcV := trans hF hcF
      exact ⟨c, hcV, (finPart_iff hcV).mpr hcF,
        fun x hx hxU ↦ hcontain x hx ((hmem hk hx).mp hxU)⟩
    refine ⟨b, hb, fun d hd hbd hed a ha haf ↦ ?_⟩
    have haF := (hfin ha).mp haf
    have haV := trans hF haF
    obtain ⟨K, hK, hread⟩ := hread d hd hbd hed a haV ((finPart_iff haV).mpr haF)
    refine ⟨K, hK, fun n hn hnd ↦ ?_⟩
    obtain ⟨j, hj, k, hk, hjd, hje, hja, hjU⟩ := hread n hn hnd
    exact ⟨j, hj, k, hk, hjd, hje, hja, fun x hx hxU ↦
      hjU x hx ((hmem (isOrdinal_omega.isTransitive.mem_trans hk hK) hx).mpr hxU)⟩
  · intro E hE hEa hEu i _
    let P := ZFSet.prod o (ZFSet.prod ZFSet.omega (finSets V))
    have hP : P ∈ V := prod_mem ho (prod_mem hω hF)
    let E' := E ∩ P
    have hE' : E' ∈ V := subset_mem hP (smallIn_prod ho (prod_mem hω hF) ho'
      (smallIn_prod hω hF hω' hF')) (inter_mem hE (h.subset hP))
        fun _ hz ↦ (ZFSet.mem_inter.mp hz).2
    have hmem {d n a : ZFSet.{u}} (hd : d ∈ o) (hn : n ∈ ZFSet.omega) (ha : a ∈ finSets V) :
        Tr E' d n a ↔ Tr E d n a :=
      ⟨fun h' ↦ (ZFSet.mem_inter.mp h').1, fun h' ↦
        ZFSet.mem_inter.mpr ⟨h',
          ZFSet.pair_mem_prod.mpr ⟨hd, ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩⟩⟩⟩
    let j : ZFSet.{u} := if i = ∅ then ∅ else {∅}
    have hj : j ∈ V := by
      by_cases hi : i = ∅
      · simp only [j, ite_eq_left hi]
        exact empty_mem V
      · simp only [j, ite_eq_right hi]
        exact singleton_mem (empty_mem V)
    have hji : j = ∅ ↔ i = ∅ := by
      by_cases hi : i = ∅
      · simp [j, hi]
      · simp only [j, ite_eq_right hi, hi, iff_false]
        intro hj'
        have hmem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        rw [hj'] at hmem
        exact ZFSet.notMem_empty ∅ hmem
    obtain ⟨d, hd, n, hn, a, ha, d', hd', n', hn', a', ha', h₁, h₂, h₃, h₄, h₅⟩ :=
      hnode.linked E' hE' (fun d hd n hn a ha htr ↦ by
        have hEa' := hEa d hd n hn a (h.subset ha) (ZFSet.mem_inter.mp htr).1
        exact ⟨(finPart_iff ha).mpr ((hfin (h.subset ha)).mp hEa'.1), hEa'.2⟩)
        (fun b hb ↦ by
          obtain ⟨d, hd, n, hn, a, ha, hbd, htr⟩ := hEu b hb
          have haF := (hfin ha).mp (hEa d hd n hn a ha htr).1
          exact ⟨d, hd, n, hn, a, trans hF haF, hbd, (hmem hd hn haF).mpr htr⟩) j hj
    exact ⟨d, hd, n, hn, a, h.subset ha, d', hd', n', hn', a', h.subset ha',
      (ZFSet.mem_inter.mp h₁).1, (ZFSet.mem_inter.mp h₂).1, h₃, h₄.trans hji, h₅⟩

/-- When the continuum is `ℵ₂`, lower the power of `ℵ₁` and retain a compact L-space in the
same model witnessing the new profile. -/
theorem UniverseProfile.Holds.lowerPower_compactLSpace {v : UniverseProfile} {W : CTM.{u}}
    (h : v.Holds W.carrier) (hv : v.largePower = true) (hc : ContinuumEqAleph2In W.carrier)
    (hL : CompactLSpaceIn W.carrier) :
    ∃ N : CTM.{u}, ({v with largePower := false} : UniverseProfile).Holds N.carrier ∧
      CompactLSpaceIn N.carrier := by
  obtain ⟨G, hG, -⟩ :=
    exists_generic W (powerCollapsePoset W.carrier) (ForcingPoset.one_mem_P _)
  exact ⟨W.extend _ hG, h.powerCollapse hv hc hG,
    (collapseAleph2_noNewAleph1Sequences W _ hG).compactLSpaceIn hL⟩

end TopologyByExample.Forcing
