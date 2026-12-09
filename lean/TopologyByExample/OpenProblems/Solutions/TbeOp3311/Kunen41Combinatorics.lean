/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Tactic.FinCases
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# Combinatorics for the last step of Kunen's theorem on Bohr topologies

This file proves the finite and Ramsey-theoretic facts behind the final step of Kunen's proof
that the Bohr topologies of the countable vector spaces over `𝔽₂` and `𝔽₃` are not homeomorphic.

Fix an enumeration `enum : ℕ ≃ ℚ` of the rationals. To a finite set `A` of naturals we attach the
weight `posMonoInd A ∈ ZMod 3`, equal to `1` when `enum` takes positive values on `A` and is
strictly increasing on `A`, and `0` otherwise. The main result,
`exists_paired_sum_ne_zero`, says: if `c` is a nonzero function on the subsets of `Fin 4`
whose support consists of sets of one fixed size, then for every colouring of `ℕ` with finitely
many colours there is a strictly increasing `4`-tuple `α` whose entries split into two pairs of
equal colour, and such that `∑ s, c s * posMonoInd (α '' s) ≠ 0`.

The proof distinguishes two cases.
* If the sets in the support of `c` are singletons, we choose two positions whose coefficients
  have nonzero sum, place them at naturals with positive image under `enum` and a common colour,
  and the other two positions at naturals with negative image and a common colour.
* Otherwise a finite check gives a permutation pattern `ρ` of `Fin 4` that is increasing on the
  first set of the support (in a suitable order) and on no later one. Some colour is dense,
  under `enum`, in an interval of positive rationals; we realise the pattern `ρ` there by a
  monochromatic tuple.

The second case is Kunen's Lemma 4.3 (a Sierpiński-type colouring by comparing the order of the
naturals with an order of type `ℚ`) specialised to `4`-tuples; the permutation patterns that
Kunen describes for general arity are found here by a finite check (`exists_pattern`) carried out
by kernel computation.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Bohr

/-- The four entries of a tuple can be split into two pairs such that the entries of each pair
have the same colour under `κ`. -/
def Paired {T : Type*} (κ : ℕ → T) (α : Fin 4 → ℕ) : Prop :=
  (κ (α 0) = κ (α 1) ∧ κ (α 2) = κ (α 3)) ∨ (κ (α 0) = κ (α 2) ∧ κ (α 1) = κ (α 3)) ∨
    (κ (α 0) = κ (α 3) ∧ κ (α 1) = κ (α 2))

namespace Kunen41

/-- A fixed enumeration of the rationals by the naturals. -/
noncomputable def enum : ℕ ≃ ℚ := (Denumerable.eqv ℚ).symm

/-- The weight of a finite set `A` of naturals: `1` if `enum` is positive and strictly increasing
on `A`, and `0` otherwise. -/
noncomputable def posMonoInd (A : Finset ℕ) : ZMod 3 := by
  classical
  exact if (∀ n ∈ A, 0 < enum n) ∧ StrictMonoOn enum (A : Set ℕ) then 1 else 0

/-- An integer used to order the subsets of `Fin 4` in `exists_pattern`. -/
def subsetKey (s : Finset (Fin 4)) : ℕ := ∑ j ∈ s, 2 ^ (3 - (j : ℕ))

/-- A map `ρ : Fin 4 → Fin 4` is strictly increasing on the set `s`. -/
def IncOn (ρ : Fin 4 → Fin 4) (s : Finset (Fin 4)) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, a < b → ρ a < ρ b

/-- Increase on a set of positions is decidable. -/
instance (ρ : Fin 4 → Fin 4) (s : Finset (Fin 4)) : Decidable (IncOn ρ s) := by
  unfold IncOn
  infer_instance

/-- The finite check: for every subset `s` of `Fin 4` that is not a singleton there is a
permutation `ρ` of `Fin 4` increasing on `s` and on no other subset of the same size with a key
at least that of `s`. -/
theorem exists_pattern : ∀ s : Finset (Fin 4), s.card ≠ 1 →
    ∃ ρ : Fin 4 → Fin 4, (∀ i j, ρ i = ρ j → i = j) ∧ IncOn ρ s ∧
      ∀ s' : Finset (Fin 4), s'.card = s.card → s' ≠ s → subsetKey s ≤ subsetKey s' →
        ¬ IncOn ρ s' := by
  decide +kernel

/-- The finite check for singletons: a nonzero vector of four elements of `ZMod 3` has two
entries with nonzero sum. -/
theorem exists_pair_sum_ne_zero : ∀ v : Fin 4 → ZMod 3, v ≠ 0 → ∃ m₀ m₁ : Fin 4, m₀ < m₁ ∧
    ∑ j, v j * (if j = m₀ ∨ j = m₁ then 1 else 0) ≠ 0 := by
  decide

