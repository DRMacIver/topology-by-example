/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.RandomGuess.System
public import TopologyByExample.Forcing.OneRandom.Bits
import TopologyByExample.Forcing.RandomGuess.Weight
import TopologyByExample.Forcing.OneRandom.Lists
public import Mathlib.Data.Set.Finite.List

/-!
# Approximations of a function on the Cantor space

Let a number be given for each `m` and almost each point `x` of the Cantor space: it is `V m l` for
the least `l` such that `x` is a branch of the tree `E m l`. The strings of length `n` give
approximations to this function. We show that these converge almost everywhere, and that on a
closed set of positive measure an approximation which is stable in terms of numbers of strings has a
small error.

* `body`: the branches of a tree.
* `count`: the number of strings of a given length with a given property.
* `Right`, `Val`: the function and its approximations.
* `Stable`: the condition on the approximation, `exists_stable`, `Stable.error`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.TrivialMiller

open MeasureTheory PartitionTight Filter Encodable OneRandom RandomGuess
open scoped ENNReal Topology

/-! ### Trees and numbers of strings -/

/-- The branches of a tree of binary strings. -/
@[expose] def body (R : Set Str) : Set (ℕ → Bool) := {x | ∀ n, seg x n ∈ R}

/-- The set of strings is closed under initial segments. -/
@[expose] def Closed (R : Set Str) : Prop := ∀ s t : Str, s <+: t → t ∈ R → s ∈ R

theorem measurableSet_body (R : Set Str) : MeasurableSet (body R) := by
  rw [show body R = ⋂ n, {x | seg x n ∈ R} by ext; simp [body]]
  exact .iInter fun n ↦ measurableSet_seg n (· ∈ R)

theorem seg_prefix (x : ℕ → Bool) {m n : ℕ} (h : m ≤ n) : seg x m <+: seg x n := by
  rw [← take_seg h]
  exact List.take_prefix _ _

open Classical in
/-- The number of strings of length `L` with the property `D`. -/
noncomputable def count (D : Str → Prop) (L : ℕ) : ℕ :=
  ((List.finite_length_eq Bool L).toFinset.filter D).card

theorem count_eq (D : Str → Prop) (L : ℕ) [DecidablePred D] :
    count D L = ((List.finite_length_eq Bool L).toFinset.filter D).card := by
  rw [count]
  congr

theorem count_spec (D : Str → Prop) (L : ℕ) : ∃ l : List Str, l.Nodup ∧
    (∀ s, s ∈ l ↔ s.length = L ∧ D s) ∧ l.length = count D L := by
  classical
  exact ⟨((List.finite_length_eq Bool L).toFinset.filter D).toList, Finset.nodup_toList _,
    fun s ↦ by simp, Finset.length_toList _⟩

theorem count_unique {D : Str → Prop} {L : ℕ} {l : List Str} (hl : l.Nodup)
    (h : ∀ s, s ∈ l ↔ s.length = L ∧ D s) : l.length = count D L := by
  obtain ⟨l', h1, h2, h3⟩ := count_spec D L
  rw [← h3]
  exact ((List.perm_ext_iff_of_nodup hl h1).mpr fun s ↦ (h s).trans (h2 s).symm).length_eq

/-- Numbers of strings give probabilities. -/
theorem bits_count (D : Str → Prop) (L : ℕ) :
    bits.real {x | D (seg x L)} = count D L / 2 ^ L := by
  obtain ⟨l, h1, h2, h3⟩ := count_spec D L
  rw [← h3, ← bits_list h1 fun s hs ↦ ((h2 s).mp hs).1]
  congr 1
  ext x
  simp [h2]

