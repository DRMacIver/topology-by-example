/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CHIso
public import TopologyByExample.Forcing.Iteration.CHRows

/-!
# CH at initial stages of a countable support iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace CSIterCH

/-- For a forcing preserving the first uncountable cardinal it suffices to rule out
injections of the ground model's second uncountable ordinal into the new subsets of ω. -/
theorem ch_of_no_injection_of_aleph1 (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (he : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hno : ¬ HasInjectionIn (M.extend P hG).carrier (aleph2In M.carrier)
      (powersetIn (M.extend P hG).carrier ZFSet.omega)) :
    CHIn (M.extend P hG).carrier := by
  let N := (M.extend P hG).carrier
  have := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hk : aleph2In M.carrier ⊆ aleph2In N := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In (M := M.carrier))
        (isOrdinal_aleph2In (M := N)) with h | h | h
    · exact (isOrdinal_aleph2In (M := N)).isTransitive _ h
    · rw [h]
    obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem h
    have hbad : HasInjectionIn N (aleph2In N) (aleph1In N) :=
      ⟨f, hsub hf, by rw [he]; exact hi⟩
    exact (not_hasInjectionIn_cardSuccIn (M := N) aleph1In_mem hbad).elim
  by_contra h
  have hw : powersetIn N ZFSet.omega ∈ N := powersetIn_mem omega_mem
  exact hno (hasInjectionIn_trans (hsub aleph2In_mem) aleph2In_mem hw
    (hasInjectionIn_of_subset (hsub aleph2In_mem) hk)
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hw aleph1In_mem h))

/-- For a proper forcing it suffices to rule out injections of the ground
model's second uncountable ordinal into the new subsets of ω. -/
theorem ch_of_no_injection (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hp : IsProperIn M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hno : ¬ HasInjectionIn (M.extend P hG).carrier (aleph2In M.carrier)
      (powersetIn (M.extend P hG).carrier ZFSet.omega)) :
    CHIn (M.extend P hG).carrier :=
  ch_of_no_injection_of_aleph1 M P hG (proper_preserves_aleph1 M P hp hG) hno

private theorem unpack {N : Set ZFSet.{u}} [TransitiveModel N] {θ A a b c d e f : ZFSet.{u}}
    (ht : θ ∈ N) (hr : IsRegularCardinalIn N θ)
    (ha : IsCountableElemSubmodel N A (heredCardLtIn N θ))
    (h : ZFSet.pair a (ZFSet.pair b (ZFSet.pair c (ZFSet.pair d (ZFSet.pair e f)))) ∈ A) :
    a ∈ A ∧ b ∈ A ∧ c ∈ A ∧ d ∈ A ∧ e ∈ A ∧ f ∈ A := by
  obtain ⟨ha', h⟩ := elemSubmodel_pair_proj_mem ht hr ha.2.2 h
  obtain ⟨hb, h⟩ := elemSubmodel_pair_proj_mem ht hr ha.2.2 h
  obtain ⟨hc, h⟩ := elemSubmodel_pair_proj_mem ht hr ha.2.2 h
  obtain ⟨hd, h⟩ := elemSubmodel_pair_proj_mem ht hr ha.2.2 h
  exact ⟨ha', hb, hc, hd, elemSubmodel_pair_proj_mem ht hr ha.2.2 h⟩

end CSIterCH

open CSIterCH

