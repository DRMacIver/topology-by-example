/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Run
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Cohen reals as sets of natural numbers

An element of Cantor space which avoids the closed nowhere dense sets coded in a model gives a set
of natural numbers which meets the dense sets of finite binary sequences in the model. So each
poset adding a Cohen real supplies the generic sets of the killing step.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.FilterMiller Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (isOrdinal_omega)

/-- The finite sequence `s` gives the values prescribed by `a`. -/
private def Match (a : ℕ × Finset ℕ) (s : ZFSet.{u}) : Prop :=
  ∀ x ∈ (ZFSet.omega : ZFSet.{u}), de ℕ x < a.1 →
    (de ℕ x ∈ a.2 → ZFSet.pair x (zfNat 1) ∈ s) ∧ (de ℕ x ∉ a.2 → ZFSet.pair x (zfNat 0) ∈ s)

private theorem de_zfNat (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n

open Classical in
/-- Every finite binary sequence is represented in the model. -/
private theorem exists_seq (m : ℕ) (F : Finset ℕ) : ∃ t ∈ rndBinSeqs.{u}, dom t = zfNat m ∧
    ∀ i y, ZFSet.pair (zfNat i) y ∈ t ↔ i < m ∧ y = zfNat (if i ∈ F then 1 else 0) := by
  induction m with
  | zero =>
    refine ⟨∅, mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, ?_, fun i y ↦ ?_⟩
    · ext x
      exact ⟨fun h ↦ let ⟨_, h⟩ := mem_dom.mp h; (ZFSet.notMem_empty _ h).elim,
        fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    · exact ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ absurd h.1 (Nat.not_lt_zero i)⟩
  | succ m ih =>
    obtain ⟨t, ht, hd, h⟩ := ih
    have hb : zfNat.{u} (if m ∈ F then 1 else 0) ∈ zfNat.{u} 2 :=
      zfNat_mem_iff.mpr (by split_ifs <;> omega)
    refine ⟨snoc t (zfNat (if m ∈ F then 1 else 0)), snoc_mem_rndBinSeqs ht hb, ?_, fun i y ↦ ?_⟩
    · ext x
      rw [mem_dom, zfNat, ZFSet.mem_insert_iff, ← hd, mem_dom]
      constructor
      · rintro ⟨y, hy⟩
        rcases mem_snoc.mp hy with hy | hy
        exacts [.inl (ZFSet.pair_inj.mp hy).1, .inr ⟨y, hy⟩]
      · rintro (rfl | ⟨y, hy⟩)
        exacts [⟨_, mem_snoc.mpr (.inl rfl)⟩, ⟨y, mem_snoc.mpr (.inr hy)⟩]
    · rw [mem_snoc, h, hd, ZFSet.pair_inj]
      constructor
      · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
        · obtain rfl := zfNat_injective h1
          exact ⟨i.lt_succ_self, h2⟩
        · exact ⟨by omega, h2⟩
      · rintro ⟨h1, h2⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp h1 with h1 | rfl
        exacts [.inr ⟨h1, h2⟩, .inl ⟨rfl, h2⟩]

theorem eq_of_mem_two {y : ZFSet.{u}} (h : y ∈ zfNat.{u} 2) :
    y = zfNat 0 ∨ y = zfNat 1 := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) h)
  have hn : n < 2 := zfNat_mem_iff.mp h
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (Nat.le_of_lt_succ hn) with rfl | rfl
  exacts [.inl rfl, .inr rfl]

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']

