/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.StageArith
public import TopologyByExample.Forcing.MeasuredQSet.Fuse
import TopologyByExample.Forcing.PartitionTight.Row
import TopologyByExample.Forcing.RandomGuess.PureArith

/-!
# A sequence of stages without bad tests

Let `𝒩` be a countable family of sets of numbers, and let `a` and `S` be such that small double
sequences of tests in `𝒩` are not bad from some place on. If the trees in `𝒩` have sufficiently
many good extensions in `𝒩`, then every stage in `𝒩` without bad tests is the first one of a
sequence of stages in `𝒩` without bad tests. The sequence belongs to every family of sets of
numbers which contains the data.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight CreatureQSet RandomKept PointKept Encodable

/-! ### Codes of stages -/

/-- The tree which is coded by a set of numbers. -/
def codeTree (Z : Set ℕ) (u : List ℕ) : Prop := Nat.pair 0 (encode u) ∈ Z

/-- The new tests which are coded by a set of numbers. -/
def codeNew (Z : Set ℕ) (u : List ℕ) (m : ℕ) (t : Test) : Prop :=
  Nat.pair 1 (encode (u, m, t)) ∈ Z

/-- The stage which is coded by a set of numbers. -/
noncomputable def codeStage (Z : Set ℕ) : Stage where
  S := codeTree Z
  dec u m t := Nat.pair 2 (encode (u, m, t)) ∈ Z
  l := sInf {n | Nat.pair 3 n ∈ Z}
  lv₀ := sInf {n | Nat.pair 4 n ∈ Z}
  ht₀ := sInf {n | Nat.pair 5 n ∈ Z}
  St z u s := Nat.pair 6 (encode (z, u, s)) ∈ Z

variable {ι : Type*} [Primcodable ι] {𝒜 𝒩 : Set (Set ℕ)}

/-- The stages in a sequence of codes are arithmetical. -/
theorem arStage_codeStage (h𝒜 : ArithClosed 𝒜) {X : ι → Set ℕ}
    (hX : Ar 𝒜 fun p : ι × ℕ ↦ p.2 ∈ X p.1) : ArStage 𝒜 fun i ↦ codeStage (X i) := by
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  exact {
    S := hX.comp h𝒜 (f := fun p : ι × List ℕ ↦ (p.1, Nat.pair 0 (encode p.2))) (by arith h𝒜 [hp])
    dec := hX.comp h𝒜 (f := fun p : ι × List ℕ × ℕ × Test ↦
      (p.1, Nat.pair 2 (encode (p.2.1, p.2.2.1, p.2.2.2)))) (by arith h𝒜 [hp])
    l := ar_sInf h𝒜 (X := fun i ↦ {n | Nat.pair 3 n ∈ X i})
      (hX.comp h𝒜 (f := fun p : ι × ℕ ↦ (p.1, Nat.pair 3 p.2)) (by arith h𝒜 [hp]))
    lv₀ := ar_sInf h𝒜 (X := fun i ↦ {n | Nat.pair 4 n ∈ X i})
      (hX.comp h𝒜 (f := fun p : ι × ℕ ↦ (p.1, Nat.pair 4 p.2)) (by arith h𝒜 [hp]))
    ht₀ := ar_sInf h𝒜 (X := fun i ↦ {n | Nat.pair 5 n ∈ X i})
      (hX.comp h𝒜 (f := fun p : ι × ℕ ↦ (p.1, Nat.pair 5 p.2)) (by arith h𝒜 [hp]))
    St := hX.comp h𝒜 (f := fun p : ι × Str × List ℕ × List (List ℕ) ↦
      (p.1, Nat.pair 6 (encode (p.2.1, p.2.2.1, p.2.2.2)))) (by arith h𝒜 [hp]) }

/-- The new tests in a sequence of codes are arithmetical. -/
theorem ar_codeNew (h𝒜 : ArithClosed 𝒜) {X : ι → Set ℕ}
    (hX : Ar 𝒜 fun p : ι × ℕ ↦ p.2 ∈ X p.1) :
    Ar 𝒜 fun p : ι × List ℕ × ℕ × Test ↦ codeNew (X p.1) p.2.1 p.2.2.1 p.2.2.2 := by
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  exact hX.comp h𝒜 (f := fun p : ι × List ℕ × ℕ × Test ↦
    (p.1, Nat.pair 1 (encode (p.2.1, p.2.2.1, p.2.2.2)))) (by arith h𝒜 [hp])

private theorem exists_encode {β : Type*} [Encodable β] {y : β} {A : β → Prop} :
    (∃ x, encode y = encode x ∧ A x) ↔ A y :=
  ⟨fun ⟨_, h, hx⟩ ↦ encode_injective h ▸ hx, fun h ↦ ⟨y, rfl, h⟩⟩

/-- Arithmetical sets of numbers belong to the family. -/
theorem exists_mem_of_ar {P : ℕ → Prop} (h : Ar 𝒩 P) : ∃ Z ∈ 𝒩, ∀ n, n ∈ Z ↔ P n :=
  ⟨_, h, fun n ↦ by simp⟩

