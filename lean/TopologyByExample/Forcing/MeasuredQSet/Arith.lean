/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Card
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionTight.Uniform
import Mathlib.Data.Finset.Dedup
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Numbers of elements in arithmetical definitions

The number of elements of a finite set of natural numbers which is given by an arithmetical relation
is arithmetical. Arithmetical relations between natural numbers, and between natural numbers and
finite sets of natural numbers, are given by sets in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight TransitiveModel PartitionForcing CreatureQSet Encodable

variable {α β : Type*} [Primcodable α] [Primcodable β] {𝒩 : Set (Set ℕ)}

/-- The set `S` is finite and has `c` elements. -/
def HasCard (S : Set β) (c : ℕ) : Prop := ∃ F : Finset β, (∀ x, x ∈ F ↔ x ∈ S) ∧ F.card = c

omit [Primcodable β] in
/-- The number of elements of a finite set given by a finite set. -/
theorem hasCard_iff {S : Set β} {F : Finset β} (h : ∀ x, x ∈ F ↔ x ∈ S) {c : ℕ} :
    HasCard S c ↔ F.card = c := by
  refine ⟨fun ⟨F', h', hc⟩ ↦ ?_, fun hc ↦ ⟨F, h, hc⟩⟩
  rw [← hc, show F = F' from Finset.ext fun x ↦ (h x).trans (h' x).symm]

