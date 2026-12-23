/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.Catching
public import TopologyByExample.Forcing.AlphaModels.FairStep
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Fair sequences of sets of natural numbers

A sequence `x η`, for `η < ω₁`, of sets of natural numbers in a model is fair if for each `ε > 0`
and each set of finite measures in the model which has elements supported arbitrarily far out,
from some index on some measure in the set gives `x η` at least the measure of the complement,
up to `ε`.

Let `A` be a relation in the model between stems and finite measures which no assignment of sets of
finite weight avoids. Then from some index on, for each assignment there is a pair in `A` whose
stem respects the assignment and whose measure gives `x η` almost half of its mass
(`Fair.exists_index`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet
open scoped ENNReal

/-- The member of the sequence coded by `X` with index `η`. -/
@[expose] def row (X η : ZFSet.{u}) : Set ℕ := {n | ZFSet.pair η (zfNat n) ∈ X}

/-- From some index on, the sequence `X` almost balances some member of each set of finite measures
in the model which has members on all final segments. -/
@[expose] def Fair (N : Set ZFSet.{u}) (X O : ZFSet.{u}) : Prop :=
  ∀ b : ℕ, ∀ T ∈ reals N, (∀ m, ∃ f : Code, IsCode m f ∧ encode f ∈ T) →
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∃ f : Code, encode f ∈ T ∧ Lin zeroCode zeroCode f (b + 1) (row X η)

/-- One of two members of an ordinal lies above both. -/
theorem exists_above {O ξ₁ ξ₂ : ZFSet.{u}} (hO : ZFSet.IsOrdinal O) (h₁ : ξ₁ ∈ O) (h₂ : ξ₂ ∈ O) :
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ξ₁ ∈ η ∧ ξ₂ ∈ η := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem h₁) (hO.mem h₂) with h | rfl | h
  · exact ⟨ξ₂, h₂, fun η hη h' ↦ ⟨(hO.mem hη).isTransitive _ h' h, h'⟩⟩
  · exact ⟨ξ₁, h₁, fun η _ h' ↦ ⟨h', h'⟩⟩
  · exact ⟨ξ₁, h₁, fun η hη h' ↦ ⟨h', (hO.mem hη).isTransitive _ h' h⟩⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X : ZFSet.{u}}

/-- The members of the sequence belong to the model. -/
theorem row_mem (hX : X ∈ N) {η : ZFSet.{u}} (hη : η ∈ N) : row X η ∈ reals N :=
  mem_reals (P := fun n ↦ ZFSet.pair η n ∈ X) (by zfdef) fun _ ↦ Iff.rfl

private theorem row_spec {η : ZFSet.{u}} {S : Set ℕ} :
    (∀ j ∈ ZFSet.omega.{u}, j ∈ natSet S ↔ ZFSet.pair η j ∈ X) ↔ S = row X η := by
  constructor
  · intro h
    ext n
    exact zfNat_mem_natSet.symm.trans (h _ (zfNat_mem_omega n))
  · rintro rfl j hj
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact zfNat_mem_natSet

private theorem mem_pow {p : ZFSet.{u}} (hp : p ∈ powersetIn N ZFSet.omega.{u}) :
    ∃ G ∈ reals N, p = natSet G := by
  obtain ⟨hp, hpw⟩ := (mem_powersetIn omega_mem).mp hp
  obtain ⟨G, rfl⟩ := exists_natSet hpw
  exact ⟨G, hp, rfl⟩

private theorem natSet_mem_pow {G : Set ℕ} (hG : G ∈ reals N) :
    natSet.{u} G ∈ powersetIn N ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hG, natSet_subset G⟩