/-- Numbers of strings are arithmetical. -/
theorem ar_count {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {α : Type*} [Primcodable α]
    {D : α → Str → Prop} (hD : Ar 𝒩 fun p : α × Str ↦ D p.1 p.2) {L : α → ℕ} (hL : Primrec L) :
    Ar 𝒩 fun p : α × ℕ ↦ count (D p.1) (L p.1) = p.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : α × Str → Prop, Ar 𝒩 Q ∧ ∀ a s, D a s ↔ Q (a, s) :=
    ⟨_, hD, fun _ _ ↦ Iff.rfl⟩
  have hn := ar_nodup h𝒩
  obtain ⟨P, hP, h'⟩ : ∃ P : List Str → Prop, Ar 𝒩 P ∧ ∀ l, l.Nodup ↔ P l :=
    ⟨_, hn, fun _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : α × ℕ ↦ ∃ l : List Str, P l ∧ (∀ s : Str, (s ∈ l → s.length = L p.1 ∧
      Q (p.1, s)) ∧ (s.length = L p.1 ∧ Q (p.1, s) → s ∈ l)) ∧ l.length = p.2 := by
    arith h𝒩 [hQ, hP, hL.comp (Primrec.fst.comp (Primrec.fst.comp Primrec.fst))]
  refine this.of_iff fun p ↦ ⟨?_, fun hp ↦ ?_⟩
  · rintro ⟨l, h1, h2, h3⟩
    rw [← h3]
    exact (count_unique ((h' l).mpr h1) fun s ↦ by simp only [h, iff_def]; exact h2 s).symm
  · obtain ⟨l, h1, h2, h3⟩ := count_spec (D p.1) (L p.1)
    exact ⟨l, (h' l).mp h1, fun s ↦ by simpa only [h, iff_def] using h2 s, h3.trans hp⟩

/-- The numbers of nodes of a tree bound the measure of its set of branches. -/
theorem body_le (R : Set Str) (n : ℕ) : bits.real (body R) ≤ count (· ∈ R) n / 2 ^ n := by
  rw [← bits_count (· ∈ R)]
  exact measureReal_mono fun x hx ↦ hx n

/-- The numbers of nodes of a tree give the measure of its set of branches. -/
theorem tendsto_count {R : Set Str} (hR : Closed R) :
    Tendsto (fun n ↦ (count (· ∈ R) n : ℝ) / 2 ^ n) atTop (𝓝 (bits.real (body R))) := by
  simp only [← bits_count]
  have h : body R = ⋂ n, {x | seg x n ∈ R} := by ext; simp [body]
  have h1 := tendsto_measure_iInter_atTop (μ := bits) (s := fun n ↦ {x | seg x n ∈ R})
    (fun n ↦ (measurableSet_seg n (· ∈ R)).nullMeasurableSet)
    (fun m n hmn x hx ↦ hR _ _ (seg_prefix x hmn) hx) ⟨0, measure_ne_top _ _⟩
  rw [← h] at h1
  exact (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp h1

/-! ### The function and its approximations -/

variable {E : ℕ → ℕ → Set Str} {V : ℕ → ℕ → ℕ} {m n n' : ℕ} {x : ℕ → Bool}

/-- The value of the function at a point `x`. -/
@[expose] def Right (E : ℕ → ℕ → Set Str) (V : ℕ → ℕ → ℕ) (m : ℕ) (x : ℕ → Bool) (a : ℕ) : Prop :=
  ∃ l, x ∈ body (E m l) ∧ (∀ l' < l, x ∉ body (E m l')) ∧ V m l = a

/-- The approximation for the strings of length `n`. -/
@[expose] def Val (E : ℕ → ℕ → Set Str) (V : ℕ → ℕ → ℕ) (m n : ℕ) (s : Str) (a : ℕ) : Prop :=
  ∃ l, l < n ∧ s ∈ E m l ∧ (∀ l', l' < l → s ∉ E m l') ∧ V m l = a

/-- **The approximations converge.** -/
theorem exists_val (hE : ∀ m l, Closed (E m l)) (hx : ∃ l, x ∈ body (E m l)) :
    ∃ N, ∀ n ≥ N, ∀ a, Val E V m n (seg x n) a ↔ Right E V m x a := by
  classical
  let l := Nat.find hx
  have h1 : x ∈ body (E m l) := Nat.find_spec hx
  have h2 (l') (h : l' < l) : ∃ k, seg x k ∉ E m l' := by
    have := Nat.find_min hx h
    simpa [body] using this
  choose! k hk using h2
  refine ⟨l + 1 + (Finset.range l).sup k, fun n hn a ↦ ?_⟩
  have h3 (l') (h : l' < l) : seg x n ∉ E m l' := fun hs ↦ hk l' h
    (hE m l' _ _ (seg_prefix x (by
      have := Finset.le_sup (f := k) (Finset.mem_range.mpr h)
      omega)) hs)
  constructor
  · rintro ⟨l', -, h4, h5, rfl⟩
    obtain h | rfl | h := lt_trichotomy l' l
    · exact (h3 l' h h4).elim
    · exact ⟨l, h1, fun j hj ↦ Nat.find_min hx hj, rfl⟩
    · exact (h5 l h (h1 n)).elim
  · rintro ⟨l', h4, h5, rfl⟩
    obtain h | rfl | h := lt_trichotomy l' l
    · exact (Nat.find_min hx h h4).elim
    · exact ⟨l, by omega, h1 n, h3, rfl⟩
    · exact (h5 l h h1).elim

/-- Two approximations differ at a string of the greater length. -/
@[expose] def Dis (E : ℕ → ℕ → Set Str) (V : ℕ → ℕ → ℕ) (m n n' : ℕ) (s : Str) : Prop :=
  ∃ a : ℕ, ¬ (Val E V m n (s.take n) a ↔ Val E V m n' s a)

/-- The approximation for the length `n` differs from the later ones on a small part of the tree,
and the tree has not too many nodes of length `n`. -/
@[expose] def Stable (R : Set Str) (E : ℕ → ℕ → Set Str) (V : ℕ → ℕ → ℕ) (m n : ℕ) : Prop :=
  ∀ n', n ≤ n' → 2 ^ m * count (fun s ↦ s ∈ R ∧ Dis E V m n n' s) n' ≤ count (· ∈ R) n' ∧
    count (· ∈ R) n * 2 ^ n' ≤ 2 * 2 ^ n * count (· ∈ R) n'

private theorem dis_seg (h : n ≤ n') : Dis E V m n n' (seg x n') ↔
    ∃ a : ℕ, ¬ (Val E V m n (seg x n) a ↔ Val E V m n' (seg x n') a) := by
  rw [Dis, take_seg h]

/-- **Stable approximations exist** on each tree of positive measure. -/
theorem exists_stable {R : Set Str} (hR : Closed R) (h0 : 0 < bits.real (body R))
    (hE : ∀ m l, Closed (E m l)) (m : ℕ) (hx : ∀ᵐ x ∂bits, ∃ l, x ∈ body (E m l)) :
    ∃ n, Stable R E V m n := by
  let W (n : ℕ) : Set (ℕ → Bool) := ⋃ n' : ℕ, ⋃ k : ℕ, {x | n ≤ k ∧ k ≤ n' ∧
    Dis E V m k n' (seg x n')}
  have hWm (n) : MeasurableSet (W n) := .iUnion fun n' ↦ .iUnion fun k ↦
    measurableSet_seg n' fun s ↦ n ≤ k ∧ k ≤ n' ∧ Dis E V m k n' s
  have hWa : Antitone W := fun a b hab x hx ↦ by
    simp only [W, Set.mem_iUnion, Set.mem_ofPred_eq] at hx ⊢
    obtain ⟨n', k, h1, h2⟩ := hx
    exact ⟨n', k, hab.trans h1, h2⟩
  have hW0 : bits (⋂ n, W n) = 0 := by
    refine measure_eq_zero_iff_ae_notMem.mpr ?_
    filter_upwards [hx] with x hx hW
    obtain ⟨N, hN⟩ := exists_val (V := V) hE hx
    obtain ⟨n', hW⟩ := Set.mem_iUnion.mp (Set.mem_iInter.mp hW N)
    obtain ⟨k, h1, h2, h3⟩ := Set.mem_iUnion.mp hW
    obtain ⟨a, ha⟩ := (dis_seg h2).mp h3
    exact ha ((hN k h1 a).trans (hN n' (h1.trans h2) a).symm)
  have h1 := tendsto_measure_iInter_atTop (μ := bits) (s := W)
    (fun n ↦ (hWm n).nullMeasurableSet) hWa ⟨0, measure_ne_top _ _⟩
  rw [hW0] at h1
  have h2 : Tendsto (fun n ↦ bits.real (W n)) atTop (𝓝 0) :=
    (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp h1
  have hp : (0 : ℝ) < 2 ^ m := by positivity
  obtain ⟨n, h3, h4⟩ := ((h2.eventually_lt_const (u := bits.real (body R) / 2 ^ m)
    (by positivity)).and ((tendsto_count hR).eventually_lt_const
      (u := 2 * bits.real (body R)) (by linarith))).exists
  refine ⟨n, fun n' hn ↦ ?_⟩
  have h5 := body_le R n'
  have hn0 : (0 : ℝ) < 2 ^ n := by positivity
  have hn1 : (0 : ℝ) < 2 ^ n' := by positivity
  constructor
  · have h6 : bits.real {x | seg x n' ∈ R ∧ Dis E V m n n' (seg x n')} ≤ bits.real (W n) :=
      measureReal_mono fun x hx ↦ Set.mem_iUnion.mpr ⟨n', Set.mem_iUnion.mpr
        ⟨n, le_rfl, hn, hx.2⟩⟩
    rw [bits_count fun s ↦ s ∈ R ∧ Dis E V m n n' s] at h6
    have h7 := (h6.trans h3.le).trans (div_le_div_of_nonneg_right h5 hp.le)
    rw [div_div, div_le_div_iff₀ hn1 (by positivity)] at h7
    have h8 : (2 : ℝ) ^ m * count (fun s ↦ s ∈ R ∧ Dis E V m n n' s) n' ≤ count (· ∈ R) n' := by
      nlinarith
    exact_mod_cast h8
  · have h7 := h4.le.trans (mul_le_mul_of_nonneg_left h5 zero_le_two)
    rw [mul_div_assoc', div_le_div_iff₀ hn0 hn1] at h7
    have h8 : (count (· ∈ R) n : ℝ) * 2 ^ n' ≤ 2 * 2 ^ n * count (· ∈ R) n' := by linarith
    exact_mod_cast h8

/-- **The error of a stable approximation.** -/
theorem Stable.error {R : Set Str} (h : Stable R E V m n) (hR : Closed R)
    (hE : ∀ m l, Closed (E m l)) (hx : ∀ᵐ x ∂bits, ∃ l, x ∈ body (E m l)) :
    bits.real {x | x ∈ body R ∧ ∃ a, ¬ (Val E V m n (seg x n) a ↔ Right E V m x a)} ≤
      2⁻¹ ^ m * bits.real (body R) := by
  let D (n' : ℕ) : Set (ℕ → Bool) := {x | seg x n' ∈ R ∧ Dis E V m n n' (seg x n')}
  let C (N : ℕ) : Set (ℕ → Bool) := ⋂ n' ∈ Set.Ici N, D n'
  have hD {n'} (hn : n ≤ n') : bits.real (D n') ≤ 2⁻¹ ^ m * (count (· ∈ R) n' / 2 ^ n') := by
    have h1 := (h n' hn).1
    have h2 : (2 : ℝ) ^ m * count (fun s ↦ s ∈ R ∧ Dis E V m n n' s) n' ≤ count (· ∈ R) n' := by
      exact_mod_cast h1
    rw [bits_count fun s ↦ s ∈ R ∧ Dis E V m n n' s, mul_div_assoc']
    refine div_le_div_of_nonneg_right ?_ (by positivity)
    rw [inv_pow, inv_mul_eq_div, le_div_iff₀ (by positivity)]
    linarith
  have hC (N) : bits.real (C N) ≤ 2⁻¹ ^ m * bits.real (body R) := by
    refine ge_of_tendsto ((tendsto_count hR).const_mul _) ?_
    filter_upwards [eventually_ge_atTop (max N n)] with n' hn
    refine (measureReal_mono fun x hx ↦ ?_).trans (hD ((le_max_right _ _).trans hn))
    exact Set.mem_iInter₂.mp hx n' ((le_max_left _ _).trans hn)
  have hCm : Monotone C := fun a b hab x hx ↦ Set.mem_iInter₂.mpr fun n' hn ↦
    Set.mem_iInter₂.mp hx n' (hab.trans hn)
  have h1 : Tendsto (fun N ↦ bits.real (C N)) atTop (𝓝 (bits.real (⋃ N, C N))) :=
    (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp (tendsto_measure_iUnion_atTop hCm)
  refine le_trans ?_ (le_of_tendsto' h1 hC)
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hx] with x hx ⟨hxR, a, ha⟩
  obtain ⟨N, hN⟩ := exists_val (V := V) hE hx
  refine Set.mem_iUnion.mpr ⟨max N n, Set.mem_iInter₂.mpr fun n' hn ↦ ⟨hxR n', ?_⟩⟩
  refine (dis_seg ((le_max_right _ _).trans hn)).mpr ⟨a, fun h ↦ ha (h.trans ?_)⟩
  exact hN n' ((le_max_left _ _).trans hn) a

end TopologyByExample.Forcing.TrivialMiller
