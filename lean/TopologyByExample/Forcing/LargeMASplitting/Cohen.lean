/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeMASplitting.Preserve
public import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.LargeMAModel

/-!
# The Cohen stages of the large-continuum iteration

Two facts are used for the stages of the iteration of
`TopologyByExample.Forcing.Examples.LargeMAModel` at which Cohen forcing is used.

* `exists_prolong`: a finite binary sequence can be prolonged with a given digit at a new place.
* `thin`: by the countable chain condition a name can be replaced by a countable one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LargeMASplitting

open TransitiveModel

/-- A finite binary sequence can be prolonged to take a given value at any new place. -/
theorem exists_prolong {s m j : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (hm : m ∈ ZFSet.omega.{u})
    (hd : ∀ k ∈ dom s, k ∈ m) (hj : j ∈ zfNat.{u} 2) :
    ∃ s' ∈ rndBinSeqs.{u}, s ⊆ s' ∧ ZFSet.pair m j ∈ s' := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hdn := dom_eq_of_isFunc hsf
  have hm' : insert m m ∈ ZFSet.omega.{u} := ZFSet.omega_succ hm
  let s' := s ∪ ZFSet.prod (insert m m \ n) {j}
  refine ⟨s', mem_finSeqs.mpr ⟨_, hm', fun z hz ↦ ?_, fun k hk ↦ ?_⟩,
    fun z hz ↦ ZFSet.mem_union.mpr (.inl hz), ZFSet.mem_union.mpr (.inr
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_insert _ _, fun h ↦
        ZFSet.mem_irrefl m (hd m (hdn.symm ▸ h))⟩, ZFSet.mem_singleton.mpr rfl⟩))⟩
  · rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨k, hk, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_insert_of_mem _ (hd k (hdn.symm ▸ hk)), hi⟩
    · obtain ⟨k, hk, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sdiff.mp hk).1, ZFSet.mem_singleton.mp hi ▸ hj⟩
  · by_cases hkn : k ∈ n
    · obtain ⟨i, hi, hu⟩ := hsf.2 k hkn
      refine ⟨i, ZFSet.mem_union.mpr (.inl hi), fun i' hi' ↦ ?_⟩
      rcases ZFSet.mem_union.mp hi' with h | h
      · exact hu i' h
      · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp h).1).2 hkn).elim
    · refine ⟨j, ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sdiff.mpr ⟨hk, hkn⟩, ZFSet.mem_singleton.mpr rfl⟩)), fun i' hi' ↦ ?_⟩
      rcases ZFSet.mem_union.mp hi' with h | h
      · exact (hkn (hdn ▸ mem_dom.mpr ⟨_, h⟩)).elim
      · exact ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2

/-- The relation `W` persists at the stages in `S`: if the value of a condition is related to a
number, so is the value of every stronger condition. -/
def Persistent (V : Set ZFSet.{u}) [TransitiveModel V] (book S W : ZFSet.{u}) : Prop :=
  ∀ α, IsStage V α → ∀ ξ ∈ S, ∀ r r', Le V book α r' r → ∀ m, ∀ η ∈ aleph1In V,
    ZFSet.pair m η ∈ W → ZFSet.pair ξ η ∈ r →
      ∃ η' ∈ aleph1In V, ZFSet.pair m η' ∈ W ∧ ZFSet.pair ξ η' ∈ r'

variable (M : CTM.{u}) {book : ZFSet.{u}} (hB : book ∈ M.carrier)
  (hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)

include hB hF

