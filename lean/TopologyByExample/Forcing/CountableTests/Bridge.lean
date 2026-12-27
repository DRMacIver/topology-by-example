/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Coding
import TopologyByExample.Forcing.Ambient.Poset
import all TopologyByExample.Forcing.PsiCohen.Principle

/-!
# Interpretation of countable tests in the universe

An index type can be coded by its positions in a well-ordering.
The power-set coding then translates the countable collection of
unions as well as individual sets of rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open CohenSymmetry PsiCohen TransitiveModel

variable {I : Type} {a R : ZFSet.{0}} {A : I → Set ℕ} (e : Coding I a)

private theorem unbounded_iff (h : ∀ i n, ZFSet.pair (e.enc i) (zfNat n) ∈ R ↔ n ∈ A i)
    (i : I) : Many ZFSet.omega R ZFSet.omega (e.enc i) ↔ (A i).Infinite := by
  have hw (n : ℕ) : zfNat n ∈ ZFSet.omega.{0} ↔ n ∈ (Set.univ : Set ℕ) :=
    iff_of_true (zfNat_mem_omega n) (Set.mem_univ n)
  simpa only [Set.inter_univ] using many_iff e h hw i

private theorem decode (h : TestsAt Set.univ ZFSet.omega a R)
    (hr : ∀ i n, ZFSet.pair (e.enc i) (zfNat n) ∈ R ↔ n ∈ A i) (X : I → Set ℕ) :
    ∃ L : Set (Set I), L.Countable ∧ (∀ B ∈ L, Gaps A B) ∧ Tests X L := by
  obtain ⟨L, _, hc, hg, ht⟩ := h (array e X) (Set.mem_univ _)
  have hl : L ⊆ powersetIn Set.univ a :=
    fun _ hB ↦ mem_powersetIn_univ.mpr (hg _ hB).1
  obtain ⟨f⟩ := ((e.power.fibre L hl).injection_iff Coding.naturals).mp hc
  refine ⟨e.power.pre L, Set.countable_iff_exists_injective.mpr ⟨f, f.injective⟩,
    fun B hB ↦ (gaps_iff e hr B).mp (hg (e.image B) hB).2, ?_⟩
  intro Z hz
  have hz' (n : ℕ) : zfNat n ∈ Coding.naturals.image Z ↔ n ∈ Z :=
    Coding.naturals.mem_image
  obtain ⟨i, hi, hm⟩ := ht (Coding.naturals.image Z) (Set.mem_univ _) (by
    intro B hB
    obtain ⟨C, rfl⟩ := e.power.onto _ (hl hB)
    exact (meets_iff e (mem_array e) hz' C).mpr (hz C hB))
  obtain ⟨j, rfl⟩ := e.onto _ hi
  exact ⟨j, (many_iff e (mem_array e) hz' j).mp hm⟩

private theorem encode
    (h : ∀ X : I → Set ℕ, ∃ L : Set (Set I), L.Countable ∧ (∀ B ∈ L, Gaps A B) ∧ Tests X L) :
    TestsAt Set.univ ZFSet.omega a (array e A) := by
  intro X _
  let Y : I → Set ℕ := fun i ↦ {n | ZFSet.pair (e.enc i) (zfNat n) ∈ X}
  have hy (i : I) (n : ℕ) : ZFSet.pair (e.enc i) (zfNat n) ∈ X ↔ n ∈ Y i := Iff.rfl
  obtain ⟨L, hc, hg, ht⟩ := h Y
  have := hc.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat L
  refine ⟨e.power.image L, Set.mem_univ _,
    ((e.power.restrict L).injection_iff Coding.naturals).mpr ⟨⟨f, hf⟩⟩, ?_, ?_⟩
  · intro B hB
    obtain ⟨C, rfl⟩ := e.power.onto _ (e.power.image_sub L hB)
    exact ⟨e.image_sub C, (gaps_iff e (mem_array e) C).mpr (hg C (e.power.mem_image.mp hB))⟩
  intro Z _ hz
  have hz' (n : ℕ) : zfNat n ∈ Z ↔ n ∈ Coding.naturals.pre Z := Iff.rfl
  obtain ⟨i, hi⟩ := ht _ fun B hB ↦ (meets_iff e hy hz' B).mp (hz _ (e.power.mem_image.mpr hB))
  exact ⟨_, e.mem i, (many_iff e hy hz' i).mpr hi⟩

/-- The internal test principle in the universe has its ordinary meaning. -/
theorem principle_univ_iff :
    PrincipleAt (Set.univ : Set ZFSet.{0}) ZFSet.omega ↔ Principle := by
  constructor
  · rintro ⟨a, _, R, _, hu, ht⟩
    let e := Coding.small a
    let A := fun i ↦ {n : ℕ | ZFSet.pair (e.enc i) (zfNat n) ∈ R}
    have hr (i n) : ZFSet.pair (e.enc i) (zfNat n) ∈ R ↔ n ∈ A i := Iff.rfl
    exact ⟨_, A, fun i ↦ (unbounded_iff e hr i).mp (hu _ (e.mem i)), decode e ht hr⟩
  rintro ⟨I, A, ha, ht⟩
  let e := Coding.ofInjection (preorderCode_injective (P := I))
  refine ⟨_, Set.mem_univ _, array e A, Set.mem_univ _, ?_, encode e ht⟩
  intro j hj
  obtain ⟨i, rfl⟩ := e.onto _ hj
  exact (unbounded_iff e (mem_array e) i).mpr (ha i)

end TopologyByExample.Forcing.PropertyDCohen
