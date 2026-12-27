/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Decode
public import TopologyByExample.Forcing.FilterLaver.CoidealMixed
public import TopologyByExample.Forcing.FilterLaver.StepCode

/-!
# One step which prolongs a tower and fills a family

Let `H` be the selective coideal of a tower, and let `v` be a sequential family. The poset of the
codes of the conditions of the forcing for `v` and `H` prolongs the tower and adds an infinite
pseudo-intersection of `v`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias ProperIteration CoidealTree ProperPreservation CreatureTower
open PartitionForcing.Different (Copy PreservesSouslin)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {J C e o v x y z T : ZFSet.{u}}

section Coded

variable (hC : Family N C) (hJ : J ∈ N) (hJc : IsCoding J)

/-- The function which gives the codes of the conditions. -/
noncomputable def codeMap (hC : Family N C) (J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p x ↦ ∃ s F, p = ZFSet.pair s F ∧ IsCode J s F x) (poset hC).P
    (powersetIn N (finSeqs ZFSet.omega))

/-- The relation between conditions and codes. -/
def Codes (N : Set ZFSet.{u}) (C J p x : ZFSet.{u}) : Prop :=
  ∃ s ∈ finSeqs ZFSet.omega, ∃ F, Body N C F ∧ p = ZFSet.pair s F ∧ IsCode J s F x

include hJ in
/-- Codes belong to the model. -/
theorem Codes.mem (h : Codes N C J y x) : x ∈ N := by
  obtain ⟨s, hs, F, hF, rfl, h⟩ := h
  rcases h with ⟨-, -, rfl⟩ | ⟨-, rfl⟩
  exacts [code_mem (empty_mem _) omega_mem, enc_mem hJ (seq_mem hs) hF.mem]

include hJ in
/-- The members of the graph. -/
theorem mem_codeMap : ZFSet.pair y x ∈ codeMap hC J ↔ Codes N C J y x := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, hy, _, -, he, s, F, rfl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨s', hs, F', hF, he⟩ := (mem_poset hC).mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨s, hs, F, hF, rfl, h⟩
  · have hx := h.mem hJ
    obtain ⟨s, hs, F, hF, rfl, h⟩ := h
    exact ⟨_, (mem_poset hC).mpr ⟨s, hs, F, hF, rfl⟩, x,
      (mem_powersetIn (finSeqs_mem_of_mem omega_mem)).mpr ⟨hx, h.subset⟩, rfl, s, F, rfl, h⟩

include hJ in
/-- The function belongs to the model. -/
theorem codeMap_mem : codeMap hC J ∈ N :=
  pairSep_mem (definable_isCode hJ) (poset hC).P_mem
    (powersetIn_mem (finSeqs_mem_of_mem omega_mem))

/-- The set of the codes. -/
noncomputable def codeSet (hC : Family N C) (J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ (poset hC).P, ZFSet.pair p x ∈ codeMap hC J)
    (powersetIn N (finSeqs ZFSet.omega))

/-- The order of the codes. -/
def CodeLe (hC : Family N C) (J x y : ZFSet.{u}) : Prop :=
  ∃ p ∈ (poset hC).P, ∃ q ∈ (poset hC).P, ZFSet.pair p x ∈ codeMap hC J ∧
    ZFSet.pair q y ∈ codeMap hC J ∧ ZFSet.pair p q ∈ (poset hC).le

include hJ in
/-- The members of the set of the codes. -/
theorem mem_codeSet : x ∈ codeSet hC J ↔ ∃ p, Codes N C J p x := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, p, _, h⟩ ↦ ⟨p, (mem_codeMap hC hJ).mp h⟩, fun ⟨p, h⟩ ↦ ?_⟩
  have h' := (mem_codeMap hC hJ).mpr h
  obtain ⟨_, hp, _, hx, he, -⟩ := ZFSet.mem_pairSep.mp h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hx, p, hp, h'⟩

