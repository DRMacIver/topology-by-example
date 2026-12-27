/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointFar.Usable
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# Shrinking usable sets

Let `O` be usable for a countable elementary submodel `K`. The ultrafilters of the indices form a
countable directed family, so by assumption there is an ultrafilter `z` in `Z` such that each member
of `z` belongs to some ultrafilter of each index. The ultrafilter `z` contains the first `δ` sets of
the sequence, where `δ = K ∩ ω₁`.

* If a promise has a bound below `δ`, then `z` is around uncountably many of its sets. We apply the
  theorem on countable families of positive sets, where a set is positive if it belongs to some
  ultrafilter of each index. This gives a usable subset `O ∩ G` and an index such that uncountably
  many sets of the promise belong to all ultrafilters of this index.
* Some member of `z` is far from a set almost containing a member of the sequence. So there is a
  usable subset `O ∩ G` such that `G` is far from this set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {K O Q f z β θ : ZFSet.{u}} {σ : ZFSet.{u} → ZFSet.{u}}

/-- Each member of `z` belongs to some ultrafilter of each index. -/
def IsLimit (V : Set ZFSet.{u}) [TransitiveModel V] (E k B K O z : ZFSet.{u}) : Prop :=
  ∀ F ∈ z, ∀ t ∈ indices V E K, ∃ y, IsPoint V E k B K O t y ∧ In k y F

/-- There is an index. -/
theorem ParModel.exists_index (hK : ParModel V θ K E k B) (hE : ∃ R, R ∈ E) :
    ∃ t, t ∈ indices V E K := by
  obtain ⟨R, hRK, hR⟩ := hK.pick hK.rels hE
  have h0 := hK.countable_subset (hK.omega_mem hRK) isCountableIn_omega ZFSet.omega_zero
  exact ⟨_, mem_indices.mpr ⟨ZFSet.omega_zero, h0, hRK, isCountableIn_empty,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, hR⟩⟩

/-- For `β < δ` there is an index all of whose ultrafilters contain the set with number `β`. -/
theorem ParModel.exists_index_seq (hK : ParModel V θ K E k B) (hE : ∃ R, R ∈ E)
    (hβ : β ∈ Model.height V K) :
    ∃ t ∈ indices V E K, ∀ O y, IsPoint V E k B K O t y → In k y (apply B β) := by
  obtain ⟨R, hRK, hR⟩ := hK.pick hK.rels hE
  have hM := hK.toModel
  obtain ⟨hβK, hβ1⟩ := ZFSet.mem_inter.mp hβ
  have h1 := hM.aleph1 hRK
  have h0 := hM.countable_subset (hM.omega_mem hRK) isCountableIn_omega ZFSet.omega_zero
  have hs {x} (hx : x ∈ K) : ({x} : ZFSet.{u}) ∈ K := hM.finite_mem hx
    ((Set.finite_singleton x).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hx
  let d := ZFSet.prod E (ZFSet.prod (aleph1In V) {β})
  have hdK : d ∈ K := Model.prod_mem hM hK.rels (Model.prod_mem hM h1 (hs hβK))
  have hd : IsTask V E d := fun R hR γ hγ ↦ ⟨β, hβ1, ZFSet.pair_mem_prod.mpr ⟨hR,
    ZFSet.pair_mem_prod.mpr ⟨hγ, ZFSet.mem_singleton.mpr rfl⟩⟩⟩
  refine ⟨ZFSet.pair (insert ∅ ∅) (ZFSet.pair {d} R), mem_indices.mpr
    ⟨isLimitOrdinal_omega.2.2 _ ZFSet.omega_zero, hs hdK, hRK, isCountableIn_singleton
      (hM.trans hdK), fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hd, hR⟩, fun O y hy ↦ ?_⟩
  obtain ⟨-, e, he, R', hR', X, hX, r, hr, γ, hγ, α, hα, W, hW, ⟨-, -, hc, -⟩, ⟨h2, h3, -⟩, h4, -,
    hyB, -⟩ := hy
  simp only [fst_pair, snd_pair] at h2 h3
  obtain ⟨γ', -, -, -, h5⟩ := hc r hr γ (ZFSet.mem_inter.mp hγ).2 h4 ∅
    (h2 (ZFSet.mem_insert _ _)) α hα
  obtain ⟨β', hβ', h6⟩ := h5 d (h3 (ZFSet.mem_singleton.mpr rfl))
  obtain rfl := ZFSet.mem_singleton.mp
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp h6).2).2
  exact hyB _ hβ'

