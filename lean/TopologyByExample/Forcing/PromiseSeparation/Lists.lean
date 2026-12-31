/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PromiseSeparation.Dense
public import TopologyByExample.Forcing.PromiseSeparation.Fixed
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Stability of a promise at an old point

At a fixed point, the countably many trees in a promise which contain the point can be listed
by a subset of the product of the natural numbers and the finite binary sequences. This code is
stable under all sufficiently late changes. Its assertion that it covers the row is bounded, so
the changed promise contains no new tree through the point on a tail.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel PartitionPromise PartitionForcing

private def Covers (F x B D w : ZFSet.{u}) : Prop :=
  ∀ a ∈ F, (∀ t ∈ D, t ⊆ x → t ∈ a) →
    ∃ n ∈ w, ∀ t ∈ D, t ∈ a ↔ ZFSet.pair n t ∈ B

private theorem pure_covers : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Covers (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
  .ball 0 ((PureDelta0.ball 4 ((PureDelta0.subset 0 3).imp (.mem 0 1))).imp
    (.bex 5 (.ball 5 ((PureDelta0.mem 0 2).iff (.pair_mem 1 0 5)))))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x F : ZFSet.{u}}

private theorem exists_code (hF : Rows V F) (hx : x ∈ V) (hp : IsPoint x) :
    ∃ B ∈ V, B ⊆ ZFSet.prod ZFSet.omega rndBinSeqs ∧ Covers F x B rndBinSeqs ZFSet.omega ∧
      ∀ F', Rows V F' → Covers F' x B rndBinSeqs ZFSet.omega →
        ∀ a ∈ F', Branch a x → a ∈ F := by
  obtain ⟨L, hL, hl, hu⟩ := hF.count x hx hp
  let B := ZFSet.pairSep (fun n t ↦ ∃ a ∈ F, ZFSet.pair n a ∈ L ∧ t ∈ a)
    ZFSet.omega rndBinSeqs
  have hFM := hF.mem
  have hB : B ∈ V := pairSep_mem (by zfdef) omega_mem rndBinSeqs_mem
  have he {a n : ZFSet.{u}} (ha : a ∈ F) (hn : n ∈ ZFSet.omega) (hna : ZFSet.pair n a ∈ L)
      (t) (ht : t ∈ rndBinSeqs) : t ∈ a ↔ ZFSet.pair n t ∈ B := by
    refine ⟨fun h ↦ pair_mem_pairSep.mpr ⟨hn, ht, a, ha, hna, h⟩, fun h ↦ ?_⟩
    obtain ⟨-, -, b, hb, hnb, h⟩ := pair_mem_pairSep.mp h
    exact hu _ hn _ hb _ ha hnb hna ▸ h
  refine ⟨_, hB, ?_, fun a ha hax ↦ ?_, fun F' hF' hc a ha hax ↦ ?_⟩
  · intro z hz
    obtain ⟨n, hn, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ht⟩
  · obtain ⟨n, hn, hl⟩ := hl a ha hax
    exact ⟨n, hn, he ha hn hl⟩
  · obtain ⟨n, hn, han⟩ := hc _ ha hax
    have hz := empty_mem_rndBinSeqs.{u}
    obtain ⟨-, -, b, hb, hnb, -⟩ := pair_mem_pairSep.mp
      ((han _ hz).mp (hax _ hz (ZFSet.empty_subset _)))
    have heq : a = b := by
      ext t
      have hiff (ht : t ∈ rndBinSeqs) := (han t ht).trans (he hb hn hnb t ht).symm
      exact ⟨fun ht ↦ (hiff (hF'.sub _ ha ht)).mp ht, fun ht ↦ (hiff (hF.sub _ hb ht)).mpr ht⟩
    exact heq ▸ hb

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {W σ : ZFSet.{u}} {K : ZFSet.{u} → Set ZFSet.{u}}

/-- At an old point the new promises eventually contain only old members. -/
theorem Stable.rows (h : Stable P G W K) (hσ : σ ∈ M.carrier) (hn : IsName P.P σ)
    (hF : Rows (M.extend _ h.generic).carrier (val G σ))
    (hr : OnTail W fun e ↦ Rows (M.extend _ h.generic).carrier (val (K e) σ))
    (hx : x ∈ (M.extend _ h.generic).carrier) (hp : IsPoint x) :
    OnTail W fun e ↦ ∀ a ∈ val (K e) σ, Branch a x → a ∈ val G σ := by
  obtain ⟨B, hB, hs, hc, he⟩ := exists_code hF hx hp
  obtain ⟨ξ, hξ, hξn, rfl⟩ := hx
  obtain ⟨τ, hτ, hτn, rfl⟩ := hB
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hd : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h2 := trans hw (zfNat_mem_omega 2)
  have hxf := h.fixed hξ hξn (prod_mem hw h2)
    (isCountableIn_prod hw h2 isCountableIn_omega (isCountableIn_zfNat 2)) hp.1
  have hBf := h.fixed hτ hτn (prod_mem hw hd)
    (isCountableIn_prod hw hd isCountableIn_omega isCountableIn_rndBinSeqs) hs
  have hcf : OnTail W fun e ↦
      Covers (val (K e) σ) (val (K e) ξ) (val (K e) τ) rndBinSeqs ZFSet.omega :=
    h.truth pure_covers (names := [σ, ξ, τ]) (consts := [rndBinSeqs, ZFSet.omega])
      (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl | rfl)
        exacts [⟨hσ, hn⟩, ⟨hξ, hξn⟩, ⟨hτ, hτn⟩])
      (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl)
        exacts [hd, hw]) hc
  have ho : W.IsOrdinal := h.height ▸ isOrdinal_aleph1In
  refine ((hxf.and hBf ho).and (hr.and hcf ho) ho).mono fun _ _ h ↦ he _ h.2.1 ?_
  rw [h.1.1, h.1.2] at h
  exact h.2.2