omit [TransitiveModel N] in
include hJc in
/-- A code belongs to one condition. -/
theorem Codes.inj (hC : Family N C) (h : Codes N C J y x) (h' : Codes N C J z x) : y = z := by
  obtain ⟨s, hs, F, hF, rfl, h⟩ := h
  obtain ⟨t, ht, G, hG, rfl, h'⟩ := h'
  obtain ⟨rfl, rfl⟩ := h.inj hC hJc hs ht hF hG h'
  rfl

omit [TransitiveModel N] in
/-- A condition has one code. -/
theorem Codes.unique (h : Codes N C J z x) (h' : Codes N C J z y) : x = y := by
  obtain ⟨s, hs, F, hF, rfl, h⟩ := h
  obtain ⟨t, ht, G, hG, he, h'⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact existsUnique_isCode.unique h h'

include hJ in
private theorem codeLe_iff : CodeLe hC J x y ↔ ∃ p q, Codes N C J p x ∧ Codes N C J q y ∧
    (poset hC).Le p q := by
  constructor
  · rintro ⟨p, -, q, -, h1, h2, h⟩
    exact ⟨p, q, (mem_codeMap hC hJ).mp h1, (mem_codeMap hC hJ).mp h2, h⟩
  · rintro ⟨p, q, h1, h2, h⟩
    exact ⟨p, ForcingPoset.Le.mem_left h, q, ForcingPoset.Le.mem_right h,
      (mem_codeMap hC hJ).mpr h1, (mem_codeMap hC hJ).mpr h2, h⟩

omit [TransitiveModel N] in
private theorem exists_codes (hy : ∃ s ∈ finSeqs ZFSet.omega, ∃ F, Body N C F ∧
    y = ZFSet.pair s F) : ∃ x, Codes N C J y x := by
  obtain ⟨s, hs, F, hF, rfl⟩ := hy
  obtain ⟨x, hx, -⟩ := existsUnique_isCode (J := J) (s := s) (F := F)
  exact ⟨x, s, hs, F, hF, rfl, hx⟩

/-- The code of the greatest condition. -/
theorem codes_one (hC : Family N C) (J : ZFSet.{u}) :
    Codes N C J (poset hC).one (code ∅ ZFSet.omega) :=
  ⟨∅, empty_mem_finSeqs_omega, _, body_top hC, rfl, .inl ⟨rfl, rfl, rfl⟩⟩

/-- The poset of the codes. -/
noncomputable def codedPoset : ForcingPoset N where
  P := codeSet hC J
  le := ZFSet.pairSep (CodeLe hC J) (codeSet hC J) (codeSet hC J)
  one := code ∅ ZFSet.omega
  P_mem := by
    have h1 := codeMap_mem hC hJ
    have h2 := (poset hC).P_mem
    exact sep_mem_of_definable (by zfdef) (powersetIn_mem (finSeqs_mem_of_mem omega_mem))
  le_mem := by
    have h1 := codeMap_mem hC hJ
    have h2 := (poset hC).P_mem
    have h3 := (poset hC).le_mem
    have h4 : codeSet hC J ∈ N :=
      sep_mem_of_definable (by zfdef) (powersetIn_mem (finSeqs_mem_of_mem omega_mem))
    exact pairSep_mem (by unfold CodeLe; zfdef) h4 h4
  one_mem := code_mem (empty_mem _) omega_mem
  one_mem_P := (mem_codeSet hC hJ).mpr ⟨_, codes_one hC J⟩
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun x hx ↦ by
    obtain ⟨p, hp⟩ := (mem_codeSet hC hJ).mp hx
    exact ZFSet.mem_pairSep.mpr ⟨x, hx, x, hx, rfl, (codeLe_iff hC hJ).mpr ⟨p, p, hp, hp,
      (poset hC).le_refl p ((mem_poset hC).mpr (by
        obtain ⟨s, hs, F, hF, rfl, -⟩ := hp
        exact ⟨s, hs, F, hF, rfl⟩))⟩⟩
  le_trans := fun x y z h h' ↦ by
    obtain ⟨_, hx, _, hy, he, h1⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, hz, he, h2⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨p, q, hp, hq, hpq⟩ := (codeLe_iff hC hJ).mp h1
    obtain ⟨q', r, hq', hr, hqr⟩ := (codeLe_iff hC hJ).mp h2
    obtain rfl := hq.inj hJc hC hq'
    exact ZFSet.mem_pairSep.mpr ⟨x, hx, z, hz, rfl, (codeLe_iff hC hJ).mpr
      ⟨p, r, hp, hr, (poset hC).le_trans hpq hqr⟩⟩
  le_one := fun x hx ↦ by
    obtain ⟨p, hp⟩ := (mem_codeSet hC hJ).mp hx
    exact ZFSet.mem_pairSep.mpr ⟨x, hx, _, (mem_codeSet hC hJ).mpr ⟨_, codes_one hC J⟩, rfl,
      (codeLe_iff hC hJ).mpr ⟨p, _, hp, codes_one hC J, (poset hC).le_one p ((mem_poset hC).mpr (by
        obtain ⟨s, hs, F, hF, rfl, -⟩ := hp
        exact ⟨s, hs, F, hF, rfl⟩))⟩⟩

/-- The conditions of the poset. -/
theorem mem_codedPoset : x ∈ (codedPoset hC hJ hJc).P ↔ ∃ p, Codes N C J p x := mem_codeSet hC hJ

/-- The order of the poset. -/
theorem codedPoset_le : (codedPoset hC hJ hJc).Le x y ↔
    ∃ p q, Codes N C J p x ∧ Codes N C J q y ∧ (poset hC).Le p q := by
  refine Iff.trans ⟨fun h ↦ ?_, fun h ↦ ?_⟩ (codeLe_iff hC hJ)
  · obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · obtain ⟨p, q, hp, hq, -⟩ := (codeLe_iff hC hJ).mp h
    exact ZFSet.mem_pairSep.mpr ⟨x, (mem_codeSet hC hJ).mpr ⟨p, hp⟩, y,
      (mem_codeSet hC hJ).mpr ⟨q, hq⟩, rfl, h⟩

/-- The greatest condition of the poset. -/
theorem codedPoset_one : (codedPoset hC hJ hJc).one = code ∅ ZFSet.omega := rfl

/-- The poset of the codes is a copy of the forcing. -/
theorem copy_codedPoset : Copy (poset hC) (codedPoset hC hJ hJc) (codeMap hC J) where
  mem := codeMap_mem hC hJ
  func := by
    refine ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩
    · obtain ⟨p, hp, x, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hp, (mem_codeSet hC hJ).mpr ⟨p, (mem_codeMap hC hJ).mp hz⟩⟩
    · obtain ⟨x, hx⟩ := exists_codes (N := N) (C := C) (J := J) ((mem_poset hC).mp hp)
      exact ⟨x, (mem_codeMap hC hJ).mpr hx, fun y hy ↦ ((mem_codeMap hC hJ).mp hy).unique hx⟩
  surj x hx := ((mem_codeSet hC hJ).mp hx).imp fun _ ↦ (mem_codeMap hC hJ).mpr
  inj _ _ _ h h' := ((mem_codeMap hC hJ).mp h).inj hJc hC ((mem_codeMap hC hJ).mp h')
  one := (mem_codeMap hC hJ).mpr (codes_one hC J)
  le p q x y hp hq := by
    have hp := (mem_codeMap hC hJ).mp hp
    have hq := (mem_codeMap hC hJ).mp hq
    refine Iff.trans ⟨fun h ↦ ⟨p, q, hp, hq, h⟩, ?_⟩ (codedPoset_le hC hJ hJc).symm
    rintro ⟨p', q', hp', hq', h⟩
    rwa [hp.inj hJc hC hp', hq.inj hJc hC hq']

/-- The poset of the codes is proper. -/
theorem codedPoset_isProper : IsProperIn N (codedPoset hC hJ hJc) :=
  (copy_codedPoset hC hJ hJc).isProperIn (poset_isProper hC)

/-- The conditions are sets of finite sequences. -/
theorem codedPoset_subset : ∀ x ∈ (codedPoset hC hJ hJc).P, x ⊆ finSeqs ZFSet.omega := fun x hx ↦ by
  obtain ⟨_, _, _, _, _, _, h⟩ := (mem_codedPoset hC hJ hJc).mp hx
  exact h.subset

/-- The poset of the codes satisfies the isomorphism condition. -/
theorem codedPoset_isPicIn : IsPicIn N (codedPoset hC hJ hJc) := by
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hr : IsRegularCardinalIn N (aleph1In N) := isRegularCardinalIn_aleph1In
  have hw := omega_mem_heredCardLtIn h1 hr.1 omega_mem_aleph1In
  have hF := finSeqs_mem_heredCardLtIn h1 hr omega_mem_aleph1In hw
  exact isPicIn_of_countable (codedPoset_isProper hC hJ hJc) fun x hx ↦
    subset_mem_heredCardLtIn_of_mem h1 hr.1 (trans (codedPoset hC hJ hJc).P_mem hx) hF
      (codedPoset_subset hC hJ hJc x hx)

end Coded

section Generic

variable {M : CTM.{u}} (hC : Family M.carrier C) (hJ : J ∈ M.carrier) (hJc : IsCoding J)
  {G : Set ZFSet.{u}}

/-- The generic filter of conditions for a generic filter of codes. The set read from the codes
consists of the values of the generic real at the odd places. -/
theorem exists_generic (hG : IsGeneric (codedPoset hC hJ hJc) G) :
    ∃ H, ∃ hH : IsGeneric (poset hC) H,
      (M.extend _ hH).carrier ⊆ (M.extend _ hG).carrier ∧
        readSet G = values H (ZFSet.omega \ evens ZFSet.omega) := by
  let c := copy_codedPoset hC hJ hJc
  have hH := c.embedding.preimage_isGeneric hG
  have hm {p x : ZFSet.{u}} (h : Codes M.carrier C J p x) :
      p ∈ c.embedding.preimage G ↔ x ∈ G := by
    have h1 := (mem_codeMap hC hJ).mpr h
    have h2 : apply (codeMap hC J) p = x := apply_eq_of_mem (isFunction_of_isFunc c.func) h1
    exact ⟨fun h ↦ h2 ▸ h.2, fun h ↦ ⟨(c.mem_P h1).1, h2.symm ▸ h⟩⟩
  refine ⟨_, hH, c.embedding.genericExtension_subset G, ?_⟩
  ext n
  have hv : n ∈ values (c.embedding.preimage G) (ZFSet.omega \ evens ZFSet.omega) ↔
      ∃ i ∈ ZFSet.omega \ evens ZFSet.omega, ∃ s F, ZFSet.pair s F ∈ c.embedding.preimage G ∧
        ZFSet.pair i n ∈ s := by
    simp only [← mem_real hH]
    have hf := isFunc_real hH
    have hfi := isFunction_of_isFunc hf
    refine (mem_values hH fun _ h ↦ (ZFSet.mem_sdiff.mp h).1).trans (exists_congr fun i ↦
      and_congr_right fun hi ↦ ⟨?_, fun h ↦ (apply_eq_of_mem hfi h).symm⟩)
    rintro rfl
    exact pair_apply_mem hfi ((dom_eq_of_isFunc hf).symm ▸ (ZFSet.mem_sdiff.mp hi).1)
  rw [hv, mem_readSet]
  constructor
  · rintro ⟨-, k, hk, x, hx, h⟩
    obtain ⟨p, hp⟩ := (mem_codedPoset hC hJ hJc).mp (hG.subset hx)
    have hpG := (hm hp).mpr hx
    obtain ⟨s, hs, F, hF, rfl, hc⟩ := hp
    obtain ⟨i, hi, h⟩ := (hc.common hC hJc hs hF).mp ⟨k, hk, h⟩
    exact ⟨i, hi, s, F, hpG, h⟩
  · rintro ⟨i, hi, s, F, hp, h⟩
    obtain ⟨s', hs, F', hF, he⟩ := (mem_poset hC).mp (hH.subset hp)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨x, hx⟩ := exists_codes (J := J) ⟨s, hs, F, hF, rfl⟩
    refine ⟨(ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hs).1 h)).2, ?_⟩
    have hxG := (hm hx).mp hp
    obtain ⟨s', _, F', _, he, hc⟩ := hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨k, hk, h⟩ := (hc.common hC hJc hs hF).mpr ⟨i, hi, h⟩
    exact ⟨k, hk, x, hxG, h⟩

