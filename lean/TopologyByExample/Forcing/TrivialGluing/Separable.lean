/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.Candidates
public import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# Posets adding a real with the separation property

A poset is separable if it has a name for a real with the separation property which gives countably
many candidates for the partial functions copying the real. This holds if the poset has conditions
for the finite binary sequences `s`, forcing that `s` is an initial part of the real, and a suitable
relation between conditions and finite binary sequences. Cohen forcing is separable.

* `Separable`: the property.
* `Cylinders`, `Cylinders.separable`: a sufficient condition in terms of finite sequences.
* `separable_cohenBounded`, `supplies_cohen_separable`: Cohen forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration

/-- The poset adds a real with the separation property. -/
@[expose] def Separable (W : CTM.{u}) (Q : ForcingPoset W.carrier) : Prop :=
  ∃ x L m, Separates Q x L m

/-- `C` relates conditions to finite binary sequences which they force to be initial parts of the
real, and `L` relates conditions to finite binary sequences in such a way that two conditions with
the same sequence have a common extension forcing any two prescribed different digits at two further
places. -/
structure Cylinders {W : CTM.{u}} (Q : ForcingPoset W.carrier) (C L : ZFSet.{u}) : Prop where
  mem_C : C ∈ W.carrier
  mem_L : L ∈ W.carrier
  sub : ∀ c s, ZFSet.pair c s ∈ C → c ∈ Q.P ∧ s ∈ rndBinSeqs
  agree : ∀ c s c' s', ZFSet.pair c s ∈ C → ZFSet.pair c' s' ∈ C → Q.Compat c c' → ∀ l : ℕ,
    ZFSet.pair (zfNat l) (zfNat 1) ∈ s → ZFSet.pair (zfNat l) ∅ ∉ s'
  dense : ∀ p ∈ Q.P, ∃ r ∈ Q.P, Q.Le r p ∧ ∃ s ∈ rndBinSeqs, ZFSet.pair r s ∈ L
  split : ∀ s ∈ rndBinSeqs, ∀ p ∈ Q.P, ∀ q ∈ Q.P, ZFSet.pair p s ∈ L → ZFSet.pair q s ∈ L →
    ∀ l l' : ℕ, zfNat l ∉ dom s → zfNat l' ∉ dom s → l ≠ l' →
      ∃ r c t, Q.Le r p ∧ Q.Le r q ∧ Q.Le r c ∧ ZFSet.pair c t ∈ C ∧
        ZFSet.pair (zfNat l) (zfNat 1) ∈ t ∧ ZFSet.pair (zfNat l') ∅ ∈ t

/-- The domain of a finite sequence is bounded. -/
private theorem exists_bound {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) :
    ∃ k : ℕ, ∀ l : ℕ, k ≤ l → zfNat l ∉ dom s := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨k, fun l hl h ↦ ?_⟩
  rw [dom_eq_of_isFunc hf] at h
  exact (zfNat_mem_iff.mp h).not_ge hl

/-- A poset with conditions for the finite binary sequences is separable. -/
theorem Cylinders.separable {W : CTM.{u}} {Q : ForcingPoset W.carrier} {C L : ZFSet.{u}}
    (h : Cylinders Q C L) : Separable W Q := by
  have hB : rndBinSeqs.{u} ∈ W.carrier := rndBinSeqs_mem
  have h1W : zfNat.{u} 1 ∈ W.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hCm := h.mem_C
  have hLm := h.mem_L
  have hPm := Q.P_mem
  -- the name for the real
  let Z := ZFSet.pairSep (fun l c ↦ ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair c s ∈ C ∧
    ZFSet.pair l (zfNat 1) ∈ s) ZFSet.omega Q.P
  obtain ⟨x, hx, hxn, hxv⟩ := Unpredictable.exists_set_name Q (W := ZFSet.omega) (Z := Z) omega_mem
    (pairSep_mem (by zfdef) omega_mem hPm) fun w hw ↦ by
      obtain ⟨l, hl, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
      exact ZFSet.pair_mem_prod.mpr ⟨hl, hc⟩
  have hxm {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {l : ℕ} : l ∈ rd ℕ (val G x) ↔
      ∃ c ∈ G, ∃ s, ZFSet.pair c s ∈ C ∧ ZFSet.pair (zfNat l) (zfNat 1) ∈ s := by
    refine (hxv G hG _).trans (exists_congr fun c ↦ and_congr_right fun hc ↦ ?_)
    constructor
    · intro hw
      obtain ⟨l', -, c', -, he, s, -, h1, h2⟩ := ZFSet.mem_pairSep.mp hw
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨s, h1, h2⟩
    · rintro ⟨s, h1, h2⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega l, c, hG.subset hc, rfl, s,
        (h.sub _ _ h1).2, h1, h2⟩
  -- the numbers of the finite sequences
  obtain ⟨f, hf, hfi⟩ : IsCountableIn W.carrier rndBinSeqs.{u} := isCountableIn_rndBinSeqs
  let K (n : ℕ) : Set ℕ := {k | ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair s (en n) ∈ f →
    ∀ l : ℕ, k ≤ l → en l ∉ dom s}
  have hu {s t n : ZFSet.{u}} (hs : ZFSet.pair s n ∈ f) (ht : ZFSet.pair t n ∈ f) : s = t :=
    hfi.2 _ (ZFSet.pair_mem_prod.mp (hfi.1.1 hs)).1 _ (ZFSet.pair_mem_prod.mp (hfi.1.1 ht)).1 _
      (ZFSet.pair_mem_prod.mp (hfi.1.1 hs)).2 hs ht
  have hK (n : ℕ) : (K n).Nonempty := by
    by_cases h1 : ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s (en n) ∈ f
    · obtain ⟨s, hs, h1⟩ := h1
      obtain ⟨k, hk⟩ := exists_bound hs
      exact ⟨k, fun t _ ht ↦ hu h1 ht ▸ hk⟩
    · exact ⟨0, fun s hs h2 ↦ (h1 ⟨s, hs, h2⟩).elim⟩
  let L' := ZFSet.pairSep (fun p n ↦ ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s n ∈ f ∧
    ZFSet.pair p s ∈ L) Q.P ZFSet.omega
  have hL' : L' ∈ W.carrier := pairSep_mem (by zfdef) hPm omega_mem
  have hLm {p n : ZFSet.{u}} (hn : ZFSet.pair p n ∈ L') : ∃ s ∈ rndBinSeqs.{u},
      ZFSet.pair s n ∈ f ∧ ZFSet.pair p s ∈ L := by
    obtain ⟨p', -, n', -, he, h1⟩ := ZFSet.mem_pairSep.mp hn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h1
  refine ⟨x, L', fun n ↦ sInf (K n), hx, hxn, hL', ?_, fun p hp ↦ ?_,
    fun n p q hp hq hpL hqL l l' hl hl' hne ↦ ?_⟩
  · have v (k : ℕ) : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
    have hq (k : ℕ) : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
    have h1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ en (de ℕ (ρ 0)) ∉ dom (ρ 1)) :=
      en_def (v 0) (R := fun y ρ ↦ y ∉ dom (ρ 1))
        (((PureDelta0.mem_dom 0 2).toDefinablePred.not).of_iff fun _ _ ↦ Iff.rfl)
    have h2 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
        ZFSet.pair (ρ 0) (en (de (ℕ × ℕ) (ρ 2)).1) ∈ f →
          ∀ l : ℕ, de ℕ (ρ 1) ≤ l → en l ∉ dom (ρ 0)) :=
      .imp (pair_en_def hf 0 (hq 2).fst) (all_coded (.imp (Term.le (v 2) (v 0)) h1))
    have h3 : STerm W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ K (de (ℕ × ℕ) (ρ 0)).1) :=
      .setOf (.ball_const trans hB h2)
    exact STerm.real (.setOf (Term.eq (hq 0).snd (sInf_def h3)))
  · obtain ⟨r, hr, hrp, s, hs, hrs⟩ := h.dense p hp
    obtain ⟨n, hn, -⟩ := hfi.1.2 s hs
    have hnω := (ZFSet.pair_mem_prod.mp (hfi.1.1 hn)).2
    exact ⟨r, hr, hrp, de ℕ n, by
      rw [en_de hnω]
      exact ZFSet.mem_pairSep.mpr ⟨r, hr, n, hnω, rfl, s, hs, hn, hrs⟩⟩
  · obtain ⟨s, hs, hsn, hps⟩ := hLm hpL
    obtain ⟨t, -, htn, hqt⟩ := hLm hqL
    obtain rfl := hu hsn htn
    have hb := Nat.sInf_mem (hK n) s hs hsn
    obtain ⟨r, c, t, hrp, hrq, hrc, hct, h1, h2⟩ :=
      h.split s hs p hp q hq hps hqt l l' (hb l hl) (hb l' hl') hne
    obtain ⟨G, hG, hrG⟩ := exists_generic W Q hrp.mem_left
    have hcG := hG.upward hrG hrc.mem_right hrc
    refine ⟨G, hG, hG.upward hrG hp hrp, hG.upward hrG hq hrq, (hxm hG).mpr ⟨c, hcG, t, hct, h1⟩,
      fun h3 ↦ ?_⟩
    obtain ⟨c', hc', t', hct', h3⟩ := (hxm hG).mp h3
    obtain ⟨d, hd, h4, h5⟩ := hG.directed hc' hcG
    exact h.agree _ _ _ _ hct' hct ⟨d, hG.subset hd, h4, h5⟩ l' h3 h2