/-- Given infinitely many candidates for each entry, there is a strictly increasing `4`-tuple
choosing its `j`-th entry among the candidates for `j`. -/
theorem exists_strictMono_mem (A : Fin 4 → Set ℕ) (hA : ∀ j, (A j).Infinite) :
    ∃ α : Fin 4 → ℕ, StrictMono α ∧ ∀ j, α j ∈ A j := by
  obtain ⟨n₀, h₀⟩ := (hA 0).nonempty
  obtain ⟨n₁, h₁, h₀₁⟩ := (hA 1).exists_gt n₀
  obtain ⟨n₂, h₂, h₁₂⟩ := (hA 2).exists_gt n₁
  obtain ⟨n₃, h₃, h₂₃⟩ := (hA 3).exists_gt n₂
  refine ⟨![n₀, n₁, n₂, n₃], Fin.strictMono_iff_lt_succ.2 fun i => ?_, fun j => ?_⟩
  · fin_cases i <;> simpa
  · fin_cases j <;> simpa

/-- Pigeonhole: some colour class meets an infinite set in an infinite set. -/
theorem exists_infinite_colour {T : Type*} [Finite T] (κ : ℕ → T) {P : Set ℕ}
    (hP : P.Infinite) : ∃ t, {n | κ n = t ∧ n ∈ P}.Infinite := by
  by_contra h
  simp only [not_exists, Set.not_infinite] at h
  refine hP ((Set.finite_iUnion h).subset fun n hn => ?_)
  exact Set.mem_iUnion.2 ⟨κ n, rfl, hn⟩

/-- A colour `t` is dense in the interval `[a, b]` (under `enum`): every open subinterval
contains the images of infinitely many naturals of colour `t`. -/
def DenseIn {T : Type*} (κ : ℕ → T) (t : T) (a b : ℚ) : Prop :=
  ∀ x y, a ≤ x → x < y → y ≤ b → {n | κ n = t ∧ enum n ∈ Set.Ioo x y}.Infinite

