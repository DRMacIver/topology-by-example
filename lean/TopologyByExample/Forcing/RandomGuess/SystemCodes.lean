/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Ground
import TopologyByExample.Forcing.RandomGuess.Merge
import all TopologyByExample.Forcing.RandomGuess.System

/-!
# The set of all systems of tests

The systems of tests given by the stages of a ground model differ only in the set of bad tests, the
set of caught relations and the ordinal. The set of all these triples belongs to the ground model,
since the first two are arithmetical in the code of the stage. All systems have a common double
sequence of light tests, which is constant with the empty list as its value.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess.IsGround

open TransitiveModel PartitionForcing PartitionTight CreatureQSet Encodable
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

private theorem uar_pre (k : ℕ) : UAr V fun _ U (c : Str) ↦ Pre (row U k) c := by
  simp only [Pre, row, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair]

/-- Being a bad test is arithmetical in the code of the stage. -/
private theorem uar_bad : UAr V fun _ U (a : ℕ) ↦ ∃ s ∈ listSet a, s = seg (ptY U) s.length := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
    ∀ G U s, Pre (row U 0) s ↔ Q G U s := ⟨_, uar_pre 0, fun _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun G U (a : ℕ) ↦ ∃ s : Str, (∃ l : List Str, encode l = a ∧ s ∈ l) ∧
    Q G U s) (by uarith [hQ]) fun G U a ↦ exists_congr fun s ↦ and_congr Iff.rfl ?_
  rw [← h, pre_iff, ptY]

/-- Being a caught relation is arithmetical in the code of the stage. -/
private theorem uar_hit : UAr V fun T U (_ : ℕ) ↦ value T (ptY U) ⊆ setS U := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
    ∀ G U s, Pre (row U 0) s ↔ Q G U s := ⟨_, uar_pre 0, fun _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun T U (_ : ℕ) ↦ ∀ s : Str, (∃ c : Str, Q T U c ∧
    encode (c, s) ∈ T) → Nat.pair 1 (encode s) ∈ U) (by uarith [hQ, Primrec₂.natPair])
      fun T U _ ↦ forall_congr' fun s ↦ imp_congr ?_ Iff.rfl
  rw [ptY, mem_value]
  exact exists_congr fun c ↦ and_congr (h ..).symm Iff.rfl

/-- Caught relations are sets of natural numbers. -/
private theorem hit_subset {δ : ZFSet.{u}} :
    (sys V U δ).hit ⊆ powersetIn V ZFSet.omega := by
  rw [sys, tests]
  dsimp only
  exact ZFSet.sep_subset

