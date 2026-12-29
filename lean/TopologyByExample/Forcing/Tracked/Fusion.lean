/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.FusionStep
import TopologyByExample.Forcing.Model.Run
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Fusing the decisions into one condition

Visit every pair of a promise code and a desired basic set infinitely often.
The union of the supports, together with the promises kept during the run,
gives a condition making the chosen decisions simultaneously.

This file was written by Claude (Anthropic's AI model) and Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

open PPointLimit TreePoset PointSetting

namespace Fusion

variable {K θ O z A : ZFSet.{u}}

/-- One condition accepts decisions in the model meeting all the basic sets. -/
theorem exists_fused (B : Prepared V R k I) (hT : T.Good V)
    (hD : IsFamily B.setting.poset T.X D) (hq : q ∈ B.setting.poset.P)
    (hK : Model V θ K) (hqK : q ∈ K) (h0 : ∅ ∈ Model.height V K)
    (hA : A ∈ V) (hac : IsCountableIn V A) (hU : U ∈ A)
    (hh : ∀ b ∈ A, CanMeet B.setting T D q K b) :
    ∃ r, B.setting.poset.Le r q ∧ ∀ b ∈ A,
      ∃ v ∈ T.X, v ∈ K ∧ v ∈ b ∧ ZFSet.pair r v ∈ D := by
  let S := B.setting
  have hKV := hK.elem.1
  have hKc := hK.elem.2.1
  have h1 := aleph1In_mem (M := V)
  have hδ1 := hK.height_mem
  let δ := Model.height V K
  have hδV := trans h1 hδ1
  obtain ⟨W₀, hW₀, hW₀g, b₀, hb₀, hWb₀, γ₀, hγ₀, hγb₀⟩ := B.supplied δ hδ1
  obtain ⟨F, hFV, -, s, v, hran, hsA, hs0, hsR, hv⟩ := exists_run
    (states_mem S (trans S.conds_mem hq) hKV hδV)
    (mem_states.mpr ⟨hq, hW₀, hqK, .refl hq, hW₀g⟩) (prod_mem hKV hA)
    (isCountableIn_prod hKV hA hKc hac) (ZFSet.pair_mem_prod.mpr ⟨hqK, hU⟩)
    (definable_step S hT.x_mem hD.mem hKV) fun z hz x hx ↦ by
      obtain ⟨w, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact exists_step B hD hK h0 (hh b hb) hx
  -- the components of the run
  have hc (n) : ∃ p O, s n = ZFSet.pair p O ∧ p ∈ conds V R k I ∧ O ∈ realsIn V ∧ p ∈ K := by
    obtain ⟨p, hp, O, hO, he, hpK, -⟩ := ZFSet.mem_pairSep.mp (hsA n)
    exact ⟨p, O, he, hp, hO, hpK⟩
  choose P O hs hPc hOr hPK using hc
  have hstep (n) := hsR n
  simp only [Step, hs, fst_pair, snd_pair] at hstep
  obtain ⟨hP0, hO0⟩ := ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)
  have hle {m n : ℕ} (hmn : m ≤ n) : CondLe k I (P n) (P m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl
    | succ n _ ih => exact S.condLe_trans (hPc m) (hstep n).1.1 ih
  have hOs {m n : ℕ} (hmn : m ≤ n) : O n ⊆ O m := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ ih ((hstep n).1.2.1 h)
  have hnew {m n : ℕ} (hmn : m ≤ n) : ∀ η ∈ sup (P n), η ∉ sup (P m) → In k η (O m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h h' ↦ (h' h).elim
    | succ n hmn ih =>
      intro η hη hm
      by_cases hn : η ∈ sup (P n)
      · exact ih η hn hm
      · exact S.up ((hstep n).1.2.2 η hη hn) (hOr m) (hOs hmn)
  have hcm (n) := mem_conds (hPc n)
  have hcs (n) := (mem_ctbl h1).mp (hcm n).1
  have hcp (n) := (mem_ctbl S.proms_mem).mp (hcm n).2.2.1
  have hmod (n) := (pars_mem_model hK (hPc n) (hPK n)).2
  have hproK (n) : pro (P n) ⊆ K := hK.countable_subset (hmod n).2.2.2 (hcp n).2.2
  have hhtδ (n) : ht (P n) ⊆ δ := (isOrdinal_aleph1In.mem hδ1).isTransitive _
    (ZFSet.mem_inter.mpr ⟨(hmod n).2.2.1, (hcm n).2.1⟩)
  -- the points of the lower bound
  let s' := ZFSet.sep (fun ξ ↦ ∃ x ∈ ran F, ξ ∈ sup (fst x)) (aleph1In V)
  have hFr := ran_mem hFV
  have hs'V : s' ∈ V := sep_mem_of_definable (by
    zfdef [definable_sup, definable_fst] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ fst_mem) h1
  have hs' {ξ} : ξ ∈ s' ↔ ∃ n, ξ ∈ sup (P n) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, h⟩
      obtain ⟨n, rfl⟩ := (hran x).mp hx
      rw [hs, fst_pair] at h
      exact ⟨n, h⟩
    · rintro ⟨n, h⟩
      refine ⟨(hcs n).2.1 h, s n, (hran _).mpr ⟨n, rfl⟩, ?_⟩
      rwa [hs, fst_pair]
  have hs'c : IsCountableIn V s' := isCountableIn_of_subset hs'V hδV (fun ξ hξ ↦ by
    obtain ⟨n, h⟩ := hs'.mp hξ
    exact ZFSet.mem_inter.mpr ⟨hK.countable_subset (hmod n).2.1 (hcs n).2.2 h, (hcs n).2.1 h⟩)
      (isCountableIn_of_mem_aleph1In hδ1)
  have hs'n (n) {ξ} (hξ : ξ ∈ s') (hn : ξ ∉ sup (P n)) :
      In k ξ (O n) ∧ At I ξ (ht (P n)) := by
    obtain ⟨m, hm⟩ := hs'.mp hξ
    have hm' := (hle (le_max_left m n)).1 hm
    exact ⟨hnew (le_max_right m n) ξ hm' hn, (hle (le_max_right m n)).2.2.1 ξ hm' hn⟩
  -- the promises of the lower bound
  have hkey (n) {f} (hf : f ∈ pro (P n)) : Often V (Follows k s' (P n)) f := by
    have hfK := hproK n hf
    obtain ⟨m, hnm, hvm⟩ := hv _ (ZFSet.pair_mem_prod.mpr ⟨hK.pair (hPK n) hfK, hU⟩) n
    have hk := (hstep m).2.2 (P n) (hPc n) f hf (by rw [hvm, fst_pair]) (hle hnm.le)
    exact hk.follows ZFSet.sep_subset fun _ ↦ hs'n _
  obtain ⟨r, hr, -, hbound⟩ := S.exists_bound_at hKV hKc hδ1 hs'V ZFSet.sep_subset hs'c
    (hPc 0) (hhtδ 0) hW₀ hb₀ hWb₀ hγ₀ hγb₀ fun _ h hn ↦ hO0 ▸ (hs'n 0 h hn).1
  have hrP (n) : S.poset.Le r (P n) := by
    have hsub : sup (P n) ⊆ s' := fun ξ hξ ↦ hs'.mpr ⟨n, hξ⟩
    exact S.le_iff.mpr ⟨hr, hPc n, hbound _ (hPK n) (hPc n) hsub (hhtδ n)
      (fun _ h hn ↦ (hs'n n h hn).2) fun _ hf ↦ ⟨hproK n hf, hkey n hf⟩⟩
  refine ⟨r, hP0 ▸ hrP 0, fun b hb ↦ ?_⟩
  obtain ⟨m, -, hvm⟩ := hv _ (ZFSet.pair_mem_prod.mpr ⟨hqK, hb⟩) 0
  obtain ⟨v, hv, hvK, hvb, hvD⟩ := (hstep m).2.1
  rw [hvm, snd_pair] at hvb
  exact ⟨v, hv, hvK, hvb, hD.down hvD (hrP _)⟩

end Fusion

end TopologyByExample.Forcing.Tracked
