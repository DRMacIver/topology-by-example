/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.FiniteCover
public import TopologyByExample.Forcing.MeasuredTrees.Served

/-!
# Testing the mass of a section in a submodel

To certify a lower bound on a finite section it suffices to exhibit a smaller
mass supported on that section, whose total meets the bound. This reduces the
point argument to support and mass comparisons on conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open SplittingTrees (str num str_num primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N D d : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V}
  {W : Str → Str → Prop} {m : Str → ℝ} {k : ℕ}

theorem bounded_two (h : ArithModel V θ N) {R : ℕ → ℕ → Prop}
    (hr : Ar (reals N) fun p : ℕ × ℕ ↦ R p.1 p.2) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, (∀ i j, BDef N fun ρ ↦ P (ρ i) (ρ j)) ∧
      ∀ i j, P (zfNat i) (zfNat j) ↔ R i j := by
  have ha := h.arithClosed
  obtain ⟨P, hp, he⟩ := exists_bdef h (hr.comp ha
    (f := fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦ (p.1, p.2.1)) (by arith ha))
  exact ⟨fun i j ↦ P i j j j j, fun i j ↦ bdef_reindex hp fun | 0 => i | _ => j,
    fun i j ↦ he _ _ _ _ _⟩

/-- The mass seen from a node of the second coordinate. -/
@[expose] noncomputable def seen (W : Str → Str → Prop) (m : Str → ℝ) (v : Str) :=
  sec (fun v t ↦ W t v) m v [] v.length

theorem ar_seen {𝒩} (h : ArithClosed 𝒩) (hw : Ar 𝒩 fun p : Str × Str ↦ W p.1 p.2)
    (hm : ArR 𝒩 m) : ArR 𝒩 (seen W m) :=
  (ArR.sec h (W := fun v t ↦ W t v) (hw.comp h
    (f := fun p : Str × Str ↦ (p.2, p.1)) (by arith h)) hm).comp h
      (f := fun v : Str ↦ (v, [], v.length)) (by arith h)

