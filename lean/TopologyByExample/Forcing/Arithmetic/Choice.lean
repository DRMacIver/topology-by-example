/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Arithmetical choices

In an arithmetically closed family of sets of natural numbers one can choose numbers and define
sequences by recursion, if the given relations are arithmetical. An arithmetical relation between
natural numbers is a set of the model which has these sets as its reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionTight CreatureQSet Encodable

variable {𝒩 : Set (Set ℕ)} {α β : Type*} [Primcodable α] [Primcodable β]

/-- Membership in a set of the family is arithmetical. -/
theorem ar_mem {S : Set ℕ} (hS : S ∈ 𝒩) : Ar 𝒩 fun n : ℕ ↦ n ∈ S := by
  unfold Ar
  simpa using hS

/-- A set of natural numbers which is arithmetical belongs to the family. -/
theorem mem_of_ar {S : Set ℕ} (h : Ar 𝒩 fun n ↦ n ∈ S) : S ∈ 𝒩 := by
  unfold Ar at h
  simpa using h

/-- **Dependent choice** with a given first value. -/
theorem exists_rec (h𝒩 : ArithClosed 𝒩) {R : ℕ → β → β → Prop}
    (hR : Ar 𝒩 fun p : ℕ × β × β ↦ R p.1 p.2.1 p.2.2) (h : ∀ j b, ∃ b', R j b b') (b₀ : β) :
    ∃ f : ℕ → β, f 0 = b₀ ∧ (∀ j, R j (f j) (f (j + 1))) ∧ Ar 𝒩 fun p : ℕ × β ↦ f p.1 = p.2 := by
  let R' (j v v' : ℕ) : Prop := ∃ b' : β, v' = encode b' + 1 ∧ (v = 0 → b' = b₀) ∧
    ∀ b : β, v = encode b + 1 → R (j - 1) b b'
  have hR' : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ R' p.1 p.2.1 p.2.2 := by
    obtain ⟨Q, hQ, h'⟩ : ∃ Q : ℕ × β × β → Prop, Ar 𝒩 Q ∧ ∀ j b b', R j b b' ↔ Q (j, b, b') :=
      ⟨_, hR, fun _ _ _ ↦ Iff.rfl⟩
    have h0 : Primrec fun _ : (ℕ × ℕ × ℕ) × β ↦ b₀ := .const _
    simp only [R', h']
    arith h𝒩 [hQ, Primrec.nat_sub, h0]
  obtain ⟨F, h0, hF, hFA⟩ := Ar.exists_seq h𝒩 hR' fun j v ↦ by
    by_cases hv : ∃ b : β, v = encode b + 1
    · obtain ⟨b, rfl⟩ := hv
      obtain ⟨b', hb'⟩ := h (j - 1) b
      exact ⟨_, b', rfl, fun h ↦ by omega, fun c hc ↦ encode_injective (by omega : encode b =
        encode c) ▸ hb'⟩
    · exact ⟨_, b₀, rfl, fun _ ↦ rfl, fun b hb ↦ (hv ⟨b, hb⟩).elim⟩
  choose f hf hf0 hfs using hF
  refine ⟨f, hf0 0 h0, fun j ↦ by simpa using hfs (j + 1) (f j) (hf j), ?_⟩
  have := hFA.comp h𝒩 (f := fun p : ℕ × β ↦ (p.1 + 1, encode p.2 + 1)) (by arith h𝒩)
  refine this.of_iff fun ⟨j, b⟩ ↦ ?_
  simp [hf]

/-- **Choice** for an arithmetical relation. -/
theorem exists_choice (h𝒩 : ArithClosed 𝒩) {R : ℕ → β → Prop}
    (hR : Ar 𝒩 fun p : ℕ × β ↦ R p.1 p.2) (h : ∀ j, ∃ b, R j b) :
    ∃ f : ℕ → β, (∀ j, R j (f j)) ∧ Ar 𝒩 fun p : ℕ × β ↦ f p.1 = p.2 := by
  obtain ⟨b₀, hb₀⟩ := h 0
  obtain ⟨f, h0, hf, hfA⟩ := exists_rec h𝒩 (R := fun j _ b ↦ R (j + 1) b)
    (hR.comp h𝒩 (f := fun p : ℕ × β × β ↦ (p.1 + 1, p.2.2)) (by arith h𝒩))
    (fun j _ ↦ h (j + 1)) b₀
  refine ⟨f, fun j ↦ ?_, hfA⟩
  cases j with
  | zero => exact h0 ▸ hb₀
  | succ j => exact hf j

