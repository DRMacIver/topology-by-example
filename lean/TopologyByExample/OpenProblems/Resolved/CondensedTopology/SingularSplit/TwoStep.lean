/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Absorb
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Forces.Semantic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Simultaneous decisions along the orbit at a successor

A comparison of two names in the second order which holds along an entire
tail of translates can be forced on a single condition of the first order.
Taking a further common extension there gives a bound in the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Successor

open Forcing Forcing.TransitiveModel Filter

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (A : Symmetries P)
  (Q : ForcedPosetData M P) {G : Set ZFSet.{u}} {p q σ τ : ZFSet.{u}}

theorem simultaneous (hG : IsGeneric P G) (hσ : σ ∈ M.carrier) (hs : IsName P.P σ)
    (hτ : τ ∈ M.carrier) (ht : IsName P.P τ)
    (h : ∀ᶠ n in atTop, (Q.eval hG).Le (val G τ) (A.orbit G σ n)) :
    ∃ r ∈ G, ∀ᶠ n in atTop, ForcesMem P r (opairName P.one τ ((A.move n).autName σ)) Q.qLe := by
  obtain ⟨k, hk⟩ := eventually_atTop.1 h
  have hm := A.mem
  have ho := P.one_mem
  have hL := Q.Q_le_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hkm := trans hw (zfNat_mem_omega k)
  have hP := P.P_mem
  let R (j r : ZFSet.{u}) := ∃ μ ∈ M.carrier, Translate.Rel P (apply A.code j) σ μ ∧
    ∃ t ∈ M.carrier, t = opairName P.one τ μ ∧ ForcesMem P r t Q.qLe
  have hd : Definable2 M.carrier R := by
    unfold R
    zfdef [Translate.def_rel P, definable3_opairName ho, definable3_forcesMem P]
  let D (r : ZFSet.{u}) := (∀ j ∈ ZFSet.omega, zfNat k ∈ j → R j r) ∨
    ∃ j ∈ ZFSet.omega, zfNat k ∈ j ∧ ∀ s ∈ P.P, P.Le s r → ¬ R j s
  have hd' : Definable1 M.carrier D := by unfold D; zfdef [hd, definable_le P]
  have iffR (n r) : R (zfNat n) r ↔
      ForcesMem P r (opairName P.one τ ((A.move n).autName σ)) Q.qLe := by
    unfold R
    rw [A.at_nat]
    constructor
    · rintro ⟨μ, hμ, he, t, _, rfl, hf⟩
      have h' := Translate.unique (A.move n).toCompleteEmbedding hσ hμ he
      rw [h'] at hf
      exact hf
    intro hf
    have hμ := (A.move n).autName_mem hσ
    exact ⟨_, hμ, Translate.exists_rel (A.move n).toCompleteEmbedding hσ,
      _, opairName_mem ho hτ hμ, rfl, hf⟩
  obtain ⟨r, hr, hd, _⟩ := hG.meets_definable_denseBelow hG.one_mem hd' (by
    intro v hv _
    by_cases he : ∀ j ∈ ZFSet.omega, zfNat k ∈ j → R j v
    · exact ⟨v, hv, .refl hv, Or.inl he⟩
    push Not at he
    obtain ⟨j, hj, hjk, he⟩ := he
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hj
    suffices hu : ∃ w ∈ P.P, P.Le w v ∧ ∀ s ∈ P.P, P.Le s w → ¬ R (zfNat n) s by
      obtain ⟨w, hw, hwv, hu⟩ := hu
      exact ⟨w, hw, hwv, Or.inr ⟨_, hj, hjk, hu⟩⟩
    by_contra! h
    exact he ((iffR _ _).2 (ForcesMem.of_dense hv fun s hs hsv ↦ by
      obtain ⟨t, ht, hts, htr⟩ := h s hs hsv
      exact ⟨t, ht, hts, (iffR _ _).1 htr⟩)))
  rcases hd with hd | ⟨j, hj, hjk, hneg⟩
  · refine ⟨r, hr, ?_⟩
    filter_upwards [eventually_gt_atTop k] with n hn
    exact (iffR _ _).1 (hd _ (zfNat_mem_omega n) (zfNat_mem_iff.2 hn))
  obtain ⟨n, rfl⟩ := mem_omega_iff.1 hj
  have hv := hk n (zfNat_mem_iff.1 hjk).le
  change ZFSet.pair (val G τ) (val G ((A.move n).autName σ)) ∈ (Q.eval hG).le at hv
  rw [Q.eval_le hG, ← val_opairName hG.one_mem] at hv
  obtain ⟨s, hs, hf⟩ := (truth_mem hG (opairName_mem ho hτ ((A.move n).autName_mem hσ)) hL
    (isName_opairName P.one_mem_P ht ((A.move n).isName_autName hs)) Q.Q_le_name).1 hv
  obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
  exact (hneg t (hG.subset ht) htr ((iffR _ _).2 (hf.mono hts))).elim

