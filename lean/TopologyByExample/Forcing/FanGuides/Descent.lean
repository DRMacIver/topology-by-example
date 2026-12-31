/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Local
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading a descending sequence along the guide

For the trivial lower forcing, the refinement step does not require a further fusion of the
lower conditions. Iterate it inside the model by dependent choice, recording only the upper
conditions and their tables. We keep the range of conditions as a set in the model, for use
in finding a lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open RandomGuess (Table Has Proj TableR tableR_iff)
open PartitionPromise (Widths Guide)

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {b v : ℕ → ZFSet.{u}}
  {A B Bd D E K N O W Y e p x θ : ZFSet.{u}}

/-- The result of the refinements at the trivial projection, before taking a lower bound. -/
structure Descent (Q : ForcingPoset M.carrier) (A B W N : ZFSet.{u}) (b v : ℕ → ZFSet.{u})
    (e : ZFSet.{u}) (s D : ℕ → ZFSet.{u}) : Prop where
  range : ∃ R ∈ M.carrier, ∀ r, r ∈ R ↔ ∃ i, r = s i
  cond : ∀ i, s i ∈ Q.P
  inside : ∀ i, s i ∈ N
  le : ∀ i, Q.Le (s (i + 1)) (s i)
  table : ∀ i, ∃ m : ℕ, Tab A B W Q (zfNat m) (D i)
  mem : ∀ i, D i ∈ N
  step : ∀ i, Refines Q A B W N b v e i (D i) (s (i + 1)) (D (i + 1))

namespace Descent

/-- Labels with a single covered interpretation over the lower forcing. -/
private noncomputable def states (P Q : ForcingPoset M.carrier) (A B O Bd N : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ N, ∃ J ∈ N, ∃ D ∈ N, ∃ E ∈ N, x = lab p J D E E ∧
    TableR P.P P.le (finSeqs A) B J E ∧
    ReadsR (finSeqs A) B P.P P.le Q.P Q.le ∅ E D (restrict p ∅) p ∧ FreeV P Bd E ∅)
    (labels Q (finSeqs A) B O N)

private theorem states_mem (hA : A ∈ M.carrier) (hB : B ∈ M.carrier)
    (hO : O ∈ M.carrier) (hBd : Bd ∈ M.carrier) (hN : N ∈ M.carrier) :
    states P Q A B O Bd N ∈ M.carrier := by
  have hS := finSeqs_mem_of_mem hA
  have hp := P.P_mem
  have hl := P.le_mem
  have hq := Q.P_mem
  have hj := Q.le_mem
  have hle := definable_le P
  unfold states lab TableR ReadsR FreeV
  exact sep_mem_of_definable (by zfdef [hle]) (labels_mem hS hB hO hN)

private theorem mem_states (hC : Codes M.carrier A B W b v O Y Bd) (hm : Model M.carrier θ N)
    (hIn : InN N A B K W) {m : ℕ} (hp : p ∈ Q.P) (hpN : p ∈ N) (hD : D ∈ N)
    (ht : Tab A B W Q (zfNat m) D) (hE : E ∈ N) (hEt : Tab A B W P (zfNat m) E)
    (hr : Reads A B P Q ∅ E D (restrict p ∅) p) (hf : Free P b v E ∅) :
    lab p (slice A B W (zfNat m)) D E E ∈ states P Q A B O Bd N :=
  ZFSet.mem_sep.mpr ⟨mem_labels hC hm hIn hpN hp hD ht hE hE, p, hpN, _,
    slice_in hm hIn (nat_in hm hpN m), D, hD, E, hE, rfl, tableR_iff.mpr hEt, hr,
    (freeV_iff hC hEt).mpr hf⟩

