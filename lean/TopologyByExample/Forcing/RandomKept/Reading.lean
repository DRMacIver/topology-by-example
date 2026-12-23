/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomKept.Names
public import TopologyByExample.Forcing.RandomKept.Read
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.Weight
import all TopologyByExample.Forcing.Proper.Laver

/-!
# Pure extensions with convergent relative measures

Let a sequence of names of open subsets of the Cantor space be given. Each Laver tree has a pure
extension such that, at each node above the stem, the relative measures of the open sets converge
along the successors of the node.

A family of densities is coded by the set of its dyadic lower bounds. In terms of this code, the
convergence is definable in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight Encodable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {E S T V X p q s t : ZFSet.{u}}
  {d : ℕ → Str → ℝ} {x y : ℝ}

/-! ### Codes -/

/-- The index, the string and the precision with a given code. -/
def place (j : ℕ) : ℕ × Str × ℕ := (decode j).getD (0, [], 0)

/-- The list of strings with a given code. -/
def strList (c : ℕ) : List Str := (decode c).getD []

/-- The code of the statement that the density with the index `m` is at least `i / 2ⁿ` at `w`. -/
def low (m : ℕ) (w : Str) (n i : ℕ) : ℕ := encode (m, w, n, i)

/-- The set of the codes of all dyadic lower bounds of a family of densities. -/
def tab (d : ℕ → Str → ℝ) : Set ℕ := {c | ∃ m w n i, low m w n i = c ∧ (i : ℝ) / 2 ^ n ≤ d m w}

/-- Codes of lower bounds. -/
theorem mem_tab {m n i : ℕ} {w : Str} : low m w n i ∈ tab d ↔ (i : ℝ) / 2 ^ n ≤ d m w := by
  constructor
  · rintro ⟨m', w', n', i', h, h'⟩
    obtain ⟨rfl, rfl, rfl, rfl⟩ : m' = m ∧ w' = w ∧ n' = n ∧ i' = i := by
      simpa using encode_injective h
    exact h'
  · exact fun h ↦ ⟨m, w, n, i, rfl, h⟩

/-- Decoding places is primitive recursive. -/
theorem primrec_place : Primrec place := Primrec.option_getD.comp .decode (.const _)

/-- Decoding lists of strings is primitive recursive. -/
theorem primrec_strList : Primrec strList := Primrec.option_getD.comp .decode (.const _)

private theorem pow_small {e : ℝ} (he : 0 < e) : ∃ n : ℕ, (2⁻¹ : ℝ) ^ n < e :=
  exists_pow_lt_of_lt_one he (by norm_num)

/-- Comparison of real numbers by dyadic lower bounds. -/
theorem le_of_dyadic (hx : 0 ≤ x) (h : ∀ n i : ℕ, (i : ℝ) / 2 ^ n ≤ x → (i : ℝ) / 2 ^ n ≤ y) :
    x ≤ y := by
  refine le_of_forall_pos_le_add fun e he ↦ ?_
  obtain ⟨n, hn⟩ := pow_small he
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have h1 := h n ⌊x * 2 ^ n⌋₊ (by
    rw [div_le_iff₀ h2]
    exact Nat.floor_le (by positivity))
  have h3 := Nat.lt_floor_add_one (x * 2 ^ n)
  have h4 : x ≤ (⌊x * 2 ^ n⌋₊ : ℝ) / 2 ^ n + 2⁻¹ ^ n := by
    rw [inv_pow, ← one_div, ← add_div, le_div_iff₀ h2]
    exact h3.le
  linarith

/-- Comparison of real numbers by dyadic upper bounds. -/
theorem le_of_dyadic' (hx : 0 ≤ x) (h : ∀ n i : ℕ, ¬ (i : ℝ) / 2 ^ n ≤ x → y ≤ (i : ℝ) / 2 ^ n) :
    y ≤ x := by
  refine le_of_forall_pos_le_add fun e he ↦ ?_
  obtain ⟨n, hn⟩ := pow_small he
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have h1 := h n (⌊x * 2 ^ n⌋₊ + 1) (by
    rw [div_le_iff₀ h2, not_le]
    exact_mod_cast Nat.lt_floor_add_one (x * 2 ^ n))
  have h3 := Nat.floor_le (show 0 ≤ x * 2 ^ n by positivity)
  have h4 : ((⌊x * 2 ^ n⌋₊ + 1 : ℕ) : ℝ) / 2 ^ n ≤ x + 2⁻¹ ^ n := by
    push_cast
    rw [inv_pow, add_div, one_div]
    have := (div_le_iff₀ h2).mpr h3
    linarith
  linarith