/-- A name for a condition which belongs to the promise generic continues to give members of
that filter under all sufficiently late perturbations of the earlier stages. -/
theorem Stable.promise (h : Stable P G W K) (hσ : σ ∈ M.carrier) (hn : IsName P.P σ)
    {H : Set ZFSet.{u}} (hg : IsGeneric (promisePoset (M.extend _ h.generic).carrier) H)
    (hp : val G σ ∈ H) (hv : OnTail W fun e ↦
      val (K e) σ ∈ (promisePoset (M.extend _ h.generic).carrier).P) :
    OnTail W fun e ↦ val (K e) σ ∈ H := by
  let V := (M.extend _ h.generic).carrier
  have hW : W ∈ V := h.height ▸ aleph1In_mem
  have ho : W.IsOrdinal := h.height ▸ isOrdinal_aleph1In
  have hMV : M.carrier ⊆ V := subset_genericExtension P h.generic.one_mem
  obtain ⟨T, F, he⟩ := exists_pair (hg.subset hp)
  rw [he] at hp
  obtain ⟨hF, hT⟩ := PartitionPromise.mem_iff.mp (hg.subset hp)
  obtain ⟨τ, hτ, hτn, rfl⟩ := hT.1.1
  obtain ⟨φ, hφ, hφn, rfl⟩ := hF.mem
  have ht := h.fixed hτ hτn rndBinSeqs_mem isCountableIn_rndBinSeqs hT.1.2.1
  have he' : OnTail W fun e ↦ val (K e) σ = ZFSet.pair (val (K e) τ) (val (K e) φ) :=
    h.truth (PureDelta0.isPair 1 2 0) (names := [σ, τ, φ]) (consts := [])
      (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl | rfl)
        exacts [⟨hσ, hn⟩, ⟨hτ, hτn⟩, ⟨hφ, hφn⟩])
      (by simp) he
  have heq : OnTail W fun e ↦ val (K e) σ = ZFSet.pair (val G τ) (val (K e) φ) :=
    (he'.and ht ho).mono fun e _ h ↦ h.2 ▸ h.1
  have hv' := hv.and heq ho
  have hr : OnTail W fun e ↦ Rows V (val (K e) φ) :=
    hv'.mono fun e _ h ↦ (PartitionPromise.mem_iff.mp (h.2 ▸ h.1)).1
  obtain ⟨J, hJ, hj⟩ := h.table.values hW (hMV hφ)
  have hc : OnTail W fun e ↦ ZFSet.pair (val G τ) (apply J e) ∈ H := by
    refine mem_on_tail hg hp h.height hJ (hv'.mono fun e he h ↦ ?_) fun x hx hx' ↦ ?_
    · rw [hj _ he, ← h.2]
      exact h.1
    · exact (h.rows hφ hφn hF hr hx hx').mono fun e he h ↦ (hj _ he).symm ▸ h
  refine (hc.and heq ho).mono fun e he h ↦ ?_
  rw [h.2, ← hj _ he]
  exact h.1

end TopologyByExample.Forcing.PromiseSeparation
