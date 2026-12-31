/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.SelfTree.Dense
import TopologyByExample.Forcing.SelfTree.Small

/-!
# Closing branches under projection and lifting

A branch meeting the tests remains good after projecting or changing an initial
segment. A good branch also admits good lifts with prescribed initial segment.
Thus a countable family of good branches suffices for a new level of the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}
variable {𝒟 : ZFSet.{u}}

/-- Two ordinals below a limit are bounded by another ordinal below the limit. -/
theorem later (hl : IsLimitOrdinal δ) (hα : α ∈ δ) (hβ : β ∈ δ) :
    ∃ γ ∈ δ, α ⊆ γ ∧ β ∈ γ := by
  rcases (hl.1.mem hα).mem_trichotomous (hl.1.mem hβ) with h | rfl | h
  · exact ⟨_, hl.2.2 _ hβ, fun _ hz ↦ ZFSet.mem_insert_of_mem _
      ((hl.1.mem hβ).isTransitive _ h hz), ZFSet.mem_insert _ _⟩
  · exact ⟨_, hl.2.2 _ hα, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
  exact ⟨α, hα, subset_rfl, h⟩

namespace Lower

variable (H : Lower M δ P) (T : Tests M P 𝒟)
include H

/-- A nonempty tree has a node. -/
theorem node : ∃ t, t ∈ P := by
  by_contra hno
  push Not at hno
  exact H.normal.2.1 (ZFSet.ext fun z ↦ by simp only [hno z, ZFSet.notMem_empty])