/-- Choice of numbers. -/
theorem exists_fun (h𝒩 : ArithClosed 𝒩) {α β : Type*} [Primcodable α] [Primcodable β]
    {R : α → β → Prop} (hR : Ar 𝒩 fun p : α × β ↦ R p.1 p.2) (h : ∀ a, ∃ b, R a b) :
    ∃ f : α → β, (Ar 𝒩 fun p : α × β ↦ f p.1 = p.2) ∧ ∀ a, R a (f a) := by
  classical
  have h1 (a : α) : ∃ m, ∃ b, encode b = m ∧ R a b := let ⟨b, hb⟩ := h a; ⟨_, b, rfl, hb⟩
  choose f hf using fun a ↦ Nat.find_spec (h1 a)
  refine ⟨f, ?_, fun a ↦ (hf a).2⟩
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : α × β → Prop, Ar 𝒩 Q ∧ ∀ a b, R a b ↔ Q (a, b) :=
    ⟨_, hR, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : α × β ↦ Q p ∧ ∀ c : β, encode c < encode p.2 → ¬ Q (p.1, c) := by
    arith h𝒩 [hQ]
  refine this.of_iff fun ⟨a, b⟩ ↦ ?_
  simp only [← hQ']
  have hm (c : β) (hc : encode c < encode (f a)) : ¬ R a c := fun h ↦
    Nat.find_min (h1 a) ((hf a).1 ▸ hc) ⟨c, rfl, h⟩
  constructor
  · rintro ⟨h2, h3⟩
    rcases lt_trichotomy (encode b) (encode (f a)) with h | h | h
    · exact absurd h2 (hm b h)
    · exact (encode_injective h).symm
    · exact absurd (hf a).2 (h3 _ h)
  · rintro rfl
    exact ⟨(hf a).2, hm⟩

/-- Statements about all members of a finite set of indices. -/
theorem ar_forall_finite (h𝒩 : ArithClosed 𝒩) {α κ : Type*} [Primcodable α] {L : Set κ}
    (hL : L.Finite) {P : κ → α → Prop} (hP : ∀ l ∈ L, Ar 𝒩 (P l)) :
    Ar 𝒩 fun a ↦ ∀ l ∈ L, P l a := by
  induction L, hL using Set.Finite.induction_on with
  | empty =>
    have : Ar 𝒩 fun _ : α ↦ (0 : ℕ) = 0 := by arith h𝒩
    exact this.of_iff fun a ↦ by simp
  | insert _ _ ih =>
    have h1 := hP _ (Set.mem_insert ..)
    have h2 := ih fun l hl ↦ hP l (Set.mem_insert_of_mem _ hl)
    exact (h1.and h𝒩 h2).of_iff fun a ↦ by simp

/-- An arithmetical relation between natural numbers is a set of the model. -/
theorem exists_rel {V : Set ZFSet.{u}} [TransitiveModel V] {R : ℕ → ℕ → Prop}
    (hR : Ar (reals V) fun p : ℕ × ℕ ↦ R p.1 p.2) :
    ∃ O ∈ V, ∀ x y, ZFSet.pair x y ∈ O ↔ ∃ a b : ℕ, x = zfNat a ∧ y = zfNat b ∧ R a b := by
  have hω := omega_mem (M := V)
  have hA := arithClosed_reals (V := V)
  have hS : natSet.{u} {n | R n.unpair.1 n.unpair.2} ∈ V := by
    have h := hR.comp hA (f := Nat.unpair) (by arith hA [Primrec.unpair])
    unfold Ar at h
    have : {n : ℕ | R n.unpair.1 n.unpair.2} ∈ reals V := by simpa using h
    exact this
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  refine ⟨ZFSet.pairSep (fun a b ↦ ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair a b) q ∈ φ ∧
    q ∈ natSet {n | R n.unpair.1 n.unpair.2}) ZFSet.omega ZFSet.omega,
    pairSep_mem (by zfdef) hω hω, fun x y ↦ pair_mem_pairSep.trans ⟨?_, ?_⟩⟩
  · rintro ⟨hx, hy, q, hq, h1, h2⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hy
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain rfl := (hp a b q).mp h1
    exact ⟨a, b, rfl, rfl, by simpa using h2⟩
  · rintro ⟨a, b, rfl, rfl, h⟩
    exact ⟨zfNat_mem_omega _, zfNat_mem_omega _, _, zfNat_mem_omega _, (hp a b _).mpr rfl,
      by simpa using h⟩

end TopologyByExample.Forcing.RandomGuess
