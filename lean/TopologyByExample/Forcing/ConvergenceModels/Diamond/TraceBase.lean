/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceIteration
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.RandomGuess.TablesInModel

/-!
# Generic conditions which are good

A set `E` of triples gives countably many sets of pairs of a condition of the submodel and a
condition of the stage `x`. We add the dense sets of the submodel. A generic condition of the stage
`x` is good for the resulting sets if it hits the sets given by `E`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel PPointLimit PartitionTight RandomGuess

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {F N θ x q E Z : ZFSet.{u}}

/-- Each member `a` of the submodel whose restriction belongs to `K` has an extension `t` which
together with some `v` satisfies the demand `z`, such that both restrictions belong to `K`. -/
@[expose] def Hits (S : CSIterSpec M κ) (N x E Z : ZFSet.{u}) (K : Set ZFSet.{u}) : Prop :=
  ∀ z ∈ Z, ∀ a ∈ N, a ∈ (top S).P → restrict a x ∈ K →
    ∃ t v, ZFSet.pair z (ZFSet.pair t v) ∈ E ∧ (top S).Le t a ∧ restrict t x ∈ K ∧ v ∈ K

/-- If one generic filter hits all demands, then some condition in it forces this. -/
theorem exists_forces_hits (hx : x ∈ insert κ κ) (hNM : N ∈ M.carrier)
    (hE : E ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hEe : ∀ z t v, ZFSet.pair z (ZFSet.pair t v) ∈ E → t ∈ N ∧ v ∈ (top S).P)
    {K : Set ZFSet.{u}} (hK : IsGeneric (P S hx) K) (hqK : q ∈ K) (hit : Hits S N x E Z K) :
    ∃ r ∈ K, (P S hx).Le r q ∧ ∀ K', IsGeneric (P S hx) K' → r ∈ K' → Hits S N x E Z K' := by
  have hxM := csIter_mem_M S hx
  have hL := definable_le (top S)
  have hL' := definable_le (P S hx)
  have hP := (top S).P_mem
  let D (z a w : ZFSet.{u}) : Prop := ∃ t ∈ N, ∃ v ∈ (top S).P,
    ZFSet.pair z (ZFSet.pair t v) ∈ E ∧ (top S).Le t a ∧ (P S hx).Le w (restrict t x) ∧
      (P S hx).Le w v
  have hPx := (P S hx).P_mem
  obtain ⟨r, hr, h, hrq⟩ := hK.meets_definable_denseBelow hqK
    (Q := fun w ↦ (∃ z ∈ Z, ∃ a ∈ N, a ∈ (top S).P ∧ (P S hx).Le w (restrict a x) ∧
        ∀ w' ∈ (P S hx).P, (P S hx).Le w' w → ¬ D z a w') ∨
      ∀ z ∈ Z, ∀ a ∈ N, a ∈ (top S).P → ∀ w' ∈ (P S hx).P, (P S hx).Le w' w →
        (P S hx).Le w' (restrict a x) → ∃ w'' ∈ (P S hx).P, (P S hx).Le w'' w' ∧ D z a w'')
    (by unfold D; zfdef [hL, hL']) fun w hw _ ↦ by
      by_cases h : ∀ z ∈ Z, ∀ a ∈ N, a ∈ (top S).P → ∀ w' ∈ (P S hx).P, (P S hx).Le w' w →
        (P S hx).Le w' (restrict a x) → ∃ w'' ∈ (P S hx).P, (P S hx).Le w'' w' ∧ D z a w''
      · exact ⟨w, hw, .refl hw, .inr h⟩
      · push Not at h
        obtain ⟨z, hz, a, ha, haP, w', hw', h1, h2, h3⟩ := h
        exact ⟨w', hw', h1, .inl ⟨z, hz, a, ha, haP, h2, h3⟩⟩
  refine ⟨r, hr, hrq, fun K' hK' hrK' z hz a ha haP haK ↦ ?_⟩
  rcases h with ⟨z, hz, a, ha, haP, h1, h2⟩ | h
  · obtain ⟨t, v, hE', hta, ht, hv⟩ := hit z hz a ha haP (hK.upward hr h1.mem_right h1)
    obtain ⟨w, hw, hwr, hwt⟩ := hK.directed hr ht
    obtain ⟨w', hw', hww, hwv⟩ := hK.directed hw hv
    exact (h2 w' (hK.subset hw') (hww.trans hwr) ⟨t, (hEe z t v hE').1, v, (hEe z t v hE').2, hE',
      hta, hww.trans hwt, hwv⟩).elim
  · obtain ⟨w, hw, hwr, hwa⟩ := hK'.directed hrK' haK
    have hzM := trans hZ hz
    have haM := trans hNM ha
    obtain ⟨w', hw', ⟨t, -, v, -, h1, h2, h3, h4⟩, -⟩ := hK'.meets_definable_denseBelow hw
      (Q := fun w ↦ D z a w) (by unfold D; zfdef [hL, hL']) fun w' hw' hww ↦ by
        obtain ⟨w'', h1, h2, h3⟩ := h z hz a ha haP w' hw' (hww.trans hwr) (hww.trans hwa)
        exact ⟨w'', h1, h2, h3⟩
    exact ⟨t, v, h1, h2, hK'.upward hw' h3.mem_right h3, hK'.upward hw' h4.mem_right h4⟩

/-- **Generic conditions of the stage `x` are good** for all dense sets of the submodel and for the
sets given by `E`, if they hit the latter. -/
theorem exists_demands (hB : Base S θ N) (hx : x ∈ insert κ κ) (hxN : x ∈ N)
    (hE : E ∈ M.carrier) (hZ : Z ∈ M.carrier) (hZN : Z ⊆ N)
    (hq : IsNGenericIn M.carrier (P S hx) N q)
    (hEe : ∀ z t u, ZFSet.pair z (ZFSet.pair t u) ∈ E → t ∈ N ∧ t ∈ (top S).P ∧ u ∈ (top S).P ∧
      restrict u x = u)
    (hit : ∀ K, IsGeneric (P S hx) K → q ∈ K → Hits S N x E Z K) :
    ∃ F, Demands S x N F ∧ Good S F N x q ∧ ∀ z ∈ Z, ∃ i ∈ ZFSet.omega, ∀ t u,
      ZFSet.pair i (ZFSet.pair t u) ∈ F → ZFSet.pair z (ZFSet.pair t u) ∈ E := by
  have hm := hB.model
  have hκ := ZFSet.mem_insert κ κ
  have hNM := hm.elem.1
  have hxM := csIter_mem_M S hx
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := (top S).P_mem
  have hL := (top S).le_mem
  have h0 := empty_mem M.carrier
  have h0N : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hxN⟩
  obtain ⟨c, hcM, hc⟩ := isCountableIn_prod hNM hNM hm.elem.2.1 hm.elem.2.1
  -- The demand for a dense set `D` has the index `(∅, D)` and the demand for `z` has the
  -- index `(P, z)`.
  let J := ZFSet.prod N N
  let R (j t u : ZFSet.{u}) : Prop :=
    (∀ D ∈ N, j = ZFSet.pair ∅ D → D ⊆ (top S).P → (∀ p ∈ (top S).P, ∃ d ∈ D,
      ZFSet.pair d p ∈ (top S).le) → t ∈ D) ∧
    ∀ z ∈ Z, j = ZFSet.pair (top S).P z → ZFSet.pair z (ZFSet.pair t u) ∈ E
  let F := ZFSet.pairSep (fun i y ↦ ∃ t ∈ N, ∃ u ∈ (top S).P, y = ZFSet.pair t u ∧ t ∈ (top S).P ∧
    u = restrict u x ∧ ∀ j ∈ J, ZFSet.pair j i ∈ c → R j t u) ZFSet.omega (ZFSet.prod N (top S).P)
  have hJ : J ∈ M.carrier := prod_mem hNM hNM
  have hF : F ∈ M.carrier := pairSep_mem (by unfold R; zfdef) hw (prod_mem hNM hP)
  have mF {i t u : ZFSet.{u}} : ZFSet.pair i (ZFSet.pair t u) ∈ F ↔ i ∈ ZFSet.omega ∧ t ∈ N ∧
      t ∈ (top S).P ∧ u ∈ (top S).P ∧ restrict u x = u ∧
        ∀ j ∈ J, ZFSet.pair j i ∈ c → R j t u := by
    constructor
    · intro h
      obtain ⟨_, hi, _, -, he, t', ht, u', hu, he', h1, h2, h3⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hi, ht, h1, hu, h2.symm, h3⟩
    · rintro ⟨hi, ht, h1, hu, h2, h3⟩
      exact ZFSet.mem_pairSep.mpr ⟨i, hi, _, ZFSet.pair_mem_prod.mpr ⟨ht, hu⟩, rfl, t, ht, u, hu,
        rfl, h1, h2.symm, h3⟩
  have hidx {j : ZFSet.{u}} (hj : j ∈ J) : ∃ i ∈ ZFSet.omega, ZFSet.pair j i ∈ c := by
    obtain ⟨i, hi, -⟩ := hc.1.2 j hj
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hc.1.1 hi)).2, hi⟩
  have hPN := hB.has.carrier
  have hdem : Demands S x N F := ⟨hF, fun i t u h ↦ by
    obtain ⟨h1, h2, h3, h4, h5, -⟩ := mF.mp h
    exact ⟨h1, h2, h3, h4, h5⟩, fun D hD hDP hDd ↦ by
      have hj : ZFSet.pair ∅ D ∈ J := ZFSet.pair_mem_prod.mpr ⟨h0N, hD⟩
      obtain ⟨i, hi, hji⟩ := hidx hj
      exact ⟨i, hi, fun t u h ↦ ((mF.mp h).2.2.2.2.2 _ hj hji).1 D hD rfl hDP hDd⟩⟩
  refine ⟨F, hdem, good_of_forall hx hq.1 fun K hK hqK i hi a haN haP haK ↦ ?_, fun z hz ↦ ?_⟩
  · have h1 : (top S).one ∈ K := hK.one_mem
    have h1P : restrict (top S).one x = (top S).one :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
    have hself : (top S).Le a a := .refl haP
    have hPne : (∅ : ZFSet.{u}) ≠ (top S).P := fun h ↦
      ZFSet.notMem_empty (top S).one (h ▸ (top S).one_mem_P)
    by_cases hj : ∃ j ∈ J, ZFSet.pair j i ∈ c
    swap
    · push Not at hj
      exact ⟨a, haP, _, (top S).one_mem_P, mF.mpr ⟨hi, haN, haP, (top S).one_mem_P, h1P,
        fun j hj' h ↦ (hj j hj' h).elim⟩, hself, haK, h1P.symm ▸ h1⟩
    obtain ⟨j, hj, hji⟩ := hj
    have huniq {j' : ZFSet.{u}} (hj' : j' ∈ J) (h : ZFSet.pair j' i ∈ c) : j' = j :=
      hc.2 j' hj' j hj i hi h hji
    by_cases hD : ∃ D ∈ N, j = ZFSet.pair ∅ D ∧ D ⊆ (top S).P ∧ (top S).IsDense D
    · obtain ⟨D, hDN, rfl, hDP, hDd⟩ := hD
      have hne : ∃ a, a ∈ N := ⟨_, haN⟩
      have hLN := hB.has.order
      have hDa : ZFSet.sep (fun t ↦ ZFSet.pair t a ∈ (top S).le) D ∈ N :=
        sep_mem_model hm hDN (by bdef hne)
      obtain ⟨hPx, hLx, -⟩ := csIter_reflect_stage S hm.mem hm.regular hκ hB.power
        hm.elem hB.has.carrier hB.has.order hx (sub_top S hx) hxN
      obtain ⟨t, htN, ht, htK⟩ := exists_mem_of_dense (hη := hκ) (hk := hx) hm hB.has ⟨hPx, hLx⟩
        (sub_top S hx) hxN hK hq hqK hDa (fun t ht ↦ hDP (ZFSet.sep_subset ht)) haK fun v hv ↦ by
          obtain ⟨h2, h3, h4, -⟩ := csIterConcat_props S hx hκ (sub_top S hx) hv.mem_left haP hv
          obtain ⟨d, hd, hdv⟩ := hDd _ h2
          have h5 := csIter_le_restrict S hx hκ hdv
          rw [h3] at h5
          exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hdv.trans h4⟩, h5⟩
      obtain ⟨htD, hta⟩ := ZFSet.mem_sep.mp ht
      refine ⟨t, hDP htD, _, (top S).one_mem_P, mF.mpr ⟨hi, htN, hDP htD, (top S).one_mem_P, h1P,
        fun j' hj' h ↦ ?_⟩, hta, htK, h1P.symm ▸ h1⟩
      obtain rfl := huniq hj' h
      refine ⟨fun D' _ h _ _ ↦ ?_, fun z _ h ↦ (hPne (ZFSet.pair_inj.mp h).1).elim⟩
      obtain rfl := (ZFSet.pair_inj.mp h).2
      exact htD
    by_cases hz : ∃ z ∈ Z, j = ZFSet.pair (top S).P z
    · obtain ⟨z, hz, rfl⟩ := hz
      obtain ⟨t, u, htu, hta, htK, huK⟩ := hit K hK hqK z hz a haN haP haK
      obtain ⟨h2, h3, h4, h5⟩ := hEe z t u htu
      refine ⟨t, h3, u, h4, mF.mpr ⟨hi, h2, h3, h4, h5, fun j' hj' h ↦ ?_⟩, hta, htK,
        h5.symm ▸ huK⟩
      obtain rfl := huniq hj' h
      refine ⟨fun D _ h ↦ (hPne (ZFSet.pair_inj.mp h).1.symm).elim, fun z' _ h ↦ ?_⟩
      obtain rfl := (ZFSet.pair_inj.mp h).2
      exact htu
    · refine ⟨a, haP, _, (top S).one_mem_P, mF.mpr ⟨hi, haN, haP, (top S).one_mem_P, h1P,
        fun j' hj' h ↦ ?_⟩, hself, haK, h1P.symm ▸ h1⟩
      obtain rfl := huniq hj' h
      exact ⟨fun D hDN h h2 h3 ↦ (hD ⟨D, hDN, h, h2, h3⟩).elim, fun z hz' h ↦ (hz ⟨z, hz', h⟩).elim⟩
  · have hj : ZFSet.pair (top S).P z ∈ J := ZFSet.pair_mem_prod.mpr ⟨hPN, hZN hz⟩
    obtain ⟨i, hi, hji⟩ := hidx hj
    exact ⟨i, hi, fun t u h ↦ ((mF.mp h).2.2.2.2.2 _ hj hji).2 z hz rfl⟩

end TopologyByExample.Forcing.TraceIteration