/-- One index serves for all sections of a set of the model. -/
theorem Fair.sections (h : Fair N X (aleph1In N)) (hX : X ∈ N) (b : ℕ) {S : Set ℕ}
    (hS : S ∈ reals N) : ∃ ξ ∈ aleph1In N, ∀ n,
      (∀ m, ∃ f : Code, IsCode m f ∧ Nat.pair n (encode f) ∈ S) → ∀ η ∈ aleph1In N, ξ ∈ η →
        ∃ f : Code, Nat.pair n (encode f) ∈ S ∧ Lin zeroCode zeroCode f (b + 1) (row X η) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hpw := powersetIn_mem hw
  have hS' : natSet S ∈ N := hS
  have hSa : Ar (reals N) fun n : ℕ ↦ n ∈ S := by simpa [Ar] using hS
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  obtain ⟨D, hD, hDi⟩ := exists_definable (R := fun G _ (n : ℕ) ↦ ∃ f : Code, n = encode f ∧
    Lin zeroCode zeroCode f (b + 1) G) (PAr.ex (P := fun G _ (n : ℕ) (f : Code) ↦ n = encode f ∧
      Lin zeroCode zeroCode f (b + 1) G) (PAr.and (by parith) (par_lin.{u}.comp
        (f := fun p : ℕ × Code ↦ ((zeroCode, zeroCode, p.2), b + 1)) (by parith))))
  have hD := hD N
  let Z : Set ℕ := {n | ∀ m, ∃ f : Code, IsCode m f ∧ Nat.pair n (encode f) ∈ S}
  have hZ : Z ∈ reals N := by
    have : Ar (reals N) fun n : ℕ ↦ ∀ m : ℕ, ∃ f : Code, IsCode m f ∧
        Nat.pair n (encode f) ∈ S := by
      obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Code → Prop, Ar (reals N) Q ∧ ∀ m f, IsCode m f ↔ Q (m, f) :=
        ⟨_, ar_isCode h𝒩, fun _ _ ↦ Iff.rfl⟩
      simp only [h]
      arith h𝒩 [hQ, hSa, Primrec₂.natPair]
    simpa [Ar, Z] using this
  have hZ' : natSet Z ∈ N := hZ
  obtain ⟨ξ, hξ, hξ'⟩ := exists_uniform (N := N) (I := ZFSet.omega) (P := fun n ξ ↦
    n ∈ natSet Z → ∀ η ∈ aleph1In N, ξ ∈ η → ∃ x ∈ powersetIn N ZFSet.omega.{u},
      (∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ZFSet.pair η j ∈ X) ∧ ∃ j ∈ ZFSet.omega.{u},
        ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n j) c ∈ π ∧ c ∈ natSet S ∧ D j x x)
    hw isCountableIn_omega (by zfdef [hD]) (fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      by_cases hnZ : n ∈ Z
      swap
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun h ↦
          (hnZ (zfNat_mem_natSet.mp h)).elim⟩
      have hT : {j | Nat.pair n j ∈ S} ∈ reals N := by
        have : Ar (reals N) fun j : ℕ ↦ Nat.pair n j ∈ S := by
          arith h𝒩 [hSa, Primrec₂.natPair]
        simpa [Ar] using this
      obtain ⟨ξ, hξ, hc⟩ := h b _ hT hnZ
      refine ⟨ξ, hξ, fun _ η hη hlt ↦ ?_⟩
      obtain ⟨f, hf, hl⟩ := hc η hη hlt
      exact ⟨_, natSet_mem_pow (row_mem hX (TransitiveModel.trans hO hη)), row_spec.mpr rfl,
        _, zfNat_mem_omega (encode f), _, zfNat_mem_omega _, (hpi _ _ _).mpr rfl,
        zfNat_mem_natSet.mpr hf, (hDi _ _ _).mpr ⟨_, by simp, f, rfl, hl⟩⟩)
    fun n _ ξ _ ξ' _ hlt hP hn η hη hη' ↦
      hP hn η hη ((isOrdinal_aleph1In.mem hη).isTransitive _ hη' hlt)
  refine ⟨ξ, hξ, fun n hn η hη hlt ↦ ?_⟩
  obtain ⟨x, hx, hxr, j, hj, c, hc, hp, hcS, hd⟩ := hξ' _ (zfNat_mem_omega n)
    (zfNat_mem_natSet.mpr hn) η hη hlt
  obtain ⟨G, -, rfl⟩ := mem_pow hx
  obtain rfl := row_spec.mp hxr
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
  obtain ⟨j', hj', f, rfl, hl⟩ := (hDi _ _ _).mp hd
  obtain rfl : j = encode f := by simpa using hj'
  obtain rfl := (hpi _ _ _).mp hp
  exact ⟨f, zfNat_mem_natSet.mp hcS, hl⟩

/-- The assignment codes sets of finite weight. -/
@[expose] def Small (φ : Set ℕ) : Prop := ∀ u, weight (Av φ u) ≠ ∞

/-- For each assignment, and each member of the sequence with index above `ξ`, there is a measure
allowed by `A` which is at least as good as `f` up to `1 / k`. -/
private def Wit (N : Set ZFSet.{u}) [TransitiveModel N] (X : ZFSet.{u}) (A : Set ℕ) (q : Ask)
    (ξ : ZFSet.{u}) : Prop :=
  ∀ η ∈ aleph1In N, ξ ∈ η → ∀ φ ∈ reals N, Small φ → ∃ p : List Str × Code,
    (Reach (Av φ) q.1.1 p.1 ∧ IsCode q.1.2 p.2 ∧ encode p ∈ A) ∧
      Lin q.2.1 zeroCode p.2 q.2.2 (row X η)

private theorem par_small' : PAr.{u} fun G _ (_ : ℕ) ↦ Small G :=
  PAr.all (P := fun G _ (_ : ℕ) u ↦ weight (Av G u) ≠ ∞)
    ((par_small (F := fun G _ u ↦ Av G u) (par_av_left .fst .snd)).comp .snd)

private theorem par_reach : PAr.{u} fun G U (p : Ask × List Str × Code) ↦
    Reach (Av G) p.1.1.1 p.2.1 ∧ IsCode p.1.1.2 p.2.2 ∧ encode p.2 ∈ U := by
  have h1 : PAr.{u} fun G _ (p : Ask × List Str × Code) ↦ ∀ x : List Str × Str,
      p.1.1.1 <+: x.1 → x.1 ++ [x.2] <+: p.2.1 → ¬ x.2 ∈ Av G x.1 :=
    PAr.all (P := fun G _ (p : Ask × List Str × Code) (x : List Str × Str) ↦
      p.1.1.1 <+: x.1 → x.1 ++ [x.2] <+: p.2.1 → ¬ x.2 ∈ Av G x.1)
      (PAr.imp (PAr.listPrefix (by parith) (by parith)) (PAr.imp
        (PAr.listPrefix (by parith) (by parith)) (PAr.not (par_av_left (by parith) (by parith)))))
  have h2 : PAr.{u} fun _ _ (p : Ask × List Str × Code) ↦ IsCode p.1.1.2 p.2.2 :=
    par_isCode.comp (f := fun p : Ask × List Str × Code ↦ (p.1.1.2, p.2.2)) (by parith)
  refine (PAr.and (PAr.and (PAr.listPrefix (f := fun p : Ask × List Str × Code ↦ p.1.1.1)
    (g := fun p ↦ p.2.1) (by parith) (by parith)) h1) (h2.and (PAr.mem_right
      (f := fun p : Ask × List Str × Code ↦ encode p.2) (by parith)))).of_iff
      fun G U p ↦ ?_
  simp only [Reach, Prod.forall]

private theorem exists_wit (hX : X ∈ N) {A : Set ℕ} (hA : A ∈ reals N) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N P ∧
      ∀ q ξ, P (zfNat (encode q)) ξ ↔ Wit N X A q ξ := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hpw := powersetIn_mem hw
  have hA' : natSet A ∈ N := hA
  have h0 : (zfNat.{u} 0) ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 0)
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  obtain ⟨D₀, hD₀, hi₀⟩ := exists_definable par_small'.{u}
  obtain ⟨D₁, hD₁, hi₁⟩ := exists_definable par_reach.{u}
  obtain ⟨D₂, hD₂, hi₂⟩ := exists_definable (par_lin.{u}.comp
    (f := fun p : Ask × List Str × Code ↦ ((p.1.2.1, zeroCode, p.2.2), p.1.2.2)) (by parith))
  have hD₀ := hD₀ N
  have hD₁ := hD₁ N
  have hD₂ := hD₂ N
  refine ⟨fun n ξ ↦ ∀ η ∈ aleph1In N, ξ ∈ η → ∀ φ ∈ powersetIn N ZFSet.omega.{u},
    D₀ (zfNat 0) φ φ → ∃ x ∈ powersetIn N ZFSet.omega.{u},
      (∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ZFSet.pair η j ∈ X) ∧ ∃ j ∈ ZFSet.omega.{u},
        ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n j) c ∈ π ∧ D₁ c φ (natSet A) ∧ D₂ c x x,
    by zfdef [hD₀, hD₁, hD₂], fun q ξ ↦ forall₃_congr fun η hη _ ↦ ?_⟩
  have hs (G : Set ℕ) : D₀ (zfNat 0) (natSet G) (natSet G) ↔ Small G :=
    (hi₀ _ _ _).trans (by simp)
  constructor
  · intro h φ hφ hφs
    obtain ⟨x, hx, hxr, j, hj, c, hc, hp, h1, h2⟩ := h _ (natSet_mem_pow hφ) ((hs φ).mpr hφs)
    obtain ⟨G, -, rfl⟩ := mem_pow hx
    obtain rfl := row_spec.mp hxr
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain rfl := (hpi _ _ _).mp hp
    obtain ⟨a, ha, h1⟩ := (hi₁ _ _ _).mp h1
    obtain ⟨a', ha', h2⟩ := (hi₂ _ _ _).mp h2
    obtain rfl := Option.some_injective _ (ha.symm.trans ha')
    obtain ⟨q', p⟩ := a
    obtain rfl : q = q' := by
      rw [Encodable.decode_prod_val, Nat.unpair_pair, encodek] at ha
      simp only [Option.bind_some, Option.map_eq_some_iff, Prod.mk.injEq] at ha
      obtain ⟨_, -, h, -⟩ := ha
      exact h
    exact ⟨p, h1, h2⟩
  · intro h φ hφ hφs
    obtain ⟨φ, hφ', rfl⟩ := mem_pow hφ
    obtain ⟨p, h1, h2⟩ := h φ hφ' ((hs φ).mp hφs)
    have hd : decode (Nat.pair (encode q) (encode p)) = some (q, p) := encodek (q, p)
    exact ⟨_, natSet_mem_pow (row_mem hX (TransitiveModel.trans hO hη)), row_spec.mpr rfl,
      _, zfNat_mem_omega (encode p), _, zfNat_mem_omega _, (hpi _ _ _).mpr rfl,
      (hi₁ _ _ _).mpr ⟨_, hd, h1⟩, (hi₂ _ _ _).mpr ⟨_, hd, h2⟩⟩

private theorem Wit.mono {A : Set ℕ} {q : Ask} {ξ ξ' : ZFSet.{u}} (h : Wit N X A q ξ)
    (hξ : ξ ∈ ξ') : Wit N X A q ξ' := fun η hη hlt ↦
  h η hη ((isOrdinal_aleph1In.mem hη).isTransitive _ hlt hξ)

/-- The measure `f` is good for the stem: for almost all indices each assignment allows a measure
which is as good as `f` up to `1 / k`. -/
private def Good (N : Set ZFSet.{u}) [TransitiveModel N] (X : ZFSet.{u}) (A : Set ℕ)
    (q : Ask) : Prop :=
  IsCode q.1.2 q.2.1 ∧ 0 < q.2.2 ∧ ∃ ξ ∈ aleph1In N, Wit N X A q ξ

private theorem ar_good (hX : X ∈ N) {A : Set ℕ} (hA : A ∈ reals N) :
    Ar (reals N) (Good N X A) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hO : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨P, hP, hPi⟩ := exists_wit hX hA
  let S : Set ℕ := {n | ∃ ξ ∈ aleph1In N, P (zfNat n) ξ}
  have hS : S ∈ reals N := mem_reals (P := fun n ↦ ∃ ξ ∈ aleph1In N, P n ξ) (by zfdef [hP])
    fun _ ↦ Iff.rfl
  have hSa : Ar (reals N) fun n : ℕ ↦ n ∈ S := by simpa [Ar] using hS
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Code → Prop, Ar (reals N) Q ∧ ∀ m f, IsCode m f ↔ Q (m, f) :=
    ⟨_, ar_isCode h𝒩, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals N) fun q : Ask ↦ Q (q.1.2, q.2.1) ∧ 0 < q.2.2 ∧ encode q ∈ S := by
    arith h𝒩 [hQ, hSa]
  exact this.of_iff fun q ↦ and_congr (h _ _).symm (and_congr_right fun _ ↦
    exists_congr fun ξ ↦ and_congr_right fun _ ↦ hPi q ξ)

/-- One index serves for all good measures. -/
private theorem exists_wit_index (hX : X ∈ N) {A : Set ℕ} (hA : A ∈ reals N) :
    ∃ ξ ∈ aleph1In N, ∀ q, Good N X A q → Wit N X A q ξ := by
  have hO : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨P, hP, hPi⟩ := exists_wit hX hA
  let S : Set ℕ := {n | ∃ q, n = encode q ∧ Good N X A q}
  have hS : S ∈ reals N := by
    have h𝒩 : ArithClosed (reals N) := arithClosed_reals
    have hg := ar_good hX hA
    have : Ar (reals N) fun n : ℕ ↦ ∃ q : Ask, n = encode q ∧ Good N X A q := by arith h𝒩 [hg]
    simpa [Ar, S] using this
  have hS' : natSet S ∈ N := hS
  obtain ⟨ξ, hξ, h⟩ := exists_uniform (N := N) (I := ZFSet.omega)
    (P := fun n ξ ↦ n ∈ natSet S → P n ξ) omega_mem isCountableIn_omega (by zfdef [hP])
    (fun n hn ↦ by
      by_cases hnS : n ∈ natSet S
      · obtain ⟨-, _, ⟨q, rfl, hq⟩, rfl⟩ := ZFSet.mem_sep.mp hnS
        obtain ⟨-, -, ξ, hξ, hW⟩ := hq
        exact ⟨ξ, hξ, fun _ ↦ (hPi q ξ).mpr hW⟩
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun h ↦ (hnS h).elim⟩)
    fun n _ ξ _ ξ' _ hlt hP' hnS ↦ by
      obtain ⟨-, _, ⟨q, rfl, hq⟩, rfl⟩ := ZFSet.mem_sep.mp hnS
      exact (hPi q ξ').mpr (((hPi q ξ).mp (hP' hnS)).mono hlt)
  exact ⟨ξ, hξ, fun q hq ↦ (hPi q ξ).mp (h _ (zfNat_mem_omega _)
    (zfNat_mem_natSet.mpr ⟨q, rfl, hq⟩))⟩