/-- **The systems of tests at all stages are given by a set of the ground model.** -/
theorem exists_systemCodes (h : IsGround V ι r U) : ∃ F ∈ V, ∀ b s k,
    ZFSet.pair b (ZFSet.pair s k) ∈ F ↔
      ∃ T ∈ systems V U, b = T.bad ∧ s = T.hit ∧ k = T.K := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hR := powersetIn_mem hω
  have hRR := powersetIn_mem hR
  have hr := h.mem
  have hrf := isFunction_of_isFunc h.func
  have h0 : (∅ : Set ℕ) ∈ reals V := by
    have : natSet.{u} ∅ = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hx)
      exact zfNat_mem_natSet.mp hx
    exact show natSet.{u} ∅ ∈ V from this ▸ empty_mem V
  have h0' : natSet.{u} ∅ ∈ V := h0
  have hP {S : Set ℕ} : natSet.{u} S ∈ powersetIn V ZFSet.omega ↔ S ∈ reals V :=
    (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset S))
  obtain ⟨B, hB, hBb⟩ := uar_bad (V := V)
  obtain ⟨H, hH, hHh⟩ := uar_hit (V := V).definable
  have hur {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V) : ZFSet.pair δ (natSet (U δ)) ∈ r :=
    (h.real δ hδ).2 ▸ pair_apply_mem hrf (by rwa [dom_eq_of_isFunc h.func])
  -- the two sets at the stage `δ` are determined by the formulas
  have hb {δ b : ZFSet.{u}} (hδ : δ ∈ aleph1In V) (hbω : b ⊆ ZFSet.omega) :
      (∀ a ∈ ZFSet.omega.{u}, a ∈ b ↔ B (natSet ∅) (natSet (U δ)) a) ↔ b = (sys V U δ).bad := by
    have key (a : ℕ) : B (natSet ∅) (natSet (U δ)) (zfNat a) ↔ zfNat a ∈ (sys V U δ).bad := by
      rw [hBb _ _ h0 (h.real δ hδ).1]
      exact (by simp : _ ↔ _).trans mem_testsBad.symm
    constructor
    · refine fun h ↦ ZFSet.ext fun a ↦ ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hbω ha)
        exact (key n).mp ((h _ (zfNat_mem_omega n)).mp ha)
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ ha)
        exact (h _ (zfNat_mem_omega n)).mpr ((key n).mpr ha)
    · rintro rfl a ha
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha
      exact (key n).symm
  have hs {δ s : ZFSet.{u}} (hδ : δ ∈ aleph1In V) (hsR : s ⊆ powersetIn V ZFSet.omega) :
      (∀ t ∈ powersetIn V ZFSet.omega.{u}, t ∈ s ↔ H t (natSet (U δ))) ↔
        s = (sys V U δ).hit := by
    have key {T : Set ℕ} (hT : T ∈ reals V) :
        H (natSet T) (natSet (U δ)) ↔ natSet T ∈ (sys V U δ).hit :=
      (hHh _ _ hT (h.real δ hδ).1).trans (mem_testsHit.trans (and_iff_right hT)).symm
    have hform {t : ZFSet.{u}} (ht : t ∈ powersetIn V ZFSet.omega) :
        ∃ T ∈ reals V, t = natSet T := by
      obtain ⟨T, rfl⟩ := exists_natSet ((mem_powersetIn omega_mem).mp ht).2
      exact ⟨T, hP.mp ht, rfl⟩
    constructor
    · refine fun h ↦ ZFSet.ext fun t ↦ ⟨fun ht ↦ ?_, fun ht ↦ ?_⟩
      · obtain ⟨T, hT, rfl⟩ := hform (hsR ht)
        exact (key hT).mp ((h _ (hsR ht)).mp ht)
      · have ht' : t ∈ powersetIn V ZFSet.omega :=
          hit_subset ht
        obtain ⟨T, hT, rfl⟩ := hform ht'
        exact (h _ ht').mpr ((key hT).mpr ht)
    · rintro rfl t ht
      obtain ⟨T, hT, rfl⟩ := hform ht
      exact (key hT).symm
  refine ⟨ZFSet.pairSep (fun b q ↦ ∃ δ ∈ aleph1In V, ∃ v ∈ powersetIn V ZFSet.omega,
    ZFSet.pair δ v ∈ r ∧ ∃ s ∈ powersetIn V (powersetIn V ZFSet.omega), q = ZFSet.pair s δ ∧
      (∀ a ∈ ZFSet.omega.{u}, a ∈ b ↔ B (natSet ∅) v a) ∧
      ∀ t ∈ powersetIn V ZFSet.omega, t ∈ s ↔ H t v) (powersetIn V ZFSet.omega)
    (ZFSet.prod (powersetIn V (powersetIn V ZFSet.omega)) (aleph1In V)),
    pairSep_mem (by zfdef [hB, hH]) hR (prod_mem hRR h1), fun b s k ↦
      pair_mem_pairSep.trans ⟨?_, ?_⟩⟩
  · rintro ⟨hbR, -, δ, hδ, v, -, hv, s', hs', he, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := hrf.2 _ _ _ hv (hur hδ)
    exact ⟨_, ⟨_, hδ, rfl⟩, (hb hδ ((mem_powersetIn hω).mp hbR).2).mp h2,
      (hs hδ ((mem_powersetIn hR).mp hs').2).mp h3, rfl⟩
  · rintro ⟨T, ⟨δ, hk, rfl⟩, rfl, rfl, rfl⟩
    have hI := h.isIn ⟨k, hk, rfl⟩
    have h2 : (sys V U k).bad ⊆ ZFSet.omega := natSet_subset _
    have h3 : (sys V U k).hit ⊆ powersetIn V ZFSet.omega := hit_subset
    have h4 := (mem_powersetIn hR).mpr ⟨hI.hit, h3⟩
    exact ⟨(mem_powersetIn hω).mpr ⟨hI.bad, h2⟩, ZFSet.pair_mem_prod.mpr ⟨h4, hk⟩, k, hk, _,
      hP.mpr (h.real k hk).1, hur hk, _, h4, rfl, (hb hk h2).mpr rfl, (hs hk h3).mpr rfl⟩

/-- **All systems have a common double sequence of light tests.** -/
theorem exists_double_systems (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    ∃ g ∈ V, ∀ T ∈ systems V U, T.Double g := by
  have hω := omega_mem (M := V)
  let a : ZFSet.{u} := zfNat (encode ([] : List Str))
  have ha : a ∈ V := nat_mem _
  have hf {A : ZFSet.{u}} (hA : a ∈ A) : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) A
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) {a}) := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨a, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ hA⟩
  refine ⟨_, prod_mem (prod_mem hω hω) (singleton_mem ha), ?_⟩
  rintro _ ⟨δ, -, rfl⟩
  have hfT := hf (A := (sys V U δ).A) (zfNat_mem_natSet.mpr ⟨[], rfl⟩)
  refine ⟨hfT, fun i m ↦ ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hfT) (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩, ZFSet.mem_singleton.mpr rfl⟩)]
  refine mem_testsW.mpr ⟨⟨[], rfl⟩, ?_⟩
  have : listSet (encode ([] : List Str)) = ∅ :=
    Set.eq_empty_of_forall_notMem fun s ⟨l, hl, hs⟩ ↦ by
      rw [encode_injective hl] at hs
      cases hs
  rw [this]
  simp [weight]

end TopologyByExample.Forcing.RandomGuess.IsGround