namespace JointSetting

variable (S : JointSetting V E Z k B) (hK : ParModel V θ K E k B)

include S

/-- An ultrafilter does not contain both a set and its complement. -/
theorem not_in_co {ξ F : ZFSet.{u}} (h : In k ξ F) (h' : In k ξ (co F)) : False := by
  obtain ⟨R, hR⟩ := S.rels_nonempty
  obtain ⟨n, hn, -⟩ := ((S.setting R hR).infinite (S.inter h h')).2 _ ZFSet.omega_zero
  exact (mem_co.mp (ZFSet.mem_inter.mp hn).2).2 (ZFSet.mem_inter.mp hn).1

include hK

/-- An ultrafilter in `Z` which is a limit of the ultrafilters of the indices contains the first
sets of the sequence. -/
theorem seq_mem_of_isLimit (hz : z ∈ Z) (h : IsLimit V E k B K O z)
    (hβ : β ∈ Model.height V K) : apply B β ∈ z := by
  refine (S.ults_ultra z hz _ (S.seq_reals (ZFSet.mem_inter.mp hβ).2)).resolve_right fun hn ↦ ?_
  obtain ⟨t, ht, h1⟩ := hK.exists_index_seq S.rels_nonempty hβ
  obtain ⟨y, hy, h2⟩ := h _ hn t ht
  exact S.not_in_co (h1 O y hy) h2

theorem omega_mem_of_isLimit (hz : z ∈ Z) (h : IsLimit V E k B K O z) : ZFSet.omega ∈ z := by
  refine (S.ults_ultra z hz _ omega_reals).resolve_right fun hn ↦ ?_
  obtain ⟨t, ht⟩ := hK.exists_index S.rels_nonempty
  obtain ⟨y, hy, h2⟩ := h _ hn t ht
  obtain ⟨R, hR⟩ := S.rels_nonempty
  obtain ⟨n, hn, -⟩ := ((S.setting R hR).infinite h2).2 _ ZFSet.omega_zero
  exact (mem_co.mp hn).2 (mem_co.mp hn).1

end JointSetting

namespace Tame

variable (S : Tame V E Z k B) (hK : ParModel V θ K E k B)

include S hK

/-- The ultrafilters of the indices of a usable set have a limit in `Z`. -/
theorem exists_isLimit (hOV : O ∈ V) (hO : Usable V E k B K O) :
    ∃ z ∈ Z, IsLimit V E k B K O z := by
  have hKV := hK.elem.1
  have hKc := hK.elem.2.1
  have hE := S.rels_mem
  have hT := indices_mem hE hKV
  have hδ1 := hK.height_mem
  have hδ := trans aleph1In_mem hδ1
  have hpt := definable_isPoint hE S.list_mem S.seq_mem hKV (.const hOV) (.var 0) (.var 1)
  set δ := Model.height V K
  have hd : Definable2 V fun t Y ↦ (∀ y ∈ Y, IsPoint V E k B K O t y) ∧
      ∀ y ∈ δ, IsPoint V E k B K O t y → y ∈ Y :=
    .and (.ball' (.var 1) (definable_isPoint hE S.list_mem S.seq_mem hKV (.const hOV) (.var 1)
      (.var 0))) (.ball' (.const hδ) (.imp (definable_isPoint hE S.list_mem S.seq_mem hKV
        (.const hOV) (.var 1) (.var 0)) (.mem' (.var 0) (.var 2))))
  obtain ⟨N, hN, hNc, hNm⟩ := NoNewReals.exists_countable_image hd hT
    (indices_countable hE hKV hKc) fun t ht ↦ ⟨ZFSet.sep (IsPoint V E k B K O t) δ,
      ⟨sep_mem_of_definable (definable_isPoint hE S.list_mem S.seq_mem hKV (.const hOV)
        (.const (trans hT ht)) (.var 0)) hδ, fun y hy ↦ (ZFSet.mem_sep.mp hy).2,
          fun y hy h ↦ ZFSet.mem_sep.mpr ⟨hy, h⟩⟩, fun Y hY ↦ ZFSet.ext fun y ↦ by
            rw [ZFSet.mem_sep]
            exact ⟨fun h ↦ ⟨(hY.2.1 y h).1, hY.2.1 y h⟩, fun h ↦ hY.2.2 y h.1 h.2⟩⟩
  have hNt {t} (ht : t ∈ indices V E K) : ∃ Y ∈ N, ∀ y, y ∈ Y ↔ IsPoint V E k B K O t y :=
    ⟨ZFSet.sep (IsPoint V E k B K O t) δ, (hNm _).mpr ⟨sep_mem_of_definable
      (definable_isPoint hE S.list_mem S.seq_mem hKV (.const hOV)
        (.const (trans hT ht)) (.var 0)) hδ, t, ht, fun y hy ↦ (ZFSet.mem_sep.mp hy).2,
          fun y hy h ↦ ZFSet.mem_sep.mpr ⟨hy, h⟩⟩, fun y ↦ by
            rw [ZFSet.mem_sep, and_iff_right_of_imp fun h ↦ h.1]⟩
  obtain ⟨t₀, ht₀⟩ := hK.exists_index S.rels_nonempty
  obtain ⟨z, hz, h⟩ := S.exists_limit N hN hNc (let ⟨Y, hY, _⟩ := hNt ht₀; ⟨Y, hY⟩) δ hδ1
    (fun Y hY ↦ by
      obtain ⟨-, t, ht, h1, h2⟩ := (hNm Y).mp hY
      obtain ⟨y, hy, h⟩ := hO t ht
      exact ⟨fun y hy ↦ (h1 y hy).1, y, h2 y hy h⟩) fun Y hY Y' hY' ↦ by
      obtain ⟨-, t, ht, h1, h2⟩ := (hNm Y).mp hY
      obtain ⟨-, t', ht', h1', h2'⟩ := (hNm Y').mp hY'
      obtain ⟨u, hu, h3, h4⟩ := hK.exists_above S.directed ht ht'
      obtain ⟨X, hX, hXm⟩ := hNt hu
      exact ⟨X, hX, fun y hy ↦ h2 y ((hXm y).mp hy).1 (((hXm y).mp hy).mono (fun _ h ↦ h) h3),
        fun y hy ↦ h2' y ((hXm y).mp hy).1 (((hXm y).mp hy).mono (fun _ h ↦ h) h4)⟩
  refine ⟨z, hz, fun F hF t ht ↦ ?_⟩
  obtain ⟨Y, hY, hYm⟩ := hNt ht
  obtain ⟨y, hy, hyF⟩ := h F hF Y hY
  exact ⟨y, (hYm y).mp hy, hyF⟩

/-- **Keeping a promise.** Below a usable set there are a usable set and an index such that
uncountably many sets of the promise belong to all ultrafilters of the index. -/
theorem exists_kept (hσ : Side V E k B K σ) (hOr : O ∈ realsIn V) (hO : Usable V E k B K O)
    (hQ : Q ∈ E) (hQK : Q ∈ K) (hfV : f ∈ V) (hβ : β ∈ Model.height V K)
    (hb : ∀ z ∈ Z, apply B β ∈ z → Often V (Around V (σ Q) z) f) :
    ∃ G ∈ realsIn V, Usable V E k B K (O ∩ G) ∧ ∃ t ∈ indices V E K,
      Often V (fun W ↦ ∀ y, IsPoint V E k B K (O ∩ G) t y → In k y W) f := by
  have hKV := hK.elem.1
  have hP := realsIn_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  have hE := S.rels_mem
  have hOV := trans hP hOr
  have hT := indices_mem hE hKV
  have hTc := indices_countable hE hKV hK.elem.2.1
  have hδ := trans h1 hK.height_mem
  have hkV := S.list_mem
  obtain ⟨z, hz, hlim⟩ := S.exists_isLimit hK hOV hO
  have hzV := trans S.ults_mem hz
  have hQ' := hσ.mem Q hQ hQK
  have T := S.setting _ hQ'
  have hoft := hb z hz (S.seq_mem_of_isLimit hK hz hlim hβ)
  have hpos {F} (hF : F ∈ z) := hlim F hF
  -- the sets which are not positive
  let J := ZFSet.sep (fun X ↦ ∃ t ∈ indices V E K, ∀ y ∈ Model.height V K,
    IsPoint V E k B K O t y → ¬ In k y X) (realsIn V)
  have hdJ : Definable1 V fun X ↦ ∃ t ∈ indices V E K, ∀ y ∈ Model.height V K,
      IsPoint V E k B K O t y → ¬ In k y X := .bex' (.const hT) (.ball' (.const hδ) (.imp
    (definable_isPoint hE hkV S.seq_mem hKV (.const hOV) (.var 1) (.var 0))
      (.not (.mem' (.pair (.var 0) (.var 2)) (.const hkV)))))
  have hJV : J ∈ V := sep_mem_of_definable hdJ hP
  have hJ {X} (hX : X ∈ realsIn V) (h : X ∉ J) : ∀ t ∈ indices V E K,
      ∃ y, IsPoint V E k B K O t y ∧ In k y X := fun t ht ↦ by
    by_contra! hno
    exact h (ZFSet.mem_sep.mpr ⟨hX, t, ht, fun y _ hy ↦ hno y hy⟩)
  have hJ0 : ∅ ∈ J := by
    obtain ⟨t, ht⟩ := hK.exists_index S.rels_nonempty
    refine ZFSet.mem_sep.mpr ⟨mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩, t, ht,
      fun y _ _ h ↦ ?_⟩
    obtain ⟨n, hn, -⟩ := (T.infinite h).2 _ ZFSet.omega_zero
    exact ZFSet.notMem_empty _ hn
  have hzJ : ∀ F ∈ z, F ∉ J := fun F hF h ↦ by
    obtain ⟨-, t, ht, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨y, hy, hyF⟩ := hlim F hF t ht
    exact h y hy.1 hy hyF
  have hco : co (ZFSet.omega : ZFSet.{u}) = ∅ :=
    (ZFSet.eq_empty _).mpr fun n hn ↦ (mem_co.mp hn).2 (mem_co.mp hn).1
  obtain ⟨C, hC, hCs, hCc, hCp, hdes⟩ := T.toFarRel.exists_family (S.no_free _ hQ') hJV hJ0 hzV hzJ
    (S.ults_inter z hz) omega_reals ⟨_, omega_reals, S.omega_mem_of_isLimit hK hz hlim,
      hco ▸ T.far_empty⟩
  -- one member of the family and one index are used often
  let H := ZFSet.sep (fun α ↦ ∃ W ∈ realsIn V, ZFSet.pair α W ∈ f ∧ Around V (σ Q) z W) (aleph1In V)
  have hH : H ∈ V := by
    have := definable_around T.toFarRel hzV
    exact sep_mem_of_definable (by zfdef [this]) h1
  let A (i ξ : ZFSet.{u}) : Prop := ∃ W ∈ realsIn V, ZFSet.pair ξ W ∈ f ∧ ∀ y ∈ Model.height V K,
    IsPoint V E k B K (O ∩ fst i) (snd i) y → In k y W
  have hA : Definable2 V A := .bex' (.const hP) (.and (.mem' (.pair (.var 2) (.var 0)) (.const hfV))
    (.ball' (.const hδ) (.imp (definable_isPoint hE hkV S.seq_mem hKV
      (.inter (.const hOV) (defTerm_fst (.var 2))) (defTerm_snd (.var 2)) (.var 0))
        (.mem' (.pair (.var 0) (.var 1)) (.const hkV)))))
  obtain ⟨i, hi, h⟩ := exists_unbounded_piece (I := ZFSet.prod C (indices V E K)) (A := H) (R := A)
    (prod_mem hC hT) (isCountableIn_prod hC hT hCc hTc) hH hA (fun γ hγ ↦ by
      obtain ⟨α, hα, W, hW, h, hi, h'⟩ := hoft γ hγ
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hα, W, hW, h, hi⟩, h'⟩) ZFSet.sep_subset fun ξ hξ ↦ by
      obtain ⟨-, W, hW, h, hi⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨G, hG, hs⟩ := hdes W hW hi
      obtain ⟨-, t, ht, hs⟩ := ZFSet.mem_sep.mp hs
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hG, ht⟩, W, hW, h, fun y hy hyp ↦ ?_⟩
      rw [fst_pair, snd_pair] at hyp
      have hyG := S.in_of_isPoint (inter_reals hOr (hCs hG)) hyp
      have hyG' := S.up hyG (hCs hG) (.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      exact (T.ultra (ZFSet.mem_inter.mp hy).2 hW).resolve_right fun hn ↦
        hs y hy (hyp.mono (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
          ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h⟩) (S.inter hyG' hn)
  obtain ⟨G, hG, t, ht, rfl⟩ := ZFSet.mem_prod.mp hi
  obtain ⟨F, hF, hGF, hFJ⟩ := (hCp G hG).1
  refine ⟨G, hCs hG, S.usable_inter hK hσ S.no_free hQ hQK (hCs hG) hF hGF (hJ hF hFJ), t, ht,
    fun γ hγ ↦ ?_⟩
  obtain ⟨ξ, hξ, ⟨W, hW, h, hs⟩, hγξ⟩ := h γ hγ
  rw [fst_pair, snd_pair] at hs
  exact ⟨ξ, ZFSet.sep_subset hξ, W, hW, h, fun y hy ↦ hs y hy.1 hy, hγξ⟩

/-- **Being apart.** Below a usable set there is a usable set which is far from a set almost
containing a member of the sequence. -/
theorem exists_usable_apart (hσ : Side V E k B K σ) (hOr : O ∈ realsIn V)
    (hO : Usable V E k B K O) (hQ : Q ∈ E) (hQK : Q ∈ K) :
    ∃ G ∈ realsIn V, Usable V E k B K (O ∩ G) ∧ ∃ b ∈ realsIn V, Far (σ Q) G b ∧
      ∃ γ ∈ aleph1In V, AlmostSubset (apply B γ) b := by
  obtain ⟨z, hz, hlim⟩ := S.exists_isLimit hK (trans realsIn_mem hOr) hO
  have hQ' := hσ.mem Q hQ hQK
  have T := (S.setting _ hQ').toFarRel
  obtain ⟨W, hWz, b, hb, hWb, γ, hγ, hs⟩ := S.exists_apart _ hQ' z hz
  have hW := S.ults_sub z hz hWz
  obtain ⟨D, hD, h1, h2⟩ := T.between hW hb hWb
  refine ⟨co D, co_mem hD, S.usable_inter hK hσ S.no_free hQ hQK (co_mem hD) hW ?_
    (hlim W hWz), b, hb, h2, γ, hγ, hs⟩
  rw [co_co (sub_omega hD)]
  exact T.symm hW hD h1

end Tame

end TopologyByExample.Forcing.FarRelationRows.Joint