/-- Limits of good measures are good. -/
private theorem good_step (h : Fair N X (aleph1In N)) (hX : X ∈ N) {A : Set ℕ} (hA : A ∈ reals N)
    {m K : ℕ} {v : List Str} {f : Code} (hK : 0 < K) (hf : IsCode m f)
    (hE : ∀ W, ∃ E, IsCode W E ∧ Next (Good N X A) m v K f W E) :
    Good N X A ((v, m), f, K) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hN := ar_next h𝒩 (ar_good hX hA) m v K f
  obtain ⟨ξ₁, hξ₁, h1⟩ := h.sections hX (4 * K - 1) hN
  obtain ⟨ξ₂, hξ₂, h2⟩ := exists_wit_index hX hA
  obtain ⟨ξ, hξ, habove⟩ := exists_above (isOrdinal_aleph1In (M := N)) hξ₁ hξ₂
  have hmem (W : ℕ) (E : Code) : Nat.pair W (encode E) ∈
      {n | ∃ a : ℕ × Code, decode n = some a ∧ Next (Good N X A) m v K f a.1 a.2} ↔
        Next (Good N X A) m v K f W E := by
    have hd : decode (Nat.pair W (encode E)) = some (W, E) := encodek (W, E)
    constructor
    · rintro ⟨a, ha, h⟩
      obtain rfl := Option.some_injective _ (hd.symm.trans ha)
      exact h
    · exact fun h ↦ ⟨_, hd, h⟩
  refine ⟨hf, hK, ξ, hξ, fun η hη hlt φ hφ hφs ↦ ?_⟩
  obtain ⟨hlt₁, hlt₂⟩ := habove η hη hlt
  obtain ⟨W, hW⟩ := exists_tail_le (hφs v) (K + 4)
  obtain ⟨E, hE', hEl⟩ := h1 W (fun m' ↦ by
    obtain ⟨E, hE, c, hc, hok⟩ := hE (max W m')
    exact ⟨E, hE.mono (le_max_right _ _), (hmem _ _).mpr ⟨c, fun p hp ↦
      ⟨(le_max_left _ _).trans (hc p hp).1, (hc p hp).2⟩, hok⟩⟩) η hη hlt₁
  obtain ⟨c, hc, hok⟩ := (hmem _ _).mp hE'
  obtain ⟨p, hp, hpd, hl⟩ := hok (row X η) _ hW
  obtain ⟨hpW, hpg⟩ := hc p hp
  obtain ⟨t, ⟨hr, hti, htA⟩, hl'⟩ := h2 _ hpg η hη hlt₂ φ hφ hφs
  refine ⟨t, ⟨(Reach.step fun h ↦ hpd ⟨h, hpW⟩).trans hr fun _ ↦ subset_rfl, hti, htA⟩,
    hl.1, by simp [zeroCode], hl'.2.2.1, hK, ?_⟩
  have e1 := hl.2.2.2.2
  have e2 := hl'.2.2.2.2
  have e3 := hEl.2.2.2.2
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  rw [show 4 * K - 1 + 1 = 4 * K by omega] at e3
  simp only [net_zeroCode, add_zero] at e1 e2 e3 ⊢
  push_cast at e1 e2 e3
  have e4 : (1 : ℝ) / K = 1 / (2 * K) + 1 / (4 * K) + 1 / (4 * K) := by field_simp; ring
  linarith