private theorem of_mem (hC : Codes M.carrier A B W b v O Y Bd)
    (h : x ∈ states P Q A B O Bd N) :
    ∃ p ∈ N, ∃ D ∈ N, ∃ E ∈ N, ∃ m : ℕ, x = lab p (slice A B W (zfNat m)) D E E ∧
      p ∈ Q.P ∧ Tab A B W Q (zfNat m) D ∧ Tab A B W P (zfNat m) E ∧
      Reads A B P Q ∅ E D (restrict p ∅) p ∧ Free P b v E ∅ := by
  obtain ⟨h, p, hp, J, -, D, hD, E, hE, rfl, ht, hr, hf⟩ := ZFSet.mem_sep.mp h
  obtain ⟨_, -, _, -, _, -, _, -, _, -, he, h1, ⟨m, h2⟩, h3⟩ := exists_of_mem_labels hC h
  obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
  subst J
  exact ⟨_, hp, _, hD, _, hE, m, rfl, h1, h3, tableR_iff.mp ht, hr,
    (freeV_iff hC (tableR_iff.mp ht)).mp hf⟩

/-- Both the condition and the table are refined. -/
private def stepR (Q : ForcingPoset M.carrier) (A B O Y Bd N e i x y : ZFSet.{u}) : Prop :=
  Ref Q (finSeqs A) B O Y Bd N e i y x ∧
    ∃ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧ (∃ u ∈ M.carrier, x = ZFSet.pair p u) ∧
      ∃ v ∈ M.carrier, y = ZFSet.pair q v

private theorem definable_stepR (hA : A ∈ M.carrier) (hB : B ∈ M.carrier)
    (hC : Codes M.carrier A B W b v O Y Bd) (hN : N ∈ M.carrier) (he : e ∈ M.carrier) :
    Definable3 M.carrier (stepR Q A B O Y Bd N e) := by
  have h := definable_ref (R := Q) (finSeqs_mem_of_mem hA) hB hC.widths_mem hC.path_mem
    hC.bad_mem hN he
  have hP := Q.P_mem
  unfold stepR
  zfdef [h, definable_le Q]

private theorem init (hm : Model M.carrier θ N) (hIn : InN N A B K W)
    (hp : p ∈ N) (hD : D ∈ N) (hE : E ∈ N) (m : ℕ) :
    InM M p (slice A B W (zfNat m)) D E E :=
  ⟨hm.trans hp, hm.trans (slice_in hm hIn (nat_in hm hp m)), hm.trans hD, hm.trans hE,
    hm.trans hE⟩

private theorem tail {s J D F E : ZFSet.{u}} (h : InM M s J D F E) :
    ∃ u ∈ M.carrier, lab s J D F E = ZFSet.pair s u :=
  ⟨_, pair_mem h.J (pair_mem h.D (pair_mem h.F h.E)), rfl⟩

