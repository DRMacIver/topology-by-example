/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Limit
import TopologyByExample.Forcing.MeasuredModel.Largest
import TopologyByExample.Forcing.RandomGuess.Merge

/-!
# The one-step property of the poset of trees with measured creatures

Let `N` be a countable elementary submodel which is good for the tests with values, for a point and
a slalom. Below each sequence of conditions which interprets the first rows of a table of names
there is a condition which is generic for `N` and which forces that the extension of `N` is good,
and that the tests of the first rows are not bad.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration CreatureQSet CreatureQSet.Params PointKept RandomKept Filter
open RandomGuess hiding Table Le

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {D : Params M} {T Y H θ N Γ Λ O J g r δ : ZFSet.{u}} {l : ℕ → ℕ} {c : ℕ} {n : ℕ → ℕ}
  {y : ℕ → Bool} {W : ℕ → Set ℕ}

/-- **The one-step property for a submodel.** -/
theorem exists_keepsAtR (h : Setting D V.carrier T Y H θ N l) (hfix : ∀ i, D.sys.fix i ≤ patt i)
    (hpow : powersetIn V.carrier (D.conds V.carrier T Y) ∈ heredCardLtIn V.carrier θ)
    (hδ : δ ∈ aleph1In V.carrier)
    (havoid : ∀ α ∈ aleph1In M, α ∉ δ → ∀ᶠ j in atTop, D.pt α j ∉ W j)
    (hy : {i | y i = true} ∈ reals V.carrier)
    (hW : Ar (reals V.carrier) fun p : ℕ × ℕ ↦ p.2 ∈ W p.1)
    (hT : (valueTests V.carrier y W δ).IsIn V.carrier) (hTN : (valueTests V.carrier y W δ).Mem N)
    (hRN : rates ∈ N) (hON : O ∈ N) (hJN : J ∈ N)
    (hJ : MergesR (valueTests V.carrier y W δ) rates O J)
    (hg : GoodR (valueTests V.carrier y W δ) rates N)
    (hΓ : RandomGuess.Table (D.poset h.sub h.T_mem h.Y_mem) grid
      (valueTests V.carrier y W δ).A Λ Γ) (hΓN : Γ ∈ N) (hR : Rated rates Λ) (hr : r ∈ N)
    (hi : InterpretsR (valueTests V.carrier y W δ) rates (D.poset h.sub h.T_mem h.Y_mem) Γ c r g)
    (hf : ∀ e < c, (valueTests V.carrier y W δ).Free g e (n e)) :
    ∃ q, (D.poset h.sub h.T_mem h.Y_mem).Le q (apply r (zfNat 0)) ∧
      IsNGenericIn V.carrier (D.poset h.sub h.T_mem h.Y_mem) N q ∧
      KeepsAtR V (valueTests V.carrier y W δ) rates (D.poset h.sub h.T_mem h.Y_mem) N Γ c n q := by
  obtain ⟨j, s, q, hs, hsr, hqs, hsd, hq, hrow, hdec⟩ := exists_limit h hfix
    (free_of_goodR h.model hg) hδ (fun x hx ↦ hg.trace x hx) havoid hy hW hΓ hΓN hR hr hi.func c
  set P := D.poset h.sub h.T_mem h.Y_mem with hP
  have hqC : q ∈ D.conds V.carrier T Y := hq.1
  have hle {p p' : ZFSet.{u}} := poset_le (D := D) (p := p) (q := p') h.sub h.T_mem h.Y_mem
  have hrC (i : ℕ) : apply r (zfNat i) ∈ D.conds V.carrier T Y :=
    apply_mem_codomain hi.func (zfNat_mem_omega i)
  have hsP : P.Le q s := hle.mpr ⟨hqC, hs, hqs⟩
  have hsr : P.Le s (apply r (zfNat j)) := hle.mpr ⟨hs, hrC j, hsr⟩
  have hPN : Has N P := ⟨h.env.C, le_mem_model h⟩
  have hgood : GoodAt (valueTests V.carrier y W δ) rates P N q := by
    refine goodAt_iff.mpr (Relative.goodAt_of_rows h.model.model hPN hTN hRN hON hJN hJ.relative
      (fun _ a b hab ha ↦ by_contra fun hb ↦ hJ.up a b hab hb ha) (fun _ _ _ _ h ↦ h)
      (fun ρ hρ K hK hKt u hu ↦ ?_) fun t _ ht u hu k ↦ ?_)
    · obtain ⟨e, rfl⟩ := mem_rates.mp hρ
      obtain ⟨k, hk⟩ := hrow K hK e hKt
      refine ⟨u, .refl hu.mem_left, k, fun m hm w hw a ha ↦ ?_⟩
      obtain ⟨t, rfl⟩ := mem_valueTests_A.mp (hKt.mem ha).2.2
      rw [mem_valueTests_bad]
      exact hk m hm w (hw.trans hu) t ha
    · obtain ⟨_, _, -, h⟩ := ht.dense u hu.mem_left _ (zfNat_mem_omega 0)
      exact (ZFSet.notMem_empty _ (ht.small h)).elim
  refine ⟨q, hsP.trans (hsr.trans (hi.below j)), hq, fun G hG hqG ↦
    ⟨MeasuredModel.goodR_of_goodAt' h.model.model hpow hPN hTN hT hRN hg.trace hq hgood hG hqG,
      fun e he m hmn p hpG a ha ↦ ?_⟩⟩
  obtain ⟨t, -, htp, htq⟩ := hG.directed hpG hqG
  rcases Nat.lt_or_ge m j with hmj | hmj
  · rw [hΓ.unique (hΓ.down htp ha) (hΓ.down (htq.trans (hsP.trans hsr)) (hi.decides j e he m hmj))]
    exact hf e he m hmn
  obtain ⟨a, rfl⟩ := mem_valueTests_A.mp (hΓ.mem ha).2.2
  rw [mem_valueTests_bad]
  obtain ⟨k, hk⟩ := hsd m
  have htC : t ∈ D.conds V.carrier T Y := htq.mem_left
  have htc := ((mem_conds_of_valid h.sub h.valid).mp htC).2
  obtain ⟨v, hv, -, hvl⟩ := htc.tree.exists_above htc.ne (n := k)
    (by rw [lh_empty]; exact Nat.zero_le _)
  have hvq := (hle.mp htq).2.2 hv
  have hvs := hqs hvq
  obtain ⟨u, rfl⟩ := exists_node (((mem_conds_of_valid h.sub h.valid).mp hs).2.sub.trans
    (fun x hx ↦ full_sub hx) hvs)
  obtain ⟨x, -, hx⟩ := hk _ hvs hvl
  have hcs := cone_mem_conds h.sub h.valid hs hvs
  have hct := cone_mem_conds h.sub h.valid htC hv
  obtain ⟨ts, hts, rfl⟩ := (mem_combRow (P := P) hcs).mp hx
  have hb := hdec u m (comb ts) hvq (.inr ⟨hmj, hvs, hx⟩)
  have he' : ts[e]? = some (ts[e]'(hts.1 ▸ he)) := List.getElem?_eq_getElem _
  have h1 := hΓ.down (hle.mpr ⟨hct, hcs, fun z hz ↦ mem_cone.mpr
    ⟨hqs ((hle.mp htq).2.2 (mem_cone.mp hz).1), (mem_cone.mp hz).2⟩⟩) (hts.2 e _ he')
  have h2 := hΓ.down ((hle.mpr ⟨hct, htC, cone_sub⟩).trans htp) ha
  obtain rfl := encode_injective (zfNat_injective (hΓ.unique h2 h1))
  have hm := List.mem_of_getElem? he'
  exact fun h ↦ hb (h.mono (fun z hz ↦ List.mem_flatMap.mpr ⟨_, hm, hz⟩)
    fun z hz ↦ List.mem_flatMap.mpr ⟨_, hm, hz⟩)

end TopologyByExample.Forcing.MeasuredQSet