/-- Names can be thinned out by the countable chain condition. -/
theorem thin {S W α : ZFSet.{u}} (hα : IsStage M.carrier α)
    (hP : Persistent M.carrier book S W) : Thin M.carrier book S W α := by
  intro X hX
  let P := lmaIterPoset M.carrier book hB hF α hα
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hPm : fsDomain M.carrier α ∈ M.carrier := P.P_mem
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hck := definable2_check (M := M.carrier) h0
  have hcw := check_mem (M := M.carrier) h0 hw
  let τ := ZFSet.pairSep (fun c t ↦ ∃ m ∈ ZFSet.omega.{u}, c = check ∅ m ∧ ZFSet.pair m t ∈ X)
    (dom (check ∅ ZFSet.omega.{u})) (fsDomain M.carrier α)
  have hτ : τ ∈ M.carrier := pairSep_mem (by zfdef [hck]) (dom_mem hcw) hPm
  have hτm {c t : ZFSet.{u}} : ZFSet.pair c t ∈ τ ↔ ∃ m ∈ ZFSet.omega.{u}, c = check ∅ m ∧
      t ∈ fsDomain M.carrier α ∧ ZFSet.pair m t ∈ X := by
    constructor
    · intro h
      obtain ⟨c', -, t', ht, he, m, hm, hc, hmt⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨m, hm, hc, ht, hmt⟩
    · rintro ⟨m, hm, rfl, ht, hmt⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, mem_dom.mpr ⟨∅, mem_check.mpr ⟨m, hm, rfl⟩⟩, t, ht, rfl,
        m, hm, rfl, hmt⟩
  have hτn : IsName P.P τ := isName_iff.mpr fun z hz ↦ by
    obtain ⟨c, -, t, ht, rfl, m, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨_, t, rfl, ht, isName_check P.one_mem_P m⟩
  have hval {H : Set ZFSet.{u}} (hH : IsGeneric P H) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
      m ∈ val H τ ↔ ∃ t ∈ H, ZFSet.pair m t ∈ X := by
    rw [mem_val]
    constructor
    · rintro ⟨c, t, h, ht, hv⟩
      obtain ⟨m', -, rfl, -, hmt⟩ := hτm.mp h
      have hv' : val H (check ∅ m') = m' := val_check hH.one_mem m'
      rw [hv'] at hv
      exact ⟨t, ht, hv ▸ hmt⟩
    · rintro ⟨t, ht, hmt⟩
      exact ⟨_, t, hτm.mpr ⟨m, hm, rfl, hH.subset ht, hmt⟩, ht, val_check hH.one_mem m⟩
  obtain ⟨A, hA, -, hAv⟩ := ccc_nice_antichain_map M P hw hτ hτn
  obtain ⟨hAM, hAf⟩ := (mem_funsIn hw (antichainsIn_mem P)).mp hA
  have hAn := isFunction_of_isFunc hAf
  have hAd := dom_eq_of_isFunc hAf
  have hAA {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) := (mem_antichainsIn P).mp
    (apply_mem_codomain hAf hm)
  let X' := ZFSet.pairSep (fun m t ↦ ∃ B ∈ ran A, ZFSet.pair m B ∈ A ∧ t ∈ B)
    ZFSet.omega.{u} (fsDomain M.carrier α)
  have hrA := ran_mem hAM
  have hX' : X' ∈ M.carrier := pairSep_mem (by zfdef) hw hPm
  have hXm {m t : ZFSet.{u}} : ZFSet.pair m t ∈ X' ↔ m ∈ ZFSet.omega.{u} ∧ t ∈ apply A m := by
    constructor
    · intro h
      obtain ⟨m', hm, t', -, he, B, -, hB, ht⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hm, apply_eq_of_mem hAn hB ▸ ht⟩
    · rintro ⟨hm, ht⟩
      have hp := pair_apply_mem hAn (hAd.symm ▸ hm)
      exact ZFSet.mem_pairSep.mpr ⟨m, hm, t, (hAA hm).2.1 ht, rfl, _, mem_ran.mpr ⟨m, hp⟩, hp, ht⟩
  refine ⟨X', hX', ?_, fun ξ hξ p hp hg ↦ ⟨fun q hq hqp k hk ↦ ?_,
    fun m hm t ht hmt r hr hrp hrt η hη hmη hξr ↦ ?_⟩⟩
  · have hU : ZFSet.sUnion (ran A) ∈ M.carrier := sUnion_mem hrA
    have hUc : IsCountableIn M.carrier (ZFSet.sUnion (ran A)) := by
      refine isCountableIn_sUnion_of_isCountableIn hrA (hasInjectionIn_of_hasSurjectionIn hrA hw
        ⟨A, hAM, ⟨fun z hz ↦ ?_, hAf.2⟩, fun y hy ↦ ?_⟩) fun B hBA ↦ ?_
      · obtain ⟨m, hm, y, -, rfl⟩ := ZFSet.mem_prod.mp (hAf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hm, mem_ran.mpr ⟨m, hz⟩⟩
      · obtain ⟨m, hm⟩ := mem_ran.mp hy
        exact ⟨m, hAd ▸ mem_dom.mpr ⟨y, hm⟩, hm⟩
      · obtain ⟨m, hm⟩ := mem_ran.mp hBA
        have h := hAA (hAd ▸ mem_dom.mpr ⟨_, hm⟩)
        rw [apply_eq_of_mem hAn hm] at h
        exact lmaIter_hasCCC M hB hF α hα B h.1 h.2
    refine hasInjectionIn_trans hX' (prod_mem hw hU) hw (hasInjectionIn_of_subset hX' fun z hz ↦ ?_)
      (isCountableIn_prod hw hU (isCountableIn_omega) hUc)
    obtain ⟨m, hm, t, -, rfl, B, hB, -, ht⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.mem_sUnion.mpr ⟨B, hB, ht⟩⟩
  · obtain ⟨m, hm, hkm, r, hr, hrq, t, ht, hmt, hrt⟩ := hg.1 q hq hqp k hk
    obtain ⟨H, hH, hrH⟩ := exists_generic M P hr
    obtain ⟨t', ht', htH⟩ := (hAv m hm H hH).mp
      ((hval hH hm).mpr ⟨t, hH.upward hrH ht hrt, hmt⟩)
    obtain ⟨r', hr', h1, h2⟩ := hH.directed hrH htH
    exact ⟨m, hm, hkm, r', hH.subset hr', Le.trans hα h1 hrq, t', hH.subset htH,
      hXm.mpr ⟨hm, ht'⟩, h2⟩
  · obtain ⟨H, hH, hrH⟩ := exists_generic M P hr
    obtain ⟨t', htH, hmt'⟩ := (hval hH hm).mp
      ((hAv m hm H hH).mpr ⟨t, (hXm.mp hmt).2, hH.upward hrH ht hrt⟩)
    obtain ⟨r', hr', h1, h2⟩ := hH.directed hrH htH
    obtain ⟨η', hη', hmη', hξr'⟩ := hP α hα ξ hξ r r' h1 m η hη hmη hξr
    exact hg.2 m hm t' (hH.subset htH) hmt' r' (hH.subset hr') (Le.trans hα h1 hrp) h2 η' hη' hmη'
      hξr'

end TopologyByExample.Forcing.LargeMASplitting
