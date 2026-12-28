/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.RandomGuess.Catching
public import TopologyByExample.Forcing.RandomGuess.CodeStep
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Model.Naturals

/-!
# Catching the sequences of a submodel

Let the model `W` have the catching property over the ground model `V`, and let `N` be a countable
elementary submodel in `W`. There is a countable ordinal `δ` such that the light set of the stage
`δ` contains infinitely many terms of each sequence of light sets in `N`. These terms can be chosen
such that they contain no initial segments of finitely many given points whose indices are below `δ`
and do not belong to `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r θ N : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-! ### Rows and definable relations -/

/-- Being a given row of a set of natural numbers is definable. -/
theorem exists_row_rel (W : Set ZFSet.{u}) [TransitiveModel W] :
    ∃ K : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 W K ∧
      ∀ G ∈ reals W, ∀ S ∈ reals W, ∀ n : ℕ, K (natSet G) (natSet S) (zfNat n) ↔ row G n = S := by
  have h : UAr W fun G S (n : ℕ) ↦ row G n = S := by
    refine UAr.of_iff (R := fun G S (n : ℕ) ↦ ∀ m : ℕ, Nat.pair n m ∈ G ↔ m ∈ S) ?_ fun G S n ↦
      (Set.ext_iff (a := row G n) (b := S)).symm
    uarith [Primrec₂.natPair]
  obtain ⟨K, hK, h⟩ := h
  exact ⟨K, hK, fun G hG S hS n ↦ (h G S hG hS n).trans (by simp)⟩

/-- Definable relations between numbers and the rows of a set are arithmetical in the model. -/
theorem ar_definable {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 W R) {b : Set ℕ}
    (hb : b ∈ reals W) : Ar (reals W) fun p : ℕ × ℕ ↦ R (zfNat p.1) (natSet (row b p.2)) := by
  have hA := arithClosed_reals (V := W)
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := W) Primrec₂.natPair
  obtain ⟨K, hK, hKr⟩ := exists_row_rel W
  have hω := omega_mem (M := W)
  have hP := powersetIn_mem hω
  have hbW : natSet.{u} b ∈ W := hb
  unfold Ar
  refine mem_reals (P := fun q ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair a c) q ∈ π ∧ ∃ w ∈ powersetIn W ZFSet.omega, K (natSet b) w c ∧ R a w)
    (by zfdef [hK, hR]) fun n ↦ ?_
  have hrow (c : ℕ) : row b c ∈ reals W := row_mem hA hb c
  have key (a c : ℕ) : (∃ w ∈ powersetIn W ZFSet.omega, K (natSet b) w (zfNat c) ∧ R (zfNat a) w) ↔
      R (zfNat a) (natSet (row b c)) := by
    constructor
    · rintro ⟨w, hw, h1, h2⟩
      obtain ⟨hwW, hw⟩ := (mem_powersetIn hω).mp hw
      obtain ⟨S, rfl⟩ := exists_natSet hw
      rwa [(hKr b hb S hwW c).mp h1]
    · exact fun h ↦ ⟨_, (mem_powersetIn hω).mpr ⟨hrow c, natSet_subset _⟩,
        (hKr b hb _ (hrow c) c).mpr rfl, h⟩
  simp only [exists_mem_omega, hpi, key]
  constructor
  · rintro ⟨a, c, rfl, h⟩
    exact ⟨(a, c), by simp, h⟩
  · rintro ⟨⟨a, c⟩, h1, h2⟩
    have h3 : Nat.unpair n = (a, c) := by simpa using h1
    exact ⟨a, c, by rw [← Nat.pair_unpair n, h3], h2⟩

/-- A countable set of sets of natural numbers in the model is given by the rows of one set. -/
theorem exists_rows_eq {X : ZFSet.{u}} (hX : X ∈ W) (hXω : ∀ w ∈ X, w ⊆ ZFSet.omega)
    (hc : IsCountableIn W X) (hne : ∃ w, w ∈ X) :
    ∃ b ∈ reals W, ∀ G : Set ℕ, natSet G ∈ X ↔ ∃ n, row b n = G := by
  have hA := arithClosed_reals (V := W)
  rcases (isCountableIn_iff_empty_or_surj hX).mp hc with rfl | ⟨f, hf, hff, hfs⟩
  · obtain ⟨w, hw⟩ := hne
    exact (ZFSet.notMem_empty _ hw).elim
  have hfn := isFunction_of_isFunc hff
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := W) Primrec₂.natPair
  have hω := omega_mem (M := W)
  let b : Set ℕ := {q | ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair n m) (zfNat q) ∈ π ∧ ∃ w ∈ X, ZFSet.pair n w ∈ f ∧ m ∈ w}
  have hb : b ∈ reals W := mem_reals (P := fun q ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair n m) q ∈ π ∧ ∃ w ∈ X, ZFSet.pair n w ∈ f ∧ m ∈ w) (by zfdef)
      fun _ ↦ Iff.rfl
  have hrow (n : ℕ) (S : Set ℕ) (h : ZFSet.pair (zfNat n) (natSet S) ∈ f) : row b n = S := by
    have hS := (ZFSet.pair_mem_prod.mp (hff.1 h)).2
    ext m
    simp only [row, b, Set.mem_ofPred_eq, exists_mem_omega, hpi, Nat.pair_eq_pair]
    constructor
    · rintro ⟨_, _, ⟨rfl, rfl⟩, w, -, hw, hm⟩
      exact zfNat_mem_natSet.mp (hfn.2 _ _ _ h hw ▸ hm)
    · exact fun hm ↦ ⟨n, m, ⟨rfl, rfl⟩, _, hS, h, zfNat_mem_natSet.mpr hm⟩
  refine ⟨b, hb, fun G ↦ ⟨fun hG ↦ ?_, ?_⟩⟩
  · obtain ⟨n, hn, h⟩ := hfs _ hG
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, hrow n G h⟩
  · rintro ⟨n, rfl⟩
    have h1 := pair_apply_mem hfn (a := zfNat n) (by
      rw [dom_eq_of_isFunc hff]
      exact zfNat_mem_omega n)
    have h2 := (ZFSet.pair_mem_prod.mp (hff.1 h1)).2
    obtain ⟨S, hS⟩ := exists_natSet (hXω _ h2)
    rw [← hS] at h1 h2
    exact hrow n S h1 ▸ h2

/-! ### Subsequences which avoid finitely many points -/

/-- The set of strings with number `i` in the sequence `a` contains no initial segments of the
points in the list `L`. The row `0` of `G` lists sequences, and the row `1` lists stages. -/
def FreeOf (G : Set ℕ) (a : ℕ) (L : List ℕ) (i : ℕ) : Prop :=
  ∀ j ∈ L, ∀ v : Str, encode v ∈ row (row (row G 0) a) i → ¬ Pre (row (row (row G 1) j) 2) v

/-- The string belongs to the first set of the sequence with number at least `n` which contains no
initial segments of the points in the list. -/
def SubTerm (G : Set ℕ) (a : ℕ) (L : List ℕ) (n : ℕ) (s : Str) : Prop :=
  ∃ i : ℕ, n ≤ i ∧ FreeOf G a L i ∧ (∀ i' : ℕ, i' < i → n ≤ i' → ¬ FreeOf G a L i') ∧
    encode s ∈ row (row (row G 0) a) i

/-- The set `X` codes all the subsequences. -/
def CodesSubs (G X : Set ℕ) : Prop := ∀ m : ℕ, m ∈ X ↔ ∃ (a : ℕ) (L : List ℕ) (n : ℕ) (c s : Str),
  m = Nat.pair (encode (a, L)) (Nat.pair n (encode (c, s))) ∧ SubTerm G a L n s

private theorem uar_free : UAr W fun G _ (p : (ℕ × List ℕ) × ℕ) ↦ FreeOf G p.1.1 p.1.2 p.2 := by
  simp only [FreeOf, Pre, row, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair]

private theorem uar_sub : UAr W fun G _ (p : ((ℕ × List ℕ) × ℕ) × Str) ↦
    SubTerm G p.1.1.1 p.1.1.2 p.1.2 p.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → (ℕ × List ℕ) × ℕ → Prop, UAr W Q ∧
    ∀ G S a L i, FreeOf G a L i ↔ Q G S ((a, L), i) := ⟨_, uar_free, fun _ _ _ _ _ ↦ Iff.rfl⟩
  have : UAr W fun G S (p : ((ℕ × List ℕ) × ℕ) × Str) ↦ ∃ i : ℕ, p.1.2 ≤ i ∧
      Q G S ((p.1.1.1, p.1.1.2), i) ∧
      (∀ i' : ℕ, i' < i → p.1.2 ≤ i' → ¬ Q G S ((p.1.1.1, p.1.1.2), i')) ∧
        Nat.pair 0 (Nat.pair p.1.1.1 (Nat.pair i (encode p.2))) ∈ G := by
    uarith [hQ, Primrec₂.natPair]
  refine this.of_iff fun G S p ↦ ?_
  simp only [SubTerm, h G S]
  rfl

private theorem uar_codes : UAr W fun G X (_ : ℕ) ↦ CodesSubs G X := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → ((ℕ × List ℕ) × ℕ) × Str → Prop, UAr W Q ∧
    ∀ G S a L i s, SubTerm G a L i s ↔ Q G S (((a, L), i), s) :=
      ⟨_, uar_sub, fun _ _ _ _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun G X (_ : ℕ) ↦ ∀ m : ℕ, m ∈ X ↔ ∃ (a : ℕ) (L : List ℕ) (n : ℕ)
    (c s : Str), m = Nat.pair (encode (a, L)) (Nat.pair n (encode (c, s))) ∧
      Q G X (((a, L), n), s)) ?_ fun G X _ ↦ by simp only [CodesSubs, h G X]
  uarith [hQ, Primrec₂.natPair]

/-- The subsequences are coded by a set in the model. -/
private theorem exists_codes {G : Set ℕ} (hG : G ∈ reals W) : ∃ X ∈ reals W, CodesSubs G X := by
  have hA := arithClosed_reals (V := W)
  obtain ⟨K, hK, h⟩ := uar_sub (W := W)
  have h1 : Ar (reals W) fun p : ((ℕ × List ℕ) × ℕ) × Str ↦
      SubTerm G p.1.1.1 p.1.1.2 p.1.2 p.2 := by
    have hGW : natSet.{u} G ∈ W := hG
    refine mem_reals (P := fun x ↦ K (natSet G) (natSet G) x) (by zfdef [hK]) fun n ↦ ?_
    exact h G G hG hG n
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ((ℕ × List ℕ) × ℕ) × Str → Prop, Ar (reals W) Q ∧
    ∀ a L i s, SubTerm G a L i s ↔ Q (((a, L), i), s) := ⟨_, h1, fun _ _ _ _ ↦ Iff.rfl⟩
  refine ⟨{m | ∃ (a : ℕ) (L : List ℕ) (n : ℕ) (c s : Str),
    m = Nat.pair (encode (a, L)) (Nat.pair n (encode (c, s))) ∧ SubTerm G a L n s},
    mem_of_ar ?_, fun m ↦ Iff.rfl⟩
  simp only [Set.mem_ofPred_eq, h]
  arith hA [hQ, Primrec₂.natPair]

/-- The strings in a term of a subsequence. -/
theorem CodesSubs.mem {G X : Set ℕ} (h : CodesSubs G X) {a n q : ℕ} {L : List ℕ} :
    q ∈ row (row X (encode (a, L))) n ↔ ∃ c s : Str, q = encode (c, s) ∧ SubTerm G a L n s := by
  refine (h _).trans ⟨?_, fun ⟨c, s, hq, hs⟩ ↦ ⟨a, L, n, c, s, by rw [hq], hs⟩⟩
  rintro ⟨a', L', n', c, s, he, hs⟩
  obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp he
  obtain ⟨rfl, h3⟩ := Nat.pair_eq_pair.mp h2
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective h1)
  exact ⟨c, s, h3, hs⟩

/-! ### Catching -/

/-- The relation whose value at each point is the given set of strings. -/
def constRel (B : Set Str) : Set ℕ := {q | ∃ c s : Str, q = encode (c, s) ∧ s ∈ B}

/-- Membership in a constant relation. -/
theorem encode_mem_constRel {B : Set Str} {c s : Str} : encode (c, s) ∈ constRel B ↔ s ∈ B := by
  constructor
  · rintro ⟨c', s', he, hs⟩
    obtain ⟨-, rfl⟩ := Prod.mk.inj (encode_injective he)
    exact hs
  · exact fun h ↦ ⟨c, s, rfl, h⟩

/-- The value of a constant relation at a point. -/
theorem value_constRel (B : Set Str) (y : ℕ → Bool) : value (constRel B) y = B := by
  ext s
  simp only [value, encode_mem_constRel, exists_const, Set.mem_ofPred_eq]

/-- The value of a constant relation at a string. -/
theorem valueAt_constRel (B : Set Str) (c : Str) : valueAt (constRel B) c = B := by
  ext s
  simp only [valueAt, encode_mem_constRel, Set.mem_ofPred_eq]
  exact ⟨fun ⟨_, _, h⟩ ↦ h, fun h ↦ ⟨c, List.prefix_rfl, h⟩⟩

/-- The constant relation of a set in the model belongs to the model. -/
theorem constRel_mem {B : Set Str} (hB : Ar (reals V) fun s ↦ s ∈ B) : constRel B ∈ reals V := by
  have hA := arithClosed_reals (V := V)
  have : Ar (reals V) fun q : ℕ ↦ ∃ c s : Str, q = encode (c, s) ∧ s ∈ B := by arith hA [hB]
  exact mem_of_ar this

/-- Constant sequences of relations are rows of the kind used in the catching property. -/
theorem isRow_of_const {G : Set ℕ} {B : ℕ → Set Str} (hG : ∀ n, row G n = constRel (B n))
    (hB : ∀ n, Ar (reals V) fun s ↦ s ∈ B n) (hw : ∀ n, weight (B n) ≤ 2⁻¹ ^ n) : IsRow V G := by
  refine fun n ↦ ⟨hG n ▸ constRel_mem (hB n), fun c ↦ ?_⟩
  rw [hG, valueAt_constRel]
  exact hw n

/-- A sequence of sets of strings is coded by the rows of a set. -/
theorem exists_code_rows {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {A : ℕ → Set Str}
    (hA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ A p.1) :
    ∃ G ∈ 𝒩, ∀ (i : ℕ) (s : Str), encode s ∈ row G i ↔ s ∈ A i := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ i s, s ∈ A i ↔ Q (i, s) :=
    ⟨_, hA, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ s : Str, encode s = p.2 ∧ Q (p.1, s) := by arith h𝒩 [hQ]
  obtain ⟨G, hG, hGA⟩ := exists_row_eq h𝒩 (F := fun i ↦ {m | ∃ s : Str, encode s = m ∧ Q (i, s)})
    this
  refine ⟨G, hG, fun i s ↦ ?_⟩
  rw [hGA, h]
  exact ⟨fun ⟨_, he, hs⟩ ↦ encode_injective he ▸ hs, fun hs ↦ ⟨s, rfl, hs⟩⟩

/-- A sequence of sets of strings gives a sequence of relations with constant values. -/
theorem exists_const_rows {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {A : ℕ → Set Str}
    (hA : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ A p.1) :
    ∃ G ∈ 𝒩, ∀ i : ℕ, row G i = constRel (A i) := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar 𝒩 Q ∧ ∀ i s, s ∈ A i ↔ Q (i, s) :=
    ⟨_, hA, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ c s : Str, p.2 = encode (c, s) ∧ Q (p.1, s) := by arith h𝒩 [hQ]
  refine exists_row_eq h𝒩 (F := fun n ↦ constRel (A n)) (this.of_iff fun p ↦ ?_)
  simp only [← h]
  rfl

section

variable (h : IsGround V ι r U) (hVW : V ⊆ W) (hc : Catching V W U) (hm : ArithModel W θ N)
  (hr : r ∈ N) (h1 : aleph1In V ∈ N) (hP : powersetIn V ZFSet.omega ∈ N)

include h hc hm hr h1 hP in
/-- A sequence of light sets in the submodel is caught by a stage with index in the submodel. -/
theorem exists_low {A : ℕ → Set Str} (hA : Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ A p.1)
    (hAV : ∀ i, Ar (reals V) fun s ↦ s ∈ A i) (hw : ∀ i, weight (A i) ≤ 2⁻¹ ^ i) :
    ∃ δ ∈ N, δ ∈ aleph1In V ∧ ∀ k : ℕ, ∃ i ≥ k, A i ⊆ setS (U δ) := by
  have hAN := hm.arithClosed
  have hAW := arithClosed_reals (V := W)
  have hω := omega_mem (M := W)
  have hne := hm.nonempty
  obtain ⟨G, hG, hGm⟩ := exists_code_rows hAN hA
  obtain ⟨X, hX, hXA⟩ := exists_const_rows hAN hA
  obtain ⟨X', hX', hXX⟩ := exists_row_eq hAN (F := fun _ ↦ X) (by
    have hX2 : Ar (reals N) fun n : ℕ ↦ n ∈ X := by simpa [Ar] using hX
    arith hAN [hX2])
  have hX'W : natSet.{u} X' ∈ W := hm.model.trans hX'
  have hXP : natSet.{u} X' ∈ powersetIn W ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hX'W, natSet_subset _⟩
  have h1W := hm.model.trans h1
  have h0 : ∅ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  obtain ⟨t, ht, htf, hta⟩ := exists_selector_of_definable h1W (powersetIn_mem hω)
    (P := fun _ w ↦ w = natSet X') (by zfdef) fun _ _ ↦ ⟨_, hXP, rfl⟩
  obtain ⟨δ, hδ, h0δ, hcatch⟩ := hc t ht htf ∅ h0
  have key (k : ℕ) : ∃ i ≥ k, A i ⊆ setS (U δ) := by
    obtain ⟨n, hn, hs⟩ := hcatch ∅ h0δ X' (hta _ h0) 0 (by
      rw [hXX]
      exact isRow_of_const hXA hAV hw) k
    rw [hXX, hXA, value_constRel] at hs
    exact ⟨n, hn, hs⟩
  have hp : PAr.{u} fun G S (_ : ℕ) ↦ ∀ k : ℕ, ∃ i : ℕ, k ≤ i ∧ ∀ s : Str, encode s ∈ row G i →
      encode s ∈ row S 1 := by
    simp only [row, Set.mem_ofPred_eq]
    parith [Primrec₂.natPair]
  obtain ⟨K, hK, hKp⟩ := hp.bdef hm hG
  have hωN := hm.omega
  have hU (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In V) : (∃ w ∈ powersetIn V ZFSet.omega,
      ZFSet.pair δ w ∈ r ∧ ∃ i ∈ ZFSet.omega.{u}, K i w) ↔ ∀ k : ℕ, ∃ i ≥ k, A i ⊆ setS (U δ) := by
    have hf := isFunction_of_isFunc h.func
    have hpt := pair_apply_mem hf (a := δ) (by rwa [dom_eq_of_isFunc h.func])
    rw [(h.real δ hδ).2] at hpt
    have h2 : (∃ i ∈ ZFSet.omega.{u}, K i (natSet (U δ))) ↔
        ∀ k : ℕ, ∃ i ≥ k, A i ⊆ setS (U δ) := by
      simp only [exists_mem_omega, hKp, hGm, exists_const]
      rfl
    rw [← h2]
    constructor
    · rintro ⟨w, -, hw, hK⟩
      exact hf.2 _ _ _ hw hpt ▸ hK
    · exact fun hK ↦ ⟨_, (ZFSet.pair_mem_prod.mp (h.func.1 hpt)).2, hpt, hK⟩
  obtain ⟨δ', hδ', hδ1, hK'⟩ := exists_mem_model hm.model h1 (R := fun δ ↦ δ ∈ aleph1In V ∧
    ∃ w ∈ powersetIn V ZFSet.omega, ZFSet.pair δ w ∈ r ∧ ∃ i ∈ ZFSet.omega.{u}, K i w)
      (by bdef hne [hK])
      (trans h1W hδ) (isOrdinal_aleph1In.isTransitive _ hδ) ⟨hδ, (hU δ hδ).mpr key⟩
  exact ⟨δ', hδ', hδ1, (hU δ' hδ1).mp hK'⟩

include h hVW hc hm hr h1 hP in
/-- **A stage which catches the sequences in the submodel and controls the points outside.** -/
theorem exists_catches : ∃ δ ∈ aleph1In V, ∀ (z : ℕ → ℕ → Bool) (f : ℕ → Prop),
    (∀ j, f j → ∃ β ∈ δ, β ∉ N ∧ z j = ptX (U β)) → Catches V (reals N) (setS (U δ)) z f := by
  have hAN := hm.arithClosed
  have hAW := arithClosed_reals (V := W)
  have hω := omega_mem (M := W)
  have hPW := powersetIn_mem hω
  have hNW : N ∈ W := hm.model.elem.1
  have h1W := hm.model.trans h1
  have hrW := hm.model.trans hr
  have ho := isOrdinal_aleph1In (M := V)
  have h0 : ∅ ∈ aleph1In V := ho.isTransitive.mem_trans ZFSet.omega_zero omega_mem_aleph1In
  have hz := zfNat_mem (M := W) 0
  have hz1 := zfNat_mem (M := W) 1
  -- all sets of natural numbers in the submodel
  obtain ⟨b, hb, hbN⟩ := exists_rows_eq (W := W) (X := ZFSet.sep (fun w ↦ w ⊆ ZFSet.omega) N)
    (sep_mem_of_definable (by zfdef) hNW) (fun w hw ↦ (ZFSet.mem_sep.mp hw).2)
    (isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hNW) hNW ZFSet.sep_subset
      hm.model.elem.2.1) ⟨_, ZFSet.mem_sep.mpr ⟨hm.omega, fun _ h ↦ h⟩⟩
  have hbN' (G : Set ℕ) (hG : G ∈ reals N) : ∃ n, row b n = G :=
    (hbN G).mp (ZFSet.mem_sep.mpr ⟨hG, natSet_subset _⟩)
  have hbW : natSet.{u} b ∈ W := hb
  -- all subsequences which avoid finitely many earlier points
  obtain ⟨K, hK, hKr⟩ := exists_row_rel W
  obtain ⟨C, hC, hCr⟩ := (uar_codes (W := W)).definable
  have hex (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In V) : ∃ X ∈ powersetIn W ZFSet.omega,
      ∃ G ∈ powersetIn W ZFSet.omega, K G (natSet b) (zfNat 0) ∧
        (∃ g ∈ powersetIn W ZFSet.omega, K G g (zfNat 1) ∧ ∀ β ∈ aleph1In V, (β ∈ ξ ∨ β = ξ) →
          ∃ w ∈ powersetIn V ZFSet.omega, ZFSet.pair β w ∈ r ∧ ∃ n ∈ ZFSet.omega.{u}, K g w n) ∧
        C G X := by
    obtain ⟨α, hξ', hξα⟩ : ∃ α ∈ aleph1In V, ξ ∈ α :=
      ⟨_, isLimitOrdinal_aleph1In.2.2 ξ hξ, by simp⟩
    obtain ⟨g, hg, -, hgU, -⟩ := h.stage _ hξ'
    have hgW : g ∈ reals W := hVW hg
    obtain ⟨G, hG, hGr⟩ := exists_row_eq hAW (F := fun n ↦ if n = 0 then b else g) (by
      have h2 := ar_mem hb
      have h3 := ar_mem hgW
      have : Ar (reals W) fun p : ℕ × ℕ ↦ (p.1 = 0 ∧ p.2 ∈ b) ∨ (¬ p.1 = 0 ∧ p.2 ∈ g) := by
        arith hAW [h2, h3]
      refine this.of_iff fun p ↦ ?_
      split_ifs with h4 <;> simp [h4])
    obtain ⟨X, hX, hXG⟩ := exists_codes hG
    have hin {S : Set ℕ} (hS : S ∈ reals W) : natSet.{u} S ∈ powersetIn W ZFSet.omega :=
      (mem_powersetIn hω).mpr ⟨hS, natSet_subset _⟩
    refine ⟨_, hin hX, _, hin hG, (hKr G hG b hb 0).mpr (by simp [hGr]), ⟨_, hin hgW,
      (hKr G hG g hgW 1).mpr (by simp [hGr]), fun β hβ hβξ ↦ ?_⟩, (hCr G X hG hX).mpr hXG⟩
    obtain ⟨n, hn⟩ := hgU β (by
      rcases hβξ with h2 | rfl
      exacts [(ho.mem hξ').isTransitive.mem_trans h2 hξα, hξα])
    have hf := isFunction_of_isFunc h.func
    have hpt := pair_apply_mem hf (a := β) (by rwa [dom_eq_of_isFunc h.func])
    rw [(h.real β hβ).2] at hpt
    exact ⟨_, (ZFSet.pair_mem_prod.mp (h.func.1 hpt)).2, hpt, _, zfNat_mem_omega n,
      (hKr g hgW _ (hVW (h.real β hβ).1) n).mpr hn⟩
  have hPVW := hm.model.trans hP
  obtain ⟨t, ht, htf, hta⟩ := exists_selector_of_definable h1W hPW (by zfdef [hK, hC]) hex
  obtain ⟨δ, hδ, h0δ, hcatch⟩ := hc t ht htf ∅ h0
  refine ⟨δ, hδ, fun z f hzf A hA hAV hw k j ↦ ?_⟩
  -- the largest of the finitely many indices
  have hmax (j : ℕ) : ∃ ξ ∈ δ, ∀ j' < j, f j' → ∃ β ∈ aleph1In V, (β ∈ ξ ∨ β = ξ) ∧ β ∉ N ∧
      z j' = ptX (U β) := by
    induction j with
    | zero => exact ⟨∅, h0δ, fun _ h ↦ absurd h (Nat.not_lt_zero _)⟩
    | succ j ih =>
      obtain ⟨ξ, hξ, ih⟩ := ih
      by_cases hj : f j
      · obtain ⟨β, hβ, hβN, hzβ⟩ := hzf j hj
        have hβ1 := ho.isTransitive.mem_trans hβ hδ
        have hξ1 := ho.isTransitive.mem_trans hξ hδ
        rcases (ho.mem hβ1).mem_trichotomous (ho.mem hξ1) with hlt | he | hlt
        · refine ⟨ξ, hξ, fun j' hj' hf ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj' with hj' | rfl
          exacts [ih j' hj' hf, ⟨β, hβ1, .inl hlt, hβN, hzβ⟩]
        · refine ⟨ξ, hξ, fun j' hj' hf ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj' with hj' | rfl
          exacts [ih j' hj' hf, ⟨β, hβ1, .inr he, hβN, hzβ⟩]
        · refine ⟨β, hβ, fun j' hj' hf ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj' with hj' | rfl
          · obtain ⟨γ, hγ, h2, h3⟩ := ih j' hj' hf
            refine ⟨γ, hγ, .inl ?_, h3⟩
            rcases h2 with h2 | rfl
            exacts [(ho.mem hβ1).isTransitive.mem_trans h2 hlt, hlt]
          · exact ⟨β, hβ1, .inr rfl, hβN, hzβ⟩
      · refine ⟨ξ, hξ, fun j' hj' hf ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj' with hj' | rfl
        exacts [ih j' hj' hf, (hj hf).elim]
  obtain ⟨ξ, hξ, hξz⟩ := hmax j
  have hξ1 := ho.isTransitive.mem_trans hξ hδ
  -- the set which codes the subsequences
  obtain ⟨G, hGP, hGb, ⟨g, hgP, hGg, hgU⟩, hGX⟩ := hta ξ hξ1
  obtain ⟨hGW, hGω⟩ := (mem_powersetIn hω).mp hGP
  obtain ⟨G, rfl⟩ := exists_natSet hGω
  obtain ⟨hgW, hgω⟩ := (mem_powersetIn hω).mp hgP
  obtain ⟨g, rfl⟩ := exists_natSet hgω
  have hXP : apply t ξ ∈ powersetIn W ZFSet.omega := apply_mem_codomain htf hξ1
  obtain ⟨hXW, hXω⟩ := (mem_powersetIn hω).mp hXP
  obtain ⟨X, hX⟩ := exists_natSet hXω
  rw [← hX] at hXW hGX
  replace hGb := (hKr G hGW b hb 0).mp hGb
  replace hGg := (hKr G hGW g hgW 1).mp hGg
  replace hGX := (hCr G X hGW hXW).mp hGX
  -- the number of the sequence
  obtain ⟨F, hF, hFA⟩ := exists_code_rows hAN hA
  obtain ⟨a, ha⟩ := hbN' F hF
  have hFm (i : ℕ) (s : Str) : encode s ∈ row (row (row G 0) a) i ↔ s ∈ A i := by
    rw [hGb, ha, hFA]
  -- the list of the points
  have hlist (j₀ : ℕ) (hj₀ : j₀ ≤ j) : ∃ L : List ℕ, (∀ n ∈ L, ∃ β ∈ aleph1In V, β ∉ N ∧
      row g n = U β) ∧ ∀ j' < j₀, f j' → ∃ n ∈ L, ptX (row g n) = z j' := by
    induction j₀ with
    | zero => exact ⟨[], by simp, fun _ h ↦ absurd h (Nat.not_lt_zero _)⟩
    | succ j₀ ih =>
      obtain ⟨L, hL, hLz⟩ := ih (by omega)
      by_cases hj : f j₀
      · obtain ⟨β, hβ, hβξ, hβN, hzβ⟩ := hξz j₀ (by omega) hj
        obtain ⟨w, hw, hβw, n, hn, hK'⟩ := hgU β hβ hβξ
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        have hwU : w = natSet (U β) := by
          rw [← (h.real β hβ).2]
          exact (apply_eq_of_mem (isFunction_of_isFunc h.func) hβw).symm
        subst hwU
        have hrow := (hKr g hgW _ (hVW (h.real β hβ).1) n).mp hK'
        refine ⟨n :: L, fun m hm' ↦ ?_, fun j' hj' hf ↦ ?_⟩
        · rcases List.mem_cons.mp hm' with rfl | hm'
          exacts [⟨β, hβ, hβN, hrow⟩, hL m hm']
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hj' with hj' | rfl
          · obtain ⟨m, hm', h2⟩ := hLz j' hj' hf
            exact ⟨m, List.mem_cons_of_mem _ hm', h2⟩
          · exact ⟨n, List.mem_cons_self .., by rw [hrow, hzβ]⟩
      · refine ⟨L, hL, fun j' hj' hf ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj' with hj' | rfl
        exacts [hLz j' hj' hf, (hj hf).elim]
  obtain ⟨L, hL, hLz⟩ := hlist j le_rfl
  have hfree (i : ℕ) : FreeOf G a L i ↔ ∀ n ∈ L, ∀ v ∈ A i, ¬ Pre (row (row g n) 2) v := by
    simp only [FreeOf, hFm, hGg]
  -- infinitely many terms contain no initial segments of the points
  obtain ⟨δ', hδ'N, hδ', hlow⟩ := exists_low h hc hm hr h1 hP hA hAV hw
  have hδ's : δ' ⊆ N := hm.model.countable_subset hδ'N (by
    obtain ⟨e, he, hei⟩ := isCountableIn_of_mem_aleph1In hδ'
    exact ⟨e, hVW he, hei⟩)
  have hinf (n : ℕ) : ∃ i, n ≤ i ∧ FreeOf G a L i := by
    have h2 : ∃ m : ℕ, ∀ n ∈ L, ∀ k ≥ m, seg (ptX (row g n)) k ∉ setS (U δ') := by
      clear hLz hfree
      induction L with
      | nil => exact ⟨0, by simp⟩
      | cons n L ih =>
        obtain ⟨m, hm'⟩ := ih fun n hn ↦ hL n (List.mem_cons_of_mem _ hn)
        obtain ⟨β, hβ, hβN, hβU⟩ := hL n (List.mem_cons_self ..)
        obtain ⟨m', h3⟩ := h.passes_setS hδ' hβ fun h4 ↦ hβN (hδ's h4)
        refine ⟨max m m', fun n' hn' k hk ↦ ?_⟩
        rcases List.mem_cons.mp hn' with rfl | hn'
        · rw [hβU]
          exact h3 k (le_trans (le_max_right ..) hk)
        · exact hm' n' hn' k (le_trans (le_max_left ..) hk)
    obtain ⟨m, hm'⟩ := h2
    obtain ⟨i, hi, hs⟩ := hlow (max n m)
    refine ⟨i, le_trans (le_max_left ..) hi, (hfree i).mpr fun n hn v hv hpre ↦ ?_⟩
    have h3 := pre_iff.mp hpre
    have h4 := le_length hv (hw i)
    refine hm' n hn v.length (le_trans (le_trans (le_max_right ..) hi) h4) ?_
    rw [ptX, ← h3]
    exact hs hv
  classical
  let i (n : ℕ) : ℕ := Nat.find (hinf n)
  have hi (n : ℕ) := Nat.find_spec (hinf n)
  have hsub (n : ℕ) (s : Str) : SubTerm G a L n s ↔ s ∈ A (i n) := by
    constructor
    · rintro ⟨i', h2, h3, h4, h5⟩
      have h6 : i n = i' := by
        refine (Nat.find_min' (hinf n) ⟨h2, h3⟩).antisymm ?_
        by_contra! h7
        exact h4 _ h7 (hi n).1 (hi n).2
      exact h6 ▸ (hFm _ _).mp h5
    · exact fun hs ↦ ⟨i n, (hi n).1, (hi n).2, fun i' h2 h3 h4 ↦
        Nat.find_min (hinf n) h2 ⟨h3, h4⟩, (hFm _ _).mpr hs⟩
  have hrow (n : ℕ) : row (row X (encode (a, L))) n = constRel (A (i n)) := by
    ext q
    simp only [hGX.mem, hsub]
    rfl
  obtain ⟨n, hn, hs⟩ := hcatch ξ hξ X hX.symm (encode (a, L)) (isRow_of_const hrow
    (fun n ↦ hAV _) fun n ↦ (hw _).trans (pow_le_pow_of_le_one zero_le (by simp) (hi n).1)) k
  rw [hrow, value_constRel] at hs
  refine ⟨i n, hn.trans (hi n).1, hs, fun j' hj' hf v hv m he ↦ ?_⟩
  obtain ⟨n', hn', hzn⟩ := hLz j' hj' hf
  refine (hfree _).mp (hi n).2 n' hn' v hv (pre_iff.mpr ?_)
  rw [he, ← hzn, length_seg]
  rfl

end

end TopologyByExample.Forcing.RandomGuess