/-- A cut at a level at most the height of a node. -/
theorem cut (hp : p ∈ P) (hα : α ∈ δ) (h : α ⊆ dom p) :
    restrictBin p α ∈ P := by
  rcases (H.lim.1.mem hα).mem_trichotomous (H.lim.1.mem (H.height hp)) with h' | h' | h'
  · exact H.normal.2.2.1 _ hp _ h'
  · rwa [h', restrictBin_eq_self (H.bin hp)]
  exact (ZFSet.mem_irrefl _ (h h')).elim

include T

/-- There is a branch meeting all tests. -/
theorem good : ∃ b ∈ M, Good δ P 𝒟 b := by
  obtain ⟨p, hp⟩ := H.node
  obtain ⟨b, hb, -, hg, -⟩ := H.exists_branch H.mem subset_rfl hp T.mem T.small T.nonempty
    fun q hq D hD α hα ↦ by
      obtain ⟨β, hβ, hs, he⟩ := later H.lim (H.height hq) hα
      obtain ⟨r, hr, hrb, hqr⟩ := H.longer hq hβ hs
      obtain ⟨t, ht, hrt⟩ := (T.dense D hD).2 _ hr
      have htP := (T.dense D hD).1 ht
      exact ⟨t, htP, hqr.trans hrt, hrb.dom_subset (H.bin htP) hrt he, t, ht, subset_rfl⟩
  exact ⟨b, hb, hg⟩

/-- Prefix replacement preserves the tests. -/
theorem good_patch (hg : Good δ P 𝒟 b) (hp : p ∈ P) : Good δ P 𝒟 (patch p b) := by
  have hpb := H.lim.1.isTransitive _ (H.height hp)
  have hb := patch_bin (H.bin hp) hg.1 hpb
  refine ⟨hb, fun α hα ↦ ?_, fun D hD ↦ ?_⟩
  · obtain ⟨β, hβ, hs, he⟩ := later H.lim (H.height hp) hα
    obtain ⟨v, hv, hvb, hvb'⟩ := hg.2.1 _ hβ
    have hpatch := H.replace _ hp _ hv (hvb.dom_eq.symm ▸ hs)
    have hpatchb := patch_bin (H.bin hp) hvb hs
    exact ⟨_, H.normal.2.2.1 _ hpatch _ (hpatchb.dom_eq.symm ▸ he),
      restrictBin_isFunc ((H.lim.1.mem hβ).isTransitive _ he) hpatchb,
      (restrictBin_subset _ _).trans (patch_mono (H.bin hp) hvb hg.1 hs hvb')⟩
  obtain ⟨E, hE, hw⟩ := T.swap D hD p hp
  obtain ⟨v, hv, hvb⟩ := hg.2.2 E hE
  obtain ⟨hs, _, -, rfl, x, hx, h⟩ := hw _ hv
  exact ⟨x, hx, h.trans (patch_mono (H.bin hp) (H.bin ((T.dense E hE).1 hv)) hg.1 hs hvb)⟩

/-- A good branch projects to a good branch. -/
theorem good_half (hb : b ∈ M) (hg : Good δ P 𝒟 b) :
    ∃ c ∈ M, Good δ P 𝒟 c ∧ Reads M c b := by
  have hδ := double_eq H.ht H.lim.2.2
  have hbb : Bin (double M δ) b := hδ.symm ▸ hg.1
  obtain ⟨c, hc, hcb, he⟩ := exists_half track_odd H.ht hb hbb
  have hr : Reads M c b := ⟨δ, H.ht, hcb, hbb, he⟩
  refine ⟨c, hc, ⟨hcb, fun α hα ↦ ?_, fun D hD ↦ ?_⟩, hr⟩
  · obtain ⟨y, hy, hyb, hs⟩ := hg.2.1 _ (double_below H.ht H.lim hα)
    have ha := isOrdinal_aleph1In.isTransitive.mem_trans hα H.ht
    obtain ⟨x, hx, h⟩ := H.pi.project _ hy _ ha hyb
    exact ⟨x, hx, h.length ha hyb, h.mono hr hs⟩
  obtain ⟨p, hp⟩ := H.node
  obtain ⟨E, hE, h'⟩ := T.pull D hD p hp
  obtain ⟨v, hv, hs⟩ := hg.2.2 E hE
  obtain ⟨x, hx, hxv⟩ := h' v hv
  exact ⟨x, hx, hxv.mono hr hs⟩

/-- A good lift of a branch extending the projection of `q`. -/
theorem good_lift (hb : b ∈ M) (hg : Good δ P 𝒟 b) (hq : q ∈ P)
    (ha : a ∈ P) (he : Reads M a q) (hs : a ⊆ b) :
    ∃ c ∈ M, Good δ P 𝒟 c ∧ q ⊆ c ∧ Reads M b c := by
  let Q := ZFSet.sep (fun p ↦ ∃ x ∈ P, Reads M x p ∧ x ⊆ b) P
  have hP := H.mem
  have hr := definable_reads (M := M)
  have hQ : Q ∈ M := sep_mem_of_definable (by zfdef [hr]) hP
  have hqQ : q ∈ Q := ZFSet.mem_sep.mpr ⟨hq, a, ha, he, hs⟩
  obtain ⟨c, hc, hqc, hgc, hcov⟩ := H.exists_branch hQ ZFSet.sep_subset hqQ T.mem T.small
    T.nonempty fun p hp D hD α hα ↦ by
      obtain ⟨hpP, x, hx, hxp, hxb⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨β, hβ, hs', he'⟩ := later H.lim (H.height hx) hα
      obtain ⟨v, hv, hvb, hvb'⟩ := hg.2.1 _ hβ
      have hxv := sub_of_common (H.bin hx) hvb hg.1 hs' hxb hvb'
      obtain ⟨s, hs, hps, hvs⟩ := H.pi.lift x hx p hpP hxp v hv hxv
      obtain ⟨E, hE, hpush⟩ := T.push D hD s hs
      obtain ⟨w, hw, hwb⟩ := hg.2.2 E hE
      have hwP := (T.dense E hE).1 hw
      have hor : v ⊆ w ∨ w ⊆ v := by
        rcases (H.lim.1.mem hβ).mem_trichotomous (H.lim.1.mem (H.height hwP)) with
          h | h | h
        · exact .inl (sub_of_common hvb (H.bin hwP) hg.1
            ((H.lim.1.mem (H.height hwP)).isTransitive _ h) hvb' hwb)
        · exact .inl (sub_of_common hvb (H.bin hwP) hg.1 (h ▸ subset_rfl) hvb' hwb)
        exact .inr (sub_of_common (H.bin hwP) hvb hg.1
          ((H.lim.1.mem hβ).isTransitive _ h) hwb hvb')
      obtain ⟨r, hrP, hsr, hwr, hD'⟩ := hpush w hw v hv hvs hor
      have hd := subset_double (isOrdinal_aleph1In.isTransitive.mem_trans hβ H.ht)
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, w, hwP, hwr, hwb⟩, hps.trans hsr,
        (hvs.length' hvb).dom_subset (H.bin hrP) hsr (hd he'), hD'⟩
  refine ⟨c, hc, hgc, hqc, δ, H.ht, hg.1, ?_, fun ξ d hd ↦ ?_⟩
  · rw [double_eq H.ht H.lim.2.2]
    exact hgc.1
  have hξ := hg.1.idx hd
  have hi := isOrdinal_aleph1In.isTransitive.mem_trans hξ H.ht
  obtain ⟨p, hp, hdp, hpc⟩ := hcov _ (double_below H.ht H.lim hξ)
  obtain ⟨-, _, -, ⟨α, hα, hxb, hpb, hπ⟩, hxb'⟩ := ZFSet.mem_sep.mp hp
  rw [hpb.dom_eq] at hdp
  have hξα : ξ ∈ α := by
    rcases (isOrdinal_aleph1In.mem hi).mem_trichotomous (isOrdinal_aleph1In.mem hα) with
      h | rfl | h
    · exact h
    · exact (ZFSet.mem_irrefl _ hdp).elim
    exact (ZFSet.mem_asymm hdp (double_lt hi h)).elim
  exact hpc (hπ _ _ (hxb.mem_of_subset hg.1 hxb' hξα hd))

/-- Select a countable nonempty family of good branches closed under the operations. -/
theorem level :
    ∃ L ∈ M, IsCountableIn M L ∧ (∃ b, b ∈ L) ∧ (∀ b ∈ L, Good δ P 𝒟 b) ∧
      (∀ b ∈ L, ∀ p ∈ P, patch p b ∈ L) ∧ (∀ b ∈ L, ∃ c ∈ L, Reads M c b) ∧
      ∀ b ∈ L, ∀ q ∈ P, ∀ a ∈ P, Reads M a q → a ⊆ b → ∃ c ∈ L, q ⊆ c ∧ Reads M b c := by
  let X := ZFSet.sep (Good δ P 𝒟) (binSeqsIn M)
  have hX : X ∈ M := sep_mem_of_definable
    (definable_good (trans aleph1In_mem H.ht) H.mem T.mem) binSeqsIn_mem
  have inX {b} (hb : b ∈ M) (hg : Good δ P 𝒟 b) : b ∈ X :=
    ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr ⟨hb, δ, H.ht, hg.1⟩, hg⟩
  obtain ⟨b, hb, hgb⟩ := H.good T
  have hr := definable_reads (M := M)
  have h₁ : Definable3 M (fun b _ c ↦ Reads M c b) := by zfdef [hr]
  have h₂ : Definable3 M (fun b p c ↦ c = patch p b) :=
    (definable_patch (M := M)).app (.var 1) (.var 0) (.var 2)
  have h₃ : Definable3 M (fun b p c ↦ p ⊆ c ∧ Reads M b c) := by zfdef [hr]
  obtain ⟨L, hL, hs, hc, hbl, hR, hF, hG⟩ :=
    exists_small hX H.mem H.small h₁ h₂ h₃ (inX hb hgb)
  have hgood {t} (ht : t ∈ L) : Good δ P 𝒟 t := (ZFSet.mem_sep.mp (hs ht)).2
  refine ⟨L, hL, hc, ⟨b, hbl⟩, fun _ ht ↦ hgood ht, fun t ht p hp ↦ ?_,
    fun t ht ↦ ?_, fun t ht q hq a ha he h ↦ ?_⟩
  · have hm := splice_mem (trans H.mem hp) (trans hL ht) (dom_mem (trans H.mem hp))
    obtain ⟨c, hc, rfl⟩ := hF t ht p hp ⟨_, inX hm (H.good_patch T (hgood ht) hp), rfl⟩
    exact hc
  · obtain ⟨p, hp⟩ := H.node
    obtain ⟨c, hc, hg, he⟩ := H.good_half T (trans hL ht) (hgood ht)
    exact hR t ht p hp ⟨c, inX hc hg, he⟩
  obtain ⟨c, hc, hg, hq', he'⟩ := H.good_lift T (trans hL ht) (hgood ht) hq ha he h
  exact hG t ht q hq ⟨c, inX hc hg, hq', he'⟩

end Lower

end TopologyByExample.Forcing.SelfTree
