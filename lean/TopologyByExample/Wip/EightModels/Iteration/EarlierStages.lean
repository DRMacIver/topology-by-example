/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Wip.EightModels.Iteration.CorePoset
public import TopologyByExample.Wip.EightModels.Iteration.Factor
import TopologyByExample.Forcing.Examples.CountablyClosedForcing
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.Proper.Laver
import TopologyByExample.Wip.EightModels.Iteration.Mixing
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Small sets in the extensions by earlier stages

We consider an iteration of length `ω₂` over a model of CH. Every stage satisfies the countable
chain condition. The extensions by the stages before `ω₂` satisfy CH, and every subset in the last
extension of a set of size `ℵ₁` belongs to one of them.

* `IsPatternModel.aleph2In_eq`: the preparation preserves `ω₂`.
* `Follows.chIn_stage`: CH holds in the extensions by short stages.
* `exists_stage_mem`: subsets of small sets appear at earlier stages.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler IndependentSplitting

variable {M N : CTM.{u}} {κ B b k a X Y : ZFSet.{u}} {hκ : κ ∈ M.carrier} {H G : Set ZFSet.{u}}
  {D : GuideData N.carrier} {F : Frame N.carrier} {P Q : ForcingPoset N.carrier}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The preparation preserves `ω₂`. -/
theorem IsPatternModel.aleph2In_eq (h : IsPatternModel M N κ hκ H) (hCH : CHIn M.carrier) :
    aleph2In N.carrier = aleph2In M.carrier := by
  obtain ⟨hH, rfl⟩ := h
  exact aleph2CC_and_countablyClosed_preserves_alephNat M _
    (isCountablyClosedIn_patternForcing hκ FS_mem)
    (hasAleph2CC_patternForcing hCH hκ FS_mem isCountableIn_finSeqs_omega) hH 2

/-- Every stage satisfies the countable chain condition. -/
theorem GuideData.IsIteration.hasCCC (hD : D.IsIteration) (hk : D.Cut k) (hb : D.b ⊆ k)
    (hQ : D.IsStage k Q) : HasCCC N.carrier Q :=
  ((hD.good hk).tailCCC hk hb hD.chain).hasCCC hQ

/-! ### The thin conditions -/