/-- A generic filter for the codes gives the same extension as one for the conditions. -/
theorem exists_same (hG : IsGeneric (codedPoset hC hJ hJc) G) :
    ∃ H, ∃ hH : IsGeneric (poset hC) H, M.extend _ hH = M.extend _ hG :=
  (copy_codedPoset hC hJ hJc).exists_extend hG

end Generic

section Mixed

variable (M : CTM.{u}) (hJ : J ∈ M.carrier) (hJc : IsCoding J)
  (hs : IsSequentialIn M.carrier o v) (ho : o ∈ M.carrier) (hv : v ∈ M.carrier)
  (hne : o.Nonempty) (hT : Coideal M.carrier (positive M.carrier T))

/-- The forcing which fills `v` and prolongs the tower `T`. -/
noncomputable def fillPoset (N : Set ZFSet.{u}) [TransitiveModel N] (hJ : J ∈ N)
    (hJc : IsCoding J) (hs : IsSequentialIn N o v) (ho : o ∈ N) (hv : v ∈ N) (hne : o.Nonempty)
    (hT : Coideal N (positive N T)) : ForcingPoset N :=
  codedPoset (family_mixed (coideal_positives hs ho hv hne) hT) hJ hJc

/-- The forcing which fills `v` prolongs the tower `T`. -/
theorem prolongs_fillPoset :
    Prolongs M (fillPoset M.carrier hJ hJc hs ho hv hne hT) T where
  laver G hG := by
    obtain ⟨H, hH, he⟩ := exists_same _ hJ hJc hG
    have h := hasLaverProperty_poset _ H hH
    change Localizes _ _ (M.extend _ hH).carrier at h
    rw [he] at h
    exact h
  souslin G hG W hW hWS := by
    obtain ⟨H, hH, he⟩ := exists_same _ hJ hJc hG
    have h := poset_preserves_souslin M _ hW hWS hH
    rw [he] at h
    exact h
  mem G hG := by
    obtain ⟨H, hH, hle, he⟩ := exists_generic _ hJ hJc hG
    exact he ▸ hle (values_mem M hH (sdiff_mem omega_mem (evens_mem omega_mem)))
  inf G hG := by
    obtain ⟨H, hH, -, he⟩ := exists_generic _ hJ hJc hG
    rw [he]
    exact values_inf hH odds_inf
  almost G hG Y hY h := by
    obtain ⟨H, hH, -, he⟩ := exists_generic _ hJ hJc hG
    rw [he]
    refine values_almostSubset hH (sdiff_mem omega_mem (evens_mem omega_mem)) odds_inf.1 hY
      fun t ht htE A hA ↦ ?_
    rw [sec_mixed_odd (coideal_positives hs ho hv hne) hT ht (ZFSet.mem_sdiff.mp htE).2] at hA ⊢
    exact h A hA

/-- The family is filled in the extension. -/
theorem isFilledIn_fillPoset {G : Set ZFSet.{u}}
    (hG : IsGeneric (fillPoset M.carrier hJ hJc hs ho hv hne hT) G) :
    IsFilledIn (M.extend _ hG).carrier o v := by
  obtain ⟨H, hH, he⟩ := exists_same _ hJ hJc hG
  refine he ▸ isFilledIn_extend M hH (evens_mem omega_mem) evens_inf ho hv
    fun t ht htE a ha A hA ↦ ?_
  rw [sec_mixed_even (coideal_positives hs ho hv hne) hT ht htE] at hA ⊢
  exact inter_positives hs ha hA (sec_mem hv (trans ho ha)) fun n _ ↦ mem_sec

end Mixed

end TopologyByExample.Forcing.FilterLaver.Iteration
