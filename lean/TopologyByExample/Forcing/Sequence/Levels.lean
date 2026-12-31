/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Sequence.BinaryAll
public import TopologyByExample.Forcing.Sequence.Finite

/-!
# Levels of the binary tree

All binary sequences of length `n` belong to one level. Encode each binary vector using
the finite-tuple code `zfFinSeq`. It determines a unique member of that level and the code
commutes with restriction.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The split, the common encoding and the integration of lemmas from `FSRandom.Exhaust`
were written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section BinaryLevels

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Level `n` of the binary tree: `{ s ∈ 2^{<ω} | dom s = n }`. -/
def rndLevel (n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => dom s = n) rndBinSeqs.{u}

theorem mem_rndLevel {n s : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
    s ∈ rndLevel n ↔ ZFSet.IsFunc n (zfNat.{u} 2) s := by
  unfold rndLevel rndBinSeqs
  rw [ZFSet.mem_sep, mem_finSeqs]
  constructor
  · rintro ⟨⟨m, _, hsF⟩, hdom⟩
    rw [dom_eq_of_isFunc hsF] at hdom
    exact hdom ▸ hsF
  · intro hsF
    exact ⟨⟨n, hn, hsF⟩, dom_eq_of_isFunc hsF⟩

theorem rndLevel_mem {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : rndLevel n ∈ M := by
  have hnM := TransitiveModel.trans (M := M) (TransitiveModel.omega_mem (M := M)) hn
  exact TransitiveModel.sep_mem_of_definable (((pureDelta0_dom_eq 0 1).toDefinable1
    [n] (by simp [hnM])).of_iff
      fun _ _ ↦ Iff.rfl) rndBinSeqs_mem

/-- Canonical `ZFSet` encoding of a finite binary vector `v : Fin n → Bool` as a function
`zfNat n → zfNat 2`. -/
def rndOfFinBool {n : ℕ} (v : Fin n → Bool) : ZFSet.{u} :=
  zfFinSeq n fun i ↦ if v i then zfNat.{u} 1 else ∅

theorem pair_mem_rndOfFinBool_iff {n : ℕ} (v : Fin n → Bool) (x b : ZFSet.{u}) :
    ZFSet.pair x b ∈ rndOfFinBool.{u} v ↔
      ∃ i : Fin n, x = zfNat.{u} i.val ∧ b = if v i then zfNat.{u} 1 else ∅ := by
  simp only [rndOfFinBool, mem_zfFinSeq_iff, ZFSet.pair_inj]

theorem rndOfFinBool_isFunc {n : ℕ} (v : Fin n → Bool) :
    ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) (rndOfFinBool.{u} v) := by
  refine ⟨fun pr hpr ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hpr
    refine ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩
    split
    · exact zfNat_one_mem_two
    · exact zero_mem_two
  obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp hx
  let i : Fin n := ⟨k, hk⟩
  refine ⟨_, (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨i, rfl, rfl⟩, fun b hb ↦ ?_⟩
  obtain ⟨j, he, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hb
  rw [show j = i from Fin.ext (zfNat_injective he).symm]

theorem rndOfFinBool_mem_rndLevel {n : ℕ} (v : Fin n → Bool) :
    rndOfFinBool.{u} v ∈ rndLevel (zfNat.{u} n) :=
  (mem_rndLevel (zfNat_mem_omega n)).mpr (rndOfFinBool_isFunc v)

theorem rndOfFinBool_mem_M {n : ℕ} (v : Fin n → Bool) : rndOfFinBool.{u} v ∈ M :=
  TransitiveModel.trans (rndLevel_mem (zfNat_mem_omega n)) (rndOfFinBool_mem_rndLevel v)

theorem mem_rndLevel_mem_binSeqs {n : ℕ} {s : ZFSet.{u}}
    (hs : s ∈ rndLevel (zfNat.{u} n)) : s ∈ rndBinSeqs.{u} :=
  ZFSet.sep_subset hs

theorem rndOfFinBool_mem_binSeqs {n : ℕ} (v : Fin n → Bool) :
    rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
  mem_rndLevel_mem_binSeqs (rndOfFinBool_mem_rndLevel v)

theorem mem_rndLevel_dom {n : ℕ} {s : ZFSet.{u}}
    (hs : s ∈ rndLevel (zfNat.{u} n)) : dom s = zfNat.{u} n :=
  (ZFSet.mem_sep.mp hs).2

theorem rnd_bool_eq_of_zf {b₁ b₂ : Bool}
    (h : (if b₁ then zfNat.{u} 1 else ∅) = (if b₂ then zfNat.{u} 1 else ∅)) : b₁ = b₂ := by
  cases b₁ <;> cases b₂
  · rfl
  · exact (Nat.zero_ne_one (zfNat_injective (a₁ := 0) (a₂ := 1) h)).elim
  · exact (Nat.zero_ne_one (zfNat_injective (a₁ := 0) (a₂ := 1) h.symm)).elim
  · rfl

theorem rndOfFinBool_injective {n : ℕ} :
    Function.Injective (rndOfFinBool.{u} (n := n)) := by
  intro v₁ v₂ hEq
  funext i
  have h1 : ZFSet.pair (zfNat.{u} i.val) (if v₁ i then zfNat.{u} 1 else ∅) ∈
      rndOfFinBool.{u} v₂ :=
    hEq ▸ (pair_mem_rndOfFinBool_iff v₁ _ _).mpr ⟨i, rfl, rfl⟩
  obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff v₂ _ _).mp h1
  have hij : i = j := Fin.ext (zfNat_injective hj)
  subst hij
  exact rnd_bool_eq_of_zf hb

theorem exists_rndOfFinBool {n : ℕ} {s : ZFSet.{u}}
    (hs : ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) s) :
    ∃ v : Fin n → Bool, s = rndOfFinBool.{u} v := by
  let v : Fin n → Bool := fun i =>
    open Classical in
    if ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∈ s then true else false
  refine ⟨v, ZFSet.ext fun pr => ?_⟩
  constructor
  · intro hpr
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hpr)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    have hi : i < n := zfNat_mem_iff.mp hx
    obtain ⟨bv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)
    have hbv : bv < 2 := zfNat_mem_iff.mp hb
    refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨i, hi⟩, rfl, ?_⟩
    dsimp only [v]
    rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
    · have hNot1 : ZFSet.pair (zfNat.{u} i) (zfNat.{u} 1) ∉ s := fun h1 => by
        have := zfNat_injective ((isFunction_of_isFunc hs).2 _ _ _ hpr h1); omega
      simp only [hNot1, ↓reduceIte, Bool.false_eq_true]; rfl
    · simp only [hpr, ↓reduceIte]
  · intro hpr
    obtain ⟨x, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc v).1 hpr)
    obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hpr
    dsimp only [v]
    by_cases h1 : ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∈ s
    · simp only [h1, ↓reduceIte]
    · simp only [h1, ↓reduceIte, Bool.false_eq_true]
      obtain ⟨b, hib, _⟩ := hs.2 (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
      obtain ⟨bv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (ZFSet.pair_mem_prod.mp (hs.1 hib)).2)
      have hbv : bv < 2 := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hs.1 hib)).2
      rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
      · exact hib
      · exact (h1 hib).elim

theorem rndOfFinBool_restrict {m n : ℕ} (hmn : m ≤ n) (v : Fin n → Bool) :
    restrict (rndOfFinBool.{u} v) (zfNat.{u} m) =
      rndOfFinBool.{u} (fun i : Fin m => v ⟨i.val, lt_of_lt_of_le i.isLt hmn⟩) := by
  ext pr
  constructor
  · intro hpr
    obtain ⟨hprV, x, hx, b, rfl⟩ := mem_restrict.mp hpr
    obtain ⟨j, hxj, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hprV
    subst hxj
    have hjm : j.val < m := zfNat_mem_iff.mp hx
    exact (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨j.val, hjm⟩, rfl, rfl⟩
  · intro hpr
    obtain ⟨x, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc _).1 hpr)
    obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp hpr
    exact mem_restrict.mpr
      ⟨(pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨i.val, lt_of_lt_of_le i.isLt hmn⟩, rfl, rfl⟩,
       zfNat i.val, zfNat_mem_iff.mpr i.isLt, _, rfl⟩

end BinaryLevels

end TopologyByExample.Forcing
