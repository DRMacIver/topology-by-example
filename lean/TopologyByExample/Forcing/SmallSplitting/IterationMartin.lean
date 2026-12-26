/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.SmallSplitting.IterationProduct
import all TopologyByExample.Forcing.CoherentTree.Martin
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Martin's axiom for the posets whose product with a fixed poset is ccc

Let `T` be a ccc poset of size at most `ℵ₁`. We consider a finite support iteration of an arbitrary
length whose products with `T` are ccc, such that every name which is forced to be a poset on `ω₁`
with a ccc product with `T` is used at some late stage. In the extension by the iteration, Martin's
axiom at `ℵ₁` holds for the posets whose product with `T` is ccc. The proof is that of
`TopologyByExample.Forcing.CoherentTree.Martin` for the length `ω₂`.

* `IterationData.martinAxiomFor_extension`: Martin's axiom in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree.IterationData

open TransitiveModel

variable {M : CTM.{u}} {I : IterationData M}

/-- Every relation on `ω₁` in the extension by the iteration has a nice name. -/
theorem exists_nice_name (I : IterationData M) (hI : I.Lawful) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.stage I.isStage_len) G) {X : ZFSet.{u}} (hX : X ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ F ∈ iterNames M.carrier I.len, I.eval I.isStage_len F G = X := by
  let P := I.stage I.isStage_len
  have h1 := aleph1In_mem (M := M.carrier)
  have hc : HasCCC M.carrier P := hI.hasCCC _ _
  obtain ⟨τ, hτ, hτn, rfl⟩ := hX
  obtain ⟨F, hF, -, hFi⟩ := ccc_nice_antichain_map M P (prod_mem h1 h1) hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn (prod_mem h1 h1)
    (antichainsIn_mem (M := M.carrier) (poset := P))).mp hF
  refine ⟨F, (mem_funsIn (prod_mem h1 h1) (cntSubsetsIn_mem P.P_mem)).mpr
    ⟨hFM, fun x hx ↦ ?_, hFf.2⟩, ZFSet.ext fun z ↦ ?_⟩
  · obtain ⟨z, hz, S, hS, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hx)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P)).mp hS
    exact ZFSet.pair_mem_prod.mpr
      ⟨hz, (mem_cntSubsetsIn P.P_mem).mpr ⟨hSM, hSA.1, hc S hSM hSA⟩⟩
  · simp only [fsEvalRel, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, t, ht, htG⟩
      exact (hFi z hz G hG).mpr ⟨t, ht, (mem_genericSet hG.subset).mp htG⟩
    · intro hz
      obtain ⟨t, ht, htG⟩ := (hFi z (hXs hz) G hG).mp hz
      exact ⟨hXs hz, t, ht, (mem_genericSet hG.subset).mpr htG⟩

/-- A relation without uncountable antichains in the extension by the whole iteration has none in
the extension by an initial stage. -/
private theorem relThin_descend (hI : I.Lawful) {α R : ZFSet.{u}} (hα : α ∈ I.len)
    {K K' : Set ZFSet.{u}} (hK : IsGeneric (I.stage (isStage_of_mem hα)) K)
    (hK' : IsGeneric (I.stage I.isStage_len) K') (hi : {p | p ∈ K' ∧ p ∈ fsDomain M.carrier α} = K)
    (h : RelThin (M.extend _ hK').carrier (aleph1In M.carrier) R) :
    RelThin (M.extend _ hK).carrier (aleph1In M.carrier) R := by
  intro A hA hAs ha
  have hA' := hI.extension_subset _ _ _ _ hK hK' hi hA
  by_contra hu
  have hb := (unbounded_aleph1_iff_not_isCountableIn_ext M _ (hI.hasCCC _ _) hK hA hAs).mpr hu
  exact (unbounded_aleph1_iff_not_isCountableIn_ext M _ (hI.hasCCC _ _) hK' hA'
    hAs).mp hb (h A hA' hAs ha)

/-- The evaluation of a name supported by a stage only depends on the restriction of the filter. -/
private theorem fsEvalRel_restrict {α F : ZFSet.{u}} (hα : α ∈ I.len)
    {K K' : Set ZFSet.{u}} (hK : IsGeneric (I.stage (isStage_of_mem hα)) K)
    (hK' : IsGeneric (I.stage I.isStage_len) K') (hi : {p | p ∈ K' ∧ p ∈ fsDomain M.carrier α} = K)
    (hs : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), ∀ t ∈ apply F z,
      t ∈ fsDomain M.carrier α) :
    I.eval (isStage_of_mem hα) F K = I.eval I.isStage_len F K' := by
  ext z
  simp only [fsEvalRel, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
  rw [mem_genericSet hK.subset, mem_genericSet hK'.subset, ← hi]
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hs z hz t ht⟩⟩

variable {T : ForcingPoset M.carrier} {θ Λ : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}}

/-- The full relation is a preorder without uncountable antichains. -/
private theorem isCccPreorder_prod {N : Set ZFSet.{u}} [TransitiveModel N] {W : ZFSet.{u}}
    (h0 : ∅ ∈ W) : IsCccPreorder N W (ZFSet.prod W W) := goodRel_prod h0

/-- A condition forcing that `F` and its twist are preorders without uncountable antichains gives
a name which is good together with its twist at all late stages, and is evaluated as `F` by the
filters containing the condition. -/
private theorem exists_conditioned (hI : I.Lawful) (hC : IsCode T θ Λ f g) (hT : HasCCC M.carrier T)
    (hst : I.StagesProdCCC T) {F p α₃ : ZFSet.{u}} (hF : F ∈ iterNames M.carrier I.len)
    (hα₃ : α₃ ∈ I.len) (hp : p ∈ fsDomain M.carrier α₃)
    (hs : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), ∀ t ∈ apply F z,
      t ∈ fsDomain M.carrier α₃)
    (h : ∀ H (hH : IsGeneric (I.stage I.isStage_len) H), p ∈ H →
      ∀ R, R = I.eval I.isStage_len F H →
          IsCccPreorder (M.extend _ hH).carrier (aleph1In M.carrier) R ∧
          IsCccPreorder (M.extend _ hH).carrier (aleph1In M.carrier)
            (twistRel (aleph1In M.carrier) Λ R)) :
    ∃ F' ∈ iterNames M.carrier I.len, ∀ α (hα : α ∈ I.len), α₃ ⊆ α → I.TwistGood Λ α F' ∧
      ∀ K, IsGeneric (I.stage (isStage_of_mem hα)) K → p ∈ K →
        I.eval (isStage_of_mem hα) F' K = I.eval (isStage_of_mem hα) F K := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := I.len_mem
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨F', hF', hd⟩ := hI.conditioned F hF _ hα₃ p hp
  refine ⟨F', hF', fun α hα hs₃ ↦ ⟨?_, fun K hK hpK ↦ (hd α hα hs₃ K hK).1 hpK⟩⟩
  have hαi := I.isStage_of_mem hα
  have hα₃M := M.model.trans h2 hα₃
  have hαM := hαi.mem
  have hmono := fsDomain_mono hα₃M hαM hs₃
  let P := I.stage hαi
  have hmain (K) (hK : IsGeneric P K) :
      IsCccPreorder (M.extend P hK).carrier (aleph1In M.carrier) (I.eval hαi F' K) ∧
      IsCccPreorder (M.extend P hK).carrier (aleph1In M.carrier)
        (twistRel (aleph1In M.carrier) Λ (I.eval hαi F' K)) := by
    by_cases hpK : p ∈ K
    · obtain ⟨K', hK', hpK', hi⟩ := hI.extend _ hαi K hK p hpK
      rw [(hd α hα hs₃ K hK).1 hpK]
      obtain ⟨⟨h1, h2, h3, h4⟩, h5, h6, h7, h8⟩ := h K' hK' hpK' _
        (fsEvalRel_restrict hα hK hK' hi fun z hz t ht ↦ hmono (hs z hz t ht))
      exact ⟨⟨h1, h2, h3, relThin_descend hI hα hK hK' hi h4⟩, h5, h6, h7,
        relThin_descend hI hα hK hK' hi h8⟩
    · rw [(hd α hα hs₃ K hK).2 hpK]
      have hMK : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
      have hg := isCccPreorder_prod (N := (M.extend P hK).carrier) h0
      obtain ⟨h3, h4, h5⟩ := hC.twistRel_preorder hg.1 hg.2.1 hg.2.2.1
      exact ⟨hg, h3, h4, h5, hC.relThin_twistRel_prod hMK (thinIn_of_prod_hasCCC
        (hI.hasCCC α hαi) (prod_hasCCC_comm (I.prod_hasCCC hI hT hst α hαi)) hK)⟩
  obtain ⟨F₂, hF₂, ht⟩ := exists_isTwistName_of_length h2 hC hF'
  refine ⟨(hI.good_iff α hα F' hF').mpr fun K hK ↦ (hmain K hK).1, F₂, hF₂, ht,
    (hI.good_iff α hα F₂ hF₂).mpr fun K hK ↦ ?_⟩
  rw [eval, fsEvalRel_isTwistName ht]
  exact (hmain K hK).2

/-- **Martin's axiom in the extension.** Let `T` be a ccc poset with a code. Suppose that the
products with `T` of the nontrivial iterands are ccc, and that every name which is valid together
with its twist at all late stages is used at some late stage. Then Martin's axiom at ℵ₁ holds in
the extension for the posets whose product with `T` is ccc. -/
theorem martinAxiomFor_extension (hI : I.Lawful) (hC : IsCode T θ Λ f g) (hT : HasCCC M.carrier T)
    (hst : I.StagesProdCCC T)
    (hhit : ∀ F ∈ iterNames M.carrier I.len, ∀ α₀ ∈ I.len,
      (∀ α ∈ I.len, α₀ ∈ α → I.TwistGood Λ α F) → ∃ α ∈ I.len, α₀ ∈ α ∧ apply I.book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.stage I.isStage_len) G) :
    MartinAxiomFor (M.extend _ hG).carrier
      (T.lift (subset_genericExtension _ hG.one_mem)) := by
  let P := I.stage I.isStage_len
  let N := (M.extend P hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hc : HasCCC M.carrier P := hI.hasCCC _ _
  have hω : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hc hG
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := I.len_mem
  intro Q hQ hQi 𝒟 h𝒟 h𝒟i h𝒟d
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := b3_transfer_sc_surj Q hQi
  obtain ⟨le, hle, hles, hlei⟩ := b3_transfer_sc_pullback_le Q hπ hπf
  obtain ⟨E, hE, hEs, hEd, hEc⟩ := exists_dense_code Q hπ hπf hπs h𝒟 h𝒟i h𝒟d
  rw [hω] at hπf hπs hles hlei hEs hEd hEc
  have hv {ξ} (hξ : ξ ∈ aleph1In M.carrier) := apply_mem_codomain hπf hξ
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hprod {ξ η} (h : ZFSet.pair ξ η ∈ le) := ZFSet.pair_mem_prod.mp (hles h)
  have hpre₁ : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ le :=
    fun ξ hξ ↦ (hlei ξ hξ ξ hξ).mpr (Q.le_refl _ (hv hξ))
  have hpre₂ : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ le :=
    fun ξ hξ ↦ (hlei ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (hv hξ))
  have hpre₃ : ∀ ξ η ζ, ZFSet.pair ξ η ∈ le → ZFSet.pair η ζ ∈ le → ZFSet.pair ξ ζ ∈ le :=
    fun ξ η ζ h h' ↦ (hlei ξ (hprod h).1 ζ (hprod h').2).mpr
      (Q.le_trans ((hlei ξ (hprod h).1 η (hprod h).2).mp h)
        ((hlei η (hprod h').1 ζ (hprod h').2).mp h'))
  have htw : RelThin N (aleph1In M.carrier) (twistRel (aleph1In M.carrier) Λ le) :=
    hC.relThin_twistRel hMN hπ hπf hπs hlei hQ
  have hth : RelThin N (aleph1In M.carrier) le := by
    refine relThin_of_thinIn (Q := Q) (fun A hA hAQ ha ↦ ?_) Q.P_mem hπ hπf
      fun ξ hξ η hη p q hp hq ⟨r, hr, hrp, hrq⟩ ↦ ?_
    · exact thinIn_fst_of_prod hQ A hA hAQ ha
    · have hn := isFunction_of_isFunc hπf
      obtain ⟨ζ, hζ, rfl⟩ := hπs r hr
      rw [← apply_eq_of_mem hn hp] at hrp
      rw [← apply_eq_of_mem hn hq] at hrq
      exact ⟨ζ, hζ, (hlei ζ hζ ξ hξ).mpr hrp, (hlei ζ hζ η hη).mpr hrq⟩
  obtain ⟨F, hF, hFe⟩ := I.exists_nice_name hI hG hle hles
  obtain ⟨F₂, hF₂, ht⟩ := exists_isTwistName_of_length I.len_mem hC hF
  obtain ⟨FE, hFE, hFEe⟩ := I.exists_nice_name hI hG hE hEs
  obtain ⟨p₁, hp₁, hf₁⟩ := hI.forced F hF G hG
    (hFe.symm ▸ ⟨hpre₁, hpre₂, hpre₃, hth⟩)
  obtain ⟨p₂, hp₂, hf₂⟩ := hI.forced F₂ hF₂ G hG (by
    rw [eval, fsEvalRel_isTwistName ht]
    change IsCccPreorder _ _ (twistRel _ _ (I.eval I.isStage_len F G))
    rw [hFe]
    obtain ⟨h3, h4, h5⟩ := hC.twistRel_preorder hpre₁ hpre₂ hpre₃
    exact ⟨h3, h4, h5, htw⟩)
  obtain ⟨p, hp, hpp₁, hpp₂⟩ := hG.directed hp₁ hp₂
  have hpP := hG.subset hp
  -- a stage which contains the supports of all names, and the condition
  obtain ⟨a, ha, hsa⟩ := hI.support F hF
  obtain ⟨b, hb, hsb⟩ := hI.support FE hFE
  have hpM := M.model.trans P.P_mem hpP
  obtain ⟨c, hcc, hsc⟩ := I.exists_bound _ (dom_mem hpM)
    ((mem_fsDomain_iff_dom_subset h2 h2 fun _ h ↦ h).mp hpP).2
    (hasInjectionIn_trans (dom_mem hpM) omega_mem h1
      (isCountableIn_of_isFiniteIn (dom_mem hpM) ((mem_fsDomain h2).mp hpP).2.2.2)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  have hmax {a b} (ha : a ∈ I.len) (hb : b ∈ I.len) :
      ∃ c ∈ I.len, a ⊆ c ∧ b ⊆ c := by
    rcases (I.isOrdinal_len.mem ha).mem_trichotomous (I.isOrdinal_len.mem hb) with h | h | h
    · exact ⟨b, hb, (I.isOrdinal_len.mem hb).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨b, hb, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨a, ha, fun _ h ↦ h, (I.isOrdinal_len.mem ha).isTransitive _ h⟩
  obtain ⟨d, hd, had, hbd⟩ := hmax ha hb
  obtain ⟨α₃, hα₃, hdα, hcα⟩ := hmax hd hcc
  have hin {a} (ha : a ∈ I.len) := M.model.trans h2 ha
  have hsub {a} (ha : a ∈ I.len) : a ⊆ I.len :=
    I.isOrdinal_len.isTransitive _ ha
  obtain ⟨F', hF', hall⟩ := exists_conditioned hI hC hT hst hF hα₃
    ((mem_fsDomain_iff_dom_subset (hin hα₃) h2 (hsub hα₃)).mpr ⟨hpP, fun _ h ↦ hcα (hsc h)⟩)
    (fun z hz t ht ↦ fsDomain_mono (hin ha) (hin hα₃) (fun _ h ↦ hdα (had h)) (hsa z hz t ht))
    (fun H hH hpH R hR ↦ by
      subst hR
      refine ⟨hf₁ H hH (hH.upward hpH (hG.subset hp₁) hpp₁), ?_⟩
      rw [eval, ← fsEvalRel_isTwistName ht]
      exact hf₂ H hH (hH.upward hpH (hG.subset hp₂) hpp₂))
  obtain ⟨α, hα, hlt, hbα⟩ := hhit F' hF' α₃ hα₃ fun α hα h ↦
    (hall α hα ((I.isOrdinal_len.mem hα).isTransitive _ h)).1
  have h3α : α₃ ⊆ α := (I.isOrdinal_len.mem hα).isTransitive _ hlt
  obtain ⟨⟨hgood, -⟩, heq⟩ := hall α hα h3α
  have hαi := I.isStage_of_mem hα
  let Gα : Set ZFSet.{u} := {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}
  have hGα : IsGeneric (I.stage hαi) Gα :=
    hI.restrict _ I.isStage_len _ hαi (hsub hα) G hG
  have hpα : p ∈ Gα := ⟨hp, (mem_fsDomain_iff_dom_subset (hin hα) h2 (hsub hα)).mpr
    ⟨hpP, fun _ h ↦ h3α (hcα (hsc h))⟩⟩
  have hR : I.eval hαi (apply I.book α) Gα = le := by
    rw [hbα, heq Gα hGα hpα, fsEvalRel_restrict hα hGα hG rfl fun z hz t ht ↦
      fsDomain_mono (hin ha) (hin hα) (fun _ h ↦ h3α (hdα (had h))) (hsa z hz t ht), hFe]
  let Nα := (M.extend _ hGα).carrier
  have hMα : M.carrier ⊆ Nα := subset_genericExtension _ hGα.one_mem
  have hEα : E ∈ Nα := by
    rw [← hFEe, ← fsEvalRel_restrict hα hGα hG rfl fun z hz t ht ↦
      fsDomain_mono (hin hb) (hin hα) (fun _ h ↦ h3α (hdα (hbd h))) (hsb z hz t ht)]
    exact fsEvalRel_mem_of_iterNames I.len_mem hMα hFE
      (genericSet_mem_genericExtension _ hGα.toIsFilter)
  obtain ⟨H', hH', hHs, hH0, hHd, hHD⟩ := hI.filter α hα (hbα.symm ▸ hgood) G hG Gα hGα rfl
  rw [hR] at hHd hHD
  refine b3_fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlei hEc hH' hHs hH0 hHd fun γ hγ ↦ ?_
  have hEγ : ZFSet.sep (fun ξ ↦ ∃ s ∈ ({γ} : ZFSet.{u}), ZFSet.pair s ξ ∈ E) (aleph1In M.carrier) ∈
      Nα := sep_mem_of_definable ((Delta0Pred.bex_const trans
    (singleton_mem (hMα (M.model.trans h1 hγ))) (Delta0Pred.pair_mem_const trans nonempty hEα
      0 1)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) (hMα h1)
  obtain ⟨η, hη, hηE⟩ := hHD _ hEγ fun ξ hξ ↦ by
    obtain ⟨η, hη, hγη, hηξ⟩ := hEd γ hγ ξ hξ
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, γ, ZFSet.mem_singleton.mpr rfl, hγη⟩, hη,
      (hlei η hη ξ hξ).mpr hηξ⟩
  obtain ⟨-, s, hs, h⟩ := ZFSet.mem_sep.mp hηE
  exact ⟨η, hη, ZFSet.mem_singleton.mp hs ▸ h⟩

end TopologyByExample.Forcing.CoherentTree.IterationData
