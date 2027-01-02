/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaThreeTraces
public import TopologyByExample.Theorems.AlphaPsi
public import TopologyByExample.Spaces.PsiProfiles
import all TopologyByExample.Theorems.AlphaThreeTraces
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Intervals on binary branches

Above the length n prefix of branch i, place the interval of integers from
r(fᵢ(n)) to fᵢ(n). The top points alone obstruct α₁.₅. If the lower endpoints
are uniformly bounded, the intervals also obstruct α₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.PrefixIntervals

open CardinalCharacteristics Ellentuck PsiPartitions Orthogonal

variable {I : Type} {T : Set Bits} (e : I ↪ T) (f : I → ℕ → ℕ) {r : ℕ → ℕ}

/-- All the points over the successive prefixes of a single branch. -/
def trace (r : ℕ → ℕ) (i : I) : Set ℕ :=
  ⋃ n, Nat.pair (prefixCode (e i).val n) '' Icc (r (f i n)) (f i n)

/-- The upper endpoint at a level. -/
def top (i : I) (n : ℕ) : ℕ := Nat.pair (prefixCode (e i).val n) (f i n)

/-- Distinct levels have distinct prefixes. -/
theorem injective_top (i : I) : Injective (top e f i) :=
  fun _ _ h ↦ prefixCode_length (Nat.pair_eq_pair.mp h).1

variable (hr : ∀ k, r k ≤ k)

include hr in
/-- Every upper endpoint survives the choice of lower endpoints. -/
theorem top_mem (i : I) (n : ℕ) : top e f i n ∈ trace e f r i :=
  mem_iUnion.mpr ⟨n, f i n, ⟨hr _, le_rfl⟩, rfl⟩

/-- Each interval trace is contained in the corresponding full trace. -/
theorem subset_full (i : I) :
    trace e f r i ⊆ (Prefixes.family (extend e f 0)).trace (e i) := by
  intro p hp
  obtain ⟨n, k, hk, rfl⟩ := mem_iUnion.mp hp
  refine mem_iUnion.mpr ⟨n, k, ?_, rfl⟩
  rw [mem_Iic, e.injective.extend_apply]
  exact hk.2

/-- The indexed almost disjoint family of traces. -/
def family : Data I where
  trace := trace e f r
  infinite i := (infinite_range_of_injective (injective_top e f i)).mono
    (range_subset_iff.mpr (top_mem e f hr i))
  finite i j h :=
    ((Prefixes.family (extend e f 0)).finite (e.injective.ne h)).subset
      (inter_subset_inter (subset_full e f i) (subset_full e f j))