/-- Perform all refinements inside the ground model. -/
theorem exists_descent (hW : Widths M.carrier A B K W) (hm : Model M.carrier θ N)
    (hIn : InN N A B K W) (hP : Has N P) (hQ : Has N Q) (h0 : ∀ r ∈ P.P, r = ∅)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hpr : Proj P Q ∅)
    (g : Guide M.carrier N A W b v) (hprop : IsProperIn M.carrier P) (he : e ∈ M.carrier)
    (hen : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) e) {m : ℕ}
    (hp : p ∈ Q.P) (hpN : p ∈ N) (hD : D ∈ N) (hDt : Tab A B W Q (zfNat m) D)
    (hE : E ∈ N) (hEt : Tab A B W P (zfNat m) E)
    (hr : Reads A B P Q ∅ E D (restrict p ∅) p) (hf : Free P b v E ∅) :
    ∃ s D' : ℕ → ZFSet.{u}, s 0 = p ∧ D' 0 = D ∧ Descent Q A B W N b v e s D' := by
  obtain ⟨O, Y, Bd, hC⟩ := exists_codes hW g
  have hN := hm.elem.1
  have hzN : (∅ : ZFSet.{u}) ∈ N := nat_in hm hpN 0
  have hz : (∅ : ZFSet.{u}) ∈ P.P := h0 _ P.one_mem_P ▸ P.one_mem_P
  have hzG := goodAt_zero h0 hm hW hIn g (q := ∅)
  have hgen := RandomGuess.isNGeneric_of_generic hm hP hz
    fun G hG hr X hX hd ↦ (hzG G hG hr).meets_dense hm hP hIn.seqs hX hd
  have st := states_mem (P := P) (Q := Q) hW.base hW.values hC.widths_mem hC.bad_mem hN
  have st0 := mem_states hC hm hIn hp hpN hD hDt hE hEt hr hf
  have step := definable_stepR (Q := Q) hW.base hW.values hC hN he
  obtain ⟨f, hfm, hff, hstart, hnext⟩ := exists_sequence_of_definable st st0 step
    fun i hi x hx ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨s, hs, D, hD, E, hE, m, rfl, hsQ, hDt, hEt, hr, hf⟩ := of_mem hC hx
      obtain ⟨c, hc, j, hj, hcj⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hen.1 hi)
      have hce : ZFSet.pair (zfNat i) (ZFSet.pair c j) ∈ e := hcj ▸
        pair_apply_mem (isFunction_of_isFunc hen.1) ((dom_eq_of_isFunc hen.1).symm ▸ hi)
      have hle := P.le_refl _ hz
      obtain ⟨a, ha, s', hs', h1, -, m', D', hD', E', hE', h2, h3, h4, h5, h6, h7, h8⟩ :=
        push hW hm hpow hIn hP hQ hzN (h0 _ P.one_mem_P ▸ hzN) hpr g
          (fun _ hG ↦ proper_preserves_aleph1 M P hprop hG) hgen hzG hEt hE hDt hD hsQ hs hr
          hle (by rw [restrict_empty_right]; exact hle) hf hc i
      have hI := init hm hIn hs hD hE m
      have hI' := init hm hIn hs' hD' hE' m'
      exact ⟨_, mem_states hC hm hIn h1.mem_left hs' hD' h2 hE' h3 h4 (h0 _ ha.mem_left ▸ h5),
        (ref_iff hC g hN hI hI' h2).mpr ⟨h6, h7, c, hc, ⟨j, hj, hce⟩, h8⟩,
        _, hsQ, _, h1.mem_left, h1, tail hI, tail hI'⟩
  choose s hs D' hD' E' hE' m' hl hsQ ht _ _ _ using
    fun i : ℕ ↦ of_mem hC (apply_mem_codomain hff (zfNat_mem_omega i))
  have hstep (i : ℕ) := hnext _ (zfNat_mem_omega i)
  have hrel (i : ℕ) :
      Q.Le (s (i + 1)) (s i) ∧ Refines Q A B W N b v e i (D' i) (s (i + 1)) (D' (i + 1)) := by
    have h := hstep i
    change stepR Q A B O Y Bd N e (zfNat i) (apply f (zfNat i)) (apply f (zfNat (i + 1))) at h
    rw [hl i, hl (i + 1)] at h
    obtain ⟨href, _, -, _, -, hle, ⟨_, -, h1⟩, _, -, h2⟩ := h
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h2
    have hI (n : ℕ) := init hm hIn (hs n) (hD' n) (hE' n) (m' n)
    exact ⟨hle, (ref_iff hC g hN (hI i) (hI (i + 1)) (ht _)).mp href⟩
  have hinit := lab_inj.mp ((hl 0).symm.trans hstart)
  refine ⟨s, D', hinit.1, hinit.2.2.1, ⟨_, dom_mem (ran_mem hfm), fun r ↦ ?_⟩, hsQ, hs,
    fun i ↦ (hrel i).1, fun i ↦ ⟨m' i, ht i⟩, hD', fun i ↦ (hrel i).2⟩
  rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨k, hk⟩ := mem_ran.mp hy
    have hz := (ZFSet.pair_mem_prod.mp (hff.1 hk)).1
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hz
    exact ⟨i, (ZFSet.pair_inj.mp
      ((apply_eq_of_mem (isFunction_of_isFunc hff) hk).symm.trans (hl i))).1⟩
  · rintro ⟨i, rfl⟩
    have hx := pair_apply_mem_of_isFunc hff (zfNat_mem_omega i)
    rw [hl i] at hx
    exact ⟨_, mem_ran.mpr ⟨_, hx⟩⟩

end Descent

end TopologyByExample.Forcing.FanIteration
