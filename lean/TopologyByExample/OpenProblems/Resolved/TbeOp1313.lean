/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Forcing.FiniteSupportAlpha.SparseCodes
public import TopologyByExample.Forcing.Certificates.Basic
import TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.RandomSampling.SmallSupport
import all TopologyByExample.Forcing.SplittingCompacta.Random
import TopologyByExample.Forcing.ColumnModels.RandomValues
import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Spaces.PLots
import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.MeasurableSpace.Card
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import TopologyByExample.OpenProblems.Resolved.BorelPowers.Blocks
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Counting universally measurable sets in the random model

Following the random extension approach of Larson, Neeman and Shelah,
*Universally measurable sets in generic extensions*, Fund. Math. 208 (2010),
we use ground-model readings of reals and sparse codes for null sets.
An initial segment of the coordinates suffices to compute Borel inner
approximations whose union is the whole universally measurable set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal MeasureTheory
open scoped Function

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1313

open Forcing Forcing.TransitiveModel Forcing.RandomColumns
open PLotsSpace EncyclopediaAndHandbook

private abbrev Z := ZFSet.{0}
private abbrev O := ZFSet.omega.{0}
private abbrev B := rndBinSeqs.{0}

/-- Clopen readings from an array of bits. The coordinate maps have few
restrictions to any bounded segment. Given a null test, one may change
the bits in a bounded segment to escape the test. -/
@[expose] public def Readings (V : Set ZFSet.{0}) [TransitiveModel V] : Prop :=
  ∃ X ∈ V, ∃ E ∈ V, ∃ C ∈ V, HasInjectionIn V C (aleph1In V) ∧
    (∀ α ∈ aleph2In V, ∃ D ∈ V, HasInjectionIn V D (aleph1In V) ∧
      ∀ e ∈ E, ∃ d ∈ D, ∀ n ∈ ZFSet.omega,
        (apply d n = α ∧ apply e n ∉ α) ∨ (apply d n = apply e n ∧ apply e n ∈ α)) ∧
    (∀ r ∈ powersetIn V ZFSet.omega, ∃ c ∈ C, ∃ e ∈ E, ∀ n ∈ ZFSet.omega,
      n ∈ r ↔ ∃ t ∈ rndBinSeqs, ZFSet.pair n t ∈ c ∧
        ∀ i ∈ ZFSet.omega, ∀ b ∈ zfNat 2, ZFSet.pair i b ∈ t →
          (b = zfNat 1 ↔ ZFSet.pair (apply e i) (zfNat 1) ∈ X)) ∧
    ∀ F ∈ V, IsSparseFamilyIn V F → ∃ β ∈ aleph2In V,
      ∀ e ∈ E, ∃ y ∈ powersetIn V ZFSet.omega, ¬ IsHitBy F y ∧
        ∀ i ∈ ZFSet.omega, apply e i ∉ β →
          (i ∈ y ↔ ZFSet.pair (apply e i) (zfNat 1) ∈ X)

set_option maxHeartbeats 1500000 in
-- Translate the reading and avoidance clauses together to a single formula.
private theorem sentence : HasSentence.{0} fun V _ ↦ Readings V :=
  HasSentence.of_uniform (by unfold Readings IsSparseFamilyIn IsHitBy; uform_auto)

section Ground

variable {V : Set Z} [TransitiveModel V]