/-- An element of Cantor space which avoids the nowhere dense trees of `N` gives a set of natural
numbers which is Cohen generic over `N`. -/
theorem exists_cohenOver {c : ZFSet.{u}} (hc : c ∈ cantorRealsIn N')
    (h : ∀ T ∈ N, IsNowhereDenseTree T → ¬ InTreeBody c T) :
    ∃ x : Set ℕ, CohenOver N x ∧ Real N' x := by
  classical
  obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hc
  have h01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ absurd (zfNat_injective h) zero_ne_one
  have h1 (M : Set ZFSet.{u}) [TransitiveModel M] : zfNat.{u} 1 ∈ M := trans omega_mem
    (zfNat_mem_omega 1)
  refine ⟨{i | ZFSet.pair (zfNat i) (zfNat 1) ∈ c}, fun D hD hdense ↦ ?_, ?_⟩
  · have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
    have h1N := h1 N
    have h0N : zfNat.{u} 0 ∈ N := trans omega_mem (zfNat_mem_omega 0)
    have hDs : st D ∈ N := hD
    have hdef : Definable1 N (fun s ↦ ∀ a ∈ st D, ∃ x ∈ (ZFSet.omega : ZFSet.{u}),
        de ℕ x < (de (ℕ × Finset ℕ) a).1 ∧
          ¬ ((de ℕ x ∈ (de (ℕ × Finset ℕ) a).2 → ZFSet.pair x (zfNat 1) ∈ s) ∧
            (de ℕ x ∉ (de (ℕ × Finset ℕ) a).2 → ZFSet.pair x (zfNat 0) ∈ s))) := by
      have ha1 : FilterMiller.Term N (fun ρ : ℕ → ZFSet.{u} ↦ (de (ℕ × Finset ℕ) (ρ 1)).1) :=
        Term.fst (.ofDef (.var 1))
      have ha2 : FilterMiller.Term N (fun ρ : ℕ → ZFSet.{u} ↦ (de (ℕ × Finset ℕ) (ρ 1)).2) :=
        Term.snd (.ofDef (.var 1))
      tvdef [ha1, ha2]
    have hT := sep_mem_of_definable hdef hB
    have hTm {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (hsT : s ∉ ZFSet.sep (fun s ↦ ∀ a ∈ st D,
        ∃ x ∈ (ZFSet.omega : ZFSet.{u}), de ℕ x < (de (ℕ × Finset ℕ) a).1 ∧
          ¬ ((de ℕ x ∈ (de (ℕ × Finset ℕ) a).2 → ZFSet.pair x (zfNat 1) ∈ s) ∧
            (de ℕ x ∉ (de (ℕ × Finset ℕ) a).2 → ZFSet.pair x (zfNat 0) ∈ s))) rndBinSeqs) :
        ∃ a ∈ D, Match a s := by
      by_contra! hno
      refine hsT (ZFSet.mem_sep.mpr ⟨hs, fun a ha ↦ ?_⟩)
      obtain ⟨a, ha, rfl⟩ := mem_st.mp ha
      have := hno a (en_mem_st.mp ha)
      unfold Match at this
      rw [de_en]
      by_contra! hno'
      exact this fun x hx hxa ↦ hno' x hx hxa
    have hb := h _ hT ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩
    · obtain ⟨s, hs⟩ := not_forall.mp hb
      obtain ⟨hs, hs'⟩ := Classical.not_imp.mp hs
      obtain ⟨hsc, hsT⟩ := Classical.not_imp.mp hs'
      obtain ⟨a, ha, hm⟩ := hTm hs hsT
      refine ⟨a, ha, fun i hi ↦ ?_⟩
      have h2 := hm _ (zfNat_mem_omega i) (by rwa [de_zfNat])
      rw [de_zfNat] at h2
      refine ⟨fun h3 ↦ by_contra fun h4 ↦ h01 ?_, fun h3 ↦ hsc (h2.1 h3)⟩
      exact (isFunction_of_isFunc hcf).2 _ _ _ (hsc (h2.2 h4)) h3
    · obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      let F := (Finset.range n).filter fun i ↦ ZFSet.pair (zfNat.{u} i) (zfNat 1) ∈ s
      obtain ⟨a, ha, hna, haF⟩ := hdense (n, F)
      obtain ⟨t, ht, -, hv⟩ := exists_seq.{u} a.1 a.2
      refine ⟨t, ht, fun z hz ↦ ?_, fun htT ↦ ?_⟩
      · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hx)
        have hi : i < n := zfNat_mem_iff.mp hx
        refine (hv i y).mpr ⟨hi.trans_le hna, ?_⟩
        have hiF : i ∈ a.2 ↔ ZFSet.pair (zfNat.{u} i) (zfNat 1) ∈ s := by
          rw [haF i hi, Finset.mem_filter, Finset.mem_range, and_iff_right hi]
        rcases eq_of_mem_two hy with rfl | rfl
        · rw [ite_eq_right fun h' ↦ h01 ((isFunction_of_isFunc hsf).2 _ _ _ hz (hiF.mp h'))]
        · rw [ite_eq_left (hiF.mpr hz)]
      · obtain ⟨x, hx, hxa, hno⟩ := (ZFSet.mem_sep.mp htT).2 _ (en_mem_st.mpr ha)
        rw [de_en] at hxa hno
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hx
        rw [de_zfNat] at hxa hno
        exact hno ⟨fun h' ↦ (hv i _).mpr ⟨hxa, by rw [ite_eq_left h']⟩,
          fun h' ↦ (hv i _).mpr ⟨hxa, by rw [ite_eq_right h']⟩⟩
  · have h1N := h1 N'
    have hdef : DefinablePred N' (fun ρ ↦ ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
        de ℕ y = de ℕ (ρ 0) ∧ ZFSet.pair y (zfNat 1) ∈ c) := by
      tvdef
    refine STerm.real (.setOf (hdef.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ?_⟩))
    · rintro ⟨y, hy, he, h⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hy
      rw [de_zfNat] at he
      exact he ▸ h
    · exact ⟨_, zfNat_mem_omega _, de_zfNat _, h⟩

open Forcing.ProperIteration in
/-- A poset which adds a Cohen real adds a set of natural numbers which is Cohen generic over the
ground model. -/
theorem _root_.TopologyByExample.Forcing.ProperIteration.AddsCohen.exists_cohenOver {M : CTM.{u}}
    {Q : ForcingPoset M.carrier} (h : AddsCohen M Q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    ∃ x : Set ℕ, CohenOver M.carrier x ∧ Real (M.extend Q hG).carrier x :=
  let ⟨_, hc, h⟩ := h G hG
  TrivialAutomorphisms.exists_cohenOver hc h

end TopologyByExample.TrivialAutomorphisms
