/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Rates
public import TopologyByExample.Forcing.RandomKept.Construct
import all TopologyByExample.Forcing.RandomKept.Listing
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.RandomGuess.Translate
import TopologyByExample.Forcing.MeasuredModel.Ground
import TopologyByExample.Forcing.RandomGuess.Thread

/-!
# The one-step property of Laver forcing for tests with values

Let `a` be a point of the Cantor space and `S` a sequence of finite sets of natural numbers. We
prove that Laver forcing preserves good submodels for the system of tests given by `a` and `S`:
the point `a` avoids all small open sets and the sequence `S` catches almost all prescribed values
in the generic extensions of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight ProperIteration PPointLimit RandomGuess MeasuredQSet Encodable
open CreatureQSet

variable {M : CTM.{u}} {θ N O J z d : ZFSet.{u}} {a : ℕ → Bool} {S : ℕ → Set ℕ}

/-- The weakest condition of Laver forcing belongs to the submodel. -/
private theorem one_mem (hm : Model M.carrier θ N) (hQN : Has N (laverPoset M.carrier)) :
    (laverPoset M.carrier).one ∈ N := by
  have hP := hQN.carrier
  have hle := hQN.order
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  obtain ⟨F, hF, h⟩ := hm.pick (sep_mem_model hm hP (R := fun F ↦ ∀ p ∈ (laverPoset M.carrier).P,
    ZFSet.pair p F ∈ (laverPoset M.carrier).le) (by bdef hne)) ⟨(laverPoset M.carrier).one,
      ZFSet.mem_sep.mpr ⟨(laverPoset M.carrier).one_mem_P, (laverPoset M.carrier).le_one⟩⟩
  obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp h
  suffices he : (laverPoset M.carrier).one = F from he ▸ hF
  exact subset_antisymm (laverPoset_le_iff.mp (h2 _ (laverPoset M.carrier).one_mem_P)).2.2
    (laverPoset_le_iff.mp ((laverPoset M.carrier).le_one F h1)).2.2

/-- The dense sets of the submodel are enumerated in the ambient model. -/
private theorem exists_dense_enum {V : Set ZFSet.{u}} [TransitiveModel V] (hm : Model V θ N)
    (hP : laverP V ∈ N) : ∃ f ∈ V, IsFunction f ∧
      (∀ k : ℕ, apply f (zfNat k) ∈ N ∧ ZFSet.pair (zfNat k) (apply f (zfNat k)) ∈ f ∧
        (laverPoset V).IsDense (apply f (zfNat k)) ∧ apply f (zfNat k) ⊆ laverP V) ∧
      ∀ F ∈ N, F ⊆ laverP V → (laverPoset V).IsDense F → ∃ k : ℕ, apply f (zfNat k) = F := by
  have hNV := hm.elem.1
  have hPV := hm.trans hP
  have hle := (laverPoset V).le_mem
  let 𝒟 := ZFSet.sep (fun F ↦ F ⊆ laverP V ∧ ∀ p ∈ laverP V, ∃ q ∈ F,
    ZFSet.pair q p ∈ (laverPoset V).le) N
  have h𝒟 : 𝒟 ∈ V := sep_mem_of_definable (by zfdef) hNV
  have hPD : laverP V ∈ 𝒟 := ZFSet.mem_sep.mpr ⟨hP, fun _ h ↦ h, fun p hp ↦
    ⟨p, hp, show (laverPoset V).Le p p from .refl hp⟩⟩
  obtain ⟨f, hf, hff, hfs⟩ := ((isCountableIn_iff_empty_or_surj h𝒟).mp
    (isCountableIn_of_subset h𝒟 hNV ZFSet.sep_subset hm.elem.2.1)).resolve_left
      fun h0 ↦ ZFSet.notMem_empty _ (h0 ▸ hPD)
  have hfn := isFunction_of_isFunc hff
  have hfj (j : ℕ) : ZFSet.pair (zfNat j) (apply f (zfNat j)) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega j)
  refine ⟨f, hf, hfn, fun k ↦ ?_, fun F hF hFP hFd ↦ ?_⟩
  · obtain ⟨h1, h2, h3⟩ := ZFSet.mem_sep.mp (apply_mem_codomain hff (zfNat_mem_omega k))
    exact ⟨h1, hfj k, h3, h2⟩
  · obtain ⟨k, hk, h1⟩ := hfs F (ZFSet.mem_sep.mpr ⟨hF, hFP, hFd⟩)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, hfn.2 _ _ _ (hfj k) h1⟩