/-- If the colours in `C` jointly are dense in `[a, b]`, then some colour is dense in a
subinterval. -/
theorem exists_denseIn_aux {T : Type*} (κ : ℕ → T) (C : Finset T) :
    ∀ a b : ℚ, a < b →
      (∀ x y, a ≤ x → x < y → y ≤ b → {n | κ n ∈ C ∧ enum n ∈ Set.Ioo x y}.Infinite) →
      ∃ t a' b', a ≤ a' ∧ a' < b' ∧ DenseIn κ t a' b' := by
  classical
  induction C using Finset.induction_on with
  | empty =>
    intro a b hab h
    simpa using h a b le_rfl hab le_rfl
  | insert t₀ C _ ih =>
    intro a b hab h
    by_cases hd : DenseIn κ t₀ a b
    · exact ⟨t₀, a, b, le_rfl, hab, hd⟩
    simp only [DenseIn, not_forall, Set.not_infinite] at hd
    obtain ⟨x, y, hax, hxy, hyb, hfin⟩ := hd
    obtain ⟨t, a', b', hxa', hab', hd'⟩ := ih x y hxy fun x' y' hx' hxy' hy' => by
      refine ((h x' y' (hax.trans hx') hxy' (hy'.trans hyb)).sdiff hfin).mono ?_
      rintro n ⟨⟨hn, hn'⟩, hn''⟩
      rcases Finset.mem_insert.1 hn with hn | hn
      · exact absurd ⟨hn, hx'.trans_lt hn'.1, hn'.2.trans_le hy'⟩ hn''
      · exact ⟨hn, hn'⟩
    exact ⟨t, a', b', hax.trans hxa', hab', hd'⟩

/-- For a colouring of `ℕ` with finitely many colours, some colour is dense in an interval of
nonnegative rationals. -/
theorem exists_denseIn {T : Type*} [Finite T] (κ : ℕ → T) :
    ∃ t a b, 0 ≤ a ∧ a < b ∧ DenseIn κ t a b := by
  classical
  have := Fintype.ofFinite T
  refine exists_denseIn_aux κ Finset.univ 0 1 one_pos fun x y _ hxy _ => ?_
  refine ((Set.Ioo_infinite hxy).preimage ?_).mono fun n hn => ⟨Finset.mem_univ _, hn⟩
  rw [enum.surjective.range_eq]
  exact Set.subset_univ _

/-- In an interval where colour `t` is dense, every permutation pattern is realised by a
strictly increasing monochromatic tuple. -/
theorem exists_strictMono_pattern {T : Type*} {κ : ℕ → T} {t : T} {a b : ℚ} (hab : a < b)
    (hd : DenseIn κ t a b) {ρ : Fin 4 → Fin 4} (hρ : Function.Injective ρ) :
    ∃ α : Fin 4 → ℕ, StrictMono α ∧ (∀ j, κ (α j) = t ∧ a < enum (α j)) ∧
      ∀ i j, enum (α i) < enum (α j) ↔ ρ i < ρ j := by
  set d := (b - a) / 4 with hd_def
  have hd0 : 0 < d := by rw [hd_def]; linarith
  have hb : b = a + 4 * d := by rw [hd_def]; ring
  obtain ⟨α, hα, hmem⟩ := exists_strictMono_mem
    (fun j => {n | κ n = t ∧ enum n ∈ Set.Ioo (a + ((ρ j : ℕ) : ℚ) * d)
      (a + (((ρ j : ℕ) : ℚ) + 1) * d)}) fun j => by
    have hk : ((ρ j : ℕ) : ℚ) + 1 ≤ 4 := by
      have := (ρ j).isLt
      exact_mod_cast this
    refine hd _ _ ?_ ?_ ?_
    · have : 0 ≤ ((ρ j : ℕ) : ℚ) * d := by positivity
      linarith
    · linarith
    · nlinarith
  refine ⟨α, hα, fun j => ⟨(hmem j).1, ?_⟩, fun i j => ?_⟩
  · have : 0 ≤ ((ρ j : ℕ) : ℚ) * d := by positivity
    linarith [(hmem j).2.1]
  have hlt : ∀ i j, ρ i < ρ j → enum (α i) < enum (α j) := by
    intro i j h
    have h' : ((ρ i : ℕ) : ℚ) + 1 ≤ ((ρ j : ℕ) : ℚ) := by exact_mod_cast h
    have := mul_le_mul_of_nonneg_right h' hd0.le
    linarith [(hmem i).2.2, (hmem j).2.1]
  refine ⟨fun h => ?_, hlt i j⟩
  rcases lt_trichotomy (ρ i) (ρ j) with h' | h' | h'
  · exact h'
  · rw [hρ h'] at h
    exact absurd h (lt_irrefl _)
  · exact absurd (hlt j i h') (lt_asymm h)

/-- For a tuple realising the pattern `ρ` at positive rationals, the weight of the image of a
set `s` records whether `ρ` is increasing on `s`. -/
theorem posMonoInd_image {α : Fin 4 → ℕ} (hα : StrictMono α) (hpos : ∀ j, 0 < enum (α j))
    {ρ : Fin 4 → Fin 4} (hord : ∀ i j, enum (α i) < enum (α j) ↔ ρ i < ρ j)
    (s : Finset (Fin 4)) :
    posMonoInd (s.image α) = if IncOn ρ s then 1 else 0 := by
  have key : ((∀ n ∈ s.image α, 0 < enum n) ∧
      StrictMonoOn enum ((s.image α : Finset ℕ) : Set ℕ)) ↔
      IncOn ρ s := by
    constructor
    · rintro ⟨-, h⟩ a ha b hb hab
      exact (hord a b).1 (h (Finset.mem_image_of_mem α ha) (Finset.mem_image_of_mem α hb) (hα hab))
    · intro h
      refine ⟨fun n hn => ?_, ?_⟩
      · obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hn
        exact hpos j
      · rintro _ hx _ hy hxy
        obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
        obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hy)
        exact (hord a b).2 (h a ha b hb (hα.lt_iff_lt.1 hxy))
  unfold posMonoInd
  by_cases h : IncOn ρ s
  · rw [ite_eq_left h, ite_eq_left (key.2 h)]
  · rw [ite_eq_right h, ite_eq_right (mt key.1 h)]

/-- The weight of a singleton records the sign of its image. -/
theorem posMonoInd_singleton (n : ℕ) :
    posMonoInd {n} = if 0 < enum n then 1 else 0 := by
  unfold posMonoInd
  by_cases h : 0 < enum n
  · rw [ite_eq_left h, ite_eq_left ⟨by simpa using h, by simp⟩]
  · rw [ite_eq_right h, ite_eq_right fun h' => h (h'.1 n (Finset.mem_singleton_self n))]

/-- A tuple coloured `t` at two positions `m₀ < m₁` and `t'` at the others is paired. -/
theorem paired_of_two {T : Type*} {κ : ℕ → T} {α : Fin 4 → ℕ} {t t' : T} {m₀ m₁ : Fin 4}
    (hm : m₀ < m₁) (h : ∀ j, κ (α j) = if j = m₀ ∨ j = m₁ then t else t') : Paired κ α := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  unfold Paired
  rw [h0, h1, h2, h3]
  fin_cases m₀ <;> fin_cases m₁ <;> simp_all

/-- The combinatorial core of the last step of Kunen's theorem. -/
theorem exists_paired_sum_ne_zero (c : Finset (Fin 4) → ZMod 3) {s₀ : Finset (Fin 4)}
    (hs₀ : c s₀ ≠ 0) (hunif : ∀ s, c s ≠ 0 → s.card = s₀.card) {T : Type*} [Finite T]
    (κ : ℕ → T) :
    ∃ α : Fin 4 → ℕ, StrictMono α ∧ Paired κ α ∧ ∑ s, c s * posMonoInd (s.image α) ≠ 0 := by
  classical
  by_cases h1 : s₀.card = 1
  · -- Singletons.
    obtain ⟨j₀, rfl⟩ := Finset.card_eq_one.1 h1
    have hv : (fun j => c {j}) ≠ 0 := fun h => hs₀ (by simpa using congrFun h j₀)
    obtain ⟨m₀, m₁, hm, hsum⟩ := exists_pair_sum_ne_zero _ hv
    obtain ⟨t, ht⟩ := exists_infinite_colour κ ((Set.Ioi_infinite (0 : ℚ)).preimage
      (by rw [enum.surjective.range_eq]; exact Set.subset_univ _))
    obtain ⟨t', ht'⟩ := exists_infinite_colour κ ((Set.Iio_infinite (0 : ℚ)).preimage
      (by rw [enum.surjective.range_eq]; exact Set.subset_univ _))
    obtain ⟨α, hα, hmem⟩ := exists_strictMono_mem
      (fun j => if j = m₀ ∨ j = m₁ then {n | κ n = t ∧ n ∈ enum ⁻¹' Set.Ioi 0}
        else {n | κ n = t' ∧ n ∈ enum ⁻¹' Set.Iio 0}) fun j => by
      split_ifs
      · exact ht
      · exact ht'
    have hcol : ∀ j, κ (α j) = if j = m₀ ∨ j = m₁ then t else t' := by
      intro j
      have := hmem j
      split_ifs at this ⊢
      · exact this.1
      · exact this.1
    have hsgn : ∀ j, (0 < enum (α j) ↔ j = m₀ ∨ j = m₁) := by
      intro j
      have := hmem j
      split_ifs at this with hj
      · exact iff_of_true this.2 hj
      · exact iff_of_false (not_lt.2 (le_of_lt this.2)) hj
    refine ⟨α, hα, paired_of_two hm hcol, ?_⟩
    have hsub : ∑ s, c s * posMonoInd (s.image α) =
        ∑ s ∈ Finset.univ.powersetCard 1, c s * posMonoInd (s.image α) := by
      refine (Finset.sum_subset (Finset.subset_univ _) fun s _ hs => ?_).symm
      have : c s = 0 := by
        by_contra hc
        exact hs (Finset.mem_powersetCard.2 ⟨Finset.subset_univ _, (hunif s hc).trans h1⟩)
      rw [this, zero_mul]
    have heq : ∀ j : Fin 4, c {j} * posMonoInd (({j} : Finset (Fin 4)).image α) =
        c {j} * (if j = m₀ ∨ j = m₁ then 1 else 0) := by
      intro j
      rw [Finset.image_singleton, posMonoInd_singleton, if_congr (hsgn j) rfl rfl]
    rw [hsub, Finset.powersetCard_one, Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk]
    rw [Finset.sum_congr rfl fun j _ => heq j]
    exact hsum
  · -- Sets of size other than one.
    obtain ⟨s', hs'P, hmin⟩ := (Finset.univ.filter fun s => c s ≠ 0).exists_min_image subsetKey
      ⟨s₀, by simpa using hs₀⟩
    have hcs' : c s' ≠ 0 := (Finset.mem_filter.1 hs'P).2
    have hcard : s'.card = s₀.card := hunif s' hcs'
    obtain ⟨ρ, hρ, hmono, hother⟩ := exists_pattern s' (hcard ▸ h1)
    obtain ⟨t, a, b, ha, hab, hd⟩ := exists_denseIn κ
    obtain ⟨α, hα, hcol, hord⟩ := exists_strictMono_pattern hab hd (fun i j h => hρ i j h)
    refine ⟨α, hα, Or.inl ⟨(hcol 0).1.trans (hcol 1).1.symm, (hcol 2).1.trans (hcol 3).1.symm⟩,
      ?_⟩
    have hpos : ∀ j, 0 < enum (α j) := fun j => ha.trans_lt (hcol j).2
    rw [Finset.sum_eq_single s']
    · rw [posMonoInd_image hα hpos hord, ite_eq_left hmono, mul_one]
      exact hcs'
    · intro s _ hs
      by_cases hc : c s = 0
      · rw [hc, zero_mul]
      · rw [posMonoInd_image hα hpos hord, ite_eq_right, mul_zero]
        exact hother s ((hunif s hc).trans hcard.symm) hs
          (hmin s (Finset.mem_filter.2 ⟨Finset.mem_univ _, hc⟩))
    · intro h
      exact absurd (Finset.mem_univ _) h

end Kunen41

end TopologyByExample.Bohr
