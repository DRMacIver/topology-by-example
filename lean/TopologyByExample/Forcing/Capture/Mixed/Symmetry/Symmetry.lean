/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Invariance
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Source
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Bounding

/-!
# The symmetry of the preparation

Let `a < ω₂` be a limit ordinal of uncountable cofinality which is closed under the function of
`SourceData.exists_bound`, and let `C ⊆ ω₂ \ a` have size at most `ℵ₁`. There is a permutation `π`
of `ω₂` in the ground model which fixes every ordinal below `a` and moves `C` into the odd indices
above `a`. It acts on the preparation. The image of a generic filter `G` under `π` is a generic
filter `G'` with `M[G'] = M[G]`, and it contains the same conditions with support in `a`.

* The horizontal orders below `a` are the same for `G` and `G'`, since their conditions are decided
  by supports in `a`. The order at `a` is the union of the earlier ones.
* The pattern orders at `i ≤ a` are the same, since the tokens above `i` are only permuted.
* For `G'` the patterns with support in `C` belong to the horizontal order above `a`.

This is the statement `SourceData.symmetry`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureMixed

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {a : ZFSet.{u}}

/-- A limit in the sense of the stage rules is a limit ordinal. -/
private theorem limit_ordinal (ha : a ∈ aleph2In M.carrier) (h : Limit a) : IsLimitOrdinal a :=
  have ho := isOrdinal_aleph2In.mem ha
  ⟨ho, fun he ↦ ZFSet.notMem_empty _ (he ▸ h.1), fun _ ↦ h.succ ho⟩

/-- In the extension by the preparation, one function gives the support of every pattern above `a`
in terms of the original indices. -/
private theorem exists_tok_support_fn {hP : PowerBase M} (sd : SourceData hP)
    (hg : IsGeneric (fullPrep M) G) (ha : a ∈ aleph2In M.carrier) (hlim : Limit a) :
    let d := sd.chainAt hg
    let T := d.patPoset (sd.toSource.index hg ha)
    ∃ F ∈ (M.extend _ hg).carrier, ∀ t ∈ T.P, apply F t = Bij.img (Bij.inv d.tok) (dom t) ∧
      apply F t ⊆ aleph2In M.carrier \ a ∧ IsCountableIn (M.extend _ hg).carrier (apply F t) := by
  let N := M.extend _ hg
  let d := sd.chainAt hg
  let T := d.patPoset (sd.toSource.index hg ha)
  have hb := d.tok_bij.symm
  have hf := hb.mem
  have hdom {t : ZFSet.{u}} (ht : t ∈ T.P) : dom t ∈ N.carrier :=
    dom_mem (TransitiveModel.trans T.P_mem ht)
  have hs {t : ZFSet.{u}} (ht : t ∈ T.P) :
      Bij.img (Bij.inv d.tok) (dom t) ⊆ tailSet d.κ a := by
    rw [← d.tok_bij.img_inv_img (A := tailSet d.κ a) fun _ h ↦ (ZFSet.mem_sdiff.mp h).1]
    exact fun x hx ↦ let ⟨y, hy, h⟩ := hb.mem_img.mp hx
      hb.mem_img.mpr ⟨y, (System.mem_poset.mp ht).2 hy, h⟩
  have hdef : Definable2 N.carrier fun t s ↦ s = Bij.img (Bij.inv d.tok) (dom t) := by
    have h : Definable2 N.carrier fun t s ↦ ∀ α ∈ N.carrier, α ∈ s ↔
        ∃ y ∈ dom t, ZFSet.pair y α ∈ Bij.inv d.tok := by zfdef
    exact h.of_iff fun ρ hρ ↦ ((eq_iff_forall_mem (hρ 1) (Bij.img_mem hf (dom_mem (hρ 0)))).trans
      (forall₂_congr fun α _ ↦ by rw [hb.mem_img])).symm
  obtain ⟨F, hF, -, h⟩ := exists_selector_of_definable T.P_mem (powersetIn_mem d.κ_mem) hdef
    fun t ht ↦ ⟨_, (mem_powersetIn d.κ_mem).mpr ⟨Bij.img_mem hf (hdom ht),
      fun _ hx ↦ (ZFSet.mem_sdiff.mp (hs ht hx)).1⟩, rfl⟩
  refine ⟨F, hF, fun t ht ↦ ⟨h t ht, h t ht ▸ ?_, h t ht ▸ hb.img_countable (hdom ht)
    ((mem_assignments d.tokSys.coords).mp
      (d.tokSys.mem_patterns.mp (System.mem_poset.mp ht).1).1).2.2.2⟩⟩
  have hs := hs ht
  rwa [tailSet, usedSet_limit (limit_ordinal ha hlim),
    show d.κ = aleph2In M.carrier from (sd.chain hg).length] at hs

