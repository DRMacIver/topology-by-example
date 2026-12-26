/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelModification
public import TopologyByExample.Theorems.LuzinPairBasic
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.NhdsWithin
import Mathlib.Data.Nat.Pairing

/-!
# Selecting open sets around tuples in a Michael modification

An ordinary neighbourhood of the countable dense set lets a single
selection cover all sufficiently late tuples. Splitting the remaining
cases by the first index reduces the tuple length.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open CoverGames LuzinPair

variable {X : Type} [TopologicalSpace X] {D : Set X} {x : OmegaOne → X}

/-- Points with indices in the given transfinite sequence. -/
def term (D : Set X) (x : OmegaOne → X) (a : OmegaOne) : Space D (range x) :=
  point (x a) (.inr (mem_range_self _))

/-- Select members containing a fixed finite set and simultaneously
covering all sufficiently late tuples of a fixed length. -/
theorem select_tail (hc : D.Countable) (hd : Dense D) (hx : TailGeneric x)
    (m : ℕ) (S : Set (Space D (range x))) (hs : S.Finite)
    (U : ℕ → Set (Set (Space D (range x)))) (hu : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set (Space D (range x)), (∀ n, f n ∈ U n) ∧ ∃ a : OmegaOne,
      ∀ t : Fin m → OmegaOne, StrictMono t → (∀ i, a ≤ t i) →
        ∃ n, S ⊆ f n ∧ ∀ i, term D x (t i) ∈ f n := by
  classical
  have : Countable D := hc.to_subtype
  obtain ⟨F, hf⟩ := exists_surjective_nat (Finset D)
  choose f hm hv using fun n ↦ (hu n).2.2.2 _
    (hs.union ((F n).finite_toSet.image (keep (range x))))
  let V (n : ℕ) := Set.pi (univ : Set (Fin m)) fun _ ↦ ordinary (f n)
  have ho (n) : IsOpen (V n) := isOpen_set_pi (toFinite _) fun _ _ ↦ isOpen_interior
  have hden : Dense (⋃ n, V n) := by
    have h := dense_pi (α := fun _ : Fin m ↦ X) (s := fun _ ↦ D) univ fun _ _ ↦ hd
    apply h.mono
    intro p hp
    let q : Fin m → D := fun i ↦ ⟨p i, hp i trivial⟩
    obtain ⟨n, hn⟩ := hf (finite_range q).toFinset
    refine mem_iUnion.mpr ⟨n, fun i _ ↦ ?_⟩
    have hi : q i ∈ F n := hn ▸ (finite_range q).mem_toFinset.mpr (mem_range_self i)
    have hmem : keep (range x) (q i) ∈ f n := hv n (.inr (mem_image_of_mem _ hi))
    exact ordinary_mem ((hu n).2.1 _ (hm n)) hmem (q i).property
  obtain ⟨a, ha⟩ := hx m _ (residual_of_dense_open (isOpen_iUnion ho) hden)
  refine ⟨f, hm, a, fun t ht hlate ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (ha t ht hlate)
  exact ⟨n, subset_union_left.trans (hv n), fun i ↦ mem_of_ordinary (hn i trivial)⟩

/-- Select members covering a fixed finite set together with any
increasing tuple of a fixed length, with no restriction on the indices. -/
theorem select_tuples (hc : D.Countable) (hd : Dense D) (hx : TailGeneric x)
    (m : ℕ) (S : Set (Space D (range x))) (hs : S.Finite)
    (U : ℕ → Set (Set (Space D (range x)))) (hu : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set (Space D (range x)), (∀ n, f n ∈ U n) ∧
      ∀ t : Fin m → OmegaOne, StrictMono t →
        ∃ n, S ⊆ f n ∧ ∀ i, term D x (t i) ∈ f n := by
  classical
  induction m generalizing S U with
  | zero =>
    choose f hm hv using fun n ↦ (hu n).2.2.2 S hs
    exact ⟨f, hm, fun _ _ ↦ ⟨0, hv 0, fun i ↦ i.elim0⟩⟩
  | succ m ih =>
    obtain ⟨f, hf, a, ha⟩ := select_tail hc hd hx (m+1) S hs
      (fun n ↦ U (Nat.pair 0 n)) (fun _ ↦ hu _)
    have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
    have : Nonempty (Iic a) := ⟨⟨a, self_mem_Iic⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat (Iic a)
    choose g hg hg' using fun j : ℕ ↦ ih _ (hs.insert (term D x (e j)))
      (fun n ↦ U (Nat.pair (j+1) n)) (fun _ ↦ hu _)
    let v : ℕ → ℕ → Set (Space D (range x)) := fun i ↦
      Nat.casesOn (motive := fun _ ↦ ℕ → Set (Space D (range x))) i f g
    have hv (i n : ℕ) : v i n ∈ U (Nat.pair i n) := by
      cases i with
      | zero => exact hf n
      | succ j => exact hg j n
    refine ⟨fun n ↦ v n.unpair.1 n.unpair.2, fun n ↦ ?_, fun t ht ↦ ?_⟩
    · simpa only [Nat.pair_unpair] using hv n.unpair.1 n.unpair.2
    rcases le_total a (t 0) with ht0 | ht0
    · obtain ⟨n, hn⟩ := ha t ht fun i ↦ ht0.trans (ht.monotone (Fin.zero_le i))
      exact ⟨Nat.pair 0 n, by simp only [Nat.unpair_pair]; exact hn⟩
    obtain ⟨j, hj⟩ := he ⟨t 0, ht0⟩
    have ht' : StrictMono (t ∘ Fin.succ) := fun _ _ h ↦ ht (Fin.succ_lt_succ_iff.mpr h)
    obtain ⟨n, hs', hn⟩ := hg' j (t ∘ Fin.succ) ht'
    rw [hj] at hs'
    refine ⟨Nat.pair (j+1) n, ?_⟩
    simp only [Nat.unpair_pair]
    exact ⟨(subset_insert _ _).trans hs', Fin.cases (hs' (mem_insert _ _)) hn⟩

end TopologyByExample.MichaelModification
