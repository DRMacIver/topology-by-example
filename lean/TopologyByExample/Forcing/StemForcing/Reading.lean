/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Information
public import TopologyByExample.Forcing.StemForcing.Names
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.StringMeasure.Weight

/-!
# Pure extensions with convergent relative measures

Let a sequence of names of open subsets of the Cantor space be given. Each condition of a
forcing with stems has an extension with the same stem such that the relative measures of the open
sets converge along the successors of the stem. The convergence is definable in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight Encodable

/-- A set describes the strings in the lists: all codes in it belong to `E` if and only if the
strings of the list are contained in the open set. -/
theorem codes_iff {E ρ j p : ZFSet.{u}} {L m : ℕ} (hρ : ∀ c : ℕ, ZFSet.pair j
    (ZFSet.pair (zfNat L) (zfNat c)) ∈ ρ ↔ ∃ s ∈ strList L, encode (m, s) = c) :
    (∀ c ∈ ZFSet.omega, ZFSet.pair j (ZFSet.pair (zfNat L) c) ∈ ρ → ZFSet.pair p c ∈ E) ↔
      ∀ s ∈ strList L, s ∈ Dc E m p := by
  constructor
  · exact fun h s hs ↦ h _ (zfNat_mem_omega _) ((hρ _).mpr ⟨s, hs, rfl⟩)
  · intro h c hc hj
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨s, hs, rfl⟩ := (hρ _).mp hj
    exact h s hs

end TopologyByExample.Forcing.RandomKept

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel PartitionTight Encodable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ℙ : ForcingPoset M}
  {St : ZFSet.{u} → ZFSet.{u} → Prop} {E S T V X p q s t : ZFSet.{u}}
  {d : ℕ → Str → ℝ} {x y : ℝ}

/-! ### Approximation -/

/-- The relative measure of the set with the index and the string coded by `j` is approximately
`i / 2ⁿ` below `p`, where `n` is the precision. -/
def NearAt (ℙ : ForcingPoset M) (E : ZFSet.{u}) (j i : ℕ) (p : ZFSet.{u}) :
    Prop := Near ℙ E (place j).1 p (place j).2.1 (2⁻¹ ^ (place j).2.2) (i / 2 ^ (place j).2.2)

/-- Approximation is dense, for finitely many values. -/
theorem exists_nearAt (hE : Down ℙ E) (j : ℕ) (hq : q ∈ ℙ.P) : ∃ r, ℙ.Le r q ∧
    ∃ i < 2 ^ (place j).2.2 + 1, NearAt ℙ E j i r := by
  classical
  let n := (place j).2.2
  let Q (i : ℕ) : Prop := ∃ r, ℙ.Le r q ∧ ∃ L : List Str,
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
theorem Near.of_dense {m : ℕ} {w : Str} {e : ℝ} (hE : Down ℙ E)
    (h : ∀ q, ℙ.Le q X → ∃ r, ℙ.Le r q ∧ Near ℙ E m r w e x) :
    Near ℙ E m X w e x := by
  refine ⟨fun p hp ↦ ?_, fun p hp L hL ↦ ?_⟩
  · obtain ⟨r, hr, h1⟩ := h p hp
    obtain ⟨q, hq, h2⟩ := h1.lower r (.refl hr.mem_left)
    exact ⟨q, hq.trans hr, h2⟩
  · obtain ⟨r, hr, h1⟩ := h p hp
    exact h1.upper r (.refl hr.mem_left) L fun s hs ↦ hE _ _ _ hr (hL s hs)

