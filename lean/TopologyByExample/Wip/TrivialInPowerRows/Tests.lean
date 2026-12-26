/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Coded
public import TopologyByExample.Forcing.MeasuredModel.SetsOfNumbers
public import TopologyByExample.Forcing.RandomGuess.Merge
public import TopologyByExample.Forcing.RandomGuess.System

/-!
# The system of tests given by a fast function

Let `y` be a function on the natural numbers. The tests which should be avoided are finite sets of
pairs `(j, k)`. A set has the rate `c` at the index `m` if it is contained in the column `m`, and
if it has at most `2 ^ (c m)` elements. It is bad if it meets the graph of `y`. The
tests which should be caught are pairs of a finite sequence `u` and a number `h`. Such a test is
caught if `u` is an initial segment of `y`, and if `h ≤ y j` for all `j ≤ h` which are not less than
the length of `u`.

If `y` grows faster than all functions of its initial segments in a countable elementary submodel,
then the submodel is good for this system. The avoidance shows that `y` is almost everywhere
different from each function in the submodel, and the tests which are caught show that no function
in the submodel dominates `y`. So the preservation of good submodels gives `cov(ℳ) = 𝔟 = ℵ₁`.
In contrast to systems which consist of sets of small measure, these systems can be preserved by
posets which add unsplit reals.

* `Few`: a bound for the number of elements of a set.
* `Thin`, `Hit`, `far`: the system.
* `farRates`: the set of rates.
* `isIn_far`, `merges_far`: the system belongs to the model, and its tests can be merged.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarPoint

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit RandomGuess Encodable
open MeasuredModel PointKept MeasuredQSet

/-! ### Numbers of elements -/

/-- The product of `c` with the number of elements of the set is at most `D`. -/
def Few (S : Set ℕ) (c D : ℕ) : Prop :=
  ∀ L : List ℕ, L.Nodup → (∀ k ∈ L, k ∈ S) → L.length * c ≤ D

variable {S T : Set ℕ} {c D E m n : ℕ}

theorem Few.mono (h : Few S c D) (hT : T ⊆ S) (hD : D ≤ E) : Few T c E :=
  fun L hL hS ↦ (h L hL fun k hk ↦ hT (hS k hk)).trans hD

theorem few_empty : Few ∅ c D := fun L _ hS ↦ by
  rcases L with _ | ⟨k, L⟩
  · simp
  · exact (hS k (.head _)).elim

theorem few_singleton (k : ℕ) (h : c ≤ D) : Few {k} c D := fun L hL hS ↦ by
  rcases L with _ | ⟨a, _ | ⟨b, L⟩⟩
  · simp
  · simpa using h
  · have ha := hS a (by simp)
    have hb := hS b (by simp)
    simp only [Set.mem_singleton_iff] at ha hb
    simp [ha, hb] at hL