/-- **The first state.** -/
private theorem exists_first_state {V : Set ZFSet.{u}} [TransitiveModel V] {I : Info.{u}}
    {D D₀ W₀ r g : ZFSet.{u}} {Row : ℕ → ZFSet.{u}} {e₀ : ℕ → ℕ} {c : ℕ} {n : ℕ → ℕ}
    (h : LaverModel V θ N I) (hc : Caught (reals N) a S) (hR : Rows V e₀ D)
    (hnm : ∀ κ, nm V D κ ∈ N) (hL : IsList Row D) (hT : Table (laverPoset V) grid tests W₀ D₀)
    (hRow : ∀ e < c, Row e = rowOf V D₀ e) (hr : r ∈ N) (hg : g ∈ N)
    (hI : InterpretsR (valueTests V a S d) rates (laverPoset V) D₀ c r g)
    (hfree : ∀ e < c, (valueTests V a S d).Free g e (n e)) :
    ∃ v C x d', IsState V N D a S v C x d' ∧ (laverPoset V).Le C (apply r (zfNat 0)) ∧
      x.2.1 = firstRows c n := by
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hP := h.cond
  have hle := h.le
  have h𝒩 := h.arith.arithClosed
  have hrn := isFunction_of_isFunc hI.func
  have hrP (i : ℕ) := apply_mem_codomain hI.func (zfNat_mem_omega i)
  have hri (i : ℕ) : ZFSet.pair (zfNat i) (apply r (zfNat i)) ∈ r :=
    pair_apply_mem hrn ((dom_eq_of_isFunc hI.func).symm ▸ zfNat_mem_omega i)
  obtain ⟨X, t, d', h1, h2⟩ := h.exists_sequence (hnm (c + 1)) (down_nm hR _)
    (Ψ := fun i X ↦ ∃ Y ∈ laverP V, ZFSet.pair i Y ∈ r ∧ ZFSet.pair X Y ∈ (laverPoset V).le)
    (by bdef hne) fun i ↦ by
      obtain ⟨s, hs⟩ := (mem_laverP.mp (hrP i)).2.2.2
      exact ⟨_, hrP i, s, hs, fun X hX hXs ↦ ⟨X, .refl hX.mem_left, hXs, _, hrP i, hri i, hX⟩⟩
  have hXr (i : ℕ) : (laverPoset V).Le (X i) (apply r (zfNat i)) := by
    obtain ⟨-, -, -, ⟨Y, -, hY, h3⟩, -⟩ := h1 i
    obtain rfl := hrn.2 _ _ _ hY (hri i)
    exact h3
  -- the interpreted tests
  obtain ⟨b, hb, hbA⟩ := MeasuredModel.exists_double_values h.arith hg hI.value
  choose hb hbt using hb
  choose t' ht' using hbt
  obtain ⟨B, hB, hBi⟩ : ∃ B : (ℕ × ℕ) × ℕ → Prop, Ar (reals N) B ∧ ∀ i m k,
      b i m = k ↔ B ((i, m), k) := ⟨_, hbA, fun _ _ _ ↦ Iff.rfl⟩
  have hgA : Ar (reals N) fun p : (ℕ × ℕ) × Test ↦ t' p.1.1 p.1.2 = p.2 := by
    have : Ar (reals N) fun p : (ℕ × ℕ) × Test ↦ B (p.1, encode p.2) := by arith h𝒩 [hB]
    refine this.of_iff fun ⟨p, t⟩ ↦ ?_
    rw [← hBi, ← ht', encode_inj]
  obtain ⟨i, ε, σ, h3⟩ := exists_first_goodState (n := n) hR hc (fun i ↦ (h1 i).2.1)
    (fun i ↦ (h1 i).2.2.1) (fun i ↦ (h1 i).2.2.2.2) h2 hgA (fun i p hp e he m hmi ↦ by
      have h4 := hI.decides i e he m hmi
      rw [hb, ← ht'] at h4
      rw [hL, hRow e he, mem_rowOf hT]
      exact hT.down (hp.trans (hXr i)) h4) fun e he m hm hbad ↦ by
        have h4 := hfree e he m hm
        rw [hb, ← ht'] at h4
        exact h4 (mem_valueTests_bad.mpr hbad)
  obtain ⟨h4, h5, h6, -, h7⟩ := h1 i
  refine ⟨_, _, (ε, firstRows c n, σ), _, ⟨h5, h4, h6, ?_, ?_, h3⟩, (hXr i).trans (hI.below i), rfl⟩
  · simpa [firstRows] using h7
  · have : Ar (reals N) fun c : ℕ ↦ c ∈ tab (d' i) :=
      h2.comp h𝒩 (f := fun c ↦ (i, c)) (.pair (.const _) .id)
    simp only [Ar, decode_nat, Option.some.injEq, exists_eq_left'] at this
    exact this

/-- **The one-step property of Laver forcing** for a system of tests with values. -/
theorem oneStepR_laver (hTI : (valueTests M.carrier a S d).IsIn M.carrier)
    (hU : pointCode a S ∈ reals M.carrier)
    (hJ : MergesR (valueTests M.carrier a S d) rates O J)
    (hz : ∀ {θ N : ZFSet.{u}}, Model M.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N) :
    OneStepR M (valueTests M.carrier a S d) rates (laverPoset M.carrier) z := by
  intro θ N W D₀ r g c n hθ hθr hθ1 hpow hNe hP hl hzN hT hR hG hD₀ hW hTab hRt hr hg hI hfree
  have hm : Model M.carrier θ N := ⟨hθ, hθr, hθ1, hNe⟩
  have hQN : Has N (laverPoset M.carrier) := ⟨hP, hl⟩
  obtain ⟨hprim, hO, hJN⟩ := hz hm hzN
  have hmA : ArithModel M.carrier θ N := ⟨hm, hprim⟩
  obtain ⟨I, h⟩ := exists_laverModel hmA hP hl
  obtain ⟨D, hDM, Row, e₀, hL, hRow, hRow₀, hRow₁⟩ := h.exists_list hT.A hR hD₀ hTab hRt c
  have hRows : Rows M.carrier e₀ D := hL.rows fun e ↦ (hRow e).2
  have hnm := h.nm_mem hL (fun e ↦ (hRow e).1) hRows.unique
  have hc : Caught (reals N) a S :=
    ⟨hmA.arithClosed, randomOver_of_good hmA hT hG, catches_of_good hmA hT hG⟩
  obtain ⟨f, hf, hfn, hfk, hfs⟩ := exists_dense_enum hm h.cond
  obtain ⟨v₀, C₀, x₀, d₀, h₀, hC₀, hx₀⟩ := exists_first_state h hc hRows hnm hL hTab hRow₀ hr hg hI
    hfree
  obtain ⟨q, hq, hrun⟩ := h.exists_track hDM hRows hnm hU hc hf hfn
    (fun k ↦ ⟨(hfk k).1, (hfk k).2.1, (hfk k).2.2.1⟩) h₀
  have hlen : x₀.2.1.length = c := by simp [hx₀, firstRows]
  have hgen : IsNGenericIn M.carrier (laverPoset M.carrier) N q := by
    refine isNGeneric_of_generic hm hQN hq.mem_left fun G hGg hqG X hX hXd ↦ ?_
    have hne : ∃ a, a ∈ N := ⟨_, hP⟩
    obtain ⟨v, C, x, d', -, ht⟩ := hrun G hGg hqG
    obtain ⟨k, hk⟩ := hfs _ (sep_mem_model hm hX (R := fun y ↦ y ∈ (laverPoset M.carrier).P)
      (by bdef hne)) (fun y hy ↦ (ZFSet.mem_sep.mp hy).2) fun p hp ↦ by
        obtain ⟨y, hy, hyp⟩ := hXd p hp
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hyp.mem_left⟩, hyp⟩
    obtain ⟨y, hyG, hy⟩ := ht.meets hNe.1 hGg (hm.trans (hfk k).1) (hfk k).2.2.2
    obtain ⟨hyk, hyN⟩ := ZFSet.mem_inter.mp hy
    rw [hk] at hyk
    exact ⟨y, hyN, hyG, y, (ZFSet.mem_sep.mp hyk).1, .refl (hGg.subset hyG)⟩
  have hgood : GoodAt (valueTests M.carrier a S d) rates (laverPoset M.carrier) N q := by
    refine goodAt_of_generic hm hQN hT hTI hR hO hJN hJ (fun G hGg hqG ρ hρ K hK hKt ↦ ?_)
      fun G hGg hqG K hK hKt k ↦ ?_
    · obtain ⟨v, C, x, d', hx, ht⟩ := hrun G hGg hqG
      obtain ⟨e, he, rfl⟩ := hRow₁ ρ hρ K hK hKt
      obtain ⟨k, n', hk⟩ := ht.exists_row (e := e) (by rw [hx, hlen]; exact he)
      refine ⟨n', fun m hm w hw b hb hbad ↦ ?_⟩
      obtain ⟨t, rfl⟩ := mem_tests.mp (hKt.mem hb).2.2
      exact ht.not_bad hDM hRows hGg hk hm hw ((hL _ _ _ _).mpr hb) (mem_valueTests_bad.mp hbad)
    · obtain ⟨w, b, -, hb⟩ := hKt.dense q hq.mem_left _ (zfNat_mem_omega 0)
      exact (ZFSet.notMem_empty _ (hKt.mem hb).2.2).elim
  refine ⟨q, hq.trans hC₀, hgen, fun G hGg hqG ↦ ⟨goodR_of_goodAt hm hpow hQN
    (one_mem hm hQN) hT hTI hR hG.trace hgen hgood hGg hqG, fun e he m hm p hp b hb hbad ↦ ?_⟩⟩
  obtain ⟨v, C, x, d', hx, ht⟩ := hrun G hGg hqG
  obtain ⟨t, rfl⟩ := mem_tests.mp (hTab.mem hb).2.2
  refine ht.not_bad hDM hRows hGg (k := 0) (e := e) (n := n e) ?_ hm hp ((hL _ _ _ _).mpr ?_)
    (mem_valueTests_bad.mp hbad)
  · rw [hx, hx₀]
    exact firstRows_get.mpr ⟨he, rfl⟩
  · rw [hRow₀ e he]
    exact (mem_rowOf hTab).mpr hb

end TopologyByExample.Forcing.RandomKept