/-- Equivalence of arithmetical properties. -/
theorem ar_iff (h𝒩 : ArithClosed 𝒩) {R Q : α → Prop} (h : Ar 𝒩 R) (h' : Ar 𝒩 Q) :
    Ar 𝒩 (fun a ↦ (R a ↔ Q a)) :=
  ((h.imp h𝒩 h').and h𝒩 (h'.imp h𝒩 h)).of_iff fun _ ↦ iff_def.symm

/-- **The number of elements is arithmetical.** -/
theorem ar_hasCard (h𝒩 : ArithClosed 𝒩) {R : α → β → Prop} (h : Ar 𝒩 fun p : α × β ↦ R p.1 p.2)
    {c : α → ℕ} (hc : Primrec c) : Ar 𝒩 fun a ↦ HasCard {x | R a x} (c a) := by
  classical
  obtain ⟨Q, hQ, hQR⟩ : ∃ Q : α × β → Prop, Ar 𝒩 Q ∧ ∀ a x, R a x ↔ Q (a, x) :=
    ⟨_, h, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun a ↦ ∃ l : List β, (∀ i j : ℕ, i < j → j < l.length → ¬ l[i]? = l[j]?) ∧
      (∀ x : β, (x ∈ l → Q (a, x)) ∧ (Q (a, x) → x ∈ l)) ∧ l.length = c a := by
    arith h𝒩 [hQ, hc]
  refine this.of_iff fun a ↦ ⟨fun ⟨l, h1, h2, h3⟩ ↦ ?_, fun ⟨F, h1, h2⟩ ↦ ?_⟩
  · have hn : l.Nodup := List.nodup_iff_getElem?_ne_getElem?.mpr h1
    refine ⟨l.toFinset, fun x ↦ ?_, by rw [List.toFinset_card_of_nodup hn, h3]⟩
    rw [List.mem_toFinset, Set.mem_ofPred_eq, hQR]
    exact ⟨(h2 x).1, (h2 x).2⟩
  · refine ⟨F.toList, List.nodup_iff_getElem?_ne_getElem?.mp F.nodup_toList, fun x ↦ ?_,
      by rw [Finset.length_toList, h2]⟩
    rw [Finset.mem_toList, h1, ← hQR]
    exact ⟨id, id⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Arithmetical relations between three natural numbers are given by sets in the model. -/
theorem exists_rel {R : ℕ → ℕ → ℕ → Prop}
    (h : Ar (reals M) fun p : ℕ × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2) :
    ∃ ρ ∈ M, ∀ j d a : ℕ, ZFSet.pair (zfNat.{u} j) (ZFSet.pair (zfNat d) (zfNat a)) ∈ ρ ↔
      R j d a := by
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := M) (f := Nat.pair) Primrec₂.natPair
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  let S : Set ℕ := {n | ∃ a : ℕ × ℕ × ℕ, decode n = some a ∧ R a.1 a.2.1 a.2.2}
  have hS : natSet.{u} S ∈ M := h
  refine ⟨_, pairSep_mem (P := fun j z ↦ ∃ d ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    z = ZFSet.pair d a ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair d a) m ∈ φ ∧ ZFSet.pair (ZFSet.pair j m) n ∈ φ ∧ n ∈ natSet S)
    (by zfdef) hω (prod_mem hω hω), fun j d a ↦ ?_⟩
  have key : Nat.pair j (Nat.pair d a) ∈ S ↔ R j d a := by
    have h1 : (decode (Nat.pair j (Nat.pair d a)) : Option (ℕ × ℕ × ℕ)) = some (j, d, a) :=
      encodek (j, d, a)
    simp only [S, Set.mem_ofPred_eq, h1, Option.some.injEq, exists_eq_left']
  rw [ZFSet.mem_pairSep, ← key]
  constructor
  · rintro ⟨_, -, _, -, he, d', hd, a', ha, he', m, hm, n, hn, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := (hp _ _ _).mp h1
    obtain rfl := (hp _ _ _).mp h2
    exact zfNat_mem_natSet.mp h3
  · exact fun h1 ↦ ⟨_, zfNat_mem_omega j, _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega d,
      zfNat_mem_omega a⟩, rfl, _, zfNat_mem_omega d, _, zfNat_mem_omega a, rfl, _,
      zfNat_mem_omega _, _, zfNat_mem_omega _, (hp _ _ _).mpr rfl, (hp _ _ _).mpr rfl,
      zfNat_mem_natSet.mpr h1⟩

/-- Arithmetical relations between natural numbers and finite sets of natural numbers are given by
sets in the model. -/
theorem exists_finRel {R : ℕ → ℕ → Set ℕ → Prop} (hf : ∀ {j n S}, R j n S → S.Finite)
    (h : Ar (reals M) fun p : ℕ × ℕ × List ℕ ↦ R p.1 p.2.1 {d | d ∈ p.2.2}) :
    ∃ ρ ∈ M, ∀ (j n : ℕ) (O : ZFSet.{u}), ZFSet.pair (zfNat.{u} j) (ZFSet.pair (zfNat n) O) ∈ ρ ↔
      O ⊆ ZFSet.omega ∧ R j n {d | zfNat d ∈ O} := by
  classical
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hpw := powersetIn_mem hω
  obtain ⟨φ, hφ, hφi⟩ := exists_rel (M := M) (R := fun j n c ↦ ∃ l : List ℕ, encode l = c ∧
      R j n {d | d ∈ l}) (by
    obtain ⟨Q, hQ, hQR⟩ : ∃ Q : ℕ × ℕ × List ℕ → Prop, Ar (reals M) Q ∧
      ∀ j n l, R j n {d | d ∈ l} ↔ Q (j, n, l) := ⟨_, h, fun _ _ _ ↦ Iff.rfl⟩
    have h𝒩 := arithClosed_reals (V := M)
    simp only [hQR]
    arith h𝒩 [hQ])
  obtain ⟨ε, hε, hεi⟩ := exists_rel (M := M) (R := fun c d _ ↦ ∃ l : List ℕ, encode l = c ∧
      d ∈ l) (by
    have h𝒩 := arithClosed_reals (V := M)
    arith h𝒩)
  have h0 : ∅ ∈ M := empty_mem M
  refine ⟨_, pairSep_mem (P := fun j z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ O ∈ powersetIn M ZFSet.omega.{u},
    z = ZFSet.pair n O ∧ ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair j (ZFSet.pair n c) ∈ φ ∧
      ∀ d ∈ ZFSet.omega.{u}, d ∈ O ↔ ZFSet.pair c (ZFSet.pair d ∅) ∈ ε)
    (by zfdef) hω (prod_mem hω hpw), fun j n O ↦ ?_⟩
  have hε' (l : List ℕ) (d : ℕ) :
      ZFSet.pair (zfNat.{u} (encode l)) (ZFSet.pair (zfNat d) ∅) ∈ ε ↔ d ∈ l := by
    refine (hεi _ d 0).trans ⟨fun ⟨l', h1, h2⟩ ↦ encode_injective h1 ▸ h2, fun h ↦ ⟨l, rfl, h⟩⟩
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, he, n', hn, O', hO, he', c, hc, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨l, rfl, hl⟩ := (hφi _ _ _).mp h1
    refine ⟨((mem_powersetIn hω).mp hO).2, ?_⟩
    rwa [show {d : ℕ | zfNat.{u} d ∈ O} = {d | d ∈ l} from Set.ext fun d ↦
      (h2 _ (zfNat_mem_omega d)).trans (hε' l d)]
  · rintro ⟨hOω, h1⟩
    have hfin := hf h1
    have hl : {d : ℕ | zfNat.{u} d ∈ O} = {d | d ∈ hfin.toFinset.toList} := Set.ext fun d ↦ by simp
    have hO : O ∈ M := by
      have h2 := hfin.image zfNat.{u}
      obtain ⟨y, hy, h3⟩ := finite_mem (V := M) h2 (Set.image_subset_iff.mpr fun n _ ↦ zfNat_mem n)
      convert hy using 1
      refine ZFSet.ext fun z ↦ (Iff.trans ?_ (h3 z).symm)
      refine ⟨fun hz ↦ ?_, fun ⟨d, hd, he⟩ ↦ he ▸ hd⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hOω hz)
      exact ⟨d, hz, rfl⟩
    have hO' := (mem_powersetIn hω).mpr ⟨hO, hOω⟩
    refine ⟨_, zfNat_mem_omega j, _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hO'⟩, rfl, _,
      zfNat_mem_omega n, _, hO', rfl, _, zfNat_mem_omega (encode hfin.toFinset.toList),
      (hφi _ _ _).mpr ⟨_, rfl, hl ▸ h1⟩, fun d hd ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    rw [hε', Finset.mem_toList, Set.Finite.mem_toFinset]
    rfl

end TopologyByExample.Forcing.MeasuredQSet