/-- Families of densities with the same code agree. -/
theorem tab_injective {d d' : ℕ → Str → ℝ} (hd : ∀ m w, 0 ≤ d m w) (hd' : ∀ m w, 0 ≤ d' m w)
    (h : tab d = tab d') : d = d' := by
  funext m w
  exact le_antisymm (le_of_dyadic (hd m w) fun n i hi ↦ mem_tab.mp (h ▸ mem_tab.mpr hi))
    (le_of_dyadic (hd' m w) fun n i hi ↦ mem_tab.mp (h ▸ mem_tab.mpr hi))

/-! ### Approximation -/

/-- The relative measure of the set with the index and the string coded by `j` is approximately
`i / 2ⁿ` below `p`, where `n` is the precision. -/
def NearAt (M : Set ZFSet.{u}) [TransitiveModel M] (E : ZFSet.{u}) (j i : ℕ) (p : ZFSet.{u}) :
    Prop := Near M E (place j).1 p (place j).2.1 (2⁻¹ ^ (place j).2.2) (i / 2 ^ (place j).2.2)

/-- Approximation is dense, for finitely many values. -/
theorem exists_nearAt (hE : Down M E) (j : ℕ) (hq : q ∈ laverP M) : ∃ r, (laverPoset M).Le r q ∧
    ∃ i < 2 ^ (place j).2.2 + 1, NearAt M E j i r := by
  classical
  let n := (place j).2.2
  let Q (i : ℕ) : Prop := ∃ r, (laverPoset M).Le r q ∧ ∃ L : List Str,
    (∀ s ∈ L, s ∈ Dc E (place j).1 r) ∧ (i : ℝ) / 2 ^ n ≤ dens L (place j).2.1
  have hb (i : ℕ) (hi : Q i) : i ≤ 2 ^ n := by
    obtain ⟨r, -, L, -, h⟩ := hi
    have h1 := h.trans ((isDensity_dens L).le_one _)
    rw [div_le_one (by positivity)] at h1
    exact_mod_cast h1
  have h0 : Q 0 := ⟨q, .refl hq, [], by simp, by simp [dens_nil]⟩
  have h1 : Q (Nat.findGreatest Q (2 ^ n)) := Nat.findGreatest_spec (Nat.zero_le _) h0
  obtain ⟨r, hr, L, hL, h2⟩ := id h1
  refine ⟨r, hr, _, Nat.lt_succ_of_le (hb _ h1), fun p hp ↦ ⟨p, .refl hp.mem_left, L,
    fun s hs ↦ hE _ _ _ hp (hL s hs), ?_⟩, fun p hp L' hL' ↦ ?_⟩
  · have : (0 : ℝ) ≤ 2⁻¹ ^ n := by positivity
    exact (sub_le_self _ this).trans h2
  · by_contra h3
    have h4 : Q (Nat.findGreatest Q (2 ^ n) + 1) := by
      refine ⟨p, hp.trans hr, L', hL', le_trans (le_of_eq ?_) (not_le.mp h3).le⟩
      push_cast
      rw [add_div, inv_pow, one_div]
    have := Nat.le_findGreatest (hb _ h4) h4
    omega

/-- Approximation follows if it holds densely. -/
theorem Near.of_dense {m : ℕ} {w : Str} {e : ℝ} (hE : Down M E)
    (h : ∀ q, (laverPoset M).Le q X → ∃ r, (laverPoset M).Le r q ∧ Near M E m r w e x) :
    Near M E m X w e x := by
  refine ⟨fun p hp ↦ ?_, fun p hp L hL ↦ ?_⟩
  · obtain ⟨r, hr, h1⟩ := h p hp
    obtain ⟨q, hq, h2⟩ := h1.lower r (.refl hr.mem_left)
    exact ⟨q, hq.trans hr, h2⟩
  · obtain ⟨r, hr, h1⟩ := h p hp
    exact h1.upper r (.refl hr.mem_left) L fun s hs ↦ hE _ _ _ hr (hL s hs)

/-- Approximations with a larger error. -/
theorem Near.weaken {m : ℕ} {w : Str} {e e' : ℝ} (h : Near M E m X w e x)
    (h1 : y - e' ≤ x - e) (h2 : x + e ≤ y + e') : Near M E m X w e' y := by
  refine ⟨fun p hp ↦ ?_, fun p hp L hL ↦ (h.upper p hp L hL).trans h2⟩
  obtain ⟨q, hq, L, hL, h3⟩ := h.lower p hp
  exact ⟨q, hq, L, hL, h1.trans h3⟩

/-- Two approximations of the same relative measure. -/
theorem Near.le_add {m : ℕ} {w : Str} {e e' : ℝ} (hX : X ∈ laverP M) (h : Near M E m X w e x)
    (h' : Near M E m X w e' y) : x - e ≤ y + e' := by
  obtain ⟨q, hq, L, hL, h1⟩ := h.lower X (.refl hX)
  exact h1.trans (h'.upper q hq L hL)

/-- Approximation of a real number by a multiple of a power of two. -/
private theorem exists_dyadic (hx : 0 ≤ x) (n : ℕ) :
    ∃ i : ℕ, |(i : ℝ) / 2 ^ n - x| ≤ 2⁻¹ ^ n * 2⁻¹ := by
  refine ⟨⌊x * 2 ^ n + 2⁻¹⌋₊, ?_⟩
  have h0 : (0 : ℝ) < 2 ^ n := by positivity
  have h1 := Nat.floor_le (show 0 ≤ x * 2 ^ n + 2⁻¹ by positivity)
  have h2 := Nat.lt_floor_add_one (x * 2 ^ n + 2⁻¹)
  generalize (⌊x * 2 ^ n + 2⁻¹⌋₊ : ℝ) = z at h1 h2
  have h3 : z / 2 ^ n - x = (z - x * 2 ^ n) * 2⁻¹ ^ n := by
    rw [inv_pow]
    field_simp
  rw [h3, abs_mul, abs_of_nonneg (show (0 : ℝ) ≤ 2⁻¹ ^ n by positivity), mul_comm]
  refine mul_le_mul_of_nonneg_left (abs_le.mpr ⟨?_, ?_⟩) (by positivity) <;> linarith

/-! ### Arithmetical information -/

section Arithmetic

variable {𝒩 : Set (Set ℕ)}

private theorem ar_lower (hA : ArithClosed 𝒩) : Ar 𝒩 fun p : (List Str × Str) × ℕ × ℕ × ℕ ↦
    (p.2.1 : ℝ) / 2 ^ p.2.2.1 - 2⁻¹ ^ p.2.2.2 ≤ dens p.1.1 p.1.2 := by
  have h2 := RandomGuess.primrec_two_pow
  refine (Ar.prim hA (primrecPred_le_dens.comp (f := fun p : (List Str × Str) × ℕ × ℕ × ℕ ↦
    (p.1, p.2.1 * 2 ^ p.2.2.2 - 2 ^ p.2.2.1, p.2.2.1 + p.2.2.2))
      (by arith hA [h2, Primrec.nat_mul]))).of_iff fun ⟨⟨L, w⟩, i, n, k⟩ ↦ ?_
  dsimp only
  have h0 := (isDensity_dens L).nonneg w
  generalize dens L w = z at h0 ⊢
  have h7 : (i : ℝ) / 2 ^ n - 2⁻¹ ^ k = (i * 2 ^ k - 2 ^ n) / 2 ^ (n + k) := by
    rw [pow_add, inv_pow]
    field_simp
  rw [h7]
  rcases le_total (2 ^ n) (i * 2 ^ k) with h8 | h8
  · rw [Nat.cast_sub h8]
    push_cast
    rfl
  · rw [Nat.sub_eq_zero_of_le h8, Nat.cast_zero, zero_div]
    refine iff_of_true h0 (le_trans (div_nonpos_of_nonpos_of_nonneg ?_ (by positivity)) h0)
    have : ((i * 2 ^ k : ℕ) : ℝ) ≤ (2 ^ n : ℕ) := Nat.cast_le.mpr h8
    push_cast at this
    linarith

/-- The strings in the lists. -/
def StrRel (j L c : ℕ) : Prop := ∃ s ∈ strList L, encode ((place j).1, s) = c

/-- The lower bounds of the relative measures. -/
def LoRel (j L i : ℕ) : Prop :=
  (i : ℝ) / 2 ^ (place j).2.2 - 2⁻¹ ^ (place j).2.2 ≤ dens (strList L) (place j).2.1

/-- The upper bounds of the relative measures. -/
def UpRel (j L i : ℕ) : Prop :=
  dens (strList L) (place j).2.1 ≤ (i : ℝ) / 2 ^ (place j).2.2 + 2⁻¹ ^ (place j).2.2

/-- The strings in the lists, for codes of lower bounds. -/
def StrRel' (c L y : ℕ) : Prop :=
  ∃ m w n i, low m w n i = c ∧ ∃ s ∈ strList L, encode (m, s) = y

/-- The approximate lower bounds. -/
def LoRel' (c k L : ℕ) : Prop :=
  ∃ m w n i, low m w n i = c ∧ (i : ℝ) / 2 ^ n - 2⁻¹ ^ k ≤ dens (strList L) w

private theorem ar_strRel (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ StrRel p.1 p.2.1 p.2.2 := by
  have h2 := primrec_place
  have h3 := primrec_strList
  unfold StrRel
  arith hA [h2, h3]

private theorem ar_loRel (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ LoRel p.1 p.2.1 p.2.2 := by
  have h2 := primrec_place
  have h3 := primrec_strList
  exact (ar_lower hA).comp hA (f := fun p : ℕ × ℕ × ℕ ↦
    ((strList p.2.1, (place p.1).2.1), p.2.2, (place p.1).2.2, (place p.1).2.2))
      (by arith hA [h2, h3])

private theorem ar_upRel (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ UpRel p.1 p.2.1 p.2.2 := by
  have h2 := primrec_place
  have h3 := primrec_strList
  refine (Ar.prim hA (primrecPred_dens_le.comp (f := fun p : ℕ × ℕ × ℕ ↦
    ((strList p.2.1, (place p.1).2.1), p.2.2 + 1, (place p.1).2.2))
      (by arith hA [h2, h3]))).of_iff fun p ↦ ?_
  dsimp only [UpRel]
  rw [inv_pow, ← one_div, ← add_div, Nat.cast_add, Nat.cast_one]

private theorem ar_strRel' (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ StrRel' p.1 p.2.1 p.2.2 := by
  have h3 := primrec_strList
  unfold StrRel' low
  arith hA [h3]

private theorem ar_loRel' (hA : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ LoRel' p.1 p.2.1 p.2.2 := by
  have h3 := primrec_strList
  have h1 : Ar 𝒩 fun p : (ℕ × ℕ × ℕ) × ℕ × Str × ℕ × ℕ ↦
      (p.2.2.2.2 : ℝ) / 2 ^ p.2.2.2.1 - 2⁻¹ ^ p.1.2.1 ≤ dens (strList p.1.2.2) p.2.2.1 :=
    (ar_lower hA).comp hA (f := fun p : (ℕ × ℕ × ℕ) × ℕ × Str × ℕ × ℕ ↦
      ((strList p.1.2.2, p.2.2.1), p.2.2.2.2, p.2.2.2.1, p.1.2.1)) (by arith hA [h3])
  have h2 : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ ∃ x : ℕ × Str × ℕ × ℕ, encode x = p.1 ∧
      (x.2.2.2 : ℝ) / 2 ^ x.2.2.1 - 2⁻¹ ^ p.2.1 ≤ dens (strList p.2.2) x.2.1 :=
    .ex hA (.and hA (by arith hA) h1)
  refine h2.of_iff fun p ↦ ?_
  constructor
  · rintro ⟨⟨m, w, n, i⟩, h⟩
    exact ⟨m, w, n, i, h⟩
  · rintro ⟨m, w, n, i, h⟩
    exact ⟨(m, w, n, i), h⟩

end Arithmetic

/-! ### Formulas -/

/-- Parameters of the formulas: the trees with their stems, the trees whose stem is a successor of a
node, and arithmetical information. -/
structure Info where
  /-- The pairs of a tree and its stem. -/
  st : ZFSet.{u}
  /-- The triples of a tree and a node and a number which give the stem of the tree. -/
  su : ZFSet.{u}
  /-- The strings in the lists. -/
  r₁ : ZFSet.{u}
  /-- The lower bounds. -/
  r₂ : ZFSet.{u}
  /-- The upper bounds. -/
  r₃ : ZFSet.{u}
  /-- The strings in the lists, for codes of lower bounds. -/
  s₁ : ZFSet.{u}
  /-- The approximate lower bounds. -/
  s₂ : ZFSet.{u}

/-- The set describes a relation between natural numbers. -/
def Describes (ρ : ZFSet.{u}) (R : ℕ → ℕ → ℕ → Prop) : Prop :=
  ∀ j L c : ℕ, ZFSet.pair (zfNat j) (ZFSet.pair (zfNat L) (zfNat c)) ∈ ρ ↔ R j L c

/-- The parameters have the intended meaning. -/
structure Info.Correct (M : Set ZFSet.{u}) [TransitiveModel M] (I : Info.{u}) : Prop where
  st : ∀ X t, ZFSet.pair X t ∈ I.st ↔ X ∈ laverP M ∧ t ∈ finSeqs ZFSet.omega ∧ IsLaverStem X t
  su : ∀ X t k, ZFSet.pair X (ZFSet.pair t k) ∈ I.su ↔ X ∈ laverP M ∧ t ∈ finSeqs ZFSet.omega ∧
    k ∈ ZFSet.omega ∧ IsLaverStem X (snoc t k)
  r₁ : Describes I.r₁ StrRel
  r₂ : Describes I.r₂ LoRel
  r₃ : Describes I.r₃ UpRel
  s₁ : Describes I.s₁ StrRel'
  s₂ : Describes I.s₂ LoRel'

/-- The parameters belong to a set. -/
structure Info.In (I : Info.{u}) (N : Set ZFSet.{u}) : Prop where
  st : I.st ∈ N
  su : I.su ∈ N
  r₁ : I.r₁ ∈ N
  r₂ : I.r₂ ∈ N
  r₃ : I.r₃ ∈ N
  s₁ : I.s₁ ∈ N
  s₂ : I.s₂ ∈ N

section Formulas

variable {I : Info.{u}}

/-- The relative measure with the index `j` is approximately given by `i` below `X`. -/
def NearF (M : Set ZFSet.{u}) [TransitiveModel M] (I : Info.{u}) (E j i X : ZFSet.{u}) : Prop :=
  (∀ p ∈ laverP M, ZFSet.pair p X ∈ (laverPoset M).le → ∃ q ∈ laverP M,
    ZFSet.pair q p ∈ (laverPoset M).le ∧ ∃ L ∈ ZFSet.omega, (∀ c ∈ ZFSet.omega,
      ZFSet.pair j (ZFSet.pair L c) ∈ I.r₁ → ZFSet.pair q c ∈ E) ∧
        ZFSet.pair j (ZFSet.pair L i) ∈ I.r₂) ∧
  ∀ p ∈ laverP M, ZFSet.pair p X ∈ (laverPoset M).le → ∀ L ∈ ZFSet.omega, (∀ c ∈ ZFSet.omega,
    ZFSet.pair j (ZFSet.pair L c) ∈ I.r₁ → ZFSet.pair p c ∈ E) →
      ZFSet.pair j (ZFSet.pair L i) ∈ I.r₃

/-- The relative measures converge along the successors of the stem of `X`. -/
def ReadF (M : Set ZFSet.{u}) [TransitiveModel M] (I : Info.{u}) (E X : ZFSet.{u}) : Prop :=
  ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair X t ∈ I.st ∧ ∀ j ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
    ∃ b ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, b ∈ k → ∀ Y ∈ laverP M,
      ZFSet.pair Y X ∈ (laverPoset M).le → ZFSet.pair Y (ZFSet.pair t k) ∈ I.su → NearF M I E j i Y

/-- The number `c` codes a lower bound for the limit of the relative measures at the stem. -/
def LowF (M : Set ZFSet.{u}) [TransitiveModel M] (I : Info.{u}) (E X c : ZFSet.{u}) : Prop :=
  ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair X t ∈ I.st ∧ ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
    ∀ k ∈ ZFSet.omega, b ∈ k → ∀ Y ∈ laverP M, ZFSet.pair Y X ∈ (laverPoset M).le →
      ZFSet.pair Y (ZFSet.pair t k) ∈ I.su → ∀ p ∈ laverP M, ZFSet.pair p Y ∈ (laverPoset M).le →
        ∃ q ∈ laverP M, ZFSet.pair q p ∈ (laverPoset M).le ∧ ∃ L ∈ ZFSet.omega,
          (∀ y ∈ ZFSet.omega, ZFSet.pair c (ZFSet.pair L y) ∈ I.s₁ → ZFSet.pair q y ∈ E) ∧
            ZFSet.pair c (ZFSet.pair n L) ∈ I.s₂

private theorem codes_iff {ρ j p : ZFSet.{u}} {L m : ℕ} (hρ : ∀ c : ℕ, ZFSet.pair j
    (ZFSet.pair (zfNat L) (zfNat c)) ∈ ρ ↔ ∃ s ∈ strList L, encode (m, s) = c) :
    (∀ c ∈ ZFSet.omega, ZFSet.pair j (ZFSet.pair (zfNat L) c) ∈ ρ → ZFSet.pair p c ∈ E) ↔
      ∀ s ∈ strList L, s ∈ Dc E m p := by
  constructor
  · exact fun h s hs ↦ h _ (zfNat_mem_omega _) ((hρ _).mpr ⟨s, hs, rfl⟩)
  · intro h c hc hj
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨s, hs, rfl⟩ := (hρ _).mp hj
    exact h s hs

private theorem strList_encode (L : List Str) : strList (encode L) = L := by simp [strList]

/-- The meaning of the first formula. -/
theorem nearF_iff (hI : I.Correct M) {j i : ℕ} :
    NearF M I E (zfNat j) (zfNat i) X ↔ NearAt M E j i X := by
  have h5 (p : ZFSet.{u}) (L : ℕ) := codes_iff (E := E) (p := p) (hI.r₁ j L)
  constructor
  · rintro ⟨h8, h9⟩
    refine ⟨fun p hp ↦ ?_, fun p hp L hL ↦ ?_⟩
    · obtain ⟨q, -, hq, L, hL, h10, h11⟩ := h8 p hp.mem_left hp
      obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
      exact ⟨q, hq, strList L, (h5 q L).mp h10, (hI.r₂ _ _ _).mp h11⟩
    · have h10 := h9 p hp.mem_left hp _ (zfNat_mem_omega (encode L))
        ((h5 p _).mpr (by rwa [strList_encode]))
      have : UpRel j (encode L) i := (hI.r₃ _ _ _).mp h10
      rwa [UpRel, strList_encode] at this
  · intro h
    refine ⟨fun p _ hp ↦ ?_, fun p _ hp L hL h10 ↦ ?_⟩
    · obtain ⟨q, hq, L, hL, h11⟩ := h.lower p hp
      exact ⟨q, hq.mem_left, hq, _, zfNat_mem_omega (encode L), (h5 q _).mpr (by
        rwa [strList_encode]), (hI.r₂ _ _ _).mpr (by rwa [LoRel, strList_encode])⟩
    · obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
      exact (hI.r₃ _ _ _).mpr (h.upper p hp _ ((h5 p L).mp h10))

/-- Convergence follows from the approximations. -/
theorem exists_reads_of (ht : IsNode M S t) (h : ∀ j : ℕ, ∃ i b : ℕ, ∀ k > b, ∀ X,
    (laverPoset M).Le X S → IsLaverStem X (snoc t (zfNat k)) → NearAt M E j i X) :
    ∃ d, Reads M E S t d := by
  have h1 (m : ℕ) (w : Str) (n : ℕ) : ∃ x : ℝ, ∃ b : ℕ, ∀ k > b, ∀ X, (laverPoset M).Le X S →
      IsLaverStem X (snoc t (zfNat k)) → Near M E m X w (2⁻¹ ^ n) x := by
    obtain ⟨i, b, h2⟩ := h (encode (m, w, n))
    refine ⟨(i : ℝ) / 2 ^ n, b, fun k hk X hX hXs ↦ ?_⟩
    simpa [NearAt, place] using h2 k hk X hX hXs
  choose x b hx using h1
  have h2 (m : ℕ) (w : Str) (n n' : ℕ) : x m w n - 2⁻¹ ^ n ≤ x m w n' + 2⁻¹ ^ n' := by
    obtain ⟨k, hk, X, hX, hXs⟩ := ht.exists_succ (max (b m w n) (b m w n'))
    exact (hx m w n k (lt_of_le_of_lt (le_max_left _ _) hk) X hX hXs).le_add hX.mem_left
      (hx m w n' k (lt_of_le_of_lt (le_max_right _ _) hk) X hX hXs)
  refine ⟨fun m w ↦ ⨆ n, (x m w n - 2⁻¹ ^ n), fun m w n ↦ ⟨b m w (n + 1), fun k hk X hX hXs ↦ ?_⟩⟩
  have h3 := hx m w (n + 1) k hk X hX hXs
  have h4 : x m w (n + 1) - 2⁻¹ ^ (n + 1) ≤ ⨆ n, (x m w n - 2⁻¹ ^ n) :=
    le_ciSup (f := fun n ↦ x m w n - 2⁻¹ ^ n)
      ⟨_, Set.forall_mem_range.mpr fun i ↦ h2 m w i 0⟩ (n + 1)
  have h5 : ⨆ n, (x m w n - 2⁻¹ ^ n) ≤ x m w (n + 1) + 2⁻¹ ^ (n + 1) :=
    ciSup_le fun i ↦ h2 m w i (n + 1)
  have h6 : (2⁻¹ : ℝ) ^ n = 2⁻¹ ^ (n + 1) + 2⁻¹ ^ (n + 1) := by rw [pow_succ]; ring
  refine ⟨fun p hp ↦ ?_, fun p hp L hL ↦ ?_⟩
  · obtain ⟨q, hq, L, hL, h7⟩ := h3.lower p hp
    exact ⟨q, hq, L, hL, by linarith⟩
  · linarith [h3.upper p hp L hL]


/-- **Pure extensions with convergent relative measures.** -/
theorem exists_reads (hI : I.Correct M) (hIM : I.In M) (hE : E ∈ M) (hEd : Down M E)
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) : ∃ S, (laverPoset M).Le S T ∧
      IsLaverStem S s ∧ ∀ t ∈ S, s ⊆ t → ∃ d, Reads M E S t d := by
  let Ψ (j i p : ZFSet.{u}) : Prop := j ∈ ZFSet.omega.{u} ∧ i ∈ ZFSet.omega.{u} ∧ NearF M I E j i p
  have hω := omega_mem (M := M)
  have hP := laverP_mem (M := M)
  have hle := (laverPoset M).le_mem
  obtain ⟨-, -, i₁, i₂, i₃, -, -⟩ := hIM
  have hD : Decidable M T Ψ := by
    refine ⟨by unfold Ψ NearF; zfdef, ?_, ?_, ?_⟩
    · rintro _ _ p q hq ⟨hj, hi, h⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact ⟨hj, hi, (nearF_iff hI).mpr (((nearF_iff hI).mp h).le hq)⟩
    · intro j i p hp h
      obtain ⟨-, -, hj, hi, -⟩ := h p (.refl hp)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      refine ⟨hj, hi, (nearF_iff hI).mpr (Near.of_dense hEd fun q hq ↦ ?_)⟩
      obtain ⟨r, hr, -, -, h1⟩ := h q hq
      exact ⟨r, hr, (nearF_iff hI).mp h1⟩
    · intro j hj
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      refine ⟨2 ^ (place j).2.2 + 1, fun q hq ↦ ?_⟩
      obtain ⟨r, hr, i, hi, h⟩ := exists_nearAt hEd j hq.mem_left
      exact ⟨r, hr, i, hi, zfNat_mem_omega _, zfNat_mem_omega _, (nearF_iff hI).mpr h⟩
  obtain ⟨S, hS, hSs, h⟩ := hD.exists_reads hT hs
  refine ⟨S, hS, hSs, fun t ht hst ↦ exists_reads_of ⟨(laverPoset_le_iff.mp hS).1, s, hSs, ht, hst⟩
    fun j ↦ ?_⟩
  obtain ⟨i, hi, b, hb, h2⟩ := h t ht hst _ (zfNat_mem_omega j)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  exact ⟨i, b, fun k hk X hX hXs ↦ (nearF_iff hI).mp
    (h2 _ (zfNat_mem_omega k) (zfNat_mem_iff.mpr hk) X hX hXs).2.2⟩

private theorem stem_mem (hX : X ∈ laverP M) (ht : IsLaverStem X t) :
    t ∈ finSeqs ZFSet.omega := (mem_laverP.mp hX).2.1 ht.1

/-- **The meaning of the second formula.** -/
theorem readF_iff (hI : I.Correct M) (hEd : Down M E) (hX : X ∈ laverP M) (ht : IsLaverStem X t) :
    ReadF M I E X ↔ ∃ d, Reads M E X t d := by
  have hnode : IsNode M X t := ⟨mem_laverP.mp hX, t, ht, ht.1, fun _ h ↦ h⟩
  have htF := stem_mem hX ht
  constructor
  · rintro ⟨t', -, ht', h⟩
    obtain rfl := ht.unique (mem_laverP.mp hX).2.1 ((hI.st _ _).mp ht').2.2
    refine exists_reads_of hnode fun j ↦ ?_
    obtain ⟨i, hi, b, hb, h2⟩ := h _ (zfNat_mem_omega j)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    exact ⟨i, b, fun k hk Y hY hYs ↦ (nearF_iff hI).mp (h2 _ (zfNat_mem_omega k)
      (zfNat_mem_iff.mpr hk) Y hY.mem_left hY
        ((hI.su _ _ _).mpr ⟨hY.mem_left, htF, zfNat_mem_omega k, hYs⟩))⟩
  · rintro ⟨d, hd⟩
    refine ⟨t, htF, (hI.st _ _).mpr ⟨hX, htF, ht⟩, fun j hj ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    -- approximate the limit
    obtain ⟨b, hb⟩ := hd (place j).1 (place j).2.1 ((place j).2.2 + 1)
    have h0 := (hd.isDensity hnode hEd (place j).1).nonneg (place j).2.1
    obtain ⟨i, hi⟩ := exists_dyadic h0 (place j).2.2
    refine ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega b, fun k hk hbk Y _ hY hYs ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine (nearF_iff hI).mpr ((hb k (zfNat_mem_iff.mp hbk) Y hY
      ((hI.su _ _ _).mp hYs).2.2.2).weaken ?_ ?_) <;>
    · rw [pow_succ]
      linarith [(abs_le.mp hi).1, (abs_le.mp hi).2]

/-- **The meaning of the third formula.** -/
theorem lowF_iff (hI : I.Correct M) (hX : X ∈ laverP M) (ht : IsLaverStem X t)
    (hd : Reads M E X t d) (c : ℕ) : LowF M I E X (zfNat c) ↔ c ∈ tab d := by
  have hnode : IsNode M X t := ⟨mem_laverP.mp hX, t, ht, ht.1, fun _ h ↦ h⟩
  have htF := stem_mem hX ht
  constructor
  · rintro ⟨t', -, ht', h⟩
    obtain rfl := ht.unique (mem_laverP.mp hX).2.1 ((hI.st _ _).mp ht').2.2
    have h1 (k : ℕ) : ∃ m w n i, low m w n i = c ∧
        (i : ℝ) / 2 ^ n ≤ d m w + 2 * 2⁻¹ ^ k := by
      obtain ⟨b, hb, h2⟩ := h _ (zfNat_mem_omega k)
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      obtain ⟨m, w, hmw⟩ : ∃ m w, ∀ m' w' n i, low m' w' n i = c → m' = m ∧ w' = w := by
        by_cases h3 : ∃ m w n i, low m w n i = c
        · obtain ⟨m, w, n, i, rfl⟩ := h3
          refine ⟨m, w, fun m' w' n' i' h4 ↦ ?_⟩
          have h5 := encode_injective h4
          simp only [Prod.mk.injEq] at h5
          exact ⟨h5.1, h5.2.1⟩
        · exact ⟨0, [], fun m w n i h4 ↦ (h3 ⟨m, w, n, i, h4⟩).elim⟩
      obtain ⟨b', hb'⟩ := hd m w k
      obtain ⟨l, hl, Y, hY, hYs⟩ := hnode.exists_succ (max b b')
      obtain ⟨q, -, hq, L, hL, h3, h4⟩ := h2 _ (zfNat_mem_omega l)
        (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_left _ _) hl)) Y hY.mem_left hY
        ((hI.su _ _ _).mpr ⟨hY.mem_left, htF, zfNat_mem_omega l, hYs⟩) Y hY.mem_left
        (show (laverPoset M).Le Y Y from .refl hY.mem_left)
      obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
      obtain ⟨m', w', n, i, hc, h5⟩ := (hI.s₂ _ _ _).mp h4
      obtain ⟨rfl, rfl⟩ := hmw _ _ _ _ hc
      refine ⟨m', w', n, i, hc, ?_⟩
      have h6 := (hb' l (lt_of_le_of_lt (le_max_right _ _) hl) Y hY hYs).upper q hq (strList L)
        fun s hs ↦ h3 _ (zfNat_mem_omega _) ((hI.s₁ _ _ _).mpr ⟨m', w', n, i, hc, s, hs, rfl⟩)
      linarith
    obtain ⟨m, w, n, i, hc, -⟩ := h1 0
    refine ⟨m, w, n, i, hc, le_of_forall_pos_le_add fun e he ↦ ?_⟩
    obtain ⟨k, hk⟩ := pow_small (half_pos he)
    obtain ⟨m', w', n', i', hc', h2⟩ := h1 k
    have h5 := encode_injective (hc'.trans hc.symm)
    simp only [Prod.mk.injEq] at h5
    obtain ⟨rfl, rfl, rfl, rfl⟩ := h5
    linarith
  · rintro ⟨m, w, n, i, rfl, h⟩
    refine ⟨t, htF, (hI.st _ _).mpr ⟨hX, htF, ht⟩, fun k hk ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨b, hb⟩ := hd m w k
    refine ⟨_, zfNat_mem_omega b, fun l hl hbl Y _ hY hYs p _ hp ↦ ?_⟩
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨q, hq, L, hL, h1⟩ := (hb l (zfNat_mem_iff.mp hbl) Y hY
      ((hI.su _ _ _).mp hYs).2.2.2).lower p hp
    refine ⟨q, hq.mem_left, hq, _, zfNat_mem_omega (encode L), fun y hy h2 ↦ ?_,
      (hI.s₂ _ _ _).mpr ⟨m, w, n, i, rfl, ?_⟩⟩
    · obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      obtain ⟨m', w', n', i', hc, s, hs, rfl⟩ := (hI.s₁ _ _ _).mp h2
      have h5 := encode_injective hc
      simp only [Prod.mk.injEq] at h5
      obtain ⟨rfl, -⟩ := h5
      exact hL s (by rwa [strList_encode] at hs)
    · rw [strList_encode]
      linarith

end Formulas

end TopologyByExample.Forcing.RandomKept