/-- Extend the part of the injection above the cutoff to a whole block
of a pairing, filling unused places with coordinates outside the cutoff. -/
private theorem pad {β e : Z} (hb : β ∈ aleph2In V) (he : e ∈ V)
    (hi : IsInjection O (aleph2In V) e) :
    ∃ p ∈ V, IsInjection (ZFSet.prod (aleph2In V) O) (aleph2In V) p ∧
      ∀ n ∈ O, apply p (ZFSet.pair ∅ n) ∉ β ∧
        (apply e n ∉ β → apply p (ZFSet.pair ∅ n) = apply e n) := by
  let K := aleph2In V
  let I := ZFSet.prod K O
  have hk : K ∈ V := aleph2In_mem
  have hw : O ∈ V := omega_mem
  have hz : (∅ : Z) ∈ V := empty_mem V
  have hb' := trans hk hb
  have hI := prod_mem hk hw
  have hr := ran_mem he
  have hsmall := hasInjectionIn_union_aleph1 hb' hr
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hb)
    (smallIn_of_isCountableIn hr (SplittingCompacta.countable_ran hk
       ((mem_funsIn hw hk).mpr ⟨he,hi.1⟩)))
  let W := β ∪ ran e
  have hW := union_mem hb' hr
  have hT := sdiff_mem hk hW
  have hlarge : ¬ SmallIn V (K \ W) := fun h ↦ not_hasInjectionIn_aleph2In_aleph1In
    (smallIn_of_cover_two hk hW hT hsmall h fun _ hx ↦
      or_iff_not_imp_left.mpr fun hn ↦ ZFSet.mem_sdiff.mpr ⟨hx,hn⟩)
  obtain ⟨j,hj,hji⟩ := hasInjectionIn_trans hI hk hT
    (hasInjectionIn_infinite_ord_prod_omega hk isOrdinal_aleph2In (omega_subset_alephNatIn 2))
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hT aleph1In_mem hlarge)
  have hjs {z} (hz : z ∈ I) := ZFSet.mem_sdiff.mp (apply_mem_codomain hji.1 hz)
  let P (z y : Z) := (∃ i ∈ O, z = ZFSet.pair ∅ i ∧ apply e i ∉ β ∧ y = apply e i) ∨
    (y = apply j z ∧ ∀ i ∈ O, z = ZFSet.pair ∅ i → apply e i ∈ β)
  obtain ⟨p,hp,hpf,hp'⟩ := exists_selector_of_definable hI hk (P := P)
    (by unfold P; zfdef [DefTerm.apply]) fun z h ↦ by
      by_cases ht : ∃ i ∈ O, z = ZFSet.pair ∅ i ∧ apply e i ∉ β
      · obtain ⟨i,hi',hz',ht⟩ := ht
        exact ⟨_,apply_mem_codomain hi.1 hi',Or.inl ⟨i,hi',hz',ht,rfl⟩⟩
      push Not at ht
      exact ⟨_,(hjs h).1,Or.inr ⟨rfl,ht⟩⟩
  have dis {z i} (hz : z ∈ I) (hi' : i ∈ O) (h : apply j z = apply e i) : False :=
    (hjs hz).2 (ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨i, h.symm ▸
      pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ hi')⟩)))
  refine ⟨p,hp,isInjection_of_apply_inj hpf ?_, fun n hn ↦ ?_⟩
  · intro z h z' h' heq
    rcases hp' z h with ⟨i,hi',hz',-,he₁⟩ | ⟨he₁,-⟩ <;>
      rcases hp' z' h' with ⟨k,hk',hzk,-,he₂⟩ | ⟨he₂,-⟩ <;> rw [he₁,he₂] at heq
    · rw [hz',hzk,hi.apply_inj hi' hk' heq]
    · exact (dis h' hi' heq.symm).elim
    · exact (dis h hk' heq).elim
    exact hji.apply_inj h h' heq
  have h0 : (∅ : Z) ∈ K := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have h := ZFSet.pair_mem_prod.mpr ⟨h0,hn⟩
  rcases hp' _ h with ⟨i,-,heq,hn',hv⟩ | ⟨hv,ht⟩
  · obtain rfl := (ZFSet.pair_inj.mp heq).2
    exact ⟨hv.symm ▸ hn', fun _ ↦ hv⟩
  rw [hv]
  exact ⟨fun hm ↦ (hjs h).2 (ZFSet.mem_union.mpr (.inl hm)),
    fun hh ↦ (hh (ht n hn rfl)).elim⟩

end Ground

section Random

variable {M : CTM.{0}} {K : Z} {hK : K ∈ M.carrier} {hw : O ⊆ K} {x : Z → Bool}

/-- Reading a random block from the bit graph of a generic point. -/
private theorem rnd_bit (hx : IsGeneric (randomPoset M.carrier K hK hw)
    (pointFilter M hK hw x)) {p : Z} (hp : p ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod K O) K p) {n : Z} (hn : n ∈ O) :
    n ∈ onesOf (rndReal M hK hw p (pointFilter M hK hw x) ∅) ↔
      ZFSet.pair (apply p (ZFSet.pair ∅ n)) (zfNat 1) ∈ graph x K := by
  have h0 : (∅ : Z) ∈ K := hw ZFSet.omega_zero
  have h := ZFSet.pair_mem_prod.mpr ⟨h0,hn⟩
  let a := apply p (ZFSet.pair ∅ n)
  have ha : a ∈ K := apply_mem_codomain hi.1 h
  have hap := pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ h)
  obtain ⟨hr,h1,h2⟩ := rndReal_mem_cantorRealsIn M hK hw hp hi h0 hx
  have hr' := (mem_cantorRealsIn.mp hr).2
  obtain ⟨hd,hd'⟩ := rnd_decide_bit_dense hK hw ha
  obtain ⟨q,hq,hqd⟩ := hx.meets_dense _ hd hd'
  obtain ⟨-,e,-,T,-,rfl,i,hi',hia,hh⟩ := ZFSet.mem_sep.mp hqd
  have hei := ((mem_randomPoset_P hK hw).mp hq.1)
  obtain ⟨e',-,T',-,heq,hei,-⟩ := hei
  obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨i,rfl⟩ := mem_omega_iff.mp hi'
  have hxp : x ∈ randomSet (ZFSet.pair e T) := hq.2
  rw [randomSet_pair] at hxp
  have ht : word (along x e) (i+1) ∈ T := hxp (i+1)
  have ht' : ZFSet.pair (zfNat i) (bit (x a)) ∈ word (along x e) (i+1) :=
    pair_mem_word.mpr ⟨i,by omega,rfl,by rw [along,
      apply_eq_of_mem (isFunction_of_isFunc hei.1) hia]⟩
  rw [mem_onesOf, and_iff_right hn, pair_mem_graph, and_iff_right ha]
  change _ ↔ zfNat 1 = bit (x a)
  rcases hh with hf | hf
  · have hb : x a = true := by
      cases hb : x a
      · rw [hb] at ht'
        exact (hf _ ht ht').elim
      rfl
    exact iff_of_true (h1 _ _ _ _ _ hq hi' hn hap hia hf) (by rw [hb]; rfl)
  · refine iff_of_false (fun ht1 ↦ ?_) fun he ↦ hf _ ht (he.symm ▸ ht')
    exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hr').2 _ _ _
      (h2 _ _ _ _ _ hq hi' hn hap hia hf) ht1)

/-- Every sparse code in the extension has bounded support. -/
private theorem escape {hK : aleph2In M.carrier ∈ M.carrier} {hw : O ⊆ aleph2In M.carrier}
    (hx : IsGeneric (randomPoset M.carrier _ hK hw) (pointFilter M hK hw x))
    {F : Z} (hF : F ∈ (model M hK hw hx).carrier)
    (hs : IsSparseFamilyIn (model M hK hw hx).carrier F) :
    ∃ β ∈ aleph2In M.carrier, ∀ e ∈ M.carrier, IsInjection O (aleph2In M.carrier) e →
      ∃ y ∈ powersetIn (model M hK hw hx).carrier O, ¬ IsHitBy F y ∧
        ∀ i ∈ O, apply e i ∉ β →
          (i ∈ y ↔ ZFSet.pair (apply e i) (zfNat 1) ∈ graph x (aleph2In M.carrier)) := by
  have ho : O ∈ M.carrier := omega_mem
  have hb : B ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨c,hc,hcn,hch⟩ := exists_nullCode_of_sparse hF hs.sparse
  obtain ⟨Φ,hΦ,hread⟩ := SplittingCompacta.exists_code_name M hx hc hcn
  obtain ⟨hm,hi⟩ := randomPoset_support_card_le hK hw (prod_mem ho hb) ho isOrdinal_omega
    (fun _ h ↦ h) (isCountableIn_prod ho hb isCountableIn_omega isCountableIn_rndBinSeqs) hΦ
  obtain ⟨a,ha,hai,har⟩ := rnd_exists_enum_of_isCountableIn hK (union_mem hm ho)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ ZFSet.sep_subset h) (hw ·))
    (isCountableIn_union hm ho hi isCountableIn_omega)
  have hr := ran_mem ((mem_funsIn ho hK).mp ha).1
  obtain ⟨β,hβ,hβ'⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hr
    (ran_subset_of_isFunc hai.1)
    (smallIn_of_isCountableIn hr (SplittingCompacta.countable_ran hK ha))
  refine ⟨β,hβ,fun e he hei ↦ ?_⟩
  obtain ⟨p,hp,hpi,hp'⟩ := pad hβ he hei
  have h0 : (∅ : Z) ∈ aleph2In M.carrier := hw ZFSet.omega_zero
  have hreal := (rndReal_mem_cantorRealsIn M hK hw hp hpi h0 hx).1
  obtain ⟨hmr,hfr⟩ := mem_cantorRealsIn.mp hreal
  refine ⟨_, (mem_powersetIn omega_mem).mpr ⟨onesOf_mem hmr,ZFSet.sep_subset⟩, fun hhit ↦
    rndReal_avoids_nullCode M hK hw hp hpi h0 ha hai ?_ ?_ hΦ ?_ hx hcn hread
      (hch _ hfr hhit), fun i hi hiβ ↦ ?_⟩
  · exact fun _ h ↦ har.symm ▸ ZFSet.mem_union.mpr (Or.inr h)
  · exact fun n hn h ↦ (hp' n hn).1 (hβ' h)
  · intro z hz u hu
    have hu' := ((mem_antichainsIn _).mp
      (apply_mem_codomain ((mem_funsIn (prod_mem ho hb) (antichainsIn_mem _)).mp hΦ).2 hz)).2.1 hu
    obtain ⟨b,hb',T,hT,rfl,hbi,-⟩ := (mem_randomPoset_P hK hw).mp hu'
    refine ⟨b,T,rfl,?_⟩
    intro v hv
    obtain ⟨i,hi⟩ := mem_ran.mp hv
    obtain ⟨hi',hv'⟩ := ZFSet.pair_mem_prod.mp (hbi.1.1 hi)
    rw [har]
    exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
      ⟨hv',z,hz,_,hu,b,hb',T,hT,rfl,i,hi',hi⟩))
  rw [rnd_bit hx hp hpi hi,(hp' i hi).2 hiβ]

end Random

private theorem ground_value {K e c : Z} (he : IsInjection O K e) (x : Z → Bool) (n : ℕ) :
    n ∈ value c (along x e) ↔
      ∃ t ∈ B, ZFSet.pair (zfNat n) t ∈ c ∧
        ∀ i ∈ O, ∀ b ∈ zfNat 2, ZFSet.pair i b ∈ t →
          (b = zfNat 1 ↔ ZFSet.pair (apply e i) (zfNat 1) ∈ graph x K) := by
  constructor
  · rintro ⟨l,hl⟩
    refine ⟨_,word_mem _ _,hl,fun i hi b _ hi' ↦
      ?_⟩
    obtain ⟨k,-,rfl,rfl⟩ := pair_mem_word.mp hi'
    rw [pair_mem_graph, and_iff_right (apply_mem_codomain he.1 hi)]
    exact eq_comm
  rintro ⟨t,ht,hc,hh⟩
  obtain ⟨y,l,rfl⟩ := exists_word ht
  have hw : word y l = word (along x e) l := by
    refine word_eq_iff.mpr fun i hi ↦ Bool.eq_iff_iff.mpr ?_
    have h := hh _ (zfNat_mem_omega i) _ (bit_mem (y i))
      (pair_mem_word.mpr ⟨i,hi,rfl,rfl⟩)
    rw [pair_mem_graph, and_iff_right (apply_mem_codomain he.1 (zfNat_mem_omega i)),
      eq_comm (a := zfNat 1)] at h
    change bit (y i) = bit true ↔ bit (along x e i) = bit true at h
    exact (bit_injective.eq_iff.symm.trans h).trans bit_injective.eq_iff
  exact ⟨l,hw ▸ hc⟩

private theorem extension (M : CTM.{0}) (hch : CHIn M.carrier)
    (x : Z → Bool) (hx : IsGeneric (randomAleph2 M)
      (pointFilter M aleph2In_mem (omega_subset_alephNatIn 2) x)) :
    Readings (M.extend (randomAleph2 M) hx).carrier := by
  let V := M.carrier
  let K := aleph2In M.carrier
  let N := (M.extend (randomAleph2 M) hx).carrier
  have hk : K ∈ V := aleph2In_mem
  have hw : O ∈ V := omega_mem
  have hb : B ∈ V := rndBinSeqs_mem
  have hk' : O ⊆ K := omega_subset_alephNatIn 2
  have hccc : HasCCC V (randomAleph2 M) := randomPoset_hasCCC hk hk'
  have h1 : aleph1In N = aleph1In V := ccc_aleph1In_eq M _ hccc hx
  have h2 : aleph2In N = K := ccc_aleph2In_eq M _ hccc hx
  have hs : V ⊆ N := subset_genericExtension _ hx.one_mem
  let C := powersetIn V (ZFSet.prod O B)
  let E := ZFSet.sep (IsInjection O K) (funsIn V O K)
  have hC : C ∈ V := powersetIn_mem (prod_mem hw hb)
  have hE : E ∈ V := by
    have h := (PureDelta0.isInjection 1 2 0).toDefinable1 (M := V) [O,K]
      (by simp [hk,hw])
    exact sep_mem_of_definable (h.of_iff fun _ _ ↦ Iff.rfl) (funsIn_mem hw hk)
  have hsm : SmallIn V C := hasInjectionIn_trans hC (powersetIn_mem hw) aleph1In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hw hb) hw
      (isCountableIn_prod hw hb isCountableIn_omega isCountableIn_rndBinSeqs)) hch
  have pres {A} (h : SmallIn V A) : HasInjectionIn N A (aleph1In N) := by
    rw [h1]
    exact h.mono hs
  have emem {e} (he : e ∈ E) : e ∈ V ∧ IsInjection O K e :=
    ⟨trans hE he,(ZFSet.mem_sep.mp he).2⟩
  refine ⟨_,graph_mem M hk hk' hx, E,hs hE,C,hs hC,pres hsm,?_,?_,?_⟩
  · intro α hα
    have hα' : α ∈ K := h2 ▸ hα
    have ha := trans hk hα'
    have haa := insert_mem ha ha
    have hD := funsIn_mem hw haa
    refine ⟨_, hs hD, pres (hasInjectionIn_funsIn_omega_of_inj_aleph1 hch haa
      (smallIn_insert ha ha (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hα'))),
      fun e he ↦ ?_⟩
    have hem := (emem he).1
    obtain ⟨d,hd,hdf,hd'⟩ := exists_selector_of_definable hw haa (P := fun n y ↦
        (y = α ∧ apply e n ∉ α) ∨ (y = apply e n ∧ apply e n ∈ α))
      (by zfdef [DefTerm.apply]) fun n _ ↦ by
        by_cases h : apply e n ∈ α
        · exact ⟨_,ZFSet.mem_insert_of_mem _ h,.inr ⟨rfl,h⟩⟩
        exact ⟨_,ZFSet.mem_insert _ _,.inl ⟨rfl,h⟩⟩
    exact ⟨d,(mem_funsIn hw haa).mpr ⟨hd,hdf⟩,hd'⟩
  · intro r hr
    obtain ⟨e,he,hei,c,hc,hcl,hr'⟩ := exists_value M hk hk' hx
      ((mem_powersetIn omega_mem).mp hr).1
    refine ⟨c,(mem_powersetIn (prod_mem hw hb)).mpr ⟨hc,hcl.1⟩,
      e,ZFSet.mem_sep.mpr ⟨(mem_funsIn hw hk).mpr ⟨he,hei.1⟩,hei⟩,fun n hn ↦ ?_⟩
    obtain ⟨i,rfl⟩ := mem_omega_iff.mp hn
    exact (hr' i).trans (ground_value hei x i)
  intro F hF hsF
  obtain ⟨β,hβ,h⟩ := escape (hK := hk) (hw := hk') hx hF hsF
  exact ⟨β,h2.symm ▸ hβ,fun e he ↦ h e (emem he).1 (emem he).2⟩

/-- The random model hypothesis used to bound the number of universally
measurable sets. -/
@[expose] public def Hypothesis : Prop :=
  Readings (univ : Set ZFSet.{0}) ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠

/-- Forcing with ℵ₂ independent fair coins over a GCH ground model. -/
public noncomputable def consistent : ConsistentWithZFC Hypothesis where
  sentence := .and sentence.choose powerAleph1EqContinuumSentence
  isSentence := by
    change max sentence.choose.freeBound powerAleph1EqContinuumSentence.freeBound = 0
    rw [sentence.choose_spec.1,isSentence_powerAleph1EqContinuumSentence]
    rfl
  faithful := and_congr (sentence.choose_spec.2 univ)
    satisfies_powerAleph1EqContinuumSentence_univ_iff
  model := by
    obtain ⟨M,-,hg,-⟩ := exists_ctm_constructible.{0}
    have hc := gchIn_implies_chIn hg
    obtain ⟨x,hx⟩ := (RandomColumns.ae_isGeneric M aleph2In_mem
      (omega_subset_alephNatIn 2)).exists
    exact ⟨M.extend (randomAleph2 M) hx, (sentence.choose_spec.2 _).mpr (extension M hc x hx),
      satisfies_powerAleph1EqContinuumSentence_iff.mpr
        ((randomAleph2_power_iff M hx (continuum_le_of_ch hc)).mpr
          (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In))⟩

private theorem small (i : OmegaTwo) : Nonempty (↥(Iio i) ↪ OmegaOne) := by
  let f (x : Iio i) : i.toOrd.ToType := Ordinal.ToType.mk
    ⟨x.val.toOrd, OmegaTwo.toOrd_lt_iff.mpr x.property⟩
  have hf : Function.Injective f := by
    intro x y h
    unfold f at h
    have he₀ := Ordinal.ToType.mk.injective h
    have he : x.val.toOrd = y.val.toOrd :=
      congrArg (fun a : Iio i.toOrd ↦ a.val) he₀
    exact Subtype.ext (OmegaTwo.mkIso.symm.injective (Subtype.ext he))
  refine (Cardinal.le_def _ _).mp ((mk_le_of_injective hf).trans ?_)
  rw [mk_toType, OrdinalCardinalities.omegaOne]
  exact Order.le_of_lt_succ (lt_ord.mp i.toOrd_lt)

private theorem closure_point (f : OmegaTwo → OmegaTwo) :
    ∃ δ : OmegaTwo, δ.IsOmegaOneLimit ∧ ∀ i < δ, f i < δ := by
  classical
  by_contra! h
  choose j hj hf using h
  obtain ⟨a, ha⟩ := OmegaTwo.pressing_down j hj
  obtain ⟨e⟩ := small a.succ
  let g : OmegaOne → OmegaTwo := Function.extend e (fun i ↦ f i.val) (fun _ ↦ ⊥)
  obtain ⟨b, hb⟩ := OmegaTwo.exists_gt_of_omegaOne g
  obtain ⟨δ, hδ, hlt, hj'⟩ := ha b
  have hh := hb (e ⟨j δ hδ, hj'.trans_lt a.lt_succ⟩)
  unfold g at hh
  rw [Function.Injective.extend_apply e.injective] at hh
  exact (hf δ hδ).not_gt (hh.trans hlt)

private theorem measurable_iff {A : Set ℝ} : IsBorelSet A ↔ MeasurableSet A := by
  rw [BorelSpace.measurable_eq (α := ℝ)]
  exact BorelPowers.borel_iff

private theorem bracket {A : Set ℝ} (ha : IsUniversallyMeasurableReal A)
    (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    ∃ C N : Set ℝ, MeasurableSet C ∧ MeasurableSet N ∧ C ⊆ A ∧ A ⊆ C ∪ N ∧ μ N = 0 := by
  have hadd (V : ℕ → Set ℝ) (hv : ∀ n, IsBorelSet (V n)) (hd : Pairwise (Disjoint on V)) :
      HasSum (fun n ↦ μ.real (V n)) (μ.real (⋃ n, V n)) := by
    have he := measure_iUnion (μ := μ) hd (fun n ↦ measurable_iff.mp (hv n))
    unfold Measure.real
    rw [he, ENNReal.tsum_toReal_eq (fun i ↦ measure_ne_top μ (V i))]
    exact ENNReal.hasSum_toReal (by rw [← he]; exact measure_ne_top _ _)
  obtain ⟨C, D, hc, hd, hs, ht, hz⟩ := ha μ.real
    (fun _ _ ↦ ⟨measureReal_nonneg, measureReal_le_one⟩) (by simp) probReal_univ hadd
  refine ⟨C, D \ C, measurable_iff.mp hc,
    (measurable_iff.mp hd).diff (measurable_iff.mp hc), hs, ?_, ?_⟩
  · exact fun x hx ↦ (em (x ∈ C)).elim Or.inl fun h ↦ Or.inr ⟨ht hx,h⟩
  exact (measureReal_eq_zero_iff (measure_ne_top _ _)).mp hz

open scoped Classical in
private noncomputable def binary (c : Z) (y : ℕ → Bool) (n : ℕ) :=
  decide (n ∈ value c y)

private theorem binary_measurable (c : Z) : Measurable (binary c) := by
  refine measurable_pi_iff.mpr fun n ↦ measurable_to_bool (IsOpen.measurableSet ?_)
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  have h : n ∈ value c x := by simpa [binary] using hx
  obtain ⟨l,hl⟩ := h
  refine ⟨{y : ℕ → Bool | ∀ i ∈ Iio l, y i = x i},?_,?_,fun _ _ ↦ rfl⟩
  · intro y hy
    have : n ∈ value c y := ⟨l,by rw [word_eq_iff.mpr hy]; exact hl⟩
    simpa [binary] using this
  rw [show {y : ℕ → Bool | ∀ i ∈ Iio l, y i = x i} =
      ⋂ i ∈ Iio l, (fun y : ℕ → Bool ↦ y i) ⁻¹' {x i} by ext; simp]
  exact (finite_Iio l).isOpen_biInter fun i _ ↦
    (isOpen_discrete _).preimage (continuous_apply i)

private theorem real_decoder :
    ∃ f : (ℕ → Bool) → ℝ, Measurable f ∧ Function.Surjective f := by
  classical
  obtain ⟨q,hq⟩ := exists_surjective_nat ℚ
  let g (x : ℝ) (i : ℕ) := decide ((q i : ℝ) < x)
  have hg : Measurable g := by
    refine measurable_pi_iff.mpr fun i ↦ measurable_to_bool ?_
    rw [show (fun x ↦ g x i) ⁻¹' {true} = Ioi (q i : ℝ) by ext; simp [g]]
    exact measurableSet_Ioi
  have hgi : Function.Injective g := by
    have aux (a b : ℝ) (h : g a = g b) : b ≤ a := by
      by_contra! hn
      obtain ⟨r,hr,hr'⟩ := exists_rat_btwn hn
      obtain ⟨i,rfl⟩ := hq r
      have := congrFun h i
      simp [g,hr',hr.not_gt] at this
    exact fun a b h ↦ le_antisymm (aux b a h.symm) (aux a b h)
  have he := hg.measurableEmbedding hgi
  exact ⟨he.invFun,he.measurable_invFun,he.leftInverse_invFun.surjective⟩

private abbrev U : Set Z := univ

private theorem ordEq : aleph2In U = ordTwo.toZFSet := by
  rw [aleph2In_univ,ordTwo,succ_aleph,ord_aleph]
  norm_num

private noncomputable abbrev ordCode : UniverseCode OmegaTwo (aleph2In U) :=
  UniverseCode.ord ordEq

private theorem mem_ord_iff {a b : OmegaTwo} :
    ordCode.enc a ∈ ordCode.enc b ↔ a < b :=
  UniverseCode.ord_mem_ord

private theorem enum_small {D : Z} (h : HasInjectionIn U D (aleph1In U)) :
    ∃ f : OmegaOne → Z, ∀ d ∈ D, ∃ i, f i = d := by
  classical
  obtain ⟨T,⟨c⟩⟩ := UniverseCode.exists_type D
  rw [hasInjectionIn_univ_iff,card_aleph1In_univ,c.card_eq,← OrdinalCardinalities.omegaOne] at h
  obtain ⟨j⟩ := (Cardinal.le_def _ _).mp h
  refine ⟨Function.extend j c.enc (fun _ ↦ ∅),fun d hd ↦ ?_⟩
  obtain ⟨t,rfl⟩ := (c.mem_iff _).mp hd
  exact ⟨j t,j.injective.extend_apply _ _ _⟩

open scoped Classical in
private noncomputable def bits (X e : Z) (n : ℕ) : Bool :=
  decide (ZFSet.pair (apply e (zfNat n)) (zfNat 1) ∈ X)

private theorem bits_true {X e : Z} {n : ℕ} :
    bits X e n = true ↔ ZFSet.pair (apply e (zfNat n)) (zfNat 1) ∈ X := by
  simp [bits]

private theorem read_bits {X e c : Z} (n : ℕ) :
    n ∈ value c (bits X e) ↔
      ∃ t ∈ B, ZFSet.pair (zfNat n) t ∈ c ∧
        ∀ i ∈ O, ∀ b ∈ zfNat 2, ZFSet.pair i b ∈ t →
          (b = zfNat 1 ↔ ZFSet.pair (apply e i) (zfNat 1) ∈ X) := by
  have hb (v : Bool) : (bit.{0} v = zfNat 1 ↔ v = true) := by
    change (bit.{0} v = bit true ↔ v = true)
    exact bit_injective.eq_iff
  constructor
  · rintro ⟨l,hl⟩
    refine ⟨_,word_mem _ _,hl,fun i _ b _ h ↦ ?_⟩
    obtain ⟨k,-,rfl,rfl⟩ := pair_mem_word.mp h
    exact (hb _).trans bits_true
  rintro ⟨t,ht,hc,hh⟩
  obtain ⟨y,l,rfl⟩ := exists_word ht
  have hw : word y l = word (bits X e) l := by
    refine word_eq_iff.mpr fun i hi ↦ Bool.eq_iff_iff.mpr ?_
    have h := hh _ (zfNat_mem_omega i) _ (bit_mem (y i))
      (pair_mem_word.mpr ⟨i,hi,rfl,rfl⟩)
    exact ((hb _).symm.trans h).trans bits_true.symm
  exact ⟨l,hw ▸ hc⟩

/-- The coordinate map restricted below δ already stabilises at some earlier stage. -/
private theorem stabilizes (e : Z) {δ : OmegaTwo} (hδ : δ.IsOmegaOneLimit) :
    ∃ a < δ, ∀ n : ℕ, apply e (zfNat n) ∈ ordCode.enc δ →
      apply e (zfNat n) ∈ ordCode.enc a := by
  classical
  obtain ⟨b,hb⟩ := hδ.1
  have hs (n : ℕ) : ∃ i < δ, apply e (zfNat n) ∈ ordCode.enc δ →
      ordCode.enc i = apply e (zfNat n) := by
    by_cases h : apply e (zfNat n) ∈ ordCode.enc δ
    · obtain ⟨i,hi,h'⟩ := UniverseCode.mem_ord.mp h
      exact ⟨i,hi,fun _ ↦ h'⟩
    exact ⟨b,hb,fun h' ↦ (h h').elim⟩
  choose i hi he using hs
  obtain ⟨a,ha,ha'⟩ := hδ.2.2 i hi
  exact ⟨a,ha,fun n hn ↦ (he n hn) ▸ mem_ord_iff.mpr (ha' n)⟩

open scoped Classical in
private noncomputable def freeze (X d : Z) (a : OmegaTwo) (y : ℕ → Bool) (n : ℕ) :=
  if apply d (zfNat n) = ordCode.enc a then y n else bits X d n

private theorem freeze_measurable (X d : Z) (a : OmegaTwo) : Measurable (freeze X d a) := by
  classical
  refine measurable_pi_iff.mpr fun n ↦ ?_
  by_cases h : apply d (zfNat n) = ordCode.enc a
  · simpa [freeze,h] using (measurable_pi_apply n :
      Measurable (fun y : ℕ → Bool ↦ y n))
  simp only [freeze,h,ite_false]
  exact measurable_const

private theorem freeze_bits {X e d : Z} {a b δ : OmegaTwo} (hb : b < δ)
    (ha : ∀ n : ℕ, apply e (zfNat n) ∈ ordCode.enc δ → apply e (zfNat n) ∈ ordCode.enc a)
    (hd : ∀ n ∈ O, (apply d n = ordCode.enc a ∧ apply e n ∉ ordCode.enc a) ∨
      (apply d n = apply e n ∧ apply e n ∈ ordCode.enc a))
    {y : ℕ → Bool} (hy : ∀ i : ℕ, apply e (zfNat i) ∉ ordCode.enc b →
      y i = bits X e i) :
    freeze X d a y = bits X e := by
  funext i
  unfold freeze
  rcases hd _ (zfNat_mem_omega i) with ⟨hd,he⟩|⟨hd,he⟩
  · rw [ite_eq_left hd]
    exact hy i fun h ↦ he (ha i
      ((isOrdinal_aleph2In.mem (ordCode.mem δ)).mem_trans h (mem_ord_iff.mpr hb)))
  · have h : apply d (zfNat i) ≠ ordCode.enc a := by
      rw [hd]
      exact fun h ↦ ZFSet.mem_irrefl _ (h ▸ he)
    rw [ite_eq_right h]
    exact Bool.eq_iff_iff.mpr (by rw [bits_true,bits_true,hd])

private abbrev MSet := {s : Set ℝ // MeasurableSet s}

/-- An inner approximation for a fixed Borel reading. Outside a single sparse
test, every input giving a point of the set gives a point of the approximation. -/
private theorem approx {A : Set ℝ} (ha : IsUniversallyMeasurableReal A)
    (f : (ℕ → Bool) → ℝ) (hf : Measurable f) :
    ∃ D : MSet, D.val ⊆ A ∧ ∃ F : Z, IsSparseFamilyIn U F ∧
      ∀ y : ℕ → Bool, ¬ IsHitBy F (UniverseCode.nat.subsetCode (NullCodes.supp y)) →
        f y ∈ A → f y ∈ D.val := by
  have : IsProbabilityMeasure (DyadicSteps.coins.map f) :=
    Measure.isProbabilityMeasure_map_iff hf.aemeasurable |>.mpr inferInstance
  obtain ⟨D,N,hd,hn,hs,ht,hz⟩ := bracket ha (DyadicSteps.coins.map f)
  rw [Measure.map_apply hf hn] at hz
  obtain ⟨F,hF,hFx⟩ := NullCodes.exists_sparse hz
  refine ⟨⟨D,hd⟩,hs,_,isSparseFamilyIn_iff.mpr hF,fun y hy h ↦ ?_⟩
  exact (ht h).resolve_right fun hN ↦ hy (isHitBy_iff.mpr (hFx y hN))

private theorem double_closure (b : OmegaTwo → OmegaOne → OmegaOne → OmegaTwo) :
    ∃ δ : OmegaTwo, δ.IsOmegaOneLimit ∧ ∀ a < δ, ∀ i j, b a i j < δ := by
  choose g hg using fun a i ↦ OmegaTwo.exists_gt_of_omegaOne (b a i)
  choose f hf using fun a ↦ OmegaTwo.exists_gt_of_omegaOne (g a)
  obtain ⟨δ,hδ,h⟩ := closure_point f
  exact ⟨δ,hδ,fun a ha i j ↦ (hg a i j).trans ((hf a i).trans (h a ha))⟩

open scoped Classical in
private theorem supp_decide (S : Set ℕ) :
    NullCodes.supp (fun n ↦ decide (n ∈ S)) = S := by
  ext i
  simp [NullCodes.supp]

/-- The inner Borel approximations at the stages below one closure point
already cover every point of the universally measurable set. -/
public theorem small_union (h : Readings (univ : Set ZFSet.{0})) {A : Set ℝ}
    (ha : IsUniversallyMeasurableReal A) :
    ∃ g : OmegaOne → OmegaOne → OmegaOne → {S : Set ℝ // MeasurableSet S},
      A = ⋃ i, ⋃ j, ⋃ k, (g i j k).val := by
  classical
  obtain ⟨X,-,E,-,C,-,hc,hD,hr,ht⟩ := h
  obtain ⟨c,hc'⟩ := enum_small hc
  choose D _ hsm hd using fun a ↦ hD _ (ordCode.mem a)
  choose d hd' using fun a ↦ enum_small (hsm a)
  obtain ⟨r,hm,hs⟩ := real_decoder
  let f (a : OmegaTwo) (i j : OmegaOne) := r ∘ binary (c i) ∘ freeze X (d a j) a
  have hf (a i j) : Measurable (f a i j) :=
    hm.comp ((binary_measurable _).comp (freeze_measurable _ _ _))
  choose W hw F hF hW using fun a i j ↦ approx ha (f a i j) (hf a i j)
  choose b hb using fun a i j ↦ ordCode.ex_iff.mp (ht _ (mem_univ _) (hF a i j))
  obtain ⟨δ,hδ,hb'⟩ := double_closure b
  obtain ⟨a₀,ha₀⟩ := hδ.1
  have : Nonempty ↥(Iio δ) := ⟨⟨a₀,ha₀⟩⟩
  obtain ⟨l⟩ := small δ
  let g (u : OmegaOne) := W (Function.invFun l u).val
  refine ⟨g, Subset.antisymm ?_ (iUnion_subset fun u ↦ iUnion_subset fun i ↦
    iUnion_subset fun j ↦ hw _ i j)⟩
  intro x hx
  obtain ⟨z,rfl⟩ := hs x
  obtain ⟨c₀,hc₀,e,he,he'⟩ := hr _ (MillerBridge.R.mem (NullCodes.supp z))
  obtain ⟨i,rfl⟩ := hc' _ hc₀
  obtain ⟨a,ha,hs'⟩ := stabilizes e hδ
  obtain ⟨d₀,hd₀,hed⟩ := hd a e he
  obtain ⟨j,rfl⟩ := hd' a _ hd₀
  obtain ⟨S,hy,hS⟩ := MillerBridge.R.ex_iff.mp (hb a i j e he)
  let y (n : ℕ) := decide (n ∈ S)
  have hy' : freeze X (d a j) a y = bits X e := by
    refine freeze_bits (hb' a ha i j) hs' hed fun n hn ↦ Bool.eq_iff_iff.mpr ?_
    have hn' := hS _ (zfNat_mem_omega n) hn
    rw [bits_true,← hn']
    exact (decide_eq_true_iff).trans UniverseCode.nat.enc_mem.symm
  have hz : binary (c i) (bits X e) = z := by
    funext n
    refine Bool.eq_iff_iff.mpr ?_
    have hn := he' _ (zfNat_mem_omega n)
    exact decide_eq_true_iff.trans (((read_bits n).trans hn.symm).trans
      UniverseCode.nat.enc_mem)
  have heq : f a i j y = r z := by simp [f,hy',hz]
  have hy'' : ¬ IsHitBy (F a i j) (UniverseCode.nat.subsetCode (NullCodes.supp y)) := by
    rw [show NullCodes.supp y = S from supp_decide S]
    exact hy
  refine mem_iUnion.mpr ⟨l ⟨a,ha⟩,mem_iUnion.mpr ⟨i,mem_iUnion.mpr ⟨j,?_⟩⟩⟩
  unfold g
  rw [Function.leftInverse_invFun l.injective _,← heq]
  exact hW a i j y hy'' (heq.symm ▸ hx)

/-- Under the certified random-model hypothesis there are at most continuum
many universally measurable subsets of the real line. -/
public theorem disproved (h : Hypothesis) :
    ¬ MauldinMoreThanContinuumUniversallyMeasurable := by
  classical
  have hB : #MSet ≤ 𝔠 := by
    obtain ⟨b,hb,he⟩ := MeasurableSpace.CountablyGenerated.isCountablyGenerated (α := ℝ)
    unfold MSet
    rw [he]
    exact MeasurableSpace.cardinal_measurableSet_le_continuum
      (hb.le_aleph0.trans aleph0_le_continuum)
  have hfun {T : Type} (ht : #T ≤ 𝔠) : #(OmegaOne → T) ≤ 𝔠 := by
    rw [mk_arrow,lift_id,lift_id,OrdinalCardinalities.omegaOne]
    refine (power_le_power_right ht).trans_eq ?_
    rw [← two_power_aleph0,← power_mul,aleph0_mul_aleph,h.2,two_power_aleph0]
  choose g hg using fun A : {A : Set ℝ | IsUniversallyMeasurableReal A} ↦
    small_union h.1 A.property
  have hi : Function.Injective g := fun A D he ↦
    Subtype.ext ((hg A).trans (he ▸ (hg D).symm))
  exact not_lt.mpr ((mk_le_of_injective hi).trans (hfun (hfun (hfun hB))))

end TopologyByExample.OpenProblems.Resolved.TbeOp1313