/-- Arithmetical stages have codes. -/
theorem exists_code (h𝒩 : ArithClosed 𝒩) {σ : Stage} (h : ArStage 𝒩 fun _ : ℕ ↦ σ)
    {D : List ℕ → ℕ → Test → Prop} (hD : Ar 𝒩 fun p : List ℕ × ℕ × Test ↦ D p.1 p.2.1 p.2.2) :
    ∃ Z ∈ 𝒩, codeStage Z = σ ∧ codeNew Z = D := by
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  have h1 := h.S.comp h𝒩 (f := fun p : List ℕ ↦ (0, p)) (by arith h𝒩)
  have h2 := h.dec.comp h𝒩 (f := fun p : List ℕ × ℕ × Test ↦ (0, p)) (by arith h𝒩)
  have h3 := h.l.comp h𝒩 (f := fun p : ℕ ↦ (0, p)) (by arith h𝒩)
  have h4 := h.lv₀.comp h𝒩 (f := fun p : ℕ ↦ (0, p)) (by arith h𝒩)
  have h5 := h.ht₀.comp h𝒩 (f := fun p : ℕ ↦ (0, p)) (by arith h𝒩)
  have h6 := h.St.comp h𝒩 (f := fun p : Str × List ℕ × List (List ℕ) ↦ (0, p)) (by arith h𝒩)
  obtain ⟨A1, h1, e1⟩ : ∃ A : List ℕ → Prop, Ar 𝒩 A ∧ ∀ u, σ.S u ↔ A u :=
    ⟨_, h1, fun _ ↦ Iff.rfl⟩
  obtain ⟨A2, h2, e2⟩ : ∃ A : List ℕ × ℕ × Test → Prop, Ar 𝒩 A ∧
    ∀ u m t, σ.dec u m t ↔ A (u, m, t) := ⟨_, h2, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨A3, h3, e3⟩ : ∃ A : ℕ → Prop, Ar 𝒩 A ∧ ∀ u, σ.l = u ↔ A u := ⟨_, h3, fun _ ↦ Iff.rfl⟩
  obtain ⟨A4, h4, e4⟩ : ∃ A : ℕ → Prop, Ar 𝒩 A ∧ ∀ u, σ.lv₀ = u ↔ A u := ⟨_, h4, fun _ ↦ Iff.rfl⟩
  obtain ⟨A5, h5, e5⟩ : ∃ A : ℕ → Prop, Ar 𝒩 A ∧ ∀ u, σ.ht₀ = u ↔ A u := ⟨_, h5, fun _ ↦ Iff.rfl⟩
  obtain ⟨A6, h6, e6⟩ : ∃ A : Str × List ℕ × List (List ℕ) → Prop, Ar 𝒩 A ∧
    ∀ z u s, σ.St z u s ↔ A (z, u, s) := ⟨_, h6, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨A7, h7, e7⟩ : ∃ A : List ℕ × ℕ × Test → Prop, Ar 𝒩 A ∧
    ∀ u m t, D u m t ↔ A (u, m, t) := ⟨_, hD, fun _ _ _ ↦ Iff.rfl⟩
  have hA : Ar 𝒩 fun n : ℕ ↦ (n.unpair.1 = 0 ∧ ∃ x : List ℕ, n.unpair.2 = encode x ∧ A1 x) ∨
      (n.unpair.1 = 1 ∧ ∃ x : List ℕ × ℕ × Test, n.unpair.2 = encode x ∧ A7 x) ∨
      (n.unpair.1 = 2 ∧ ∃ x : List ℕ × ℕ × Test, n.unpair.2 = encode x ∧ A2 x) ∨
      (n.unpair.1 = 3 ∧ A3 n.unpair.2) ∨ (n.unpair.1 = 4 ∧ A4 n.unpair.2) ∨
      (n.unpair.1 = 5 ∧ A5 n.unpair.2) ∨
      n.unpair.1 = 6 ∧ ∃ x : Str × List ℕ × List (List ℕ), n.unpair.2 = encode x ∧ A6 x := by
    arith h𝒩 [h1, h2, h3, h4, h5, h6, h7, Primrec.unpair]
  obtain ⟨Z, hZ, hZi⟩ := exists_mem_of_ar hA
  have hs {k : ℕ} : sInf {n | k = n} = k := by simp
  refine ⟨Z, hZ, ?_, ?_⟩
  · have : codeStage Z = Stage.mk σ.S σ.dec (sInf {n | σ.l = n}) (sInf {n | σ.lv₀ = n})
        (sInf {n | σ.ht₀ = n}) σ.St := by
      simp only [codeStage, Stage.mk.injEq]
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · funext u
        simp only [codeTree, hZi, Nat.unpair_pair, e1, exists_encode]
        simp
      · funext u m t
        simp only [hZi, Nat.unpair_pair, e2, exists_encode]
        simp
      · simp [hZi, e3]
      · simp [hZi, e4]
      · simp [hZi, e5]
      · funext z u s
        simp only [hZi, Nat.unpair_pair, e6, exists_encode]
        simp
    rw [this, hs, hs, hs]
  · funext u m t
    simp only [codeNew, hZi, Nat.unpair_pair, e7, exists_encode]
    simp

