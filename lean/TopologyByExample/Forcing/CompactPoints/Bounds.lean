/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Dense
import TopologyByExample.Forcing.NoNewReals.Chain

/-!
# Common lower bounds for the point order

A countable support apart from a late level determines a condition
which extends every compatible approximation drawn from a fixed
countable set. Retain all restrictions which are still promises.
This applies also when the approximations come from different models.

This file was written by Claude (Anthropic's AI model) and Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open FarRelationRows TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I : ZFSet.{u}}
variable {K O δ γ s p b : ZFSet.{u}}

/-- Every point of `s` outside the original support contains the specified set. -/
@[expose] def Follows (k s p W : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ s, ξ ∉ sup p → In k ξ W

namespace PointSetting

variable (S : PointSetting V R k I)

include S

/-- An upper bound on the heights and a set separating all the late points from
a level of the sequence suffice to form a lower bound. -/
theorem exists_bound_at (hK : K ∈ V) (hc : IsCountableIn V K)
    (hδ : δ ∈ aleph1In V) (hsV : s ∈ V) (hs : s ⊆ aleph1In V)
    (hsc : IsCountableIn V s) (hp : p ∈ conds V R k I) (hh : ht p ⊆ δ)
    (hO : O ∈ realsIn V) (hb : b ∈ realsIn V) (hOb : Far R O b)
    (hγ : γ ∈ aleph1In V) (hγb : Within V k I γ b) (hOs : Follows k s p O) :
    ∃ q ∈ conds V R k I, sup q = s ∧ ∀ r ∈ K, r ∈ conds V R k I → sup r ⊆ s →
      ht r ⊆ δ → (∀ ξ ∈ s, ξ ∉ sup r → At I ξ (ht r)) →
      (∀ f ∈ pro r, f ∈ K ∧ Often V (Follows k s r) f) → CondLe k I q r := by
  let A := ZFSet.prod K K
  have hAV : A ∈ V := prod_mem hK hK
  have hAc := isCountableIn_prod hK hK hc hc
  let Φ := ZFSet.sep (fun g ↦ ∃ t ∈ A, g = restr k (snd t) s (sup (fst t))) (proms V R k I)
  have hres : Definable2 V fun t g : ZFSet.{u} ↦ g = restr k (snd t) s (sup (fst t)) :=
    definable_restr S.filt_mem (.var 1) (.app1 definable_snd (fun _ ↦ snd_mem) (.var 0))
      (.const hsV) (defTerm_sup (.app1 definable_fst (fun _ ↦ fst_mem) (.var 0)))
  have hΦV : Φ ∈ V := sep_mem_of_definable (by zfdef [hres]) S.proms_mem
  have hΦc : IsCountableIn V Φ := by
    obtain ⟨Z, hZ, hZc, hZm⟩ := NoNewReals.exists_countable_image hres hAV hAc fun t ht ↦
      ⟨_, ⟨restr_mem S.filt_mem (snd_mem (trans hAV ht)) hsV (sup_mem (fst_mem (trans hAV ht))),
        rfl⟩, fun y hy ↦ hy.2⟩
    exact isCountableIn_of_subset hΦV hZ (fun g hg ↦ (hZm g).mpr ⟨trans hΦV hg,
      (ZFSet.mem_sep.mp hg).2⟩) hZc
  obtain ⟨β, hβ, hδβ, hγβ⟩ := exists_aleph1In_upper hδ hγ
  have hq : cond V R k I s β Φ ∈ conds V R k I := by
    obtain ⟨-, h2, -, W, hW, a, ha, hWa, hWs, hBa⟩ := mem_conds hp
    have hi := inter_reals ha hb
    refine mk_mem.mpr ⟨(mem_ctbl aleph1In_mem).mpr ⟨hsV, hs, hsc⟩, hβ,
      (mem_ctbl S.proms_mem).mpr ⟨hΦV, ZFSet.sep_subset, hΦc⟩, W ∪ O, union_reals hW hO, a ∩ b,
      hi, S.union hW hO hi (S.mono_right hW hi ha (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hWa)
        (S.mono_right hO hi hb (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hOb), fun ξ hξ ↦ ?_, ?_⟩
    · by_cases h : ξ ∈ sup p
      · exact S.up (hWs ξ h) (union_reals hW hO) fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
      · exact S.up (hOs ξ hξ h) (union_reals hW hO) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
    · exact S.within_inter (S.within_mono hBa (fun _ h ↦ hδβ (hh h)) h2)
        (S.within_mono hγb hγβ hγ)
  refine ⟨_, hq, sup_mk, fun r hrK hr hsub hht hat hf ↦ ?_⟩
  simp only [CondLe, sup_mk, ht_mk, pro_mk]
  refine ⟨hsub, fun _ h ↦ hδβ (hht h), hat, fun f hfr ↦ ?_⟩
  obtain ⟨hfK, hoft⟩ := hf f hfr
  obtain ⟨h2, h3, h4⟩ := mem_proms.mp
    (((mem_ctbl S.proms_mem).mp (mem_conds hr).2.2.1).2.1 hfr)
  refine ZFSet.mem_sep.mpr ⟨mem_proms.mpr ⟨restr_mem S.filt_mem h2 hsV
    ((mem_ctbl aleph1In_mem).mp (mem_conds hr).1).1, fun _ h ↦ h3 (restr_subset h),
      h4.mono restr_subset ?_⟩, ZFSet.pair r f, ZFSet.pair_mem_prod.mpr ⟨hrK, hfK⟩,
      by rw [snd_pair, fst_pair]⟩
  exact hoft.mono fun _ _ _ h hw ↦ ⟨pair_mem_restr.mpr ⟨h, hw⟩, trivial⟩

end PointSetting

end TopologyByExample.Forcing.CompactPoints