theorem Few.union (h : Few S c D) (h' : Few T c E) : Few (S ∪ T) c (D + E) := fun L hL hS ↦ by
  classical
  have h1 := h (L.filter (· ∈ S)) (hL.filter _) fun k hk ↦ by simpa using (List.mem_filter.mp hk).2
  have h2 := h' (L.filter (¬ · ∈ S)) (hL.filter _) fun k hk ↦ by
    obtain ⟨hk, h⟩ := List.mem_filter.mp hk
    exact (hS k hk).resolve_left (by simpa using h)
  have h3 : L.length = (L.filter (· ∈ S)).length + (L.filter (¬ · ∈ S)).length := by
    have := List.length_eq_length_filter_add (l := L) (fun k ↦ decide (k ∈ S))
    simpa using this
  rw [h3, add_mul]
  omega

theorem few_iUnion {F : ℕ → Set ℕ} (n : ℕ) (h : ∀ i < n, Few (F i) c D) :
    Few {k | ∃ i < n, k ∈ F i} c (n * D) := by
  induction n with
  | zero => exact few_empty.mono (fun k ⟨i, hi, _⟩ ↦ by omega) le_rfl
  | succ n ih =>
    refine ((ih fun i hi ↦ h i (by omega)).union (h n (by omega))).mono ?_ (by rw [add_mul]; omega)
    rintro k ⟨i, hi, hk⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · exact .inl ⟨i, hi, hk⟩
    · exact .inr hk

/-- A set with few elements is finite. -/
theorem Few.finite (h : Few S c D) (hc : 0 < c) : S.Finite := by
  by_contra hS
  obtain ⟨F, hF, hn⟩ := (show S.Infinite from hS).exists_subset_card_eq (D + 1)
  have := h F.toList F.nodup_toList fun k hk ↦ hF (Finset.mem_toList.mp hk)
  rw [Finset.length_toList, hn] at this
  nlinarith

/-- The number of elements of a finite set. -/
theorem few_iff_card {F : Finset ℕ} : Few (F : Set ℕ) c D ↔ F.card * c ≤ D := by
  constructor
  · intro h
    simpa using h F.toList F.nodup_toList fun k hk ↦ Finset.mem_toList.mp hk
  · refine fun h L hL hS ↦ le_trans (Nat.mul_le_mul_right c ?_) h
    rw [← List.toFinset_card_of_nodup hL]
    exact Finset.card_le_card fun k hk ↦ hS k (List.mem_toFinset.mp hk)

/-! ### The tests -/

/-- The members of the list of pairs with a given code. -/
def pairsOf (a : ℕ) : Set (ℕ × ℕ) := {p | ∃ l : List (ℕ × ℕ), encode l = a ∧ p ∈ l}

theorem pairsOf_encode (l : List (ℕ × ℕ)) : pairsOf (encode l) = {p | p ∈ l} :=
  Set.ext fun _ ↦ ⟨fun ⟨_, h, hs⟩ ↦ encode_injective h ▸ hs, fun h ↦ ⟨l, rfl, h⟩⟩

/-- The second coordinates of the members of `Y` with first coordinate `j`. -/
def col (Y : Set (ℕ × ℕ)) (j : ℕ) : Set ℕ := {k | (j, k) ∈ Y}

/-- The set of pairs is contained in the column `m`, and has at most `2 ^ (c m)` elements. -/
def Thin (c m : ℕ) (Y : Set (ℕ × ℕ)) : Prop :=
  (∀ p ∈ Y, p.1 = m) ∧ Few (col Y m) 1 (2 ^ (c * m))

theorem Thin.mono {Y Z : Set (ℕ × ℕ)} {c : ℕ} (h : Thin c m Y) (hZ : Z ⊆ Y) : Thin c m Z :=
  ⟨fun p hp ↦ h.1 p (hZ hp), h.2.mono (fun _ hk ↦ hZ hk) le_rfl⟩

theorem thin_empty (c m : ℕ) : Thin c m ∅ := ⟨fun _ h ↦ h.elim, few_empty⟩

/-- A union of `m + 1` sets of rate `c` has rate `c + 1`. -/
theorem thin_iUnion {F : ℕ → Set (ℕ × ℕ)} {c m : ℕ} (h : ∀ i < m + 1, Thin c m (F i)) :
    Thin (c + 1) m {p | ∃ i < m + 1, p ∈ F i} := by
  refine ⟨fun p ⟨i, hi, hp⟩ ↦ (h i hi).1 p hp, ?_⟩
  refine (few_iUnion (F := fun i ↦ col (F i) m) (m + 1) fun i hi ↦ (h i hi).2).mono
    subset_rfl ?_
  rw [add_mul c, one_mul, pow_add, mul_comm]
  exact Nat.mul_le_mul_left _ Nat.lt_two_pow_self

/-- The sequence is an initial segment of the function. -/
def Seg (y : ℕ → ℕ) (w : List ℕ) : Prop := ∀ i < w.length, w[i]? = some (y i)

/-- The initial segment of length `n`. -/
def cut (y : ℕ → ℕ) (n : ℕ) : List ℕ := (List.range n).map y

@[simp] theorem length_cut (y : ℕ → ℕ) (n : ℕ) : (cut y n).length = n := by simp [cut]

theorem seg_iff {y : ℕ → ℕ} {w : List ℕ} : Seg y w ↔ w = cut y w.length := by
  constructor
  · refine fun h ↦ List.ext_getElem? fun i ↦ ?_
    by_cases hi : i < w.length
    · rw [h i hi]
      simp [cut, hi]
    · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by simpa using hi)]
  · intro h i hi
    rw [h]
    simp [cut, hi]

theorem seg_cut (y : ℕ → ℕ) (n : ℕ) : Seg y (cut y n) := seg_iff.mpr (by simp)