/-- Approximations with a larger error. -/
theorem Near.weaken {m : ℕ} {w : Str} {e e' : ℝ} (h : Near ℙ E m X w e x)
    (h1 : y - e' ≤ x - e) (h2 : x + e ≤ y + e') : Near ℙ E m X w e' y := by
  refine ⟨fun p hp ↦ ?_, fun p hp L hL ↦ (h.upper p hp L hL).trans h2⟩
  obtain ⟨q, hq, L, hL, h3⟩ := h.lower p hp
  exact ⟨q, hq, L, hL, h1.trans h3⟩

/-- Two approximations of the same relative measure. -/
theorem Near.le_add {m : ℕ} {w : Str} {e e' : ℝ} (hX : X ∈ ℙ.P) (h : Near ℙ E m X w e x)
    (h' : Near ℙ E m X w e' y) : x - e ≤ y + e' := by
  obtain ⟨q, hq, L, hL, h1⟩ := h.lower X (.refl hX)
  exact h1.trans (h'.upper q hq L hL)

/-! ### Formulas -/

/-- The parameters have the intended meaning. -/
structure Correct (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop)
    (I : Info.{u}) : Prop where
  st : ∀ X t, ZFSet.pair X t ∈ I.st ↔ X ∈ ℙ.P ∧ t ∈ finSeqs ZFSet.omega ∧ St X t
  su : ∀ X t k, ZFSet.pair X (ZFSet.pair t k) ∈ I.su ↔ X ∈ ℙ.P ∧ t ∈ finSeqs ZFSet.omega ∧
    k ∈ ZFSet.omega ∧ St X (snoc t k)
  r₁ : Describes I.r₁ StrRel
  r₂ : Describes I.r₂ LoRel
  r₃ : Describes I.r₃ UpRel
  s₁ : Describes I.s₁ StrRel'
  s₂ : Describes I.s₂ LoRel'

section Formulas

variable {I : Info.{u}}

/-- The relative measure with the index `j` is approximately given by `i` below `X`. -/
def NearF (ℙ : ForcingPoset M) (I : Info.{u}) (E j i X : ZFSet.{u}) : Prop :=
  (∀ p ∈ ℙ.P, ZFSet.pair p X ∈ ℙ.le → ∃ q ∈ ℙ.P,
    ZFSet.pair q p ∈ ℙ.le ∧ ∃ L ∈ ZFSet.omega, (∀ c ∈ ZFSet.omega,
      ZFSet.pair j (ZFSet.pair L c) ∈ I.r₁ → ZFSet.pair q c ∈ E) ∧
        ZFSet.pair j (ZFSet.pair L i) ∈ I.r₂) ∧
  ∀ p ∈ ℙ.P, ZFSet.pair p X ∈ ℙ.le → ∀ L ∈ ZFSet.omega, (∀ c ∈ ZFSet.omega,
    ZFSet.pair j (ZFSet.pair L c) ∈ I.r₁ → ZFSet.pair p c ∈ E) →
      ZFSet.pair j (ZFSet.pair L i) ∈ I.r₃

/-- The relative measures converge along the successors of the stem of `X`. -/
def ReadF (ℙ : ForcingPoset M) (I : Info.{u}) (E X : ZFSet.{u}) : Prop :=
  ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair X t ∈ I.st ∧ ∀ j ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
    ∃ b ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, b ∈ k → ∀ Y ∈ ℙ.P,
      ZFSet.pair Y X ∈ ℙ.le → ZFSet.pair Y (ZFSet.pair t k) ∈ I.su → NearF ℙ I E j i Y

/-- The number `c` codes a lower bound for the limit of the relative measures at the stem. -/
def LowF (ℙ : ForcingPoset M) (I : Info.{u}) (E X c : ZFSet.{u}) : Prop :=
  ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair X t ∈ I.st ∧ ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
    ∀ k ∈ ZFSet.omega, b ∈ k → ∀ Y ∈ ℙ.P, ZFSet.pair Y X ∈ ℙ.le →
      ZFSet.pair Y (ZFSet.pair t k) ∈ I.su → ∀ p ∈ ℙ.P, ZFSet.pair p Y ∈ ℙ.le →
        ∃ q ∈ ℙ.P, ZFSet.pair q p ∈ ℙ.le ∧ ∃ L ∈ ZFSet.omega,
          (∀ y ∈ ZFSet.omega, ZFSet.pair c (ZFSet.pair L y) ∈ I.s₁ → ZFSet.pair q y ∈ E) ∧
            ZFSet.pair c (ZFSet.pair n L) ∈ I.s₂

/-- The meaning of the first formula. -/
theorem nearF_iff (hI : Correct ℙ St I) {j i : ℕ} :
    NearF ℙ I E (zfNat j) (zfNat i) X ↔ NearAt ℙ E j i X := by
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
theorem exists_reads_of (ht : IsNode ℙ St S t) (h : ∀ j : ℕ, ∃ i b : ℕ, ∀ k > b, ∀ X,
    ℙ.Le X S → St X (snoc t (zfNat k)) → NearAt ℙ E j i X) :
    ∃ d, Reads ℙ St E S t d := by
  have h1 (m : ℕ) (w : Str) (n : ℕ) : ∃ x : ℝ, ∃ b : ℕ, ∀ k > b, ∀ X, ℙ.Le X S →
      St X (snoc t (zfNat k)) → Near ℙ E m X w (2⁻¹ ^ n) x := by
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
theorem exists_reads (hS : Stemmed ℙ St) (hI : Correct ℙ St I) (hIM : I.In M) (hE : E ∈ M)
    (hEd : Down ℙ E) (hs : St T s) : ∃ S, ℙ.Le S T ∧ St S s ∧ ∃ d, Reads ℙ St E S s d := by
  let Ψ (j i p : ZFSet.{u}) : Prop := j ∈ ZFSet.omega.{u} ∧ i ∈ ZFSet.omega.{u} ∧ NearF ℙ I E j i p
  have hω := omega_mem (M := M)
  have hP := ℙ.P_mem
  have hle := ℙ.le_mem
  obtain ⟨-, -, i₁, i₂, i₃, -, -⟩ := hIM
  have hD : Decidable ℙ T Ψ := by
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
  obtain ⟨S, h1, h2, h⟩ := hS.reads hD (.refl (hS.mem hs)) hs
  refine ⟨S, h1, h2, exists_reads_of ⟨hS, h2⟩ fun j ↦ ?_⟩
  obtain ⟨i, hi, b, hb, h3⟩ := h _ (zfNat_mem_omega j)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  exact ⟨i, b, fun k hk X hX hXs ↦ (nearF_iff hI).mp
    (h3 _ (zfNat_mem_omega k) (zfNat_mem_iff.mpr hk) X hX hXs).2.2⟩

/-- **The meaning of the second formula.** -/
theorem readF_iff (hI : Correct ℙ St I) (hEd : Down ℙ E) (hS : Stemmed ℙ St) (ht : St X t) :
    ReadF ℙ I E X ↔ ∃ d, Reads ℙ St E X t d := by
  have hX := hS.mem ht
  have hnode : IsNode ℙ St X t := ⟨hS, ht⟩
  have htF := hS.seq ht
  constructor
  · rintro ⟨t', -, ht', h⟩
    obtain rfl := hS.unique ht ((hI.st _ _).mp ht').2.2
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
theorem lowF_iff (hI : Correct ℙ St I) (hS : Stemmed ℙ St) (ht : St X t)
    (hd : Reads ℙ St E X t d) (c : ℕ) : LowF ℙ I E X (zfNat c) ↔ c ∈ tab d := by
  have hX := hS.mem ht
  have hnode : IsNode ℙ St X t := ⟨hS, ht⟩
  have htF := hS.seq ht
  constructor
  · rintro ⟨t', -, ht', h⟩
    obtain rfl := hS.unique ht ((hI.st _ _).mp ht').2.2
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
        (show ℙ.Le Y Y from .refl hY.mem_left)
      obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
      obtain ⟨m', w', n, i, hc, h5⟩ := (hI.s₂ _ _ _).mp h4
      obtain ⟨rfl, rfl⟩ := hmw _ _ _ _ hc
      refine ⟨m', w', n, i, hc, ?_⟩
      have h6 := (hb' l (lt_of_le_of_lt (le_max_right _ _) hl) Y hY hYs).upper q hq (strList L)
        fun s hs ↦ h3 _ (zfNat_mem_omega _) ((hI.s₁ _ _ _).mpr ⟨m', w', n, i, hc, s, hs, rfl⟩)
      linarith
    obtain ⟨m, w, n, i, hc, -⟩ := h1 0
    refine ⟨m, w, n, i, hc, le_of_forall_pos_le_add fun e he ↦ ?_⟩
    obtain ⟨k, hk⟩ := exists_pow_lt (half_pos he)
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

end TopologyByExample.Forcing.RandomKept.Stem