/-- The orders below a suitable `a < ω₂` do not depend on the order of the indices above `a`, and
a set of `ℵ₁` indices above `a` can be moved into the horizontal order. -/
theorem SourceData.symmetry {hP : PowerBase M} (sd : SourceData hP) : sd.toSource.Symmetry := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let R := fullPrep M
  obtain ⟨f, hf, hff, hfd⟩ := sd.exists_bound
  have hPκ := powersetIn_mem hκ
  obtain ⟨D, hD, -, hDs⟩ := exists_selector_of_definable R.P_mem hPκ
    (definable_symSupport (V := M.carrier)) fun p hp ↦ ⟨_, (mem_powersetIn hκ).mpr
      ⟨symSupport_mem (TransitiveModel.trans R.P_mem hp), (symSupport_spec hp).1⟩, rfl⟩
  refine ⟨f, hf, hff, D, hD, fun p hp ↦ ?_, fun G hg a ha hcl hlim hns ↦ ?_⟩
  · rw [hDs p hp]
    exact ⟨(symSupport_spec hp).1, hasInjectionIn_trans
      (symSupport_mem (TransitiveModel.trans R.P_mem hp)) omega_mem aleph1In_mem
      (symSupport_spec hp).2 (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)⟩
  obtain ⟨F, hF, hFs⟩ := exists_tok_support_fn sd hg ha hlim
  refine ⟨F, hF, fun t ht ↦ (hFs t ht).2, fun C hC hCs hCi ↦ ?_⟩
  obtain ⟨π, hπ, hfix, hmove⟩ := exists_perm_moving_to_odd ha hC hCs hCi
  obtain ⟨hg', hworld⟩ := actSym_generic (hκ := hκ) hπ hg
  let G' := actSym M.carrier κ π '' G
  have hao : a.IsOrdinal := isOrdinal_aleph2In.mem ha
  have hagree : ∀ p ∈ R.P, symSupport p ⊆ a → (p ∈ G ↔ p ∈ G') := fun p hp hs ↦ by
    refine ⟨fun h ↦ ⟨p, h, actSym_fix hπ hfix hp hs⟩, ?_⟩
    rintro ⟨q, hq, rfl⟩
    have h := actSym_fix hπ.symm (fun α hα ↦ hπ.mem_inv.mpr (hfix α hα)) hp hs
    rw [actSym_inv hπ (hg.subset hq)] at h
    exact h ▸ hq
  let d := sd.chainAt hg
  let d' := sd.chainAt hg'
  have hle {i : ZFSet.{u}} (hi : i ∈ a) (hiδ : i ∈ d.δ) (hiδ' : i ∈ d'.δ) :
      (d.horPoset hiδ).le = (d'.horPoset hiδ').le :=
    hfd i (isOrdinal_aleph2In.mem_trans hi ha) G G' hg hg'
      (fun p hp hs ↦ hagree p hp (hs.trans (hao.subset_of_mem (hcl i hi)))) hiδ hiδ'
  have hshort {H} (hh : IsGeneric R H) : ¬ Short (M.extend R hh).carrier a := by
    rintro ⟨A, hA, hs, hc, he⟩
    obtain ⟨hA, hc⟩ := old_countable (symPrep_closed hκ) hh (TransitiveModel.trans hκ ha) hA hs hc
    exact hns ⟨A, hA, hs, hc, he⟩
  have hhor {i : ZFSet.{u}} (hia : i ⊆ a) (hi : i ∈ d.δ) (hi' : i ∈ d'.δ) :
      record (d.horPoset hi) = record (d'.horPoset hi') := by
    refine record_ext ?_ ((d.hor_top hi).trans (d'.hor_top hi').symm)
    rcases ((d.δ_ord.mem hi).subset_iff_eq_or_mem hao).mp hia with rfl | h
    · refine ZFSet.ext fun z ↦ ?_
      rw [d.mem_le_limit hi hlim (hshort hg), d'.mem_le_limit hi' hlim (hshort hg')]
      exact exists_congr fun j ↦ exists_congr fun hj ↦ by rw [hle hj _ (d'.δ_ord.mem_trans hj hi')]
    · exact hle h hi hi'
  let Gt := (prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
  have hsnd := actSym_snd_image hπ hg.subset
  have hGt : IsGeneric (tokPoset M.carrier κ hκ) Gt := (split_symPrep_generic hg).2.1
  have hGt' : IsGeneric (tokPoset M.carrier κ hκ) (actTok M.carrier κ π '' Gt) :=
    hsnd ▸ (split_symPrep_generic hg').2.1
  have ht : d.tok = tokGraph M.carrier κ Gt := (sd.chain hg).tok
  have ht' : d'.tok = tokGraph M.carrier κ (actTok M.carrier κ π '' Gt) :=
    (sd.chain hg').tok.trans (by rw [hsnd])
  have hts : d.tokSet = d'.tokSet := by
    rw [show d.tokSet = tokSetOf M.carrier κ Gt from (sd.chain hg).tokSet,
      show d'.tokSet = _ from (sd.chain hg').tokSet, hsnd, tokSetOf_actTok (hκ := hκ) hπ]
  have hB : d'.B = Bij.relabelSet π d.B := by
    have hBA {H} (hH : IsGeneric R H) (s : ZFSet.{u}) :
        s ∈ (sd.chainAt hH).B ↔ ∃ a q, ZFSet.pair a q ∈ H ∧ s ∈ a := by
      rw [show (sd.chainAt hH).B = val H sd.B_all from (sd.chain hH).base]
      exact sd.B_all_iff hH s
    ext t
    rw [Bij.mem_relabelSet, hBA hg']
    constructor
    · rintro ⟨a, q, ⟨p, hpG, hpaq⟩, ht⟩
      obtain ⟨a₀, _, q₀, _, rfl⟩ := ZFSet.mem_prod.mp (hg.subset hpG)
      simp only [actSym, fst_pair, snd_pair, ZFSet.pair_inj] at hpaq
      rw [← hpaq.1] at ht
      obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht
      exact ⟨s, (hBA hg s).mpr ⟨a₀, q₀, hpG, hs⟩, rfl⟩
    · rintro ⟨s, hs, rfl⟩
      obtain ⟨a₀, q₀, hpG, hsa⟩ := (hBA hg s).mp hs
      exact ⟨actPrep π a₀, actTok M.carrier κ π q₀,
        ⟨ZFSet.pair a₀ q₀, hpG, by simp [actSym, fst_pair, snd_pair]⟩,
        Bij.mem_relabelSet.mpr ⟨s, hsa, rfl⟩⟩
  have hdκ : d.κ = κ := (sd.chain hg).length
  have hdκ' : d'.κ = κ := (sd.chain hg').length
  have htB : Bij.relabelSet d.tok d.B = Bij.relabelSet d'.tok d'.B := by
    rw [ht, ht', hB]
    exact (relabelSet_tok_actTok (hκ := hκ) hπ hGt hGt' fun s hs ↦ by
      obtain ⟨-, hs, h, -⟩ := (mem_assignments d.κ_mem).mp (d.S.sub hs)
      exact ⟨h, fun x hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx
        hdκ ▸ (ZFSet.pair_mem_prod.mp (hs hy)).1⟩).symm
  refine ⟨G', hg', fun p hp hs ↦ hagree p hp (hDs p hp ▸ hs), ⟨hworld.symm, fun i hia hi hi' ↦
    ⟨hhor hia hi hi', pat_record_eq hworld.symm d d' hi hi' hts htB ?_⟩⟩, fun I hI ↦ ?_⟩
  · rw [ht, ht', hdκ, hdκ']
    exact (img_tok_tailSet_eq hκ isLimitOrdinal_aleph2In (limit_ordinal ha hlim)
      (isOrdinal_aleph2In.subset_of_mem ha) hia hπ hfix hGt hGt').symm
  · obtain ⟨f, hf, h₁, h₂⟩ := discrete_lift hκ isLimitOrdinal_aleph2In hg hπ ha hmove hworld d d'
      hdκ hdκ' rfl hB (sd.toSource.index hg ha) (sd.toSource.index hg' ha) (sd.toSource.last hg')
      I hI
    exact ⟨f, hf, fun t ht hC ↦ h₁ t ht ((hFs t ht).1 ▸ hC), fun t ht hC u hu hC' ↦
      h₂ t ht ((hFs t ht).1 ▸ hC) u hu ((hFs u hu).1 ▸ hC')⟩

end TopologyByExample.Forcing.CaptureSymmetry
