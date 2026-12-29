/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.Arithmetic.Choice
import TopologyByExample.Forcing.Model.Naturals

/-!
# Relations given by bounded formulas are arithmetical

Let `N` be a countable elementary submodel. A relation between natural numbers is given by a bounded
formula with parameters in `N` if and only if it is arithmetical in sets of natural numbers in `N`.
In particular, double sequences of natural numbers in `N` are arithmetical.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable

variable {W : Set ZFSet.{u}} [TransitiveModel W] {θ N : ZFSet.{u}}

/-- Substitution of variables in bounded definitions. -/
theorem bdef_reindex {P : (ℕ → ZFSet.{u}) → Prop} (h : BDef N P) (f : ℕ → ℕ) :
    BDef N fun ρ ↦ P fun i ↦ ρ (f i) := by
  obtain ⟨R, ν, hR, hν, e⟩ := h
  refine ⟨_, ν, hR.reindex fun n ↦ if n % 2 = 0 then 2 * f (n / 2) else n, hν, fun ρ ↦ ?_⟩
  change P (fun i ↦ ρ (f i)) ↔ _
  rw [e]
  apply iff_of_eq
  congr 1
  funext n
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' n
  · simp [interleave_even]
  · have h1 : ¬ (2 * k + 1) % 2 = 0 := by omega
    simp only [Function.comp_apply, h1, ↓reduceIte, interleave_odd]

/-- Codes of quintuples of natural numbers. -/
private def code (p : ℕ × ℕ × ℕ × ℕ × ℕ) : ℕ :=
  Nat.pair p.1 (Nat.pair p.2.1 (Nat.pair p.2.2.1 (Nat.pair p.2.2.2.1 p.2.2.2.2)))