theorem representative (hG : IsGeneric P G) {y : ZFSet.{u}} (hy : y ∈ (Q.eval hG).P) :
    ∃ τ ∈ Q.B, val G τ = y := by
  obtain ⟨μ, hμ, hm, rfl⟩ := trans (Q.eval hG).P_mem hy
  rw [Q.eval_P hG] at hy
  obtain ⟨p, hp, hf⟩ := (truth_mem hG hμ Q.Q_P_mem hm Q.Q_P_name).1 hy
  obtain ⟨τ, ht, he⟩ := Q.B_full p (hG.subset hp) μ hμ hm hf
  exact ⟨τ, ht, (truth_eq hG (trans Q.B_mem ht) hμ (Q.B_names _ ht) hm).2 ⟨p, hp, he⟩⟩

theorem force_below (hG : IsGeneric P G) (hp : p ∈ G)
    (hσ : σ ∈ Q.B) (hτ : τ ∈ Q.B) (h : (Q.eval hG).Le (val G τ) (val G σ)) :
    ForcesMem P p σ Q.qP →
      ∃ q ∈ G, (twoStepPoset M P Q).Le (ZFSet.pair q τ) (ZFSet.pair p σ) := by
  intro he
  have hm := trans Q.B_mem hτ
  have hn := Q.B_names _ hτ
  have ht := h.mem_left
  rw [Q.eval_P hG] at ht
  obtain ⟨r, hr, hf⟩ := (truth_mem hG hm Q.Q_P_mem hn Q.Q_P_name).1 ht
  change ZFSet.pair (val G τ) (val G σ) ∈ (Q.eval hG).le at h
  rw [Q.eval_le hG, ← val_opairName hG.one_mem] at h
  obtain ⟨s, hs, hk⟩ := (truth_mem hG (opairName_mem P.one_mem hm (trans Q.B_mem hσ))
    Q.Q_le_mem (isName_opairName P.one_mem_P hn (Q.B_names _ hσ)) Q.Q_le_name).1 h
  obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
  obtain ⟨q, hq, hqp, hqt⟩ := hG.directed hp ht
  exact ⟨q, hq, twoStepPoset_le_iff.2
    ⟨mem_twoStepP.2 ⟨hG.subset hq, hτ, hf.mono (hqt.trans htr)⟩,
      mem_twoStepP.2 ⟨hG.subset hp, hσ, he⟩, hqp, hk.mono (hqt.trans hts)⟩⟩

/-- A common lower bound in the actual two-step order. The first factor
must already have this property, and the second must absorb the orbit
of each of its condition names after evaluation. -/
theorem lower (h : ∀ G, ∀ hG : IsGeneric P G, Absorbs A G (Q.eval hG))
    (hp : ZFSet.pair p σ ∈ twoStepP M P Q)
    (hm : ∀ n, ZFSet.pair (apply (A.move n).fn p) ((A.move n).autName σ) ∈ twoStepP M P Q) :
    ∃ q, (twoStepPoset M P Q).Le q (ZFSet.pair p σ) ∧
      ∀ᶠ n in atTop, (twoStepPoset M P Q).Le q
        (ZFSet.pair (apply (A.move n).fn p) ((A.move n).autName σ)) := by
  obtain ⟨hpp, hb, hf⟩ := mem_twoStepP.1 hp
  obtain ⟨G, hG, hpg⟩ := exists_generic M P hpp
  have hs := trans Q.B_mem hb
  have hn := Q.B_names _ hb
  have hv : val G σ ∈ (Q.eval hG).P := by
    rw [Q.eval_P hG]
    exact (truth_mem hG hs Q.Q_P_mem hn Q.Q_P_name).2 ⟨p, hpg, hf⟩
  have ht : ∀ᶠ n in atTop, A.orbit G σ n ∈ (Q.eval hG).P := by
    filter_upwards [A.eventually_mem hG hpg] with n hu
    rw [Q.eval_P hG]
    exact (truth_mem hG ((A.move n).autName_mem hs) Q.Q_P_mem
      ((A.move n).isName_autName hn) Q.Q_P_name).2 ⟨_, hu, (mem_twoStepP.1 (hm n)).2.2⟩
  obtain ⟨y, hy, hyt⟩ := h G hG σ hs hn hv ht
  obtain ⟨τ, hτ, rfl⟩ := representative Q hG hy.mem_left
  obtain ⟨r, hr, hl⟩ := force_below Q hG hpg hb hτ hy hf
  obtain ⟨s, hs, hu⟩ := simultaneous A Q hG hs hn (trans Q.B_mem hτ) (Q.B_names _ hτ) hyt
  obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
  obtain ⟨u, hut, he⟩ := A.lower _ (hG.subset ht)
  have hur := hut.trans htr
  obtain ⟨hrτ, _, hrp, hτo⟩ := twoStepPoset_le_iff.1 hl
  have huτ : ZFSet.pair u τ ∈ twoStepP M P Q := mem_twoStepP.2
    ⟨hut.mem_left, hτ, (mem_twoStepP.1 hrτ).2.2.mono hur⟩
  refine ⟨ZFSet.pair u τ, twoStepPoset_le_iff.2
    ⟨huτ, hp, hur.trans hrp, hτo.mono hur⟩, ?_⟩
  filter_upwards [he, hu] with n h1 h2
  have htp := htr.trans hrp
  exact twoStepPoset_le_iff.2 ⟨huτ, hm n,
    h1.trans (((A.move n).le_iff _ htp.mem_left _ hpp).1 htp), h2.mono (hut.trans hts)⟩

assert_standard_axioms lower

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Successor