/-- The test consisting of the sequence with code `b.unpair.1` and the number `b.unpair.2` is
caught by the function. -/
def Hit (y : ℕ → ℕ) (b : ℕ) : Prop := ∃ w : List ℕ, encode w = b.unpair.1 ∧ Seg y w ∧
  ∀ j, w.length ≤ j → j ≤ b.unpair.2 → b.unpair.2 ≤ y j

theorem hit_cut {y : ℕ → ℕ} {n h : ℕ} (H : ∀ j, n ≤ j → j ≤ h → h ≤ y j) :
    Hit y (Nat.pair (encode (cut y n)) h) :=
  ⟨cut y n, by simp, seg_cut y n, by simpa using H⟩

/-- **The system of tests given by a function.** The set `d` consists of the countable ordinals in
the submodels under consideration. -/
def far (V : Set ZFSet.{u}) [TransitiveModel V] (y : ℕ → ℕ) (d : ZFSet.{u}) : TestSystem.{u} where
  A := ZFSet.omega
  W := ∅
  bad := natSet {a | ∃ j, (j, y j) ∈ pairsOf a}
  B := ZFSet.omega
  U := pairs fun m b ↦ b.unpair.1 = m
  hit := natSet {b | Hit y b}
  X := aleph1In V
  K := d

/-- The rates: the code of a set which has the rate `c` at the index `m`. -/
def farRates : ZFSet.{u} := family fun c m a ↦ Thin c m (pairsOf a)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {y : ℕ → ℕ} {d ρ : ZFSet.{u}} {a b : ℕ}

theorem mem_farRates : ρ ∈ farRates ↔ ∃ c, ρ = pairs fun m a ↦ Thin c m (pairsOf a) :=
  mem_family

theorem mem_farU : ZFSet.pair (zfNat m) (zfNat b) ∈ (far V y d).U ↔ b.unpair.1 = m :=
  MeasuredModel.pair_mem

theorem mem_farBad : zfNat a ∈ (far V y d).bad ↔ ∃ j, (j, y j) ∈ pairsOf a := zfNat_mem_natSet

theorem mem_farHit : zfNat b ∈ (far V y d).hit ↔ Hit y b := zfNat_mem_natSet

/-! ### The system belongs to the model -/

/-- The property is arithmetical in a function whose graph is arithmetical. -/
theorem primrec_two_pow' {α : Type*} [Primcodable α] {f : α → ℕ} (hf : Primrec f) :
    Primrec fun a ↦ 2 ^ f a := by
  have h : Primrec fun n : ℕ ↦ 2 ^ n := by
    refine (Primrec.nat_rec₁ (f := fun _ r ↦ r + r) 1
      (Primrec.nat_add.comp .snd .snd).to₂).of_eq fun n ↦ ?_
    induction n with
    | zero => rfl
    | succ n ih => simp only [pow_succ, mul_two] at ih ⊢; rw [← ih]
  exact h.comp hf

section Definability

variable {α : Type*} [Primcodable α] {𝒩 : Set (Set ℕ)}

theorem ar_nodup (h𝒩 : ArithClosed 𝒩) : Ar 𝒩 fun L : List ℕ ↦ L.Nodup := by
  have : Ar 𝒩 fun L : List ℕ ↦ ∀ i j : ℕ, i < j → j < L.length → ¬ L[i]? = L[j]? := by arith h𝒩
  exact this.of_iff fun L ↦ List.nodup_iff_getElem?_ne_getElem?.symm

/-- A bound for the number of elements is arithmetical. -/
theorem ar_few (h𝒩 : ArithClosed 𝒩) {F : α → Set ℕ} (hF : Ar 𝒩 fun p : α × ℕ ↦ p.2 ∈ F p.1)
    {c D : α → ℕ} (hc : Primrec c) (hD : Primrec D) : Ar 𝒩 fun a ↦ Few (F a) (c a) (D a) := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : α × ℕ → Prop, Ar 𝒩 Q ∧ ∀ a k, k ∈ F a ↔ Q (a, k) :=
    ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
  simp only [Few, h]
  arith h𝒩 [hQ, ar_nodup h𝒩, hc, hD, Primrec.nat_mul]