private theorem exists_split (hm : ArithModel W θ N) : ∃ E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} →
    Prop, BDef N (fun ρ ↦ E (ρ 0) (ρ 1) (ρ 2)) ∧ ∀ q a b : ℕ, E (zfNat q) (zfNat a) (zfNat b) ↔
      q = Nat.pair a b := by
  obtain ⟨π, hπ⟩ := exists_program.{u} (Primrec.nat_iff.mp (Primrec.fst.comp .unpair))
  obtain ⟨π', hπ'⟩ := exists_program.{u} (Primrec.nat_iff.mp (Primrec.snd.comp .unpair))
  have h1 := hm.nat π
  have h2 := hm.nat π'
  have hp := hm.prim
  have hne := hm.nonempty
  refine ⟨fun q a b ↦ ZFSet.pair (zfNat π) (ZFSet.pair q a) ∈ primSet ∧
    ZFSet.pair (zfNat π') (ZFSet.pair q b) ∈ primSet, by bdef hne, fun q a b ↦ ?_⟩
  simp only [hπ, hπ']
  constructor
  · rintro ⟨rfl, rfl⟩
    simp
  · rintro rfl
    simp

/-- **Relations given by bounded formulas are arithmetical.** -/
theorem ar_of_bdef (hm : ArithModel W θ N)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : BDef N fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :
    Ar (reals N) fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦
      R (zfNat p.1) (zfNat p.2.1) (zfNat p.2.2.1) (zfNat p.2.2.2.1) (zfNat p.2.2.2.2) := by
  have hne := hm.nonempty
  have hω := hm.omega
  obtain ⟨E, hE, hEp⟩ := exists_split hm
  have h1 := hm.real (R := fun q ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ q₁ ∈ ZFSet.omega.{u},
    ∃ b ∈ ZFSet.omega.{u}, ∃ q₂ ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u}, ∃ q₃ ∈ ZFSet.omega.{u},
    ∃ d ∈ ZFSet.omega.{u}, ∃ e ∈ ZFSet.omega.{u}, E q a q₁ ∧ E q₁ b q₂ ∧ E q₂ c q₃ ∧ E q₃ d e ∧
      R a b c d e) (by
    have e1 : BDef N fun ρ ↦ E (ρ 8) (ρ 7) (ρ 6) :=
      bdef_reindex hE fun | 0 => 8 | 1 => 7 | _ => 6
    have e2 : BDef N fun ρ ↦ E (ρ 6) (ρ 5) (ρ 4) :=
      bdef_reindex hE fun | 0 => 6 | 1 => 5 | _ => 4
    have e3 : BDef N fun ρ ↦ E (ρ 4) (ρ 3) (ρ 2) :=
      bdef_reindex hE fun | 0 => 4 | 1 => 3 | _ => 2
    have e4 : BDef N fun ρ ↦ E (ρ 2) (ρ 1) (ρ 0) :=
      bdef_reindex hE fun | 0 => 2 | 1 => 1 | _ => 0
    have e5 : BDef N fun ρ ↦ R (ρ 7) (ρ 5) (ρ 3) (ρ 1) (ρ 0) :=
      bdef_reindex hR fun | 0 => 7 | 1 => 5 | 2 => 3 | 3 => 1 | _ => 0
    bdef hne [e1, e2, e3, e4, e5])
  simp only [exists_mem_omega, hEp] at h1
  have hA := hm.arithClosed
  have h2 := (ar_mem h1).comp hA (f := code) (by unfold code; arith hA [Primrec₂.natPair])
  refine h2.of_iff fun p ↦ ⟨?_, fun h ↦ ⟨_, _, _, _, _, _, _, _, rfl, rfl, rfl, rfl, h⟩⟩
  rintro ⟨a, q₁, b, q₂, c, q₃, d, e, h1, rfl, rfl, rfl, h⟩
  simp only [code, Nat.pair_eq_pair] at h1
  obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := h1
  exact h

/-- A relation on natural numbers belonging to the submodel is arithmetical in its reals. -/
theorem ar_pair_mem (hm : ArithModel W θ N) {r : ZFSet.{u}} (hr : r ∈ N) :
    Ar (reals N) fun p : ℕ × ℕ ↦ ZFSet.pair (zfNat p.1) (zfNat p.2) ∈ r := by
  have ha := hm.arithClosed
  have hne := hm.nonempty
  have h := ar_of_bdef hm (R := fun i j _ _ _ ↦ ZFSet.pair i j ∈ r) (by bdef hne)
  exact h.comp ha (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (by arith ha)

/-- **Arithmetical relations are given by bounded formulas.** -/
theorem exists_bdef (hm : ArithModel W θ N) {Q : ℕ × ℕ × ℕ × ℕ × ℕ → Prop}
    (hQ : Ar (reals N) Q) : ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      BDef N (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) ∧ ∀ a b c d e : ℕ,
        R (zfNat a) (zfNat b) (zfNat c) (zfNat d) (zfNat e) ↔ Q (a, b, c, d, e) := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hA := hm.arithClosed
  obtain ⟨E, hE, hEp⟩ := exists_split hm
  have hS : {n | ∃ s, encode s = n ∧ Q s} ∈ reals N := by
    have : Ar (reals N) fun n : ℕ ↦ ∃ s : ℕ × ℕ × ℕ × ℕ × ℕ, encode s = n ∧ Q s := by
      arith hA [hQ]
    unfold Ar at this
    simpa using this
  generalize hG : {n | ∃ s, encode s = n ∧ Q s} = G at hS
  have hGN : natSet.{u} G ∈ N := hS
  refine ⟨fun a b c d e ↦ ∃ q ∈ ZFSet.omega.{u}, ∃ q₁ ∈ ZFSet.omega.{u}, ∃ q₂ ∈ ZFSet.omega.{u},
    ∃ q₃ ∈ ZFSet.omega.{u}, E q a q₁ ∧ E q₁ b q₂ ∧ E q₂ c q₃ ∧ E q₃ d e ∧ q ∈ natSet G, ?_,
    fun a b c d e ↦ ?_⟩
  · have e1 : BDef N fun ρ ↦ E (ρ 3) (ρ 4) (ρ 2) :=
      bdef_reindex hE fun | 0 => 3 | 1 => 4 | _ => 2
    have e2 : BDef N fun ρ ↦ E (ρ 2) (ρ 5) (ρ 1) :=
      bdef_reindex hE fun | 0 => 2 | 1 => 5 | _ => 1
    have e3 : BDef N fun ρ ↦ E (ρ 1) (ρ 6) (ρ 0) :=
      bdef_reindex hE fun | 0 => 1 | 1 => 6 | _ => 0
    have e4 : BDef N fun ρ ↦ E (ρ 0) (ρ 7) (ρ 8) :=
      bdef_reindex hE fun | 0 => 0 | 1 => 7 | _ => 8
    bdef hne [e1, e2, e3, e4]
  · simp only [exists_mem_omega, hEp, zfNat_mem_natSet, ← hG]
    constructor
    · rintro ⟨_, _, _, _, rfl, rfl, rfl, rfl, s, hs, h⟩
      obtain rfl : s = (a, b, c, d, e) := encode_injective hs
      exact h
    · exact fun h ↦ ⟨_, _, _, _, rfl, rfl, rfl, rfl, _, rfl, h⟩

/-- Double sequences of codes in a submodel are arithmetical. -/
theorem exists_double_values (hm : ArithModel W θ N) {A : Set ℕ} {g : ZFSet.{u}} (hg : g ∈ N)
    (hgf : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) (natSet A) g) : ∃ c : ℕ → ℕ → ℕ,
      (∀ i m : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat (c i m) ∧ c i m ∈ A) ∧
        Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ c p.1.1 p.1.2 = p.2 := by
  have h𝒩 := hm.arithClosed
  have hval (i m : ℕ) : ∃ a : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat a ∧ a ∈ A := by
    have h1 := apply_mem_codomain hgf (ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (natSet_subset _ h1)
    exact ⟨a, ha, zfNat_mem_natSet.mp (ha ▸ h1)⟩
  choose c hc hcA using hval
  refine ⟨c, fun i m ↦ ⟨hc i m, hcA i m⟩, ?_⟩
  have hgn := isFunction_of_isFunc hgf
  have hgm (i m b : ℕ) : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) (zfNat b) ∈ g ↔
      c i m = b := by
    have hp := pair_apply_mem hgn (a := ZFSet.pair (zfNat i) (zfNat m)) (by
      rw [dom_eq_of_isFunc hgf]
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
    rw [hc i m] at hp
    exact ⟨fun h ↦ zfNat_injective (hgn.2 _ _ _ hp h), fun h ↦ h ▸ hp⟩
  have hne := hm.nonempty
  have h1 := ar_of_bdef hm (R := fun i m b _ _ ↦ ∃ v ∈ g, ∃ c ∈ v, ∃ p ∈ c,
    v = ZFSet.pair p b ∧ p = ZFSet.pair i m) (by bdef hne)
  refine (h1.comp h𝒩 (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.1, p.1.2, p.2, 0, 0))
    (by arith h𝒩)).of_iff fun p ↦ ?_
  rw [← hgm]
  constructor
  · rintro ⟨_, hv, c, -, _, -, rfl, rfl⟩
    exact hv
  · exact fun h ↦ ⟨_, h, {ZFSet.pair (zfNat p.1.1) (zfNat p.1.2)}, by simp [ZFSet.pair], _,
      by simp, rfl, rfl⟩

end TopologyByExample.Forcing.RandomGuess