/-- Suppose that no assignment avoids the relation `A` at the stem `s`. Then for almost all members
of the sequence each assignment allows a measure in `A` which gives this member almost half of its
mass. The bound for the index depends only on `A` and on the error. -/
theorem Fair.exists_index (h : Fair N X (aleph1In N)) (hX : X ∈ N) {A : Set ℕ} (hA : A ∈ reals N)
    (b : ℕ) : ∃ ξ ∈ aleph1In N, ∀ s : List Str,
      (∀ m, ∀ φ ∈ reals N, Small φ → ∃ p : List Str × Code,
        Reach (Av φ) s p.1 ∧ IsCode m p.2 ∧ encode p ∈ A) →
      ∀ η ∈ aleph1In N, ξ ∈ η → ∀ φ ∈ reals N, Small φ → ∃ p : List Str × Code,
        Reach (Av φ) s p.1 ∧ encode p ∈ A ∧ Lin zeroCode zeroCode p.2 (b + 1) (row X η) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hg := ar_good hX hA
  have hT : Ar (reals N) fun p : List Str × Code ↦ ∃ m k : ℕ, 2 * b + 2 ≤ k ∧
      Good N X A ((p.1, m), p.2, k) := by
    arith h𝒩 [hg]
  obtain ⟨ξ₁, hξ₁, h1⟩ := h.sections hX (2 * b + 1) hT
  obtain ⟨ξ₂, hξ₂, h2⟩ := exists_wit_index hX hA
  obtain ⟨ξ, hξ, habove⟩ := exists_above (isOrdinal_aleph1In (M := N)) hξ₁ hξ₂
  refine ⟨ξ, hξ, fun s hs η hη hlt φ hφ hφs ↦ ?_⟩
  obtain ⟨hlt₁, hlt₂⟩ := habove η hη hlt
  obtain ⟨f, ⟨a, ha, m, k, hk, hgk⟩, hfl⟩ := h1 (encode s) (fun m ↦ by
    obtain ⟨f, k, hk, hgk⟩ := exists_good h𝒩 hg (A := fun t i ↦ encode (t, i) ∈ A) (m := m)
      (fun _ _ _ h ↦ h.1)
      (fun v f k hk hf hA ↦ ⟨hf, hk, ∅, omega_subset_aleph1In ZFSet.omega_zero,
        fun η _ _ φ _ _ ↦ ⟨(v, f), ⟨.refl _ _, hf, hA⟩, hf.1, by simp [zeroCode], hf.1, hk, by
          simp⟩⟩)
      (fun v f K hK hf hE ↦ good_step h hX hA hK hf hE) (K₀ := 2 * b + 2) (by omega) (s := s)
      fun φ hφ hφs ↦ by
        obtain ⟨p, hp⟩ := hs m _ (ofPair_mem h𝒩 [] hφ) fun u ↦ by rw [av_ofPair]; exact hφs u
        have : Av (ofPair [] φ) = φ := funext (av_ofPair [] φ)
        rw [this] at hp
        exact ⟨p.1, p.2, hp⟩
    exact ⟨f, hgk.1, (s, f), encodek (s, f), m, k, hk, hgk⟩) η hη hlt₁
  obtain rfl := Option.some_injective _ ((encodek (s, f)).symm.trans ha)
  obtain ⟨p, ⟨hr, -, hpA⟩, hl⟩ := h2 _ hgk η hη hlt₂ φ hφ hφs
  refine ⟨p, hr, hpA, by simp [zeroCode], by simp [zeroCode], hl.2.2.1, by omega, ?_⟩
  have e1 := hl.2.2.2.2
  have e2 := hfl.2.2.2.2
  simp only [net_zeroCode, add_zero] at e1 e2 ⊢
  have e3 : (1 : ℝ) / k ≤ 1 / (2 * b + 2) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast hk)
  push_cast at e2 ⊢
  have e4 : (1 : ℝ) / (b + 1) = 1 / (2 * b + 2) + 1 / (2 * b + 1 + 1) := by field_simp; ring
  linarith

end TopologyByExample.Forcing.SummableLaver