/-- The extension does not change if one passes to a set of conditions which represents all
conditions. -/
theorem extend_corePoset_eq {hB : B ∈ N.carrier} {h : CoreDense Q B} (hG : IsGeneric Q G) :
    N.extend _ (isGeneric_coreFilter (hB := hB) (h := h) hG) = N.extend Q hG := by
  have hg := isGeneric_coreFilter (hB := hB) (h := h) hG
  have hsub₀ : N.carrier ⊆ (N.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hsub : N.carrier ⊆ (N.extend Q hG).carrier := subset_genericExtension _ hG.one_mem
  have hg₀ : genericSet _ (coreFilter G B) ∈ (N.extend _ hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  have hG₀ : genericSet Q G ∈ (N.extend Q hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hP₀ := hsub₀ Q.P_mem
  have hle₀ := hsub₀ Q.le_mem
  have hB₀ := hsub hB
  have hC₀ := hsub (corePoset Q B hB h).P_mem
  have key : (N.extend _ hg).carrier = (N.extend Q hG).carrier := by
    refine Set.Subset.antisymm (genericExtension_subset_of_mem _ hg.subset hsub ?_)
      (genericExtension_subset_of_mem _ hG.subset hsub₀ ?_)
    · have h2 : ZFSet.sep (fun q ↦ q ∈ genericSet Q G ∧ q ∈ B) (corePoset Q B hB h).P ∈
          (N.extend Q hG).carrier := sep_mem_of_definable (by zfdef) hC₀
      convert h2 using 1
      ext q
      rw [mem_genericSet hg.subset, ZFSet.mem_sep, mem_genericSet hG.subset]
      exact ⟨fun h ↦ ⟨hg.subset h, h⟩, fun h ↦ h.2⟩
    · have h2 : ZFSet.sep (fun q ↦ ∃ r ∈ genericSet (corePoset Q B hB h) (coreFilter G B),
          ZFSet.pair r q ∈ Q.le) Q.P ∈ (N.extend _ hg).carrier :=
        sep_mem_of_definable (by zfdef) hP₀
      convert h2 using 1
      ext q
      rw [mem_genericSet hG.subset, ZFSet.mem_sep]
      constructor
      · intro hq
        obtain ⟨r, hr, hrB, h3, h4⟩ := h q (hG.subset hq)
        exact ⟨hG.subset hq, r, (mem_genericSet hg.subset).mpr ⟨hG.upward hq hr h4, hrB⟩, h3⟩
      · rintro ⟨hq, r, hr, h3⟩
        exact hG.upward ((mem_genericSet hg.subset).mp hr).1 hq h3
  cases h1 : N.extend _ hg
  cases h2 : N.extend Q hG
  rw [h1, h2] at key
  cases key
  rfl

/-- The poset of a dense set of conditions satisfies the countable chain condition. -/
theorem hasCCC_corePoset {hB : B ∈ N.carrier} {h : CoreDense Q B} (hQ : HasCCC N.carrier Q) :
    HasCCC N.carrier (corePoset Q B hB h) := by
  intro A hA hanti
  refine hQ A hA ⟨fun p hp ↦ (mem_corePoset.mp (hanti.1 hp)).1, fun p hp q hq hne hc ↦ ?_⟩
  obtain ⟨r, hr, h1, h2⟩ := hc
  obtain ⟨s, hs, hsB, h3, -⟩ := h r hr
  exact hanti.2 p hp q hq hne ⟨s, mem_corePoset.mpr ⟨hs, hsB⟩,
    corePoset_le.mpr ⟨Q.le_trans h3 h1, hsB, (mem_corePoset.mp (hanti.1 hp)).2⟩,
    corePoset_le.mpr ⟨Q.le_trans h3 h2, hsB, (mem_corePoset.mp (hanti.1 hq)).2⟩⟩

/-- Every condition is equivalent to a thin one. -/
theorem Follows.coreDense_thin (hF : Follows D F R) (hD : D.IsIteration) (hk : D.Cut k)
    (hQ : D.IsStage k Q) : CoreDense Q (D.thin k) := by
  intro p hp
  rw [hQ.P_eq] at hp
  obtain ⟨r, hr, h3, h4, -⟩ := hD.exists_thin hF hk hp
  have hr' := (D.mem_thin.mp hr).1
  exact ⟨r, hQ.P_eq ▸ hr', hr, (hQ.le_iff _ _).mpr ⟨hr', hp, h3⟩, (hQ.le_iff _ _).mpr ⟨hp, hr', h4⟩⟩

/-- **CH at the short stages.** -/
theorem Follows.chIn_stage (hF : Follows D F R) (hD : D.IsIteration) (hCH : CHIn N.carrier)
    (hk : D.Cut k) (hb : D.b ⊆ k) (hks : HasInjectionIn N.carrier k (aleph1In N.carrier))
    (hZ : HasInjectionIn N.carrier F.Z.P (aleph1In N.carrier)) (hQ : D.IsStage k Q)
    (hG : IsGeneric Q G) : CHIn (N.extend Q hG).carrier := by
  have hd := hF.coreDense_thin hD hk hQ
  have hT := D.thin_mem hk.mem
  have hc := hD.hasCCC hk hb hQ
  have hc' := hasCCC_corePoset (hB := hT) (h := hd) hc
  have h1 := aleph1In_mem (M := N.carrier)
  have hs : HasInjectionIn N.carrier (corePoset Q _ hT hd).P (aleph1In N.carrier) :=
    hasInjectionIn_trans (corePoset Q _ hT hd).P_mem hT h1
      (hasInjectionIn_of_subset (corePoset Q _ hT hd).P_mem fun p hp ↦ (mem_corePoset.mp hp).2)
      (hF.thin_small hD hCH hk hks hZ).1
  have h := b3_ch_ccc_powerset_omega_bound N _ hc' h1 omega_subset_aleph1In
    (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) hs
    (isGeneric_coreFilter (hB := hT) (h := hd) hG)
  rw [← ccc_aleph1In_eq N _ hc' (isGeneric_coreFilter (hB := hT) (h := hd) hG)] at h
  rw [← extend_corePoset_eq (hB := hT) (h := hd) hG]
  exact h

/-! ### Names with bounded support -/

/-- A countable set of conditions has bounded support if the length is `ω₂`. -/
private theorem exists_support (hκ2 : D.κ = aleph2In N.carrier) (hB : B ∈ N.carrier)
    (hc : IsCountableIn N.carrier B) (h : ∀ p ∈ B, D.Cond p) : ∃ β ∈ D.κ, ∀ p ∈ B, dom p ⊆ β := by
  have hd := dom_mem (sUnion_mem hB)
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  obtain ⟨β, hβ, h1⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hd (fun i hi ↦ by
    obtain ⟨e, he⟩ := mem_dom.mp hi
    obtain ⟨p, hp, hpe⟩ := ZFSet.mem_sUnion.mp he
    exact hκ2 ▸ (h p hp).dom_subset (mem_dom.mpr ⟨e, hpe⟩))
    (hasInjectionIn_trans hd hw aleph1In_mem
      (countable_dom_sUnion hB hc fun p hp ↦ (h p hp).countable)
      (hasInjectionIn_of_subset hw omega_subset_aleph1In))
  refine ⟨β, hκ2 ▸ hβ, fun p hp i hi ↦ h1 ?_⟩
  obtain ⟨e, he⟩ := mem_dom.mp hi
  exact mem_dom.mpr ⟨e, ZFSet.mem_sUnion.mpr ⟨p, hp, he⟩⟩

/-- **Subsets of small sets appear at earlier stages.** Let the length be `ω₂`, and let `X` have
size at most `ℵ₁`. Every subset of `X` in the last extension belongs to the extensions by all
stages from some stage on. -/
theorem exists_stage_mem (hD : D.IsIteration) (hκ2 : D.κ = aleph2In N.carrier)
    (hbκ : D.b ⊆ D.κ) (hP : D.IsStage D.κ P) (hG : IsGeneric P G) (hX : X ∈ N.carrier)
    (hXs : HasInjectionIn N.carrier X (aleph1In N.carrier)) (hY : Y ∈ (N.extend P hG).carrier)
    (hYX : Y ⊆ X) : ∃ β ∈ D.κ, ∀ j ∈ D.κ, β ⊆ j → ∀ Q : ForcingPoset N.carrier,
      D.IsStage j Q → ∀ hQG : IsGeneric Q (cutGen G j), Y ∈ (N.extend Q hQG).carrier := by
  obtain ⟨a, ha, haX, rfl⟩ := exists_ev_eq hG hX hY hYX
  have hk := D.cut_top
  have hccc := hD.hasCCC hk hbκ hP
  have hPM := P.P_mem
  have hκM := D.κ_mem
  have hle := definable_le P
  have hcond {p : ZFSet.{u}} (hp : p ∈ P.P) : D.Cond p := (D.mem_conds.mp (hP.P_eq ▸ hp)).1
  -- The condition `s` forces that `x` belongs to the set.
  let T (x s : ZFSet.{u}) : Prop := ∀ q ∈ P.P, P.Le q s → ∃ q' ∈ P.P, P.Le q' q ∧
    ∃ r ∈ P.P, ZFSet.pair x r ∈ a ∧ P.Le q' r
  have hT : Definable2 N.carrier T := by
    unfold T
    zfdef [hle]
  let S (x β : ZFSet.{u}) : Prop := ∀ r ∈ P.P, ZFSet.pair x r ∈ a → ∀ q ∈ P.P, P.Le q r →
    ∃ t ∈ P.P, P.Le t q ∧ ∃ s ∈ P.P, dom s ⊆ β ∧ T x s ∧ P.Le t s
  have hS : Definable2 N.carrier S := by
    unfold S
    zfdef [hle, hT]
  have hex : ∀ x ∈ X, ∃ β ∈ D.κ, S x β := by
    intro x hx
    have hxM := trans hX hx
    obtain ⟨x', hx', hc, h1, h2, h3⟩ := exists_countable_name hccc (singleton_mem hxM)
      (isCountableIn_singleton hxM) hPM (fun _ h ↦ h) (fun p hp ↦ ⟨p, hp, P.le_refl p hp⟩) ha
    have hx1 {z : ZFSet.{u}} (hz : z ∈ x') : ∃ r ∈ P.P, z = ZFSet.pair x r := by
      obtain ⟨w, hw, r, hr, rfl⟩ := h1 z hz
      exact ⟨r, hr, by rw [ZFSet.mem_singleton.mp hw]⟩
    obtain ⟨β, hβ, h4⟩ := exists_support (B := ran x') hκ2 (ran_mem hx') (countable_ran hx' hc)
      fun p hp ↦ by
        obtain ⟨w, hw⟩ := mem_ran.mp hp
        obtain ⟨r, hr, he⟩ := hx1 hw
        exact hcond ((ZFSet.pair_inj.mp he).2 ▸ hr)
    refine ⟨β, hβ, fun r hr hra q hq hqr ↦ ?_⟩
    obtain ⟨t, ht, h5, s, hs, h6, h7⟩ := h3 x (ZFSet.mem_singleton.mpr rfl) r hr hra q hqr
    refine ⟨t, ht, h5, s, hs, h4 s (mem_ran.mpr ⟨x, h7⟩), fun q' hq' h8 ↦ ?_, h6⟩
    obtain ⟨-, r', hr', h9, h10⟩ := h2 x s h7
    exact ⟨q', hq', P.le_refl q' hq', r', hr', h9, P.le_trans h8 h10⟩
  obtain ⟨g, hg, hgf, hgS⟩ := exists_selector_of_definable hX hκM hS hex
  obtain ⟨β, hβ, h1⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hg)
    (fun y hy ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact hκ2 ▸ (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2)
    (hasInjectionIn_trans (ran_mem hg) hX aleph1In_mem (hasInjectionIn_ran_of_func hX hg hgf) hXs)
  rw [← hκ2] at hβ
  refine ⟨β, hβ, fun j hj hβj Q hQ hQG ↦ ?_⟩
  have hjM := D.stage_mem hj
  have ha' : ZFSet.pairSep (fun x s ↦ T x s ∧ dom s ⊆ j) X P.P ∈ N.carrier :=
    pairSep_mem (by zfdef [hT]) hX hPM
  convert ev_mem hQG hX ha' using 1
  ext x
  rw [mem_ev, mem_ev]
  refine and_congr_right fun hx ↦ ⟨fun ⟨r, hr, hra⟩ ↦ ?_, fun ⟨s, hs, hsa⟩ ↦ ?_⟩
  · have hgx := apply_mem_codomain hgf hx
    have hgj : apply g x ⊆ j := ((D.κ_ord.mem hβ).isTransitive _ (h1 (mem_ran.mpr
      ⟨x, pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hx)⟩))).trans hβj
    rcases generic_dichotomy hG (R := fun t ↦ ∃ s ∈ P.P, dom s ⊆ j ∧ T x s ∧ P.Le t s) (by
      have hxM := trans hX hx
      zfdef [hle, hT]) with ⟨t, ht, s, hs, h2, h3, h4⟩ | ⟨q, hq, h2⟩
    · exact ⟨s, ⟨hG.upward ht hs h4, h2⟩, pair_mem_pairSep.mpr ⟨hx, hs, h3, h2⟩⟩
    · obtain ⟨q', hq', h3, h4⟩ := hG.directed hq hr
      obtain ⟨t, ht, h5, s, hs, h6, h7, h8⟩ :=
        hgS x hx r (hG.subset hr) hra q' (hG.subset hq') h4
      exact (h2 t (P.le_trans h5 h3) ⟨s, hs, h6.trans hgj, h7, h8⟩).elim
  · obtain ⟨-, hsP, h2, -⟩ := pair_mem_pairSep.mp hsa
    rcases generic_dichotomy hG (R := fun q ↦ ∃ r ∈ P.P, ZFSet.pair x r ∈ a ∧ P.Le q r) (by
      have hxM := trans hX hx
      zfdef [hle]) with ⟨q, hq, r, hr, h3, h4⟩ | ⟨q, hq, h3⟩
    · exact ⟨r, hG.upward hq hr h4, h3⟩
    · obtain ⟨q', hq', h4, h5⟩ := hG.directed hq hs.1
      obtain ⟨t, -, h6, r, hr, h7, h8⟩ := h2 q' (hG.subset hq') h5
      exact (h3 t (P.le_trans h6 h4) ⟨r, hr, h7, h8⟩).elim

end TopologyByExample.Forcing.EightModels

end