theorem ar_pairsOf (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × (ℕ × ℕ) ↦ p.2 ∈ pairsOf p.1 := by
  simp only [pairsOf, Set.mem_ofPred_eq]
  arith h𝒩

/-- Being small of a given rate is arithmetical. -/
theorem ar_thin (h𝒩 : ArithClosed 𝒩) {F : α → Set (ℕ × ℕ)}
    (hF : Ar 𝒩 fun p : α × (ℕ × ℕ) ↦ p.2 ∈ F p.1) {c m : α → ℕ} (hc : Primrec c)
    (hm : Primrec m) : Ar 𝒩 fun a ↦ Thin (c a) (m a) (F a) := by
  have h1 := ar_few h𝒩 (F := fun a : α ↦ col (F a) (m a))
    (hF.comp h𝒩 (f := fun p : α × ℕ ↦ (p.1, (m p.1, p.2))) (by arith h𝒩 [hm]))
    (c := fun _ ↦ 1) (D := fun a ↦ 2 ^ (c a * m a)) (.const 1)
    (primrec_two_pow' (Primrec.nat_mul.comp hc hm))
  exact .and h𝒩 (.all h𝒩 (P := fun a p ↦ p ∈ F a → p.1 = m a) (by arith h𝒩 [hF, hm])) h1

theorem ar_seg (h𝒩 : ArithClosed 𝒩) (hy : Ar 𝒩 fun p : ℕ × ℕ ↦ y p.1 = p.2) :
    Ar 𝒩 fun w : List ℕ ↦ Seg y w := by
  have : Ar 𝒩 fun w : List ℕ ↦ ∀ i : ℕ, i < w.length → ∃ k : ℕ, y i = k ∧ w[i]? = some k := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i k, y i = k ↔ Q (i, k) :=
      ⟨_, hy, fun _ _ ↦ Iff.rfl⟩
    simp only [h]
    arith h𝒩 [hQ]
  exact this.of_iff fun w ↦ by simp [Seg]

theorem ar_hit (h𝒩 : ArithClosed 𝒩) (hy : Ar 𝒩 fun p : ℕ × ℕ ↦ y p.1 = p.2) :
    Ar 𝒩 fun b : ℕ ↦ Hit y b := by
  have hs := ar_seg h𝒩 hy
  have : Ar 𝒩 fun b : ℕ ↦ ∃ w : List ℕ, encode w = b.unpair.1 ∧ Seg y w ∧ ∀ j : ℕ,
      w.length ≤ j → j ≤ b.unpair.2 → ∃ k : ℕ, y j = k ∧ b.unpair.2 ≤ k := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i k, y i = k ↔ Q (i, k) :=
      ⟨_, hy, fun _ _ ↦ Iff.rfl⟩
    simp only [h]
    arith h𝒩 [hQ, hs, Primrec.unpair]
  exact this.of_iff fun b ↦ by simp [Hit]

end Definability

omit [TransitiveModel V] in
private theorem real_of_ar {T : Set ℕ} (h : Ar (reals V) fun n ↦ n ∈ T) : natSet.{u} T ∈ V := by
  unfold Ar at h
  have : T ∈ reals V := by simpa using h
  exact this

/-- The sets which describe the system belong to the model. -/
theorem isIn_far (hy : Ar (reals V) fun p : ℕ × ℕ ↦ y p.1 = p.2) (hd : d ∈ V) :
    (far V y d).IsIn V := by
  have hω := omega_mem (M := V)
  have hA := arithClosed_reals (V := V)
  refine ⟨hω, empty_mem V, real_of_ar ?_, hω, pairs_mem (by arith hA [Primrec.unpair]),
    real_of_ar (ar_hit hA hy), aleph1In_mem, hd⟩
  have hp := ar_pairsOf hA
  have : Ar (reals V) fun a : ℕ ↦ ∃ j k : ℕ, y j = k ∧ (j, k) ∈ pairsOf a := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals V) Q ∧ ∀ i k, y i = k ↔ Q (i, k) :=
      ⟨_, hy, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', h'⟩ : ∃ Q : ℕ × (ℕ × ℕ) → Prop, Ar (reals V) Q ∧
      ∀ a p, p ∈ pairsOf a ↔ Q (a, p) := ⟨_, hp, fun _ _ ↦ Iff.rfl⟩
    simp only [h, h']
    arith hA [hQ, hQ']
  exact this.of_iff fun a ↦ by simp

/-- The set of rates belongs to every model. -/
theorem farRates_mem (V : Set ZFSet.{u}) [TransitiveModel V] : farRates.{u} ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact family_mem (ar_thin hA (F := fun p : ℕ × ℕ × ℕ ↦ pairsOf p.2.2) ((ar_pairsOf hA).comp hA
    (f := fun p : (ℕ × ℕ × ℕ) × (ℕ × ℕ) ↦ (p.1.2.2, p.2)) (by arith hA)) .fst (by arith hA))

/-- Pairs of tests of which the first is contained in the second. -/
def farUp : ZFSet.{u} := pairs fun a b ↦ pairsOf a ⊆ pairsOf b

theorem farUp_mem (V : Set ZFSet.{u}) [TransitiveModel V] : farUp.{u} ∈ V := by
  have hA := arithClosed_reals (V := V)
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × (ℕ × ℕ) → Prop, Ar (reals V) Q ∧
    ∀ a p, p ∈ pairsOf a ↔ Q (a, p) := ⟨_, ar_pairsOf hA, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals V) fun q : ℕ × ℕ ↦ ∀ p : ℕ × ℕ, Q (q.1, p) → Q (q.2, p) := by arith hA [hQ]
  exact pairs_mem (this.of_iff fun q ↦ forall_congr' fun p ↦ by rw [h, h])

/-- **The tests can be merged.** The sets do not depend on the system. -/
theorem merges_far : MergesR (far V y d) farRates farUp codedIndices := by
  refine ⟨fun a b hab hb ha ↦ ?_, fun m ↦ ⟨m + 1, fun i n h ↦ ?_⟩, fun j ↦ ⟨j, fun n hn i hi ↦
      ⟨n, hn, mem_codedIndices.mpr ⟨rfl, hi⟩⟩⟩, fun ρ hρ ↦ ?_⟩
  · obtain ⟨a, b, h, hs⟩ := mem_pairs.mp hab
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨j, hj⟩ := mem_farBad.mp ha
    exact hb (mem_farBad.mpr ⟨j, hs hj⟩)
  · have := mem_codedIndices.mp h
    omega
  obtain ⟨c, rfl⟩ := mem_farRates.mp hρ
  refine ⟨_, mem_farRates.mpr ⟨c + 1, rfl⟩, fun m g hg ↦ ?_⟩
  have key (i : ℕ) : ∃ l : List (ℕ × ℕ), i < m + 1 →
      Thin c m {p | p ∈ l} ∧ ∃ a, g i m = zfNat a ∧ pairsOf a ⊆ {p | p ∈ l} := by
    by_cases hi : i < m + 1
    · obtain ⟨h1, h2⟩ := hg i m (mem_codedIndices.mpr ⟨rfl, by omega⟩)
      obtain ⟨a, ha⟩ := mem_omega_iff.mp h1
      rw [ha] at h2
      have h3 := MeasuredModel.pair_mem.mp h2
      by_cases hl : ∃ l : List (ℕ × ℕ), encode l = a
      · obtain ⟨l, rfl⟩ := hl
        rw [pairsOf_encode] at h3
        exact ⟨l, fun _ ↦ ⟨h3, _, ha, (pairsOf_encode l).le⟩⟩
      · exact ⟨[], fun _ ↦ ⟨by simpa using thin_empty _ _, a, ha,
          fun p ⟨l, h, _⟩ ↦ (hl ⟨l, h⟩).elim⟩⟩
    · exact ⟨[], fun h ↦ (hi h).elim⟩
  choose l hl using key
  refine ⟨zfNat (encode ((List.range (m + 1)).flatMap l)), zfNat_mem_omega _,
    MeasuredModel.pair_mem.mpr ?_, fun i n hin ↦ ?_⟩
  · rw [pairsOf_encode]
    refine (thin_iUnion fun i hi ↦ (hl i hi).1).mono fun p hp ↦ ?_
    simpa using hp
  · obtain ⟨rfl, hi⟩ := mem_codedIndices.mp hin
    obtain ⟨-, a, ha, hs⟩ := hl i (by omega)
    rw [ha]
    refine MeasuredModel.pair_mem.mpr fun p hp ↦ ?_
    rw [pairsOf_encode]
    exact List.mem_flatMap.mpr ⟨i, List.mem_range.mpr (by omega), hs hp⟩

end TopologyByExample.Forcing.FarPoint