/-- Over CH, a countable support iteration of length ω₂ with proper iterands
and the stage isomorphism property preserves CH at every stage below ω₂.
Two isomorphic countable elementary submodels give two equal rows in any
purported enumeration of ω₂ distinct reals. -/
theorem csIter_ch {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hproper : CSIterAllProper M spec)
    (hiso : CSIterStageIsoFixed M spec) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) G) :
    CHIn (M.extend _ hG).carrier := by
  have := M.model
  let κ := aleph2In M.carrier
  have hk : κ ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hα' := ZFSet.mem_insert_of_mem κ hα
  have hκ := ZFSet.mem_insert κ κ
  let P := csIterPoset M spec hα'
  let Q := csIterPoset M spec hκ
  have proper {δ} (hδ : δ ∈ insert κ κ) :
      IsProperIn M.carrier (csIterPoset M spec hδ) :=
    csIter_isProper_of_shelahIH spec hδ (csIter_shelah_extension spec hproper hδ)
  apply ch_of_no_injection M P (proper hα') hG
  intro hinj
  obtain ⟨σ, hs, hn, p, hp, hdist⟩ := distinct_rows_name M P hG hk hinj
  obtain ⟨C, hc, hC, hd, he⟩ := mkFuncIn_mem (prod_mem hk hw)
    (F := check P.one) (fun _ hx ↦ check_mem P.one_mem (trans (prod_mem hk hw) hx))
    (definable2_check P.one_mem)
  let x := ZFSet.pair Q.P (ZFSet.pair Q.le (ZFSet.pair σ (ZFSet.pair p (ZFSet.pair α C))))
  have hx : x ∈ M.carrier := pair_mem Q.P_mem (pair_mem Q.le_mem
    (pair_mem hs (pair_mem (trans P.P_mem hp) (pair_mem (trans hk hα) hc))))
  obtain ⟨θ, ht, hr, h1, hdata⟩ := exists_regular_uncountable_cardinal_with
    (insert_mem (powersetIn_mem Q.P_mem) (upair_mem hk hx))
  have hwθ : ZFSet.omega.{u} ∈ θ := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have htr := heredCardLtIn_isTransitive ht hr.1
  have hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ :=
    htr _ hdata (ZFSet.mem_insert _ _)
  have hkH : κ ∈ heredCardLtIn M.carrier θ :=
    htr _ hdata (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (.inl rfl)))
  have hxH : x ∈ heredCardLtIn M.carrier θ :=
    htr _ hdata (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (.inr rfl)))
  have hxsub : ({x} : ZFSet.{u}) ⊆ heredCardLtIn M.carrier θ :=
    fun _ hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ hxH
  obtain ⟨i, hi, j, hj, hij, A, -, B, -, h, -, ha, hb, hxa, hxb, hia, -, hiab, him, hfix,
    hinit, hsub⟩ := exists_isomorphic_submodels_of_ch hCH ht (singleton_mem hx) hxsub
      (isCountableIn_singleton hx) ⟨x, ZFSet.mem_singleton.mpr rfl⟩ (htr _ hkH)
  obtain ⟨hpa, hla, hsa, hqa, haa, hca⟩ := unpack ht hr ha (hxa (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨hpb, hlb, hsb, -, hab, hcb⟩ := unpack ht hr hb (hxb (ZFSet.mem_singleton.mpr rfl))
  have hai := ((hinit α).mpr ⟨hab, hsub α haa hα⟩).2
  have hi' := ZFSet.mem_insert_of_mem κ hi
  have hio := isOrdinal_aleph2In.mem hi
  obtain ⟨hpi, hli, hpowi⟩ := csIter_reflect_stage spec ht hr hκ hpow ha hpa hla hi'
    (isOrdinal_aleph2In.isTransitive _ hi) hia
  have hpi' : p ∈ (csIterPoset M spec hi').P :=
    csIterP_mono spec (trans hk hα) (trans hk hi) (hio.isTransitive _ hai) hp
  obtain ⟨r, hrp, hle, hgen⟩ := proper hi' θ ht hr h1 hpowi A ha hpi hli p hpi' hqa
  have hgena := csIter_restrict_isNGeneric spec ht hr ha hi' hα'
    (hio.isTransitive _ hai) hpi haa hrp hgen
  obtain ⟨hgenb, hag⟩ := csIter_pic_iso_step spec hiso ht hr hwθ hpow ha hb hiab hfix
    hinit hpa hla hpb hlb hi hj hij hia hgen haa hai
  have hle' := csIter_le_restrict spec hα' hi' hle
  have hrest : restrict p α = p := by
    have hf := (mem_csIterP spec hα').mp hp
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
    obtain ⟨ξ, t, rfl⟩ := hf.2.1.1 _ hz
    exact mem_restrict.mpr ⟨hz, ξ, hf.2.2.1 (mem_dom.mpr ⟨t, hz⟩), t, rfl⟩
  rw [hrest] at hle'
  obtain ⟨K, hK, hrK⟩ := exists_generic M P hle'.mem_left
  have hneq := hdist K hK (hK.upward hrK hp hle') i hi j hj hij
  obtain ⟨hpa', hla', hpowα⟩ := csIter_reflect_stage spec ht hr hκ hpow ha hpa hla hα'
    (isOrdinal_aleph2In.isTransitive _ hα) haa
  obtain ⟨hpb', hlb', -⟩ := csIter_reflect_stage spec ht hr hκ hpow hb hpb hlb hα'
    (isOrdinal_aleph2In.isTransitive _ hα) hab
  exact hneq (rows_agree M P ht hr hwθ hpowα ha hb hiab hfix hpa' hla' hpb' hlb'
    hgena hgenb hK hrK (hag K hK hrK).1 hn hsa hsb hC hca hcb hd he hia him hi hj)

end TopologyByExample.Forcing