/-- Equality of stages is arithmetical. -/
theorem ArStage.ar_eq (h𝒜 : ArithClosed 𝒜) {σ τ : ι → Stage} (h : ArStage 𝒜 σ)
    (h' : ArStage 𝒜 τ) : Ar 𝒜 fun i ↦ σ i = τ i := by
  obtain ⟨A1, h1, e1⟩ : ∃ A : ι × List ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, (σ i).S u ↔ A (i, u) :=
    ⟨_, h.S, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A2, h2, e2⟩ : ∃ A : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 A ∧
    ∀ i u m t, (σ i).dec u m t ↔ A (i, u, m, t) := ⟨_, h.dec, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨A3, h3, e3⟩ : ∃ A : ι × ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, (σ i).l = u ↔ A (i, u) :=
    ⟨_, h.l, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A4, h4, e4⟩ : ∃ A : ι × ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, (σ i).lv₀ = u ↔ A (i, u) :=
    ⟨_, h.lv₀, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A5, h5, e5⟩ : ∃ A : ι × ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, (σ i).ht₀ = u ↔ A (i, u) :=
    ⟨_, h.ht₀, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A6, h6, e6⟩ : ∃ A : ι × Str × List ℕ × List (List ℕ) → Prop, Ar 𝒜 A ∧
    ∀ i z u s, (σ i).St z u s ↔ A (i, z, u, s) := ⟨_, h.St, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨B1, k1, d1⟩ : ∃ A : ι × List ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, (τ i).S u ↔ A (i, u) :=
    ⟨_, h'.S, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B2, k2, d2⟩ : ∃ A : ι × List ℕ × ℕ × Test → Prop, Ar 𝒜 A ∧
    ∀ i u m t, (τ i).dec u m t ↔ A (i, u, m, t) := ⟨_, h'.dec, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨B3, k3, d3⟩ : ∃ A : ι × ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, (τ i).l = u ↔ A (i, u) :=
    ⟨_, h'.l, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B4, k4, d4⟩ : ∃ A : ι × ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, (τ i).lv₀ = u ↔ A (i, u) :=
    ⟨_, h'.lv₀, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B5, k5, d5⟩ : ∃ A : ι × ℕ → Prop, Ar 𝒜 A ∧ ∀ i u, (τ i).ht₀ = u ↔ A (i, u) :=
    ⟨_, h'.ht₀, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B6, k6, d6⟩ : ∃ A : ι × Str × List ℕ × List (List ℕ) → Prop, Ar 𝒜 A ∧
    ∀ i z u s, (τ i).St z u s ↔ A (i, z, u, s) := ⟨_, h'.St, fun _ _ _ _ ↦ Iff.rfl⟩
  have g1 : Ar 𝒜 fun i : ι ↦ ∀ u : List ℕ, (A1 (i, u) → B1 (i, u)) ∧ (B1 (i, u) → A1 (i, u)) := by
    arith h𝒜 [h1, k1]
  have g2 : Ar 𝒜 fun i : ι ↦ ∀ (u : List ℕ) (m : ℕ) (t : Test),
      (A2 (i, u, m, t) → B2 (i, u, m, t)) ∧ (B2 (i, u, m, t) → A2 (i, u, m, t)) := by
    arith h𝒜 [h2, k2]
  have g3 : Ar 𝒜 fun i : ι ↦ ∃ n : ℕ, A3 (i, n) ∧ B3 (i, n) := by arith h𝒜 [h3, k3]
  have g4 : Ar 𝒜 fun i : ι ↦ ∃ n : ℕ, A4 (i, n) ∧ B4 (i, n) := by arith h𝒜 [h4, k4]
  have g5 : Ar 𝒜 fun i : ι ↦ ∃ n : ℕ, A5 (i, n) ∧ B5 (i, n) := by arith h𝒜 [h5, k5]
  have g6 : Ar 𝒜 fun i : ι ↦ ∀ (z : Str) (u : List ℕ) (s : List (List ℕ)),
      (A6 (i, z, u, s) → B6 (i, z, u, s)) ∧ (B6 (i, z, u, s) → A6 (i, z, u, s)) := by
    arith h𝒜 [h6, k6]
  refine (g1.and h𝒜 (g2.and h𝒜 (g3.and h𝒜 (g4.and h𝒜 (g5.and h𝒜 g6))))).of_iff fun i ↦ ?_
  simp only [← e1, ← e2, ← e3, ← e4, ← e5, ← e6, ← d1, ← d2, ← d3, ← d4, ← d5, ← d6, ← iff_def,
    exists_eq_left']
  rcases σ i with ⟨⟩
  rcases τ i with ⟨⟩
  simp only [Stage.mk.injEq, funext_iff, eq_iff_iff, eq_comm]

/-! ### The sequence -/

/-- The trees with the property `C` have good extensions at almost all levels. -/
structure Supply (𝒩 : Set (Set ℕ)) (C : (List ℕ → Prop) → Prop)
    (Good : ℕ → ℕ → (List ℕ → Prop) → (List ℕ → Prop) → (List ℕ → ℕ → Test → Prop) → Prop) :
    Prop where
  next : ∀ n S, C S → Ar 𝒩 S → ∃ (ℓ₀ E' : ℕ) (S' : ℕ → List ℕ → Prop)
    (D' : ℕ → List ℕ → ℕ → Test → Prop), Ar 𝒩 (fun p : ℕ × List ℕ ↦ S' p.1 p.2) ∧
      Ar 𝒩 (fun p : ℕ × List ℕ × ℕ × Test ↦ D' p.1 p.2.1 p.2.2.1 p.2.2.2) ∧
        ∀ ℓ ≥ ℓ₀, Good n ℓ S (S' ℓ) (D' ℓ) ∧
          ∀ σ : Stage, σ.S = S → Stage.Extends E' σ (S' ℓ) (D' ℓ) ℓ
  ext : ∀ {n ℓ S S' D'}, Good n ℓ S S' D' → C S' ∧
    ∀ σ : Stage, σ.S = S → ∃ E', Stage.Extends E' σ S' D' ℓ

variable {𝒱 : Set (Set ℕ)} {B : ℕ → ℕ → Finset ℕ → Prop} {F : ℕ → Finset ℕ → Set ℕ}
  {a : ℕ → Bool} {S : ℕ → Set ℕ} {C : (List ℕ → Prop) → Prop}
  {Good : ℕ → ℕ → (List ℕ → Prop) → (List ℕ → Prop) → (List ℕ → ℕ → Test → Prop) → Prop}

/-- Bad tests are arithmetical. -/
theorem ar_bad (h𝒱 : ArithClosed 𝒱) (ha : Ar 𝒱 fun n ↦ a n = true)
    (hS : Ar 𝒱 fun p : ℕ × ℕ ↦ p.2 ∈ S p.1) : Ar 𝒱 (Bad a S) := by
  obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ → Prop, Ar 𝒱 A ∧ ∀ n, a n = true ↔ A n := ⟨_, ha, fun _ ↦ Iff.rfl⟩
  have hp : Ar 𝒱 fun s : Str ↦ s = seg a s.length := by
    have : Ar 𝒱 fun s : Str ↦ ∀ i : ℕ, i < s.length →
        (s[i]? = some true → A i) ∧ (A i → s[i]? = some true) := by arith h𝒱 [hA]
    refine this.of_iff fun s ↦ ?_
    simp only [← hAi, ← iff_def]
    constructor
    · refine fun h ↦ List.ext_getElem (by rw [length_seg]) fun i h1 h2 ↦ ?_
      have := h i h1
      rw [List.getElem?_eq_getElem h1, Option.some.injEq] at this
      simp only [seg, List.getElem_map, List.getElem_range]
      exact Bool.eq_iff_iff.mpr this
    · intro h i hi
      rw [h, List.getElem?_eq_getElem (by rwa [length_seg]), Option.some.injEq]
      simp [seg]
  obtain ⟨P, hP, hPi⟩ : ∃ P : Str → Prop, Ar 𝒱 P ∧ ∀ s, s = seg a s.length ↔ P s :=
    ⟨_, hp, fun _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒱 Q ∧ ∀ q v, v ∈ S q ↔ Q (q, v) :=
    ⟨_, hS, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒱 fun t : Test ↦ (∃ s : Str, s ∈ t.1 ∧ P s) ∨
      ∃ (q : ℕ) (s : Str) (v : ℕ), (q, s, v) ∈ t.2 ∧ P s ∧ ¬ Q (q, v) := by arith h𝒱 [hP, hQ]
  refine this.of_iff fun t ↦ ?_
  simp only [Bad, hPi, hQi]

/-- The stage is followed by another one, which has no bad tests. -/
def Follows (B : ℕ → ℕ → Finset ℕ → Prop) (F : ℕ → Finset ℕ → Set ℕ) (a : ℕ → Bool)
    (S : ℕ → Set ℕ)
    (Good : ℕ → ℕ → (List ℕ → Prop) → (List ℕ → Prop) → (List ℕ → ℕ → Test → Prop) → Prop)
    (n : ℕ) (σ τ : Stage) (D : List ℕ → ℕ → Test → Prop) : Prop :=
  τ = σ.step B τ.S D τ.l ∧ Good n (σ.lv τ.l) σ.S τ.S D ∧ σ.l < τ.l ∧ σ.lv₀ ≤ τ.l ∧
    ∀ i ≥ τ.l, ∀ t, Run.IsTst B F (τ.run B) i t → ¬ Bad a S t

/-- The relation between the codes is arithmetical. -/
theorem ar_follows (h𝒱 : ArithClosed 𝒱) (ha : Ar 𝒱 fun n ↦ a n = true)
    (hS : Ar 𝒱 fun p : ℕ × ℕ ↦ p.2 ∈ S p.1)
    (hB : Ar 𝒱 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset)
    (hF : Ar 𝒱 fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ F p.1 p.2.1.toFinset) {X : ℕ → Set ℕ}
    (hX : Ar 𝒱 fun p : ℕ × ℕ ↦ p.2 ∈ X p.1)
    (hG : Ar 𝒱 fun p : ℕ × ℕ × ℕ × ℕ ↦ Good p.1 p.2.1 (codeTree (X p.2.2.1))
      (codeTree (X p.2.2.2)) (codeNew (X p.2.2.2))) :
    Ar 𝒱 fun p : ℕ × ℕ × ℕ ↦ Follows B F a S Good p.1 (codeStage (X p.2.1))
      (codeStage (X p.2.2)) (codeNew (X p.2.2)) := by
  have hσ := arStage_codeStage h𝒱 hX
  have hD := ar_codeNew h𝒱 hX
  have h1 := (hσ.comp h𝒱 (f := fun p : (ℕ × ℕ) × ℕ ↦ p.1.2) (by arith h𝒱)).ar_eq h𝒱
    (hσ.step h𝒱 hB (k := fun p : (ℕ × ℕ) × ℕ ↦ p.1.1) (by arith h𝒱)
      (S' := fun p ↦ codeTree (X p.1.2))
      (hσ.S.comp h𝒱 (f := fun p : ((ℕ × ℕ) × ℕ) × List ℕ ↦ (p.1.1.2, p.2)) (by arith h𝒱))
      (D' := fun p ↦ codeNew (X p.1.2))
      (hD.comp h𝒱 (f := fun p : ((ℕ × ℕ) × ℕ) × List ℕ × ℕ × Test ↦ (p.1.1.2, p.2)) (by arith h𝒱))
      (L := fun p ↦ p.2) (by arith h𝒱))
  obtain ⟨A, hA, hAi⟩ : ∃ A : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 A ∧ ∀ x y L, codeStage (X y) =
      (codeStage (X x)).step B (codeTree (X y)) (codeNew (X y)) L ↔ A ((x, y), L) :=
    ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨G, hG, hGi⟩ : ∃ A : ℕ × ℕ × ℕ × ℕ → Prop, Ar 𝒱 A ∧ ∀ n l x y,
      Good n l (codeTree (X x)) (codeTree (X y)) (codeNew (X y)) ↔ A (n, l, x, y) :=
    ⟨_, hG, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨T, hT, hTi⟩ : ∃ A : (ℕ × ℕ) × Test → Prop, Ar 𝒱 A ∧ ∀ x i t,
      Run.IsTst B F ((codeStage (X x)).run B) i t ↔ A ((x, i), t) :=
    ⟨_, hσ.ar_isTst h𝒱 hB hF, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, hQi⟩ : ∃ A : Test → Prop, Ar 𝒱 A ∧ ∀ t, Bad a S t ↔ A t :=
    ⟨_, ar_bad h𝒱 ha hS, fun _ ↦ Iff.rfl⟩
  obtain ⟨W, hW, hWi⟩ : ∃ A : (ℕ × ℕ) × ℕ → Prop, Ar 𝒱 A ∧ ∀ x j n,
      (codeStage (X x)).lv j = n ↔ A ((x, j), n) := ⟨_, hσ.ar_lv h𝒱, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨A3, h3, e3⟩ : ∃ A : ℕ × ℕ → Prop, Ar 𝒱 A ∧ ∀ x n, (codeStage (X x)).l = n ↔ A (x, n) :=
    ⟨_, hσ.l, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A4, h4, e4⟩ : ∃ A : ℕ × ℕ → Prop, Ar 𝒱 A ∧
    ∀ x n, (codeStage (X x)).lv₀ = n ↔ A (x, n) := ⟨_, hσ.lv₀, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒱 fun p : ℕ × ℕ × ℕ ↦ ∃ L : ℕ, A3 (p.2.2, L) ∧ A ((p.2.1, p.2.2), L) ∧
      (∃ e : ℕ, W ((p.2.1, L), e) ∧ G (p.1, e, p.2.1, p.2.2)) ∧ (∃ k : ℕ, A3 (p.2.1, k) ∧ k < L) ∧
        (∃ k : ℕ, A4 (p.2.1, k) ∧ k ≤ L) ∧
          ∀ i : ℕ, L ≤ i → ∀ t : Test, T ((p.2.2, i), t) → ¬ Q t := by
    arith h𝒱 [h3, hA, hW, hG, h4, hT, hQ]
  refine this.of_iff fun ⟨n, x, y⟩ ↦ ?_
  simp only [← e3, ← e4, ← hAi, ← hWi, ← hGi, ← hTi, ← hQi, exists_eq_left']
  exact Iff.rfl

/-- **There are many good next stages.** -/
theorem exists_follows (h𝒩 : ArithClosed 𝒩) (hsup : Supply 𝒩 C Good) (hFB : Run.Fixes B F)
    (hB : Ar 𝒩 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset)
    (hF : Ar 𝒩 fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ F p.1 p.2.1.toFinset)
    (hfree : ∀ (E : ℕ) (t : ℕ → ℕ → Test), Ar 𝒩 (fun p : (ℕ × ℕ) × Test ↦ t p.1.1 p.1.2 = p.2) →
      (∀ L i, Small E i (t L i)) → ∃ k, ∀ L ≥ k, ∀ i ≥ L, ¬ Bad a S (t L i))
    {σ : Stage} (hσ : ArStage 𝒩 fun _ : ℕ ↦ σ) {κ E : ℕ} (hO : σ.Ok κ E) (hC : C σ.S) (n : ℕ) :
    ∃ Z ∈ 𝒩, Follows B F a S Good n σ (codeStage Z) (codeNew Z) := by
  classical
  obtain ⟨ℓ₀, E', S', D', hS', hD', hgood⟩ := hsup.next n σ.S hC
    (hσ.S.comp h𝒩 (f := fun p : List ℕ ↦ (0, p)) (by arith h𝒩))
  obtain ⟨E'', hE, hw⟩ := Stage.exists_width E E'
  obtain ⟨E₃, hE₃⟩ := Run.exists_rate E''
  obtain ⟨W, hW, hWi⟩ : ∃ A : ℕ × ℕ → Prop, Ar 𝒩 A ∧ ∀ j n, σ.lv j = n ↔ A (j, n) :=
    ⟨_, (hσ.ar_lv h𝒩).comp h𝒩 (f := fun p : ℕ × ℕ ↦ ((0, p.1), p.2)) (by arith h𝒩),
      fun _ _ ↦ Iff.rfl⟩
  have hS₂ : Ar 𝒩 fun p : ℕ × List ℕ ↦ S' (σ.lv p.1) p.2 := by
    obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × List ℕ → Prop, Ar 𝒩 A ∧ ∀ l u, S' l u ↔ A (l, u) :=
      ⟨_, hS', fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : ℕ × List ℕ ↦ ∃ e : ℕ, W (p.1, e) ∧ A (e, p.2) := by arith h𝒩 [hW, hA]
    refine this.of_iff fun p ↦ ?_
    simp only [← hWi, ← hAi, exists_eq_left']
  have hD₂ : Ar 𝒩 fun p : ℕ × List ℕ × ℕ × Test ↦ D' (σ.lv p.1) p.2.1 p.2.2.1 p.2.2.2 := by
    obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × List ℕ × ℕ × Test → Prop, Ar 𝒩 A ∧
      ∀ l u m t, D' l u m t ↔ A (l, u, m, t) := ⟨_, hD', fun _ _ _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : ℕ × List ℕ × ℕ × Test ↦ ∃ e : ℕ, W (p.1, e) ∧ A (e, p.2) := by
      arith h𝒩 [hW, hA]
    refine this.of_iff fun p ↦ ?_
    simp only [← hWi, ← hAi, exists_eq_left']
  let τ (L : ℕ) : Stage := σ.step B (S' (σ.lv L)) (D' (σ.lv L)) L
  have hτ : ArStage 𝒩 τ := hσ.step h𝒩 hB (k := fun L : ℕ ↦ L) (by arith h𝒩) hS₂ hD₂ (by arith h𝒩)
  let L₀ := σ.l + 1 + ℓ₀ + σ.lv₀
  have hok : ∀ L ≥ L₀, (τ L).Ok (κ + 1) E'' ∧ Good n (σ.lv L) σ.S (S' (σ.lv L)) (D' (σ.lv L)) := by
    intro L hL
    have hl : σ.l < L := by omega
    have h1 := (hO.lv_mem hl.le).2.1
    obtain ⟨h2, h3⟩ := hgood (σ.lv L) (by omega)
    refine ⟨hO.step (h3 σ rfl) hl.le ?_ hE hw, h2⟩
    have h4 := hO.le_pow
    have h5 : 2 ^ (σ.l + 1) ≤ 2 ^ L := Nat.pow_le_pow_right two_pos hl
    have h6 : 1 ≤ 2 ^ σ.l := Nat.one_le_two_pow
    rw [pow_succ] at h5
    omega
  let t (L i : ℕ) : Test := pick (fun t ↦ L₀ ≤ L ∧ L ≤ i ∧ Run.IsTst B F ((τ L).run B) i t) ([], [])
  have ht : ∀ L ≥ L₀, ∀ i ≥ L, Run.IsTst B F ((τ L).run B) i (t L i) := by
    intro L hL i hi
    obtain ⟨t', ht'⟩ := ((hok L hL).1.valid (B := B)).exists_isTst hFB hi
    exact (pick_spec (Q := fun t ↦ L₀ ≤ L ∧ L ≤ i ∧ Run.IsTst B F ((τ L).run B) i t)
      ⟨t', hL, hi, ht'⟩ ([], [])).2.2
  obtain ⟨k, hk⟩ := hfree E₃ t (by
    obtain ⟨T, hT, hTi⟩ : ∃ A : (ℕ × ℕ) × Test → Prop, Ar 𝒩 A ∧ ∀ L i t,
        Run.IsTst B F ((τ L).run B) i t ↔ A ((L, i), t) :=
      ⟨_, hτ.ar_isTst h𝒩 hB hF, fun _ _ _ ↦ Iff.rfl⟩
    refine ar_pick h𝒩 (Q := fun (p : ℕ × ℕ) t ↦
      L₀ ≤ p.1 ∧ p.1 ≤ p.2 ∧ Run.IsTst B F ((τ p.1).run B) p.2 t) ?_ ([], [])
    simp only [hTi]
    arith h𝒩 [hT]) fun L i ↦ by
      by_cases h : L₀ ≤ L ∧ L ≤ i
      · exact hE₃ ((hok L h.1).1.valid (B := B)) hFB h.2 (ht L h.1 i h.2)
      · have : t L i = ([], []) := pick_eq (by
          rintro ⟨t, h1, h2, -⟩
          exact h ⟨h1, h2⟩) _
        rw [this]
        exact small_empty _ _
  let L := max k L₀
  have hL : L₀ ≤ L := le_max_right _ _
  obtain ⟨Z, hZ, hZσ, hZD⟩ := exists_code h𝒩 (hτ.comp h𝒩 (f := fun _ : ℕ ↦ L) (.const L))
    (D := D' (σ.lv L)) (hD₂.comp h𝒩 (f := fun p : List ℕ × ℕ × Test ↦ (L, p)) (by arith h𝒩))
  refine ⟨Z, hZ, ?_⟩
  rw [hZσ, hZD]
  refine ⟨rfl, (hok L hL).2, show σ.l < L by omega, show σ.lv₀ ≤ L by omega, fun i hi t' ht' ↦ ?_⟩
  have h1 := ht L hL i hi
  have h2 := hk L (le_max_left _ _) i hi
  refine fun hb ↦ h2 (hb.mono (fun z hz ↦ (h1.1 z).mpr ((ht'.1 z).mp hz)) ?_)
  rintro ⟨q, z, v⟩ hz
  exact (h1.2 q z v).mpr ((ht'.2 q z v).mp hz)

/-- **There is a sequence of stages without bad tests.** -/
theorem exists_fusion (h𝒩 : ArithClosed 𝒩) (h𝒱 : ArithClosed 𝒱) (hsup : Supply 𝒩 C Good)
    (hFB : Run.Fixes B F)
    (hB : Ar 𝒩 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset)
    (hF : Ar 𝒩 fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ F p.1 p.2.1.toFinset)
    (hB' : Ar 𝒱 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset)
    (hF' : Ar 𝒱 fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ F p.1 p.2.1.toFinset)
    (ha : Ar 𝒱 fun n ↦ a n = true) (hS : Ar 𝒱 fun p : ℕ × ℕ ↦ p.2 ∈ S p.1)
    (hfree : ∀ (E : ℕ) (t : ℕ → ℕ → Test), Ar 𝒩 (fun p : (ℕ × ℕ) × Test ↦ t p.1.1 p.1.2 = p.2) →
      (∀ L i, Small E i (t L i)) → ∃ k, ∀ L ≥ k, ∀ i ≥ L, ¬ Bad a S (t L i))
    {X : ℕ → Set ℕ} (hX : Ar 𝒱 fun p : ℕ × ℕ ↦ p.2 ∈ X p.1) (hXN : ∀ i, X i ∈ 𝒩)
    (hXs : ∀ Z ∈ 𝒩, ∃ i, X i = Z)
    (hG : Ar 𝒱 fun p : ℕ × ℕ × ℕ × ℕ ↦ Good p.1 p.2.1 (codeTree (X p.2.2.1))
      (codeTree (X p.2.2.2)) (codeNew (X p.2.2.2)))
    {κ E : ℕ} (hO : (codeStage (X 0)).Ok κ E) (hC : C (codeStage (X 0)).S)
    (hf0 : ∀ i ≥ (codeStage (X 0)).l, ∀ t, Run.IsTst B F ((codeStage (X 0)).run B) i t →
      ¬ Bad a S t) {w : List ℕ} (hw : w.length = (codeStage (X 0)).l)
    (hw1 : ∃ s, ((codeStage (X 0)).run B).KeptAt a w s)
    (hw2 : ∀ u s, u.length = (codeStage (X 0)).l → ((codeStage (X 0)).run B).KeptAt a u s →
      u = w ∧ ((codeStage (X 0)).run B).Pos a u s ∧ Caught S s) :
    ∃ f : ℕ → ℕ, f 0 = 0 ∧ Ar 𝒱 (fun p : ℕ × ℕ ↦ f p.1 = p.2) ∧
      (∃ κ E, Fusion B F a S w (fun n ↦ codeStage (X (f n)))
        (fun n ↦ codeNew (X (f (n + 1)))) κ E) ∧
      ∀ n, Follows B F a S Good n (codeStage (X (f n))) (codeStage (X (f (n + 1))))
        (codeNew (X (f (n + 1)))) := by
  classical
  let R (n x y : ℕ) : Prop :=
    Follows B F a S Good n (codeStage (X x)) (codeStage (X y)) (codeNew (X y))
  have hR : Ar 𝒱 fun p : ℕ × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2 := ar_follows h𝒱 ha hS hB' hF' hX hG
  obtain ⟨f, hf0', hf, hfA⟩ := Ar.exists_seq h𝒱 (R := fun n x y ↦ R n x y ∨ ¬ ∃ y, R n x y) (by
    obtain ⟨Q, hQ, hQi⟩ : ∃ A : ℕ × ℕ × ℕ → Prop, Ar 𝒱 A ∧ ∀ n x y, R n x y ↔ A (n, x, y) :=
      ⟨_, hR, fun _ _ _ ↦ Iff.rfl⟩
    simp only [hQi]
    arith h𝒱 [hQ]) fun n x ↦ by
      by_cases h : ∃ y, R n x y
      · exact h.imp fun y ↦ .inl
      · exact ⟨0, .inr h⟩
  have key (n : ℕ) : (∃ E, (codeStage (X (f n))).Ok (κ + n) E) ∧ C (codeStage (X (f n))).S ∧
      ∀ i ≥ (codeStage (X (f n))).l, ∀ t, Run.IsTst B F ((codeStage (X (f n))).run B) i t →
        ¬ Bad a S t := by
    induction n with
    | zero =>
      rw [hf0']
      exact ⟨⟨E, hO⟩, hC, hf0⟩
    | succ n ih =>
      obtain ⟨⟨E, h1⟩, h2, -⟩ := ih
      have hAr : ArStage 𝒩 fun _ : ℕ ↦ codeStage (X (f n)) :=
        arStage_codeStage h𝒩 (X := fun _ : ℕ ↦ X (f n)) (by
          have h : Ar 𝒩 fun m : ℕ ↦ m ∈ X (f n) := by
            refine Eq.mp (congrArg (· ∈ 𝒩) (Set.ext fun m ↦ ?_)) (hXN (f n))
            simp
          exact h.comp h𝒩 (f := fun p : ℕ × ℕ ↦ p.2) (by arith h𝒩))
      obtain ⟨Z, hZ, hZf⟩ := exists_follows h𝒩 hsup hFB hB hF hfree hAr h1 h2 n
      obtain ⟨y, rfl⟩ := hXs Z hZ
      obtain ⟨h3, h4, h5, -, h6⟩ := (hf n).resolve_right (not_not.mpr ⟨y, hZf⟩)
      obtain ⟨h7, h8⟩ := hsup.ext h4
      obtain ⟨E', h8⟩ := h8 _ rfl
      obtain ⟨E'', h9, h10⟩ := Stage.exists_width E E'
      refine ⟨⟨E'', ?_⟩, h7, h6⟩
      rw [h3]
      refine h1.step h8 h5.le ?_ h9 h10
      have h11 := h1.le_pow
      have h12 : 2 ^ ((codeStage (X (f n))).l + 1) ≤ 2 ^ (codeStage (X (f (n + 1)))).l :=
        Nat.pow_le_pow_right two_pos h5
      have h13 : 1 ≤ 2 ^ (codeStage (X (f n))).l := Nat.one_le_two_pow
      rw [pow_succ] at h12
      omega
  have hfol (n : ℕ) : R n (f n) (f (n + 1)) := by
    obtain ⟨⟨E, h1⟩, h2, -⟩ := key n
    have hAr : ArStage 𝒩 fun _ : ℕ ↦ codeStage (X (f n)) :=
      arStage_codeStage h𝒩 (X := fun _ : ℕ ↦ X (f n)) (by
        have h : Ar 𝒩 fun m : ℕ ↦ m ∈ X (f n) := by
          refine Eq.mp (congrArg (· ∈ 𝒩) (Set.ext fun m ↦ ?_)) (hXN (f n))
          simp
        exact h.comp h𝒩 (f := fun p : ℕ × ℕ ↦ p.2) (by arith h𝒩))
    obtain ⟨Z, hZ, hZf⟩ := exists_follows h𝒩 hsup hFB hB hF hfree hAr h1 h2 n
    obtain ⟨y, rfl⟩ := hXs Z hZ
    exact (hf n).resolve_right (not_not.mpr ⟨y, hZf⟩)
  choose E' hE' using fun n ↦ (key n).1
  refine ⟨f, hf0', hfA, ⟨fun n ↦ κ + n, E', ?_⟩, hfol⟩
  exact {
    ok := hE'
    free := fun n ↦ (key n).2.2
    length := by simpa only [hf0'] using hw
    start := by simpa only [hf0'] using hw1
    start' := by simpa only [hf0'] using hw2
    extends_ := fun n ↦ (hsup.ext (hfol n).2.1).2 _ rfl
    step := fun n ↦ (hfol n).1
    lt := fun n ↦ (hfol n).2.2.1 }

end TopologyByExample.Forcing.MeasuredQSet
