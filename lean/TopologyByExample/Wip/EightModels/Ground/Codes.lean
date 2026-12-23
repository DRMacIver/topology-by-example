/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.Tests
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Selector

/-!
# Real codes for Borel sets

Let `Y` be a set of reals in a transitive model `N`. We show that the Borel subsets of `Y` in `N`
are the sets with codes in `N`. A code is a set `c` of natural numbers. It gives a relation between
natural numbers, the nodes, and assigns some basic sets to each node. A set `e` of nodes is an
evaluation of `c` at `z` if a node belongs to `e` exactly if `z` belongs to one of its basic sets or
one of its children does not belong to `e`. The code is well founded in `N`, and evaluations at all
members of `Y` exist in `N`. It gives the set of all `z` at which `0` belongs to the evaluation.

So being a code, and membership in the coded set, are expressed with quantifiers over natural
numbers and reals of the model.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight Encodable RandomGuess
  CreatureQSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Y A : ZFSet.{u}} {c z e e' D : Set ℕ}

/-- The set `e` is an evaluation of the code `c` at `z`. -/
def IsEval (c z e : Set ℕ) : Prop :=
  ∀ n, n ∈ e ↔ (∃ k, Nat.pair 0 (Nat.pair n k) ∈ c ∧ k ∈ z) ∨
    ∃ m, Nat.pair 1 (Nat.pair n m) ∈ c ∧ m ∉ e

/-- The set `c` is well founded for the sets in `𝒩`, and it has evaluations in `𝒩` at all members
of `Z`. -/
def IsCode (𝒩 Z : Set (Set ℕ)) (c : Set ℕ) : Prop :=
  (∀ X ∈ 𝒩, (∀ n ∈ X, ∃ m ∈ X, Nat.pair 1 (Nat.pair n m) ∈ c) → ∀ n, n ∉ X) ∧
    ∀ z ∈ Z, ∃ e ∈ 𝒩, IsEval c z e

/-- The real `z` belongs to the set with the code `c`. -/
def InCode (𝒩 : Set (Set ℕ)) (c z : Set ℕ) : Prop := ∃ e ∈ 𝒩, IsEval c z e ∧ 0 ∈ e

/-- The members of a set of reals. -/
def realsOf (Y : ZFSet.{u}) : Set (Set ℕ) := {z | natSet z ∈ Y}

theorem mem_realsOf : z ∈ realsOf Y ↔ natSet z ∈ Y := Iff.rfl

theorem exists_real' {x : ZFSet.{u}} (hx : x ∈ powersetIn N ZFSet.omega) :
    ∃ S ∈ reals N, natSet S = x := by
  obtain ⟨hxV, hx⟩ := (mem_powersetIn omega_mem).mp hx
  obtain ⟨S, rfl⟩ := exists_natSet hx
  exact ⟨S, hxV, rfl⟩

/-- Evaluations of a well-founded code are unique. -/
theorem IsEval.unique {Z : Set (Set ℕ)} (hc : IsCode (reals N) Z c) (he : e ∈ reals N)
    (he' : e' ∈ reals N) (h : IsEval c z e) (h' : IsEval c z e') : e = e' := by
  have h₁ := ar_mem he
  have h₂ := ar_mem he'
  have h𝒩 := arithClosed_reals (V := N)
  have hX : {n | ¬ (n ∈ e ↔ n ∈ e')} ∈ reals N := mem_of_ar (by
    simp only [Set.mem_ofPred_eq, iff_iff_implies_and_implies]
    arith h𝒩 [h₁, h₂])
  refine Set.ext fun n ↦ not_not.mp (hc.1 _ hX (fun n hn ↦ ?_) n)
  by_contra hcon
  refine hn ((h n).trans (Iff.trans ?_ (h' n).symm))
  refine or_congr_right (exists_congr fun m ↦ and_congr_right fun hm ↦ not_congr ?_)
  by_contra hne
  exact hcon ⟨m, hne, hm⟩

/-! ### Definability -/

/-- Being an evaluation is definable. -/
theorem exists_evalRel : ∃ E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 N E ∧
    ∀ c ∈ reals N, ∀ z ∈ reals N, ∀ e ∈ reals N, E (natSet c) (natSet z) (natSet e) ↔
      IsEval c z e := by
  obtain ⟨A, hA, hA'⟩ := exists_definable3 (N := N) (R := fun c z n ↦
    ∃ k, Nat.pair 0 (Nat.pair n k) ∈ c ∧ k ∈ z) (by uarith [Primrec₂.natPair])
  obtain ⟨B, hB, hB'⟩ := exists_definable3 (N := N) (R := fun c e n ↦
    ∃ m, Nat.pair 1 (Nat.pair n m) ∈ c ∧ m ∉ e) (by uarith [Primrec₂.natPair])
  have hω := omega_mem (M := N)
  refine ⟨fun c z e ↦ ∀ n ∈ ZFSet.omega.{u}, n ∈ e ↔ A c z n ∨ B c e n, by zfdef [hA, hB],
    fun c hc z hz e he ↦ ⟨fun h n ↦ ?_, fun h n hn ↦ ?_⟩⟩
  · have := h _ (zfNat_mem_omega n)
    rwa [hA' c hc z hz, hB' c hc e he, zfNat_mem_natSet] at this
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [hA' c hc z hz, hB' c hc e he, zfNat_mem_natSet]
    exact h n

/-- Being a code is definable, and so is membership in the coded set. -/
theorem exists_codeRel (hY : IsSpace N Y) : ∃ C : ZFSet.{u} → Prop, Definable1 N C ∧
    (∀ c ∈ reals N, C (natSet c) ↔ IsCode (reals N) (realsOf Y) c) ∧
    ∃ I : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N I ∧
      ∀ c ∈ reals N, ∀ z ∈ reals N, I (natSet c) (natSet z) ↔ InCode (reals N) c z := by
  obtain ⟨E, hE, hE'⟩ := exists_evalRel (N := N)
  obtain ⟨K, hK, hK'⟩ := UAr.definable (V := N) (R := fun c X ↦
    (∀ n, n ∈ X → ∃ m, m ∈ X ∧ Nat.pair 1 (Nat.pair n m) ∈ c) → ∀ n, n ∉ X) (by
    uarith [Primrec₂.natPair])
  have hω := omega_mem (M := N)
  have hP := powersetIn_mem hω
  have hYm := hY.mem
  have h0 : zfNat.{u} 0 ∈ N := trans hω (zfNat_mem_omega 0)
  have hpow {x : Set ℕ} (hx : x ∈ reals N) : natSet.{u} x ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hx, natSet_subset x⟩
  refine ⟨fun c ↦ (∀ X ∈ powersetIn N ZFSet.omega.{u}, K c X) ∧ ∀ z ∈ Y,
    ∃ e ∈ powersetIn N ZFSet.omega.{u}, E c z e, by zfdef [hK, hE], fun c hc ↦ ?_,
    fun c z ↦ ∃ e ∈ powersetIn N ZFSet.omega.{u}, E c z e ∧ zfNat 0 ∈ e, by zfdef [hE],
    fun c hc z hz ↦ ?_⟩
  · refine and_congr ⟨fun h X hX ↦ (hK' c X hc hX).mp (h _ (hpow hX)), fun h X hX ↦ ?_⟩
      ⟨fun h z hz ↦ ?_, fun h z hz ↦ ?_⟩
    · obtain ⟨X, kX, rfl⟩ := exists_real' hX
      exact (hK' c X hc kX).mpr (h X kX)
    · obtain ⟨e, he, h⟩ := h _ (mem_realsOf.mp hz)
      obtain ⟨e, ke, rfl⟩ := exists_real' he
      exact ⟨e, ke, (hE' c hc z (trans hYm hz) e ke).mp h⟩
    · obtain ⟨z, kz, rfl⟩ := exists_real' (hY.sub hz)
      obtain ⟨e, ke, h⟩ := h z (mem_realsOf.mpr hz)
      exact ⟨_, hpow ke, (hE' c hc z kz e ke).mpr h⟩
  · constructor
    · rintro ⟨e, he, h, h'⟩
      obtain ⟨e, ke, rfl⟩ := exists_real' he
      exact ⟨e, ke, (hE' c hc z hz e ke).mp h, zfNat_mem_natSet.mp h'⟩
    · rintro ⟨e, ke, h, h'⟩
      exact ⟨_, hpow ke, (hE' c hc z hz e ke).mpr h, zfNat_mem_natSet.mpr h'⟩

/-- Countably many choices of reals are the rows of one real. -/
theorem exists_rows {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 N P)
    (h : ∀ i, ∃ x ∈ reals N, P (zfNat i) (natSet x)) :
    ∃ D ∈ reals N, ∀ i, P (zfNat i) (natSet (row D i)) := by
  have hω := omega_mem (M := N)
  have hPω := powersetIn_mem hω
  obtain ⟨F, hF, hFf, hFP⟩ := exists_selector_of_definable hω hPω hP fun i hi ↦ by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨x, hx, h⟩ := h i
    exact ⟨_, (mem_powersetIn hω).mpr ⟨hx, natSet_subset x⟩, h⟩
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := N) (f := Nat.pair) Primrec₂.natPair
  have hfn := isFunction_of_isFunc hFf
  have hFi (i : ℕ) : ZFSet.pair (zfNat i) (apply F (zfNat i)) ∈ F :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hFf).symm ▸ zfNat_mem_omega i)
  have hD : {k | zfNat.{u} k.unpair.2 ∈ apply F (zfNat k.unpair.1)} ∈ reals N := by
    refine mem_reals (P := fun k ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair i m) k ∈ φ ∧ ∃ x ∈ powersetIn N ZFSet.omega.{u},
        ZFSet.pair i x ∈ F ∧ m ∈ x) (by zfdef) fun k ↦ ?_
    simp only [exists_nat, hp, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨i, m, rfl, x, -, hx, hm⟩
      rw [Nat.unpair_pair, apply_eq_of_mem hfn hx]
      exact hm
    · exact fun h ↦ ⟨_, _, (Nat.pair_unpair k).symm, _,
        (ZFSet.pair_mem_prod.mp (hFf.1 (hFi _))).2, hFi _, h⟩
  refine ⟨_, hD, fun i ↦ ?_⟩
  convert hFP _ (zfNat_mem_omega i) using 1
  obtain ⟨x, -, hx⟩ := exists_real' (ZFSet.pair_mem_prod.mp (hFf.1 (hFi i))).2
  rw [← hx]
  congr 1
  ext m
  simp [row, ← hx]

/-! ### Sets with codes are Borel sets -/

/-- **Sets with codes are Borel sets.** -/
theorem exists_borel_of_isCode (hY : IsSpace N Y) (hc : c ∈ reals N)
    (h : IsCode (reals N) (realsOf Y) c) :
    ∃ B ∈ borelIn N Y, ∀ z, natSet z ∈ Y → (natSet z ∈ B ↔ InCode (reals N) c z) := by
  obtain ⟨E, hE, hE'⟩ := exists_evalRel (N := N)
  have hω := omega_mem (M := N)
  have hPω := powersetIn_mem hω
  have hYm := hY.mem
  have hb := borelIn_mem hYm
  have hcN : natSet.{u} c ∈ N := hc
  let I (n z : ZFSet.{u}) : Prop := ∃ e ∈ powersetIn N ZFSet.omega.{u}, E (natSet c) z e ∧ n ∈ e
  have hI : Definable2 N I := by zfdef [hE]
  have hIi (n : ℕ) (z : Set ℕ) (hz : z ∈ reals N) : I (zfNat n) (natSet z) ↔
      ∃ e ∈ reals N, IsEval c z e ∧ n ∈ e := by
    constructor
    · rintro ⟨e, he, h, h'⟩
      obtain ⟨e, ke, rfl⟩ := exists_real' he
      exact ⟨e, ke, (hE' c hc z hz e ke).mp h, zfNat_mem_natSet.mp h'⟩
    · rintro ⟨e, ke, h, h'⟩
      exact ⟨_, (mem_powersetIn hω).mpr ⟨ke, natSet_subset e⟩, (hE' c hc z hz e ke).mpr h,
        zfNat_mem_natSet.mpr h'⟩
  -- the nodes which do not give a Borel set
  have hX : {n : ℕ | ¬ ∃ B ∈ borelIn N Y, ∀ z ∈ Y, z ∈ B ↔ I (zfNat n) z} ∈ reals N :=
    mem_reals (P := fun n ↦ ¬ ∃ B ∈ borelIn N Y, ∀ z ∈ Y, z ∈ B ↔ I n z) (by zfdef [hI])
      fun n ↦ Iff.rfl
  have hB := h.1 _ hX (fun n hn ↦ ?_) 0
  · obtain ⟨B, hB, h'⟩ := not_not.mp hB
    exact ⟨B, hB, fun z hz ↦ (h' _ hz).trans (hIi 0 z (trans hYm hz))⟩
  by_contra hcon
  refine hn ?_
  have hch (m : ℕ) (hm : Nat.pair 1 (Nat.pair n m) ∈ c) :
      ∃ B ∈ borelIn N Y, ∀ z ∈ Y, z ∈ B ↔ I (zfNat m) z := by
    by_contra hm'
    exact hcon ⟨m, hm', hm⟩
  obtain ⟨K, hK, hK'⟩ := exists_definable3 (N := N) (R := fun c _ m ↦
    Nat.pair 1 (Nat.pair n m) ∈ c) (by uarith [Primrec₂.natPair])
  have h₁ : Bo N Y fun z m ↦ Nat.pair 1 (Nat.pair n m) ∈ c ∧ ¬ I (zfNat m) (natSet z) := by
    refine .of_definable hY (P := fun m z ↦ K (natSet c) (natSet c) m ∧ ¬ I m z)
      (by zfdef [hK, hI]) (fun m z _ ↦ and_congr_left fun _ ↦ hK' c hc c hc m) fun m ↦ ?_
    by_cases hm : Nat.pair 1 (Nat.pair n m) ∈ c
    · obtain ⟨B, hB, h'⟩ := hch m hm
      refine ⟨_, compl_mem_borelIn hYm hB, fun z hz ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hz, h' _ hz, and_iff_right hm]
    · obtain ⟨B, hB, h'⟩ := (Bo.lt (N := N) hY (α := ℕ) (f := id) (g := fun _ ↦ 0) .id
        (.const 0)).exists_borel hY 0
      exact ⟨B, hB, fun z hz ↦ (h' z hz).trans (by simp [hm])⟩
  have hcA := ar_mem hc
  have h₂ : Bo N Y fun _ (p : ℕ × ℕ) ↦ Nat.pair 0 (Nat.pair n p.2) ∈ c :=
    (Bo.ar hY (R := fun k : ℕ ↦ k ∈ c) hcA).comp hY (Primrec₂.natPair.comp (.const 0)
      (Primrec₂.natPair.comp (.const n) .snd))
  have h₃ : Bo N Y fun z (_ : ℕ) ↦ (∃ k, Nat.pair 0 (Nat.pair n k) ∈ c ∧ k ∈ z) ∨
      ∃ m, Nat.pair 1 (Nat.pair n m) ∈ c ∧ ¬ I (zfNat m) (natSet z) := by
    refine .or hY (.ex hY (.and hY h₂ (.mem hY .snd))) (.ex hY (h₁.comp hY .snd))
  obtain ⟨B, hB, h'⟩ := h₃.exists_borel hY 0
  refine ⟨B, hB, fun z hz ↦ ?_⟩
  obtain ⟨z, kz, rfl⟩ := exists_real' (hY.sub hz)
  rw [h' z hz]
  obtain ⟨e, he, hez⟩ := h.2 z hz
  have hIe (m : ℕ) : I (zfNat m) (natSet z) ↔ m ∈ e := by
    rw [hIi m z kz]
    exact ⟨fun ⟨e', ke, h₁, h₂⟩ ↦ IsEval.unique h ke he h₁ hez ▸ h₂, fun hm ↦ ⟨e, he, hez, hm⟩⟩
  simp only [hIe]
  exact (hez n).symm

/-! ### Borel sets have codes -/

/-- The code which is put together from the rows of `D`. -/
def joinCode (D : Set ℕ) : Set ℕ := {k | ∃ a b, (k = Nat.pair 0 (Nat.pair a b) ∧
    ∃ i n, a = Nat.pair i n + 1 ∧ Nat.pair i (Nat.pair 0 (Nat.pair n b)) ∈ D) ∨
  (k = Nat.pair 1 (Nat.pair a b) ∧ ((a = 0 ∧ ∃ i, b = Nat.pair i 0 + 1) ∨
    ∃ i n m, a = Nat.pair i n + 1 ∧ b = Nat.pair i m + 1 ∧
      Nat.pair i (Nat.pair 1 (Nat.pair n m)) ∈ D))}

theorem joinCode_zero {a b : ℕ} : Nat.pair 0 (Nat.pair a b) ∈ joinCode D ↔
    ∃ i n, a = Nat.pair i n + 1 ∧ Nat.pair i (Nat.pair 0 (Nat.pair n b)) ∈ D := by
  constructor
  · rintro ⟨a', b', ⟨h, h'⟩ | ⟨h, -⟩⟩
    · obtain ⟨-, h⟩ := Nat.pair_eq_pair.mp h
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h
      exact h'
    · exact absurd (Nat.pair_eq_pair.mp h).1 zero_ne_one
  · exact fun h ↦ ⟨a, b, .inl ⟨rfl, h⟩⟩

theorem joinCode_one {a b : ℕ} : Nat.pair 1 (Nat.pair a b) ∈ joinCode D ↔
    (a = 0 ∧ ∃ i, b = Nat.pair i 0 + 1) ∨ ∃ i n m, a = Nat.pair i n + 1 ∧ b = Nat.pair i m + 1 ∧
      Nat.pair i (Nat.pair 1 (Nat.pair n m)) ∈ D := by
  constructor
  · rintro ⟨a', b', ⟨h, -⟩ | ⟨h, h'⟩⟩
    · exact absurd (Nat.pair_eq_pair.mp h).1 one_ne_zero
    · obtain ⟨-, h⟩ := Nat.pair_eq_pair.mp h
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h
      exact h'
  · exact fun h ↦ ⟨a, b, .inr ⟨rfl, h⟩⟩

theorem joinCode_mem (hD : D ∈ reals N) : joinCode D ∈ reals N := by
  have h := ar_mem hD
  have h𝒩 := arithClosed_reals (V := N)
  refine mem_of_ar ?_
  simp only [joinCode, Set.mem_ofPred_eq]
  arith h𝒩 [h, Primrec₂.natPair]

theorem row_mem (hD : D ∈ reals N) (i : ℕ) : row D i ∈ reals N := by
  have h := ar_mem hD
  have h𝒩 := arithClosed_reals (V := N)
  refine mem_of_ar ?_
  simp only [row, Set.mem_ofPred_eq]
  arith h𝒩 [h, Primrec₂.natPair]

/-- The set coded by the join is the union of the complements of the sets coded by the rows. -/
theorem isCode_joinCode (hY : IsSpace N Y) (hD : D ∈ reals N)
    (h : ∀ i, IsCode (reals N) (realsOf Y) (row D i)) :
    IsCode (reals N) (realsOf Y) (joinCode D) ∧ ∀ z ∈ realsOf Y,
      (InCode (reals N) (joinCode D) z ↔ ∃ i, ¬ InCode (reals N) (row D i) z) := by
  have h𝒩 := arithClosed_reals (V := N)
  have hω := omega_mem (M := N)
  have hPω := powersetIn_mem hω
  have hrow := row_mem hD
  -- the evaluations
  have key (z : Set ℕ) (hz : z ∈ realsOf Y) : ∃ e ∈ reals N, IsEval (joinCode D) z e ∧
      (0 ∈ e ↔ ∃ i, ¬ InCode (reals N) (row D i) z) := by
    have kz : z ∈ reals N := trans hY.mem hz
    have hzN : natSet.{u} z ∈ N := kz
    choose ev hev hev' using fun i ↦ (h i).2 z hz
    obtain ⟨E, hE, hE'⟩ := exists_evalRel (N := N)
    obtain ⟨W, hW, hW'⟩ := exists_definable3 (N := N) (R := fun D x i ↦ ∀ k, k ∈ x ↔
      Nat.pair i k ∈ D) (by uarith [Primrec₂.natPair])
    have hDN : natSet.{u} D ∈ N := hD
    obtain ⟨F, hF, hFi⟩ := exists_rows (N := N) (P := fun i e ↦
      ∃ x ∈ powersetIn N ZFSet.omega.{u}, W (natSet D) x i ∧ E x (natSet z) e)
      (by zfdef [hW, hE]) fun i ↦ ⟨ev i, hev i, _,
        (mem_powersetIn hω).mpr ⟨hrow i, natSet_subset _⟩, (hW' D hD _ (hrow i) i).mpr
          fun k ↦ Iff.rfl, (hE' _ (hrow i) z kz _ (hev i)).mpr (hev' i)⟩
    have hFr := row_mem hF
    have hFe (i : ℕ) : IsEval (row D i) z (row F i) := by
      obtain ⟨x, hx, h₁, h₂⟩ := hFi i
      obtain ⟨x, kx, rfl⟩ := exists_real' hx
      obtain rfl : x = row D i := Set.ext ((hW' D hD x kx i).mp h₁)
      exact (hE' _ kx z kz _ (hFr i)).mp h₂
    have hIn (i : ℕ) : InCode (reals N) (row D i) z ↔ Nat.pair i 0 ∈ F :=
      ⟨fun ⟨e, he, h₁, h₂⟩ ↦ (IsEval.unique (h i) he (hFr i) h₁ (hFe i) ▸ h₂ : 0 ∈ row F i),
        fun h ↦ ⟨_, hFr i, hFe i, h⟩⟩
    have hFA := ar_mem hF
    let e : Set ℕ := {a | (∃ i n, a = Nat.pair i n + 1 ∧ Nat.pair i n ∈ F) ∨
      (a = 0 ∧ ∃ i, Nat.pair i 0 ∉ F)}
    have he0 : 0 ∈ e ↔ ∃ i, Nat.pair i 0 ∉ F := by simp [e]
    have hes (i n : ℕ) : Nat.pair i n + 1 ∈ e ↔ Nat.pair i n ∈ F := by
      constructor
      · rintro (⟨_, _, h, h'⟩ | ⟨h, -⟩)
        · exact Nat.succ_injective h ▸ h'
        · exact absurd h (Nat.succ_ne_zero _)
      · exact fun h ↦ .inl ⟨i, n, rfl, h⟩
    refine ⟨e, mem_of_ar ?_, fun a ↦ ?_, he0.trans (exists_congr fun i ↦ (not_congr (hIn i)).symm)⟩
    · simp only [e, Set.mem_ofPred_eq]
      arith h𝒩 [hFA, Primrec₂.natPair]
    · simp only [joinCode_zero, joinCode_one]
      rcases a with _ | a
      · rw [he0]
        constructor
        · exact fun ⟨i, hi⟩ ↦ .inr ⟨_, .inl ⟨rfl, i, rfl⟩, fun h ↦ hi ((hes i 0).mp h)⟩
        · rintro (⟨k, ⟨i, n, h, -⟩, -⟩ | ⟨m, ⟨-, i, rfl⟩ | ⟨i, n, m', h, -⟩, hm⟩)
          · exact absurd h.symm (Nat.succ_ne_zero _)
          · exact ⟨i, fun h ↦ hm ((hes i 0).mpr h)⟩
          · exact absurd h.symm (Nat.succ_ne_zero _)
      · obtain ⟨i, n, rfl⟩ : ∃ i n, a = Nat.pair i n := ⟨_, _, (Nat.pair_unpair a).symm⟩
        rw [hes]
        refine (hFe i n).trans (or_congr (exists_congr fun k ↦ and_congr_left fun _ ↦ ?_) ?_)
        · constructor
          · exact fun h ↦ ⟨i, n, rfl, h⟩
          · rintro ⟨i', n', h, h'⟩
            obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (Nat.succ_injective h)
            exact h'
        · constructor
          · exact fun ⟨m, h, hm⟩ ↦ ⟨_, .inr ⟨i, n, m, rfl, rfl, h⟩, fun h ↦ hm ((hes i m).mp h)⟩
          · rintro ⟨m, ⟨h, -⟩ | ⟨i', n', m', h, rfl, h'⟩, hm⟩
            · exact absurd h (Nat.succ_ne_zero _)
            · obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (Nat.succ_injective h)
              exact ⟨m', h', fun h ↦ hm ((hes i m').mpr h)⟩
  have hcode : IsCode (reals N) (realsOf Y) (joinCode D) := by
    refine ⟨fun X hX hcl ↦ ?_, fun z hz ↦ let ⟨e, he, h, _⟩ := key z hz; ⟨e, he, h⟩⟩
    have hXA := ar_mem hX
    have hXs (i n : ℕ) : Nat.pair i n + 1 ∉ X := by
      have hXi : {n | Nat.pair i n + 1 ∈ X} ∈ reals N := mem_of_ar (by
        simp only [Set.mem_ofPred_eq]
        arith h𝒩 [hXA, Primrec₂.natPair])
      refine (h i).1 _ hXi (fun n hn ↦ ?_) n
      obtain ⟨m, hm, h'⟩ := hcl _ hn
      rcases joinCode_one.mp h' with ⟨h, -⟩ | ⟨i', n', m', h, rfl, h'⟩
      · exact absurd h (Nat.succ_ne_zero _)
      · obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (Nat.succ_injective h)
        exact ⟨m', hm, h'⟩
    have hXs' (a : ℕ) : a + 1 ∉ X := by
      rw [← Nat.pair_unpair a]
      exact hXs _ _
    rintro (_ | a) ha
    · obtain ⟨m, hm, h'⟩ := hcl _ ha
      rcases joinCode_one.mp h' with ⟨-, i, rfl⟩ | ⟨i', n', m', h, -⟩
      · exact hXs _ _ hm
      · exact absurd h.symm (Nat.succ_ne_zero _)
    · exact hXs' a ha
  refine ⟨hcode, fun z hz ↦ ?_⟩
  obtain ⟨e, he, h₁, h₂⟩ := key z hz
  rw [← h₂]
  exact ⟨fun ⟨e', he', h₃, h₄⟩ ↦ IsEval.unique hcode he' he h₃ h₁ ▸ h₄, fun h ↦ ⟨e, he, h₁, h⟩⟩

/-- **Borel sets have codes.** -/
theorem exists_isCode_of_mem_borelIn (hY : IsSpace N Y) (hA : A ∈ borelIn N Y) :
    ∃ c ∈ reals N, IsCode (reals N) (realsOf Y) c ∧ ∀ z ∈ realsOf Y,
      (InCode (reals N) c z ↔ natSet z ∈ A) := by
  have h𝒩 := arithClosed_reals (V := N)
  have hYm := hY.mem
  have hω := omega_mem (M := N)
  have hPω := powersetIn_mem hω
  obtain ⟨C, hC, hC', I, hI, hI'⟩ := exists_codeRel hY
  let Q (c A : ZFSet.{u}) : Prop := C c ∧ ∀ z ∈ Y, I c z ↔ z ∈ A
  have hQ : Definable2 N Q := by zfdef [hC, hI]
  have hQi {c : Set ℕ} (hc : c ∈ reals N) (A : ZFSet.{u}) : Q (natSet c) A ↔
      IsCode (reals N) (realsOf Y) c ∧ ∀ z ∈ realsOf Y,
        (InCode (reals N) c z ↔ natSet z ∈ A) := by
    refine and_congr (hC' c hc) ⟨fun h z hz ↦ ?_, fun h z hz ↦ ?_⟩
    · exact (hI' c hc z (trans hYm hz)).symm.trans (h _ hz)
    · obtain ⟨z, kz, rfl⟩ := exists_real' (hY.sub hz)
      exact (hI' c hc z kz).trans (h z hz)
  have hex {A : ZFSet.{u}} : (∃ c ∈ powersetIn N ZFSet.omega.{u}, Q c A) ↔ ∃ c ∈ reals N,
      IsCode (reals N) (realsOf Y) c ∧ ∀ z ∈ realsOf Y,
        (InCode (reals N) c z ↔ natSet z ∈ A) := by
    constructor
    · rintro ⟨c, hc, h⟩
      obtain ⟨c, kc, rfl⟩ := exists_real' hc
      exact ⟨c, kc, (hQi kc A).mp h⟩
    · rintro ⟨c, kc, h⟩
      exact ⟨_, (mem_powersetIn hω).mpr ⟨kc, natSet_subset c⟩, (hQi kc A).mpr h⟩
  -- complements
  have hcompl {A : ZFSet.{u}} (h : ∃ c ∈ reals N, IsCode (reals N) (realsOf Y) c ∧
      ∀ z ∈ realsOf Y, (InCode (reals N) c z ↔ natSet z ∈ A)) :
      ∃ c ∈ reals N, IsCode (reals N) (realsOf Y) c ∧
        ∀ z ∈ realsOf Y, (InCode (reals N) c z ↔ natSet z ∉ A) := by
    obtain ⟨c, hc, h₁, h₂⟩ := h
    have hcA := ar_mem hc
    have hD : {k | k.unpair.2 ∈ c} ∈ reals N := mem_of_ar (by
      simp only [Set.mem_ofPred_eq]
      arith h𝒩 [hcA, Primrec.unpair])
    have hr (i : ℕ) : row {k | k.unpair.2 ∈ c} i = c := by simp [row]
    obtain ⟨h₃, h₄⟩ := isCode_joinCode hY hD fun i ↦ (hr i).symm ▸ h₁
    refine ⟨_, joinCode_mem hD, h₃, fun z hz ↦ (h₄ z hz).trans ?_⟩
    simp only [hr, h₂ z hz, exists_const]
  refine hex.mp (borel_induction hYm (P := fun A ↦ ∃ c ∈ powersetIn N ZFSet.omega.{u}, Q c A)
    (by zfdef [hQ]) (fun k ↦ hex.mpr ?_) (fun A _ h ↦ hex.mpr ?_) (fun f hf hff ih ↦ hex.mpr ?_) hA)
  · -- one node with one basic set
    have hb (a b : ℕ) : Nat.pair 0 (Nat.pair a b) ∈ ({Nat.pair 0 (Nat.pair 0 k)} : Set ℕ) ↔
        a = 0 ∧ b = k := by simp [Nat.pair_eq_pair]
    have hb' (a b : ℕ) : Nat.pair 1 (Nat.pair a b) ∉ ({Nat.pair 0 (Nat.pair 0 k)} : Set ℕ) := by
      simp [Nat.pair_eq_pair]
    have hev (z : Set ℕ) : IsEval {Nat.pair 0 (Nat.pair 0 k)} z {n | n = 0 ∧ k ∈ z} := fun n ↦ by
      simp only [hb, hb', false_and, exists_false, or_false, Set.mem_ofPred_eq]
      exact ⟨fun h ↦ ⟨k, ⟨h.1, rfl⟩, h.2⟩, fun ⟨_, h, h'⟩ ↦ ⟨h.1, h.2 ▸ h'⟩⟩
    have hem (z : Set ℕ) (hz : z ∈ realsOf Y) : {n | n = 0 ∧ k ∈ z} ∈ reals N := by
      have h := ar_mem (show z ∈ reals N from trans hYm hz)
      refine mem_of_ar ?_
      simp only [Set.mem_ofPred_eq]
      arith h𝒩 [h]
    have hcode : IsCode (reals N) (realsOf Y) {Nat.pair 0 (Nat.pair 0 k)} :=
      ⟨fun X _ h n hn ↦ let ⟨m, _, h⟩ := h n hn; hb' _ _ h, fun z hz ↦ ⟨_, hem z hz, hev z⟩⟩
    refine ⟨_, mem_of_ar ?_, hcode, fun z hz ↦ ?_⟩
    · simp only [Set.mem_singleton_iff]
      arith h𝒩 []
    · rw [ZFSet.mem_sep, and_iff_right (mem_realsOf.mp hz), zfNat_mem_natSet]
      exact ⟨fun ⟨e, he, h, h0⟩ ↦ (IsEval.unique hcode he (hem z hz) h (hev z) ▸ h0 :
        0 ∈ {n | n = 0 ∧ k ∈ z}).2, fun h ↦ ⟨_, hem z hz, hev z, rfl, h⟩⟩
  · obtain ⟨c, hc, h₁, h₂⟩ := hcompl (hex.mp h)
    exact ⟨c, hc, h₁, fun z hz ↦ (h₂ z hz).trans (by simp [mem_realsOf.mp hz])⟩
  · have hbN := borelIn_mem hYm
    have hfb {n A} (h : ZFSet.pair n A ∈ f) := (ZFSet.pair_mem_prod.mp (hff.1 h)).2
    obtain ⟨D, hD, h⟩ := exists_rows (N := N) (P := fun i c ↦ ∃ A ∈ borelIn N Y,
      ZFSet.pair i A ∈ f ∧ C c ∧ ∀ z ∈ Y, I c z ↔ z ∉ A) (by zfdef [hC, hI]) fun i ↦ by
        obtain ⟨A, hA, -⟩ := hff.2 _ (zfNat_mem_omega i)
        obtain ⟨c, hc, h₁, h₂⟩ := hcompl (hex.mp (ih _ _ hA))
        refine ⟨c, hc, A, hfb hA, hA, (hC' c hc).mpr h₁, fun z hz ↦ ?_⟩
        obtain ⟨z, kz, rfl⟩ := exists_real' (hY.sub hz)
        exact (hI' c hc z kz).trans (h₂ z hz)
    have hrow := row_mem hD
    choose B hB hBf hBC hBI using h
    obtain ⟨h₁, h₂⟩ := isCode_joinCode hY hD fun i ↦ (hC' _ (hrow i)).mp (hBC i)
    refine ⟨_, joinCode_mem hD, h₁, fun z hz ↦ (h₂ z hz).trans ?_⟩
    have hz' := mem_realsOf.mp hz
    rw [ZFSet.mem_sep, and_iff_right hz', exists_nat]
    refine exists_congr fun i ↦ ?_
    rw [← hI' _ (hrow i) z (trans hYm hz'), hBI i _ hz', not_not]
    exact ⟨fun h ↦ ⟨_, hB i, hBf i, h⟩, fun ⟨A, _, hA, h⟩ ↦
      (hff.2 _ (zfNat_mem_omega i)).unique hA (hBf i) ▸ h⟩

/-! ### Codes of tests -/

/-- The test with the code `c`. -/
def codeTest (𝒩 : Set (Set ℕ)) (P : ZFSet.{u}) (c : Set ℕ) (l : List (Pt P)) (n : ℕ) : Prop :=
  InCode 𝒩 c (code l n)

/-- **The tests are the relations with codes.** -/
theorem mem_tests_iff {P : ZFSet.{u}} (hP : IsSpace N P) {R : List (Pt P) → ℕ → Prop} :
    R ∈ Tests N P ↔ ∃ c ∈ reals N, IsCode (reals N) (realsOf (tspace P)) c ∧
      codeTest (reals N) P c = R := by
  constructor
  · rintro ⟨B, hB, h⟩
    obtain ⟨c, hc, h₁, h₂⟩ := exists_isCode_of_mem_borelIn hP.tspace hB
    exact ⟨c, hc, h₁, funext fun l ↦ funext fun n ↦ propext
      ((h₂ _ (code_mem_tspace l n)).trans (h l n))⟩
  · rintro ⟨c, hc, h, rfl⟩
    obtain ⟨B, hB, h'⟩ := exists_borel_of_isCode hP.tspace hc h
    exact ⟨B, hB, fun l n ↦ h' _ (code_mem_tspace l n)⟩

end TopologyByExample.Forcing.EightModels