/-- Partitioners of the full family restrict to arbitrary choices of intervals. -/
theorem normal_of_qSet (hq : QSet T) : NormalSpace (family e f hr).Space := by
  have hn := Prefixes.normal_of_qSet (extend e f 0) hq
  apply (family e f hr).normalSpace_iff.mpr
  intro S
  obtain ⟨Z, hz, hz'⟩ := (Prefixes.family _).normalSpace_iff.mp hn (e '' S)
  refine ⟨Z, fun i hi ↦ (hz _ (mem_image_of_mem _ hi)).subset
    (sdiff_subset_sdiff_left (subset_full e f i)), fun i hi ↦ ?_⟩
  exact (hz' (e i) (fun h ↦ hi ((e.injective.mem_set_image).mp h))).subset
    (inter_subset_inter (subset_full e f i) Subset.rfl)

/-- The finite set of all binary prefixes of a fixed length. -/
def codes (n : ℕ) : Set ℕ := range fun x : Bits ↦ prefixCode x n

/-- There are at most two to the n many distinct prefixes. -/
theorem finite_codes (n : ℕ) : (codes n).Finite := by
  refine (finite_range fun a : Fin n → Bool ↦ Encodable.encode (List.ofFn a)).subset ?_
  rintro _ ⟨x, rfl⟩
  exact ⟨fun i ↦ x i, rfl⟩

/-- The row of all pairs whose first coordinate codes a prefix of length n. -/
def level (n : ℕ) : Set ℕ := {p | (Nat.unpair p).1 ∈ codes n}

/-- Levels are pairwise disjoint, as required in the α₁.₅ problem. -/
theorem disjoint_levels : Pairwise (Disjoint on level) := by
  intro n m h
  refine disjoint_left.mpr fun p hp hp' ↦ ?_
  obtain ⟨x, hx⟩ := hp
  obtain ⟨y, hy⟩ := hp'
  exact h (prefixCode_length (hx.trans hy.symm))

/-- Each level contains a whole vertical column. -/
theorem infinite_level (n : ℕ) : (level n).Infinite := by
  let x : Bits := fun _ ↦ false
  have hi : Injective (Nat.pair (prefixCode x n)) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  refine (infinite_range_of_injective hi).mono ?_
  rintro _ ⟨k, rfl⟩
  exact ⟨x, by rw [Nat.unpair_pair]⟩

/-- Every trace meets a level in only finitely many points. -/
theorem avoids_level (n : ℕ) : Avoids (range (trace e f r)) (level n) := by
  rintro _ ⟨i, rfl⟩
  refine ((finite_Iic (f i n)).image (Nat.pair (prefixCode (e i).val n))).subset ?_
  intro p hp
  obtain ⟨m, k, hk, rfl⟩ := mem_iUnion.mp hp.2
  obtain ⟨x, hx⟩ := hp.1
  rw [Nat.unpair_pair] at hx
  obtain rfl := prefixCode_length hx
  exact ⟨k, hk.2, rfl⟩

/-- A set containing almost all points on infinitely many levels bounds
every increasing branch function, provided it meets each trace finitely. -/
theorem bounded_of_levels (hf : ∀ i, StrictMono (f i)) {B : Set ℕ}
    (hb : Avoids (range (trace e f r)) B) (hm : {n | (level n \ B).Finite}.Infinite)
    (hr : ∀ k, r k ≤ k) : IsEventuallyBounded (range f) := by
  choose j hj hn using fun n ↦ hm.exists_gt n
  choose g hg using fun n ↦ ((show (level (j n) \ B).Finite from hj n).image
    (fun p ↦ (Nat.unpair p).2)).bddAbove
  have ht : Tendsto j atTop atTop := tendsto_atTop_mono (fun n ↦ (hn n).le) tendsto_id
  refine ⟨g, ?_⟩
  rintro _ ⟨i, rfl⟩
  have he := (hb _ (mem_range_self i)).preimage (injective_top e f i).injOn
  have ho : ∀ᶠ m in atTop, top e f i m ∉ B := by
    rw [← Nat.cofinite_eq_atTop]
    exact he.subset fun m hm' ↦ ⟨not_not.mp hm', top_mem e f hr i m⟩
  refine (ht.eventually ho).mono fun n h ↦ ((hf i).monotone (hn n).le).trans (hg n ?_)
  exact ⟨top e f i (j n), ⟨⟨(e i).val, by rw [top, Nat.unpair_pair]⟩, h⟩,
    by simp only [top, Nat.unpair_pair]⟩

/-- Unbounded increasing branch functions rule out α₁.₅ for every floor. -/
theorem not_half (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f)) :
    ¬Space .half (OnePoint (family e f hr).Space) := by
  let A := range (family e f hr).trace
  intro h
  have hs := (Psi.space_iff_selects (family e f hr).almostDisjoint
    (converges_iff A)).mp h
  obtain ⟨B, _, _, _, hb, hm⟩ := hs level
    (fun n ↦ ⟨to_countable _, infinite_level n, (converges_iff A _).mpr
      (avoids_level e f n)⟩) (fun _ ↦ disjoint_levels)
  exact hu (bounded_of_levels e f hf ((converges_iff A _).mp hb) hm hr)