/-- A finite binary sequence has an extension with prescribed digits at the places outside its
domain below a given bound. -/
private theorem exists_extension {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (g : ℕ → Prop) (n : ℕ) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ ∀ i < n, zfNat i ∉ dom s →
      (g i → ZFSet.pair (zfNat i) (zfNat 1) ∈ t) ∧ (¬ g i → ZFSet.pair (zfNat i) ∅ ∈ t) := by
  classical
  suffices h : ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ (∀ i < n, zfNat i ∈ dom t) ∧ ∀ i, zfNat i ∈ dom t →
      zfNat i ∉ dom s → (g i → ZFSet.pair (zfNat i) (zfNat 1) ∈ t) ∧
        (¬ g i → ZFSet.pair (zfNat i) ∅ ∈ t) by
    obtain ⟨t, h1, h2, h3, h4⟩ := h
    exact ⟨t, h1, h2, fun i hi ↦ h4 i (h3 i hi)⟩
  induction n with
  | zero => exact ⟨s, hs, fun _ h ↦ h, by simp, fun i h1 h2 ↦ (h2 h1).elim⟩
  | succ n ih =>
    obtain ⟨t, ht, hst, hn, hg⟩ := ih
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp ht
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hd := dom_eq_of_isFunc hf
    by_cases hnm : n < m
    · exact ⟨t, ht, hst, fun i hi ↦ hd ▸ zfNat_mem_iff.mpr (by omega), hg⟩
    have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (show 0 < 2 by omega)
    have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
    have hb : (if g m then zfNat.{u} 1 else ∅) ∈ zfNat.{u} 2 := by split_ifs <;> assumption
    have hdm {i : ℕ} (hi : zfNat i ∈ dom (snoc t (if g m then zfNat.{u} 1 else ∅))) :
        zfNat i ∈ dom t ∨ i = m := by
      obtain ⟨b, hb⟩ := mem_dom.mp hi
      rcases mem_snoc.mp hb with h | h
      · rw [hd] at h
        exact .inr (zfNat_injective (ZFSet.pair_inj.mp h).1)
      · exact .inl (mem_dom.mpr ⟨b, h⟩)
    refine ⟨_, snoc_mem_rndBinSeqs ht hb, hst.trans (subset_snoc _ _), fun i hi ↦ ?_,
      fun i hi his ↦ ?_⟩
    · by_cases hin : i < n
      · obtain ⟨b, hb⟩ := mem_dom.mp (hn i hin)
        exact mem_dom.mpr ⟨b, subset_snoc _ _ hb⟩
      · have him : i = m := by
          by_contra hne
          have : m < n := by omega
          have := hd ▸ hn m this
          exact absurd (zfNat_mem_iff.mp this) (lt_irrefl m)
        exact mem_dom.mpr ⟨_, mem_snoc.mpr (.inl (by rw [hd, him]))⟩
    · rcases hdm hi with h2 | rfl
      · exact ⟨fun h ↦ subset_snoc _ _ ((hg i h2 his).1 h),
          fun h ↦ subset_snoc _ _ ((hg i h2 his).2 h)⟩
      · exact ⟨fun h ↦ mem_snoc.mpr (.inl (by rw [hd, ite_eq_left h])),
          fun h ↦ mem_snoc.mpr (.inl (by rw [hd, ite_eq_right h]))⟩

/-- **Cohen forcing is separable.** -/
theorem separable_cohenBounded {M W : CTM.{u}} (hW : M.carrier ⊆ W.carrier) :
    Separable W ((cohenBounded M).poset hW) := by
  have hB : rndBinSeqs.{u} ∈ W.carrier := rndBinSeqs_mem
  let I := ZFSet.pairSep (fun p s ↦ p = s) rndBinSeqs.{u} rndBinSeqs.{u}
  have hI : I ∈ W.carrier := pairSep_mem (by zfdef) hB hB
  have hIm {p s : ZFSet.{u}} : ZFSet.pair p s ∈ I ↔ p ∈ rndBinSeqs.{u} ∧ p = s := by
    constructor
    · intro h
      obtain ⟨p', hp, s', -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hp, h⟩
    · rintro ⟨hp, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨p, hp, p, hp, rfl, rfl⟩
  have hP := cohenBounded_P (M := M) hW
  refine Cylinders.separable (C := I) (L := I) ⟨hI, hI, fun c s h ↦ ?_, fun c s c' s' h h' hc l
    h1 h2 ↦ ?_, fun p hp ↦ ?_, fun s hs p hp q hq h h' l l' hl hl' hne ↦ ?_⟩
  · obtain ⟨hc, rfl⟩ := hIm.mp h
    exact ⟨hP ▸ hc, hc⟩
  · obtain ⟨-, rfl⟩ := hIm.mp h
    obtain ⟨-, rfl⟩ := hIm.mp h'
    obtain ⟨r, -, hr, hr'⟩ := hc
    obtain ⟨hr₁, -, h3⟩ := (cohenBounded_le hW).mp hr
    obtain ⟨-, -, h4⟩ := (cohenBounded_le hW).mp hr'
    obtain ⟨_, _, hf⟩ := mem_finSeqs.mp hr₁
    exact absurd (zfNat_injective (a₁ := 1) (a₂ := 0)
      ((isFunction_of_isFunc hf).2 _ _ _ (h3 h1) (h4 h2))) (by omega)
  · exact ⟨p, hp, .refl hp, p, hP ▸ hp, hIm.mpr ⟨hP ▸ hp, rfl⟩⟩
  · obtain ⟨-, rfl⟩ := hIm.mp h
    obtain ⟨-, rfl⟩ := hIm.mp h'
    obtain ⟨t, ht, hst, h1⟩ := exists_extension hs (· = l) (max l l' + 1)
    have hle := (cohenBounded_le hW).mpr ⟨ht, hs, hst⟩
    exact ⟨t, t, t, hle, hle, .refl (hP ▸ ht), hIm.mpr ⟨ht, rfl⟩,
      (h1 l (by omega) hl).1 rfl, (h1 l' (by omega) hl').2 hne.symm⟩

/-- The Cohen iterands are separable. -/
theorem supplies_cohen_separable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (cohenSpec M hκ ho) Separable :=
  (cohenBounded M).supplies hκ ho fun _ hN ↦ separable_cohenBounded hN

end TopologyByExample.TrivialGluing