private theorem seen_iff (hd : d ∈ (measured hV).P) (hw : Ar (reals V)
    fun p : Str × Str ↦ W p.1 p.2) (hk : 0 < rat k.unpair) (v : Str) :
    rat k.unpair * mass d [] ≤ seen W (mass d) v ↔ ∃ a ∈ (measured hV).P,
      Fits a d k ∧ ∀ s ∈ tree a, s.length = v.length → W s v := by
  classical
  have h := arithClosed_reals (V := V)
  obtain ⟨hdv, hdc⟩ := (mem_measured hV).mp hd
  have hm := mass_mem hdv hdc
  constructor
  · intro hs
    let C : Set Str := {s | ∀ t : Str, t <+: s → t.length = v.length → W t v}
    have hc : MeasuredTrees.Closed C := fun _ hx _ h _ he ↦ hx _ (he.trans h)
    have hca : Ar (reals V) fun s ↦ s ∈ C := by
      have h1 := hw.comp h (f := fun s : Str ↦ (s, v)) (by arith h)
      obtain ⟨R, hR, e⟩ : ∃ R, Ar (reals V) R ∧ ∀ t, W t v ↔ R t := ⟨_, h1, fun _ ↦ Iff.rfl⟩
      simp only [C, Set.mem_ofPred_eq, e]
      arith h [hR]
    have ha := restrict_mem h hm hc hca
    have h1 : rat k.unpair * mass d [] ≤ restrict (mass d) C [] := by
      refine hs.trans (le_restrict hm.1.toIsMass hc v.length fun n hn ↦ ?_)
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
      rw [sumAt_sumAt]
      refine sumAt_le fun t _ he ↦ ?_
      split_ifs with htv
      · rw [← hm.1.sumAt_eq (s := t) (k := j)]
        refine sumAt_le fun s hts _ ↦ ?_
        refine (Set.indicator_of_mem (show s ∈ C from fun u hu he' ↦ ?_) (mass d)).ge
        have h : u.length = t.length := by simp [he, he']
        rwa [(List.prefix_of_prefix_length_le hu hts h.le).eq_of_length h]
      · exact sumAt_nonneg fun s ↦ Set.indicator_nonneg (fun s _ ↦ hm.1.nonneg s) _
    have h0 := (mul_pos hk hdc.pos).trans_le h1
    refine ⟨_, cond_mem_measured hV ha h0, ?_, ?_⟩
    · rw [Fits, mass_cond ha.1 h0]
      exact ⟨fun _ ↦ restrict_le hm.1.toIsMass, h1⟩
    rw [tree_cond ha.1 h0]
    exact fun s hs ↦ (mem_of_restrict hm.1.toIsMass hs : s ∈ C) s List.prefix_rfl
  rintro ⟨a, ha, ⟨hle, h0⟩, hs⟩
  have ham := ((mem_measured hV).mp ha).2.nearlyFair
  refine h0.trans ?_
  rw [← ham.sumAt_eq (s := []) (k := v.length)]
  refine sumAt_le fun t _ ht ↦ ?_
  split_ifs with htv
  · exact hle _
  exact not_lt.mp fun ht' ↦ htv (hs t ht' (by simpa using ht))

/-- Closed sets in the submodel on which one condition covers the prescribed
fraction of every section, or which avoid the initial good set at a finite level. -/
theorem exists_test (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (hd : D ∈ N) (hs : D ⊆ (measured hV).P) (hk : 0 < rat k.unpair)
    (hw : Ar (reals N) fun p : Str × Str ↦ W p.1 p.2)
    {C : Set Str} (hc : Ar (reals N) fun v ↦ v ∈ C) :
    ∃ E ∈ N, E ⊆ (measured hV).P ∧ ∀ a ∈ (measured hV).P, a ∈ N → (a ∈ E ↔
      (∃ i, ∀ v ∈ tree a, v.length = i → v ∉ C) ∨
      ∃ d ∈ D, d ∈ N ∧ ∀ v ∈ tree a, rat k.unpair * mass d [] ≤ seen W (mass d) v) := by
  have ha := h.arithClosed
  have ho := h.omega
  have hne := h.nonempty
  have hkn := h.nat k
  obtain ⟨L, hL, eL⟩ := bounded_two h (R := fun i j ↦ (str i).length = j)
    (by arith ha [primrec_str])
  obtain ⟨G, hG, eG⟩ := bounded_two h (R := fun i _ ↦ str i ∈ C)
    (hc.comp ha (f := fun p : ℕ × ℕ ↦ str p.1) (by arith ha [primrec_str]))
  obtain ⟨Z, hZ, eZ⟩ := bounded_two h (R := fun i j ↦ (str i).length = (str j).length →
    W (str i) (str j)) (Ar.imp ha (by arith ha [primrec_str]) (hw.comp ha
      (f := fun p : ℕ × ℕ ↦ (str p.1, str p.2)) (by arith ha [primrec_str])))
  obtain ⟨R, hR, eR⟩ := bounded_visible h
  obtain ⟨B, hB, eB⟩ := bounded_fits h
  let P := (measured hV).P
  let F (a d : ZFSet.{u}) := ∀ v ∈ ZFSet.omega, R a v → ∃ b ∈ P,
      (∃ j ∈ ZFSet.omega, j = zfNat k ∧ B b d j) ∧ ∀ s ∈ ZFSet.omega, R b s → Z s v
  let E := ZFSet.sep (fun a ↦
    (∃ i ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega, R a v → L v i → ¬ G v v) ∨
    ∃ d ∈ D, F a d) P
  refine ⟨E, sep_mem_model h.model hp (by
    unfold F
    bdef hne [hL _ _, hG _ _, hZ _ _, hR _ _, hB _ _ _]),
    ZFSet.sep_subset, fun a h' han ↦ ?_⟩
  have hstr {A : Str → Prop} : (∀ i, A (str i)) ↔ ∀ v, A v :=
    ⟨fun h v ↦ str_num v ▸ h (num v), fun h _ ↦ h _⟩
  have hV' : a ∈ P := h'
  simp only [E, ZFSet.mem_sep, and_iff_right hV', exists_mem_omega, forall_mem_omega, eL, eG,
    eR _ ((mem_measured hV).mp h').2]
  refine or_congr (exists_congr fun i ↦ hstr (A := fun v ↦ v ∈ tree a → v.length = i → v ∉ C)) ?_
  have hsel : (∃ d ∈ D, F a d) ↔ ∃ d ∈ D, d ∈ N ∧ F a d := by
    refine ⟨fun ⟨d, hd', hf⟩ ↦ ?_, fun ⟨d, hd, _, hf⟩ ↦ ⟨d, hd, hf⟩⟩
    have hh : ZFSet.sep (fun d ↦ ∃ c ∈ P, c = a ∧ F c d) D ∈ N := by
      refine sep_mem_model h.model hd ?_
      unfold F
      bdef hne [hZ _ _, hR _ _, hB _ _ _]
    obtain ⟨d, hd, hh⟩ := h.model.pick hh ⟨d, ZFSet.mem_sep.mpr ⟨hd', a, hV', rfl, hf⟩⟩
    obtain ⟨hd', c, -, ec, hf'⟩ := ZFSet.mem_sep.mp hh
    exact ⟨d, hd', hd, ec ▸ hf'⟩
  rw [hsel]
  refine exists_congr fun d ↦ and_congr_right fun hD ↦ and_congr_right fun _ ↦ ?_
  simp only [F, exists_mem_omega, forall_mem_omega, eR _ ((mem_measured hV).mp h').2]
  have hdc := ((mem_measured hV).mp (hs hD)).2
  rw [← hstr (A := fun v ↦ v ∈ tree a → rat k.unpair * mass d [] ≤ seen W (mass d) v)]
  refine forall_congr' fun i ↦ imp_congr_right fun _ ↦ ?_
  rw [seen_iff (hs hD) (h.model.trans hw) hk]
  refine exists_congr fun b ↦ and_congr_right fun hb ↦ ?_
  have hbc := ((mem_measured hV).mp hb).2
  simp only [zfNat_injective.eq_iff, exists_eq_left, eB b d hbc hdc, eR b hbc, eZ]
  exact and_congr_right fun _ ↦ hstr (A := fun s ↦
    s ∈ tree b → s.length = (str i).length → W s (str i))

end TopologyByExample.MeasuredTrees