/-- The vertical tail above a single prefix. An unused prefix gives
a column disjoint from every trace. -/
def column (M s : ℕ) : Set ℕ := Nat.pair s '' Ici M

/-- Every column meets every trace in a finite interval or the empty set. -/
theorem avoids_column (M s : ℕ) : Avoids (range (trace e f r)) (column M s) := by
  rintro _ ⟨i, rfl⟩
  by_cases h : ∃ n, prefixCode (e i).val n = s
  · obtain ⟨n, rfl⟩ := h
    refine (avoids_level e f (r := r) n _ (mem_range_self i)).subset
      (inter_subset_inter ?_ Subset.rfl)
    rintro _ ⟨k, _, rfl⟩
    exact ⟨(e i).val, by rw [Nat.unpair_pair]⟩
  refine finite_empty.subset ?_
  rintro _ ⟨⟨k, _, rfl⟩, hp⟩
  obtain ⟨n, j, _, he⟩ := mem_iUnion.mp hp
  exact (h ⟨n, (Nat.pair_eq_pair.mp he).1⟩).elim

/-- A selection from all columns starting above the floor bounds every
branch function, as long as it meets each trace only finitely often. -/
theorem bounded_of_columns {M : ℕ} (hm : ∀ k, r k ≤ M) {B : Set ℕ}
    (hb : Avoids (range (trace e f r)) B) (ha : ∀ s, (column M s ∩ B).Nonempty) :
    IsEventuallyBounded (range f) := by
  have he (s : ℕ) : ∃ k, M ≤ k ∧ Nat.pair s k ∈ B := by
    obtain ⟨_, ⟨k, hk, rfl⟩, h⟩ := ha s
    exact ⟨k, hk, h⟩
  choose g hg hgb using he
  choose b hbound using fun n ↦ ((finite_codes n).image g).bddAbove
  refine ⟨b, ?_⟩
  rintro _ ⟨i, rfl⟩
  let p (n : ℕ) := prefixCode (e i).val n
  let a (n : ℕ) := Nat.pair (p n) (g (p n))
  have hi : Injective a := fun _ _ h ↦ prefixCode_length (Nat.pair_eq_pair.mp h).1
  rw [← Nat.cofinite_eq_atTop]
  refine ((hb _ (mem_range_self i)).preimage hi.injOn).subset fun n hn ↦ ⟨hgb _, ?_⟩
  have hl : g (p n) ≤ b n := hbound n (mem_image_of_mem _ (mem_range_self (e i).val))
  exact mem_iUnion.mpr ⟨n, _, ⟨(hm _).trans (hg _), hl.trans (le_of_not_ge hn)⟩, rfl⟩

/-- A bounded nonnegative floor gives a failure of α₂. -/
theorem not_two (hu : IsUnbounded (range f)) (hb : BddAbove (range r)) :
    ¬Space .two (OnePoint (family e f hr).Space) := by
  obtain ⟨M, hm⟩ := hb
  let A := range (family e f hr).trace
  intro h
  have hs := (Psi.space_iff_selects (family e f hr).almostDisjoint
    (converges_iff A)).mp h
  have hi (s) : (column M s).Infinite :=
    (Ici_infinite M).image (show Injective (Nat.pair s) from
      fun _ _ he ↦ (Nat.pair_eq_pair.mp he).2).injOn
  obtain ⟨B, _, _, _, ht, hh⟩ := hs (column M)
    (fun s ↦ ⟨to_countable _, hi s, (converges_iff A _).mpr
      (avoids_column e f M s)⟩) (by simp)
  exact hu (bounded_of_columns e f (r := r) (M := M)
    (fun _ ↦ hm (mem_range_self _)) ((converges_iff A _).mp ht) fun s ↦ (hh s).nonempty)

end TopologyByExample.Alpha.PrefixIntervals
